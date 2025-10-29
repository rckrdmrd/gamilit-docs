# Índice de Funciones y Procedimientos - Gamilit Platform

**Base de Datos:** gamilit_platform
**Fecha de Extracción:** 2025-10-28
**Total de Funciones:** 45 (27 existentes + 18 nuevas)

---

## Gamification System (20 funciones - 8 existentes + 12 nuevas)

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

### Sistema de Boosts (3 funciones nuevas)

#### 9. cleanup_expired_boosts
- **Archivo:** `gamification_system/functions/13-cleanup_expired_boosts.sql`
- **Propósito:** Limpia boosts expirados marcándolos como inactivos
- **Parámetros:** Ninguno
- **Retorna:** TABLE (cleaned_count, execution_time_ms)
- **Uso:** Tarea programada para mantenimiento

#### 10. get_active_boosts
- **Archivo:** `gamification_system/functions/14-get_active_boosts.sql`
- **Propósito:** Obtiene boosts activos del usuario con tiempo restante
- **Parámetros:** `p_user_id` (uuid)
- **Retorna:** TABLE (boost_id, boost_type, multiplier, source, activated_at, expires_at, time_remaining)
- **Características:** Solo retorna boosts no expirados

#### 11. apply_xp_boost
- **Archivo:** `gamification_system/functions/15-apply_xp_boost.sql`
- **Propósito:** Calcula XP con boosts aplicados (sin modificar DB)
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_base_xp` (integer)
- **Retorna:** TABLE (base_xp, total_multiplier, boosted_xp, active_boosts_count)
- **Tipo:** STABLE (solo lectura)

### Sistema de Achievements (1 función nueva)

#### 12. check_and_grant_achievements
- **Archivo:** `gamification_system/functions/16-check_and_grant_achievements.sql`
- **Propósito:** Verifica y otorga achievements automáticamente
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_event_type` (varchar) - MISSIONS_COMPLETED, TOTAL_XP, STREAK_DAYS, etc
  - `p_event_value` (integer, default 1)
- **Retorna:** TABLE (achievement_id, achievement_name, xp_granted, coins_granted)
- **Características:**
  - Detecta automáticamente condiciones cumplidas
  - Otorga recompensas (XP y ML Coins)
  - Registra transacciones

### Progreso y Rangos (1 función nueva)

#### 13. get_user_rank_progress
- **Archivo:** `gamification_system/functions/17-get_user_rank_progress.sql`
- **Propósito:** Calcula progreso hacia el siguiente rango Maya
- **Parámetros:** `p_user_id` (uuid)
- **Retorna:** TABLE (current_rank, current_xp, next_rank, next_rank_xp, xp_needed, progress_percentage, missions_completed, missions_required)
- **Tipo:** STABLE

### Cálculo de Recompensas (1 función nueva)

#### 14. calculate_mission_reward
- **Archivo:** `gamification_system/functions/18-calculate_mission_reward.sql`
- **Propósito:** Calcula recompensas con todos los multiplicadores activos
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_mission_id` (uuid)
  - `p_base_xp` (integer)
  - `p_base_coins` (integer)
- **Retorna:** TABLE (base_xp, base_coins, xp_multiplier, coins_multiplier, final_xp, final_coins, bonus_applied)
- **Tipo:** STABLE
- **Características:** Aplica boosts de XP y Coins

### Gestión de Inventario (1 función nueva)

#### 15. validate_inventory_action
- **Archivo:** `gamification_system/functions/19-validate_inventory_action.sql`
- **Propósito:** Valida acciones de inventario antes de ejecutar
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_item_id` (uuid)
  - `p_action` (varchar) - USE, PURCHASE, GIFT_SENT
  - `p_quantity` (integer, default 1)
- **Retorna:** TABLE (is_valid, error_code, error_message, current_quantity)
- **Tipo:** STABLE

### Niveles y Experiencia (2 funciones nuevas)

#### 16. update_user_level
- **Archivo:** `gamification_system/functions/20-update_user_level.sql`
- **Propósito:** Actualiza nivel del usuario basado en XP y otorga recompensas
- **Parámetros:** `p_user_id` (uuid)
- **Retorna:** TABLE (old_level, new_level, level_up, reward_coins)
- **Características:**
  - Fórmula: 1 nivel cada 1000 XP
  - Recompensa: 100 ML Coins por nivel

