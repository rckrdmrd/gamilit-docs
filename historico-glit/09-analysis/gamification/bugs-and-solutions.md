# BUGS CRÍTICOS DEL SISTEMA DE GAMIFICACIÓN
## PROYECTO GLIT - Guía de Corrección Urgente

**Fecha**: 2025-10-20
**Versión**: 1.0
**Prioridad**: CRÍTICA - Requiere atención inmediata

---

## TABLA DE CONTENIDOS

1. [Resumen de Bugs Críticos](#resumen-de-bugs-críticos)
2. [Bug #1: Multiplicadores de Rango No Aplicados](#bug-1-multiplicadores-de-rango-no-aplicados)
3. [Bug #2: Reset Diario de Coins No Funciona](#bug-2-reset-diario-de-coins-no-funciona)
4. [Bug #3: Streaks Indefinidos](#bug-3-streaks-indefinidos)
5. [Bug #4: Leaderboards Estáticos](#bug-4-leaderboards-estáticos)
6. [Bug #5: Achievements No Se Desbloquean](#bug-5-achievements-no-se-desbloquean)
7. [Bug #6: Promoción de Rango Manual](#bug-6-promoción-de-rango-manual)
8. [Bug #7: Desconexión Ejercicio-Gamificación (BLOQUEANTE)](#bug-7-desconexión-ejercicio-gamificación)
9. [Bug #8: API Mock Data Siempre Activo](#bug-8-api-mock-data-siempre-activo)
10. [Bug #9: Sin Sincronización Backend](#bug-9-sin-sincronización-backend)
11. [Orden de Corrección Recomendado](#orden-de-corrección-recomendado)

---

## RESUMEN DE BUGS CRÍTICOS

| ID | Descripción | Componente | Severidad | Impacto | Tiempo Fix |
|----|-------------|------------|-----------|---------|------------|
| **#1** | Multiplicadores no aplicados | Backend + BD | 🔴 CRÍTICA | 100% usuarios | 2-3 horas |
| **#2** | Reset diario no funciona | Backend | 🔴 CRÍTICA | Economía rota | 1-2 horas |
| **#3** | Streaks indefinidos | Backend | 🔴 ALTA | Rachas incorrectas | 2-3 horas |
| **#4** | Leaderboards estáticos | Backend | 🔴 ALTA | Rankings no actualizan | 3-4 horas |
| **#5** | Achievements no desbloquean | Backend | 🔴 CRÍTICA | 0% logros | 4-5 horas |
| **#6** | Promoción manual | Backend | 🔴 CRÍTICA | Rangos no suben | 1-2 horas |
| **#7** | Ejercicio-Gamificación desconectados | Frontend | 🔴 BLOQUEANTE | Sistema no funcional | 3-4 horas |
| **#8** | Mock data siempre activo | Frontend | 🔴 BLOQUEANTE | No usa backend | 30 min |
| **#9** | Sin sincronización backend | Frontend | 🔴 BLOQUEANTE | Datos no persisten | 3-4 horas |

**Total tiempo estimado**: 20-27 horas (2.5-3.5 días de desarrollo)

---

## BUG #1: Multiplicadores de Rango No Aplicados

### 📋 Descripción

Los multiplicadores de rango Maya (NACOM 1.0x → MERCENARIO 2.0x) **NO se aplican** al otorgar ML Coins. Todos los usuarios reciben la misma cantidad sin importar su rango.

### 🎯 Impacto

- **Usuarios afectados**: 100%
- **Severidad**: CRÍTICA
- **Economía**: Completamente desbalanceada
- **Motivación**: Rangos superiores no tienen ventaja

**Ejemplo**:
- Usuario NACOM completa ejercicio → **20 ML** ✓
- Usuario MERCENARIO completa ejercicio → **20 ML** ❌ (debería recibir **40 ML**)

### 📍 Ubicación del Bug

#### Base de Datos
**Archivo**: `/home/isem/workspace/projects/glit/database/clean_ddl/10_functions.sql`
**Líneas**: 120-145

```sql
CREATE OR REPLACE FUNCTION award_ml_coins(
  p_user_id UUID,
  p_amount INTEGER,
  p_source TEXT
) RETURNS VOID AS $$
BEGIN
  -- ❌ BUG: No consulta rank_multiplier
  UPDATE gamification_system.user_stats
  SET
    ml_coins = ml_coins + p_amount,  -- ❌ Usa p_amount directo
    ml_coins_earned_today = ml_coins_earned_today + p_amount,
    ml_coins_lifetime = ml_coins_lifetime + p_amount
  WHERE user_id = p_user_id;

  INSERT INTO gamification_system.ml_coins_transactions (
    user_id, amount, transaction_type, source
  ) VALUES (p_user_id, p_amount, 'earn', p_source);
END;
$$ LANGUAGE plpgsql;
```

#### Backend
**Archivo**: `/home/isem/workspace/projects/glit/backend/src/gamification/coins/coins.service.ts`
**Líneas**: 63-83

```typescript
async earnCoins(
  userId: string,
  amount: number,
  source: string
): Promise<void> {
  // ❌ BUG: Llama directamente con 'amount' sin consultar multiplicador
  await this.coinsRepository.addCoins(userId, amount, source);
}
```

### ✅ Solución

#### Opción 1: Corregir en Base de Datos (Recomendado)

```sql
CREATE OR REPLACE FUNCTION award_ml_coins(
  p_user_id UUID,
  p_amount INTEGER,
  p_source TEXT
) RETURNS VOID AS $$
DECLARE
  v_multiplier DECIMAL(3,2);
  v_final_amount INTEGER;
BEGIN
  -- ✅ Obtener multiplicador del rango actual
  SELECT rank_multiplier INTO v_multiplier
  FROM gamification_system.user_stats
  WHERE user_id = p_user_id;

  -- ✅ Aplicar multiplicador
  v_final_amount := FLOOR(p_amount * v_multiplier);

  -- Actualizar balance
  UPDATE gamification_system.user_stats
  SET
    ml_coins = ml_coins + v_final_amount,
    ml_coins_earned_today = ml_coins_earned_today + v_final_amount,
    ml_coins_lifetime = ml_coins_lifetime + v_final_amount
  WHERE user_id = p_user_id;

  -- Registrar transacción con monto original y multiplicado
  INSERT INTO gamification_system.ml_coins_transactions (
    user_id,
    amount,
    transaction_type,
    source,
    metadata  -- Añadir campo para tracking
  ) VALUES (
    p_user_id,
    v_final_amount,
    'earn',
    p_source,
    jsonb_build_object(
      'base_amount', p_amount,
      'multiplier', v_multiplier,
      'final_amount', v_final_amount
    )
  );
END;
$$ LANGUAGE plpgsql;
```

#### Opción 2: Corregir en Backend

```typescript
// coins.service.ts
async earnCoins(
  userId: string,
  baseAmount: number,
  source: string
): Promise<void> {
  // ✅ Obtener multiplicador del rango actual
  const userRank = await this.ranksService.getCurrentRank(userId);
  const multiplier = userRank.multiplier;

  // ✅ Aplicar multiplicador
  const finalAmount = Math.floor(baseAmount * multiplier);

  // Guardar con metadata
  await this.coinsRepository.addCoins(userId, finalAmount, source, {
    base_amount: baseAmount,
    multiplier: multiplier,
    final_amount: finalAmount
  });

  // Log para debugging
  this.logger.log(
    `Awarded ${finalAmount} ML Coins to user ${userId} ` +
    `(base: ${baseAmount} × ${multiplier})`
  );
}
```

### 🧪 Prueba de Validación

```typescript
// test: coins-multiplier.spec.ts
describe('ML Coins Multiplier', () => {
  it('should apply NACOM multiplier (1.0x)', async () => {
    const userId = 'nacom-user-id';
    await service.earnCoins(userId, 20, 'exercise_completion');
    const balance = await service.getBalance(userId);
    expect(balance.current).toBe(20); // 20 × 1.0
  });

  it('should apply MERCENARIO multiplier (2.0x)', async () => {
    const userId = 'mercenario-user-id';
    await service.earnCoins(userId, 20, 'exercise_completion');
    const balance = await service.getBalance(userId);
    expect(balance.current).toBe(40); // 20 × 2.0
  });
});
```

### ⏱️ Tiempo Estimado
- **Corrección BD**: 1 hora
- **Corrección Backend**: 1 hora
- **Testing**: 30 min
- **Despliegue**: 30 min
- **Total**: 2-3 horas

### 📊 Prioridad: **P0 - CRÍTICA**

---

## BUG #2: Reset Diario de Coins No Funciona

### 📋 Descripción

El campo `ml_coins_earned_today` **nunca se resetea** a 0 cada día. El método `resetDailyEarnings()` existe pero **no hay CRON job** que lo ejecute.

### 🎯 Impacto

- **Afecta**: Límites diarios de earnings
- **Severidad**: CRÍTICA
- **Consecuencia**: Acumulación indefinida, límites rotos

### 📍 Ubicación del Bug

**Archivo**: `/home/isem/workspace/projects/glit/backend/src/gamification/coins/coins.service.ts`

```typescript
// ✅ Método existe
async resetDailyEarnings(): Promise<void> {
  await this.db.query(`
    UPDATE gamification_system.user_stats
    SET ml_coins_earned_today = 0,
        exercises_completed_this_week = 0
  `);
}

// ❌ Pero NO hay CRON que lo llame
```

### ✅ Solución

#### Crear CRON Job

**Archivo nuevo**: `/home/isem/workspace/projects/glit/backend/src/gamification/cron/coins-daily-reset.cron.ts`

```typescript
import { Injectable, Logger } from '@nestjs/common';
import { Cron, CronExpression } from '@nestjs/schedule';
import { CoinsService } from '../coins/coins.service';

@Injectable()
export class CoinsDailyResetCron {
  private readonly logger = new Logger(CoinsDailyResetCron.name);

  constructor(private readonly coinsService: CoinsService) {}

  @Cron('0 0 * * *', {
    name: 'daily-coins-reset',
    timeZone: 'UTC'
  })
  async handleDailyReset() {
    this.logger.log('Starting daily ML Coins reset...');

    try {
      await this.coinsService.resetDailyEarnings();
      this.logger.log('Daily ML Coins reset completed successfully');
    } catch (error) {
      this.logger.error('Failed to reset daily ML Coins', error.stack);
      // Enviar alerta a monitoring
    }
  }

  // Reset semanal adicional
  @Cron('0 0 * * 1', {
    name: 'weekly-exercises-reset',
    timeZone: 'UTC'
  })
  async handleWeeklyReset() {
    this.logger.log('Starting weekly exercises reset...');

    try {
      await this.db.query(`
        UPDATE gamification_system.user_stats
        SET exercises_completed_this_week = 0
      `);
      this.logger.log('Weekly exercises reset completed');
    } catch (error) {
      this.logger.error('Failed to reset weekly exercises', error.stack);
    }
  }
}
```

#### Registrar en Módulo

**Archivo**: `/home/isem/workspace/projects/glit/backend/src/gamification/gamification.module.ts`

```typescript
import { Module } from '@nestjs/common';
import { ScheduleModule } from '@nestjs/schedule';
import { CoinsDailyResetCron } from './cron/coins-daily-reset.cron';

@Module({
  imports: [
    ScheduleModule.forRoot(), // ✅ Activar scheduler
  ],
  providers: [
    CoinsService,
    CoinsDailyResetCron, // ✅ Registrar CRON
  ],
})
export class GamificationModule {}
```

### 🧪 Prueba de Validación

```typescript
// Ejecutar manualmente el CRON
await app.get(CoinsDailyResetCron).handleDailyReset();

// Verificar reset
const stats = await db.query(`
  SELECT ml_coins_earned_today
  FROM gamification_system.user_stats
  LIMIT 10
`);
expect(stats.every(s => s.ml_coins_earned_today === 0)).toBe(true);
```

### ⏱️ Tiempo Estimado: **1-2 horas**

### 📊 Prioridad: **P0 - CRÍTICA**

---

## BUG #3: Streaks Indefinidos

### 📋 Descripción

Las rachas de actividad (`current_streak`) **no se resetean** cuando un usuario está inactivo por más de 24 horas. El campo se incrementa manualmente pero nunca se decrementa.

### 🎯 Impacto

- **Afecta**: Sistema de streaks y misiones
- **Severidad**: ALTA
- **Consecuencia**: Rachas incorrectas, bonus injustificados

### 📍 Ubicación del Bug

**Archivo**: `/home/isem/workspace/projects/glit/backend/src/gamification/missions/missions.repository.ts`

```typescript
async getUserMissions(userId: string): Promise<UserMission[]> {
  return missions.map(m => ({
    ...m,
    currentStreak: 0,  // ❌ Hardcoded, no se calcula realmente
  }));
}
```

### ✅ Solución

#### Función de Cálculo de Streaks

```typescript
// activities.service.ts
async calculateCurrentStreak(userId: string): Promise<number> {
  const stats = await this.db.query(`
    SELECT last_activity_at, current_streak
    FROM gamification_system.user_stats
    WHERE user_id = $1
  `, [userId]);

  const lastActivity = new Date(stats.last_activity_at);
  const now = new Date();
  const hoursSinceActivity = (now - lastActivity) / (1000 * 60 * 60);

  // Si más de 24 horas inactivo, reset
  if (hoursSinceActivity > 24) {
    await this.db.query(`
      UPDATE gamification_system.user_stats
      SET current_streak = 0
      WHERE user_id = $1
    `, [userId]);
    return 0;
  }

  return stats.current_streak;
}

// Incrementar streak al registrar actividad
async logActivity(userId: string): Promise<void> {
  const lastActivity = await this.getLastActivityDate(userId);
  const now = new Date();
  const daysSinceLast = Math.floor((now - lastActivity) / (1000 * 60 * 60 * 24));

  if (daysSinceLast === 1) {
    // Día consecutivo: incrementar
    await this.db.query(`
      UPDATE gamification_system.user_stats
      SET
        current_streak = current_streak + 1,
        best_streak = GREATEST(best_streak, current_streak + 1),
        last_activity_at = NOW()
      WHERE user_id = $1
    `, [userId]);
  } else if (daysSinceLast === 0) {
    // Mismo día: solo actualizar timestamp
    await this.db.query(`
      UPDATE gamification_system.user_stats
      SET last_activity_at = NOW()
      WHERE user_id = $1
    `, [userId]);
  } else {
    // Racha rota: reset
    await this.db.query(`
      UPDATE gamification_system.user_stats
      SET
        current_streak = 1,
        last_activity_at = NOW()
      WHERE user_id = $1
    `, [userId]);
  }
}
```

#### CRON para Verificación

```typescript
@Cron('0 */6 * * *')  // Cada 6 horas
async checkInactiveStreaks() {
  this.logger.log('Checking inactive streaks...');

  await this.db.query(`
    UPDATE gamification_system.user_stats
    SET current_streak = 0
    WHERE last_activity_at < NOW() - INTERVAL '24 hours'
      AND current_streak > 0
  `);
}
```

### ⏱️ Tiempo Estimado: **2-3 horas**

### 📊 Prioridad: **P1 - ALTA**

---

## BUG #4: Leaderboards Estáticos

### 📋 Descripción

Los rankings en leaderboards se calculan en **tiempo real** cada vez que se consultan, y los campos JSONB de rankings **nunca se actualizan**. Esto causa:
1. Performance degradado
2. Rankings desactualizados en perfil de usuario

### 🎯 Impacto

- **Afecta**: Performance y UX
- **Severidad**: ALTA
- **Consecuencia**: Queries lentas, rankings incorrectos

### 📍 Ubicación del Bug

**Archivo**: `/home/isem/workspace/projects/glit/backend/src/gamification/leaderboards/leaderboards.service.ts`

```typescript
async getGlobalLeaderboard(limit: number = 100): Promise<LeaderboardEntry[]> {
  // ❌ Query en tiempo real - LENTO
  const rankings = await this.db.query(`
    SELECT user_id, total_xp, ml_coins, current_rank
    FROM gamification_system.user_stats
    ORDER BY total_xp DESC
    LIMIT $1
  `, [limit]);

  return rankings;
}
```

### ✅ Solución

#### Crear Tabla Materializada

```sql
-- Tabla de leaderboards precalculados
CREATE TABLE IF NOT EXISTS gamification_system.leaderboards_cache (
  leaderboard_type VARCHAR(50) NOT NULL,  -- 'global', 'school_X', 'classroom_Y', 'weekly'
  user_id UUID NOT NULL,
  position INTEGER NOT NULL,
  total_xp INTEGER,
  ml_coins INTEGER,
  current_rank gamilit.rango_maya,
  school_id UUID,
  classroom_id UUID,
  week_start_date DATE,
  calculated_at TIMESTAMPTZ DEFAULT NOW(),

  PRIMARY KEY (leaderboard_type, user_id)
);

CREATE INDEX idx_leaderboards_position ON gamification_system.leaderboards_cache(leaderboard_type, position);
CREATE INDEX idx_leaderboards_user ON gamification_system.leaderboards_cache(user_id);
```

#### Función de Actualización

```typescript
// leaderboards.service.ts
async refreshGlobalLeaderboard(): Promise<void> {
  this.logger.log('Refreshing global leaderboard...');

  // Calcular ranking
  const rankings = await this.db.query(`
    WITH ranked_users AS (
      SELECT
        user_id,
        total_xp,
        ml_coins,
        current_rank,
        ROW_NUMBER() OVER (ORDER BY total_xp DESC) as position
      FROM gamification_system.user_stats
    )
    SELECT * FROM ranked_users
    WHERE position <= 1000
  `);

  // Actualizar caché
  await this.db.query(`
    DELETE FROM gamification_system.leaderboards_cache
    WHERE leaderboard_type = 'global'
  `);

  for (const entry of rankings) {
    await this.db.query(`
      INSERT INTO gamification_system.leaderboards_cache
        (leaderboard_type, user_id, position, total_xp, ml_coins, current_rank)
      VALUES ('global', $1, $2, $3, $4, $5)
    `, [entry.user_id, entry.position, entry.total_xp, entry.ml_coins, entry.current_rank]);
  }

  this.logger.log(`Global leaderboard refreshed: ${rankings.length} users`);
}

// Obtener desde caché
async getGlobalLeaderboard(limit: number = 100): Promise<LeaderboardEntry[]> {
  return await this.db.query(`
    SELECT * FROM gamification_system.leaderboards_cache
    WHERE leaderboard_type = 'global'
    ORDER BY position ASC
    LIMIT $1
  `, [limit]);
}
```

#### CRON de Actualización

```typescript
@Cron('0 * * * *')  // Cada hora
async refreshAllLeaderboards() {
  await this.refreshGlobalLeaderboard();
  await this.refreshSchoolLeaderboards();
  await this.refreshWeeklyLeaderboard();
}
```

### ⏱️ Tiempo Estimado: **3-4 horas**

### 📊 Prioridad: **P1 - ALTA**

---

## BUG #5: Achievements No Se Desbloquean

### 📋 Descripción

La función `checkAchievements()` en `scoring.service.ts` **retorna un array vacío** (stub). Los achievements NUNCA se desbloquean automáticamente al completar ejercicios.

### 🎯 Impacto

- **Afecta**: 100% de logros
- **Severidad**: CRÍTICA
- **Consecuencia**: Sistema de achievements completamente roto

### 📍 Ubicación del Bug

**Archivo**: `/home/isem/workspace/projects/glit/backend/src/educational/scoring.service.ts`
**Líneas**: 514-517

```typescript
private async checkAchievements(
  userId: string,
  exerciseId: string
): Promise<Achievement[]> {
  // ❌ TODO: Implement achievement logic
  return [];  // Siempre vacío
}
```

### ✅ Solución Completa

```typescript
// scoring.service.ts
private async checkAchievements(
  userId: string,
  exerciseId: string,
  exerciseResult: ExerciseResult
): Promise<Achievement[]> {
  const unlockedAchievements: Achievement[] = [];

  // Obtener stats del usuario
  const stats = await this.db.query(`
    SELECT * FROM gamification_system.user_stats
    WHERE user_id = $1
  `, [userId]);

  const userAchievements = await this.db.query(`
    SELECT achievement_id FROM gamification_system.user_achievements
    WHERE user_id = $1
  `, [userId]);

  const unlockedIds = userAchievements.map(a => a.achievement_id);

  // Verificar achievements de progreso
  if (stats.exercises_completed === 10 && !unlockedIds.includes('first_10_exercises')) {
    await this.unlockAchievement(userId, 'first_10_exercises');
    unlockedAchievements.push(await this.getAchievement('first_10_exercises'));
  }

  // Verificar puntaje perfecto
  if (exerciseResult.score === 100 && !unlockedIds.includes('perfectionist')) {
    // Verificar si es el 5to puntaje perfecto
    const perfectScores = await this.db.query(`
      SELECT COUNT(*) as count
      FROM progress_tracking.exercise_attempts
      WHERE user_id = $1 AND score = 100
    `, [userId]);

    if (perfectScores[0].count >= 5) {
      await this.unlockAchievement(userId, 'perfectionist');
      unlockedAchievements.push(await this.getAchievement('perfectionist'));
    }
  }

  // Verificar racha
  if (stats.current_streak >= 7 && !unlockedIds.includes('week_streak')) {
    await this.unlockAchievement(userId, 'week_streak');
    unlockedAchievements.push(await this.getAchievement('week_streak'));
  }

  // Verificar módulos completados
  if (stats.modules_completed >= 1 && !unlockedIds.includes('first_module')) {
    await this.unlockAchievement(userId, 'first_module');
    unlockedAchievements.push(await this.getAchievement('first_module'));
  }

  // Verificar ejercicios sin pistas
  if (exerciseResult.hintsUsed === 0 && !unlockedIds.includes('no_hints_master')) {
    const noHintsCount = await this.db.query(`
      SELECT COUNT(*) as count
      FROM progress_tracking.exercise_attempts
      WHERE user_id = $1
        AND hints_used = 0
        AND score >= 80
    `, [userId]);

    if (noHintsCount[0].count >= 10) {
      await this.unlockAchievement(userId, 'no_hints_master');
      unlockedAchievements.push(await this.getAchievement('no_hints_master'));
    }
  }

  return unlockedAchievements;
}

private async unlockAchievement(
  userId: string,
  achievementId: string
): Promise<void> {
  const achievement = await this.getAchievement(achievementId);

  // Insertar en user_achievements
  await this.db.query(`
    INSERT INTO gamification_system.user_achievements (
      user_id, achievement_id, unlocked_at
    ) VALUES ($1, $2, NOW())
    ON CONFLICT DO NOTHING
  `, [userId, achievementId]);

  // Otorgar recompensas
  if (achievement.ml_coins_reward > 0) {
    await this.coinsService.earnCoins(
      userId,
      achievement.ml_coins_reward,
      `achievement_${achievementId}`
    );
  }

  if (achievement.xp_reward > 0) {
    await this.ranksService.addXP(
      userId,
      achievement.xp_reward,
      `achievement_${achievementId}`
    );
  }

  this.logger.log(
    `Achievement unlocked: ${achievementId} for user ${userId}`
  );
}
```

### ⏱️ Tiempo Estimado: **4-5 horas**

### 📊 Prioridad: **P0 - CRÍTICA**

---

## BUG #6: Promoción de Rango Manual

### 📋 Descripción

El método `autoCheckPromotion()` **existe** en `ranks.service.ts` pero **nunca se llama** después de completar ejercicios. Los usuarios deben subir de rango manualmente.

### 🎯 Impacto

- **Afecta**: 100% de usuarios
- **Severidad**: CRÍTICA
- **Consecuencia**: Progresión de rangos rota

### 📍 Ubicación del Bug

**Archivo**: `/home/isem/workspace/projects/glit/backend/src/gamification/ranks/ranks.service.ts`
**Línea**: 222

```typescript
// ✅ Método existe y funciona
async autoCheckPromotion(userId: string): Promise<void> {
  const eligible = await this.checkPromotionEligibility(userId);
  if (eligible) {
    await this.promoteToNextRank(userId);
  }
}

// ❌ Pero NUNCA se llama desde scoring.service.ts
```

### ✅ Solución

**Archivo**: `/home/isem/workspace/projects/glit/backend/src/educational/scoring.service.ts`

```typescript
async scoreExercise(
  exerciseId: string,
  userId: string,
  userAnswer: any
): Promise<ExerciseResult> {
  // ... scoring logic ...

  const result = {
    score,
    xpGained,
    mlCoinsGained,
    achievementsUnlocked: []
  };

  // ✅ Verificar y desbloquear achievements
  result.achievementsUnlocked = await this.checkAchievements(
    userId,
    exerciseId,
    result
  );

  // ✅ Verificar y promover rango automáticamente
  const promotionResult = await this.ranksService.autoCheckPromotion(userId);

  if (promotionResult.promoted) {
    result.rankUp = {
      newRank: promotionResult.newRank,
      bonusMLCoins: promotionResult.bonusMLCoins,
      newMultiplier: promotionResult.newMultiplier
    };
  }

  return result;
}
```

### ⏱️ Tiempo Estimado: **1-2 horas**

### 📊 Prioridad: **P0 - CRÍTICA**

---

## BUG #7: Desconexión Ejercicio-Gamificación (BLOQUEANTE)

### 📋 Descripción

**EL BUG MÁS CRÍTICO**: El `CompletionModal` del frontend **muestra** recompensas (XP, ML Coins) pero **NO las aplica** a los stores de gamificación. El sistema es 100% no funcional desde la perspectiva del usuario.

### 🎯 Impacto

- **Afecta**: TODO el sistema de gamificación
- **Severidad**: 🔴 BLOQUEANTE
- **Consecuencia**: Puntos no se guardan, monedas no se acumulan, rangos no suben

### 📍 Ubicación del Bug

**Archivo**: `/home/isem/workspace/glit-platform-v2/src/apps/student/components/exercise/CompletionModal.tsx`
**Líneas**: 1-398

```typescript
// Props recibidas
interface CompletionModalProps {
  isOpen: boolean;
  onClose: () => void;
  success: boolean;
  score: number;
  xpGained: number;        // ✅ Se muestra
  mlCoinsGained: number;   // ✅ Se muestra
  achievements?: Achievement[];
  // ...
}

export function CompletionModal({ isOpen, xpGained, mlCoinsGained, ... }) {
  // ❌ NO hay acceso a stores
  // ❌ NO se llama a addXP()
  // ❌ NO se llama a earnCoins()
  // ❌ NO se disparan toasts de achievements

  return (
    <Modal isOpen={isOpen}>
      {/* Solo visualización, sin efectos */}
      <p>+{xpGained} XP</p>
      <p>+{mlCoinsGained} ML</p>
    </Modal>
  );
}
```

### ✅ Solución Completa

```typescript
// CompletionModal.tsx
import { useEffect } from 'react';
import { useProgression } from '@/features/gamification/ranks/hooks/useProgression';
import { useCoins } from '@/features/gamification/economy/hooks/useCoins';
import { useAchievementsStore } from '@/features/gamification/social/store/achievementsStore';
import { toast } from 'sonner';
import { AchievementToast } from '../notifications/AchievementToast';

export function CompletionModal({
  isOpen,
  success,
  score,
  xpGained,
  mlCoinsGained,
  achievements = [],
  exerciseId,
  onClose
}: CompletionModalProps) {
  // ✅ Acceso a stores
  const { addXP, checkRankUp } = useProgression();
  const { earnCoins } = useCoins();
  const { unlockAchievement } = useAchievementsStore();

  // ✅ Aplicar recompensas cuando modal abre
  useEffect(() => {
    if (isOpen && success) {
      applyRewards();
    }
  }, [isOpen, success]);

  const applyRewards = async () => {
    try {
      // 1. Añadir XP
      if (xpGained > 0) {
        await addXP(xpGained, 'exercise_completion', exerciseId);

        // Verificar rank up
        const rankedUp = await checkRankUp();
        if (rankedUp) {
          // Mostrar modal de rank up
          toast.success('¡Has subido de rango!', {
            duration: 5000,
            icon: '🎉'
          });
        }
      }

      // 2. Añadir ML Coins
      if (mlCoinsGained > 0) {
        await earnCoins(mlCoinsGained, 'exercise_completion', exerciseId);
      }

      // 3. Desbloquear achievements
      for (const achievement of achievements) {
        await unlockAchievement(achievement.id);

        // Mostrar toast
        toast.custom((t) => (
          <AchievementToast
            achievement={achievement}
            onClose={() => toast.dismiss(t)}
          />
        ), {
          duration: 5000,
          position: 'top-right'
        });
      }

      // 4. Actualizar UI
      // Los stores Zustand automáticamente actualizarán los componentes suscritos

    } catch (error) {
      console.error('Error applying rewards:', error);
      toast.error('Error al guardar progreso. Intenta de nuevo.');
    }
  };

  return (
    <Modal isOpen={isOpen} onClose={onClose}>
      {/* ... UI existing ... */}
    </Modal>
  );
}
```

### ⏱️ Tiempo Estimado: **3-4 horas**

### 📊 Prioridad: **P0 - BLOQUEANTE**

---

## BUG #8: API Mock Data Siempre Activo

### 📋 Descripción

El flag `USE_MOCK_DATA` está siempre en `true`, causando que **todas las llamadas a API devuelvan datos falsos** y el backend real nunca reciba requests.

### 📍 Ubicación

**Archivo**: `/home/isem/workspace/glit-platform-v2/src/services/api/apiConfig.ts`

```typescript
export const FEATURE_FLAGS = {
  USE_MOCK_DATA: true,  // ❌ Siempre mock
};
```

### ✅ Solución

```typescript
export const FEATURE_FLAGS = {
  USE_MOCK_DATA: import.meta.env.VITE_USE_MOCK_DATA === 'true' || false,
};
```

**`.env.development`**:
```bash
VITE_USE_MOCK_DATA=false  # Desarrollo con backend real
```

**`.env.production`**:
```bash
VITE_USE_MOCK_DATA=false  # Producción con backend real
```

### ⏱️ Tiempo Estimado: **30 minutos**

### 📊 Prioridad: **P0 - BLOQUEANTE**

---

## BUG #9: Sin Sincronización Backend

### 📋 Descripción

`GamificationPage` tiene código comentado con TODO para cargar datos del backend. Los stores Zustand nunca se inicializan con datos del servidor.

### 📍 Ubicación

**Archivo**: `/home/isem/workspace/glit-platform-v2/src/apps/student/pages/GamificationPage.tsx`
**Líneas**: 76-80

```typescript
useEffect(() => {
  // TODO: Fetch real data from API
  // ranksStore.fetchUserProgress()
  // economyStore.fetchBalance()
  // achievementsStore.fetchAchievements()
}, []);
```

### ✅ Solución

```typescript
import { useEffect } from 'react';
import { useRanksStore } from '@/features/gamification/ranks/store/ranksStore';
import { useEconomyStore } from '@/features/gamification/economy/store/economyStore';
import { useAchievementsStore } from '@/features/gamification/social/store/achievementsStore';

export function GamificationPage() {
  const fetchUserProgress = useRanksStore(state => state.fetchUserProgress);
  const fetchBalance = useEconomyStore(state => state.fetchBalance);
  const fetchAchievements = useAchievementsStore(state => state.fetchAchievements);

  useEffect(() => {
    // ✅ Cargar datos del backend al montar
    const loadData = async () => {
      try {
        await Promise.all([
          fetchUserProgress(),
          fetchBalance(),
          fetchAchievements()
        ]);
      } catch (error) {
        console.error('Error loading gamification data:', error);
        toast.error('Error al cargar datos de gamificación');
      }
    };

    loadData();

    // ✅ Polling cada 30 segundos para mantener sincronizado
    const interval = setInterval(loadData, 30000);

    return () => clearInterval(interval);
  }, []);

  // ... resto del componente
}
```

**Implementar en Stores**:

```typescript
// ranksStore.ts
fetchUserProgress: async () => {
  try {
    const data = await ranksAPI.getCurrentRank(userId);
    set({ userProgress: data });
  } catch (error) {
    console.error('Failed to fetch ranks:', error);
    throw error;
  }
}

// economyStore.ts
fetchBalance: async () => {
  try {
    const balance = await economyAPI.getBalance(userId);
    set({ balance });
  } catch (error) {
    console.error('Failed to fetch balance:', error);
    throw error;
  }
}
```

### ⏱️ Tiempo Estimado: **3-4 horas**

### 📊 Prioridad: **P0 - BLOQUEANTE**

---

## ORDEN DE CORRECCIÓN RECOMENDADO

### Sprint 1 - Bloqueantes (Semana 1)

**Día 1-2**:
1. ✅ **Bug #8**: Desactivar mock data (30 min)
2. ✅ **Bug #9**: Implementar sincronización backend (3-4 horas)
3. ✅ **Bug #7**: Conectar CompletionModal a stores (3-4 horas)

**Día 3-4**:
4. ✅ **Bug #1**: Aplicar multiplicadores (2-3 horas)
5. ✅ **Bug #6**: Promoción automática (1-2 horas)
6. ✅ **Bug #2**: Reset diario con CRON (1-2 horas)

**Día 5**:
7. ✅ **Testing end-to-end**: Verificar flujo completo (4 horas)

### Sprint 2 - Críticos (Semana 2)

**Día 6-8**:
8. ✅ **Bug #5**: Implementar checkAchievements() (4-5 horas)
9. ✅ **Bug #3**: Sistema de streaks (2-3 horas)

**Día 9-10**:
10. ✅ **Bug #4**: Leaderboards materializados (3-4 horas)
11. ✅ **Testing y refinamiento** (4 horas)

### Total Estimado: **2 semanas** (80 horas de desarrollo)

---

**Última actualización**: 2025-10-20
**Próxima revisión**: Después de cada sprint
