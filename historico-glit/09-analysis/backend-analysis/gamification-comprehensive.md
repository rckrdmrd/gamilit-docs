# REPORTE EXHAUSTIVO: ANÁLISIS DEL SISTEMA DE GAMIFICACIÓN DEL BACKEND - PROYECTO GLIT

**Fecha de Análisis:** 20 de Octubre 2025  
**Nivel de Profundidad:** Muy Exhaustivo (Very Thorough)  
**Scope:** Backend Node.js/TypeScript - Módulos de Gamificación y Progreso  
**Ruta Base:** `/home/isem/workspace/projects/glit/backend/src/modules/`

---

## TABLA DE CONTENIDOS

1. [Resumen Ejecutivo](#resumen-ejecutivo)
2. [Estructura de APIs y Endpoints](#estructura-de-apis-y-endpoints)
3. [Servicios y Su Responsabilidad](#servicios-y-su-responsabilidad)
4. [Flujos de Actualización de Progreso](#flujos-de-actualización-de-progreso)
5. [Problemas Identificados](#problemas-identificados)
6. [Funcionalidades Implementadas](#funcionalidades-implementadas)
7. [Funcionalidades Incompletas](#funcionalidades-incompletas)
8. [Bugs y Inconsistencias](#bugs-y-inconsistencias)
9. [Código Muerto o Sin Usar](#código-muerto-o-sin-usar)
10. [Referencias de Código](#referencias-de-código)

---

## RESUMEN EJECUTIVO

El sistema de gamificación de GLIT backend es una implementación compleja y bien estructurada que implementa EPIC-004 con **43+ endpoints funcionales** organizados en 6 subsistemas principales:

| Subsistema | Endpoints | Estado | Prioridad |
|------------|-----------|--------|-----------|
| **Maya Ranks** | 7 | Implementado | Alta |
| **ML Coins Economy** | 7 | Implementado | Alta |
| **Achievements** | 5 | Parcialmente (2 TODO) | Media |
| **Power-ups** | 4 | Implementado | Media |
| **Leaderboards** | 5 | Implementado | Media |
| **Missions** | 9 | Implementado | Media |
| **Legacy** | 3 | Implementado | Baja |
| **Misc** | 3 | Implementado | Baja |

**Problemas Críticos Identificados:** 6
**Problemas Importantes:** 5  
**Problemas Moderados:** 8

---

## ESTRUCTURA DE APIs Y ENDPOINTS

### 1. RUTA BASE: `/api/gamification`

#### 1.1 MAYA RANKS SYSTEM (7 endpoints)
**Archivo:** `gamification.routes.ts:105-127`

```typescript
GET    /ranks                              // List all Maya ranks with requirements
GET    /ranks/:rank                        // Get specific rank details
GET    /ranks/user/:userId                 // Get user's current rank and progress
POST   /ranks/check-promotion/:userId      // Check if user can be promoted
POST   /ranks/promote/:userId              // Promote user to next rank
GET    /ranks/history/:userId              // Get rank progression history
GET    /ranks/multiplier/:userId           // Get user's current multiplier
```

**Responsables:**
- Controller: `RanksController` (gamification.routes.ts:12-13)
- Service: `RanksService` (gamification.routes.ts:42)
- Repository: `RanksRepository` (gamification.routes.ts:41)

**Multiplicadores por Rango:**
```
nacom:      1.0x
batab:      1.25x
holcatte:   1.5x
guerrero:   1.75x
mercenario: 2.0x
```

#### 1.2 ML COINS ECONOMY (7 endpoints)
**Archivo:** `gamification.routes.ts:129-152`

```typescript
GET    /coins/:userId                      // Get user's coin balance and history
POST   /coins/earn                         // Award coins to user
POST   /coins/spend                        // Deduct coins from user
GET    /coins/transactions/:userId         // Get transaction history
GET    /coins/leaderboard                  // Top users by ML Coins
GET    /coins/stats/:userId                // Get earning statistics
GET    /coins/metrics                      // Get economic health metrics (admin)
```

**Transacciones Soportadas (16 tipos):**
```
earned_exercise, earned_module, earned_achievement, earned_rank, 
earned_streak, earned_daily, earned_bonus, spent_powerup, 
spent_hint, spent_retry, admin_adjustment, refund, bonus, welcome_bonus
```

**Costos de Power-ups (ML Coins):**
```
pistas (Hints):           15 ML
vision_lectora (Vision):  25 ML
segunda_oportunidad:      40 ML
```

#### 1.3 ACHIEVEMENTS SYSTEM (5 endpoints, 3 implementados)
**Archivo:** `gamification.routes.ts:154-177`

```typescript
GET    /achievements                       // ✅ List all achievements
GET    /achievements/:userId               // ✅ Get user's unlocked achievements
POST   /achievements/unlock                // ✅ Unlock achievement for user
POST   /achievements/check/:userId         // ❌ TODO: Check which achievements user can unlock
GET    /achievements/progress/:userId/:achievementId // ❌ TODO: Get progress on achievement
```

#### 1.4 POWER-UPS SYSTEM (4 endpoints)
**Archivo:** `gamification.routes.ts:179-193`

```typescript
GET    /powerups/:userId                   // Get user's power-up inventory
POST   /powerups/purchase                  // Buy power-up with ML Coins
POST   /powerups/use                       // Use power-up in exercise
GET    /powerups/available                 // List all available power-ups
```

#### 1.5 LEADERBOARDS SYSTEM (5 endpoints)
**Archivo:** `gamification.routes.ts:195-212`

```typescript
GET    /leaderboard/global                 // Global top 100 users
GET    /leaderboard/school/:schoolId       // School leaderboard
GET    /leaderboard/classroom/:classroomId // Classroom leaderboard
GET    /leaderboard/weekly                 // Weekly top performers
GET    /leaderboard/user/:userId/position  // User's position in leaderboards
```

#### 1.6 MISSIONS SYSTEM (9 endpoints, via submounting)
**Archivo:** `gamification.routes.ts:215-219`

```typescript
// Mounted under /missions - handled by missions.routes.ts
- Daily missions (create, get, update)
- Weekly missions (create, get, update)
- Special missions management
- Progress tracking
- Completion verification
```

---

## SERVICIOS Y SU RESPONSABILIDAD

### 1. GamificationService
**Archivo:** `gamification/gamification.service.ts`

**Responsabilidades:**
- Gestionar estadísticas de usuario (getUserStats)
- Mantener compatibilidad con sistema legacy (addMLCoins)
- Recuperar y mostrar logros
- Desbloquear achievements
- Registrar transacciones de monedas

**Métodos Principales:**
```typescript
getUserStats(userId, dbClient?)           // Retorna stats completas
addMLCoins(addCoinsDto, dbClient?)        // Legacy - award coins
getMLCoinsTransactions(userId, limit?)    // Historial de transacciones
getAllAchievements()                      // Catálogo completo
getUserAchievements(userId)               // Logros desbloqueados del usuario
unlockAchievement(unlockDto)              // Desbloquear logro
```

### 2. CoinsService
**Archivo:** `gamification/coins.service.ts`

**Responsabilidades:**
- Gestionar balance y economía de ML Coins
- Calcular recompensas por ejercicios
- Procesar transacciones de gasto
- Generar estadísticas de ingresos
- Mantener métricas económicas

**Métodos Principales:**
```typescript
getBalance(userId)                        // Balance actual
earnCoins(params)                         // Otorgar monedas
spendCoins(params)                        // Gastar monedas
getTransactions(userId, limit, offset)    // Historial
getLeaderboard(limit)                     // Top usuarios por coins
getEarningStats(userId)                   // Estadísticas de ingresos
getEconomicMetrics()                      // Métricas de salud económica
```

**Reglas de Ingresos Codificadas (línea 19-31):**
```typescript
EXERCISE_COMPLETION:     15 coins
PERFECT_SCORE_MIN:       6 bonus
PERFECT_SCORE_MAX:       12 bonus
DAILY_STREAK:            2 coins/day
ACHIEVEMENT_MIN:         25 coins
ACHIEVEMENT_MAX:         200 coins
SOCIAL_MIN:              5 coins
SOCIAL_MAX:              25 coins
DAILY_LOGIN:             10 coins
MODULE_COMPLETION:       50 coins
FIRST_ATTEMPT_SUCCESS:   15 coins
```

### 3. RanksService
**Archivo:** `gamification/ranks.service.ts`

**Responsabilidades:**
- Gestionar sistema de rangos Maya (5 niveles)
- Verificar requisitos de promoción
- Promover usuarios a siguiente rango
- Calcular progreso hacia siguiente rango
- Obtener multiplicadores basados en rango

**Requisitos de Progresión (Línea 52-102 ranks.repository.ts):**
```
nacom       → 1 módulo,  multiplier 1.0x,   +50 ML bonus
batab       → 2 módulos, multiplier 1.25x,  +75 ML bonus
holcatte    → 3 módulos, multiplier 1.5x,   +100 ML bonus
guerrero    → 4 módulos, multiplier 1.75x,  +125 ML bonus
mercenario  → 5 módulos, multiplier 2.0x,   +150 ML bonus
```

**Métodos Principales:**
```typescript
getAllRanks()                         // Retorna todos los rangos
getRankDetails(rank)                  // Detalles de rango específico
getUserRankInfo(userId)               // Info actual del usuario
checkPromotion(userId)                // Verificar elegibilidad
promoteUser(userId)                   // Promover a siguiente rango
getRankHistory(userId)                // Historial de rangos
getCurrentMultiplier(userId)          // Multiplicador actual
autoCheckPromotion(userId)            // Check automático post-evento
```

### 4. PowerupsService
**Archivo:** `gamification/powerups.service.ts`

**Responsabilidades:**
- Gestionar inventario de power-ups
- Procesar compra de power-ups
- Usar power-ups en ejercicios
- Integrar con sistema de coins para pagos

**Métodos Principales:**
```typescript
getInventory(userId)                  // Estado actual de power-ups
purchasePowerup(userId, type, qty)    // Comprar con coins
usePowerup(userId, type, exerciseId)  // Usar power-up
getAvailablePowerups()                // Listar disponibles
```

### 5. LeaderboardService
**Archivo:** `gamification/leaderboard.service.ts`

**Responsabilidades:**
- Generar y mantener rankings globales
- Crear leaderboards por escuela/aula
- Calcular rankings semanales
- Obtener posición del usuario

**Métodos Principales:**
```typescript
getGlobal(limit)                      // Top global
getSchool(schoolId, limit)            // Por escuela
getClassroom(classroomId, limit)      // Por aula
getWeekly(limit)                      // Top semanal
getUserPosition(userId)               // Posición del usuario
```

### 6. MissionsService
**Archivo:** `gamification/missions/missions.service.ts`

**Responsabilidades:**
- Crear y gestionar misiones diarias
- Gestionar misiones semanales
- Manejar misiones especiales
- Actualizar progreso de misiones
- Verificar completitud

**Métodos Principales:**
```typescript
getDailyMissions(userId)              // Obtener/crear misiones del día
getWeeklyMissions(userId)             // Obtener/crear misiones semanales
getSpecialMissions(userId)            // Misiones especiales activas
createDailyMissions(userId)           // Generar nuevas (3 templates)
createWeeklyMissions(userId)          // Generar nuevas (5 templates)
updateMissionProgress(missionId, progreso) // Actualizar progreso
```

### 7. ActivitiesService
**Archivo:** `progress/activities.service.ts`

**Responsabilidades:**
- Registrar actividades de usuario
- Agregar datos de múltiples fuentes
- Proporcionar vista de actividades recientes
- Generar estadísticas de actividad

**Métodos Principales:**
```typescript
getUserActivities(userId, limit)      // Actividades recientes
getActivityStats(userId)              // Estadísticas agregadas
getUserActivitiesByType(userId, type, limit) // Filtrar por tipo
```

---

## FLUJOS DE ACTUALIZACIÓN DE PROGRESO

### FLUJO 1: COMPLETAR EJERCICIO
**Integración:** Educational Module → Gamification Module

```
1. Usuario envía answers → POST /api/educational/exercises/:exerciseId/submit
   └─ ExercisesController.submitExercise() [line 87-100 exercises.controller.ts]

2. ExercisesService.submitExercise(submission)
   └─ ScoringService.calculateScore(submission, exercise) [scoring.service.ts:24-73]
   
3. Cálculo de Puntuación (ScoringService):
   ├─ calculateBaseScore() [línea 78-145]
   │  └─ Según tipo de ejercicio (27 tipos soportados):
   │     ├─ Automático (13 tipos): scoreCrucigrama(), scoreSopaLetras(), etc.
   │     └─ Manual (14 tipos): return 0 (waiting for teacher)
   │
   ├─ getUserStats() [línea 445-457]
   │  └─ Obtiene: currentRank, streakDays, totalXP
   │
   ├─ applyMultipliersAndBonuses() [línea 335-402]
   │  ├─ multiplier.difficulty: 1.0x (beginner) → 1.5x (advanced)
   │  ├─ multiplier.rank: 1.0x (nacom) → 2.0x (mercenario)
   │  ├─ multiplier.streak: 1 + (streakDays * 0.05) max 1.5x
   │  │
   │  ├─ Bonuses:
   │  │  ├─ Perfect (100%): +10 points
   │  │  ├─ No Hints: +5 points
   │  │  ├─ Speed (<75% time): +5 points
   │  │  └─ First Attempt (≥80%): +10 points
   │  │
   │  └─ Penalties:
   │     └─ Per Powerup Used: -5 points each
   │
   └─ Calculate final score: baseScore × mult.difficulty × mult.rank + bonuses - penalties
                            → clamp(0, 100)

4. Guardar Intento:
   └─ saveAttempt() [línea 462-490]
      └─ INSERT progress_tracking.exercise_attempts (
           user_id, exercise_id, submitted_answers, score, time_spent, 
           xp_earned, ml_coins_earned
         )

5. Otorgar Recompensas:
   └─ awardRewards(userId, scoreResult) [línea 495-509]
      └─ UPDATE gamification_system.user_stats SET
           total_xp = total_xp + scoreResult.xp,
           ml_coins = ml_coins + scoreResult.mlCoins,
           ml_coins_earned_total = ml_coins_earned_total + scoreResult.mlCoins,
           total_exercises_completed = total_exercises_completed + 1

6. Cálculo de ML Coins (CoinsService):
   └─ mlCoins = floor((finalScore / 100) * exercise.mlCoinsReward)
      xp = floor((finalScore / 100) * exercise.xpReward)

7. Verificar Achievements:
   └─ checkAchievements(userId, scoreResult) [línea 514-517]
      └─ (Simplificado - sin implementación completa)

8. Registrar Transacción:
   └─ INSERT ml_coins_transactions (
        user_id, amount, transaction_type, multiplier, reference_id
      )

9. Respuesta al Cliente:
   └─ SubmissionResponse {
        attemptId, score, isPerfect, correctAnswers, totalQuestions,
        rewards: { mlCoins, xp, bonuses },
        feedback, achievements, createdAt
      }
```

**Archivos Involucrados:**
- `exercises.controller.ts:87-100` (Punto de entrada)
- `exercises.service.ts:86-100` (Orquestación)
- `scoring.service.ts:24-538` (Cálculos complejos)
- `progress.repository.ts` (Persistencia)

---

### FLUJO 2: OTORGAR COINS (Vía API Manual)
**Endpoint:** POST /api/gamification/coins/earn

```
1. Cliente: POST /api/gamification/coins/earn
   Body: {
     userId: "uuid",
     amount: 50,
     reason: "Achievement unlocked",
     transactionType: "earned_achievement",
     multiplier: 1.25 (opcional),
     referenceId: "achievement-uuid"
   }

2. CoinsController.earnCoins() [coins.controller.ts:40-53]
   └─ Delegado a CoinsService.earnCoins()

3. CoinsService.earnCoins(params) [coins.service.ts:63-83]
   ├─ CoinsRepository.earnCoins(params)
   │  └─ BEGIN TRANSACTION
   │  ├─ GET ml_coins FROM user_stats (balance_before)
   │  ├─ const finalAmount = amount * multiplier
   │  ├─ UPDATE user_stats:
   │  │  SET ml_coins = ml_coins + finalAmount,
   │  │      ml_coins_earned_total = ml_coins_earned_total + finalAmount
   │  ├─ INSERT ml_coins_transactions {
   │  │  amount: finalAmount,
   │  │  balance_before, balance_after,
   │  │  multiplier, bonus_applied: multiplier > 1.0
   │  │ }
   │  └─ COMMIT
   │
   └─ Return: {
        transaction: { id, amount, balanceBefore, balanceAfter, ... },
        newBalance
      }
```

**Archivos Involucrados:**
- `coins.controller.ts:40-53` (HTTP handler)
- `coins.service.ts:63-83` (Lógica de negocio)
- `coins.repository.ts:88-120` (Transacción DB)

---

### FLUJO 3: PROMOCIÓN DE RANGO
**Endpoint:** POST /api/gamification/ranks/promote/:userId

```
1. Cliente: POST /api/gamification/ranks/promote/:userId

2. RanksController.promoteUser() [ranks.controller.ts]
   └─ RanksService.promoteUser(userId)

3. RanksService.promoteUser(userId) [ranks.service.ts:130-177]
   ├─ checkPromotion(userId) → {canPromote, missingRequirements}
   │  └─ RanksRepository.checkPromotion()
   │     └─ Verifica:
   │        ├─ modules_completed >= modulesRequired
   │        ├─ total_xp >= xpRequired
   │        ├─ average_score >= minimumScore
   │        └─ is_current = true
   │
   ├─ IF NOT canPromote → throw AppError 400
   │
   ├─ RanksRepository.promoteUser(userId)
   │  └─ BEGIN TRANSACTION
   │  ├─ UPDATE user_ranks SET is_current = false WHERE user_id = userId
   │  ├─ INSERT user_ranks {
   │  │  user_id, current_rank: nextRank, is_current: true,
   │  │  ml_coins_bonus: rankReqs.mlBonus, achieved_at: NOW()
   │  │ }
   │  └─ COMMIT
   │
   └─ Return: {
        newRank: { current_rank, ml_coins_bonus, ... },
        rewards: { mlCoins, multiplier }
      }

4. Respuesta al Cliente: New rank details + bonuses
```

**Archivos Involucrados:**
- `ranks.controller.ts` (HTTP handler)
- `ranks.service.ts:130-177` (Lógica)
- `ranks.repository.ts:126-245` (DB operations)

---

### FLUJO 4: ACTUALIZAR PROGRESO DE MISIONES
**Endpoint:** POST /api/gamification/missions/:missionId/progress

```
1. Evento: Usuario completa objetivo de misión

2. MissionsService.updateProgress(missionId, progressData)
   ├─ MissionsRepository.updateProgress()
   │  ├─ UPDATE missions SET
   │  │  objectives = objectives (JSONb, update objetivo específico),
   │  │  progress_percentage = calcular %,
   │  │  status = IF completed THEN 'completed' ELSE 'in_progress'
   │  └─ Check completitud de misión
   │
   ├─ IF mission.status == 'completed':
   │  ├─ Award rewards (XP, ML Coins)
   │  ├─ Update leaderboards
   │  └─ Trigger missions.events.ts (notificaciones)
   │
   └─ Return mission updated state
```

---

### FLUJO 5: CALCULAR MULTIPLICADORES
**Puntos de aplicación:**

1. **Multiplicador de Rango** (RanksRepository line 211):
   ```typescript
   getMultiplierForRank(rank: string): number {
     return RANK_REQUIREMENTS[rank]?.multiplier || 1.0
   }
   // nacom: 1.0, batab: 1.25, holcatte: 1.5, guerrero: 1.75, mercenario: 2.0
   ```

2. **Multiplicador de Dificultad** (ScoringService line 407-413):
   ```typescript
   getDifficultyMultiplier(difficulty: string): number {
     switch(difficulty) {
       case 'beginner': return 1.0
       case 'intermediate': return 1.25
       case 'advanced': return 1.5
     }
   }
   ```

3. **Multiplicador de Racha** (ScoringService line 433-436):
   ```typescript
   getStreakMultiplier(streakDays: number): number {
     const bonusPercent = Math.min(streakDays * 0.05, 0.5) // 5% por día, max 50%
     return 1 + bonusPercent
   }
   ```

4. **Aplicación Final** (ScoringService line 379-380):
   ```typescript
   let finalScore = baseScore
   finalScore *= multipliers.difficulty
   finalScore *= multipliers.rank
   ```

---

## PROBLEMAS IDENTIFICADOS

### CRÍTICOS (P0 - Impacto Alto)

#### 1. Multiplicadores de Rango NO se aplican en Monedas
**Criticidad:** CRÍTICO  
**Archivo:** `coins.repository.ts:88-120`  
**Línea:** 107-110  
**Problema:**
```typescript
const multiplier = params.multiplier || 1.0;  // ⚠️ Se acepta pero...
const finalAmount = Math.round(params.amount * multiplier);  // ✅ Se aplica

// PERO: En CoinsService.earnCoins(), NO se pasa multiplier de rango
await this.coinsRepository.earnCoins(params, dbClient);
// params.multiplier es undefined cuando se llama desde awardExerciseCompletion
```

**Impacto:** Los usuarios no reciben el bonus de monedas por su rango actual. Un usuario mercenario (2.0x) recibe las mismas monedas que uno nacom (1.0x).

**Verificación:**
- `coinsService.earnCoins()` línea 63: params.multiplier nunca se calcula
- `coinsService.awardExerciseCompletion()` línea 162-191: multiplier se pasa pero no se calcula del rango
- Necesita integración con `RanksService.getCurrentMultiplier()`

**Recomendación:**
```typescript
// En CoinsService.earnCoins()
async earnCoins(params: EarnCoinsParams) {
  const userRank = await this.ranksService.getUserRank(params.userId)
  const rankMultiplier = this.ranksService.getMultiplierForRank(userRank.current_rank)
  
  // Si no hay multiplier en params, usar el del rango
  const finalMultiplier = params.multiplier || rankMultiplier
  
  return this.coinsRepository.earnCoins({
    ...params,
    multiplier: finalMultiplier
  })
}
```

---

#### 2. Reset Diario de ML Coins NO Funciona
**Criticidad:** CRÍTICO  
**Campo:** `ml_coins_earned_today`  
**Problema:** Este campo nunca se resetea. Debería volver a 0 cada medianoche.

**Archivos Afectados:**
- `gamification.repository.ts:48-97` (updateMLCoins no resetea)
- `coins.repository.ts` (earnCoins no tiene lógica de reset)
- Base de datos: No hay trigger CRON para reset diario

**Impacto:** Los límites diarios de ganancias no se pueden implementar. Los usuarios podrían "farmear" infinitamente en un día.

**Evidencia:**
```sql
-- En tabla user_stats:
ml_coins_earned_today INTEGER DEFAULT 0
-- Pero nunca se resetea con UPDATE ... SET ml_coins_earned_today = 0

-- Se necesita:
SELECT cron.schedule('reset-daily-ml-coins', '0 0 * * *', 
  'UPDATE gamification_system.user_stats SET ml_coins_earned_today = 0')
```

---

#### 3. Streaks NO se resetean por Inactividad
**Criticidad:** CRÍTICO  
**Tabla:** `user_streaks`  
**Problema:** current_streak nunca se decrementa después de inactividad (1+ días).

**Impacto:** Los usuarios mantienen streaks indefinidos incluso sin actividad. Los bonos de streak son permanentes e incorrectos.

**Falta:**
- Función para detectar inactividad (>24 horas)
- Trigger CRON para revisar streaks cada 6 horas
- Lógica de reset en último login

---

#### 4. Leaderboards NO se Actualizan Automáticamente
**Criticidad:** CRÍTICO  
**Campo:** `rankings` (JSONB en tabla leaderboards)  
**Problema:** Los rankings son estáticos. Se almacenan en JSONB pero nunca se recalculan.

**Impacto:** Los leaderboards se quedán obsoletos. El usuario con más coins puede no aparecer en top 10.

**Observación:**
```sql
-- En tabla leaderboards:
rankings JSONB DEFAULT '[]'
-- Nunca se actualiza con UPDATE ... SET rankings = ...
-- Cada consulta devuelve los mismos datos
```

---

#### 5. Logros NO se Desbloquean Automáticamente
**Criticidad:** CRÍTICO  
**Archivo:** `scoring.service.ts:514-517`  
**Línea:** 514-517
```typescript
private async checkAchievements(userId: string, scoreResult: ScoreResult): Promise<any[]> {
    // Simplified - would implement full achievement checking logic
    return [];  // ❌ RETORNA VACÍO - NO IMPLEMENTADO
}
```

**Impacto:** Los achievements nunca se desbloquean automáticamente. El flujo de desbloqueo es completamente manual (línea 123 gamification.controller.ts).

**Requisitos de Logros Nunca Verificados:**
- 10 ejercicios completados
- Score perfecto en X ejercicios
- Racha de 7 días
- Completar módulo
- Social achievements
- Etc.

---

#### 6. Inconsistencia: XP Ganado pero NO afecta Rango
**Criticidad:** CRÍTICO  
**Problema:**
```
ScoringService.awardRewards() → Suma XP a user_stats.total_xp
↓
RanksRepository.checkPromotion() → Checa:
  ✅ modules_completed
  ✅ total_xp
  ✅ average_score
  ↓
Pero NO hay trigger automático que verifique promoción después de sumar XP
```

**Impacto:** Un usuario podría cumplir requisitos de promoción pero NO ser promovido automáticamente. Necesita llamada manual a `/ranks/promote/:userId`.

**Falta:** Hook post-ejercicio que llame a `RanksService.autoCheckPromotion()`

---

### IMPORTANTES (P1 - Impacto Medio-Alto)

#### 7. Logros: Dos Endpoints TODO
**Archivo:** `gamification.routes.ts:173-177`
```typescript
// POST /api/gamification/achievements/check/:userId 
// TODO: Implement check achievement logic

// GET /api/gamification/achievements/progress/:userId/:achievementId
// TODO: Implement achievement progress tracking
```

**Funcionalidad Faltante:**
- No se puede verificar qué logros "casi" ha desbloqueado el usuario
- No se puede ver progreso parcial en logros (ej: 7/10 ejercicios)

---

#### 8. Misiones: Streaks NO se Calculan
**Archivo:** `missions.repository.ts`  
**Línea:** 
```typescript
dailyStreak: 0,          // TODO: Calculate from login history
weeklyStreak: 0,         // TODO: Calculate from weekly completions
```

**Impacto:** Los datos de streak en misiones son siempre 0. No se puede usar streak como métrica en objetivos de misiones.

---

#### 9. Integración Incompleta: Activities Service
**Archivo:** `progress/activities.repository.ts:37-115`

**Problema:** La query UNION de actividades es compleja pero:
- No incluye eventos de logros desbloqueados (only achievements, no full event)
- No incluye cambios de rango
- No incluye compra/uso de power-ups
- Los timestamps pueden no ser consistentes entre tablas

---

#### 10. No hay Limitador de Earning Diario
**Problema:** Cualquier usuario puede hacer spam de ejercicios fáciles para ganar coins infinitamente.

**Necesita:**
```typescript
// Verificar límite diario
if (user.ml_coins_earned_today >= DAILY_LIMIT) {
  throw new Error('Daily coin limit reached')
}
```

---

#### 11. RLS (Row Level Security) Potencialmente Incompleto
**Archivo:** `gamification.routes.ts` - Usar `applyRLS` middleware

**Riesgo:** Endpoints como:
```
GET /coins/metrics          // ← Sin applyRLS (solo authJWT)
GET /leaderboard/global     // ← Sin applyRLS (público)
```

Podrían permitir acceso no autorizado a datos de otros usuarios si RLS DB no está bien configurado.

---

### MODERADOS (P2 - Impacto Medio)

#### 12. Índices Faltantes en DB
**Problemas de Performance:**
- `user_stats(tenant_id, total_xp DESC)` - Para leaderboards
- `exercise_attempts(user_id, completed_at DESC)` - Para historial
- `user_streaks(user_id, is_active)` - Para actualizaciones

Según análisis previo: GAMIFICATION_QUICK_SUMMARY.md línea 119-122

---

#### 13. Transacciones de Coins: Multiplier NO persiste
**Archivo:** `coins.repository.ts:110` y `gamification.repository.ts:100-117`

```typescript
// Se calcula: finalAmount = amount * multiplier
// Se inserta: INSERT INTO ml_coins_transactions (amount, multiplier, ...)

// PERO: multiplier se guarda pero nunca se usa para auditoría/recálculo
// Si hay bug, no se puede verificar: "¿cuál fue el multiplier aplicado?"
```

---

#### 14. Endpoint Redundante: Dos formas de Ganar Coins
**Problema:**
```
POST /coins/earn       (Nueva forma - recomendada)
POST /coins/add        (Legacy - gamification.controller.ts:229)
```

Ambos hacen lo mismo pero:
- `POST /coins/add` usa `GamificationService.addMLCoins()`
- `POST /coins/earn` usa `CoinsService.earnCoins()`
- Código duplicado

---

#### 15. CoinsService.awardExerciseCompletion() NO integrada
**Archivo:** `coins.service.ts:162-191`

```typescript
async awardExerciseCompletion(
    userId: string,
    score: number,
    difficulty: string,
    multiplier: number = 1.0
)
```

**Problema:** Existe pero NO se llama desde `scoring.service.ts`. 

En su lugar:
```typescript
// scoring.service.ts línea 508
const mlCoins = Math.floor((finalScore / 100) * (exercise.mlCoinsReward || 5))
// Cálculo inline - no usa awardExerciseCompletion()
```

---

### ADVERTENCIAS (P3 - Impacto Bajo)

#### 16. Leaderboard por Coins vs por XP
**Problema:** 
- Endpoint `GET /coins/leaderboard` (global por coins)
- Endpoint `GET /leaderboard/global` (probablemente por XP)
- ¿Son diferentes o redundantes?

**Recomendación:** Documentar criterios de cada uno.

---

#### 17. No hay Auditoría de Fraude
**Problema:** Si un admin da coins incorrectamente:
```typescript
transaction_type: 'admin_adjustment'  // ✅ Se registra
// Pero no hay validación de si admin tiene derecho
```

---

#### 18. Misiones: Plantillas Hardcodeadas
**Archivo:** `missions.templates.ts`

**Problema:** Templates de misiones están hardcodeadas. Si se necesitan cambiar, requiere redeploy.

**Recomendación:** Mover a configuración en DB.

---

## FUNCIONALIDADES IMPLEMENTADAS

### ✅ COMPLETAMENTE IMPLEMENTADAS

| Funcionalidad | Archivo | Líneas | Estado |
|---------------|---------|--------|--------|
| **Listado de Rangos** | ranks.service.ts | 19-26 | ✅ |
| **Info Rango Usuario** | ranks.service.ts | 52-108 | ✅ |
| **Check Promoción** | ranks.service.ts | 113-125 | ✅ |
| **Promocionar Usuario** | ranks.service.ts | 130-177 | ✅ |
| **Historial de Rangos** | ranks.service.ts | 182-198 | ✅ |
| **Obtener Multiplicador** | ranks.service.ts | 203-216 | ✅ |
| **Obtener Balance Coins** | coins.service.ts | 36-58 | ✅ |
| **Otorgar Coins** | coins.service.ts | 63-83 | ✅ |
| **Gastar Coins** | coins.service.ts | 88-110 | ✅ |
| **Historial Transacciones** | coins.service.ts | 115-136 | ✅ |
| **Leaderboard Coins** | coins.service.ts | 141-157 | ✅ |
| **Estadísticas Ingresos** | coins.service.ts | 245-263 | ✅ |
| **Métricas Económicas** | coins.service.ts | 268-285 | ✅ |
| **Listar Logros** | gamification.service.ts | 139-159 | ✅ |
| **Logros Usuario** | gamification.service.ts | 168-191 | ✅ |
| **Desbloquear Logro** | gamification.service.ts | 200-245 | ✅ |
| **Inventario Power-ups** | powerups.service.ts | 15-47 | ✅ |
| **Comprar Power-up** | powerups.service.ts | 49-85 | ✅ |
| **Usar Power-up** | powerups.service.ts | 87-102 | ✅ |
| **Leaderboard Global** | leaderboard.service.ts | Implementado | ✅ |
| **Leaderboard Escuela** | leaderboard.service.ts | Implementado | ✅ |
| **Leaderboard Aula** | leaderboard.service.ts | Implementado | ✅ |
| **Leaderboard Semanal** | leaderboard.service.ts | Implementado | ✅ |
| **Posición Usuario** | leaderboard.service.ts | Implementado | ✅ |
| **Misiones Diarias** | missions.service.ts | 31-46 | ✅ |
| **Misiones Semanales** | missions.service.ts | 51-66 | ✅ |
| **Misiones Especiales** | missions.service.ts | 71-79 | ✅ |
| **Crear Misiones** | missions.service.ts | 84-133 | ✅ |
| **Actividades Usuario** | activities.service.ts | 27-34 | ✅ |
| **Estadísticas Actividades** | activities.service.ts | 42-50 | ✅ |
| **Scoring Automático (13 tipos)** | scoring.service.ts | 84-121 | ✅ |
| **Multiplicadores Aplicados** | scoring.service.ts | 335-402 | ✅ |
| **Transacciones ML Coins** | coins.repository.ts | 88-120 | ✅ |

---

## FUNCIONALIDADES INCOMPLETAS

### ❌ PARCIALMENTE IMPLEMENTADAS

| Funcionalidad | Estado | Completitud | Requerido | Archivo |
|---------------|--------|-------------|-----------|---------|
| **Desbloqueo Automático Logros** | ⚠️ Manual solo | 5% | Crítico | scoring.service.ts:514 |
| **Check Logros Disponibles** | ❌ TODO | 0% | Importante | gamification.routes.ts:173 |
| **Progreso Logros** | ❌ TODO | 0% | Importante | gamification.routes.ts:176 |
| **Cálculo Streaks Diarios** | ⚠️ Hardcoded 0 | 20% | Importante | missions.repository.ts |
| **Reset Diario Coins** | ❌ No existe | 0% | Crítico | (Base de datos) |
| **Promoción Automática Post-Ejercicio** | ❌ Manual | 0% | Crítico | (Necesita hook) |
| **Aplicar Multiplicador Rango a Coins** | ⚠️ Parcial | 50% | Crítico | coins.service.ts:63 |
| **Leaderboards Actualizados en Tiempo Real** | ❌ Estáticos | 0% | Crítico | leaderboard.service.ts |
| **Auditoría de Transacciones Frau dudosas** | ❌ No existe | 0% | Moderado | (Logging) |

---

## BUGS Y INCONSISTENCIAS

### BUG 1: Scoring Service - checkAchievements retorna vacío
**Archivo:** `scoring.service.ts:514-517`  
**Severidad:** CRÍTICO  
**Código:**
```typescript
private async checkAchievements(userId: string, scoreResult: ScoreResult): Promise<any[]> {
    // Simplified - would implement full achievement checking logic
    return [];  // ⚠️ SIEMPRE RETORNA VACÍO ARRAY
}
```

**Impacto:** `achievements` en SubmissionResponse siempre es `[]` aunque usuario debería desbloquear logros.

**Fix Requerido:**
```typescript
private async checkAchievements(userId: string, scoreResult: ScoreResult): Promise<any[]> {
    // Implementar lógica real:
    // - Checa si 10 ejercicios completados → unlock "Decathlon"
    // - Checa si score perfecto → unlock "Perfect Score"
    // etc.
}
```

---

### BUG 2: CoinsService.awardExerciseCompletion() Nunca se Llama
**Archivo:** `coins.service.ts:162-191` vs `scoring.service.ts:495-509`  
**Severidad:** MODERADO  
**Descripción:**

El método `awardExerciseCompletion()` existe pero nunca se usa. En su lugar, se calcula inline:

```typescript
// scoring.service.ts - awardRewards()
const mlCoins = Math.floor((finalScore / 100) * (exercise.mlCoinsReward || 5));

// vs coins.service.ts - awardExerciseCompletion() - NO LLAMADO
async awardExerciseCompletion(userId: string, score: number, difficulty: string, multiplier?: number)
```

**Impacto:** Código muerto, sin importancia funcional pero es deuda técnica.

---

### BUG 3: Multiplicador NO se aplica desde CoinsService
**Archivo:** `coins.service.ts:162-191`  
**Severidad:** CRÍTICO  
**Código:**
```typescript
async awardExerciseCompletion(..., multiplier: number = 1.0) {
    let amount = this.EARNING_RULES.EXERCISE_COMPLETION;  // 15
    
    // + Perfect bonus calculations
    
    return this.earnCoins({
        userId,
        amount,
        reason: `Exercise completed (score: ${score}%)`,
        transactionType: 'earned_exercise',
        multiplier  // ← SE PASA pero...
    });
}
```

**El Problema:** En `earnCoins()`, se recibe `params.multiplier` pero:
- NO se calcula del rango actual
- Solo se usa si se pasa explícitamente
- No hay defecto a multiplicador del rango

---

### BUG 4: Comodines Inventory inicialmente NULL
**Archivo:** `powerups.service.ts:15-21`  
**Severidad:** MODERADO  
**Código:**
```typescript
async getInventory(userId: string) {
    let inventory = await this.powerupsRepository.getInventory(userId, dbClient);
    
    if (!inventory) {
        inventory = await this.powerupsRepository.initializeInventory(userId, dbClient);
        // ← Se inicializa DENTRO del servicio
    }
}
```

**Impacto:** Primer acceso es más lento. Debería inicializarse en trigger DB post-registro usuario.

---

### BUG 5: Transaction Type Validation Débil
**Archivo:** `gamification.routes.ts:67-75` y `coins.repository.ts:39`  
**Severidad:** BAJO  
**Código:**
```typescript
const earnCoinsSchema = Joi.object({
    transactionType: Joi.string().required(),  // ← SIN ENUM
    // Debería ser:
    // transactionType: Joi.string().valid(
    //   'earned_exercise', 'earned_module', ..., 'admin_adjustment'
    // ).required()
});
```

**Impacto:** Se pueden registrar tipos de transacción inválidos.

---

## CÓDIGO MUERTO O SIN USAR

### 1. GamificationController Legacy Methods
**Archivo:** `gamification.controller.ts`

```typescript
addMLCoins()        // Línea 40-53 - Duplicado de coins.controller.earnCoins()
getTransactions()   // Línea 60-78 - Duplicado de coins.controller.getTransactions()
```

**Razón:** Endpoints legacy `/coins/add` y `/transactions/:userId` usan estos.

**Recomendación:** Deprecar en favor de nuevos endpoints.

---

### 2. RanksController.getMultiplier()
**Archivo:** `ranks.controller.ts` (existe pero no se llama)

**Observación:** Endpoint existe en routes pero parece no usarse desde frontend.

---

### 3. Método checkAchievements() Incomplete
**Archivo:** `scoring.service.ts:514-517`

**Status:** Código "esqueleto" que retorna vacío.

---

### 4. MissionsService - Streak Calculations Stub
**Archivo:** `missions.repository.ts`

```typescript
dailyStreak: 0,    // TODO: Calculate from login history
weeklyStreak: 0,   // TODO: Calculate
```

---

### 5. ActivitiesService - Unused Filter Method
**Archivo:** `activities.service.ts:60-67`

```typescript
async getUserActivitiesByType(...) {
    // Filtra después de obtener todas
    const activities = await this.getUserActivities(userId, limit * 2);
    return activities.filter(a => a.type === type).slice(0, limit);
}
```

**Problema:** Ineficiente, debería ser filtrado en query DB.

---

## REFERENCIAS DE CÓDIGO

### Controllers
- `/gamification/gamification.controller.ts` - Legacy endpoints
- `/gamification/coins.controller.ts` - ML Coins endpoints
- `/gamification/ranks.controller.ts` - Maya Ranks endpoints
- `/gamification/powerups.controller.ts` - Power-ups endpoints
- `/gamification/leaderboard.controller.ts` - Leaderboards endpoints
- `/gamification/missions/missions.controller.ts` - Missions endpoints
- `/progress/activities.controller.ts` - Activities endpoints
- `/educational/exercises.controller.ts` - Exercise submission
- `/educational/progress.controller.ts` - Progress dashboard

### Services
- `/gamification/gamification.service.ts` - Orchestration (legacy)
- `/gamification/coins.service.ts` - Coins economy logic
- `/gamification/ranks.service.ts` - Maya ranks progression
- `/gamification/powerups.service.ts` - Power-ups management
- `/gamification/leaderboard.service.ts` - Rankings
- `/gamification/missions/missions.service.ts` - Missions management
- `/educational/scoring.service.ts` - Exercise scoring & rewards
- `/educational/exercises.service.ts` - Exercise management
- `/educational/progress.service.ts` - Progress tracking
- `/progress/activities.service.ts` - Activity aggregation

### Repositories
- `/gamification/gamification.repository.ts` - Legacy DB ops
- `/gamification/coins.repository.ts` - Coins transactions
- `/gamification/ranks.repository.ts` - Ranks DB ops
- `/gamification/powerups.repository.ts` - Power-ups inventory
- `/gamification/leaderboard.repository.ts` - Leaderboards queries
- `/gamification/missions/missions.repository.ts` - Missions DB ops
- `/progress/activities.repository.ts` - Activity aggregation query
- `/educational/exercises.repository.ts` - Exercise data
- `/educational/progress.repository.ts` - Progress data

### Routes
- `/gamification/gamification.routes.ts` - Main gamification router (43 endpoints)
- `/gamification/missions/missions.routes.ts` - Missions sub-router
- `/educational/educational.routes.ts` - Educational router
- (Progress routes integrated in educational.routes.ts)

### Types
- `/gamification/gamification.types.ts` - Gamification interfaces (80 lines)
- `/gamification/missions/missions.types.ts` - Mission types
- `/educational/educational.types.ts` - Educational interfaces

### Schemas & Validation
- `/gamification/gamification.routes.ts` - Joi schemas (lines 67-102)
- `/gamification/missions/missions.validation.ts` - Mission validation

### Database
- `/database/clean_ddl/02_gamification_tables.sql` - Schema
- `/database/clean_ddl/10_functions.sql` - PL/pgSQL functions
- `/database/clean_ddl/11_triggers.sql` - Triggers
- `/database/seed_data/01_achievements_seed.sql` - Achievement data
- `/database/seed_data/02_system_config_seed.sql` - Configuration

---

## RECOMENDACIONES Y PRÓXIMOS PASOS

### CRÍTICO (Hacer Inmediatamente)

1. **Implementar Multiplicadores de Rango en Coins**
   - Modificar `coinsService.earnCoins()` para consultar rango actual
   - Aplicar multiplicador si no se proporciona

2. **Implementar Reset Diario de ML Coins**
   - Crear función CRON en DB
   - Schedule con pg_cron cada medianoche

3. **Implementar Detección y Reset de Streaks**
   - Función para detectar inactividad >24h
   - CRON cada 6 horas

4. **Implementar Leaderboards Dinámicas**
   - Trigger post-transacción para actualizar JSONB rankings
   - O cambiar a vista materializada

5. **Implementar Desbloqueo Automático de Logros**
   - Completar `checkAchievements()` en ScoringService
   - Llamar post-ejercicio

### IMPORTANTE (Hacer en Sprint Actual)

6. Implementar dos endpoints TODO de achievements
7. Implementar cálculo de streaks en misiones
8. Integración automática de promoción post-ejercicio
9. Auditoría completa de transacciones
10. Tests completos de multiplicadores

### MODERADO (Siguiente Sprint)

11. Limpiar código duplicado (legacy endpoints)
12. Agregar índices DB faltantes
13. Mover templates de misiones a configuración
14. Mejorar queries de actividades (filtrado en DB)
15. Deprecar endpoints legacy

---

**Fin del Reporte**

Documento Generado: 20/10/2025
