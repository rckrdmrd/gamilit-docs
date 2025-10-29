# Functions Reference - PL/pgSQL

**Plataforma:** GAMILIT Platform
**Base de Datos:** PostgreSQL 14+
**Total Funciones:** 25 (18 nuevas en 2025-10-28)
**Ultima actualizacion:** 2025-10-28

---

## Indice

- [Gamification System (12 funciones)](#gamification-system)
- [Gamilit Core (11 funciones)](#gamilit-core)
- [Auth Management (4 funciones)](#auth-management)
- [Progress Tracking (3 funciones)](#progress-tracking)
- [Educational Content (2 funciones)](#educational-content)
- [Social Features (1 funcion)](#social-features)
- [Audit Logging (1 funcion)](#audit-logging)

---

## Gamification System

### 1. `award_ml_coins()`

**Descripcion:** Otorga ML Coins al usuario aplicando multiplicador de rango Maya

**Parametros:**
- `p_user_id` (UUID) - ID del usuario
- `p_amount` (INTEGER) - Cantidad base de ML Coins
- `p_transaction_type` (TEXT) - Tipo de transaccion (earned_*)
- `p_description` (TEXT) - Descripcion de la transaccion
- `p_reference_id` (UUID) - ID de referencia (ejercicio, logro, etc.)
- `p_reference_type` (TEXT) - Tipo de referencia

**Retorna:** UUID (ID de la transaccion)

**Ejemplo de uso desde backend:**
```typescript
const transactionId = await db.query(
  'SELECT gamification_system.award_ml_coins($1, $2, $3, $4, $5, $6) as transaction_id',
  [
    userId,
    100, // base coins
    'earned_exercise',
    'Completaste el ejercicio',
    exerciseId,
    'exercise'
  ]
);
```

**Caracteristicas:**
- Aplica multiplicador por rango Maya automaticamente
- Actualiza balance en `user_stats`
- Registra transaccion en `ml_coins_transactions`
- NACOM: 2.0x, BATAB: 1.75x, HOLCATTE: 1.5x, GUERRERO: 1.25x, MERCENARIO: 1.0x

---

### 2. `spend_ml_coins()`

**Descripcion:** Gasta ML Coins del usuario con validacion de saldo

**Parametros:**
- `p_user_id` (UUID)
- `p_amount` (INTEGER)
- `p_transaction_type` (TEXT) - Tipo (spent_*)
- `p_description` (TEXT)
- `p_reference_id` (UUID)
- `p_reference_type` (TEXT)

**Retorna:** UUID (ID de la transaccion)

**Ejemplo:**
```typescript
try {
  const transactionId = await db.query(
    'SELECT gamification_system.spend_ml_coins($1, $2, $3, $4, $5, $6)',
    [userId, 15, 'spent_hint', 'Compra de pista', null, null]
  );
} catch (error) {
  // Error si saldo insuficiente
  console.error('Saldo insuficiente');
}
```

**Validacion:**
- Verifica saldo suficiente
- RAISE EXCEPTION si ml_coins < p_amount

---

### 3. `calculate_level_from_xp()`

**Descripcion:** Calcula el nivel del usuario basado en XP total

**Parametros:**
- `p_xp` (INTEGER) - XP total del usuario

**Retorna:** INTEGER (nivel calculado)

**Formula:** `FLOOR(SQRT(xp / 100)) + 1`

**Ejemplo:**
```sql
SELECT gamification_system.calculate_level_from_xp(2500);
-- Retorna: 6
```

**Tabla de niveles:**
| XP | Nivel |
|----|-------|
| 0-99 | 1 |
| 100-399 | 2 |
| 400-899 | 3 |
| 900-1599 | 4 |
| 1600-2499 | 5 |
| 2500-3599 | 6 |

---

### 4. `calculate_xp_for_next_level()`

**Descripcion:** Calcula XP necesaria para alcanzar el siguiente nivel

**Parametros:**
- `p_current_level` (INTEGER)

**Retorna:** INTEGER (XP necesaria)

**Formula:** `(current_level * current_level - 1) * 100`

**Ejemplo:**
```sql
SELECT gamification_system.calculate_xp_for_next_level(5);
-- Retorna: 2400 (para alcanzar nivel 6)
```

---

### 5. `get_user_rank_requirements()`

**Descripcion:** Obtiene requisitos para el siguiente rango Maya

**Parametros:**
- `p_current_rank` (maya_rank)

**Retorna:** TABLE con:
- `next_rank` (maya_rank)
- `modules_required` (INTEGER)
- `xp_required` (INTEGER)
- `ml_coins_bonus` (INTEGER)

**Ejemplo:**
```sql
SELECT * FROM gamification_system.get_user_rank_requirements('GUERRERO');

-- Resultado:
-- next_rank: HOLCATTE
-- modules_required: 2
-- xp_required: 1500
-- ml_coins_bonus: 250
```

---

### 6. `check_and_grant_achievements()` (NUEVA)

**Descripcion:** Evalua condiciones de logros y otorga automaticamente

**Parametros:**
- `p_user_id` (UUID)
- `p_event_type` (TEXT) - Tipo de evento disparador
- `p_event_data` (JSONB) - Datos del evento

**Retorna:** INTEGER (numero de logros otorgados)

**Ejemplo:**
```typescript
const achievementsGranted = await db.query(
  'SELECT gamification_system.check_and_grant_achievements($1, $2, $3)',
  [
    userId,
    'exercise_completed',
    { exercise_id: 'uuid', score: 100 }
  ]
);
```

**Logica:**
- Evalua condiciones dinamicamente desde JSONB
- Otorga recompensas (ML Coins, XP, badges)
- Registra en `user_achievements`
- Evita duplicados (si no es repeatable)

---

### 7. `get_user_rank_progress()` (NUEVA)

**Descripcion:** Obtiene progreso hacia el siguiente rango Maya

**Parametros:**
- `p_user_id` (UUID)

**Retorna:** TABLE con:
- `current_rank` (maya_rank)
- `next_rank` (maya_rank)
- `current_xp` (INTEGER)
- `xp_required` (INTEGER)
- `progress_percentage` (NUMERIC)
- `modules_completed` (INTEGER)
- `modules_required` (INTEGER)

**Ejemplo:**
```typescript
const progress = await db.query(
  'SELECT * FROM gamification_system.get_user_rank_progress($1)',
  [userId]
);

// Resultado:
// {
//   current_rank: 'GUERRERO',
//   next_rank: 'HOLCATTE',
//   current_xp: 1200,
//   xp_required: 1500,
//   progress_percentage: 80.00,
//   modules_completed: 1,
//   modules_required: 2
// }
```

---

### 8. `apply_xp_boost()` (NUEVA)

**Descripcion:** Aplica un boost de XP temporal al usuario

**Parametros:**
- `p_user_id` (UUID)
- `p_multiplier` (NUMERIC) - Factor de multiplicacion (ej: 1.5)
- `p_duration_hours` (INTEGER)
- `p_source` (TEXT) - Origen del boost

**Retorna:** UUID (ID del boost creado)

**Ejemplo:**
```typescript
const boostId = await db.query(
  'SELECT gamification_system.apply_xp_boost($1, $2, $3, $4)',
  [userId, 1.5, 12, 'achievement']
);
```

---

### 9. `get_active_boosts()` (NUEVA)

**Descripcion:** Obtiene todos los boosts activos del usuario

**Parametros:**
- `p_user_id` (UUID)

**Retorna:** TABLE con boosts activos

**Ejemplo:**
```sql
SELECT * FROM gamification_system.get_active_boosts('uuid-user');
```

---

### 10. `cleanup_expired_boosts()` (NUEVA)

**Descripcion:** Marca como inactivos los boosts expirados

**Parametros:** Ninguno

**Retorna:** INTEGER (numero de boosts limpiados)

**Uso:** Ejecutar via CRON cada 6 horas

```sql
SELECT gamification_system.cleanup_expired_boosts();
```

---

### 11. `calculate_mission_reward()` (NUEVA)

**Descripcion:** Calcula recompensa de mision aplicando multiplicadores activos

**Parametros:**
- `p_user_id` (UUID)
- `p_mission_id` (UUID)
- `p_base_xp` (INTEGER)
- `p_base_coins` (INTEGER)

**Retorna:** TABLE con:
- `final_xp` (INTEGER)
- `final_coins` (INTEGER)
- `xp_multiplier` (NUMERIC)
- `coins_multiplier` (NUMERIC)

**Ejemplo:**
```typescript
const rewards = await db.query(
  'SELECT * FROM gamification_system.calculate_mission_reward($1, $2, $3, $4)',
  [userId, missionId, 100, 50]
);

// Si tiene boost activo 1.5x:
// { final_xp: 150, final_coins: 75, xp_multiplier: 1.5, coins_multiplier: 1.5 }
```

---

### 12. `cleanup_old_notifications()` (NUEVA)

**Descripcion:** Elimina notificaciones leidas mayores a 30 dias

**Parametros:** Ninguno

**Retorna:** INTEGER (numero de notificaciones eliminadas)

**Uso:** Ejecutar via CRON diariamente

---

## Gamilit Core

### 1. `now_mexico()`

**Descripcion:** Retorna timestamp actual en zona horaria Mexico (America/Mexico_City)

**Retorna:** TIMESTAMPTZ

**Ejemplo:**
```sql
SELECT gamilit.now_mexico();
-- 2025-10-28 14:30:00-06
```

---

### 2. `update_updated_at()`

**Descripcion:** Trigger function para actualizar columna `updated_at`

**Uso:**
```sql
CREATE TRIGGER trg_table_updated_at
    BEFORE UPDATE ON schema.table
    FOR EACH ROW
    EXECUTE FUNCTION gamilit.update_updated_at_column();
```

---

### 3. `initialize_user_stats()`

**Descripcion:** Trigger que inicializa estadisticas de gamificacion al crear perfil

**Crea registros en:**
- `gamification_system.user_stats`
- `gamification_system.user_ranks`
- `gamification_system.comodines_inventory`

**Valores iniciales:**
- ML Coins: 100
- Nivel: 1
- XP: 0
- Rango: MERCENARIO

---

### 4. `audit_profile_changes()`

**Descripcion:** Trigger que audita cambios de rol y status en perfiles

**Registra en:** `audit_logging.audit_logs`

---

### 5. `get_current_user_id()`

**Descripcion:** Obtiene ID del usuario actual desde contexto RLS

**Retorna:** UUID

**Ejemplo:**
```sql
SELECT gamilit.get_current_user_id();
```

---

### 6. `get_current_user_role()`

**Descripcion:** Obtiene rol del usuario actual desde contexto RLS

**Retorna:** TEXT (gamilit_role)

---

### 7. `is_admin()`

**Descripcion:** Valida si el usuario actual es admin_teacher o super_admin

**Retorna:** BOOLEAN

**Ejemplo:**
```sql
SELECT gamilit.is_admin();
```

---

### 8. `is_super_admin()`

**Descripcion:** Valida si el usuario actual es super_admin

**Retorna:** BOOLEAN

---

### 9. `update_user_level()` (NUEVA)

**Descripcion:** Actualiza nivel del usuario basado en XP actual

**Parametros:**
- `p_user_id` (UUID)

**Retorna:** INTEGER (nuevo nivel)

**Ejemplo:**
```typescript
const newLevel = await db.query(
  'SELECT gamilit.update_user_level($1)',
  [userId]
);
```

---

### 10. `check_streak()` (NUEVA)

**Descripcion:** Verifica y actualiza racha diaria del usuario

**Parametros:**
- `p_user_id` (UUID)

**Retorna:** TABLE con:
- `current_streak` (INTEGER)
- `max_streak` (INTEGER)
- `streak_broken` (BOOLEAN)

**Logica:**
- Si ultima actividad fue ayer: streak++
- Si fue hoy: mantener streak
- Si fue hace >1 dia: streak = 1

---

### 11. `get_leaderboard_position()` (NUEVA)

**Descripcion:** Obtiene posicion del usuario en el leaderboard global

**Parametros:**
- `p_user_id` (UUID)

**Retorna:** INTEGER (posicion en ranking)

**Ejemplo:**
```typescript
const position = await db.query(
  'SELECT gamilit.get_leaderboard_position($1)',
  [userId]
);
// Retorna: 42 (posicion en el ranking)
```

---

## Auth Management

### 1. `user_has_permission()`

**Descripcion:** Valida si un usuario tiene un permiso especifico

**Parametros:**
- `p_user_id` (UUID)
- `p_permission` (TEXT)

**Retorna:** BOOLEAN

**Ejemplo:**
```typescript
const hasPermission = await db.query(
  'SELECT auth_management.user_has_permission($1, $2)',
  [userId, 'write:exercises']
);
```

---

### 2. `get_user_role()`

**Descripcion:** Obtiene el rol de un usuario especifico

**Parametros:**
- `p_user_id` (UUID)

**Retorna:** TEXT (gamilit_role)

---

### 3. `assign_role_to_user()`

**Descripcion:** Asigna un rol a un usuario

**Parametros:**
- `p_user_id` (UUID)
- `p_role` (gamilit_role)

**Retorna:** VOID

**Ejemplo:**
```typescript
await db.query(
  'SELECT auth_management.assign_role_to_user($1, $2)',
  [userId, 'admin_teacher']
);
```

---

### 4. `revoke_role_from_user()`

**Descripcion:** Revoca un rol de un usuario

**Parametros:**
- `p_user_id` (UUID)
- `p_role` (gamilit_role)

**Retorna:** VOID

---

## Progress Tracking

### 1. `calculate_module_progress()`

**Descripcion:** Calcula el progreso del usuario en un modulo

**Parametros:**
- `p_user_id` (UUID)
- `p_module_id` (UUID)

**Retorna:** TABLE con:
- `total_exercises` (INTEGER)
- `completed_exercises` (INTEGER)
- `progress_percentage` (NUMERIC)
- `average_score` (NUMERIC)
- `time_spent` (INTERVAL)

---

### 2. `get_user_progress_summary()`

**Descripcion:** Retorna resumen completo del progreso del usuario

**Parametros:**
- `p_user_id` (UUID)

**Retorna:** TABLE con metricas agregadas

---

### 3. `update_user_stats_on_exercise_complete()`

**Descripcion:** Trigger que actualiza stats cuando se completa un ejercicio

**Actualiza:**
- `exercises_completed`
- `total_score`
- `average_score`

---

## Educational Content

### 1. `calculate_learning_path()` (NUEVA)

**Descripcion:** Calcula la ruta de aprendizaje optima para el usuario

**Parametros:**
- `p_user_id` (UUID)

**Retorna:** TABLE con modulos recomendados ordenados

**Logica:**
- Considera modulos completados
- Verifica prerequisites
- Valida rango Maya requerido
- Ordena por dificultad progresiva

---

### 2. `check_mechanic_completion()` (NUEVA)

**Descripcion:** Verifica si el usuario completo todos los ejercicios de una mecanica

**Parametros:**
- `p_user_id` (UUID)
- `p_mechanic_type` (exercise_type)

**Retorna:** BOOLEAN

---

## Social Features

### 1. `get_classroom_analytics()` (NUEVA)

**Descripcion:** Obtiene analytics completas de un aula

**Parametros:**
- `p_classroom_id` (UUID)

**Retorna:** TABLE con:
- `total_students` (INTEGER)
- `active_students` (INTEGER)
- `average_progress` (NUMERIC)
- `average_score` (NUMERIC)
- `total_exercises_completed` (INTEGER)
- `top_performers` (JSONB)

**Ejemplo:**
```typescript
const analytics = await db.query(
  'SELECT * FROM social_features.get_classroom_analytics($1)',
  [classroomId]
);
```

---

## Audit Logging

### 1. `log_audit_event()`

**Descripcion:** Registra un evento de auditoria en el sistema

**Parametros:**
- `p_user_id` (UUID)
- `p_action` (TEXT)
- `p_table_name` (TEXT)
- `p_record_id` (UUID)
- `p_old_values` (JSONB)
- `p_new_values` (JSONB)
- `p_changes` (TEXT)

**Retorna:** VOID

**Ejemplo:**
```typescript
await db.query(
  'SELECT audit_logging.log_audit_event($1, $2, $3, $4, $5, $6, $7)',
  [
    userId,
    'UPDATE',
    'profiles',
    profileId,
    { role: 'student' },
    { role: 'admin_teacher' },
    'Role changed from student to admin_teacher'
  ]
);
```

---

## Resumen por Categoria

### Por Schema

| Schema | Funciones |
|--------|-----------|
| gamification_system | 12 |
| gamilit | 11 |
| auth_management | 4 |
| progress_tracking | 3 |
| educational_content | 2 |
| social_features | 1 |
| audit_logging | 1 |
| **TOTAL** | **25** |

### Por Volatilidad

| Tipo | Funciones |
|------|-----------|
| VOLATILE (modifican datos) | 10 |
| STABLE (solo lectura) | 13 |
| IMMUTABLE | 2 |

---

## Referencias

- [ARQUITECTURA-BACKEND.md](./ARQUITECTURA-BACKEND.md)
- [DATABASE-SCHEMA.md](./DATABASE-SCHEMA.md)
- [RLS-POLICIES-GUIDE.md](./RLS-POLICIES-GUIDE.md)

---

**Documento generado:** 2025-10-28
**PostgreSQL Version:** 14+
**Total Funciones:** 25 (18 nuevas)
