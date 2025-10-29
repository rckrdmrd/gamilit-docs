# Arquitectura Backend - GAMILIT Platform

**Plataforma:** GAMILIT (Gamified Learning Interactive Toolkit)
**Framework:** NestJS + TypeScript
**Base de Datos:** PostgreSQL 14+
**Ultima actualizacion:** 2025-10-28

---

## Resumen Ejecutivo

El backend de GAMILIT Platform esta construido con NestJS, implementando una arquitectura modular que se integra directamente con PostgreSQL mediante funciones PL/pgSQL y Row Level Security (RLS).

### Metricas del Sistema

- **Schemas de Base de Datos:** 10
- **Tablas Totales:** 32
- **Funciones PL/pgSQL:** 25
- **Triggers:** 30
- **RLS Policies:** 90+
- **Indices:** 153
- **Materialized Views:** 4
- **ENUMs:** 24

---

## Arquitectura de Base de Datos

### 1. Schemas Principales

#### 1.1 Schema: `gamilit` (Core Utilities)
**Proposito:** Funciones utilitarias transversales

**Funciones clave:**
- `now_mexico()` - Timestamp en zona horaria Mexico
- `update_updated_at()` - Trigger de timestamps
- `initialize_user_stats()` - Inicializacion de gamificacion

#### 1.2 Schema: `auth_management` (Autenticacion)
**Proposito:** Gestion de usuarios, roles, sesiones y tenants

**Tablas:** 9 tablas
- `tenants` - Multi-tenancy
- `profiles` - Perfiles de usuario
- `user_roles` - Asignacion de roles
- `user_sessions` - Sesiones activas
- `auth_attempts` - Intentos de autenticacion
- `memberships` - Relaciones usuario-tenant
- `password_reset_tokens` - Recuperacion de contrasenas
- `email_verification_tokens` (DEPRECATED) - Verificacion de email
- `security_events` - Eventos de seguridad

**Funciones:**
- `user_has_permission()` - Validacion de permisos
- `get_user_role()` - Obtener rol de usuario
- `assign_role_to_user()` - Asignar rol
- `revoke_role_from_user()` - Revocar rol

#### 1.3 Schema: `gamification_system` (Gamificacion)
**Proposito:** Sistema completo de gamificacion con ML Coins, rangos Maya y logros

**Tablas:** 10 tablas (5 nuevas agregadas 2025-10-28)

Tablas existentes:
- `user_stats` - Estadisticas de usuario (XP, nivel, ML Coins)
- `user_ranks` - Progresion de rangos Maya
- `achievements` - Definiciones de logros
- `user_achievements` - Logros desbloqueados
- `ml_coins_transactions` - Ledger de transacciones
- `missions` - Misiones/quests
- `comodines_inventory` - Inventario de power-ups
- `notifications` - Notificaciones del sistema
- `leaderboard_metadata` - Metadata de rankings

**NUEVAS TABLAS (2025-10-28):**

##### 1.3.1 `achievement_categories`
**Proposito:** Categorias para organizar logros del sistema de gamificacion

**Columnas principales:**
- `id` UUID PRIMARY KEY
- `name` VARCHAR(100) UNIQUE - Nombre de categoria
- `description` TEXT - Descripcion
- `icon_url` VARCHAR(500) - URL del icono
- `display_order` INTEGER - Orden de visualizacion
- `is_active` BOOLEAN - Estado activo/inactivo

**Indices:**
- `idx_achievement_categories_active` (parcial WHERE is_active = true)
- `idx_achievement_categories_display_order`
- `idx_achievement_categories_name`

**Categorias tipicas:**
- educational - Logros educativos
- social - Logros sociales
- missions - Logros de misiones
- special - Logros especiales
- collection - Logros de coleccion

##### 1.3.2 `active_boosts` (Propuesta - Pendiente de implementacion)
**Proposito:** Boosts activos de XP/ML Coins temporales para usuarios