#### 17. check_streak
- **Archivo:** `gamification_system/functions/21-check_streak.sql`
- **Propósito:** Verifica y actualiza racha de días consecutivos
- **Parámetros:** `p_user_id` (uuid)
- **Retorna:** TABLE (current_streak, longest_streak, streak_maintained, bonus_xp)
- **Características:**
  - Bonus XP: 10 XP por día de racha
  - Detecta rachas rotas

### Recompensas y Economía (2 funciones nuevas)

#### 18. process_daily_rewards
- **Archivo:** `gamification_system/functions/22-process_daily_rewards.sql`
- **Propósito:** Procesa recompensas diarias para usuarios activos
- **Parámetros:** Ninguno
- **Retorna:** TABLE (user_id, streak_bonus, activity_bonus, total_rewarded)
- **Características:**
  - Streak bonus: 10 ML Coins por día de racha
  - Activity bonus: 50 ML Coins base

#### 19. get_user_inventory_summary
- **Archivo:** `gamification_system/functions/23-get_user_inventory_summary.sql`
- **Propósito:** Obtiene resumen completo del inventario del usuario
- **Parámetros:** `p_user_id` (uuid)
- **Retorna:** TABLE (total_items, total_value_coins, items_by_category JSONB, consumables_count, cosmetics_count, boosts_count, recent_acquisitions JSONB)
- **Tipo:** STABLE

### Leaderboards (1 función nueva)

#### 20. get_leaderboard_position
- **Archivo:** `gamification_system/functions/24-get_leaderboard_position.sql`
- **Propósito:** Obtiene posición del usuario en leaderboard
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_leaderboard_type` (varchar, default 'XP') - XP o MISSIONS
  - `p_scope` (varchar, default 'GLOBAL')
- **Retorna:** TABLE (user_position, total_participants, user_score, top_score, percentile)
- **Tipo:** STABLE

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

## Progress Tracking (6 funciones - 3 existentes + 3 nuevas)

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

#### 4. check_mechanic_completion (NUEVA)
- **Archivo:** `progress_tracking/functions/04-check_mechanic_completion.sql`
- **Propósito:** Verifica estado de completitud de una mecánica
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_mechanic_id` (uuid)
- **Retorna:** TABLE (is_completed, completion_percentage, exercises_completed, exercises_total, xp_earned, completed_at)
- **Tipo:** STABLE
- **Características:** Retorna valores por defecto si no existe progreso

#### 5. get_classroom_analytics (NUEVA)
- **Archivo:** `progress_tracking/functions/05-get_classroom_analytics.sql`
- **Propósito:** Obtiene analytics completos de un classroom
- **Parámetros:**
  - `p_classroom_id` (uuid)
  - `p_date_from` (timestamptz, default: 30 días atrás)
  - `p_date_to` (timestamptz, default: ahora)
- **Retorna:** TABLE (total_students, active_students, avg_completion_rate, total_missions_completed, total_xp_earned, avg_current_streak, top_performer_id, top_performer_name, top_performer_xp)
- **Tipo:** STABLE
- **Uso:** Dashboards de profesores y administradores

#### 6. grant_mission_completion_rewards (NUEVA)
- **Archivo:** `progress_tracking/functions/06-grant_mission_completion_rewards.sql`
- **Propósito:** Otorga todas las recompensas al completar una misión
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_mission_id` (uuid)
- **Retorna:** TABLE (xp_granted, coins_granted, achievements_unlocked, level_ups)
- **Características:**
  - Aplica boosts automáticamente
  - Verifica y otorga achievements
  - Actualiza nivel del usuario
  - Registra todas las transacciones

---

## Educational Content (2 funciones nuevas)

#### 1. calculate_learning_path (NUEVA)
- **Archivo:** `educational_content/functions/01-calculate_learning_path.sql`
- **Propósito:** Calcula ruta de aprendizaje personalizada
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_max_items` (integer, default 5)
- **Retorna:** TABLE (item_type, item_id, item_name, difficulty_level, estimated_time_minutes, xp_reward, priority_score)
- **Tipo:** STABLE
- **Características:**
  - Combina módulos y misiones
  - Prioriza según progreso y disponibilidad
  - Considera nivel del usuario

