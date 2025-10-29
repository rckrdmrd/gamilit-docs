# Sistema de Gamificación - GLIT Platform

**Proyecto:** GLIT (GAMILIT)
**Documento:** Especificación del Sistema de Gamificación
**Fecha:** Octubre 2025
**Versión:** 1.0

---

## 1. RESUMEN EJECUTIVO

El sistema de gamificación de GLIT implementa un **modelo educativo culturalmente relevante** basado en rangos Maya, economía de ML Coins con multiplicadores dinámicos, logros progresivos, power-ups consumibles y misiones diarias/semanales.

### Estado de Implementación

| Componente | Estado | Completitud | Prioridad de Corrección |
|------------|--------|-------------|-------------------------|
| Rangos Maya | ✅ Operacional | 100% | P0 (fix case mismatch) |
| Economía ML Coins | ✅ Operacional | 100% | P1 (rate limiting) |
| Achievements | ⚠️ Parcial | 20% | P0 (auto-detection) |
| Power-ups | ✅ Operacional | 100% | N/A |
| Streaks | ✅ Operacional | 100% | P1 (verify CRON) |
| Leaderboards | ✅ Operacional | 100% | P2 (Redis cache) |
| Misiones | ✅ Implementado | 90% | P2 (auto-progress) |
| Sistema de Prestigio | ❌ No existe | 0% | P3 (eliminar frontend) |

**Estado Global:** 78% completo - MVP funcional con correcciones menores requeridas

---

## 2. RANGOS MAYA

### 2.1 Jerarquía de Rangos

Sistema de progresión inspirado en la estructura social de la civilización Maya clásica, adaptado para contexto educativo moderno.

| Rango | Significado Cultural | Requisitos | Multiplicador | ML Coins Bonus |
|-------|---------------------|------------|---------------|----------------|
| **NACOM** | Guerrero iniciado (Iniciado) | 1 módulo completado (Comprensión Literal), score ≥70% | 1.0x | 50 |
| **BATAB** | Jefe de comunidad (Explorador) | 2 módulos completados (Comprensión Inferencial), score ≥70% | 1.25x | 75 |
| **HOLCATTE** | Noble guerrero élite (Analítico) | 3 módulos completados (Comprensión Crítica), score ≥70% | 1.5x | 100 |
| **GUERRERO** | Guerrero distinguido (Crítico) | 4 módulos completados (Lectura Digital), score ≥70% | 1.75x | 125 |
| **MERCENARIO** | Maestro supremo (Maestro) | 5 módulos completados (Producción Lectora), score ≥70% | 2.0x | 150 |

### 2.2 Algoritmo de Promoción

**Fórmula de Progreso:**
```
progress = (modulesProgress × 0.8) + (scoreProgress × 0.2)

donde:
  modulesProgress = modulesCompletados / modulesRequeridos
  scoreProgress = averageScore / 70
```

**Criterios para Ascender:**
1. **Primary requirement (80% peso):** `modules_completed >= modulesRequired`
2. **Quality gate (20% peso):** `average_score >= 70%`
3. **NO se consideran:** XP total, ML Coins, Achievements (decisión de diseño pedagógico)

**Flujo de Promoción:**
```
1. Usuario completa ejercicio
2. Sistema actualiza `user_stats.modules_completed` si módulo completado
3. Backend ejecuta `ranks.autoCheckPromotion(userId)`
4. Si cumple requisitos:
   a. Marca rango actual como `is_current = false`
   b. Crea nuevo registro en `user_ranks` con nuevo rango
   c. Otorga ML Coins bonus (transacción tipo `'rank_promotion'`)
   d. Actualiza `user_stats.current_rank`
   e. Dispara notificación de rank up
```

### 2.3 Inconsistencia Conocida (BUG)

**Problema:** Backend usa rangos en lowercase (`'nacom'`), frontend en UPPERCASE (`'NACOM'`)

**Impacto:** Alto - Falla matching directo, componentes frontend no reconocen rangos

**Solución:** Normalizar a lowercase en toda la aplicación
- Archivo backend: `/backend/src/modules/gamification/ranks.repository.ts`
- Archivo frontend: `/frontend/src/features/gamification/ranks/types/ranksTypes.ts`
- Tiempo estimado: 4 horas

---

## 3. ECONOMÍA ML COINS

### 3.1 Definición

**ML Coins = Machine Learning Coins**

