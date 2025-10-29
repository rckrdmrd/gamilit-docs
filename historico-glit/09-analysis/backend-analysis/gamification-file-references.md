# REFERENCIAS DE ARCHIVOS: SISTEMA DE GAMIFICACIÓN BACKEND

**Fecha:** 20 de Octubre 2025  
**Base:** `/home/isem/workspace/projects/glit/backend/src/modules/`

---

## RUTA COMPLETA DE ARCHIVOS

### 1. GAMIFICATION MAIN ROUTER
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/gamification.routes.ts`
- **Líneas:** 243 (total)
- **Endpoints:** 43 registrados
- **Dependencias:** 11 servicios/repositorios
- **Schemas Joi:** 6 validaciones
- **Problemas:** TODO comments (línea 173-177)

**Secciones Clave:**
```
- Línea 1-30:   Imports y setup
- Línea 35-58:  Inicialización de dependencias
- Línea 65-102: Esquemas de validación
- Línea 105-127: Maya Ranks endpoints (7)
- Línea 129-152: ML Coins endpoints (7)
- Línea 154-177: Achievements endpoints (5)
- Línea 179-193: Power-ups endpoints (4)
- Línea 195-212: Leaderboards endpoints (5)
- Línea 215-219: Missions sub-router
- Línea 222-232: Legacy endpoints
```

---

### 2. COINS SERVICE (CRÍTICO - BUGS)
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/coins.service.ts`
- **Líneas:** 302 (total)
- **Métodos:** 9 principales
- **Bugs:** 2 CRÍTICOS

**Métodos:**
```
- Línea 19-31:   EARNING_RULES (constantes de ingresos)
- Línea 36-58:   getBalance()
- Línea 63-83:   earnCoins() ← BUG: No calcula multiplicador de rango
- Línea 88-110:  spendCoins()
- Línea 115-136: getTransactions()
- Línea 141-157: getLeaderboard()
- Línea 162-191: awardExerciseCompletion() ← Código muerto (no se llama)
- Línea 196-209: awardDailyStreak()
- Línea 214-240: awardAchievement()
- Línea 245-263: getEarningStats()
- Línea 268-285: getEconomicMetrics()
- Línea 290-300: calculateInflationRate()
```

**BUG #1 (Línea 63-83):**
```typescript
async earnCoins(params: EarnCoinsParams, dbClient?: PoolClient): Promise<any> {
    try {
      const transaction = await this.coinsRepository.earnCoins(params, dbClient);
      // params.multiplier es undefined si no se pasa explícitamente
      // ❌ NO se consulta el multiplicador del rango del usuario
      // ❌ NO se aplica multiplicador de streak
```

---

### 3. COINS REPOSITORY
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/coins.repository.ts`
- **Líneas:** 200+
- **Interfaces:** 5 (MLCoinsBalance, MLCoinsTransaction, EarnCoinsParams, SpendCoinsParams)

**Métodos DB:**
```
- Línea 62-83:   getBalance(userId)
- Línea 88-120:  earnCoins() ← Aplica multiplicador (línea 107-110)
- Línea 122-160: spendCoins()
- Línea 162-180: getTransactions()
- Línea 182-200: getLeaderboard()
```

---

### 4. RANKS SERVICE
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/ranks.service.ts`
- **Líneas:** 246 (total)
- **Métodos:** 8 principales
- **Crítico:** `autoCheckPromotion()` en línea 222-244 NO se llama

**Métodos:**
```
- Línea 19-26:   getAllRanks()
- Línea 31-47:   getRankDetails(rank)
- Línea 52-108:  getUserRankInfo(userId) ← Obtiene multiplicador
- Línea 113-125: checkPromotion(userId)
- Línea 130-177: promoteUser(userId) ← Promoción manual
- Línea 182-198: getRankHistory(userId)
- Línea 203-216: getCurrentMultiplier(userId) ← Endpoint en routes:127
- Línea 222-244: autoCheckPromotion(userId) ← ❌ NUNCA SE LLAMA
```

