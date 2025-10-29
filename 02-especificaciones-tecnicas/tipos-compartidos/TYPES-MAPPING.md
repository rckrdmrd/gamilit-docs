# Types Mapping - Database → Backend → Frontend

**Version**: 2.0
**Fecha**: Octubre 2025
**Stack**: PostgreSQL 16 → TypeScript 5.8+ → TypeScript 5.9.3

---

## Vision General

Este documento describe el mapeo completo de tipos desde la base de datos PostgreSQL, pasando por el backend Node.js, hasta el frontend React. Asegura **type safety end-to-end** y consistencia en toda la aplicacion.

---

## Estrategia de Tipos

```
┌──────────────────┐
│   PostgreSQL     │  Custom types (ENUM, JSONB, arrays)
│   Database       │  44 tables, 600+ columns
└────────┬─────────┘
         │ Type Generation
         ▼
┌──────────────────┐
│   Backend        │  TypeScript interfaces
│   Node.js API    │  Generated from DB schema
└────────┬─────────┘
         │ API Contract
         ▼
┌──────────────────┐
│   Frontend       │  TypeScript types
│   React SPA      │  Shared with backend
└──────────────────┘
```

---

## 1. ENUMs Mapping

### gamilit_role

**PostgreSQL:**
```sql
CREATE TYPE gamilit_role AS ENUM (
    'student',
    'admin_teacher',
    'super_admin'
);
```

**Backend TypeScript:**
```typescript
export type GamilaRole = 'student' | 'admin_teacher' | 'super_admin';

export enum GamilaRoleEnum {
  STUDENT = 'student',
  ADMIN_TEACHER = 'admin_teacher',
  SUPER_ADMIN = 'super_admin'
}
```

**Frontend TypeScript:**
```typescript
export type UserRole = 'student' | 'admin_teacher' | 'super_admin';

export const ROLES = {
  STUDENT: 'student',
  TEACHER: 'admin_teacher',
  ADMIN: 'super_admin'
} as const;
```

### rango_maya

**PostgreSQL:**
```sql
CREATE TYPE rango_maya AS ENUM (
    'nacom',      -- Rank 1
    'batab',      -- Rank 2
    'holcatte',   -- Rank 3
    'guerrero',   -- Rank 4
    'mercenario'  -- Rank 5
);
```

**Backend/Frontend TypeScript:**
```typescript
export type RangoMaya = 'nacom' | 'batab' | 'holcatte' | 'guerrero' | 'mercenario';

export const MAYA_RANKS = {
  NACOM: 'nacom',
  BATAB: 'batab',
  HOLCATTE: 'holcatte',
  GUERRERO: 'guerrero',
  MERCENARIO: 'mercenario'
} as const;

export const RANK_METADATA = {
  nacom: { level: 1, xpRequired: 0, label: 'Nacom - Novice Warrior' },
  batab: { level: 2, xpRequired: 500, label: 'Batab - Local Leader' },
  holcatte: { level: 3, xpRequired: 1500, label: 'Holcatte - War Lord' },
  guerrero: { level: 4, xpRequired: 3500, label: 'Guerrero - Elite Warrior' },
  mercenario: { level: 5, xpRequired: 7000, label: 'Mercenario - Supreme Master' }
};
```

### exercise_type

**PostgreSQL:**
```sql
CREATE TYPE exercise_type AS ENUM (
    -- Module 1: Comprensión Literal (5)
    'crucigrama',
    'linea_tiempo',
    'sopa_letras',
    'mapa_conceptual',
    'emparejamiento',

    -- Module 2: Comprensión Inferencial (5)
    'detective_textual',
    'construccion_hipotesis',
    'prediccion_narrativa',
    'puzzle_contexto',
    'rueda_inferencias',

    -- Module 3: Comprensión Crítica (5)
    'tribunal_opiniones',
    'debate_digital',
    'analisis_fuentes',
    'podcast_argumentativo',
    'matriz_perspectivas',

    -- Module 4: Lectura Digital (5)
    'verificador_fake_news',
    'infografia_interactiva',
    'quiz_tiktok',
    'navegacion_hipertextual',
    'analisis_memes',

    -- Module 5: Producción Lectora (3 - NUEVOS)
    'diario_multimedia',
    'comic_digital',
    'video_carta',

    -- Auxiliares (8)
    'comprension_auditiva',
    'collage_prensa',
    'texto_movimiento',
    'call_to_action',
    'verdadero_falso',
    'completar_espacios',
    'diario_interactivo',
    'resumen_visual'
);
```