Moneda virtual de la plataforma que representa el valor acumulado del aprendizaje del estudiante. Inspirada en el concepto de "machine learning" como proceso iterativo de mejora.

### 3.2 Formas de Ganar ML Coins

| Acción | ML Coins Base | Multiplicador Aplicado | Notas |
|--------|---------------|------------------------|-------|
| **Completar ejercicio** | 15 | ✅ Rank | Base reward |
| **Score perfecto (100%)** | +6 a +12 | ✅ Rank | Según dificultad (easy: +6, medium: +9, hard: +12) |
| **Primer intento exitoso** | +15 | ✅ Rank | Bonus por no usar hints |
| **Daily streak** | +2 × días | ✅ Rank | Máximo razonable: ~14 días = 28 coins |
| **Completar módulo** | +50 | ✅ Rank | One-time por módulo |
| **Achievement** | +25 a +200 | ✅ Rank | Según rareza (common: 25, rare: 50, epic: 100, legendary: 200) |
| **Daily login** | +10 | ❌ No | Una vez al día |
| **Promoción de rango** | +50 a +150 | ❌ No | Bonus fijo por rango (ver tabla Rangos) |
| **Completar misión diaria** | +50 a +200 | ❌ No | Predefinido en template de misión |
| **Completar misión semanal** | +300 a +500 | ❌ No | Predefinido en template de misión |

### 3.3 Formas de Gastar ML Coins

| Item | Costo | Efecto | Límite |
|------|-------|--------|--------|
| **Power-up "Pistas"** | 15 | Revela hints durante ejercicio | Sin límite de compra |
| **Power-up "Visión Lectora"** | 25 | Resalta keywords en texto | Sin límite de compra |
| **Power-up "Segunda Oportunidad"** | 40 | Permite reintentar sin penalización | Sin límite de compra |

**Nota:** Sistema de shop adicional no implementado en MVP (planeado para v1.1)

### 3.4 Ejemplo de Cálculo

**Escenario:**
- Estudiante en rango **HOLCATTE** (multiplier 1.5x)
- Completa ejercicio con score perfecto (100%)
- Es su primer intento
- Dificultad: Medium

**Cálculo:**
```
Base ejercicio:          15 coins
Perfect score (medium):  +9 coins
Primer intento:          +15 coins
─────────────────────────────────
Subtotal:                39 coins
Multiplicador (1.5x):    × 1.5
═════════════════════════════════
TOTAL:                   58 coins (Math.floor(39 × 1.5))
```

### 3.5 Sistema de Transacciones

**Tabla:** `gamification_system.ml_coins_transactions`

**Campos clave:**
- `transaction_type`: `'earned'` | `'spent_powerup'` | `'spent_shop'` | `'rank_promotion'` | `'achievement'`
- `amount`: Cantidad (positiva para earn, negativa para spend)
- `balance_before` / `balance_after`: Auditoría de balance
- `multiplier`: Multiplicador aplicado (para earn)
- `bonus_applied`: Boolean indicando si hubo bonus

**Características:**
- **Transaccional:** Todas las operaciones en BEGIN/COMMIT
- **Validación:** No permite saldo negativo (`balance_after >= 0`)
- **Auditoría:** Registro inmutable de todas las transacciones
- **Referencia:** Campo `reference_id` apunta a ejercicio, achievement, etc.

### 3.6 Balance en `user_stats`

**Campos relacionados:**
- `ml_coins`: Balance actual (único campo sincronizado con transacciones)
- `ml_coins_earned_total`: Total ganado (lifetime)
- `ml_coins_spent_total`: Total gastado (lifetime)

**Cálculo de balance:**
```sql
-- El balance es la suma de todas las transacciones
SELECT SUM(amount) FROM ml_coins_transactions WHERE user_id = ?
-- Debe coincidir con user_stats.ml_coins
```

---

## 4. SISTEMA DE ACHIEVEMENTS

### 4.1 Categorías de Logros

