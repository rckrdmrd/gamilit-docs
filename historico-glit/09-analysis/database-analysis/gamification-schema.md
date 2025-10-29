# REPORTE DETALLADO: ESTRUCTURA DE BASE DE DATOS DE GAMIFICACIÓN - PROYECTO GLIT

**Fecha de Análisis:** Octubre 2025  
**Nivel de Profundidad:** Muy Exhaustivo  
**Scope:** Base de datos PostgreSQL - Schema gamification_system

---

## TABLA DE CONTENIDOS

1. [Resumen Ejecutivo](#resumen-ejecutivo)
2. [Arquitectura General](#arquitectura-general)
3. [Esquema gamification_system](#esquema-gamification_system)
4. [Esquema progress_tracking](#esquema-progress_tracking)
5. [Esquema educational_content](#esquema-educational_content)
6. [Funciones y Triggers](#funciones-y-triggers)
7. [Problemas Identificados](#problemas-identificados)
8. [Elementos Faltantes](#elementos-faltantes)
9. [Relaciones y Flujos de Datos](#relaciones-y-flujos-de-datos)

---

## RESUMEN EJECUTIVO

El sistema de gamificación de GLIT está construido sobre una arquitectura robusta con:
- **8 tablas principales** en schema gamification_system
- **5 tablas de progreso** en schema progress_tracking
- **Múltiples funciones PL/pgSQL** para actualización de estadísticas
- **Sistema completo de monedas (ML Coins)** con 16 tipos de transacción
- **Sistema de Rangos Maya** (5 rangos progresivos)
- **Sistema de Logros/Achievements** con categorías y rareza
- **Inventario de Comodines** (Pistas, Visión Lectora, Segunda Oportunidad)
- **Tracking completo de actividades** y eventos

---

## ARQUITECTURA GENERAL

### Estructura de Schemas

```
PostgreSQL Database (GLIT)
├── auth_management (autenticación y perfiles)
├── gamification_system (sistema de gamificación) ← FOCUS
├── educational_content (ejercicios y módulos)
├── progress_tracking (seguimiento de progreso) ← RELACIONADO
├── social_features (aulas, equipos, eventos)
├── content_management (contenido Marie Curie)
├── system_configuration (configuración)
├── audit_logging (auditoría y logs)
└── public (tipos compartidos)
```

### Entidades de Gamificación Principales

```
user_stats (estadísticas globales)
├── XP y Niveles
├── ML Coins
├── Streaks
├── Achievements
└── Posiciones en Leaderboards

user_ranks (rangos progresivos)
├── Rango Maya actual
├── Progreso hacia siguiente rango
├── Certificados y badges
└── Metadatos (significado Maya, habilidades)

ml_coins_transactions (historial económico)
├── Transacciones de ganancia
├── Transacciones de gasto
├── Multiplicadores y bonos
└── Referencias a ejercicios/módulos

achievements (catálogo de logros)
├── Definiciones de logros
├── Condiciones de desbloqueo
├── Recompensas (XP, ML Coins)
└── Rareza y dificultad

user_achievements (progreso de logros)
├── Progreso en logros
├── Estado completado
├── Recompensas reclamadas
└── Hitos alcanzados

comodines_inventory (power-ups)
├── Pistas disponibles
├── Visión Lectora disponible
├── Segunda Oportunidad disponible
└── Costos en ML Coins

user_streaks (rachas y streaks)
├── Racha actual
├── Racha máxima
├── Bonificaciones diarias
└── Tipos de racha (login, ejercicio)

leaderboards (tablas de posiciones)
├── Leaderboards globales
├── Leaderboards por aula
├── Leaderboards por escuela
├── Rankings configurables
```

---

## ESQUEMA: gamification_system

### 1. TABLA: user_stats

**Propósito:** Estadísticas completas de gamificación de cada usuario

**Estructura Completa:**

```sql
CREATE TABLE gamification_system.user_stats (
    -- Identificadores
    id UUID PRIMARY KEY
    user_id UUID NOT NULL (FK → auth.users)
    tenant_id UUID NOT NULL (FK → tenants)
    
    -- EXPERIENCIA Y NIVELES
    level INTEGER (DEFAULT: 1, CHECK: > 0)
    total_xp INTEGER (DEFAULT: 0, CHECK: >= 0)
    xp_to_next_level INTEGER (DEFAULT: 1000, CHECK: > 0)
    
    -- ML COINS ECONOMY
    ml_coins INTEGER (DEFAULT: 100, CHECK: >= 0)
    ml_coins_earned_total INTEGER (DEFAULT: 100, CHECK: >= 0)
    ml_coins_spent_total INTEGER (DEFAULT: 0, CHECK: >= 0)
    ml_coins_earned_today INTEGER (DEFAULT: 0, CHECK: >= 0)
    
    -- STREAKS Y ACTIVIDAD
    current_streak INTEGER (DEFAULT: 0, CHECK: >= 0)
    max_streak INTEGER (DEFAULT: 0, CHECK: >= 0)
    days_active_total INTEGER (DEFAULT: 1, CHECK: >= 0)
    
    -- EJERCICIOS Y MÓDULOS
    exercises_completed INTEGER (DEFAULT: 0, CHECK: >= 0)
    modules_completed INTEGER (DEFAULT: 0, CHECK: >= 0)
    
    -- PUNTUACIÓN
    total_score INTEGER (DEFAULT: 0, CHECK: >= 0)
    average_score NUMERIC(5,2) (DEFAULT: 0.00, CHECK: >= 0)
    
    -- ACHIEVEMENTS Y CERTIFICADOS
    achievements_earned INTEGER (DEFAULT: 0, CHECK: >= 0)
    certificates_earned INTEGER (DEFAULT: 0, CHECK: >= 0)
    
    -- TIEMPO
    total_time_spent INTERVAL (DEFAULT: 00:00:00)
    weekly_time_spent INTERVAL (DEFAULT: 00:00:00)
    sessions_count INTEGER (DEFAULT: 0, CHECK: >= 0)
    
    -- MÉTRICAS SEMANALES/MENSUALES
    weekly_xp INTEGER (DEFAULT: 0, CHECK: >= 0)
    monthly_xp INTEGER (DEFAULT: 0, CHECK: >= 0)
    weekly_exercises INTEGER (DEFAULT: 0, CHECK: >= 0)
    
    -- POSICIONES EN RANKINGS
    global_rank_position INTEGER
    class_rank_position INTEGER
    school_rank_position INTEGER
    
    -- TIMESTAMPS
    last_activity_at TIMESTAMP (DEFAULT: NOW())
    last_ml_coins_reset TIMESTAMP (DEFAULT: NOW())
    streak_started_at TIMESTAMP (DEFAULT: NOW())
    created_at TIMESTAMP (DEFAULT: NOW())
    updated_at TIMESTAMP (DEFAULT: NOW())
    
    -- METADATA
    metadata JSONB (DEFAULT: {
        "stats": {
            "best_module": null,
            "learning_style": "visual",
            "favorite_exercise_type": null
        },
        "preferences": {
            "show_in_leaderboard": true,
            "notifications_achievements": true
        }
    })
);
```

**Campos Críticos:**
- `total_xp`: Acumula experiencia de ejercicios y módulos
- `ml_coins`: Billetera del usuario en ML Coins
- `current_streak`: Racha actual (actualizarse diariamente)
- `level`: Calculado a partir de XP

**Índices:**
- PRIMARY KEY: id
- UNIQUE: user_id, tenant_id (implícito en lógica)
- INDEX: user_id, tenant_id (para queries frecuentes)

**Triggers:**
- `update_user_stats_updated_at` - Actualiza timestamp de modificación
- Triggers de la función `update_user_stats()` cuando cambian valores

---

### 2. TABLA: user_ranks

**Propósito:** Rangos progresivos del sistema Maya (gamificación temática)

**Estructura Completa:**

```sql
CREATE TABLE gamification_system.user_ranks (
    -- Identificadores
    id UUID PRIMARY KEY
    user_id UUID NOT NULL (FK → auth.users)
    tenant_id UUID NOT NULL (FK → tenants)
    
    -- RANGO ACTUAL
    current_rank rango_maya NOT NULL (ENUM: nacom, batab, holcatte, guerrero, mercenario)
    previous_rank rango_maya (ENUM: nacom, batab, holcatte, guerrero, mercenario)
    is_current BOOLEAN (DEFAULT: true)
    
    -- PROGRESO
    rank_progress_percentage INTEGER (DEFAULT: 0, CHECK: 0-100)
    
    -- REQUISITOS PARA SIGUIENTE RANGO
    modules_required_for_next INTEGER (DEFAULT: 1, CHECK: > 0)
    modules_completed_for_rank INTEGER (DEFAULT: 0, CHECK: >= 0)
    xp_required_for_next INTEGER (DEFAULT: 1000, CHECK: > 0)
    xp_earned_for_rank INTEGER (DEFAULT: 0, CHECK: >= 0)
    
    -- RECOMPENSAS Y DISTINTIVOS
    ml_coins_bonus INTEGER (DEFAULT: 50, CHECK: >= 0)
    certificate_url TEXT
    badge_url TEXT
    
    -- TIMESTAMPS
    achieved_at TIMESTAMP (DEFAULT: NOW())
    previous_rank_achieved_at TIMESTAMP
    created_at TIMESTAMP (DEFAULT: NOW())
    updated_at TIMESTAMP (DEFAULT: NOW())
    
    -- METADATA RICA
    rank_metadata JSONB (DEFAULT: {
        "maya_meaning": "",
        "special_abilities": [],
        "unlocked_features": [],
        "historical_context": ""
    })
);
```

**Rangos Maya (5 Niveles):**
1. `nacom` - Rango inicial (inicio del viaje)
2. `batab` - Segundo rango (administrador local)
3. `holcatte` - Tercer rango (sabio/maestro)
4. `guerrero` - Cuarto rango (combatiente/competidor)
5. `mercenario` - Rango máximo (aventurero experto)

**Requisitos de Promoción (Ejemplo):**
- Rango 1 → 2: ~1000 XP, 5 módulos completados
- Rango 2 → 3: ~3000 XP, 15 módulos completados
- Rango 3 → 4: ~6000 XP, 30 módulos completados
- Rango 4 → 5: ~10000 XP, 50 módulos completados

**Campos de Control:**
- `rank_progress_percentage`: 0-100%, indica proximidad a siguiente rango
- `is_current`: Solo un registro por usuario debe ser true
- `rank_metadata`: Contexto histórico y habilidades especiales desbloquedas

**Índices:**
- UNIQUE: (user_id, tenant_id, current_rank)
- INDEX: user_id
- INDEX: tenant_id
- INDEX: current_rank (para leaderboards)

---

### 3. TABLA: ml_coins_transactions

**Propósito:** Historial COMPLETO de transacciones de ML Coins (moneda interna)

**Estructura:**

```sql
CREATE TABLE gamification_system.ml_coins_transactions (
    -- Identificadores
    id UUID PRIMARY KEY
    user_id UUID NOT NULL (FK → auth.users)
    
    -- MONTO Y BALANCES
    amount INTEGER NOT NULL (importe ganado/gastado)
    balance_before INTEGER NOT NULL (CHECK: >= 0)
    balance_after INTEGER NOT NULL (CHECK: >= 0)
    
    -- TIPO Y DESCRIPCIÓN
    transaction_type TEXT NOT NULL (ENUM CHECK)
    description TEXT NOT NULL
    reason TEXT
    
    -- REFERENCIAS
    reference_id UUID
    reference_type TEXT
    
    -- MULTIPLICADORES Y BONOS
    multiplier NUMERIC(3,2) (DEFAULT: 1.00, CHECK: > 0)
    bonus_applied BOOLEAN (DEFAULT: false)
    
    -- METADATA
    metadata JSONB (DEFAULT: {})
    created_at TIMESTAMP (DEFAULT: NOW())
);
```

**Tipos de Transacción (16 Tipos Válidos):**

**TRANSACCIONES DE GANANCIA (earnings):**
1. `earned_exercise` - Completar un ejercicio
2. `earned_module` - Completar un módulo
3. `earned_achievement` - Desbloquear logro
4. `earned_streak` - Bonificación por racha
5. `earned_daily_bonus` - Bonus diario
6. `earned_referral` - Referir a otro usuario
7. `earned_event` - Participar en evento

**TRANSACCIONES DE GASTO (spending):**
8. `spent_comodin` - Usar pista/power-up
9. `spent_powerup` - Usar power-up
10. `spent_customization` - Personalización
11. `spent_gift` - Regalar a otro usuario

**TRANSACCIONES ADMINISTRATIVAS:**
12. `bonus_welcome` - Bienvenida inicial
13. `bonus_rank_up` - Bonificación por promoción de rango
14. `bonus_special` - Bonificación especial
15. `penalty_inactive` - Penalización por inactividad
16. `adjustment_admin` - Ajuste manual administrativo

**Campos Críticos:**
- `balance_before`/`balance_after`: Auditoría de balances
- `multiplier`: Puede ser 1.5x, 2.0x según rankup, streaks, etc.
- `reference_id`: Vinculación a ejercicio_id, módulo_id, etc.

**Índices:**
- INDEX: (user_id, created_at DESC) - Historial por usuario
- INDEX: user_id - Queries por usuario
- INDEX: (reference_id, reference_type) - Trazabilidad
- INDEX: transaction_type - Análisis de economía
- INDEX: amount - Reportes de cantidades

---

### 4. TABLA: achievements (Catálogo)

**Propósito:** Definir todos los logros/achievements disponibles en el sistema

**Estructura:**

```sql
CREATE TABLE gamification_system.achievements (
    -- Identificadores
    id UUID PRIMARY KEY
    tenant_id UUID NOT NULL (FK)
    
    -- DESCRIPCIÓN
    name TEXT NOT NULL
    description TEXT NOT NULL
    category achievement_category (progress|streak|completion|social|special|mastery|exploration)
    icon TEXT (DEFAULT: 🏆)
    difficulty_level difficulty_level (beginner|intermediate|advanced)
    
    -- CONDICIONES Y ESTADO
    conditions JSONB (DEFAULT: {})
    is_secret BOOLEAN (DEFAULT: false)
    is_active BOOLEAN (DEFAULT: true)
    is_repeatable BOOLEAN (DEFAULT: false)
    
    -- RECOMPENSAS
    rewards JSONB (DEFAULT: {
        "xp": 0,
        "badge": null,
        "ml_coins": 0,
        "certificate": null
    })
    
    -- RAREZA Y PUNTOS
    rarity TEXT (common|rare|epic|legendary|mythic)
    points_value INTEGER (DEFAULT: 10, CHECK: >= 0)
    
    -- INFORMACIÓN AL DESBLOQUEAR
    unlock_message TEXT
    instructions TEXT
    tips TEXT[] (array de sugerencias)
    
    -- METADATA
    order_index INTEGER (DEFAULT: 0)
    metadata JSONB (DEFAULT: {})
    created_by UUID
    created_at TIMESTAMP
    updated_at TIMESTAMP
);
```

**Categorías de Logros:**
- `progress`: Avance en contenido (ej: "Completar 10 ejercicios")
- `streak`: Rachas (ej: "Racha de 7 días")
- `completion`: Finalización de contenido (ej: "Completar módulo")
- `social`: Interacción social (ej: "Ayudar 5 compañeros")
- `special`: Eventos especiales (ej: "Participar en competencia")
- `mastery`: Dominio (ej: "Obtener 90%+ en 5 ejercicios")
- `exploration`: Exploración (ej: "Desbloquear 3 módulos nuevos")

**Estructura de Conditions (JSONB):**
```json
{
    "type": "exercises_completed",
    "target": 10,
    "module_id": "uuid (opcional)",
    "difficulty": "beginner",
    "time_period": "7_days"
}
```

**Rareza (Rarity):**
- `common`: Fácil de conseguir
- `rare`: Requiere esfuerzo
- `epic`: Muy desafiante
- `legendary`: Extremadamente raro
- `mythic`: Casi imposible

**Índices:**
- INDEX: tenant_id
- INDEX: category
- INDEX: rarity
- INDEX: difficulty_level
- INDEX: is_active

---

### 5. TABLA: user_achievements

**Propósito:** Rastrear progreso de usuarios en cada logro

**Estructura:**

```sql
CREATE TABLE gamification_system.user_achievements (
    -- Identificadores
    id UUID PRIMARY KEY
    user_id UUID NOT NULL (FK)
    achievement_id UUID NOT NULL (FK)
    
    -- PROGRESO
    progress INTEGER (DEFAULT: 0, CHECK: >= 0)
    max_progress INTEGER (DEFAULT: 100, CHECK: > 0)
    completion_percentage NUMERIC(5,2) (GENERATED ALWAYS)
    
    -- ESTADO
    is_completed BOOLEAN (DEFAULT: false)
    completed_at TIMESTAMP
    
    -- RECOMPENSAS
    rewards_claimed BOOLEAN (DEFAULT: false)
    rewards_received JSONB (DEFAULT: {})
    
    -- NOTIFICACIONES Y VISUALIZACIÓN
    notified BOOLEAN (DEFAULT: false)
    viewed BOOLEAN (DEFAULT: false)
    
    -- DATOS DE PROGRESO
    progress_data JSONB (DEFAULT: {})
    milestones_reached TEXT[] (DEFAULT: [])
    
    -- TIMESTAMPS
    started_at TIMESTAMP (DEFAULT: NOW())
    created_at TIMESTAMP (DEFAULT: NOW())
    metadata JSONB (DEFAULT: {})
);

-- Constraint único
UNIQUE: (user_id, achievement_id)
```

**Flujo de Logro:**
1. Usuario inicia logro → `started_at` se establece
2. Se acumula progreso → `progress` aumenta
3. Se alcanzan hitos → se registran en `milestones_reached`
4. Se completa (100%) → `is_completed = true`, `completed_at` se establece
5. Se notifica → `notified = true`
6. Usuario visualiza → `viewed = true`
7. Se reclaman recompensas → `rewards_claimed = true`, `rewards_received` se completa

**Índices:**
- UNIQUE: (user_id, achievement_id)
- INDEX: user_id
- INDEX: achievement_id
- INDEX: is_completed
- INDEX: completed_at DESC (para rankings recientes)
- INDEX: progress (para búsqueda de progreso)

---

### 6. TABLA: comodines_inventory

**Propósito:** Inventario de power-ups/comodines para cada usuario

**Estructura:**

```sql
CREATE TABLE gamification_system.comodines_inventory (
    -- Identificadores
    id UUID PRIMARY KEY
    user_id UUID NOT NULL (UNIQUE, FK)
    
    -- PISTAS (Hints)
    pistas_available INTEGER (DEFAULT: 0, CHECK: >= 0)
    pistas_purchased_total INTEGER (DEFAULT: 0, CHECK: >= 0)
    pistas_used_total INTEGER (DEFAULT: 0, CHECK: >= 0)
    pistas_cost INTEGER (DEFAULT: 15, CHECK: > 0) -- ML Coins por pista
    
    -- VISIÓN LECTORA (Reading Vision - highlighting tool)
    vision_lectora_available INTEGER (DEFAULT: 0, CHECK: >= 0)
    vision_lectora_purchased_total INTEGER (DEFAULT: 0, CHECK: >= 0)
    vision_lectora_used_total INTEGER (DEFAULT: 0, CHECK: >= 0)
    vision_lectora_cost INTEGER (DEFAULT: 25, CHECK: > 0) -- ML Coins
    
    -- SEGUNDA OPORTUNIDAD (Second Chance - retry without penalty)
    segunda_oportunidad_available INTEGER (DEFAULT: 0, CHECK: >= 0)
    segunda_oportunidad_purchased_total INTEGER (DEFAULT: 0, CHECK: >= 0)
    segunda_oportunidad_used_total INTEGER (DEFAULT: 0, CHECK: >= 0)
    segunda_oportunidad_cost INTEGER (DEFAULT: 40, CHECK: > 0) -- ML Coins
    
    -- METADATA
    metadata JSONB (DEFAULT: {})
    created_at TIMESTAMP (DEFAULT: NOW())
    updated_at TIMESTAMP (DEFAULT: NOW())
);
```

**Comodines Disponibles:**

| Comodín | Costo (ML Coins) | Descripción | Límite Uso |
|---------|------------------|-------------|-----------|
| **Pistas** | 15 | Proporciona una pista adicional en ejercicio | Sin límite |
| **Visión Lectora** | 25 | Resalta palabras clave/respuestas posibles | Sin límite |
| **Segunda Oportunidad** | 40 | Permite reintentar sin penalización | Sin límite |

**Mecánica de Compra:**
```
Usuario tiene 100 ML Coins
├── Compra 2x Pistas = -30 ML Coins
├── Compra 1x Visión = -25 ML Coins
└── Compra 1x Segunda = -40 ML Coins
    → Balance: 5 ML Coins restantes
```

**Índices:**
- UNIQUE: user_id
- INDEX: user_id (para consultas rápidas)

---

### 7. TABLA: user_streaks

**Propósito:** Rastrear rachas/streaks de usuarios (consistencia)

**Estructura:**

```sql
CREATE TABLE gamification_system.user_streaks (
    -- Identificadores
    id UUID PRIMARY KEY
    user_id UUID NOT NULL (FK)
    
    -- RACHA ACTUAL
    current_streak INTEGER (DEFAULT: 0, CHECK: >= 0)
    streak_type TEXT NOT NULL (daily_login|daily_exercise|weekly_goal|monthly_goal)
    
    -- HISTÓRICO
    max_streak INTEGER (DEFAULT: 0, CHECK: >= 0)
    total_streak_days INTEGER (DEFAULT: 0, CHECK: >= 0)
    
    -- FECHAS
    streak_started_at TIMESTAMP (DEFAULT: NOW())
    last_activity_date DATE (DEFAULT: CURRENT_DATE)
    streak_broken_at TIMESTAMP
    
    -- BONIFICACIONES
    required_daily_activities INTEGER (DEFAULT: 1, CHECK: > 0)
    bonus_ml_coins_per_day INTEGER (DEFAULT: 5, CHECK: >= 0)
    milestone_rewards JSONB (DEFAULT: {})
    
    -- ESTADO
    is_active BOOLEAN (DEFAULT: true)
    metadata JSONB (DEFAULT: {})
    created_at TIMESTAMP (DEFAULT: NOW())
    updated_at TIMESTAMP (DEFAULT: NOW())
);
```

**Tipos de Racha:**
- `daily_login`: Días consecutivos iniciando sesión
- `daily_exercise`: Días con ejercicio completado
- `weekly_goal`: Objetivo semanal alcanzado
- `monthly_goal`: Objetivo mensual alcanzado

**Bonificaciones de Racha:**
```
Día 1: 5 ML Coins
Día 2: 5 ML Coins
Día 3: 10 ML Coins (bonus 3x día)
Día 5: 15 ML Coins (bonus 5x día)
Día 7: 25 ML Coins + badge semanal (bonus 7x día)
Día 14: 50 ML Coins + special reward
Día 30: 100 ML Coins + certificate
```

**Triggers:** 
- Se incrementa cuando usuario realiza actividad
- Se resetea si falta un día

---

### 8. TABLA: leaderboards

**Propósito:** Ranking configurables y actualizables

**Estructura:**

```sql
CREATE TABLE gamification_system.leaderboards (
    -- Identificadores
    id UUID PRIMARY KEY
    tenant_id UUID NOT NULL (FK)
    
    -- DEFINICIÓN
    name TEXT NOT NULL
    description TEXT
    type TEXT NOT NULL (global|classroom|school|grade|custom)
    scope_id UUID (ID de aula, escuela, etc.)
    scope_metadata JSONB (DEFAULT: {})
    
    -- PERÍODO
    period aggregation_period (daily|weekly|monthly|quarterly|yearly)
    start_date TIMESTAMP
    end_date TIMESTAMP
    
    -- CRITERIOS DE RANKING
    ranking_criteria TEXT (DEFAULT: total_xp) -- Campo a usar para ordenar
    secondary_criteria TEXT (DEFAULT: exercises_completed) -- Desempate
    
    -- DATA
    rankings JSONB (DEFAULT: []) -- Array de posiciones
    last_updated_at TIMESTAMP (DEFAULT: NOW())
    
    -- CONFIGURACIÓN
    participants_count INTEGER (DEFAULT: 0)
    max_participants INTEGER
    is_active BOOLEAN (DEFAULT: true)
    is_public BOOLEAN (DEFAULT: true)
    auto_refresh BOOLEAN (DEFAULT: true)
    
    -- METADATA
    metadata JSONB (DEFAULT: {})
    created_at TIMESTAMP (DEFAULT: NOW())
    updated_at TIMESTAMP (DEFAULT: NOW())
);
```

**Tipos de Leaderboard:**
- `global`: Ranking global de todos los usuarios
- `classroom`: Ranking dentro de una aula
- `school`: Ranking dentro de una escuela
- `grade`: Ranking por grado escolar
- `custom`: Ranking personalizado

**Criterios de Ranking:**
- `total_xp`: Total de experiencia
- `ml_coins`: Monedas acumuladas
- `exercises_completed`: Ejercicios completados
- `modules_completed`: Módulos completados
- `achievements_earned`: Logros desbloqueados
- `average_score`: Puntuación promedio

**Estructura de Rankings (JSONB):**
```json
[
  {
    "rank": 1,
    "user_id": "uuid",
    "display_name": "Usuario",
    "avatar_url": "url",
    "metric_value": 5000,
    "secondary_value": 45,
    "updated_at": "timestamp"
  },
  ...
]
```

**Índices:**
- UNIQUE: (tenant_id, type, scope_id, period, ranking_criteria)
- INDEX: tenant_id
- INDEX: type
- INDEX: period
- INDEX: scope_id
- INDEX: is_active
- INDEX: last_updated_at DESC

---

## ESQUEMA: progress_tracking

### Tablas de Progreso Relacionadas

#### 1. TABLA: exercise_progress

**Propósito:** Rastrear progreso detallado en cada ejercicio

**Campos Clave para Gamificación:**
```sql
-- Identificadores
user_id UUID
exercise_id UUID
module_id UUID (mediante exercise)

-- PUNTUACIÓN
current_score INTEGER
best_score INTEGER
first_attempt_score INTEGER
last_attempt_score INTEGER

-- INTENTOS Y LÍMITES
attempts INTEGER
max_attempts_reached BOOLEAN

-- COMODINES USADOS
pistas_used INTEGER
vision_lectora_used INTEGER
segunda_oportunidad_used INTEGER
comodines_used comodin_type[]
comodines_cost INTEGER

-- TIEMPO
time_spent INTERVAL
reading_time INTERVAL
thinking_time INTERVAL

-- ESTADO
status progress_status (not_started|in_progress|completed|reviewed|mastered)
completed_at TIMESTAMP
started_at TIMESTAMP

-- ANÁLISIS
hints_used INTEGER
mistakes_pattern JSONB
learning_indicators JSONB
answer_analysis JSONB
```

**Conexión con Gamificación:**
- Cuando `status = 'completed'` → Trigger que:
  - Suma XP a `user_stats.total_xp`
  - Suma ML Coins basados en score
  - Aplica multiplicadores por racha/rank
  - Crea transacción en `ml_coins_transactions`
  - Actualiza `module_progress`

---

#### 2. TABLA: module_progress

**Propósito:** Agregar progreso de ejercicios a nivel módulo

**Campos Clave:**
```sql
user_id UUID
module_id UUID

-- PROGRESO
progress_percentage INTEGER (0-100)
completed_exercises INTEGER
total_exercises INTEGER
skipped_exercises INTEGER

-- PUNTUACIÓN
total_score INTEGER
max_possible_score INTEGER
average_score NUMERIC

-- RECOMPENSAS
total_xp_earned INTEGER
total_ml_coins_earned INTEGER

-- COMODINES
comodines_used_total INTEGER
comodines_cost_total INTEGER

-- ESTADO
status progress_status

-- COMPLETACIÓN
allow_retry BOOLEAN
sequential_completion BOOLEAN
adaptive_difficulty BOOLEAN

-- ANÁLISIS
performance_analytics JSONB
learning_path JSONB
```

**Trigger Principal:** `on_exercise_progress_completed`
- Cuando todos los ejercicios de módulo están completados
- Calcula bonificación de módulo completado
- Actualiza `user_stats` con XP y ML Coins del módulo
- Verifica si usuario califica para promoción de rango

---

#### 3. TABLA: learning_sessions

**Propósito:** Sesiones de aprendizaje con métricas detalladas

**Campos Relevantes:**
```sql
user_id UUID
session_token TEXT
module_id UUID
exercise_id UUID

-- MÉTRICAS DE SESIÓN
exercises_attempted INTEGER
exercises_completed INTEGER
total_score INTEGER
total_xp_earned INTEGER
total_ml_coins_earned INTEGER

-- TIEMPO
started_at TIMESTAMP
ended_at TIMESTAMP
duration INTERVAL (GENERATED)
active_time INTERVAL
idle_time INTERVAL

-- INTERACCIÓN
clicks_count INTEGER
page_views INTEGER
errors_encountered INTEGER
```

**Propósito en Gamificación:**
- Calcula engagement del usuario
- Contribuye a decisiones de multiplicadores
- Datos para análisis de comportamiento

---

## ESQUEMA: educational_content (Relacionado)

### TABLA: exercises

**Campos Clave para Gamificación:**

```sql
-- RECOMPENSAS
xp_reward INTEGER (DEFAULT: 20)
ml_coins_reward INTEGER (DEFAULT: 10)
bonus_multiplier NUMERIC(3,2) (DEFAULT: 1.00) -- 1.2x, 1.5x, 2.0x

-- DIFICULTAD
difficulty_level difficulty_level (beginner|intermediate|advanced)
estimated_time_minutes INTEGER
max_attempts INTEGER
time_limit_minutes INTEGER

-- HINTS Y COMODINES
hints TEXT[]
enable_hints BOOLEAN
hint_cost_ml_coins INTEGER
comodines_allowed comodin_type[]
comodines_config JSONB

-- PUNTUACIÓN
max_points INTEGER
passing_score INTEGER

-- ESTADO
is_optional BOOLEAN
is_bonus BOOLEAN
is_active BOOLEAN
```

**Integración:**
- Define recompensas base de XP y ML Coins
- Especifica qué comodines se pueden usar
- Establece dificultad para multiplicadores adaptativos

---

## FUNCIONES Y TRIGGERS

### 1. FUNCIÓN CRÍTICA: calculate_xp_to_next_level()

```sql
CREATE OR REPLACE FUNCTION gamification_system.calculate_xp_to_next_level(
    total_xp integer
) RETURNS integer
```

**Lógica:**
- Calcula XP requerido para siguiente nivel
- Fórmula típica: `1000 + (current_level * 500)`
- Ejemplo:
  - Nivel 1: 1000 XP para nivel 2
  - Nivel 2: 1500 XP para nivel 3
  - Nivel 3: 2000 XP para nivel 4

**Uso:** Actualización automática de `xp_to_next_level` en user_stats

---

### 2. FUNCIÓN CRÍTICA: calculate_level_from_xp()

```sql
CREATE OR REPLACE FUNCTION gamification_system.calculate_level_from_xp(
    total_xp integer
) RETURNS integer
```

**Lógica:**
- Determina nivel actual basado en total_xp
- Busca tabla de escalas o calcula exponencialmente
- Ejemplo:
  - 0-999 XP = Nivel 1
  - 1000-2499 XP = Nivel 2
  - 2500-4499 XP = Nivel 3

---

### 3. FUNCIÓN CRÍTICA: get_rank_info()

```sql
CREATE OR REPLACE FUNCTION gamification_system.get_rank_info(
    rank rango_maya
) RETURNS jsonb
```

**Retorna:** Metadata del rango:
```json
{
    "maya_meaning": "Nacom (guerrero principal)",
    "special_abilities": ["vista_aguda", "resistencia"],
    "unlocked_features": ["custom_avatar", "clan_creation"],
    "historical_context": "...",
    "xp_required": 1000,
    "modules_required": 5,
    "ml_coins_bonus": 50
}
```

---

### 4. FUNCIÓN CRÍTICA: update_user_stats()

```sql
CREATE OR REPLACE FUNCTION gamification_system.update_user_stats(
    user_uuid uuid,
    xp_gained integer DEFAULT 0,
    ml_coins_gained integer DEFAULT 0,
    exercises_increment integer DEFAULT 0,
    modules_increment integer DEFAULT 0
) RETURNS void
```

**Operaciones:**
1. Obtiene stats actuales del usuario
2. Calcula nuevo XP total y nivel
3. Calcula XP para siguiente nivel
4. Actualiza campos en user_stats
5. Verifica promoción de rango
6. Registra transacción de ML Coins
7. Actualiza timestamp

**Parámetros:**
- `xp_gained`: XP a adicionar (positivo)
- `ml_coins_gained`: Monedas a adicionar
- `exercises_increment`: +1 cuando ejercicio completa
- `modules_increment`: +1 cuando módulo completa

**Llamadas desde:**
- Trigger `on_exercise_progress_completed` (cuando ejercicio termina)
- Endpoint API de completación de ejercicio
- Función de cálculo de bonificación

---

### 5. TRIGGER CRÍTICO: on_exercise_progress_completed

```sql
CREATE TRIGGER on_exercise_progress_completed
    AFTER INSERT ON progress_tracking.exercise_progress
    FOR EACH ROW
    EXECUTE FUNCTION gamilit.update_exercise_and_module_progress();
```

**Lógica Completa:**

```sql
CREATE OR REPLACE FUNCTION gamilit.update_exercise_and_module_progress()
RETURNS TRIGGER
```

**Cuando se activa:** Un usuario completa un ejercicio

**Procesos:**
1. **Obtener información del ejercicio:**
   - `xp_reward`, `ml_coins_reward` de tabla exercises
   - `difficulty_level`, `bonus_multiplier`

2. **Aplicar multiplicadores:**
   - Rango del usuario (rank multiplier)
   - Racha actual (streak bonus)
   - Modificadores adaptativos

3. **Calcular recompensas finales:**
   ```
   final_xp = xp_reward * (1 + bonus_multiplier) * (1 + rank_multiplier)
   final_coins = ml_coins_reward * multiplier + streak_bonus
   ```

4. **Actualizar estadísticas:**
   - `update_user_stats(user_id, xp, coins, exercises+1)`

5. **Crear transacción:**
   - Registrar en `ml_coins_transactions`
   - Con reference_id = exercise_id

6. **Verificar logros desbloqueados:**
   - ¿10 ejercicios completados?
   - ¿Puntuación perfecta?
   - ¿Módulo completado?

7. **Actualizar module_progress:**
   - Incrementar completed_exercises
   - Recalcular progress_percentage
   - Si modulo = 100%, marcar como completed

8. **Crear evento de progreso:**
   - Registrar en `progress_events`

9. **Verificar promoción de rango:**
   - Si XP >= xp_required_for_next_rank
   - Y modules_completed >= modules_required
   - Crear nuevo record en `user_ranks`
   - Otorgar bonus_ml_coins
   - Registrar logro "Rank Up"

---

## PROBLEMAS IDENTIFICADOS

### 1. **CRÍTICO: Falta de Funciones de Multiplicador**

**Problema:**
- `multiplier` en `ml_coins_transactions` se estable en 1.00
- No hay lógica para calcular multiplicadores por:
  - Rango actual (debería ser 1.1x, 1.25x, 1.5x, 1.75x, 2.0x)
  - Racha actual (debería agregar bonus)
  - Dificultad de ejercicio (debería multiplicar)

**Impacto:**
- Sistema de rewards plano sin variación por progreso
- No hay incentivo económico para subir de rango

**Solución Necesaria:**
```sql
CREATE OR REPLACE FUNCTION gamification_system.calculate_multiplier(
    user_id uuid,
    difficulty_level difficulty_level
) RETURNS NUMERIC
```

---

### 2. **CRÍTICO: Reset Diario de ML Coins No Implementado**

**Problema:**
- Campo `ml_coins_earned_today` existe pero no se resetea a medianoche
- No hay trabajo cron (cron job) para reseteo diario
- No hay función de reseteo

**Impacto:**
- Bonus diario no funciona correctamente
- Límite diario de ganancias no se aplica

**Solución Necesaria:**
```sql
-- Función de reseteo
CREATE OR REPLACE FUNCTION gamification_system.reset_daily_ml_coins()
RETURNS void

-- Trabajo cron
SELECT cron.schedule(
    'reset-daily-coins',
    '0 0 * * *', -- Medianoche
    'SELECT gamification_system.reset_daily_ml_coins()'
);
```

---

### 3. **CRÍTICO: Racha No se Reinicia en Falta de Actividad**

**Problema:**
- `user_streaks.last_activity_date` existe pero no hay trigger para:
  - Detectar falta de actividad (>1 día)
  - Resetear `current_streak` a 0
  - Marcar `streak_broken_at`

**Impacto:**
- Streaks pueden inflarse indefinidamente
- Usuario puede mantener racha sin actividad actual

**Solución Necesaria:**
```sql
CREATE OR REPLACE FUNCTION gamification_system.check_streaks()
RETURNS void
-- Buscar usuarios con last_activity_date < hoy - 1
-- Resetear streak si is_active = true y fecha es vieja
```

---

### 4. **IMPORTANTE: Falta de Cálculo de Rango en Tiempo Real**

**Problema:**
- `rank_progress_percentage` se calcula pero no se actualiza frecuentemente
- No hay función que recalcule si usuario está listo para promoción

**Impacto:**
- Usuarios no saben cuánto les falta para siguiente rango
- Promoción manual o basada en trigger, no en verificación periódica

**Solución Necesaria:**
```sql
CREATE OR REPLACE FUNCTION gamification_system.check_rank_promotions()
RETURNS void
-- Para cada usuario con is_current = true
-- Verificar si cumple requisitos de siguiente rango
-- Si es así, promover automáticamente
```

---

### 5. **IMPORTANTE: Falta Sincronización entre user_stats y Transacciones**

**Problema:**
- Si se insertaría transacción pero falla update en user_stats
- Balance en transacción podría no coincidir con user_stats
- No hay constraint de integridad referencial

**Impacto:**
- Inconsistencia de datos económicos
- Auditoría de balance comprometida

**Solución Necesaria:**
- Usar transacciones ACID (BEGIN/COMMIT/ROLLBACK)
- Agregar constraint CHECK en base de datos
- Verificaciones periódicas de consistencia

---

### 6. **IMPORTANTE: Leaderboards No se Actualizan Automáticamente**

**Problema:**
- Campo `rankings` en leaderboards es JSONB estático
- No hay trigger para actualizar cuando user_stats cambia
- `last_updated_at` no se actualiza

**Impacto:**
- Leaderboards desactualizado
- Posiciones en UI pueden ser incorrectas
- Usuario ve ranking viejo

**Solución Necesaria:**
```sql
-- Trigger que actualice leaderboards cuando user_stats cambie
-- O job cron que recalcule cada 5 minutos:
SELECT cron.schedule(
    'refresh-leaderboards',
    '*/5 * * * *', -- Cada 5 minutos
    'SELECT gamification_system.refresh_all_leaderboards()'
);
```

---

### 7. **IMPORTANTE: No hay Límites de Earning**

**Problema:**
- No hay máximo de ML Coins que se pueden ganar por día
- No hay límite de XP por actividad
- Usuario podría grindear infinitamente

**Impacto:**
- Economía inestable
- Posibilidad de exploits
- Desequilibrio de competencia

**Solución Necesaria:**
- Implementar daily/weekly/monthly caps
- Validar en función de earning antes de insertar
- Agregar penalizaciones de inactividad

---

### 8. **MODERADO: Falta de Validación de Integridad de Logros**

**Problema:**
- No hay verificación que `rewards_received` coincida con definición en achievements
- Usuario podría recibir rewards incorrectos si hay bug

**Impacto:**
- Posible otorgamiento incorrecto de premios
- Dificultad de auditoría

**Solución Necesaria:**
```sql
-- Constraint de validación
ALTER TABLE user_achievements
ADD CONSTRAINT check_rewards_match_definition
CHECK (rewards_received @> (
    SELECT rewards FROM achievements WHERE id = achievement_id
))
```

---

### 9. **MODERADO: RLS (Row Level Security) Incompleto**

**Problema:**
- Existe RLS en missions pero no en todas las tablas de gamificación
- Usuario podría ver stats de otros usuarios

**Impacto:**
- Posible brechas de privacidad
- Acceso no autorizado a datos

**Solución Necesaria:**
- Agregar RLS policies a todas las tablas
- Verificar `user_id = current_setting('app.current_user_id')`

---

### 10. **MODERADO: Índices Faltantes para Performance**

**Problema:**
- Falta index en `(user_id, created_at DESC)` para ml_coins_transactions
- Falta composite index para leaderboard queries complejas
- Falta covering index para ejercicio_progress recientes

**Impacto:**
- Queries lentas de historial
- Leaderboards tardan en cargar
- Performance degrada con usuarios grandes

**Solución Necesaria:**
```sql
CREATE INDEX idx_ml_coins_user_date 
ON ml_coins_transactions(user_id, created_at DESC);

CREATE INDEX idx_exercise_progress_recent 
ON exercise_progress(user_id, module_id, completed_at DESC) 
INCLUDE (best_score, current_score);
```

---

## ELEMENTOS FALTANTES DEL SISTEMA

### A. FALTA: Sistema de Bonificación Adaptativa

**Elemento Ausente:**
Tabla para definir multiplicadores dinámicos basados en:
- Rango actual
- Racha activa
- Dificultad de contenido
- Tiempo del día
- Eventos especiales

**Tablas Necesarias:**
```sql
CREATE TABLE gamification_system.multiplier_definitions (
    id UUID PRIMARY KEY,
    multiplier_type TEXT (rank|streak|difficulty|time_event|special),
    value NUMERIC,
    applies_to TEXT[] (exercise|module|challenge),
    conditions JSONB
);

CREATE TABLE gamification_system.active_events (
    id UUID PRIMARY KEY,
    event_name TEXT,
    multiplier NUMERIC,
    start_date TIMESTAMP,
    end_date TIMESTAMP,
    description TEXT
);
```

---

### B. FALTA: Sistema de Badges/Distintivos

**Elemento Ausente:**
Separar badges de achievements. Badges son visuales sin lógica compleja

**Tabla Necesaria:**
```sql
CREATE TABLE gamification_system.badges (
    id UUID PRIMARY KEY,
    name TEXT,
    icon_url TEXT,
    description TEXT,
    category TEXT,
    unlock_condition TEXT
);

CREATE TABLE gamification_system.user_badges (
    id UUID PRIMARY KEY,
    user_id UUID,
    badge_id UUID,
    earned_at TIMESTAMP
);
```

---

### C. FALTA: Sistema de Misiones/Quests

**Elemento Ausente:**
Las misiones EXISTEN en `missions.schema.sql` pero NO ESTÁN integradas con gamificación

**Problema:**
- Tabla `missions` es separada
- No hay vínculo con user_stats
- No hay recompensas automáticas

**Solución:** Crear trigger para:
```sql
-- Cuando misión es 'claimed':
-- 1. Sumar rewards.ml_coins a user_stats
-- 2. Sumar rewards.xp a user_stats
-- 3. Crear transacción
-- 4. Registrar evento
```

---

### D. FALTA: Sistema de Desafíos Competitivos

**Elemento Ausente:**
Tabla para desafíos peer-to-peer o grupo:

```sql
CREATE TABLE gamification_system.challenges (
    id UUID PRIMARY KEY,
    creator_id UUID,
    challenge_type TEXT (1v1|team|global),
    module_id UUID,
    difficulty_level TEXT,
    duration INTERVAL,
    prize_pool INTEGER (ml_coins),
    status TEXT,
    created_at TIMESTAMP
);

CREATE TABLE gamification_system.challenge_participants (
    id UUID PRIMARY KEY,
    challenge_id UUID,
    user_id UUID,
    final_score INTEGER,
    rank_position INTEGER
);
```

---

### E. FALTA: Sistema de Recompensas Especiales/Loot

**Elemento Ausente:**
Items especiales, equipo, cosméticos:

```sql
CREATE TABLE gamification_system.special_items (
    id UUID PRIMARY KEY,
    name TEXT,
    type TEXT (cosmetic|power_modifier|avatar_item),
    rarity TEXT,
    effect_modifiers JSONB
);

CREATE TABLE gamification_system.user_inventory (
    id UUID PRIMARY KEY,
    user_id UUID,
    item_id UUID,
    quantity INTEGER,
    equipped BOOLEAN
);
```

---

### F. FALTA: Tabla de Configuración Global

**Elemento Ausente:**
Parámetros globales configurables:

```sql
CREATE TABLE gamification_system.gamification_config (
    id UUID PRIMARY KEY,
    tenant_id UUID,
    config_key TEXT,
    config_value JSONB,
    updated_at TIMESTAMP
);
```

**Parámetros:**
- `base_xp_exercise`: XP base por ejercicio
- `base_ml_coins`: Monedas base por ejercicio
- `daily_earning_cap`: Límite diario
- `rank_multipliers`: Multiplicadores por rango
- `streak_bonus_formula`: Fórmula de bonus

---

### G. FALTA: Tabla de Analytics/Métricas

**Elemento Ausente:**
Métricas precalculadas para dashboard:

```sql
CREATE TABLE gamification_system.gamification_analytics (
    id UUID PRIMARY KEY,
    tenant_id UUID,
    metric_date DATE,
    total_users INTEGER,
    active_users INTEGER,
    avg_xp_earned NUMERIC,
    avg_ml_coins_earned NUMERIC,
    total_achievements_unlocked INTEGER,
    most_popular_achievement_id UUID
);
```

---

### H. FALTA: Sistema de Notificaciones Integrado

**Elemento Ausente:**
Tabla para notificaciones de eventos de gamificación:

```sql
CREATE TABLE gamification_system.gamification_notifications (
    id UUID PRIMARY KEY,
    user_id UUID,
    event_type TEXT (rank_up|achievement_unlocked|streak_milestone),
    event_data JSONB,
    read BOOLEAN,
    created_at TIMESTAMP
);
```

---

### I. FALTA: Tabla de Historial de Rangos

**Elemento Ausente:**
`user_ranks` tiene `previous_rank` pero no historial completo:

```sql
CREATE TABLE gamification_system.rank_history (
    id UUID PRIMARY KEY,
    user_id UUID,
    from_rank rango_maya,
    to_rank rango_maya,
    achieved_at TIMESTAMP,
    total_xp_at_time INTEGER,
    modules_completed_at_time INTEGER
);
```

---

### J. FALTA: Sincronización con Módulos/Ejercicios

**Elemento Ausente:**
Sin tabla que vincule requisitos:

```sql
CREATE TABLE gamification_system.content_requirements (
    id UUID PRIMARY KEY,
    content_id UUID,
    content_type TEXT (module|exercise),
    required_rank rango_maya,
    required_xp INTEGER,
    required_achievements UUID[],
    unlocks_at_condition JSONB
);
```

---

## RELACIONES Y FLUJOS DE DATOS

### Flujo 1: Usuario Completa Ejercicio

```
1. Usuario submite respuesta en ejercicio
   ↓
2. Sistema calcula score en exercise_progress
   ↓
3. Trigger: on_exercise_progress_completed dispara
   ↓
4. Obtener rewards base: exercise.xp_reward, exercise.ml_coins_reward
   ↓
5. Calcular multiplicadores:
   - rank multiplier (user_ranks.current_rank)
   - streak bonus (user_streaks.current_streak)
   - difficulty bonus (exercise.difficulty_level)
   ↓
6. Final rewards = base * multiplicadores
   ↓
7. Llamar update_user_stats():
   - Suma XP → user_stats.total_xp
   - Suma coins → user_stats.ml_coins
   - Incrementa exercises_completed
   ↓
8. Crear ml_coins_transactions record
   ↓
9. Calcular nuevo level = calculate_level_from_xp(new_total_xp)
   ↓
10. Actualizar user_stats.level y xp_to_next_level
    ↓
11. Verificar logros desbloqueados:
    - "10 ejercicios completados"
    - "Puntuación perfecta"
    - etc.
    ↓
12. Verificar promoción de rango:
    - Si new_xp >= xp_required_for_next
    - Y modules_completed >= modules_required
    - Crear user_ranks record
    - Otorgar bonus ML coins
    ↓
13. Crear progress_event record
    ↓
14. Actualizar module_progress:
    - Incrementar completed_exercises
    - Recalcular progress_percentage
    ↓
15. Retornar rewards al cliente
```

### Flujo 2: Promoción de Rango

```
1. update_user_stats() detecta user listo para promoción
   ↓
2. Obtener next_rank usando get_rank_info()
   ↓
3. Insertar nuevo record en user_ranks:
   - current_rank = next_rank
   - is_current = true
   - achieved_at = NOW()
   ↓
4. Otorgar bonus ML coins:
   - INSERT transacción: bonus_rank_up
   ↓
5. Desbloquear achievement "Rank Up"
   ↓
6. Crear notificación
   ↓
7. Posiblemente desbloquear contenido:
   - Nuevos módulos si rank lo requiere
```

### Flujo 3: Actualización Diaria

```
01:00 UTC (8:00 AM México):
  ↓
1. check_streaks():
   - Para cada usuario con last_activity_date < hoy - 1
   - Si is_active = true:
     - current_streak = 0
     - streak_broken_at = NOW()
   ↓
2. reset_daily_ml_coins():
   - Para cada usuario:
     - ml_coins_earned_today = 0
   ↓
3. refresh_all_leaderboards():
   - Recalcular todos los leaderboards
   - Actualizar rankings JSONB
   - Actualizar rank_positions en user_stats
   ↓
4. calculate_gamification_analytics():
   - Insertar métricas del día anterior en analytics
```

---

## DIAGRAMAS ER

### Relaciones Principales

```
auth.users (id)
    ├─→ user_stats (user_id) [1:1]
    ├─→ user_ranks (user_id) [1:N, is_current=true es 1:1]
    ├─→ user_achievements (user_id) [1:N]
    ├─→ ml_coins_transactions (user_id) [1:N]
    ├─→ comodines_inventory (user_id) [1:1]
    ├─→ user_streaks (user_id) [1:N]
    ├─→ exercise_progress (user_id) [1:N]
    └─→ module_progress (user_id) [1:N]

achievements (id)
    └─→ user_achievements (achievement_id) [1:N]

educational_content.exercises (id)
    ├─→ exercise_progress (exercise_id) [1:N]
    └─→ ml_coins_transactions (reference_id cuando type=earned_exercise)

educational_content.modules (id)
    ├─→ module_progress (module_id) [1:N]
    └─→ ml_coins_transactions (reference_id cuando type=earned_module)

leaderboards (id)
    └─→ scope (classroom_id, school_id, etc.)

progress_tracking.learning_sessions
    └─→ user_id [1:N]
```

---

## ÍNDICES Y PERFORMANCE

### Índices Gamification (Actuales)

```sql
-- achievements
idx_achievements_active (is_active)
idx_achievements_tenant_id (tenant_id)
idx_achievements_category (category)
idx_achievements_rarity (rarity)
idx_achievements_difficulty (difficulty_level)

-- ml_coins_transactions
idx_ml_transactions_created_at (created_at DESC)
idx_ml_transactions_user_id (user_id)
idx_ml_transactions_amount (amount)
idx_ml_transactions_reference (reference_id, reference_type)
idx_ml_transactions_type (transaction_type)

-- user_achievements
user_achievements_user_id_achievement_id_key (UNIQUE)
idx_user_achievements_completed_at (completed_at DESC)
idx_user_achievements_completed (is_completed)
idx_user_achievements_achievement_id (achievement_id)

-- user_ranks
user_ranks_user_id_tenant_id_current_rank_key (UNIQUE)
idx_user_ranks_user_id (user_id)
idx_user_ranks_tenant_id (tenant_id)
idx_user_ranks_current_rank (current_rank)

-- leaderboards
leaderboards_tenant_id_type_scope_id_period_ranking_criteri_key (UNIQUE)
idx_leaderboards_tenant_id (tenant_id)
idx_leaderboards_type (type)
idx_leaderboards_updated (last_updated_at DESC)
```

### Índices Faltantes (Recomendados)

```sql
-- user_stats (para leaderboard queries)
CREATE INDEX idx_user_stats_total_xp_desc 
ON user_stats(tenant_id, total_xp DESC) 
INCLUDE (user_id, level, current_rank);

CREATE INDEX idx_user_stats_ml_coins_desc 
ON user_stats(tenant_id, ml_coins DESC) 
INCLUDE (user_id);

CREATE INDEX idx_user_stats_exercises_desc 
ON user_stats(tenant_id, exercises_completed DESC);

-- exercise_progress (para historial reciente)
CREATE INDEX idx_exercise_progress_user_recent 
ON exercise_progress(user_id, completed_at DESC) 
WHERE status = 'completed';

-- user_streaks
CREATE INDEX idx_user_streaks_active 
ON user_streaks(user_id, is_active) 
WHERE is_active = true;

-- ml_coins_transactions (para análisis económico)
CREATE INDEX idx_ml_transactions_user_date_type 
ON ml_coins_transactions(user_id, created_at DESC, transaction_type);
```

---

## CONCLUSIONES Y RECOMENDACIONES

### Fortalezas del Sistema Actual

1. ✅ Arquitectura bien estructurada con schemas separados
2. ✅ Sistema de ML Coins robusto con transacciones auditadas
3. ✅ Rangos Maya temáticos bien integrados
4. ✅ Achievements con rareza y dificultad
5. ✅ Comodines/Power-ups funcionales
6. ✅ Streaks y rachas implementadas
7. ✅ Leaderboards configurables
8. ✅ Índices adecuados para performance

### Debilidades Críticas a Resolver

1. ❌ Falta implementar multiplicadores dinámicos
2. ❌ Reset diario de ML Coins no automático
3. ❌ Streaks no se resetean en inactividad
4. ❌ Leaderboards no se actualizan en tiempo real
5. ❌ Funciones de validación de rango incompletas
6. ❌ RLS incompleto en algunas tablas

### Mejoras Recomendadas (Prioridad)

**P0 (CRÍTICO):**
- Implementar sistema de multiplicadores
- Completar reset diario automático
- Implement check_rank_promotions()

**P1 (IMPORTANTE):**
- Agregar actualizaciones de leaderboard en tiempo real
- Completar RLS policies
- Implementar límites de earning diarios

**P2 (MEJORABLE):**
- Agregar sistema de badges separado
- Completar integración de misiones
- Agregar sistema de desafíos competitivos

**P3 (FUTURO):**
- Sistema de special items/loot
- Recompensas adaptativas por comportamiento
- Analytics y reportes avanzados

---

**Fin del Reporte**

