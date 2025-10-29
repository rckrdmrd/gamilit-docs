# Types Mapping - PostgreSQL to TypeScript

**Plataforma:** GAMILIT Platform
**Framework:** NestJS + TypeScript
**ORM:** TypeORM / Raw SQL
**Ultima actualizacion:** 2025-10-28

---

## Mapeo de Tipos Basicos

| PostgreSQL | TypeScript | Ejemplo |
|------------|------------|---------|
| `UUID` | `string` | `'123e4567-e89b-12d3-a456-426614174000'` |
| `VARCHAR(n)` | `string` | `'Texto ejemplo'` |
| `TEXT` | `string` | `'Texto largo...'` |
| `INTEGER` | `number` | `42` |
| `BIGINT` | `number` o `string` | `1234567890` |
| `NUMERIC(p,s)` | `number` | `3.14159` |
| `BOOLEAN` | `boolean` | `true` |
| `TIMESTAMPTZ` | `Date` o `string` | `new Date()` o `'2025-10-28T10:00:00Z'` |
| `DATE` | `Date` o `string` | `'2025-10-28'` |
| `JSONB` | `object` o `Record<string, any>` | `{ key: 'value' }` |
| `TEXT[]` | `string[]` | `['item1', 'item2']` |
| `UUID[]` | `string[]` | `['uuid1', 'uuid2']` |
| `INET` | `string` | `'192.168.1.1'` |
| `INTERVAL` | `string` o custom type | `'2 hours'` |

---

## ENUMs de la Plataforma

### 1. `maya_rank` (NUEVO - 2025-10-28)

**PostgreSQL:**
```sql
CREATE TYPE maya_rank AS ENUM (
    'NACOM',
    'BATAB',
    'HOLCATTE',
    'GUERRERO',
    'MERCENARIO'
);
```

**TypeScript:**
```typescript
export enum MayaRank {
  NACOM = 'NACOM',
  BATAB = 'BATAB',
  HOLCATTE = 'HOLCATTE',
  GUERRERO = 'GUERRERO',
  MERCENARIO = 'MERCENARIO'
}

// Type guard
export const isMayaRank = (value: string): value is MayaRank => {
  return Object.values(MayaRank).includes(value as MayaRank);
};

// Helper para orden jerarquico
export const MAYA_RANK_ORDER: Record<MayaRank, number> = {
  [MayaRank.MERCENARIO]: 1,
  [MayaRank.GUERRERO]: 2,
  [MayaRank.HOLCATTE]: 3,
  [MayaRank.BATAB]: 4,
  [MayaRank.NACOM]: 5
};

// Multiplicadores
export const MAYA_RANK_MULTIPLIERS: Record<MayaRank, number> = {
  [MayaRank.MERCENARIO]: 1.0,
  [MayaRank.GUERRERO]: 1.25,
  [MayaRank.HOLCATTE]: 1.5,
  [MayaRank.BATAB]: 1.75,
  [MayaRank.NACOM]: 2.0
};
```

### 2. `rango_maya` (LEGACY - Deprecado)

**TypeScript:**
```typescript
/** @deprecated Use MayaRank instead */
export enum RangoMaya {
  nacom = 'nacom',
  batab = 'batab',
  holcatte = 'holcatte',
  guerrero = 'guerrero',
  mercenario = 'mercenario'
}

// Helper de migracion
export const convertRangoToMayaRank = (rango: RangoMaya): MayaRank => {
  return rango.toUpperCase() as MayaRank;
};
```

### 3. `gamilit_role`

**TypeScript:**
```typescript
export enum GamilitRole {
  STUDENT = 'student',
  ADMIN_TEACHER = 'admin_teacher',
  SUPER_ADMIN = 'super_admin'
}

export const ROLE_PERMISSIONS: Record<GamilitRole, string[]> = {
  [GamilitRole.STUDENT]: [
    'read:own_profile',
    'read:own_progress',
    'write:own_attempts',
    'write:own_preferences'
  ],
  [GamilitRole.ADMIN_TEACHER]: [
    'read:own_profile',
    'read:classroom_students',
    'write:exercises',
    'write:missions',
    'read:classroom_analytics'
  ],
  [GamilitRole.SUPER_ADMIN]: ['*']
};
```