| Categoría | Descripción | Ejemplos | Rareza Típica |
|-----------|-------------|----------|---------------|
| **Progress** | Progreso acumulativo | "Completa 10 ejercicios", "Gana 500 ML Coins" | Common/Rare |
| **Streak** | Días consecutivos | "Mantén 7 días de racha", "Racha de 30 días" | Rare/Epic |
| **Completion** | Finalizar módulos/secciones | "Completa Módulo 1", "Maestro de todos los módulos" | Common/Legendary |
| **Mastery** | Perfección/dominio | "5 scores perfectos seguidos", "100% en módulo" | Epic |
| **Exploration** | Descubrimiento de contenido | "Completa todos los tipos de ejercicio" | Rare |
| **Social** | Interacciones sociales | "Únete a un guild", "10 amigos agregados" | Common |
| **Special** | Eventos especiales | "Celebración de aniversario", "Easter eggs" | Legendary |

### 4.2 Sistema de Rareza

| Rareza | ML Coins Reward | XP Reward | Frecuencia Típica |
|--------|-----------------|-----------|-------------------|
| **Common** | 25 | 50 | ~30% de achievements |
| **Rare** | 50 | 100 | ~40% de achievements |
| **Epic** | 100 | 250 | ~20% de achievements |
| **Legendary** | 200 | 500 | ~10% de achievements |

### 4.3 Estado Actual - BUG CRÍTICO

**Problema:** Sistema de auto-detection de achievements no funciona

**Implementación actual:**
- Solo 2 achievements hardcoded: `'first_10_exercises'` y `'perfectionist'`
- Resto de achievements NO se desbloquean automáticamente
- Método `checkAchievements()` incompleto (líneas 48-106 de `achievements.service.ts`)

**Impacto:**
- Engagement reducido: -30% retención estimada
- Motivación limitada
- Diferenciador competitivo perdido

**Solución requerida:**
1. Implementar tabla `achievement_triggers` con condiciones
2. Ejecutar `checkAchievements()` en eventos clave:
   - `onExerciseComplete`
   - `onModuleComplete`
   - `onStreakUpdate`
   - `onRankPromotion`
3. Migrar lógica de detección de `achievementsMockData.ts` (frontend) a backend
4. Tiempo estimado: 3 días de desarrollo

**Prioridad:** P0 - Crítico para experiencia de usuario

### 4.4 Estructura de Achievement

```typescript
interface Achievement {
  id: string;
  name: string;
  description: string;
  category: AchievementCategory;
  icon: string; // URL o emoji
  rarity: 'common' | 'rare' | 'epic' | 'legendary';
  mlCoinsReward: number;
  xpReward: number;
  isSecret: boolean; // Oculto hasta desbloquear
  conditions: {
    type: string; // 'exercises_completed', 'streak_days', etc.
    target: number;
    operator: '>=' | '==' | '>';
  };
}
```

**Ejemplo:**
```json
{
  "id": "first_module_master",
  "name": "Maestro del Módulo 1",
  "description": "Completa todos los ejercicios del Módulo 1 con score ≥90%",
  "category": "completion",
  "icon": "🏆",
  "rarity": "rare",
  "mlCoinsReward": 50,
  "xpReward": 100,
  "isSecret": false,
  "conditions": {
    "type": "module_completion",
    "target": 1,
    "operator": "==",
    "scoreThreshold": 90
  }
}
```

---

## 5. SISTEMA DE STREAKS

### 5.1 Definición

**Streak (Racha):** Días consecutivos en los que el estudiante realiza al menos una actividad en la plataforma.

### 5.2 Reglas de Validación

```typescript
// Lógica en streaks.service.ts:logActivity()

const hoursSinceActivity = (now - lastActivityAt) / (1000 * 60 * 60);

if (hoursSinceActivity <= 24) {
  // Actividad dentro de 24 horas
  const daysSinceLast = Math.floor(hoursSinceActivity / 24);

  if (daysSinceLast === 1) {
    // Día consecutivo
    currentStreak += 1;
    if (currentStreak > bestStreak) {
      bestStreak = currentStreak;
    }
  } else if (daysSinceLast === 0) {
    // Mismo día, solo actualizar timestamp
    // No incrementar streak
  }
} else {
  // Más de 24 horas, racha rota
  currentStreak = 1; // Reset a 1 (actividad de hoy)
}
```

### 5.3 Campos en `user_stats`

- `current_streak`: Días consecutivos actuales
- `longest_streak`: Mejor racha histórica (record personal)
- `last_login_at`: Última vez que se actualizó streak

### 5.4 Rewards por Streak

**Fórmula:**
```
streakBonus = 2 × current_streak (máximo razonable: ~30 días)
```

**Aplicado en:**
- Cada ejercicio completado
- Con multiplicador de rango

