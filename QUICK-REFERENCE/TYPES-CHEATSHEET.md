# Types Cheatsheet - GLIT Platform TypeScript Types

**Quick Reference** | **Version 1.0** | **Stack:** PostgreSQL → Backend TS → Frontend TS

---

## User & Authentication

### User

```typescript
interface User {
  id: string;                           // UUID
  email: string;                        // Unique
  role: UserRole;                       // 'student' | 'admin_teacher' | 'super_admin'
  firstName: string;
  lastName: string;
  displayName: string;                  // firstName + lastName
  avatarUrl?: string;
  status: UserStatus;                   // 'active' | 'inactive' | 'suspended' | 'banned'
  emailVerified: boolean;
  emailVerifiedAt?: Date;
  lastLoginAt?: Date;
  createdAt: Date;
  updatedAt: Date;
}

type UserRole = 'student' | 'admin_teacher' | 'super_admin';
type UserStatus = 'active' | 'inactive' | 'suspended' | 'banned';
```

### Profile

```typescript
interface Profile {
  userId: string;                       // FK to User
  bio?: string;
  birthDate?: Date;
  country?: string;
  timezone?: string;
  language: string;                     // 'es' | 'en' | 'pt'
  preferences: UserPreferences;
  createdAt: Date;
  updatedAt: Date;
}

interface UserPreferences {
  theme: 'light' | 'dark' | 'auto';
  notifications: {
    email: boolean;
    push: boolean;
    inApp: boolean;
  };
  privacy: {
    showProfile: boolean;
    showStats: boolean;
    allowFriendRequests: boolean;
  };
}
```

### UserStats (Gamification)

```typescript
interface UserStats {
  userId: string;
  xpTotal: number;                      // Total XP acumulado
  xpCurrent: number;                    // XP en rango actual
  rank: RangoMaya;
  level: number;                        // 1-5 basado en rank
  mlCoins: number;                      // ML Coins actuales
  mlCoinsLifetime: number;              // Total ganado historico
  exercisesCompleted: number;
  exercisesAttempted: number;
  successRate: number;                  // 0-100
  currentStreak: number;                // Dias consecutivos
  longestStreak: number;
  lastActivityAt: Date;
  createdAt: Date;
  updatedAt: Date;
}

// Orden de progresión: mercenario (inicial) → holcatte → guerrero → batab → nacom (máximo)
type RangoMaya = 'nacom' | 'batab' | 'holcatte' | 'guerrero' | 'mercenario';
```

---

## Educational Content

### Module

```typescript
interface Module {
  id: number;
  moduleNumber: number;                 // 1-5
  name: string;                         // "Comprension Literal"
  slug: string;                         // "comprension-literal"
  description: string;
  objectives: string[];
  iconUrl?: string;
  colorTheme: string;                   // HEX color
  orderIndex: number;
  isActive: boolean;
  createdAt: Date;
  updatedAt: Date;
}
```

### Exercise

```typescript
interface Exercise {
  id: string;                           // UUID
  moduleId: number;                     // FK to Module
  type: ExerciseType;
  title: string;
  description: string;
  difficulty: ExerciseDifficulty;       // 'easy' | 'medium' | 'hard'
  content: ExerciseContent;             // JSONB - structure varies by type
  correctAnswer: any;                   // JSONB - varies by type
  hints: Hint[];
  timeLimit?: number;                   // Seconds
  maxAttempts?: number;
  xpReward: number;
  coinReward: number;
  orderIndex: number;
  isActive: boolean;
  createdAt: Date;
  updatedAt: Date;
}

type ExerciseDifficulty = 'easy' | 'medium' | 'hard';
type ExerciseType =
  // Module 1
  | 'crucigrama_cientifico'
  | 'linea_tiempo_visual'
  | 'mapa_conceptual'
  | 'emparejamiento'
  | 'sopa_letras'
  // Module 2
  | 'detective_textual'
  | 'construccion_hipotesis'
  | 'prediccion_narrativa'
  | 'puzzle_contexto'
  | 'rueda_inferencias'
  // Module 3
  | 'tribunal_opiniones'
  | 'debate_digital'
  | 'analisis_fuentes'
  | 'podcast_argumentativo'
  | 'matriz_perspectivas'
  // Module 4
  | 'verificador_fake_news'
  | 'infografia_interactiva'
  | 'quiz_tiktok'
  | 'navegacion_hipertextual'
  | 'analisis_memes'
  // Module 5
  | 'diario_multimedia'
  | 'comic_digital'
  | 'video_carta_futuro';
```

### ExerciseContent (Varies by Type)