### 4. `comodin_type`

**TypeScript:**
```typescript
export enum ComodinType {
  PISTAS = 'pistas',
  VISION_LECTORA = 'vision_lectora',
  SEGUNDA_OPORTUNIDAD = 'segunda_oportunidad'
}

export const COMODIN_COSTS: Record<ComodinType, number> = {
  [ComodinType.PISTAS]: 15,
  [ComodinType.VISION_LECTORA]: 25,
  [ComodinType.SEGUNDA_OPORTUNIDAD]: 40
};
```

### 5. `achievement_category`

**TypeScript:**
```typescript
export enum AchievementCategory {
  PROGRESS = 'progress',
  STREAK = 'streak',
  COMPLETION = 'completion',
  SOCIAL = 'social',
  SPECIAL = 'special',
  MASTERY = 'mastery',
  EXPLORATION = 'exploration'
}
```

### 6. `exercise_type` (29 tipos)

**TypeScript:**
```typescript
export enum ExerciseType {
  CRUCIGRAMA = 'crucigrama',
  LINEA_TIEMPO = 'linea_tiempo',
  MAPA_CONCEPTUAL = 'mapa_conceptual',
  EMPAREJAMIENTO = 'emparejamiento',
  SOPA_LETRAS = 'sopa_letras',
  DETECTIVE_TEXTUAL = 'detective_textual',
  CONSTRUCCION_HIPOTESIS = 'construccion_hipotesis',
  PREDICCION_NARRATIVA = 'prediccion_narrativa',
  PUZZLE_CONTEXTO = 'puzzle_contexto',
  RUEDA_INFERENCIAS = 'rueda_inferencias',
  TRIBUNAL_OPINIONES = 'tribunal_opiniones',
  DEBATE_DIGITAL = 'debate_digital',
  ANALISIS_FUENTES = 'analisis_fuentes',
  PODCAST_ARGUMENTATIVO = 'podcast_argumentativo',
  MATRIZ_PERSPECTIVAS = 'matriz_perspectivas',
  VERIFICADOR_FAKE_NEWS = 'verificador_fake_news',
  INFOGRAFIA_INTERACTIVA = 'infografia_interactiva',
  QUIZ_TIKTOK = 'quiz_tiktok',
  NAVEGACION_HIPERTEXTUAL = 'navegacion_hipertextual',
  ANALISIS_MEMES = 'analisis_memes',
  DIARIO_INTERACTIVO = 'diario_interactivo',
  RESUMEN_VISUAL = 'resumen_visual',
  CAPSULA_TIEMPO = 'capsula_tiempo',
  COMPRENSION_AUDITIVA = 'comprension_auditiva',
  COLLAGE_DIGITAL = 'collage_digital',
  TEXTO_MOVIMIENTO = 'texto_movimiento',
  CALL_TO_ACTION = 'call_to_action',
  VERDADERO_FALSO = 'verdadero_falso',
  COMPLETAR_ESPACIOS = 'completar_espacios'
}
```

### 7. Otros ENUMs