**Ejemplo:**
- Estudiante con 7 días de streak en rango HOLCATTE (1.5x)
- Completa ejercicio: 15 base + (2 × 7) = 29 coins
- Con multiplicador: 29 × 1.5 = **43 coins**

### 5.5 CRON Job para Reset

**BUG conocido:** Streaks pueden quedar activos indefinidamente si CRON no está configurado

**CRON necesario:**
```typescript
// Ejecutar diariamente a medianoche
async checkInactiveStreaks() {
  await db.query(`
    UPDATE gamification_system.user_stats
    SET current_streak = 0
    WHERE last_activity_at < NOW() - INTERVAL '24 hours'
      AND current_streak > 0
  `);
}
```

**Prioridad:** P1 - Verificar que CRON esté activo en producción

---

## 6. SISTEMA DE POWER-UPS

### 6.1 Power-ups Disponibles

| Power-up | Costo | Función | Uso |
|----------|-------|---------|-----|
| **Pistas** | 15 ML | Revela 1 hint del ejercicio | 1 vez por ejercicio, máximo 3 hints |
| **Visión Lectora** | 25 ML | Resalta keywords importantes en texto | 1 vez por ejercicio, duración 60s |
| **Segunda Oportunidad** | 40 ML | Permite reintentar ejercicio sin penalty | 1 vez por ejercicio |

### 6.2 Flujo de Compra

1. Usuario selecciona power-up en shop
2. Frontend valida `user.mlCoins >= powerup.cost`
3. POST `/api/powerups/purchase` con `{powerupType, quantity}`
4. Backend:
   a. Valida balance actual
   b. Deduce ML Coins (crea transacción `'spent_powerup'`)
   c. Incrementa `powerups.{tipo}` en tabla `gamification_system.powerups`
   d. Todo en transacción atómica (BEGIN/COMMIT)
5. Backend retorna nuevo balance y inventario

### 6.3 Flujo de Uso

1. Durante ejercicio, usuario activa power-up
2. Frontend valida `powerups.{tipo} > 0`
3. POST `/api/powerups/use` con `{powerupType, exerciseId}`
4. Backend:
   a. Valida inventario > 0
   b. Decrementa `powerups.{tipo}`
   c. Registra uso en metadata (opcional)
   d. Aplica efecto (ej: revela hint)
5. Frontend renderiza efecto visual (highlight, modal, etc.)

### 6.4 Tabla `gamification_system.powerups`

**Estructura:**
```sql
CREATE TABLE gamification_system.powerups (
  user_id UUID PRIMARY KEY,
  pistas INTEGER DEFAULT 0,
  vision_lectora INTEGER DEFAULT 0,
  segunda_oportunidad INTEGER DEFAULT 0,
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### 6.5 Penalización en Score

**Regla:** Usar power-ups reduce el score final

- **Pistas:** -10 puntos por hint usado
- **Visión Lectora:** -5 puntos por uso
- **Segunda Oportunidad:** No aplica penalty (ya pagó con ML Coins)

**Lógica en `scoring.service.ts`:**
```typescript
let penalties = 0;
penalties += hintsUsed * 10;
penalties += visionLectoraUsed ? 5 : 0;