**Columnas esperadas:**
- `id` UUID PRIMARY KEY
- `user_id` UUID FK -> profiles(id)
- `boost_type` TEXT (xp_multiplier, coins_multiplier, streak_protection)
- `multiplier` NUMERIC - Factor de multiplicacion
- `started_at` TIMESTAMPTZ
- `expires_at` TIMESTAMPTZ
- `source` TEXT - Origen del boost (achievement, purchase, event)
- `is_active` BOOLEAN

**Funciones relacionadas:**
- `apply_xp_boost()` - Aplicar boost de XP
- `get_active_boosts()` - Obtener boosts activos
- `cleanup_expired_boosts()` - Limpiar boosts expirados

##### 1.3.3 `inventory_transactions` (Propuesta - Pendiente de implementacion)
**Proposito:** Historial de transacciones de comodines/items del inventario

**Columnas esperadas:**
- `id` UUID PRIMARY KEY
- `user_id` UUID FK -> profiles(id)
- `item_type` comodin_type - Tipo de item
- `action` TEXT (purchase, use, refund, gift)
- `quantity` INTEGER
- `cost_ml_coins` INTEGER
- `balance_before` INTEGER
- `balance_after` INTEGER
- `transaction_at` TIMESTAMPTZ

**Funciones relacionadas:**
- `validate_inventory_action()` - Validar accion de inventario
- `get_user_inventory_summary()` - Resumen de inventario

##### 1.3.4 `user_preferences` (Propuesta - Pendiente de implementacion)
**Proposito:** Preferencias y configuraciones personalizadas de usuario

**Columnas esperadas:**
- `id` UUID PRIMARY KEY
- `user_id` UUID FK -> profiles(id) UNIQUE
- `theme` TEXT (light, dark, auto)
- `language` TEXT DEFAULT 'es_MX'
- `notifications_enabled` BOOLEAN DEFAULT true
- `email_notifications` BOOLEAN DEFAULT true
- `push_notifications` BOOLEAN DEFAULT true
- `sound_effects` BOOLEAN DEFAULT true
- `music_enabled` BOOLEAN DEFAULT true
- `accessibility_settings` JSONB
- `privacy_settings` JSONB
- `tutorial_completed` BOOLEAN DEFAULT false
- `preferred_difficulty` difficulty_level

##### 1.3.5 `scheduled_missions` (Propuesta - Pendiente de implementacion)
**Proposito:** Misiones programadas por profesores para asignacion automatica

**Columnas esperadas:**
- `id` UUID PRIMARY KEY
- `teacher_id` UUID FK -> profiles(id)
- `classroom_id` UUID FK -> classrooms(id)
- `mission_template_id` UUID FK -> missions(id)
- `scheduled_start` TIMESTAMPTZ
- `scheduled_end` TIMESTAMPTZ
- `auto_assign` BOOLEAN DEFAULT true
- `target_students` UUID[] - Array de student IDs
- `recurrence_pattern` TEXT (daily, weekly, custom)
- `is_active` BOOLEAN DEFAULT true

**Funciones relacionadas:**
- `get_recommended_missions()` - Recomendar misiones
- `grant_mission_completion_rewards()` - Otorgar recompensas

**Funciones del Schema:**
- `award_ml_coins()` - Otorgar ML Coins con multiplicador de rango
- `spend_ml_coins()` - Gastar ML Coins
- `calculate_level_from_xp()` - Calcular nivel desde XP
- `calculate_xp_for_next_level()` - XP para siguiente nivel
- `get_user_rank_requirements()` - Requisitos de rango siguiente
- `recalculate_level_on_xp_change()` - Trigger de recalculo de nivel
- `check_and_grant_achievements()` - Evaluar y otorgar logros
- `get_user_rank_progress()` - Progreso hacia siguiente rango
- `update_user_level()` - Actualizar nivel de usuario
- `check_streak()` - Verificar racha diaria
- `get_leaderboard_position()` - Posicion en ranking
- `cleanup_old_notifications()` - Limpiar notificaciones antiguas

#### 1.4 Schema: `educational_content` (Contenido Educativo)
**Proposito:** Modulos, ejercicios, rubricas y recursos multimedia