```typescript
// Crucigrama Cientifico
interface CrucigramaContent {
  type: 'crucigrama_cientifico';
  grid: {
    rows: number;
    cols: number;
    cells: string[][];                  // '' = black, 'A' = letter
  };
  clues: {
    across: Clue[];
    down: Clue[];
  };
}

// Detective Textual
interface DetectiveTextualContent {
  type: 'detective_textual';
  narrative: string;                    // HTML text
  clues: {
    id: string;
    text: string;
    isCorrect: boolean;
    explanation?: string;
  }[];
  question: string;
}

// Emparejamiento
interface EmparejamientoContent {
  type: 'emparejamiento';
  leftColumn: {
    id: string;
    text: string;
    imageUrl?: string;
  }[];
  rightColumn: {
    id: string;
    text: string;
    imageUrl?: string;
  }[];
  correctPairs: { leftId: string; rightId: string }[];
}

// Quiz TikTok
interface QuizTikTokContent {
  type: 'quiz_tiktok';
  videoUrl?: string;
  questions: {
    id: string;
    question: string;
    options: string[];
    correctIndex: number;
    explanation?: string;
  }[];
}
```

### Hint

```typescript
interface Hint {
  id: string;
  exerciseId: string;
  orderIndex: number;
  text: string;
  costCoins: number;                    // ML Coins to unlock
}
```

### Attempt

```typescript
interface Attempt {
  id: string;                           // UUID
  userId: string;
  exerciseId: string;
  status: AttemptStatus;                // 'in_progress' | 'completed' | 'abandoned'
  startedAt: Date;
  completedAt?: Date;
  timeSpent: number;                    // Seconds
  answer: any;                          // JSONB - varies by exercise type
  isCorrect: boolean;
  score: number;                        // 0-100
  xpEarned: number;
  coinsEarned: number;
  hintsUsed: number;
  feedback?: string;
  createdAt: Date;
  updatedAt: Date;
}

type AttemptStatus = 'in_progress' | 'completed' | 'abandoned';
```

---

## Gamification

### MLCoins Transaction

```typescript
interface Transaction {
  id: string;                           // UUID
  userId: string;
  type: TransactionType;                // 'earn' | 'spend' | 'admin_adjustment'
  amount: number;                       // Positive = earn, Negative = spend
  balanceBefore: number;
  balanceAfter: number;
  reason: string;
  metadata?: TransactionMetadata;       // JSONB
  createdAt: Date;
}

type TransactionType = 'earn' | 'spend' | 'admin_adjustment';

interface TransactionMetadata {
  exerciseId?: string;
  itemId?: string;
  itemType?: 'hint' | 'cosmetic' | 'power_up';
  multiplier?: number;
}
```

### Achievement

```typescript
interface Achievement {
  id: number;
  slug: string;                         // 'first_exercise', 'week_streak_7'
  name: string;
  description: string;
  category: AchievementCategory;
  iconUrl: string;
  iconBgColor: string;
  xpReward: number;
  coinReward: number;
  rarity: AchievementRarity;            // 'common' | 'rare' | 'epic' | 'legendary'
  requirements: AchievementRequirements; // JSONB
  isActive: boolean;
  createdAt: Date;
}

type AchievementCategory =
  | 'exercise_completion'
  | 'module_mastery'
  | 'streaks'
  | 'social'
  | 'special_events';

type AchievementRarity = 'common' | 'rare' | 'epic' | 'legendary';

interface AchievementRequirements {
  type: 'exercise_count' | 'streak_days' | 'module_complete' | 'xp_total';
  value: number;
  moduleId?: number;
}
```

### UserAchievement

```typescript
interface UserAchievement {
  userId: string;
  achievementId: number;
  progress: number;                     // 0-100
  unlockedAt?: Date;
  notifiedAt?: Date;
  createdAt: Date;
  updatedAt: Date;
}
```

---

## Social Features

### Friendship

```typescript
interface Friendship {
  id: string;                           // UUID
  requesterId: string;                  // User who sent request
  addresseeId: string;                  // User who received request
  status: FriendshipStatus;
  requestedAt: Date;
  respondedAt?: Date;
  createdAt: Date;
  updatedAt: Date;
}

type FriendshipStatus = 'pending' | 'accepted' | 'rejected' | 'blocked';
```

### Guild

```typescript
interface Guild {
  id: string;                           // UUID
  name: string;                         // Unique
  description?: string;
  iconUrl?: string;
  bannerUrl?: string;
  founderId: string;                    // User who created
  maxMembers: number;                   // Default: 50
  currentMembers: number;
  isPublic: boolean;
  status: GuildStatus;                  // 'active' | 'inactive'
  stats: GuildStats;                    // JSONB
  createdAt: Date;
  updatedAt: Date;
}

type GuildStatus = 'active' | 'inactive';

interface GuildStats {
  totalXP: number;
  totalExercises: number;
  rank: number;                         // Position in leaderboard
}
```

### GuildMember

