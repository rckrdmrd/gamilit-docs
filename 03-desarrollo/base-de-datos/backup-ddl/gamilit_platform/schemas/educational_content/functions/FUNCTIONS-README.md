# Educational Content - Functions

## Descripción
Funciones del schema `educational_content` para gestionar el contenido educativo y recomendaciones personalizadas en la plataforma Gamilit.

## Lista de Funciones

### 1. calculate_learning_path (NUEVA)
**Archivo:** `01-calculate_learning_path.sql`
**Descripción:** Calcula ruta de aprendizaje personalizada basada en progreso del usuario
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_max_items` (INTEGER, default 5) - Número máximo de items a retornar

**Retorna:** TABLE (item_type, item_id, item_name, difficulty_level, estimated_time_minutes, xp_reward, priority_score)
**Ejemplo:**
```sql
SELECT * FROM educational_content.calculate_learning_path(
    '123e4567-e89b-12d3-a456-426614174000',
    5
);
```
**Dependencias:** `gamification_system.user_stats`, `user_ranks`, `educational_content.modules`, `missions`, `progress_tracking.module_progress`, `mission_progress`

**Características:**
- Analiza módulos y misiones incompletas
- Prioriza según estado de completitud y disponibilidad
- Considera el nivel del usuario
- Retorna mezcla de módulos y misiones ordenados por prioridad

---

### 2. get_recommended_missions (NUEVA)
**Archivo:** `02-get_recommended_missions.sql`
**Descripción:** Obtiene misiones recomendadas basadas en nivel y progreso del usuario
**Parámetros:**
- `p_user_id` (UUID) - ID del usuario
- `p_limit` (INTEGER, default 3) - Número de misiones a retornar

**Retorna:** TABLE (mission_id, mission_title, difficulty_level, xp_reward, ml_coins_reward, estimated_time_minutes, recommendation_reason)
**Ejemplo:**
```sql
SELECT * FROM educational_content.get_recommended_missions(
    '123e4567-e89b-12d3-a456-426614174000',
    3
);
```
**Dependencias:** `gamification_system.user_stats`, `user_ranks`, `educational_content.missions`, `progress_tracking.mission_progress`

**Características:**
- Filtra misiones activas no completadas
- Selecciona misiones cercanas al nivel del usuario (-1 a +2)
- Proporciona razones personalizadas de recomendación:
  - "Perfecto para tu nivel" (nivel = usuario)
  - "Misión fácil - Completa rápido" (nivel < usuario)
  - "Desafío - Mayor recompensa" (nivel > usuario)
- Ordena por proximidad al nivel y recompensas

---

## Resumen
- **Total de funciones:** 2
- **Funciones nuevas:** 2

## Casos de Uso

### Recomendaciones Personalizadas
Usa `get_recommended_missions` para mostrar misiones adaptadas al nivel del usuario en dashboards o home screens.

### Rutas de Aprendizaje
Usa `calculate_learning_path` para crear planes de estudio dinámicos que combinan módulos y misiones según el progreso.

### Integración con UI
Ambas funciones retornan información rica para construir interfaces atractivas:
- Títulos y descripciones
- Recompensas (XP, ML Coins)
- Tiempo estimado
- Nivel de dificultad
- Razones de recomendación

## Notas
- Ambas funciones son STABLE (solo lectura)
- Incluyen permisos para el rol `authenticated`
- Consideran estado de completitud y progreso del usuario
- Filtran automáticamente contenido inactivo
- Evitan recomendar contenido ya completado

## Fecha de Actualización
2025-10-28