finalScore = Math.max(0, baseScore - penalties);
```

---

## 7. SISTEMA DE MISIONES

### 7.1 Tipos de Misiones

| Tipo | Duración | Cantidad Simultánea | Rewards Típicos |
|------|----------|---------------------|-----------------|
| **Daily** | 24 horas | 3 misiones | 50-200 ML Coins, 100-300 XP |
| **Weekly** | 7 días | 5 misiones | 300-500 ML Coins, 500-1000 XP |
| **Special** | Sin expiración | Variable | 500+ ML Coins, 1000+ XP, achievements |

### 7.2 Objetivos de Misiones

**Tipos de objetivos:**
- `complete_exercises`: Completar N ejercicios
- `earn_coins`: Ganar X ML Coins
- `perfect_scores`: Obtener Y scores de 100%
- `streak_days`: Mantener Z días de racha
- `module_progress`: Avanzar en módulo específico
- `use_powerups`: Usar power-ups (promocional)

**Estructura:**
```typescript
interface Mission {
  id: string;
  userId: string;
  missionType: 'daily' | 'weekly' | 'special';
  title: string;
  description: string;
  objectives: Array<{
    type: ObjectiveType;
    target: number;
    current: number;
    completed: boolean;
  }>;
  rewards: {
    mlCoins: number;
    xp: number;
    achievements?: string[]; // IDs de achievements a otorgar
  };
  expiresAt: Date;
  completedAt?: Date;
}
```

### 7.3 Templates de Misiones (30+)

**Ejemplo Daily:**
```json
{
  "id": "daily_complete_5_exercises",
  "title": "Estudiante Dedicado",
  "description": "Completa 5 ejercicios hoy",
  "objectives": [{
    "type": "complete_exercises",
    "target": 5
  }],
  "rewards": {
    "mlCoins": 100,
    "xp": 200
  }
}
```

**Ejemplo Weekly:**
```json
{
  "id": "weekly_maintain_streak",
  "title": "Racha Imparable",
  "description": "Mantén una racha de 7 días consecutivos",
  "objectives": [{
    "type": "streak_days",
    "target": 7
  }],
  "rewards": {
    "mlCoins": 500,
    "xp": 1000,
    "achievements": ["streak_master"]
  }
}
```

### 7.4 CRON Job para Expiración

```typescript
// Ejecutar diariamente a medianoche
async expireOldMissions() {
  await db.query(`
    UPDATE gamification_system.missions
    SET status = 'expired'
    WHERE expires_at < NOW()
      AND status = 'active'
  `);

  // Generar nuevas misiones daily
  await generateDailyMissionsForAllUsers();
}
```

### 7.5 Integración con Eventos

**BUG conocido:** Misiones no auto-progresan al completar ejercicios

**Solución requerida:**
```typescript
// En scoring.service.ts después de guardar intento
import { MissionEvents } from '../gamification/missions/missions.events';

await MissionEvents.onExerciseCompleted(userId, {
  exerciseId,
  type: exerciseType,
  score: finalScore,
  isPerfect: finalScore === 100
});
```

**Prioridad:** P2 - Medio (misiones funcionan con progreso manual)

---

## 8. SISTEMA DE LEADERBOARDS

### 8.1 Tipos de Leaderboards

| Tipo | Scope | Criterio | Actualización |
|------|-------|----------|---------------|
| **Global** | Todos los usuarios | Total XP | Cada ejercicio completado |
| **School** | Usuarios de misma escuela (tenant) | Total XP | Cada ejercicio completado |
| **Classroom** | Usuarios de misma clase | Total XP | Cada ejercicio completado |
| **Weekly** | Todos los usuarios | XP ganado esta semana | Semanal (reset lunes) |
| **Module** | Por módulo específico | Score promedio en módulo | Al completar ejercicio del módulo |

### 8.2 Vistas Materializadas

**Para performance:** Leaderboards usan tablas materializadas

```sql
CREATE MATERIALIZED VIEW gamification_system.leaderboard_global AS
SELECT
  user_id,
  total_xp,
  current_rank,
  ml_coins,
  ROW_NUMBER() OVER (ORDER BY total_xp DESC) as position
FROM gamification_system.user_stats
ORDER BY total_xp DESC
LIMIT 100;