#### 2. get_recommended_missions (NUEVA)
- **Archivo:** `educational_content/functions/02-get_recommended_missions.sql`
- **Propósito:** Obtiene misiones recomendadas según nivel
- **Parámetros:**
  - `p_user_id` (uuid)
  - `p_limit` (integer, default 3)
- **Retorna:** TABLE (mission_id, mission_title, difficulty_level, xp_reward, ml_coins_reward, estimated_time_minutes, recommendation_reason)
- **Tipo:** STABLE
- **Características:**
  - Filtra por rango de dificultad (-1 a +2 del nivel)
  - Proporciona razones personalizadas
  - Ordena por proximidad al nivel

---

## Social Features (1 función nueva)

#### 1. cleanup_old_notifications (NUEVA)
- **Archivo:** `social_features/functions/01-cleanup_old_notifications.sql`
- **Propósito:** Limpia notificaciones leídas antiguas
- **Parámetros:** `p_days_to_keep` (integer, default 30)
- **Retorna:** TABLE (deleted_count, oldest_kept_date)
- **Características:**
  - Solo elimina notificaciones leídas
  - Mantiene notificaciones no leídas
  - Útil para mantenimiento programado

---

## Resumen por Categoría

### Gamificación y Recompensas (18 funciones - 6 existentes + 12 nuevas)
**Existentes:**
- award_ml_coins
- spend_ml_coins
- calculate_level_from_xp
- calculate_xp_for_next_level
- get_user_rank_requirements
- recalculate_level_on_xp_change

**Nuevas:**
- cleanup_expired_boosts
- get_active_boosts
- apply_xp_boost
- check_and_grant_achievements
- get_user_rank_progress
- calculate_mission_reward
- validate_inventory_action
- update_user_level
- check_streak
- process_daily_rewards
- get_user_inventory_summary
- get_leaderboard_position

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

### Progreso del Usuario (7 funciones - 3 existentes + 4 nuevas)
**Existentes:**
- calculate_module_progress
- get_user_progress_summary
- update_user_stats_on_exercise_complete

**Nuevas:**
- check_mechanic_completion
- get_classroom_analytics
- grant_mission_completion_rewards
- calculate_learning_path (educational_content)

### Contenido Educativo (2 funciones nuevas)
- calculate_learning_path
- get_recommended_missions

### Características Sociales (1 función nueva)
- cleanup_old_notifications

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

## Nuevas Funcionalidades Integradas (2025-10-28)

### Sistema de Boosts
- Gestión automática de multiplicadores temporales de XP y Coins
- Limpieza programada de boosts expirados
- Aplicación automática en cálculo de recompensas

### Sistema de Achievements
- Detección automática de condiciones cumplidas
- Otorgamiento de logros con recompensas integradas
- Soporte para múltiples tipos de eventos

### Sistema de Streaks
- Racha de días consecutivos con bonus XP
- Detección automática de rachas rotas
- Recompensas diarias programadas

### Sistema de Niveles Mejorado
- Actualización automática basada en XP
- Recompensas por subir de nivel
- Cálculo de progreso hacia siguiente rango Maya

### Sistema de Inventario
- Validación de acciones de inventario
- Resumen completo con categorías
- Tracking de adquisiciones recientes

### Sistema de Leaderboards
- Posicionamiento en rankings globales
- Soporte para múltiples tipos (XP, Misiones)
- Cálculo de percentiles

### Recomendaciones Personalizadas
- Rutas de aprendizaje adaptativas
- Misiones recomendadas según nivel
- Priorización inteligente de contenido

### Analytics de Classroom
- Métricas completas por classroom
- Identificación de top performers
- Tasas de completitud y actividad

### Sistema de Recompensas Integrado
- Otorgamiento automático con boosts
- Verificación de achievements
- Actualización de niveles
- Registro completo de transacciones

---

**Generado por:** Claude Code
**Última actualización:** 2025-10-28
**Funciones integradas:** 18 nuevas funciones PL/pgSQL
