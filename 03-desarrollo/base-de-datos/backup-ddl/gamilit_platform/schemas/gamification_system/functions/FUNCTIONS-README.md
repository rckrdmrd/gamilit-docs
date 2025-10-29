# Gamification System - Functions

## Descripción
Funciones del schema `gamification_system` para gestionar la gamificación de la plataforma Gamilit.

## Lista de Funciones

### 1. award_ml_coins
**Archivo:** `01-award_ml_coins.sql`
**Descripción:** Otorga ML Coins al usuario aplicando multiplicador de rango basado en current_rank y registra la transacción
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_amount` (INTEGER) - Cantidad base de ML Coins
- `p_transaction_type` (TEXT) - Tipo de transacción
- `p_description` (TEXT) - Descripción de la transacción
- `p_reference_id` (UUID, opcional) - ID de referencia
- `p_reference_type` (TEXT, opcional) - Tipo de referencia

**Retorna:** UUID (ID de la transacción)
**Ejemplo:**
```sql
SELECT gamification_system.award_ml_coins(
    '123e4567-e89b-12d3-a456-426614174000',
    100,
    'MISSION_COMPLETION',
    'Misión completada',
    'mission-uuid',
    'MISSION'
);
```

---

### 2. calculate_level_from_xp
**Archivo:** `02-calculate_level_from_xp.sql`
**Descripción:** Calcula el nivel basado en XP total
**Parámetros:**
- `p_total_xp` (BIGINT) - Total de XP

**Retorna:** INTEGER (nivel calculado)

---

### 3. calculate_xp_for_next_level
**Archivo:** `03-calculate_xp_for_next_level.sql`
**Descripción:** Calcula XP necesario para el siguiente nivel
**Parámetros:**
- `p_current_level` (INTEGER) - Nivel actual

**Retorna:** INTEGER (XP necesario)

---

### 4. get_user_rank_requirements
**Archivo:** `04-get_user_rank_requirements.sql`
**Descripción:** Obtiene los requisitos del rango Maya del usuario
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario

**Retorna:** TABLE (rank information)

---

### 5. spend_ml_coins
**Archivo:** `05-spend_ml_coins.sql`
**Descripción:** Gasta ML Coins del usuario y registra la transacción
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_amount` (INTEGER) - Cantidad a gastar
- `p_transaction_type` (TEXT) - Tipo de transacción
- `p_description` (TEXT) - Descripción

**Retorna:** UUID (ID de la transacción)

---

### 6. update_missions_updated_at
**Archivo:** `06-update_missions_updated_at.sql`
**Descripción:** Trigger para actualizar updated_at en missions

---

### 7. update_notifications_updated_at
**Archivo:** `07-update_notifications_updated_at.sql`
**Descripción:** Trigger para actualizar updated_at en notifications

---

### 8. recalculate_level_on_xp_change
**Archivo:** `08-recalculate_level_on_xp_change.sql`
**Descripción:** Trigger para recalcular nivel cuando cambia XP

---

### 9-12. (Funciones existentes previas)

---

### 13. cleanup_expired_boosts (NUEVA)
**Archivo:** `13-cleanup_expired_boosts.sql`
**Descripción:** Limpia boosts expirados marcándolos como inactivos en la tabla active_boosts
**Parámetros:** Ninguno
**Retorna:** TABLE (cleaned_count INTEGER, execution_time_ms INTEGER)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.cleanup_expired_boosts();
```
**Dependencias:** `gamification_system.active_boosts`

---

### 14. get_active_boosts (NUEVA)
**Archivo:** `14-get_active_boosts.sql`
**Descripción:** Obtiene los boosts activos de un usuario con tiempo restante hasta expiración
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario

**Retorna:** TABLE (boost_id, boost_type, multiplier, source, activated_at, expires_at, time_remaining)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.get_active_boosts('123e4567-e89b-12d3-a456-426614174000');
```
**Dependencias:** `gamification_system.active_boosts`

---

### 15. apply_xp_boost (NUEVA)
**Archivo:** `15-apply_xp_boost.sql`
**Descripción:** Calcula XP con multiplicadores de boost aplicados, sin modificar la base de datos
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_base_xp` (INTEGER) - XP base a multiplicar

**Retorna:** TABLE (base_xp, total_multiplier, boosted_xp, active_boosts_count)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.apply_xp_boost('123e4567-e89b-12d3-a456-426614174000', 100);
```
**Dependencias:** `gamification_system.active_boosts`

---

### 16. check_and_grant_achievements (NUEVA)
**Archivo:** `16-check_and_grant_achievements.sql`
**Descripción:** Verifica y otorga achievements automáticamente basados en eventos del usuario
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_event_type` (VARCHAR) - Tipo de evento (MISSIONS_COMPLETED, TOTAL_XP, STREAK_DAYS, etc)
- `p_event_value` (INTEGER, default 1) - Valor del evento

**Retorna:** TABLE (achievement_id, achievement_name, xp_granted, coins_granted)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.check_and_grant_achievements(
    '123e4567-e89b-12d3-a456-426614174000',
    'MISSIONS_COMPLETED',
    1
);
```
**Dependencias:** `achievements`, `user_achievements`, `user_stats`, `ml_coins_transactions`

