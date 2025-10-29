# QUICK REFERENCE - Consistencia DDL-Backend

**Para desarrolladores que necesitan referencia rápida**

---

## 🚨 CRÍTICO - Implementar HOY

### 1. RLS Context NO Funciona

**Problema:** Policies RLS no funcionan, riesgo de seguridad

**Ubicación:** `/src/middleware/auth.middleware.ts`

**Fix (línea ~101):**
```typescript
// ANTES (línea 95-101)
req.user = {
  id: payload.sub,
  email: payload.email,
  role: payload.role,
  tenant_id: payload.tenant_id,
};

// DESPUÉS (agregar estas líneas)
req.user = {
  id: payload.sub,
  email: payload.email,
  role: payload.role,
  tenant_id: payload.tenant_id,
};

// ✅ AGREGAR: Set RLS context
const client = await pool.connect();
try {
  await client.query(`SET LOCAL app.current_user_id = $1`, [payload.sub]);
  req.dbClient = client;
} catch (error) {
  client.release();
  throw error;
}
```

**Tests necesarios:**
```bash
npm run test:integration -- --grep "RLS"
```

---

### 2. Columnas Obsoletas

**Problema:** Backend usa nombres incorrectos

**Ubicación:** `/src/modules/educational/modules.repository.ts`

**Buscar y reemplazar:**
```typescript
// BUSCAR (12 ocurrencias):
rango_maya_required
rango_maya_granted

// REEMPLAZAR POR:
maya_rank_required
maya_rank_granted
```

**Líneas específicas:** 45, 46, 104, 105, 208, 209, 224, 225, 367, 372, 387, 395, 399

**Comando sed (desde raíz backend):**
```bash
sed -i 's/rango_maya_required/maya_rank_required/g' src/modules/educational/modules.repository.ts
sed -i 's/rango_maya_granted/maya_rank_granted/g' src/modules/educational/modules.repository.ts
```

---

## 📝 Types Faltantes - Referencia Rápida

### Crear: `/src/shared/types/database.types.ts`