**Función Clave (Línea 222-244):**
```typescript
async autoCheckPromotion(userId: string, dbClient?: PoolClient): Promise<{
    promoted: boolean;
    newRank?: string;
    rewards?: any;
}> {
    try {
      const promotionCheck = await this.ranksRepository.checkPromotion(userId, dbClient);

      if (promotionCheck.canPromote) {
        const promotion = await this.promoteUser(userId, dbClient);
        return {
          promoted: true,
          newRank: promotion.newRank.current_rank,
          rewards: promotion.rewards,
        };
      }

      return { promoted: false };
    } catch (error) {
      log.error('Error in auto-check promotion:', error);
      return { promoted: false };
    }
  }
```

**Problema:** Esta función está perfecta pero NO se invoca desde `scoring.service.ts` post-ejercicio.

---

### 5. RANKS REPOSITORY (REQUISITOS)
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/ranks.repository.ts`
- **Líneas:** 245+
- **Requisitos de Rango:** Línea 51-102

**Requisitos Codificados (Línea 51-102):**
```typescript
nacom: {
  rank: 'nacom',
  xpRequired: 0,
  modulesRequired: 1,
  mlCoinsThreshold: 0,
  achievementsRequired: 0,
  minimumScore: 70,
  multiplier: 1.0,
  mlBonus: 50,
}
batab: {
  multiplier: 1.25,
  modulesRequired: 2,
  mlBonus: 75,
}
holcatte: {
  multiplier: 1.5,
  modulesRequired: 3,
  mlBonus: 100,
}
guerrero: {
  multiplier: 1.75,
  modulesRequired: 4,
  mlBonus: 125,
}
mercenario: {
  multiplier: 2.0,
  modulesRequired: 5,
  mlBonus: 150,
}
```

**Método Crítico (Línea 211):**
```typescript
getMultiplierForRank(rank: string): number {
    return this.RANK_REQUIREMENTS[rank]?.multiplier || 1.0;
}
```

---

### 6. SCORING SERVICE (CRÍTICO - BUGS)
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/educational/scoring.service.ts`
- **Líneas:** 539 (total)
- **Bugs:** 2 CRÍTICOS

**Flujo Completo (Línea 24-73):**
```typescript
async calculateScore(
    submission: SubmitExerciseDto,
    exercise: ExerciseResponse
): Promise<SubmissionResponse> {
    // Línea 29: Obtiene user stats
    const userStats = await this.getUserStats(submission.userId);

    // Línea 32: Calcula score base (13 tipos automáticos)
    const baseScore = this.calculateBaseScore(submission.answers, exercise);

    // Línea 35-40: Aplica multiplicadores Y BONOS ✅
    const scoreResult = this.applyMultipliersAndBonuses(
      baseScore, exercise, submission, userStats
    );

    // Línea 43-47: Guarda intento
    const attemptId = await this.saveAttempt(submission, exercise, scoreResult);

    // Línea 50: ❌ BUG: awardRewards() - Sin auto-check de promoción
    await this.awardRewards(submission.userId, scoreResult);

    // Línea 53: ❌ BUG: checkAchievements() retorna []
    const achievements = await this.checkAchievements(submission.userId, scoreResult);

    // Línea 56: Genera feedback
    const feedback = this.generateFeedback(submission.answers, exercise, scoreResult);

    return {
      // ...respuesta completa
    };
}
```

**BUG #2 (Línea 514-517):**
```typescript
private async checkAchievements(userId: string, scoreResult: ScoreResult): Promise<any[]> {
    // Simplified - would implement full achievement checking logic
    return [];  // ❌ SIEMPRE RETORNA VACÍO
}
```

**Multiplicadores Aplicados (Línea 335-402):**
```
- Línea 341-345: Obtiene multiplicadores
  - difficulty: 1.0x a 1.5x (según dificultad)
  - rank: Desde DB de user_stats
  - streak: 1 + (streakDays * 0.05) max 0.5x
  
- Línea 350-369: Bonos
  - Perfect: +10
  - No Hints: +5
  - Speed: +5
  - First Attempt: +10
  
- Línea 372-375: Penalidades
  - Per Powerup: -5 cada uno
  
- Línea 379-386: Cálculo final
  finalScore = baseScore × mult.difficulty × mult.rank + bonos - penalidades
```

---