**Backend/Frontend TypeScript:**
```typescript
export type ExerciseType =
  // Módulo 1: Comprensión Literal
  | 'crucigrama'
  | 'linea_tiempo'
  | 'sopa_letras'
  | 'mapa_conceptual'
  | 'emparejamiento'
  // Módulo 2: Comprensión Inferencial
  | 'detective_textual'
  | 'construccion_hipotesis'
  | 'prediccion_narrativa'
  | 'puzzle_contexto'
  | 'rueda_inferencias'
  // Módulo 3: Comprensión Crítica
  | 'tribunal_opiniones'
  | 'debate_digital'
  | 'analisis_fuentes'
  | 'podcast_argumentativo'
  | 'matriz_perspectivas'
  // Módulo 4: Lectura Digital
  | 'verificador_fake_news'
  | 'infografia_interactiva'
  | 'quiz_tiktok'
  | 'navegacion_hipertextual'
  | 'analisis_memes'
  // Módulo 5: Producción Lectora (NUEVOS)
  | 'diario_multimedia'
  | 'comic_digital'
  | 'video_carta'
  // Auxiliares
  | 'comprension_auditiva'
  | 'collage_prensa'
  | 'texto_movimiento'
  | 'call_to_action'
  | 'verdadero_falso'
  | 'completar_espacios'
  | 'diario_interactivo'
  | 'resumen_visual';
```

### transaction_type

**PostgreSQL:**
```sql
CREATE TYPE transaction_type AS ENUM (
    'earned_exercise',
    'earned_module',
    'earned_achievement',
    'earned_rank',
    'earned_streak',
    'spent_powerup',
    'spent_hint',
    'spent_retry',
    'admin_adjustment',
    'refund'
);
```

**Backend/Frontend TypeScript:**
```typescript
export type TransactionType =
  | 'earned_exercise'
  | 'earned_module'
  | 'earned_achievement'
  | 'earned_rank'
  | 'earned_streak'
  | 'spent_powerup'
  | 'spent_hint'
  | 'spent_retry'
  | 'admin_adjustment'
  | 'refund';
```

---

## 2. Tables Mapping

### auth_management.profiles

**PostgreSQL:**
```sql
CREATE TABLE auth_management.profiles (
    id UUID PRIMARY KEY,
    tenant_id UUID,
    email TEXT UNIQUE NOT NULL,
    username TEXT UNIQUE,
    full_name TEXT,
    role gamilit_role NOT NULL DEFAULT 'student',
    status user_status DEFAULT 'active',
    avatar_url TEXT,
    bio TEXT,
    grade_level TEXT,
    school_name TEXT,
    preferences JSONB DEFAULT '{}',
    metadata JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);
```

**Backend TypeScript:**
```typescript
export interface Profile {
  id: string;
  tenant_id: string | null;
  email: string;
  username: string | null;
  full_name: string | null;
  role: GamilaRole;
  status: UserStatus;
  avatar_url: string | null;
  bio: string | null;
  grade_level: string | null;
  school_name: string | null;
  preferences: UserPreferences;
  metadata: Record<string, any>;
  created_at: Date;
  updated_at: Date;
}

export interface UserPreferences {
  theme: 'detective' | 'light' | 'dark';
  notifications_enabled: boolean;
  sound_enabled: boolean;
  language: 'es' | 'en';
}
```