```typescript
/**
 * Database Types - Generated from schema
 * Sync with: /docs/03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md
 */

// ============================================================================
// SCHEMA: progress_tracking (ALTA PRIORIDAD)
// ============================================================================

export interface ModuleProgress {
  id: string;
  user_id: string;
  module_id: string;
  status: 'not_started' | 'in_progress' | 'completed' | 'reviewed' | 'mastered';
  progress_percentage: number;
  completed_exercises: number;
  total_exercises: number;
  time_spent: string; // PostgreSQL interval
  last_activity_at: Date;
  started_at: Date;
  completed_at?: Date;
  created_at: Date;
  updated_at: Date;
}

export interface LearningSession {
  id: string;
  user_id: string;
  module_id: string;
  started_at: Date;
  ended_at?: Date;
  duration?: string; // interval
  exercises_attempted: number;
  exercises_completed: number;
  total_xp_earned: number;
  ml_coins_earned: number;
  metadata?: any; // jsonb
  created_at: Date;
}

export interface ExerciseAttempt {
  id: string;
  user_id: string;
  exercise_id: string;
  session_id?: string;
  attempt_number: number;
  started_at: Date;
  completed_at?: Date;
  time_spent?: string; // interval
  is_correct: boolean;
  score: number;
  max_score: number;
  powerups_used?: string[]; // text[]
  hints_used: number;
  metadata?: any; // jsonb
  created_at: Date;
}

export interface ExerciseSubmission {
  id: string;
  user_id: string;
  attempt_id: string;
  exercise_id: string;
  answer_data: any; // jsonb
  is_correct: boolean;
  score: number;
  max_score: number;
  feedback?: string;
  teacher_review?: any; // jsonb
  submitted_at: Date;
  reviewed_at?: Date;
  created_at: Date;
  updated_at: Date;
}

// ============================================================================
// SCHEMA: social_features (ALTA PRIORIDAD)
// ============================================================================

export interface School {
  id: string;
  tenant_id: string;
  name: string;
  code: string;
  location?: string;
  principal_name?: string;
  contact_email?: string;
  contact_phone?: string;
  metadata?: any; // jsonb
  created_at: Date;
  updated_at: Date;
}

export interface Classroom {
  id: string;
  tenant_id: string;
  school_id?: string;
  teacher_id: string;
  name: string;
  code: string;
  grade_level?: string;
  subject?: string;
  description?: string;
  max_students?: number;
  member_count: number;
  is_active: boolean;
  metadata?: any; // jsonb
  created_at: Date;
  updated_at: Date;
}

export interface ClassroomMember {
  id: string;
  classroom_id: string;
  student_id: string;
  joined_at: Date;
  status: 'active' | 'inactive';
  role?: 'student' | 'assistant';
  metadata?: any; // jsonb
}

export interface Team {
  id: string;
  classroom_id: string;
  name: string;
  description?: string;
  leader_id?: string;
  max_members?: number;
  member_count: number;
  total_xp: number;
  created_at: Date;
  updated_at: Date;
}

export interface TeamMember {
  id: string;
  team_id: string;
  student_id: string;
  role: 'leader' | 'member';
  joined_at: Date;
}

export interface TeamChallenge {
  id: string;
  classroom_id: string;
  name: string;
  description?: string;
  challenge_type: string;
  requirements?: any; // jsonb
  rewards?: any; // jsonb
  start_date: Date;
  end_date: Date;
  is_active: boolean;
  created_at: Date;
  updated_at: Date;
}

export interface Friendship {
  id: string;
  user_id: string;
  friend_id: string;
  status: 'pending' | 'accepted' | 'rejected' | 'blocked';
  requested_at: Date;
  accepted_at?: Date;
}

// ============================================================================
// SCHEMA: gamification_system (completar faltantes)
// ============================================================================

export interface UserRank {
  id: string;
  user_id: string;
  rank: 'NACOM' | 'BATAB' | 'HOLCATTE' | 'GUERRERO' | 'MERCENARIO';
  achieved_at: Date;
  xp_at_achievement: number;
  modules_completed: number;
  ml_coins_bonus: number;
  certificate_url?: string;
  badge_url?: string;
  metadata?: any; // jsonb
}

export interface ComodinesInventory {
  id: string;
  user_id: string;
  pistas_available: number;
  pistas_purchased_total: number;
  pistas_used_total: number;
  vision_lectora_available: number;
  vision_lectora_purchased_total: number;
  vision_lectora_used_total: number;
  segunda_oportunidad_available: number;
  segunda_oportunidad_purchased_total: number;
  segunda_oportunidad_used_total: number;
  last_purchase_at?: Date;
  last_use_at?: Date;
  created_at: Date;
  updated_at: Date;
}

export interface Mission {
  id: string;
  tenant_id?: string;
  title: string;
  description: string;
  mission_type: string;
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  requirements: any; // jsonb
  rewards: any; // jsonb
  start_date?: Date;
  end_date?: Date;
  is_active: boolean;
  is_repeatable: boolean;
  cooldown_hours?: number;
  target_count?: number;
  order_index: number;
  icon?: string;
  metadata?: any; // jsonb
  created_at: Date;
  updated_at: Date;
}

export interface LeaderboardMetadata {
  id: string;
  leaderboard_type: string;
  period: 'daily' | 'weekly' | 'monthly' | 'all_time';
  display_name: string;
  description?: string;
  metric_field: string;
  sort_order: 'asc' | 'desc';
  min_entries?: number;
  max_entries?: number;
  is_active: boolean;
  refresh_interval?: string; // interval
  metadata?: any; // jsonb
}

// ============================================================================
// MEJORAR Types Existentes
// ============================================================================

// Agregar a UserStats existente en /src/shared/types/index.ts:
export interface UserStatsComplete extends UserStats {
  xp_to_next_level: number;
  ml_coins_earned_today: number;
  days_active_total: number;
  weekly_time_spent: string; // interval
  monthly_xp: number;
  weekly_exercises: number;
}
```

---

## 🔧 Function Wrappers - Template

### Template Base