**TypeScript:**
```typescript
export enum UserStatus {
  ACTIVE = 'active',
  INACTIVE = 'inactive',
  SUSPENDED = 'suspended',
  PENDING = 'pending'
}

export enum ContentStatus {
  DRAFT = 'draft',
  PUBLISHED = 'published',
  ARCHIVED = 'archived',
  REVIEWING = 'reviewing'
}

export enum ProgressStatus {
  NOT_STARTED = 'not_started',
  IN_PROGRESS = 'in_progress',
  COMPLETED = 'completed',
  REVIEWED = 'reviewed',
  MASTERED = 'mastered'
}

export enum NotificationType {
  INFO = 'info',
  SUCCESS = 'success',
  WARNING = 'warning',
  ERROR = 'error',
  ACHIEVEMENT = 'achievement',
  PROGRESS = 'progress',
  SOCIAL = 'social',
  REMINDER = 'reminder'
}

export enum TransactionType {
  EARNED_EXERCISE = 'earned_exercise',
  EARNED_ACHIEVEMENT = 'earned_achievement',
  EARNED_DAILY_BONUS = 'earned_daily_bonus',
  EARNED_RANK_PROMOTION = 'earned_rank_promotion',
  SPENT_HINT = 'spent_hint',
  SPENT_UNLOCK_CONTENT = 'spent_unlock_content',
  SPENT_CUSTOMIZATION = 'spent_customization',
  REFUND = 'refund',
  ADMIN_ADJUSTMENT = 'admin_adjustment',
  GIFT = 'gift'
}
```

---

## Interfaces de Tablas

### Tablas Nuevas (2025-10-28)

#### 1. `achievement_categories`

```typescript
export interface AchievementCategory {
  id: string; // UUID
  name: string;
  description: string | null;
  icon_url: string | null;
  display_order: number;
  is_active: boolean;
  created_at: Date;
  updated_at: Date;
}

// DTO para crear
export interface CreateAchievementCategoryDTO {
  name: string;
  description?: string;
  icon_url?: string;
  display_order?: number;
}

// DTO para actualizar
export interface UpdateAchievementCategoryDTO {
  description?: string;
  icon_url?: string;
  display_order?: number;
  is_active?: boolean;
}
```

#### 2. `active_boosts` (Propuesta)

```typescript
export interface ActiveBoost {
  id: string;
  user_id: string;
  boost_type: 'xp_multiplier' | 'coins_multiplier' | 'streak_protection';
  multiplier: number;
  started_at: Date;
  expires_at: Date;
  source: 'achievement' | 'purchase' | 'event' | 'admin';
  is_active: boolean;
  metadata?: Record<string, any>;
  created_at: Date;
}

export interface CreateBoostDTO {
  user_id: string;
  boost_type: string;
  multiplier: number;
  duration_hours: number;
  source: string;
}
```

#### 3. `inventory_transactions` (Propuesta)

```typescript
export interface InventoryTransaction {
  id: string;
  user_id: string;
  item_type: ComodinType;
  action: 'purchase' | 'use' | 'refund' | 'gift';
  quantity: number;
  cost_ml_coins: number | null;
  balance_before: number;
  balance_after: number;
  reference_id?: string; // exercise_id si action = 'use'
  transaction_at: Date;
}

export interface PurchaseInventoryDTO {
  item_type: ComodinType;
  quantity: number;
}

export interface UseInventoryDTO {
  item_type: ComodinType;
  exercise_id: string;
}
```

#### 4. `user_preferences` (Propuesta)

```typescript
export interface UserPreferences {
  id: string;
  user_id: string;
  theme: 'light' | 'dark' | 'auto';
  language: string; // 'es_MX', 'en_US', etc.
  notifications_enabled: boolean;
  email_notifications: boolean;
  push_notifications: boolean;
  sound_effects: boolean;
  music_enabled: boolean;
  accessibility_settings: AccessibilitySettings;
  privacy_settings: PrivacySettings;
  tutorial_completed: boolean;
  preferred_difficulty: 'beginner' | 'intermediate' | 'advanced';
  created_at: Date;
  updated_at: Date;
}

export interface AccessibilitySettings {
  high_contrast: boolean;
  font_size: 'small' | 'medium' | 'large' | 'xlarge';
  screen_reader: boolean;
  reduced_motion: boolean;
}

export interface PrivacySettings {
  show_profile: boolean;
  show_progress: boolean;
  show_in_leaderboard: boolean;
  allow_friend_requests: boolean;
}

export interface UpdatePreferencesDTO {
  theme?: string;
  language?: string;
  notifications_enabled?: boolean;
  accessibility_settings?: Partial<AccessibilitySettings>;
  privacy_settings?: Partial<PrivacySettings>;
}
```