**Tablas:** 4 tablas
- `modules` - Modulos educativos sobre Marie Curie
- `exercises` - Ejercicios con 29 tipos de mecanicas
- `assessment_rubrics` - Rubricas de evaluacion
- `media_resources` - Recursos multimedia

**Cambios importantes (2025-10-28):**
- Columna `rango_maya_required` renombrada a `maya_rank_required` (tipo: maya_rank)
- Columna `rango_maya_granted` renombrada a `maya_rank_granted` (tipo: maya_rank)
- Cambio de enum `rango_maya` -> `maya_rank` (mayusculas)

**Funciones:**
- `calculate_learning_path()` - Calcular ruta de aprendizaje
- `check_mechanic_completion()` - Verificar completitud de mecanica

#### 1.5 Schema: `progress_tracking` (Seguimiento de Progreso)
**Proposito:** Tracking completo del progreso del estudiante

**Tablas:** 4 tablas
- `module_progress` - Progreso por modulo
- `exercise_attempts` - Intentos de ejercicios
- `exercise_submissions` - Submissions de ejercicios
- `learning_sessions` - Sesiones de aprendizaje

**Funciones:**
- `calculate_module_progress()` - Calcular progreso de modulo
- `get_user_progress_summary()` - Resumen de progreso
- `update_user_stats_on_exercise_complete()` - Actualizar stats

#### 1.6 Schema: `social_features` (Caracteristicas Sociales)
**Proposito:** Escuelas, aulas, equipos y features sociales

**Tablas:** 7 tablas
- `schools` - Instituciones educativas
- `classrooms` - Aulas virtuales
- `classroom_members` - Inscripcion de estudiantes
- `teams` - Equipos colaborativos
- `team_members` - Miembros de equipos
- `team_challenges` - Desafios de equipos
- `friendships` - Relaciones de amistad

**Funciones:**
- `get_classroom_analytics()` - Analytics de classroom

#### 1.7 Schema: `content_management` (Gestion de Contenido)
**Proposito:** Contenido de Marie Curie y archivos multimedia

**Tablas:** 4 tablas
- `marie_curie_content` - Contenido curado sobre Marie Curie
- `media_files` - Metadata de archivos multimedia
- `content_templates` - Plantillas reutilizables
- `flagged_content` - Contenido marcado para moderacion

#### 1.8 Schema: `system_configuration` (Configuracion)
**Proposito:** Configuracion global y feature flags

**Tablas:** 2 tablas
- `system_settings` - Configuracion global
- `feature_flags` - Feature toggles

#### 1.9 Schema: `audit_logging` (Auditoria)
**Proposito:** Logs, auditoria, metricas y alertas

**Tablas:** 6 tablas
- `audit_logs` - Trail de auditoria completo
- `system_logs` - Logs a nivel de sistema
- `performance_metrics` - Metricas de performance
- `user_activity_logs` - Tracking de actividad
- `system_alerts` - Alertas del sistema
- `user_activity` - Log de actividad de usuarios

**Funciones:**
- `log_audit_event()` - Registrar evento de auditoria
- `audit_profile_changes()` - Auditar cambios de perfil

#### 1.10 Schema: `auth` (Autenticacion Legacy)
**Proposito:** Esquemas de autenticacion heredados (en migracion)

---

## Diagrama de Entidades (ERD)

### Relaciones Nuevas (2025-10-28)

```
┌─────────────────────┐
│     PROFILES        │
└──────────┬──────────┘
           │
           │ 1:N
           ▼
┌─────────────────────┐
│  USER_PREFERENCES   │ (NUEVA TABLA)
│   (1:1 con user)    │
└─────────────────────┘

┌─────────────────────┐
│   ACHIEVEMENTS      │
└──────────┬──────────┘
           │
        N:1│
           ▼
┌─────────────────────┐
│ ACHIEVEMENT_        │ (NUEVA TABLA)
│   CATEGORIES        │
└─────────────────────┘

┌─────────────────────┐
│     PROFILES        │
└──────────┬──────────┘
           │
           │ 1:N
           ▼
┌─────────────────────┐
│   ACTIVE_BOOSTS     │ (NUEVA TABLA)
│  (temporal boosts)  │
└─────────────────────┘

┌─────────────────────┐
│     PROFILES        │
└──────────┬──────────┘
           │
           │ 1:N
           ▼
┌─────────────────────┐
│   INVENTORY_        │ (NUEVA TABLA)
│   TRANSACTIONS      │
│  (historial items)  │
└─────────────────────┘

┌─────────────────────┐        ┌─────────────────────┐
│    CLASSROOMS       │        │     MISSIONS        │
└──────────┬──────────┘        └──────────┬──────────┘
           │                              │
        1:N│                           N:1│
           ▼                              ▼
┌──────────────────────────────────────────────────┐
│          SCHEDULED_MISSIONS (NUEVA TABLA)        │
│     (misiones programadas por profesores)        │
└──────────────────────────────────────────────────┘
```