**Frontend TypeScript:**
```typescript
export interface User {
  id: string;
  email: string;
  username?: string;
  fullName?: string;
  role: UserRole;
  status: 'active' | 'inactive' | 'suspended';
  avatarUrl?: string;
  bio?: string;
  gradeLevel?: string;
  preferences: {
    theme: string;
    notificationsEnabled: boolean;
    soundEnabled: boolean;
    language: string;
  };
  createdAt: string; // ISO date string
  updatedAt: string;
}
```

### gamification_system.user_stats

**PostgreSQL:**
```sql
CREATE TABLE gamification_system.user_stats (
    id UUID PRIMARY KEY,
    user_id UUID UNIQUE NOT NULL,
    total_xp INTEGER DEFAULT 0,
    level INTEGER DEFAULT 1,
    ml_coins INTEGER DEFAULT 100,
    ml_coins_earned_total INTEGER DEFAULT 100,
    ml_coins_spent_total INTEGER DEFAULT 0,
    current_rank rango_maya DEFAULT 'nacom',
    rank_achieved_at TIMESTAMPTZ,
    modules_completed INTEGER DEFAULT 0,
    exercises_completed INTEGER DEFAULT 0,
    perfect_scores INTEGER DEFAULT 0,
    daily_streak_current INTEGER DEFAULT 0,
    daily_streak_best INTEGER DEFAULT 0,
    last_activity_date DATE,
    achievements_unlocked INTEGER DEFAULT 0,
    certificates_earned INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);
```

**Backend TypeScript:**
```typescript
export interface UserStats {
  id: string;
  user_id: string;
  total_xp: number;
  level: number;
  ml_coins: number;
  ml_coins_earned_total: number;
  ml_coins_spent_total: number;
  current_rank: RangoMaya;
  rank_achieved_at: Date | null;
  modules_completed: number;
  exercises_completed: number;
  perfect_scores: number;
  daily_streak_current: number;
  daily_streak_best: number;
  last_activity_date: Date | null;
  achievements_unlocked: number;
  certificates_earned: number;
  created_at: Date;
  updated_at: Date;
}
```

**Frontend TypeScript:**
```typescript
export interface GamificationStats {
  userId: string;
  mlCoins: number;
  totalXP: number;
  level: number;
  currentRank: RangoMaya;
  rankProgress: number; // 0-100 percentage to next rank
  streakDays: number;
  longestStreak: number;
  exercisesCompleted: number;
  perfectScores: number;
  achievementsUnlocked: number;
}
```

### educational_content.exercises

**PostgreSQL:**
```sql
CREATE TABLE educational_content.exercises (
    id UUID PRIMARY KEY,
    module_id UUID,
    title TEXT NOT NULL,
    description TEXT,
    instructions TEXT,
    exercise_type exercise_type NOT NULL,
    order_index INTEGER NOT NULL,
    config JSONB NOT NULL DEFAULT '{}',
    content JSONB NOT NULL DEFAULT '{}',
    max_score INTEGER DEFAULT 100,
    passing_score INTEGER DEFAULT 70,
    time_limit_seconds INTEGER,
    xp_reward INTEGER DEFAULT 20,
    ml_coins_reward INTEGER DEFAULT 5,
    allow_hints BOOLEAN DEFAULT true,
    allow_retries BOOLEAN DEFAULT true,
    max_attempts INTEGER,
    difficulty_level difficulty_level DEFAULT 'beginner',
    status content_status DEFAULT 'published',
    created_at TIMESTAMPTZ DEFAULT now(),
    updated_at TIMESTAMPTZ DEFAULT now()
);
```