```typescript
interface GuildMember {
  guildId: string;
  userId: string;
  role: GuildRole;                      // 'founder' | 'admin' | 'member'
  joinedAt: Date;
  contributionXP: number;               // XP contributed to guild
  isActive: boolean;
}

type GuildRole = 'founder' | 'admin' | 'member';
```

### Mission

```typescript
interface Mission {
  id: string;                           // UUID
  type: MissionType;                    // 'daily' | 'weekly' | 'special'
  title: string;
  description: string;
  requirements: MissionRequirements;    // JSONB
  xpReward: number;
  coinReward: number;
  startDate: Date;
  endDate: Date;
  isActive: boolean;
  createdAt: Date;
}

type MissionType = 'daily' | 'weekly' | 'special';

interface MissionRequirements {
  type: 'complete_exercises' | 'earn_xp' | 'help_friends';
  target: number;
  moduleId?: number;
}
```

### UserMission

```typescript
interface UserMission {
  userId: string;
  missionId: string;
  progress: number;                     // 0-100
  completedAt?: Date;
  claimedAt?: Date;                     // When reward was claimed
  createdAt: Date;
  updatedAt: Date;
}
```

---

## Teacher Portal

### Classroom

```typescript
interface Classroom {
  id: string;                           // UUID
  teacherId: string;                    // FK to User (admin_teacher)
  name: string;
  grade: string;                        // "6to Primaria", "1ro Secundaria"
  year: number;                         // 2025
  description?: string;
  inviteCode: string;                   // Unique 8-char code
  maxStudents: number;
  currentStudents: number;
  status: ClassroomStatus;              // 'active' | 'archived'
  createdAt: Date;
  updatedAt: Date;
}

type ClassroomStatus = 'active' | 'archived';
```

### ClassroomStudent

```typescript
interface ClassroomStudent {
  classroomId: string;
  studentId: string;
  joinedAt: Date;
  lastActivityAt?: Date;
  isActive: boolean;
}
```

### Assignment

```typescript
interface Assignment {
  id: string;                           // UUID
  classroomId: string;
  teacherId: string;
  title: string;
  description?: string;
  exerciseIds: string[];                // Array of Exercise IDs
  dueDate: Date;
  status: AssignmentStatus;             // 'draft' | 'published' | 'closed'
  createdAt: Date;
  updatedAt: Date;
}

type AssignmentStatus = 'draft' | 'published' | 'closed';
```

### AssignmentSubmission

```typescript
interface AssignmentSubmission {
  id: string;                           // UUID
  assignmentId: string;
  studentId: string;
  status: SubmissionStatus;             // 'pending' | 'submitted' | 'graded'
  submittedAt?: Date;
  score?: number;                       // 0-100
  feedback?: string;
  attemptIds: string[];                 // Links to Attempts
  createdAt: Date;
  updatedAt: Date;
}

type SubmissionStatus = 'pending' | 'submitted' | 'graded';
```

---

## Notifications

### Notification

```typescript
interface Notification {
  id: string;                           // UUID
  userId: string;
  type: NotificationType;
  title: string;
  message: string;
  data?: NotificationData;              // JSONB - extra context
  isRead: boolean;
  readAt?: Date;
  actionUrl?: string;                   // Deep link to relevant screen
  priority: NotificationPriority;       // 'low' | 'normal' | 'high' | 'urgent'
  createdAt: Date;
}

type NotificationType =
  | 'achievement_unlocked'
  | 'rank_up'
  | 'friend_request'
  | 'friend_accepted'
  | 'guild_invite'
  | 'assignment_new'
  | 'assignment_due_soon'
  | 'mission_available'
  | 'system_announcement';

type NotificationPriority = 'low' | 'normal' | 'high' | 'urgent';

interface NotificationData {
  achievementId?: number;
  friendId?: string;
  guildId?: string;
  assignmentId?: string;
  missionId?: string;
  [key: string]: any;
}
```

---

## Progress Tracking

### ModuleProgress

```typescript
interface ModuleProgress {
  userId: string;
  moduleId: number;
  completedExercises: number;
  totalExercises: number;
  percentage: number;                   // 0-100
  bestScore: number;                    // 0-100
  totalAttempts: number;
  timeSpent: number;                    // Total seconds
  startedAt: Date;
  completedAt?: Date;
  lastActivityAt: Date;
  createdAt: Date;
  updatedAt: Date;
}
```

### ExerciseProgress

```typescript
interface ExerciseProgress {
  userId: string;
  exerciseId: string;
  status: ProgressStatus;               // 'not_started' | 'in_progress' | 'completed'
  attempts: number;
  bestScore: number;
  lastAttemptAt?: Date;
  completedAt?: Date;
  timeSpent: number;                    // Total seconds across all attempts
  createdAt: Date;
  updatedAt: Date;
}

type ProgressStatus = 'not_started' | 'in_progress' | 'completed';
```