### Diagrama Completo Simplificado

```
┌─────────────────┐
│    TENANTS      │
│   (Multi-Org)   │
└────────┬────────┘
         │
         │ 1:N
         ▼
┌────────────────────────────────────────────────────────────┐
│                        PROFILES                            │
│                   (Core User Data)                         │
└─┬───┬────┬────────┬────────────┬──────────┬────────┬───┬──┘
  │   │    │        │            │          │        │   │
  │1:1│1:N │ 1:N    │ 1:N        │ 1:N      │ 1:N    │1:1│1:N
  ▼   ▼    ▼        ▼            ▼          ▼        ▼   ▼
┌────┐┌───┐┌──────┐┌─────────┐┌────────┐┌──────┐┌─────┐┌────┐
│USER││USR││MODULE││EXERCISE ││CLASSRM ││TEAMS ││USER ││ACTV│
│STTS││RNK││PRGRSS││ATTEMPTS ││MEMBERS ││MEMBRS││PREFS││BSTS│
└────┘└───┘└──────┘└─────────┘└────────┘└──────┘└─────┘└────┘
              │         │                               (NEW)
           N:1│      N:1│                               (NEW)
              ▼         ▼
         ┌────────┐┌──────────┐
         │MODULES ││EXERCISES │
         └────┬───┘└──────────┘
              │
           1:N│
              ▼
         ┌──────────┐
         │EXERCISES │
         └──────────┘

┌─────────────────────────────────────────────────────────────┐
│                    GAMIFICATION SYSTEM                      │
├─────────────────────────────────────────────────────────────┤
│  user_stats (1:1)                user_ranks (1:N)           │
│  achievements (N) ──N:1─> achievement_categories (NEW)     │
│  user_achievements (N:M)                                    │
│  ml_coins_transactions (1:N)                                │
│  inventory_transactions (1:N) (NEW)                         │
│  comodines_inventory (1:1)                                  │
│  missions (1:N)               scheduled_missions (NEW)      │
│  active_boosts (1:N) (NEW)                                  │
└─────────────────────────────────────────────────────────────┘
```

---

## Cambios Importantes (2025-10-28)

### 1. Enum Unificado: `maya_rank`

**Cambio:** Se creo nuevo enum `maya_rank` en MAYUSCULAS para reemplazar `rango_maya`

**Valores:**
```sql
CREATE TYPE maya_rank AS ENUM (
    'NACOM',      -- Maximo rango
    'BATAB',
    'HOLCATTE',
    'GUERRERO',
    'MERCENARIO'  -- Rango inicial
);
```

**Impacto:**
- Tablas afectadas: `user_ranks`, `modules`
- Columnas renombradas:
  - `modules.rango_maya_required` -> `maya_rank_required`
  - `modules.rango_maya_granted` -> `maya_rank_granted`
  - `user_ranks.current_rank` ahora usa `maya_rank`

**Compatibilidad:**
- Enum antiguo `rango_maya` (minusculas) se mantiene por compatibilidad
- Funciones existentes actualizadas para usar `maya_rank`

### 2. Multiplicadores de Rango Maya

**Sistema de multiplicadores para ML Coins:**

