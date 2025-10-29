# Índice de Funciones y Procedimientos - Gamilit Platform

**Última actualización:** Oct 2025

**Base de Datos:** gamilit_platform
**Fecha de Extracción:** 2025-10-27
**Total de Funciones:** 27

---

## Gamification System (8 funciones)

### Gestión de ML Coins

#### 1. award_ml_coins
- **Archivo:** `gamification_system/functions/01-award_ml_coins.sql`
- **Propósito:** Otorga ML Coins al usuario aplicando multiplicador de rango Maya
- **Parámetros:**
  - `p_user_id` (uuid) - ID del usuario
  - `p_amount` (integer) - Cantidad base de ML Coins
  - `p_transaction_type` (text) - Tipo de transacción
  - `p_description` (text) - Descripción
  - `p_reference_id` (uuid) - ID de referencia
  - `p_reference_type` (text) - Tipo de referencia
- **Retorna:** uuid (ID de la transacción)
- **Características:**
  - Aplica multiplicadores por rango: nacom (1.0x), batab (1.25x), holcatte (1.5x), guerrero (1.75x), mercenario (2.0x)
  - Registra metadata de la transacción
  - Actualiza balance y totales acumulados

#### 2. spend_ml_coins
- **Archivo:** `gamification_system/functions/05-spend_ml_coins.sql`
- **Propósito:** Gasta ML Coins del usuario
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_amount` (integer)
  - `p_transaction_type` (text)
  - `p_description` (text)
  - `p_reference_id` (uuid)
  - `p_reference_type` (text)
- **Retorna:** uuid (ID de la transacción)

### Cálculos de Gamificación

#### 3. calculate_level_from_xp
- **Archivo:** `gamification_system/functions/02-calculate_level_from_xp.sql`
- **Propósito:** Calcula el nivel del usuario basado en XP total
- **Parámetros:** `p_xp` (integer)
- **Retorna:** integer
- **Fórmula:** `FLOOR(SQRT(xp / 100)) + 1`

#### 4. calculate_xp_for_next_level
- **Archivo:** `gamification_system/functions/03-calculate_xp_for_next_level.sql`
- **Propósito:** Calcula XP necesaria para alcanzar el siguiente nivel
- **Parámetros:** `p_current_level` (integer)
- **Retorna:** integer

#### 5. get_user_rank_requirements
- **Archivo:** `gamification_system/functions/04-get_user_rank_requirements.sql`
- **Propósito:** Obtiene requisitos para el siguiente rango Maya
- **Parámetros:** `p_current_rank` (rango_maya)
- **Retorna:** TABLE (next_rank, modules_required, xp_required, ml_coins_bonus)

### Triggers de Actualización

#### 6. update_missions_updated_at
- **Archivo:** `gamification_system/functions/06-update_missions_updated_at.sql`
- **Propósito:** Trigger para actualizar timestamp de misiones

#### 7. update_notifications_updated_at
- **Archivo:** `gamification_system/functions/07-update_notifications_updated_at.sql`
- **Propósito:** Trigger para actualizar timestamp de notificaciones

#### 8. recalculate_level_on_xp_change
- **Archivo:** `gamification_system/functions/08-recalculate_level_on_xp_change.sql`
- **Propósito:** Trigger que recalcula el nivel cuando cambia el XP
- **Retorna:** trigger

---

## Gamilit Schema (11 funciones)

### Auditoría

#### 1. audit_profile_changes
- **Archivo:** `gamilit/functions/01-audit_profile_changes.sql`
- **Propósito:** Audita cambios importantes en perfiles de usuario
- **Retorna:** trigger
- **Audita:**
  - Cambios de rol
  - Cambios de status
  - Registra en audit_logging.audit_logs

### Seguridad y Autenticación

#### 2. get_current_user_id
- **Archivo:** `gamilit/functions/02-get_current_user_id.sql`
- **Propósito:** Obtiene ID del usuario actual desde JWT
- **Retorna:** uuid

#### 3. get_current_user_role
- **Archivo:** `gamilit/functions/03-get_current_user_role.sql`
- **Propósito:** Obtiene rol del usuario actual
- **Retorna:** text

#### 4. is_admin
- **Archivo:** `gamilit/functions/05-is_admin.sql`
- **Propósito:** Valida si el usuario actual es administrador
- **Retorna:** boolean

#### 5. is_super_admin
- **Archivo:** `gamilit/functions/06-is_super_admin.sql`
- **Propósito:** Valida si el usuario actual es super administrador
- **Retorna:** boolean

### Inicialización y Gestión de Usuario

#### 6. initialize_user_stats
- **Archivo:** `gamilit/functions/04-initialize_user_stats.sql`
- **Propósito:** Inicializa estadísticas de gamificación para nuevo usuario
- **Retorna:** trigger

#### 7. update_user_stats_on_exercise_complete
- **Archivo:** `gamilit/functions/10-update_user_stats_on_exercise_complete.sql`
- **Propósito:** Actualiza estadísticas cuando se completa un ejercicio
- **Retorna:** trigger

### Utilidades

#### 8. now_mexico
- **Archivo:** `gamilit/functions/06-now_mexico.sql`
- **Propósito:** Retorna timestamp actual en zona horaria de México
- **Retorna:** timestamp with time zone

#### 9. update_classroom_member_count
- **Archivo:** `gamilit/functions/07-update_classroom_member_count.sql`
- **Propósito:** Actualiza contador de miembros en classroom
- **Retorna:** trigger

### Triggers Genéricos

#### 10. update_updated_at
- **Archivo:** `gamilit/functions/08-update_updated_at.sql`
- **Propósito:** Trigger genérico para actualizar updated_at
- **Retorna:** trigger

#### 11. update_updated_at_column
- **Archivo:** `gamilit/functions/09-update_updated_at_column.sql`
- **Propósito:** Actualiza columna updated_at usando now_mexico()
- **Retorna:** trigger

---

## Audit Logging (1 función)

#### 1. log_audit_event
- **Archivo:** `audit_logging/functions/01-log_audit_event.sql`
- **Propósito:** Registra eventos de auditoría en el sistema
- **Parámetros:**
  - `p_user_id` (uuid) - ID del usuario que realiza la acción
  - `p_action` (text) - Tipo de acción realizada
  - `p_table_name` (text) - Tabla afectada
  - `p_record_id` (uuid) - ID del registro afectado
  - `p_old_values` (jsonb) - Valores anteriores
  - `p_new_values` (jsonb) - Valores nuevos
  - `p_changes` (text) - Descripción de cambios
- **Retorna:** void

---

## Auth Management (4 funciones)

### Gestión de Permisos

#### 1. user_has_permission
- **Archivo:** `auth_management/functions/06-user_has_permission.sql`
- **Propósito:** Valida si un usuario tiene un permiso específico
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_permission` (text)
- **Retorna:** boolean