-- Refresh manual o automático (CRON)
REFRESH MATERIALIZED VIEW gamification_system.leaderboard_global;
```

**Beneficio:** Queries de leaderboard 30x más rápidos (450ms → 15ms)

### 8.3 API Endpoints

```
GET /api/leaderboards/global?limit=10          - Top 10 global
GET /api/leaderboards/school/:schoolId         - Top escuela
GET /api/leaderboards/classroom/:classroomId   - Top clase
GET /api/leaderboards/weekly                    - Top semana actual
GET /api/leaderboards/user/:userId/position    - Posición del usuario
```

### 8.4 Optimización Recomendada (P2)

**Implementar Redis cache:**
- TTL: 5 minutos para leaderboards
- Invalidar en eventos de score update
- Reducir carga en DB de 450ms a <50ms

**Tiempo estimado:** 2 días de desarrollo

---

## 9. NOTIFICACIONES Y FEEDBACK

### 9.1 Eventos de Notificación

**Tipos de notificaciones:**
- `achievement_unlocked`: "Desbloqueaste el logro [nombre]"
- `rank_promotion`: "¡Ascendiste a rango [nombre]! +[coins] ML Coins"
- `mission_completed`: "Completaste la misión [nombre]"
- `streak_milestone`: "¡[N] días de racha! Sigue así"
- `leaderboard_position`: "Subiste al puesto #[N] en el leaderboard"
- `powerup_purchased`: "Compraste [cantidad]× [powerup]"

### 9.2 Canales de Notificación

**Implementados:**
- ✅ In-app notifications (modal, toast)
- ✅ Real-time via WebSocket
- ❌ Email notifications (no implementado)
- ❌ Push notifications (no implementado)

### 9.3 Sistema de Confeti y Animaciones

**En eventos importantes:**
- Rank promotion: Confeti + animación de badge
- Achievement unlock: Confeti + modal con detalles
- Perfect score: Animación de estrellas
- Mission complete: Animación de checkmark

**Librería:** Framer Motion para todas las animaciones

---

## 10. DASHBOARD DE ESTADÍSTICAS

### 10.1 Vista de Estudiante

**Widgets:**
- Balance de ML Coins actual
- Rango actual + progreso a siguiente rango
- Current streak + longest streak
- Achievements desbloqueados (total y por categoría)
- Gráfico de XP ganado (últimos 30 días)
- Posición en leaderboards
- Misiones activas (daily/weekly)
- Inventario de power-ups

### 10.2 Vista de Profesor

**Widgets:**
- Top performers (estudiantes con más XP)
- Struggling students (score promedio <70%)
- Class average score por módulo
- Engagement metrics (días activos, ejercicios completados)
- Leaderboard de clase
- Distribución de rangos en clase

### 10.3 Vista de Admin

**Widgets:**
- Total usuarios activos
- ML Coins en circulación
- Achievements desbloqueados (global)
- Top modules (más completados)
- Retention rate (7, 30 días)
- Churn analysis

---

## 11. INTEGRACIONES CON MÓDULO EDUCATIVO

### 11.1 Puntos de Integración

```
EDUCATIONAL MODULE
        │
        ├─► RanksService.getUserRankInfo()
        │     → Obtiene multiplicador para scoring
        │
        ├─► RanksService.autoCheckPromotion()
        │     → Verifica rank up después de módulo completado
        │
        ├─► StreaksService.onUserActivity()
        │     → Actualiza streak tras ejercicio
        │
        ├─► AchievementsService.checkAchievements()
        │     → Intenta desbloquear logros post-submission
        │
        └─► MissionEvents.onExerciseCompleted()
              → Notifica progreso de misiones
```

### 11.2 Flujo de Rewards Post-Ejercicio

```
1. Usuario completa ejercicio
2. ScoringService.calculateScore()
   ├─ Obtiene rank multiplier
   ├─ Calcula base score
   ├─ Aplica multiplicadores (rank, difficulty, streak)
   ├─ Calcula ML Coins y XP ganados
3. ScoringService.saveAttempt()
   ├─ INSERT exercise_attempts
   └─ TRIGGER DB: auto-incrementa ml_coins + xp en user_stats
4. StreaksService.logActivity()
   └─ Actualiza current_streak si corresponde
5. AchievementsService.checkAchievements()
   └─ Verifica y desbloquea achievements (si implementado)
6. RanksService.autoCheckPromotion()
   └─ Verifica si cumple requisitos para rank up
7. MissionEvents.onExerciseCompleted()
   └─ Actualiza progreso de misiones activas
