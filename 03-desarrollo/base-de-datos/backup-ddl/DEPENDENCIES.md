# GAMILIT Platform - Database Dependencies

Este documento describe el orden de dependencias y ejecución para la inicialización de la base de datos.

## Índice

1. [Orden de Creación de Schemas](#orden-de-creación-de-schemas)
2. [Orden de Creación de Tablas](#orden-de-creación-de-tablas)
3. [Dependencias de Funciones](#dependencias-de-funciones)
4. [Dependencias de Triggers](#dependencias-de-triggers)
5. [Orden de Seed Data](#orden-de-seed-data)
6. [Dependencias Críticas](#dependencias-críticas)

---

## Orden de Creación de Schemas

Los schemas deben crearse en este orden (sin dependencias entre ellos):

1. `auth` - Autenticación base (Supabase compatibility)
2. `auth_management` - Gestión avanzada de autenticación
3. `gamification_system` - Sistema de gamificación
4. `educational_content` - Contenido educativo
5. `content_management` - Gestión de contenidos
6. `progress_tracking` - Seguimiento de progreso
7. `social_features` - Características sociales
8. `system_configuration` - Configuración del sistema
9. `audit_logging` - Logs y auditoría
10. `gamilit` - Schema principal/legacy

---

## Orden de Creación de Tablas

### 1. Auth Management (Base de usuarios)
Orden estricto debido a foreign keys:

```
01-tenants.sql                      -- Sin dependencias
02-profiles.sql                     -- Depende: auth.users
03-user_roles.sql                   -- Depende: profiles
04-memberships.sql                  -- Depende: profiles, tenants
05-auth_attempts.sql                -- Depende: profiles
06-user_sessions.sql                -- Depende: profiles
07-email_verification_tokens.sql    -- Depende: profiles
08-password_reset_tokens.sql        -- Depende: profiles
09-security_events.sql              -- Depende: profiles
```

**Dependencias críticas:**
- `profiles` depende de `auth.users` (tabla de Supabase)
- Todas las demás tablas dependen de `profiles`

### 2. Auth Schema
```
01-users.sql                        -- Tabla base de Supabase Auth
```

**Nota:** Esta tabla debe existir ANTES de `profiles`

### 3. Gamification System
```
01-user_stats.sql                   -- Depende: profiles
02-user_ranks.sql                   -- Depende: user_stats
03-achievements.sql                 -- Sin dependencias (catálogo)
04-user_achievements.sql            -- Depende: profiles, achievements
05-ml_coins_transactions.sql        -- Depende: profiles
06-missions.sql                     -- Depende: profiles
07-comodines_inventory.sql          -- Depende: profiles
08-notifications.sql                -- Depende: profiles
09-leaderboard_metadata.sql         -- Sin dependencias (configuración)
```

**Dependencias críticas:**
- `user_stats` debe existir antes de `user_ranks`
- `achievements` debe existir antes de `user_achievements`

### 4. Educational Content
```
01-courses.sql                      -- Sin dependencias
02-modules.sql                      -- Depende: courses
03-assessment_rubrics.sql           -- Depende: modules
```

**Orden estricto:** courses → modules → assessment_rubrics

### 5. Content Management
```
01-content_library.sql              -- Sin dependencias
02-exercises.sql                    -- Depende: modules
03-questions.sql                    -- Depende: exercises
```

**Orden estricto:** exercises → questions

### 6. Progress Tracking
```
01-module_progress.sql              -- Depende: profiles, modules
02-learning_sessions.sql            -- Depende: profiles, modules
03-exercise_attempts.sql            -- Depende: profiles, exercises
04-exercise_submissions.sql         -- Depende: profiles, exercises
```

**Dependencias críticas:**
- Requiere: `profiles`, `modules`, `exercises`

### 7. Social Features
```
01-classrooms.sql                   -- Depende: profiles (creator)
02-classroom_members.sql            -- Depende: classrooms, profiles
```

**Orden estricto:** classrooms → classroom_members

### 8. System Configuration
```
01-system_settings.sql              -- Sin dependencias
02-feature_flags.sql                -- Sin dependencias
```

Sin dependencias entre ellas.

### 9. Audit Logging
```
01-audit_logs.sql                   -- Depende: profiles
02-performance_metrics.sql          -- Sin dependencias
03-system_alerts.sql                -- Sin dependencias
04-system_logs.sql                  -- Sin dependencias
05-user_activity_logs.sql           -- Depende: profiles
```

---

## Dependencias de Funciones

### Core Functions (gamilit schema)
Deben crearse PRIMERO porque otras funciones las usan:

```
01-audit_profile_changes.sql        -- Independiente
02-get_current_user_id.sql          -- Independiente ⭐ CRÍTICA
03-get_current_user_role.sql        -- Usa: get_current_user_id ⭐ CRÍTICA
04-initialize_user_stats.sql        -- Usa: get_current_user_id
05-is_admin.sql                     -- Usa: get_current_user_role
06-is_super_admin.sql               -- Usa: get_current_user_role
06-now_mexico.sql                   -- Independiente
07-update_classroom_member_count.sql -- Independiente
08-update_updated_at.sql            -- Independiente
09-update_updated_at_column.sql     -- Independiente
10-update_user_stats_on_exercise_complete.sql -- Independiente
```

**Funciones críticas para RLS:**
- `get_current_user_id()` - Usada en TODAS las políticas RLS
- `get_current_user_role()` - Usada en políticas de admin

### Auth Management Functions
```
01-handle_new_user.sql              -- Usa: initialize_user_stats
02-cleanup_expired_sessions.sql     -- Independiente
03-10: update_*_updated_at.sql      -- Independientes (triggers)
```

### Gamification System Functions
```
01-award_ml_coins.sql               -- Independiente
02-calculate_level_from_xp.sql      -- Independiente ⭐ CRÍTICA
03-calculate_xp_for_next_level.sql  -- Usa: calculate_level_from_xp
04-get_user_rank_requirements.sql   -- Independiente
05-spend_ml_coins.sql               -- Independiente
06-update_missions_updated_at.sql   -- Independiente
07-update_notifications_updated_at.sql -- Independiente
08-recalculate_level_on_xp_change.sql -- Usa: calculate_level_from_xp
```

**Dependencia crítica:**
- `calculate_level_from_xp` debe existir antes de funciones que la usen

### Progress Tracking Functions
```
01-calculate_module_progress.sql    -- Independiente
02-get_user_progress_summary.sql    -- Independiente
03-update_exercise_submissions_updated_at.sql -- Independiente
```

### Audit Logging Functions
```
01-log_user_activity.sql            -- Independiente
02-cleanup_old_logs.sql             -- Independiente
```

---

## Dependencias de Triggers

Los triggers deben crearse DESPUÉS de:
1. Las tablas correspondientes
2. Las funciones que invocan

### Orden de Creación de Triggers

**1. Updated_at triggers** (pueden crearse en cualquier orden)
- Usan función: `update_updated_at_column()`
- 26 triggers en total

**2. Business Logic triggers** (orden importante)
```
10-trg_new_user_initialize.sql      -- Depende: handle_new_user()
11-trg_profile_changes_audit.sql    -- Depende: audit_profile_changes()
14-trg_recalculate_level_on_xp_change.sql -- Depende: recalculate_level_on_xp_change()
17-trg_update_classroom_count.sql   -- Depende: update_classroom_member_count()
21-trg_update_user_stats_on_exercise.sql -- Depende: update_user_stats_on_exercise_complete()
```

---

## Orden de Seed Data

El seed data debe insertarse en este orden:

### 1. System Configuration
```
system_configuration/01-seed-system_settings.sql
system_configuration/02-seed-feature_flags.sql
```

### 2. Educational Content
```
educational_content/01-seed-modules.sql
educational_content/02-seed-assessment_rubrics.sql
```

### 3. Gamification System
```
gamification_system/01-seed-achievements.sql
gamification_system/02-seed-leaderboard_metadata.sql
```

### 4. Auth (Opcional - Testing)
```
auth_management/01-seed-test-users.sql  -- Solo para desarrollo
```

### 5. Content (Opcional - Ejemplos)
```
content_management/01-seed-marie_curie_content.sql  -- Contenido de ejemplo
```

---

## Dependencias Críticas

### Bloqueadores de Inicialización

Estas dependencias DEBEN respetarse o la base de datos fallará:

#### 1. auth.users → profiles
```sql
-- auth.users DEBE existir primero
CREATE TABLE auth.users (...);

-- profiles depende de auth.users.id
CREATE TABLE auth_management.profiles (
    id UUID REFERENCES auth.users(id) PRIMARY KEY
);
```

#### 2. profiles → Todo lo demás
Casi todas las tablas del sistema dependen de `profiles`:
- `user_stats`
- `user_achievements`
- `missions`
- `module_progress`
- `exercise_attempts`
- etc.

#### 3. get_current_user_id() → RLS Policies
```sql
-- Esta función DEBE existir antes de crear políticas RLS
CREATE FUNCTION gamilit.get_current_user_id() ...

-- Usada en TODAS las políticas
CREATE POLICY "Users can view own data"
ON table_name FOR SELECT
USING (user_id = gamilit.get_current_user_id());
```

#### 4. calculate_level_from_xp() → Triggers
```sql
-- Esta función DEBE existir antes del trigger
CREATE FUNCTION gamification_system.calculate_level_from_xp(xp) ...

-- Trigger que la usa
CREATE TRIGGER trg_recalculate_level_on_xp_change
AFTER UPDATE OF total_xp ON gamification_system.user_stats
FOR EACH ROW
EXECUTE FUNCTION gamification_system.recalculate_level_on_xp_change();
```

#### 5. Tablas → Índices
Los índices solo pueden crearse DESPUÉS de las tablas.

#### 6. Funciones → Triggers
Los triggers solo pueden crearse DESPUÉS de las funciones que invocan.

#### 7. Tablas + Políticas → Grants
Los grants solo pueden aplicarse DESPUÉS de crear tablas y políticas RLS.

---

## Diagrama de Dependencias Principales

```
auth.users (Supabase)
    ↓
auth_management.profiles
    ↓
    ├─→ auth_management.user_roles
    ├─→ auth_management.user_sessions
    ├─→ auth_management.memberships
    ├─→ gamification_system.user_stats
    │       ↓
    │   gamification_system.user_ranks
    ├─→ gamification_system.user_achievements
    ├─→ progress_tracking.module_progress
    ├─→ progress_tracking.exercise_attempts
    └─→ social_features.classrooms
            ↓
        social_features.classroom_members

educational_content.courses
    ↓
educational_content.modules
    ↓
    ├─→ educational_content.assessment_rubrics
    └─→ content_management.exercises
            ↓
        content_management.questions
```

---

## Notas de Implementación

### 1. Transacciones
- Usar transacciones para garantizar atomicidad
- Usar `\set ON_ERROR_STOP on` en scripts psql

### 2. Orden de Rollback
Si necesitas deshacer cambios, sigue el orden inverso:
1. DROP GRANTS
2. DROP POLICIES
3. DROP VIEWS
4. DROP INDEXES
5. DROP TRIGGERS
6. DROP FUNCTIONS
7. DROP TABLES (orden inverso de creación)
8. DROP ENUMS
9. DROP SCHEMAS
10. DROP EXTENSIONS

### 3. Validación
Después de cada fase, valida:
- Que los objetos se crearon correctamente
- Que no hay errores en logs
- Que las dependencias se resolvieron

### 4. Testing
- Probar con base de datos limpia
- Ejecutar script completo sin errores
- Validar seed data
- Probar políticas RLS
- Validar funciones con datos de prueba

---

## Referencias

- Script maestro: `00-INIT-DATABASE.sql`
- Script de validación: `99-VALIDATE-DATABASE.sql`
- README principal: `README.md`

---

**Última actualización:** 2025-10-28
**Versión:** 2.0