---

## Admin & Analytics

### AnalyticsSummary

```typescript
interface AnalyticsSummary {
  dateRange: {
    start: Date;
    end: Date;
  };
  users: {
    total: number;
    active: number;
    new: number;
    byRole: Record<UserRole, number>;
  };
  exercises: {
    totalAttempts: number;
    totalCompletions: number;
    avgScore: number;
    avgTimeSpent: number;
  };
  engagement: {
    avgSessionDuration: number;         // Seconds
    avgExercisesPerUser: number;
    retentionRate: number;              // 0-100
  };
}
```

### UserActivity

```typescript
interface UserActivity {
  userId: string;
  action: ActivityAction;
  metadata?: Record<string, any>;       // JSONB
  ipAddress?: string;
  userAgent?: string;
  createdAt: Date;
}

type ActivityAction =
  | 'login'
  | 'logout'
  | 'exercise_started'
  | 'exercise_completed'
  | 'achievement_unlocked'
  | 'friend_added'
  | 'guild_joined';
```

---

## Utility Types

### ApiResponse

```typescript
interface ApiResponse<T = any> {
  success: boolean;
  data?: T;
  error?: ApiError;
}

interface ApiError {
  code: string;                         // 'UNAUTHORIZED', 'VALIDATION_ERROR', etc.
  message: string;
  details?: Record<string, any>;
}
```

### PaginatedResponse

```typescript
interface PaginatedResponse<T = any> {
  items: T[];
  pagination: {
    total: number;
    limit: number;
    offset: number;
    hasNext: boolean;
    hasPrev: boolean;
  };
}
```

### DateRange

```typescript
interface DateRange {
  start: Date | string;                 // ISO 8601
  end: Date | string;                   // ISO 8601
}
```

---

## Constants & Enums

### Rank Metadata

```typescript
// CORRECTO: MERCENARIO (1) → HOLCATTE (2) → GUERRERO (3) → BATAB (4) → NACOM (5)
const RANK_METADATA = {
  mercenario: {
    level: 1,
    modulesRequired: 0,
    multiplier: 1.0,
    mlCoinsBonus: 50,
    label: 'Mercenario - Guerrero Iniciado',
    color: '#8B4513'
  },
  holcatte: {
    level: 2,
    modulesRequired: 2,
    multiplier: 1.25,
    mlCoinsBonus: 75,
    label: 'Holcatte - Noble Guerrero Élite',
    color: '#CD853F'
  },
  guerrero: {
    level: 3,
    modulesRequired: 3,
    multiplier: 1.5,
    mlCoinsBonus: 100,
    label: 'Guerrero - Guerrero Distinguido',
    color: '#FFD700'
  },
  batab: {
    level: 4,
    modulesRequired: 4,
    multiplier: 1.75,
    mlCoinsBonus: 125,
    label: 'Batab - Jefe de Comunidad',
    color: '#FF6347'
  },
  nacom: {
    level: 5,
    modulesRequired: 5,
    multiplier: 2.0,
    mlCoinsBonus: 150,
    label: 'Nacom - Sabio Supremo',
    color: '#8B008B'
  }
} as const;
```

### Difficulty Multipliers

```typescript
const DIFFICULTY_MULTIPLIERS = {
  easy: {
    xp: 1.0,
    coins: 1.0
  },
  medium: {
    xp: 1.5,
    coins: 1.5
  },
  hard: {
    xp: 2.0,
    coins: 2.0
  }
} as const;
```

---

## Type Guards

```typescript
// Check if user is teacher
function isTeacher(user: User): boolean {
  return user.role === 'admin_teacher' || user.role === 'super_admin';
}

// Check if user is admin
function isAdmin(user: User): boolean {
  return user.role === 'super_admin';
}

// Check if exercise type is Module 1
function isModule1Exercise(type: ExerciseType): boolean {
  return [
    'crucigrama_cientifico',
    'linea_tiempo_visual',
    'mapa_conceptual',
    'emparejamiento',
    'sopa_letras'
  ].includes(type);
}

// Check if user can edit exercise
function canEditExercise(user: User, exercise: Exercise): boolean {
  return user.role === 'super_admin';
}
```

---

## Import Paths (Frontend)

```typescript
// Shared types
import type { User, UserRole } from '@/shared/types/user.types';
import type { Exercise, ExerciseType } from '@/shared/types/exercise.types';
import type { Achievement } from '@/shared/types/gamification.types';

// API types
import type { ApiResponse, PaginatedResponse } from '@/shared/types/api.types';

// Store types
import type { AuthState } from '@/stores/authStore';
import type { GamificationState } from '@/stores/gamificationStore';
```

---

**Tip:** Usa autocomplete de tu IDE para explorar tipos. TypeScript IntelliSense mostrara todas las propiedades disponibles.