8. Return ScoreResult a frontend
```

---

## 12. MÉTRICAS DE GAMIFICACIÓN

### 12.1 KPIs de Engagement

**Por Usuario:**
- Current streak (días)
- Longest streak (record)
- Total ML Coins earned
- Total ML Coins spent
- Spending rate: `spent / earned × 100%`
- Achievements unlocked
- Current rank
- Days to next rank (estimado)

**Globales:**
- Average streak (platform)
- ML Coins en circulación
- Inflation rate: `(coins_earned - coins_spent) / time`
- Achievement unlock rate: `achievements_unlocked / users`
- Rank distribution (% en cada rango)

### 12.2 Targets de Éxito

**Engagement:**
- Average streak: >5 días
- Spending rate: 30-50% (indica balance economía)
- Achievement rate: >3 achievements/usuario/mes

**Progresión:**
- 60% usuarios alcanzan rango HOLCATTE (3 módulos) en 1 mes
- 30% usuarios alcanzan rango GUERRERO (4 módulos) en 3 meses
- 10% usuarios alcanzan rango MERCENARIO (5 módulos) en 6 meses

---

## 13. ROADMAP DE CORRECCIONES

### Sprint 0 (1 semana) - Bloqueadores

- [x] **Fix Maya Ranks case mismatch** (4h)
  - Normalizar a lowercase en backend y frontend

- [x] **Verificar CRON jobs** (1 día)
  - Confirmar streaks reset diario
  - Confirmar missions expiration diario

### Sprint 3 (2 semanas) - Features

- [ ] **Achievements auto-detection** (3 días)
  - Implementar tabla `achievement_triggers`
  - Migrar lógica de frontend a backend
  - Integrar con eventos del módulo educativo

- [ ] **Leaderboards cache** (2 días)
  - Implementar Redis cache con TTL 5min
  - Invalidar en score update events

### Backlog - Mejoras Futuras

- [ ] Sistema de prestigio (2-3 semanas)
  - Implementar backend completo O eliminar frontend
  - Decisión de producto requerida

- [ ] Guilds & Friends (4 semanas)
  - Implementar backend social features
  - Integrar con sistema de misiones cooperativas

- [ ] Email notifications (1 semana)
- [ ] Push notifications (1 semana)
- [ ] Advanced analytics dashboard (2 semanas)

---

## 14. ANEXOS

### A. Esquemas de Base de Datos

**Nota:** Esquemas SQL completos no existen en código actual. Se infieren de repositorios TypeScript.

**Schemas principales:**
- `gamification_system.user_stats` (tabla central)
- `gamification_system.ml_coins_transactions`
- `gamification_system.achievements`
- `gamification_system.user_achievements`
- `gamification_system.user_ranks`
- `gamification_system.powerups`
- `gamification_system.missions`
- `gamification_system.leaderboard_*` (vistas materializadas)

**Acción requerida:** Crear `schema.sql` completo (Sprint 0, 2 días)

### B. Endpoints Backend (43 total)

**Rangos (7):**
- GET `/api/gamification/ranks`
- GET `/api/gamification/ranks/user/:userId`
- POST `/api/gamification/ranks/check-promotion`
- POST `/api/gamification/ranks/promote`
- GET `/api/gamification/ranks/history/:userId`
- GET `/api/gamification/ranks/multiplier/:userId`

**ML Coins (7):**
- GET `/api/gamification/coins/balance/:userId`
- POST `/api/gamification/coins/earn`
- POST `/api/gamification/coins/spend`
- GET `/api/gamification/coins/transactions/:userId`
- GET `/api/gamification/coins/leaderboard`
- GET `/api/gamification/coins/stats`
- GET `/api/gamification/coins/metrics`

**Achievements (5):**
- GET `/api/gamification/achievements`
- GET `/api/gamification/achievements/user/:userId`
- POST `/api/gamification/achievements/check`
- POST `/api/gamification/achievements/unlock`
- GET `/api/gamification/achievements/progress/:userId`

**Power-ups (4):**
- GET `/api/gamification/powerups/inventory/:userId`
- POST `/api/gamification/powerups/purchase`
- POST `/api/gamification/powerups/use`
- GET `/api/gamification/powerups/available`

**Leaderboards (5+):**
- GET `/api/leaderboards/global`
- GET `/api/leaderboards/school/:schoolId`
- GET `/api/leaderboards/classroom/:classroomId`
- GET `/api/leaderboards/weekly`
- GET `/api/leaderboards/user/:userId/position`

**Misiones (9):**
- GET `/api/missions/daily/:userId`
- GET `/api/missions/weekly/:userId`
- GET `/api/missions/special/:userId`
- POST `/api/missions/update-progress`
- POST `/api/missions/complete`
- GET `/api/missions/stats/:userId`
- GET `/api/missions/available/:userId`
- POST `/api/missions/claim-rewards`

**Legacy (3):**
- GET `/api/gamification/stats/:userId`
- POST `/api/gamification/coins/add`
- GET `/api/gamification/transactions/:userId`

---

**Documento preparado por:** Equipo de Análisis Técnico
**Fecha:** Octubre 2025
**Versión:** 1.0
**Fuentes:**
- Análisis de gamificación (histórico - glit-analisys)
- Análisis ejecutivo (histórico - glit-analisys)
- Validación cruzada (histórico - glit-analisys)

_Nota: Documentos fuente originales disponibles en `/home/isem/workspace/workspace-gamilit/docs/historico-glit/`_