### 7. GAMIFICATION SERVICE (LEGACY)
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/gamification.service.ts`
- **Líneas:** 246 (total)
- **Status:** Legacy (no usar para nuevas features)

**Métodos:**
```
- Línea 24-56:   getUserStats() ← Duplicado de coins/ranks
- Línea 65-100:  addMLCoins() ← LEGACY - Usar coins.earnCoins()
- Línea 110-132: getMLCoinsTransactions() ← LEGACY
- Línea 139-159: getAllAchievements() ← OK, usar este
- Línea 168-191: getUserAchievements() ← OK, usar este
- Línea 200-245: unlockAchievement() ← OK, usar este
```

---

### 8. MISSIONS SERVICE
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/missions/missions.service.ts`
- **Líneas:** 150+ (parcial)
- **TODO:** Streak calculations (línea en missions.repository.ts)

**Métodos:**
```
- Línea 31-46:   getDailyMissions(userId)
- Línea 51-66:   getWeeklyMissions(userId)
- Línea 71-79:   getSpecialMissions(userId)
- Línea 84-133:  createDailyMissions(userId)
- Línea 138+:    createWeeklyMissions(userId)
```

**BUG (Missions Repository):**
```typescript
// TODO: Calculate from login history
dailyStreak: 0,

// TODO: Calculate from weekly completions
weeklyStreak: 0,
```

---

### 9. ACTIVITIES SERVICE
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/progress/activities.service.ts`
- **Líneas:** 68 (total)
- **Status:** Simple wrapper sobre repository

**Métodos:**
```
- Línea 27-34:   getUserActivities(userId, limit)
- Línea 42-50:   getActivityStats(userId)
- Línea 60-67:   getUserActivitiesByType(userId, type, limit) ← Ineficiente
```

**Problemas:**
```
- Línea 60-67: Obtiene múltiples actividades y filtra en código
  Debería filtrar en query SQL para performance
```

---

### 10. GAMIFICATION TYPES
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/gamification.types.ts`
- **Líneas:** 375 (total)
- **Interfaces:** 20+ (types, responses, requests)

**Secciones:**
```
- Línea 1-50:    Legacy types (AddMLCoinsDto, UnlockAchievementDto)
- Línea 71-137:  Maya Ranks types
- Línea 140-229: ML Coins types
- Línea 244-259: Achievements types
- Línea 282-313: Power-ups types
- Línea 345-374: Leaderboard types
```

**Transaction Types (Línea 146-160):**
```typescript
export type TransactionType =
  | 'earned_exercise'
  | 'earned_module'
  | 'earned_achievement'
  | 'earned_rank'
  | 'earned_streak'
  | 'earned_daily'
  | 'earned_bonus'
  | 'spent_powerup'
  | 'spent_hint'
  | 'spent_retry'
  | 'admin_adjustment'
  | 'refund'
  | 'bonus'
  | 'welcome_bonus';
```

---

### 11. POWERUPS SERVICE
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/powerups.service.ts`
- **Líneas:** 108 (total)
- **Status:** Completo

**Métodos:**
```
- Línea 15-47:   getInventory(userId) ← Inicializa si null
- Línea 49-85:   purchasePowerup(userId, type, qty)
- Línea 87-102:  usePowerup(userId, type, exerciseId)
- Línea 104-106: getAvailablePowerups()
```

**Costos Hardcodeados (PowerupsRepository):**
```
pistas: 15 ML
vision_lectora: 25 ML
segunda_oportunidad: 40 ML
```

---

### 12. LEADERBOARD SERVICE
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/gamification/leaderboard.service.ts`
- **Líneas:** 100+ (parcial)
- **Bug:** Rankings nunca se recalculan (estáticos)

**Métodos:**
```
- getGlobal(limit)
- getSchool(schoolId, limit)
- getClassroom(classroomId, limit)
- getWeekly(limit)
- getUserPosition(userId)
```

---

### 13. EXERCISES SERVICE
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/educational/exercises.service.ts`
- **Líneas:** 128 (total)
- **Punto de Entrada:** `submitExercise()` (Línea 86-100)

**Métodos:**
```
- Línea 24-36:   getAllExercises()
- Línea 41-49:   getExerciseById()
- Línea 54-57:   createExercise()
- Línea 62-69:   updateExercise()
- Línea 74-81:   deleteExercise()
- Línea 86-100:  submitExercise() ← Llama a ScoringService
  └─ await this.scoringService.calculateScore(submission, exercise)
     └─ Retorna SubmissionResponse con rewards