```typescript
// /src/modules/gamification/ranks.repository.ts

import { Pool } from 'pg';

export class RanksRepository {
  constructor(private pool: Pool) {}

  /**
   * Get user rank requirements
   * Wrapper for: gamification_system.get_user_rank_requirements()
   */
  async getUserRankRequirements(userId: string): Promise<RankRequirements> {
    const result = await this.pool.query(
      'SELECT * FROM gamification_system.get_user_rank_requirements($1)',
      [userId]
    );

    if (!result.rows[0]) {
      throw new Error(`Rank requirements not found for user ${userId}`);
    }

    return result.rows[0];
  }

  /**
   * Calculate XP for next level
   * Wrapper for: gamification_system.calculate_xp_for_next_level()
   */
  async calculateXpForNextLevel(currentLevel: number): Promise<number> {
    const result = await this.pool.query(
      'SELECT gamification_system.calculate_xp_for_next_level($1) as xp_needed',
      [currentLevel]
    );
    return result.rows[0].xp_needed;
  }
}

// Interface para tipos de retorno
export interface RankRequirements {
  rank: string;
  xp_required: number;
  modules_required: number;
  ml_coins_threshold: number;
  achievements_required: number;
  minimum_score: number;
}
```

---

## 🧪 Tests Mínimos Requeridos

### RLS Context Test

```typescript
// /src/__tests__/integration/rls-context.test.ts

describe('RLS Context', () => {
  it('should set user context in middleware', async () => {
    const token = generateTestToken(testUser.id);

    const response = await request(app)
      .get('/api/gamification/user-stats')
      .set('Authorization', `Bearer ${token}`);

    expect(response.status).toBe(200);
    expect(response.body.data.user_id).toBe(testUser.id);
  });

  it('should prevent access to other users data', async () => {
    const token = generateTestToken(testUser.id);

    const response = await request(app)
      .get(`/api/gamification/user-stats/${otherUser.id}`)
      .set('Authorization', `Bearer ${token}`);

    expect(response.status).toBe(403);
  });
});
```

### Modules Repository Test

```typescript
// /src/modules/educational/__tests__/modules.repository.test.ts

describe('Modules Repository', () => {
  it('should fetch modules with correct column names', async () => {
    const modules = await modulesRepository.getAllModules();

    expect(modules.modules).toBeDefined();
    expect(modules.modules[0]).toHaveProperty('mayaRankRequired'); // ✓ No rango_maya
    expect(modules.modules[0]).toHaveProperty('mayaRankGranted');
  });
});
```

---

## 📊 Prioridades

### Esta Semana (CRÍTICO)
```
□ RLS Context middleware         [3-5h]
□ Fix columnas rango_maya        [30min]
□ Tests de integración RLS       [1h]
```

### Próximas 2 Semanas (ALTO)
```
□ Types progress_tracking        [3-4h]
□ Types social_features          [4-5h]
□ Wrapper get_user_rank_requirements  [2h]
□ Tests de types                 [2h]
```

---

## 🔗 Links Útiles

- **Reporte completo:** `CONSISTENCY-REPORT.md`
- **Checklist tracking:** `IMPLEMENTATION-CHECKLIST.md`
- **Resumen ejecutivo:** `EXECUTIVE-SUMMARY.md`
- **Esquema BD:** `/docs/03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md`

---

## 💡 Tips

### Generar Types Automáticamente (futuro)

```bash
# TODO: Implementar script
npm run generate:types
```

### Validar Types vs BD

```typescript
// TODO: Implementar script de validación
npm run db:validate-types
```

### Ver Tablas sin Types

```bash
# Buscar TODO comments
grep -r "TODO.*interface" src/shared/types/
```

---

## ❓ FAQ Rápido

**¿Por qué no compila después de fix?**
→ Regenerar dist: `npm run build`

**¿Cómo testear RLS?**
→ `npm run test:integration -- --grep "RLS"`

**¿Dónde está el schema de BD?**
→ `/docs/03-desarrollo/base-de-datos/backup-ddl/`

**¿Qué hacer si query falla?**
→ Verificar nombre de columnas en `ESQUEMA-COMPLETO.md`

---

**Última actualización:** 2025-10-28