#### 5. `scheduled_missions` (Propuesta)

```typescript
export interface ScheduledMission {
  id: string;
  teacher_id: string;
  classroom_id: string;
  mission_template_id: string;
  scheduled_start: Date;
  scheduled_end: Date;
  auto_assign: boolean;
  target_students: string[]; // UUID[]
  recurrence_pattern: 'daily' | 'weekly' | 'custom' | null;
  is_active: boolean;
  metadata?: Record<string, any>;
  created_at: Date;
  updated_at: Date;
}

export interface CreateScheduledMissionDTO {
  classroom_id: string;
  mission_template_id: string;
  scheduled_start: Date;
  scheduled_end: Date;
  auto_assign?: boolean;
  target_students?: string[];
  recurrence_pattern?: string;
}
```

### Tablas Existentes (Actualizadas)

#### `modules`

```typescript
export interface Module {
  id: string;
  tenant_id: string;
  title: string;
  description: string | null;
  content: Record<string, any> | null; // JSONB
  order_index: number;
  difficulty_level: 'beginner' | 'intermediate' | 'advanced';
  grade_levels: string[];
  subjects: string[];
  learning_objectives: string[];
  competencies: string[];
  skills_developed: string[];
  prerequisites: string[]; // UUID[]

  // ACTUALIZADOS (2025-10-28)
  maya_rank_required: MayaRank | null; // Antes: rango_maya_required
  maya_rank_granted: MayaRank | null;  // Antes: rango_maya_granted

  xp_reward: number;
  ml_coins_reward: number;
  status: ContentStatus;
  is_published: boolean;
  version: number;
  created_at: Date;
  updated_at: Date;
}
```

#### `user_ranks`

```typescript
export interface UserRank {
  id: string;
  user_id: string;
  tenant_id: string;

  // ACTUALIZADO (2025-10-28)
  current_rank: MayaRank; // Antes: rango_maya

  previous_rank: MayaRank | null;
  promoted_at: Date | null;
  is_current: boolean;
  rank_progress_percentage: number;
  modules_completed: number;
  xp_at_promotion: number;
  ml_coins_bonus: number | null;
  created_at: Date;
  updated_at: Date;
}
```

#### `achievements`

```typescript
export interface Achievement {
  id: string;
  tenant_id: string;

  // NUEVO (2025-10-28)
  category_id: string | null; // FK to achievement_categories

  title: string;
  description: string;
  icon_url: string | null;
  category: AchievementCategory; // ENUM (deprecado en favor de category_id)
  rarity: 'common' | 'rare' | 'epic' | 'legendary';
  conditions: AchievementConditions; // JSONB
  rewards: AchievementRewards; // JSONB
  is_active: boolean;
  is_repeatable: boolean;
  max_completions: number | null;
  created_at: Date;
  updated_at: Date;
}

export interface AchievementConditions {
  type: 'progress' | 'streak' | 'completion' | 'social';
  requirements: Record<string, any>;
}

export interface AchievementRewards {
  ml_coins: number;
  xp: number;
  badge?: string;
  boost?: {
    type: string;
    multiplier: number;
    duration_hours: number;
  };
}
```

---

## Helpers y Utilities

### Conversion de Fechas

```typescript
// PostgreSQL TIMESTAMPTZ a Date
export const parseTimestamp = (timestamp: string | Date): Date => {
  return timestamp instanceof Date ? timestamp : new Date(timestamp);
};

// Date a formato ISO para PostgreSQL
export const formatDateForDB = (date: Date): string => {
  return date.toISOString();
};
```