```

---

### 14. EXERCISES CONTROLLER
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/educational/exercises.controller.ts`
- **Línea 87-100:** HTTP handler submitExercise

```typescript
submitExercise = async (req: AuthRequest, res: Response, next: NextFunction) => {
    try {
      const { exerciseId } = req.params;
      const userId = req.user?.id!;

      const submission: SubmitExerciseDto = {
        userId,
        exerciseId,
        answers: req.body.answers,
        timeSpent: req.body.timeSpent,
        powerupsUsed: req.body.powerupsUsed || []
      };

      const result = await this.exercisesService.submitExercise(submission);
      // Retorna SubmissionResponse con rewards, achievements, etc.
```

---

### 15. ACTIVIDADES REPOSITORY
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/progress/activities.repository.ts`
- **Líneas:** 171 (total)
- **Query Complexity:** UNION ALL con 3 sub-queries

**Eventos Agregados (Línea 37-115):**
```
1. Exercise completions (línea 40-60)
   - De tabla: progress_tracking.exercise_submissions
   - Campo: es.submitted_at

2. Achievement unlocks (línea 63-82)
   - De tabla: gamification_system.user_achievements
   - Campo: ua.completed_at

3. Module completions (línea 85-105)
   - De tabla: progress_tracking.module_progress
   - Campo: mp.completed_at
   
Falta:
- Rank ups
- Power-up purchases
- Mission completions
```

---

### 16. PROGRESS SERVICE
**Archivo:** `/home/isem/workspace/projects/glit/backend/src/modules/educational/progress.service.ts`
- **Líneas:** 41 (total)
- **Status:** Simple wrapper

**Métodos:**
```
- Línea 17-23:   getUserProgress(userId)
- Línea 25-31:   getModuleProgress(userId, moduleId)
- Línea 33-35:   getExerciseAttempts(userId, filters)
- Línea 37-39:   updateModuleProgress(userId, moduleId, exerciseCompleted)
```

---

## BASE DE DATOS - ARCHIVOS SQL

### 1. Gamification Tables
**Archivo:** `/home/isem/workspace/projects/glit/database/clean_ddl/02_gamification_tables.sql`
- Tablas: 8 principales
- user_stats, user_ranks, ml_coins_transactions, achievements, user_achievements, comodines_inventory, user_streaks, leaderboards

### 2. Functions
**Archivo:** `/home/isem/workspace/projects/glit/database/clean_ddl/10_functions.sql`
- Funciones PL/pgSQL para cálculos
- calculate_level_from_xp, calculate_xp_for_next_level, award_ml_coins, spend_ml_coins, etc.
- **Problema:** Faltan calculate_multiplier(), reset_daily_ml_coins(), check_streaks()

### 3. Triggers
**Archivo:** `/home/isem/workspace/projects/glit/database/clean_ddl/11_triggers.sql`
- Triggers actuales: update_updated_at para todos los campos
- **Problema:** NO hay triggers para resets o actualizaciones de leaderboards

### 4. Seeds
**Archivo:** `/home/isem/workspace/projects/glit/database/seed_data/01_achievements_seed.sql`
- Datos iniciales de achievements
- Catálogo de logros con rareza y rewards

---

## RESUMEN CRÍTICO DE UBICACIONES DE BUGS

| Bug | Archivo | Línea | Descripción |
|-----|---------|-------|-------------|
| #1: Multiplicadores no se aplican | coins.service.ts | 63-83 | earnCoins() sin consultar rango |
| #2: Reset diario no funciona | coins.repository.ts + DB | 93 + CRON | ml_coins_earned_today nunca se resetea |
| #3: Streaks no se resetean | user_streaks DB | - | No hay trigger de inactividad |
| #4: Leaderboards estáticos | leaderboard.service.ts | ALL | Rankings nunca se actualizan |
| #5: Achievements vacío | scoring.service.ts | 514-517 | checkAchievements() retorna [] |
| #6: Sin auto-promoción | scoring.service.ts | 495-509 | awardRewards() sin hook |

---

**Fin de Referencias**
