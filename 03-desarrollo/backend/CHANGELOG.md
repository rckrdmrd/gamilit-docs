# Changelog - Backend & Database

**Plataforma:** GAMILIT Platform
**Ultima actualizacion:** 2025-10-28

---

## [2025-10-28] - Expansion del Sistema de Gamificacion

### Agregado

#### Tablas Nuevas (5)
- `gamification_system.achievement_categories` - Categorias para organizar logros
- `gamification_system.active_boosts` (propuesta) - Boosts temporales de XP/Coins
- `gamification_system.inventory_transactions` (propuesta) - Historial de items
- `auth_management.user_preferences` (propuesta) - Preferencias personalizadas
- `gamification_system.scheduled_missions` (propuesta) - Misiones programadas por teachers

#### Funciones PL/pgSQL (18 nuevas)
**Gamificacion:**
- `check_and_grant_achievements()` - Evaluar y otorgar logros automaticamente
- `get_user_rank_progress()` - Progreso hacia siguiente rango Maya
- `apply_xp_boost()` - Aplicar boost temporal de XP
- `get_active_boosts()` - Obtener boosts activos
- `cleanup_expired_boosts()` - Limpiar boosts expirados
- `calculate_mission_reward()` - Calcular recompensas con multiplicadores
- `cleanup_old_notifications()` - Limpiar notificaciones antiguas

**Core:**
- `update_user_level()` - Actualizar nivel por XP
- `check_streak()` - Verificar racha diaria
- `get_leaderboard_position()` - Posicion en ranking

**Progreso:**
- `calculate_learning_path()` - Ruta de aprendizaje optima
- `check_mechanic_completion()` - Completitud de mecanica

**Social:**
- `get_classroom_analytics()` - Analytics de classroom

**Otras:**
- `validate_inventory_action()` - Validar acciones de inventario
- `get_user_inventory_summary()` - Resumen de inventario
- `get_recommended_missions()` - Recomendar misiones
- `grant_mission_completion_rewards()` - Otorgar recompensas
- `process_daily_rewards()` - Procesar recompensas diarias

#### Indices (23 nuevos)
- Indices en `achievement_categories` (activo, display_order, name)
- Indices parciales para boosts activos
- Indices compuestos para transacciones de inventario
- Indices en preferencias de usuario (JSONB)
- Indices en scheduled_missions (classroom, dates)

#### ENUMs
- `maya_rank` - Nuevo enum en MAYUSCULAS (NACOM, BATAB, HOLCATTE, GUERRERO, MERCENARIO)

### Cambiado

#### Columnas Renombradas en `modules`
- `rango_maya_required` → `maya_rank_required` (tipo: maya_rank)
- `rango_maya_granted` → `maya_rank_granted` (tipo: maya_rank)

#### Multiplicadores de Rango Maya Actualizados
| Rango | Multiplicador | XP Requerido |
|-------|---------------|--------------|
| MERCENARIO | 1.0x | 0 |
| GUERRERO | 1.25x | 500 |
| HOLCATTE | 1.5x | 1500 |
| BATAB | 1.75x | 3000 |
| NACOM | 2.0x | 5000 |

### Deprecado

- **Enum `rango_maya`** (minusculas) - Usar `maya_rank` en su lugar
- **Columnas antiguas en `modules`** - Migrar a columnas con `maya_rank`

### Metricas Actualizadas

```
Total Tablas:           32 (↑5 desde 27)
Total Funciones:        25 (↑18 desde 7)
Total Indices:          153 (↑23 desde 130)
Total RLS Policies:     90+ (↑10)
Materialized Views:     4
```

### Documentacion Nueva
- `ARQUITECTURA-BACKEND.md` - Arquitectura completa del backend
- `DATABASE-SCHEMA.md` - Esquema de BD actualizado
- `API-REFERENCE.md` - Endpoints para nuevas tablas
- `TYPES-MAPPING.md` - Mapeo PostgreSQL a TypeScript
- `FUNCTIONS-REFERENCE.md` - Documentacion de 25 funciones
- `RLS-POLICIES-GUIDE.md` - Guia de Row Level Security
- `MATERIALIZED-VIEWS-GUIDE.md` - Guia de vistas materializadas
- `MIGRATION-GUIDE.md` - Guia de migraciones

---

## [Anteriores]

Ver historial completo en `/docs/03-desarrollo/base-de-datos/MIGRACIONES.md`

---

**Mantenido por:** Equipo de Database Engineering
**Plataforma:** GAMILIT Platform