---

### 17. get_user_rank_progress (NUEVA)
**Archivo:** `17-get_user_rank_progress.sql`
**Descripción:** Calcula el progreso del usuario hacia el siguiente rango Maya
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario

**Retorna:** TABLE (current_rank, current_xp, next_rank, next_rank_xp, xp_needed, progress_percentage, missions_completed, missions_required)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.get_user_rank_progress('123e4567-e89b-12d3-a456-426614174000');
```
**Dependencias:** `user_stats`, `user_ranks`, `maya_ranks`

---

### 18. calculate_mission_reward (NUEVA)
**Archivo:** `18-calculate_mission_reward.sql`
**Descripción:** Calcula recompensas de misión con todos los multiplicadores activos (XP y Coins)
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_mission_id` (UUID) - ID de la misión
- `p_base_xp` (INTEGER) - XP base de la misión
- `p_base_coins` (INTEGER) - ML Coins base de la misión

**Retorna:** TABLE (base_xp, base_coins, xp_multiplier, coins_multiplier, final_xp, final_coins, bonus_applied)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.calculate_mission_reward(
    '123e4567-e89b-12d3-a456-426614174000',
    'mission-uuid',
    100,
    50
);
```
**Dependencias:** `active_boosts`

---

### 19. validate_inventory_action (NUEVA)
**Archivo:** `19-validate_inventory_action.sql`
**Descripción:** Valida si una acción de inventario puede ejecutarse (USE, PURCHASE, GIFT_SENT)
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_item_id` (UUID) - ID del item
- `p_action` (VARCHAR) - Tipo de acción (USE, PURCHASE, GIFT_SENT)
- `p_quantity` (INTEGER, default 1) - Cantidad de items

**Retorna:** TABLE (is_valid, error_code, error_message, current_quantity)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.validate_inventory_action(
    '123e4567-e89b-12d3-a456-426614174000',
    'item-uuid',
    'USE',
    1
);
```
**Dependencias:** `store_items`, `user_inventory`

---

### 20. update_user_level (NUEVA)
**Archivo:** `20-update_user_level.sql`
**Descripción:** Actualiza el nivel del usuario basado en XP total y otorga recompensas por subir de nivel
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario

**Retorna:** TABLE (old_level, new_level, level_up, reward_coins)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.update_user_level('123e4567-e89b-12d3-a456-426614174000');
```
**Dependencias:** `user_stats`, `ml_coins_transactions`

---

### 21. check_streak (NUEVA)
**Archivo:** `21-check_streak.sql`
**Descripción:** Verifica y actualiza la racha de días consecutivos del usuario con bonus XP
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario

**Retorna:** TABLE (current_streak, longest_streak, streak_maintained, bonus_xp)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.check_streak('123e4567-e89b-12d3-a456-426614174000');
```
**Dependencias:** `user_stats`

---

### 22. process_daily_rewards (NUEVA)
**Archivo:** `22-process_daily_rewards.sql`
**Descripción:** Procesa y otorga recompensas diarias a usuarios activos basado en racha y actividad
**Parámetros:** Ninguno
**Retorna:** TABLE (user_id, streak_bonus, activity_bonus, total_rewarded)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.process_daily_rewards();
```
**Dependencias:** `user_stats`

---

### 23. get_user_inventory_summary (NUEVA)
**Archivo:** `23-get_user_inventory_summary.sql`
**Descripción:** Obtiene resumen completo del inventario del usuario con estadísticas y adquisiciones recientes
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario

**Retorna:** TABLE (total_items, total_value_coins, items_by_category, consumables_count, cosmetics_count, boosts_count, recent_acquisitions)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.get_user_inventory_summary('123e4567-e89b-12d3-a456-426614174000');
```
**Dependencias:** `user_inventory`, `store_items`

---

### 24. get_leaderboard_position (NUEVA)
**Archivo:** `24-get_leaderboard_position.sql`
**Descripción:** Obtiene la posición del usuario en el leaderboard especificado (XP o MISSIONS)
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_leaderboard_type` (VARCHAR, default 'XP') - Tipo de leaderboard (XP, MISSIONS)
- `p_scope` (VARCHAR, default 'GLOBAL') - Alcance del leaderboard (GLOBAL, CLASSROOM)

**Retorna:** TABLE (user_position, total_participants, user_score, top_score, percentile)
**Ejemplo:**
```sql
SELECT * FROM gamification_system.get_leaderboard_position(
    '123e4567-e89b-12d3-a456-426614174000',
    'XP',
    'GLOBAL'
);
```
**Dependencias:** `user_stats`

---

## Resumen
- **Total de funciones:** 24
- **Funciones nuevas (13-24):** 12
- **Funciones existentes (1-12):** 12

## Notas
- Todas las funciones nuevas incluyen permisos para el rol `authenticated`
- Las funciones marcadas como STABLE no modifican la base de datos
- Las funciones de procesamiento (cleanup, process_daily_rewards) deben ejecutarse mediante tareas programadas
- Los boosts y multiplicadores se aplican automáticamente en las funciones de recompensa

## Fecha de Actualización
2025-10-28