| Rango Maya | Multiplicador | Modulos Requeridos | XP Requerido |
|------------|---------------|-------------------|--------------|
| MERCENARIO | 1.0x          | 0 (inicial)       | 0            |
| GUERRERO   | 1.25x         | 1                 | 500          |
| HOLCATTE   | 1.5x          | 2                 | 1500         |
| BATAB      | 1.75x         | 3                 | 3000         |
| NACOM      | 2.0x          | 5                 | 5000         |

**Implementacion:**
- Funcion `award_ml_coins()` aplica multiplicador automaticamente
- Calculo: `ml_coins_ganados = base_amount * multiplicador_rango`

### 3. Sistema de Indices

**Totales actualizados:**
- **153 indices totales** (23 nuevos)
- Indices compuestos para queries complejas
- Indices parciales para filtros frecuentes
- Indices GIN para JSONB y arrays
- Full-text search en espanol

**Nuevos indices destacados:**
- `idx_achievement_categories_active` (parcial)
- `idx_achievement_categories_display_order`
- Indices en tablas de transacciones para historial

### 4. Row Level Security (RLS)

**Total de politicas:** 90+ politicas RLS

**Estrategia:**
- Politicas habilitadas en todas las tablas de usuario
- Context setting mediante `auth.set_user_context()`
- Aislamiento multi-tenant via `tenant_id`
- Politicas separadas por rol (student, teacher, admin)

**Ejemplo de implementacion:**
```typescript
// Middleware para setear contexto RLS
app.use(async (req, res, next) => {
  if (req.user) {
    await db.query(
      'SELECT auth.set_user_context($1, $2, $3)',
      [req.user.id, req.user.role, req.user.tenant_id]
    );
  }
  next();
});
```

### 5. Materialized Views

**Total:** 4 vistas materializadas

**Vistas creadas:**
1. `gamification_system.leaderboard_global` - Ranking global combinado
2. `gamification_system.leaderboard_coins` - Ranking por ML Coins
3. `gamification_system.leaderboard_xp` - Ranking por XP
4. `gamification_system.leaderboard_streaks` - Ranking por rachas

**Refresh:**
- Automatico via CRON cada hora
- Comando manual: `REFRESH MATERIALIZED VIEW CONCURRENTLY [view_name]`

**Formula de ranking global:**
```sql
global_score = (total_xp * 1.0) + (ml_coins_lifetime * 0.5) + (current_streak * 100)
```

---

## Integracion Backend - Base de Datos

### Patrones de Acceso

#### 1. Uso de Funciones PL/pgSQL

**Ventajas:**
- Logica de negocio en la base de datos
- Transacciones atomicas
- Performance optimizado
- Validaciones centralizadas

**Ejemplo:**
```typescript
// Otorgar ML Coins usando funcion PL/pgSQL
const awardCoins = async (
  userId: string,
  amount: number,
  type: string,
  description: string
) => {
  const result = await db.query(
    'SELECT gamification_system.award_ml_coins($1, $2, $3, $4) as transaction_id',
    [userId, amount, type, description]
  );
  return result.rows[0].transaction_id;
};
```

#### 2. Triggers Automaticos

**30 triggers totales** para:
- Actualizacion automatica de `updated_at`
- Recalculo de niveles por XP
- Inicializacion de stats de gamificacion
- Auditoria de cambios criticos
- Actualizacion de contadores

#### 3. Queries Optimizados

**Uso de Materialized Views:**
```typescript
// Obtener top 10 del leaderboard global
const getTopPlayers = async (limit: number = 10) => {
  return await db.query(
    'SELECT * FROM gamification_system.leaderboard_global LIMIT $1',
    [limit]
  );
};
```

---

## Endpoints API Necesarios (Pendientes)

### Achievement Categories (CRUD)

```
GET    /api/v1/achievements/categories
GET    /api/v1/achievements/categories/:id
POST   /api/v1/achievements/categories (admin)
PUT    /api/v1/achievements/categories/:id (admin)
DELETE /api/v1/achievements/categories/:id (admin)
```

### Active Boosts

```
GET    /api/v1/users/:userId/boosts/active
POST   /api/v1/users/:userId/boosts/apply
GET    /api/v1/boosts/available (marketplace)
```