**Backend TypeScript:**
```typescript
export interface Exercise {
  id: string;
  module_id: string;
  title: string;
  description: string | null;
  instructions: string | null;
  exercise_type: ExerciseType;
  order_index: number;
  config: ExerciseConfig;
  content: ExerciseContent;
  max_score: number;
  passing_score: number;
  time_limit_seconds: number | null;
  xp_reward: number;
  ml_coins_reward: number;
  allow_hints: boolean;
  allow_retries: boolean;
  max_attempts: number | null;
  difficulty_level: DifficultyLevel;
  status: ContentStatus;
  created_at: Date;
  updated_at: Date;
}

export interface ExerciseConfig {
  // Type-specific configuration
  [key: string]: any;
}

export interface ExerciseContent {
  question?: string;
  options?: any[];
  correct_answers?: any[];
  explanations?: Record<string, string>;
  marie_curie_context?: any;
  resources?: any[];
  [key: string]: any;
}
```

**Frontend TypeScript:**
```typescript
export interface Exercise {
  id: string;
  moduleId: string;
  title: string;
  description?: string;
  instructions?: string;
  exerciseType: ExerciseType;
  orderIndex: number;
  config: Record<string, any>;
  content: {
    question?: string;
    options?: string[];
    correctAnswers?: any[];
    explanations?: Record<string, string>;
  };
  maxScore: number;
  passingScore: number;
  timeLimit?: number; // seconds
  rewards: {
    xp: number;
    mlCoins: number;
  };
  allowHints: boolean;
  allowRetries: boolean;
  maxAttempts?: number;
  difficulty: 'beginner' | 'intermediate' | 'advanced';
}
```

### progress_tracking.exercise_attempts

**PostgreSQL:**
```sql
CREATE TABLE progress_tracking.exercise_attempts (
    id UUID PRIMARY KEY,
    user_id UUID,
    exercise_id UUID,
    attempt_number INTEGER DEFAULT 1,
    submitted_answers JSONB NOT NULL,
    is_correct BOOLEAN,
    score INTEGER,
    time_spent_seconds INTEGER,
    hints_used INTEGER DEFAULT 0,
    comodines_used JSONB DEFAULT '[]',
    xp_earned INTEGER DEFAULT 0,
    ml_coins_earned INTEGER DEFAULT 0,
    submitted_at TIMESTAMPTZ DEFAULT now(),
    metadata JSONB DEFAULT '{}'
);
```

**Backend TypeScript:**
```typescript
export interface ExerciseAttempt {
  id: string;
  user_id: string;
  exercise_id: string;
  attempt_number: number;
  submitted_answers: any;
  is_correct: boolean | null;
  score: number | null;
  time_spent_seconds: number | null;
  hints_used: number;
  comodines_used: string[];
  xp_earned: number;
  ml_coins_earned: number;
  submitted_at: Date;
  metadata: Record<string, any>;
}
```

**Frontend TypeScript:**
```typescript
export interface ExerciseAttempt {
  id: string;
  exerciseId: string;
  attemptNumber: number;
  submittedAnswers: any;
  isCorrect: boolean;
  score: number;
  timeSpent: number; // seconds
  hintsUsed: number;
  powerupsUsed: string[];
  rewards: {
    xp: number;
    mlCoins: number;
  };
  submittedAt: string; // ISO date
}
```

---

## 3. JSONB Fields Mapping

### Module Content

**PostgreSQL JSONB:**
```json
{
  "marie_curie_story": {
    "introduction": "...",
    "chapters": [...]
  },
  "historical_context": {
    "timeline": [...],
    "key_events": [...]
  },
  "scientific_concepts": {
    "radioactivity": "...",
    "nobel_prizes": "..."
  },
  "reading_materials": [
    { "title": "...", "url": "..." }
  ],
  "multimedia_resources": [
    { "type": "video", "url": "..." }
  ]
}
```

**TypeScript Interface:**
```typescript
export interface ModuleContent {
  marie_curie_story?: {
    introduction: string;
    chapters: Chapter[];
  };
  historical_context?: {
    timeline: TimelineEvent[];
    key_events: KeyEvent[];
  };
  scientific_concepts?: {
    radioactivity?: string;
    nobel_prizes?: string;
    [key: string]: string | undefined;
  };
  reading_materials?: ReadingMaterial[];
  multimedia_resources?: MultimediaResource[];
}

export interface Chapter {
  title: string;
  content: string;
  order: number;
}

export interface ReadingMaterial {
  title: string;
  url: string;
  type: 'article' | 'book' | 'paper';
}

export interface MultimediaResource {
  type: 'video' | 'audio' | 'image';
  url: string;
  title?: string;
  description?: string;
}
```

