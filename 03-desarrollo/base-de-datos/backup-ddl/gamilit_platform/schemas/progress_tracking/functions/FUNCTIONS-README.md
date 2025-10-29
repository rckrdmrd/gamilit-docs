# Progress Tracking - Functions

## Descripción
Funciones del schema `progress_tracking` para gestionar el seguimiento de progreso de usuarios en la plataforma Gamilit.

## Lista de Funciones

### 1. calculate_module_progress
**Archivo:** `01-calculate_module_progress.sql`
**Descripción:** Calcula el progreso de un módulo para un usuario
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_module_id` (UUID) - ID del módulo

**Retorna:** NUMERIC (porcentaje de progreso)
**Dependencias:** `progress_tracking.module_progress`

---

### 2. get_user_progress_summary
**Archivo:** `02-get_user_progress_summary.sql`
**Descripción:** Obtiene un resumen del progreso general del usuario
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario

**Retorna:** TABLE (resumen de progreso)
**Dependencias:** Múltiples tablas de progreso

---

### 3. update_exercise_submissions_updated_at
**Archivo:** `03-update_exercise_submissions_updated_at.sql`
**Descripción:** Trigger para actualizar updated_at en exercise_submissions

---

### 4. check_mechanic_completion (NUEVA)
**Archivo:** `04-check_mechanic_completion.sql`
**Descripción:** Verifica el estado de completitud de una mecánica para un usuario
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_mechanic_id` (UUID) - ID de la mecánica

**Retorna:** TABLE (is_completed, completion_percentage, exercises_completed, exercises_total, xp_earned, completed_at)
**Ejemplo:**
```sql
SELECT * FROM progress_tracking.check_mechanic_completion(
    '123e4567-e89b-12d3-a456-426614174000',
    'mechanic-uuid'
);
```
**Dependencias:** `progress_tracking.mechanic_progress`, `educational_content.mechanics`

---

### 5. get_classroom_analytics (NUEVA)
**Archivo:** `05-get_classroom_analytics.sql`
**Descripción:** Obtiene estadísticas y analytics completos de un classroom con rango de fechas
**Parámetros:**
- `p_classroom_id` (UUID) - ID del classroom
- `p_date_from` (TIMESTAMPTZ, default: 30 días atrás) - Fecha inicio
- `p_date_to` (TIMESTAMPTZ, default: ahora) - Fecha fin

**Retorna:** TABLE (total_students, active_students, avg_completion_rate, total_missions_completed, total_xp_earned, avg_current_streak, top_performer_id, top_performer_name, top_performer_xp)
**Ejemplo:**
```sql
SELECT * FROM progress_tracking.get_classroom_analytics(
    'classroom-uuid',
    NOW() - INTERVAL '30 days',
    NOW()
);
```
**Dependencias:** `social_features.classroom_members`, `gamification_system.user_stats`, `progress_tracking.module_progress`, `auth.profiles`

---

### 6. grant_mission_completion_rewards (NUEVA)
**Archivo:** `06-grant_mission_completion_rewards.sql`
**Descripción:** Otorga todas las recompensas y procesa logros al completar una misión
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_mission_id` (UUID) - ID de la misión completada

**Retorna:** TABLE (xp_granted, coins_granted, achievements_unlocked, level_ups)
**Ejemplo:**
```sql
SELECT * FROM progress_tracking.grant_mission_completion_rewards(
    '123e4567-e89b-12d3-a456-426614174000',
    'mission-uuid'
);
```
**Dependencias:** `educational_content.missions`, `gamification_system.calculate_mission_reward`, `user_stats`, `ml_coins_transactions`, `update_user_level`, `check_and_grant_achievements`

---

## Resumen
- **Total de funciones:** 6
- **Funciones nuevas (4-6):** 3
- **Funciones existentes (1-3):** 3

## Notas
- Las funciones nuevas integran múltiples sistemas (gamificación, educación, social)
- `get_classroom_analytics` es útil para dashboards de profesores
- `grant_mission_completion_rewards` es la función central para recompensar misiones completadas
- Todas las funciones nuevas incluyen permisos para el rol `authenticated`

## Fecha de Actualización
2025-10-28