### Inventory Transactions

```
GET    /api/v1/users/:userId/inventory/history
GET    /api/v1/users/:userId/inventory/summary
POST   /api/v1/users/:userId/inventory/purchase
POST   /api/v1/users/:userId/inventory/use
```

### User Preferences

```
GET    /api/v1/users/:userId/preferences
PUT    /api/v1/users/:userId/preferences
PATCH  /api/v1/users/:userId/preferences (partial update)
```

### Scheduled Missions

```
GET    /api/v1/classrooms/:classroomId/missions/scheduled
POST   /api/v1/classrooms/:classroomId/missions/schedule (teacher)
PUT    /api/v1/missions/scheduled/:id (teacher)
DELETE /api/v1/missions/scheduled/:id (teacher)
GET    /api/v1/missions/scheduled/:id/assignments
```

---

## Seguridad y Permisos

### Niveles de Acceso

#### Student (student)
- READ: Propio progreso, stats, inventario
- WRITE: Intentos de ejercicios, preferencias propias
- NO ACCESO: Otros usuarios, configuracion global

#### Teacher (admin_teacher)
- READ: Progreso de sus estudiantes, analytics de classroom
- WRITE: Crear/editar ejercicios, asignar misiones
- MANAGE: Sus classrooms y estudiantes asignados

#### Super Admin (super_admin)
- FULL ACCESS: Todas las tablas y operaciones
- MANAGE: Tenants, feature flags, configuracion global
- AUDIT: Acceso completo a logs de auditoria

### Validacion de Permisos

```typescript
// Middleware de autorizacion
const authorize = (requiredPermission: string) => {
  return async (req, res, next) => {
    const hasPermission = await db.query(
      'SELECT auth_management.user_has_permission($1, $2)',
      [req.user.id, requiredPermission]
    );

    if (!hasPermission.rows[0].user_has_permission) {
      return res.status(403).json({ error: 'Forbidden' });
    }

    next();
  };
};
```

---

## Monitoreo y Performance

### Metricas Clave

**Tablas a monitorear:**
- `audit_logging.performance_metrics` - Metricas de performance
- `audit_logging.system_logs` - Logs de sistema
- `audit_logging.system_alerts` - Alertas automaticas

**Queries lentos:**
- Threshold: > 100ms
- Log automatico en `performance_metrics`
- Alertas para queries > 1s

### Mantenimiento

**Tareas programadas:**
1. Refresh de materialized views (cada hora)
2. Cleanup de boosts expirados (cada 6 horas)
3. Cleanup de notificaciones antiguas (diario)
4. Vacuum analyze (semanal)
5. Reindex (mensual)

---

## Proximos Pasos

### Corto Plazo (1-2 semanas)

1. Implementar endpoints para nuevas tablas
2. Crear tests de integracion para funciones PL/pgSQL
3. Documentar APIs con Swagger/OpenAPI
4. Configurar monitoring de queries lentos

### Mediano Plazo (1 mes)

1. Implementar scheduled_missions con CRON jobs
2. Crear dashboard de analytics para teachers
3. Optimizar indices basado en usage patterns
4. Implementar cache Redis para leaderboards

### Largo Plazo (3 meses)

1. Migracion completa de `rango_maya` a `maya_rank`
2. Implementar sistema de notificaciones push
3. Crear sistema de recomendaciones ML
4. Escalabilidad: partitioning de tablas grandes

---

## Referencias

- [DATABASE-SCHEMA.md](../base-de-datos/DATABASE-SCHEMA.md) - Esquema completo de BD
- [FUNCTIONS-REFERENCE.md](./FUNCTIONS-REFERENCE.md) - Referencia de funciones PL/pgSQL
- [RLS-POLICIES-GUIDE.md](./RLS-POLICIES-GUIDE.md) - Guia de Row Level Security
- [API-REFERENCE.md](./API-REFERENCE.md) - Referencia completa de API

---

**Documento generado:** 2025-10-28
**Version de PostgreSQL:** 14+
**Framework:** NestJS
**Plataforma:** GAMILIT (Gamified Learning Interactive Toolkit)