### Validacion de UUID

```typescript
export const isValidUUID = (uuid: string): boolean => {
  const uuidRegex = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
  return uuidRegex.test(uuid);
};
```

### Manejo de JSONB

```typescript
// Parsear JSONB de PostgreSQL
export const parseJSONB = <T = any>(jsonb: string | object | null): T | null => {
  if (!jsonb) return null;
  if (typeof jsonb === 'object') return jsonb as T;
  try {
    return JSON.parse(jsonb) as T;
  } catch {
    return null;
  }
};

// Stringify para JSONB
export const stringifyForJSONB = (obj: any): string => {
  return JSON.stringify(obj);
};
```

### Type Guards

```typescript
export const isStudent = (role: GamilitRole): boolean => {
  return role === GamilitRole.STUDENT;
};

export const isTeacher = (role: GamilitRole): boolean => {
  return role === GamilitRole.ADMIN_TEACHER;
};

export const isSuperAdmin = (role: GamilitRole): boolean => {
  return role === GamilitRole.SUPER_ADMIN;
};

export const canAccessResource = (
  userRole: GamilitRole,
  requiredRoles: GamilitRole[]
): boolean => {
  return requiredRoles.includes(userRole);
};
```

---

## TypeORM Entities (Ejemplo)

```typescript
import { Entity, Column, PrimaryGeneratedColumn, CreateDateColumn, UpdateDateColumn } from 'typeorm';

@Entity('achievement_categories', { schema: 'gamification_system' })
export class AchievementCategoryEntity {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'varchar', length: 100, unique: true })
  name: string;

  @Column({ type: 'text', nullable: true })
  description: string | null;

  @Column({ type: 'varchar', length: 500, nullable: true })
  icon_url: string | null;

  @Column({ type: 'integer', default: 0 })
  display_order: number;

  @Column({ type: 'boolean', default: true })
  is_active: boolean;

  @CreateDateColumn({ type: 'timestamptz' })
  created_at: Date;

  @UpdateDateColumn({ type: 'timestamptz' })
  updated_at: Date;
}
```

---

## Zod Schemas para Validacion

```typescript
import { z } from 'zod';

export const MayaRankSchema = z.enum([
  'NACOM',
  'BATAB',
  'HOLCATTE',
  'GUERRERO',
  'MERCENARIO'
]);

export const CreateAchievementCategorySchema = z.object({
  name: z.string().min(1).max(100),
  description: z.string().optional(),
  icon_url: z.string().url().optional(),
  display_order: z.number().int().min(0).optional()
});

export const CreateBoostSchema = z.object({
  user_id: z.string().uuid(),
  boost_type: z.enum(['xp_multiplier', 'coins_multiplier', 'streak_protection']),
  multiplier: z.number().min(1.0).max(5.0),
  duration_hours: z.number().int().min(1).max(168), // Max 1 semana
  source: z.enum(['achievement', 'purchase', 'event', 'admin'])
});

export const UpdatePreferencesSchema = z.object({
  theme: z.enum(['light', 'dark', 'auto']).optional(),
  language: z.string().regex(/^[a-z]{2}_[A-Z]{2}$/).optional(),
  notifications_enabled: z.boolean().optional(),
  sound_effects: z.boolean().optional(),
  music_enabled: z.boolean().optional()
});
```

---

## Referencias

- [ARQUITECTURA-BACKEND.md](./ARQUITECTURA-BACKEND.md) - Arquitectura del backend
- [DATABASE-SCHEMA.md](./DATABASE-SCHEMA.md) - Esquema de base de datos
- [API-REFERENCE.md](./API-REFERENCE.md) - Referencia de API
- [FUNCTIONS-REFERENCE.md](./FUNCTIONS-REFERENCE.md) - Funciones PL/pgSQL

---

**Documento generado:** 2025-10-28
**Framework:** NestJS + TypeScript
**Plataforma:** GAMILIT Platform