#### 2. get_user_role
- **Archivo:** `auth_management/functions/07-get_user_role.sql`
- **Propósito:** Obtiene el rol de un usuario específico
- **Parámetros:** `p_user_id` (uuid)
- **Retorna:** text

### Gestión de Roles

#### 3. assign_role_to_user
- **Archivo:** `auth_management/functions/08-assign_role_to_user.sql`
- **Propósito:** Asigna un rol a un usuario
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_role` (text)
- **Retorna:** void

#### 4. revoke_role_from_user
- **Archivo:** `auth_management/functions/09-revoke_role_from_user.sql`
- **Propósito:** Revoca un rol de un usuario
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_role` (text)
- **Retorna:** void

---

## Progress Tracking (3 funciones)

#### 1. calculate_module_progress
- **Archivo:** `progress_tracking/functions/01-calculate_module_progress.sql`
- **Propósito:** Calcula el progreso del usuario en un módulo específico
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_module_id` (uuid)
- **Retorna:** record (con detalles de progreso)

#### 2. get_user_progress_summary
- **Archivo:** `progress_tracking/functions/02-get_user_progress_summary.sql`
- **Propósito:** Retorna resumen completo del progreso del usuario
- **Parámetros:** `p_user_id` (uuid)
- **Retorna:** TABLE con métricas agregadas:
  - total_modules
  - completed_modules
  - in_progress_modules
  - total_exercises_attempted
  - total_exercises_completed
  - average_score
  - total_time_spent_hours

#### 3. update_exercise_submissions_updated_at
- **Archivo:** `progress_tracking/functions/03-update_exercise_submissions_updated_at.sql`
- **Propósito:** Trigger para actualizar timestamp de submissions
- **Retorna:** trigger

---

## Resumen por Categoría

### Gamificación y Recompensas (6 funciones)
- award_ml_coins
- spend_ml_coins
- calculate_level_from_xp
- calculate_xp_for_next_level
- get_user_rank_requirements
- recalculate_level_on_xp_change

### Auditoría y Seguridad (6 funciones)
- audit_profile_changes
- get_current_user_id
- get_current_user_role
- is_admin
- is_super_admin
- log_audit_event

### Gestión de Autenticación y Permisos (4 funciones)
- user_has_permission
- get_user_role
- assign_role_to_user
- revoke_role_from_user

### Progreso del Usuario (3 funciones)
- calculate_module_progress
- get_user_progress_summary
- update_user_stats_on_exercise_complete

### Utilidades y Triggers (8 funciones)
- now_mexico
- initialize_user_stats
- update_classroom_member_count
- update_updated_at
- update_updated_at_column
- update_missions_updated_at
- update_notifications_updated_at
- update_exercise_submissions_updated_at

---

## Distribución por Schema

| Schema               | Funciones |
|---------------------|-----------|
| gamification_system | 8         |
| gamilit             | 11        |
| audit_logging       | 1         |
| auth_management     | 4         |
| progress_tracking   | 3         |
| **TOTAL**           | **27**    |

---

## Notas Técnicas

### Rangos Maya y Multiplicadores
- **nacom**: 1.00x (base)
- **batab**: 1.25x
- **holcatte**: 1.50x
- **guerrero**: 1.75x
- **mercenario**: 2.00x

### Sistema de Niveles
- Fórmula XP → Nivel: `FLOOR(SQRT(xp / 100)) + 1`
- Sistema de progresión cuadrática

### Requisitos de Ascenso de Rango
| Rango Actual | Siguiente | Módulos | XP    | Bonus ML Coins |
|--------------|-----------|---------|-------|----------------|
| nacom        | batab     | 1       | 500   | 100            |
| batab        | holcatte  | 2       | 1500  | 250            |
| holcatte     | guerrero  | 3       | 3000  | 500            |
| guerrero     | mercenario| 5       | 5000  | 1000           |

---

## Notas Importantes

### Funciones Deprecadas
- No existen funciones de verificación de email. El sistema usa autenticación SSO donde `email_verified` se establece automáticamente en `true` para todos los nuevos usuarios.

### Schemas Presentes
Este índice cubre las funciones de los siguientes schemas de la base de datos:
1. gamification_system (8 funciones)
2. gamilit (11 funciones)
3. audit_logging (1 función)
4. auth_management (4 funciones)
5. progress_tracking (3 funciones)

**Nota:** Los schemas restantes del sistema (educational_content, social_features, content_management, system_configuration, auth) no contienen funciones personalizadas en la implementación actual. Total de schemas en la base de datos: 10.

---

**Generado por:** Claude Code
**Última actualización:** Oct 2025