---

## 4. Array Types Mapping

### Text Arrays

**PostgreSQL:**
```sql
grade_levels TEXT[] DEFAULT ARRAY['6', '7', '8']
learning_objectives TEXT[]
competencies TEXT[]
skills_developed TEXT[]
tags TEXT[]
```

**TypeScript:**
```typescript
export interface Module {
  grade_levels: string[];
  learning_objectives: string[];
  competencies: string[];
  skills_developed: string[];
  tags: string[];
}
```

### UUID Arrays

**PostgreSQL:**
```sql
prerequisites UUID[]
unlocked_modules UUID[]
```

**TypeScript:**
```typescript
export interface Module {
  prerequisites: string[];
  unlocked_modules: string[];
}
```

---

## 5. Date/Time Mapping

**PostgreSQL → TypeScript:**

```typescript
// PostgreSQL: TIMESTAMPTZ
created_at TIMESTAMPTZ DEFAULT now()

// Backend: Date object
created_at: Date

// Frontend: ISO string
createdAt: string // "2025-10-27T12:00:00.000Z"
```

**Conversion Functions:**

```typescript
// Backend: DB → API Response
export function formatDate(date: Date): string {
  return date.toISOString();
}

// Frontend: API → Display
export function parseDate(dateString: string): Date {
  return new Date(dateString);
}

export function formatDisplayDate(dateString: string): string {
  return new Date(dateString).toLocaleDateString('es-MX', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  });
}
```

---

## 6. Type Generation

### From Database to TypeScript

**Using @databases/pg-schema-cli:**

```bash
# Generate types from PostgreSQL
npx @databases/pg-schema-cli \
  --database postgresql://user:password@localhost:5432/glit_db \
  --directory src/shared/types \
  --mode direct
```

**Using custom script:**

```typescript
// scripts/generate-types.ts
import { Pool } from 'pg';
import fs from 'fs';

async function generateTypes() {
  const pool = new Pool({ connectionString: process.env.DATABASE_URL });

  // Query all tables
  const tables = await pool.query(`
    SELECT table_schema, table_name, column_name, data_type
    FROM information_schema.columns
    WHERE table_schema NOT IN ('pg_catalog', 'information_schema')
    ORDER BY table_schema, table_name, ordinal_position
  `);

  // Generate TypeScript interfaces
  const interfaces = generateInterfaces(tables.rows);

  // Write to file
  fs.writeFileSync('src/shared/types/database.types.ts', interfaces);

  await pool.end();
}

generateTypes();
```

---

## 7. API Contract Types

### Request/Response Types

```typescript
// Login Request
export interface LoginRequest {
  email: string;
  password: string;
}

// Login Response
export interface LoginResponse {
  success: boolean;
  data: {
    user: User;
    token: string;
    refreshToken: string;
    expiresIn: string;
  };
}

// Generic API Response
export interface APIResponse<T> {
  success: boolean;
  data?: T;
  error?: {
    code: string;
    message: string;
    details?: any;
  };
  meta?: {
    timestamp: string;
    requestId: string;
  };
}

// Paginated Response
export interface PaginatedResponse<T> {
  success: boolean;
  data: T[];
  meta: {
    total: number;
    page: number;
    limit: number;
    totalPages: number;
  };
}
```

---

## Referencias

- [Backend Architecture](../arquitectura/BACKEND-ARCHITECTURE.md)
- [Frontend Architecture](../arquitectura/FRONTEND-ARCHITECTURE.md)
- [Database Design](/home/isem/workspace/workspace-gamilit/docs/historico-glit/01-architecture/database-design.md)

---

**Ultima actualizacion:** Octubre 2025
**Mantenido por:** GLIT Platform Team
