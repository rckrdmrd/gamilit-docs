# Database Schema Reference - GAMILIT Platform

**Plataforma:** GAMILIT (Gamified Learning Interactive Toolkit)
**Base de Datos:** PostgreSQL 14+
**Ultima actualizacion:** 2025-10-28

---

## Resumen Ejecutivo

Base de datos PostgreSQL multi-tenant con sistema completo de gamificacion, contenido educativo y tracking de progreso.

### Metricas Actualizadas (2025-10-28)

```
Schemas:                  10
Tablas totales:           32 (↑ de 27)
Funciones PL/pgSQL:       25 (↑ de 18)
Triggers:                 30
RLS Policies:             90+
Indices:                  153 (↑ de 130)
Materialized Views:       4
ENUMs:                    24
```

### Cambios Recientes

**5 tablas nuevas agregadas:**
1. `gamification_system.achievement_categories`
2. `gamification_system.active_boosts` (propuesta)
3. `gamification_system.inventory_transactions` (propuesta)
4. `auth_management.user_preferences` (propuesta)
5. `gamification_system.scheduled_missions` (propuesta)

**18 funciones nuevas creadas** - Ver [FUNCTIONS-REFERENCE.md](./FUNCTIONS-REFERENCE.md)

**23 indices nuevos** para optimizacion de queries

**Enum unificado:** `maya_rank` (mayusculas) reemplaza `rango_maya`

---

## Schemas y Tablas

### Schema: `gamilit` (Core)
**Tablas:** 0 (solo funciones utilitarias)
**Funciones:** 11

### Schema: `auth_management` (Autenticacion)
**Tablas:** 9
**Funciones:** 4

| Tabla | Registros Estimados | Proposito |
|-------|---------------------|-----------|
| `tenants` | 10-100 | Organizaciones multi-tenant |
| `profiles` | 10,000+ | Perfiles de usuario |
| `user_roles` | 10,000+ | Asignacion de roles |
| `user_sessions` | 5,000+ | Sesiones activas |
| `auth_attempts` | 50,000+ | Log de intentos de auth |
| `memberships` | 10,000+ | Relaciones usuario-tenant |
| `password_reset_tokens` | 100+ | Tokens de recuperacion |
| `email_verification_tokens` | 0 (DEPRECATED) | Tokens de verificacion |
| `security_events` | 10,000+ | Eventos de seguridad |

**Nueva tabla propuesta:**
- `user_preferences` - Preferencias personalizadas (1:1 con profiles)

### Schema: `gamification_system` (Gamificacion)
**Tablas:** 10 (5 nuevas)
**Funciones:** 12

| Tabla | Registros Estimados | Proposito |
|-------|---------------------|-----------|
| `user_stats` | 10,000+ | Estadisticas de usuario |
| `user_ranks` | 50,000+ | Historial de rangos |
| `achievements` | 50-100 | Definiciones de logros |
| `achievement_categories` | 5-10 | Categorias de logros (NUEVA) |
| `user_achievements` | 100,000+ | Logros desbloqueados |
| `ml_coins_transactions` | 500,000+ | Ledger de transacciones |
| `inventory_transactions` | 200,000+ | Historial de items (NUEVA) |
| `comodines_inventory` | 10,000+ | Inventario de power-ups |
| `missions` | 100+ | Misiones/quests |
| `scheduled_missions` | 500+ | Misiones programadas (NUEVA) |
| `active_boosts` | 5,000+ | Boosts temporales activos (NUEVA) |
| `notifications` | 100,000+ | Notificaciones del sistema |
| `leaderboard_metadata` | 10-20 | Metadata de rankings |

### Schema: `educational_content` (Contenido)
**Tablas:** 4
**Funciones:** 2

| Tabla | Registros Estimados | Proposito |
|-------|---------------------|-----------|
| `modules` | 5-10 | Modulos educativos Marie Curie |
| `exercises` | 200+ | Ejercicios con 29 mecanicas |
| `assessment_rubrics` | 50+ | Rubricas de evaluacion |
| `media_resources` | 500+ | Recursos multimedia |

**Cambios en columnas (2025-10-28):**
- `modules.rango_maya_required` → `maya_rank_required` (tipo: maya_rank)
- `modules.rango_maya_granted` → `maya_rank_granted` (tipo: maya_rank)

### Schema: `progress_tracking` (Progreso)
**Tablas:** 4
**Funciones:** 3

| Tabla | Registros Estimados | Proposito |
|-------|---------------------|-----------|
| `module_progress` | 50,000+ | Progreso por modulo |
| `exercise_attempts` | 500,000+ | Intentos de ejercicios |
| `exercise_submissions` | 500,000+ | Submissions de ejercicios |
| `learning_sessions` | 100,000+ | Sesiones de aprendizaje |

### Schema: `social_features` (Social)
**Tablas:** 7
**Funciones:** 1

| Tabla | Registros Estimados | Proposito |
|-------|---------------------|-----------|
| `schools` | 50-500 | Instituciones educativas |
| `classrooms` | 500-5,000 | Aulas virtuales |
| `classroom_members` | 50,000+ | Inscripciones de estudiantes |
| `teams` | 2,000+ | Equipos colaborativos |
| `team_members` | 10,000+ | Miembros de equipos |
| `team_challenges` | 1,000+ | Desafios de equipos |
| `friendships` | 20,000+ | Relaciones de amistad |

### Schema: `content_management` (Gestion)
**Tablas:** 4
**Funciones:** 0

| Tabla | Registros Estimados | Proposito |
|-------|---------------------|-----------|
| `marie_curie_content` | 100-200 | Contenido curado Marie Curie |
| `media_files` | 5,000+ | Metadata de archivos multimedia |
| `content_templates` | 50+ | Plantillas reutilizables |
| `flagged_content` | 100+ | Contenido para moderacion |

### Schema: `system_configuration` (Config)
**Tablas:** 2
**Funciones:** 0

| Tabla | Registros Estimados | Proposito |
|-------|---------------------|-----------|
| `system_settings` | 50-100 | Configuracion global |
| `feature_flags` | 20-50 | Feature toggles |

### Schema: `audit_logging` (Auditoria)
**Tablas:** 6
**Funciones:** 1

| Tabla | Registros Estimados | Proposito |
|-------|---------------------|-----------|
| `audit_logs` | 1,000,000+ | Trail de auditoria completo |
| `system_logs` | 5,000,000+ | Logs a nivel de sistema |
| `performance_metrics` | 10,000,000+ | Metricas de performance |
| `user_activity_logs` | 10,000,000+ | Tracking de actividad |
| `system_alerts` | 10,000+ | Alertas del sistema |
| `user_activity` | 5,000,000+ | Log de actividad usuarios |

### Schema: `auth` (Legacy)
**Tablas:** Variable
**Funciones:** 0
**Nota:** Schema en migracion a `auth_management`

---

## ENUMs del Sistema

### Actualizados (2025-10-28)

#### `maya_rank` (NUEVO - Mayusculas)
```sql
CREATE TYPE maya_rank AS ENUM (
    'NACOM',      -- Rango maximo
    'BATAB',
    'HOLCATTE',
    'GUERRERO',
    'MERCENARIO'  -- Rango inicial
);
```

**Uso:**
- `gamification_system.user_ranks.current_rank`
- `educational_content.modules.maya_rank_required`
- `educational_content.modules.maya_rank_granted`

#### `rango_maya` (LEGACY - Minusculas)
```sql
CREATE TYPE rango_maya AS ENUM (
    'nacom',
    'batab',
    'holcatte',
    'guerrero',
    'mercenario'
);
```

**Estado:** Mantenido por compatibilidad, se recomienda migrar a `maya_rank`

### Todos los ENUMs (24 totales)

1. **achievement_category** - progress, streak, completion, social, special, mastery, exploration
2. **achievement_type** - badge, milestone, special, rank_promotion
3. **aggregation_period** - daily, weekly, monthly, quarterly, yearly
4. **alert_severity** - info, warning, error, critical
5. **attempt_result** - correct, incorrect, partial, skipped
6. **classroom_role** - teacher, student, assistant
7. **comodin_type** - pistas, vision_lectora, segunda_oportunidad
8. **content_status** - draft, published, archived, reviewing
9. **content_type** - video, text, interactive, quiz, game, simulation
10. **difficulty_level** - beginner, intermediate, advanced, very_easy, easy, medium, hard, very_hard
11. **exercise_type** - 29 tipos de ejercicios (ver lista completa abajo)
12. **gamilit_role** - student, admin_teacher, super_admin
13. **maya_rank** - NACOM, BATAB, HOLCATTE, GUERRERO, MERCENARIO (NUEVO)
14. **media_type** - image, video, audio, document, interactive, animation
15. **metric_type** - engagement, performance, completion, time_spent, accuracy, streak, social_interaction
16. **module_status** - draft, published, archived, under_review
17. **notification_channel** - in_app, email, push, sms
18. **notification_type** - info, success, warning, error, achievement, progress, social, reminder
19. **processing_status** - uploading, processing, ready, error, optimizing
20. **progress_status** - not_started, in_progress, completed, reviewed, mastered
21. **rango_maya** - nacom, batab, holcatte, guerrero, mercenario (LEGACY)
22. **social_event_type** - competition, collaboration, challenge, tournament, workshop
23. **transaction_type** - earned_*, spent_*, refund, admin_adjustment, gift
24. **user_status** - active, inactive, suspended, pending

### `exercise_type` (29 mecanicas)

```sql
CREATE TYPE exercise_type AS ENUM (
    'crucigrama',              -- Crossword
    'linea_tiempo',            -- Timeline
    'mapa_conceptual',         -- Concept map
    'emparejamiento',          -- Matching
    'sopa_letras',             -- Word search
    'detective_textual',       -- Text detective
    'construccion_hipotesis',  -- Hypothesis construction
    'prediccion_narrativa',    -- Narrative prediction
    'puzzle_contexto',         -- Context puzzle
    'rueda_inferencias',       -- Inference wheel
    'tribunal_opiniones',      -- Opinion tribunal
    'debate_digital',          -- Digital debate
    'analisis_fuentes',        -- Source analysis
    'podcast_argumentativo',   -- Argumentative podcast
    'matriz_perspectivas',     -- Perspectives matrix
    'verificador_fake_news',   -- Fake news verifier
    'infografia_interactiva',  -- Interactive infographic
    'quiz_tiktok',             -- TikTok quiz
    'navegacion_hipertextual', -- Hypertext navigation
    'analisis_memes',          -- Meme analysis
    'diario_interactivo',      -- Interactive diary
    'resumen_visual',          -- Visual summary
    'capsula_tiempo',          -- Time capsule
    'comprension_auditiva',    -- Listening comprehension
    'collage_digital',         -- Digital collage
    'texto_movimiento',        -- Text in motion
    'call_to_action',          -- Call to action
    'verdadero_falso',         -- True/False
    'completar_espacios'       -- Fill in the blanks
);
```

---

## Indices del Sistema

### Totales: 153 indices (23 nuevos)

### Indices por Categoria

#### Indices Primarios y Unicos (32)
- Primary keys (UUID) en todas las tablas
- Unique constraints en campos criticos

#### Indices Compuestos (45)
- Queries multi-columna optimizados
- Filtros frecuentes combinados

**Ejemplos nuevos:**
```sql
-- Busqueda de logros por categoria y estado
CREATE INDEX idx_achievements_category_active
ON gamification_system.achievements(category_id, is_active)
WHERE is_active = true;

-- Transacciones de inventario por usuario y tipo
CREATE INDEX idx_inventory_trans_user_type
ON gamification_system.inventory_transactions(user_id, item_type, transaction_at DESC);
```

#### Indices Parciales (28)
- Filtros con WHERE clause para reducir tamano

**Ejemplos nuevos:**
```sql
-- Solo boosts activos
CREATE INDEX idx_active_boosts_user
ON gamification_system.active_boosts(user_id, expires_at)
WHERE is_active = true AND expires_at > NOW();

-- Solo categorias activas
CREATE INDEX idx_achievement_categories_active
ON gamification_system.achievement_categories(display_order)
WHERE is_active = true;
```

#### Indices GIN (15)
- JSONB fields
- Array fields
- Full-text search

**Ejemplos:**
```sql
-- Busqueda full-text en modulos (espanol)
CREATE INDEX idx_modules_fts_es
ON educational_content.modules
USING GIN(to_tsvector('spanish', title || ' ' || description));

-- Busqueda en metadata JSONB
CREATE INDEX idx_user_preferences_accessibility
ON auth_management.user_preferences
USING GIN(accessibility_settings);
```

#### Indices de Foreign Keys (33)
- Todos los FKs indexados para JOINs rapidos

---

## Funciones PL/pgSQL

### Total: 25 funciones (18 nuevas)

Ver documentacion completa en [FUNCTIONS-REFERENCE.md](./FUNCTIONS-REFERENCE.md)

### Por Schema

**gamification_system (12 funciones):**
- `award_ml_coins()` - Otorgar ML Coins con multiplicador
- `spend_ml_coins()` - Gastar ML Coins
- `calculate_level_from_xp()` - Calcular nivel desde XP
- `calculate_xp_for_next_level()` - XP para siguiente nivel
- `get_user_rank_requirements()` - Requisitos de rango
- `check_and_grant_achievements()` - Evaluar y otorgar logros (NUEVA)
- `get_user_rank_progress()` - Progreso de rango (NUEVA)
- `apply_xp_boost()` - Aplicar boost de XP (NUEVA)
- `get_active_boosts()` - Obtener boosts activos (NUEVA)
- `cleanup_expired_boosts()` - Limpiar boosts (NUEVA)
- `calculate_mission_reward()` - Calcular recompensa (NUEVA)
- `cleanup_old_notifications()` - Limpiar notificaciones (NUEVA)

**gamilit (11 funciones):**
- `now_mexico()` - Timestamp Mexico
- `update_updated_at()` - Trigger de timestamps
- `initialize_user_stats()` - Inicializar stats
- `audit_profile_changes()` - Auditar cambios
- `get_current_user_id()` - ID de usuario actual
- `get_current_user_role()` - Rol de usuario actual
- `is_admin()` - Validar si es admin
- `is_super_admin()` - Validar si es super admin
- `update_user_level()` - Actualizar nivel (NUEVA)
- `check_streak()` - Verificar racha (NUEVA)
- `get_leaderboard_position()` - Posicion en ranking (NUEVA)

**auth_management (4 funciones):**
- `user_has_permission()` - Validar permisos
- `get_user_role()` - Obtener rol
- `assign_role_to_user()` - Asignar rol
- `revoke_role_from_user()` - Revocar rol

**progress_tracking (3 funciones):**
- `calculate_module_progress()` - Progreso de modulo
- `get_user_progress_summary()` - Resumen de progreso
- `update_user_stats_on_exercise_complete()` - Actualizar stats

**educational_content (2 funciones):**
- `calculate_learning_path()` - Ruta de aprendizaje (NUEVA)
- `check_mechanic_completion()` - Completitud de mecanica (NUEVA)

**social_features (1 funcion):**
- `get_classroom_analytics()` - Analytics de classroom (NUEVA)

**audit_logging (1 funcion):**
- `log_audit_event()` - Registrar evento de auditoria

---

## Triggers del Sistema

### Total: 30 triggers

### Por Proposito

#### Triggers de Timestamp (22)
- Actualizacion automatica de `updated_at` en todas las tablas principales

```sql
CREATE TRIGGER trg_[table]_updated_at
    BEFORE UPDATE ON [schema].[table]
    FOR EACH ROW
    EXECUTE FUNCTION gamilit.update_updated_at_column();
```

#### Triggers de Logica de Negocio (8)

**Gamificacion:**
- `trg_initialize_user_stats` - Inicializar stats al crear perfil
- `trg_recalculate_level_on_xp_change` - Recalcular nivel automaticamente
- `trg_update_user_stats_on_exercise` - Actualizar stats al completar ejercicio

**Auditoria:**
- `trg_audit_profile_changes` - Auditar cambios de rol/status

**Social:**
- `trg_update_classroom_count` - Actualizar contador de estudiantes
- `trg_update_team_stats` - Actualizar stats de equipo

**Seguridad:**
- `trg_hash_refresh_tokens` - Hashear tokens de refresh
- `trg_validate_session_expiry` - Validar expiracion de sesiones

---

## Row Level Security (RLS)

### Total: 90+ politicas

### Estrategia

**Multi-tenancy:**
- Todas las tablas de usuario tienen filtro por `tenant_id`
- Aislamiento completo entre organizaciones

**Roles:**
- **Students:** Solo ven sus propios datos
- **Teachers:** Ven datos de sus estudiantes asignados
- **Admins:** Acceso completo a su tenant

**Context Setting:**
```sql
-- Funcion para setear contexto de usuario
CREATE FUNCTION auth.set_user_context(
    p_user_id UUID,
    p_role TEXT,
    p_tenant_id UUID
) RETURNS VOID AS $$
BEGIN
    PERFORM set_config('app.user_id', p_user_id::TEXT, false);
    PERFORM set_config('app.role', p_role, false);
    PERFORM set_config('app.tenant_id', p_tenant_id::TEXT, false);
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
```

### Ejemplos de Politicas

**Student - Ver solo sus datos:**
```sql
CREATE POLICY student_view_own_stats ON gamification_system.user_stats
    FOR SELECT
    USING (user_id = current_setting('app.user_id')::UUID);
```

**Teacher - Ver estudiantes de sus classrooms:**
```sql
CREATE POLICY teacher_view_classroom_students ON auth_management.profiles
    FOR SELECT
    USING (
        id IN (
            SELECT cm.student_id
            FROM social_features.classroom_members cm
            JOIN social_features.classrooms c ON cm.classroom_id = c.id
            WHERE c.teacher_id = current_setting('app.user_id')::UUID
        )
    );
```

**Admin - Acceso completo a tenant:**
```sql
CREATE POLICY admin_all_access ON gamification_system.user_stats
    FOR ALL
    USING (
        tenant_id = current_setting('app.tenant_id')::UUID
        AND current_setting('app.role') IN ('admin_teacher', 'super_admin')
    );
```

Ver guia completa en [RLS-POLICIES-GUIDE.md](./RLS-POLICIES-GUIDE.md)

---

## Materialized Views

### Total: 4 vistas materializadas

Ver guia completa en [MATERIALIZED-VIEWS-GUIDE.md](./MATERIALIZED-VIEWS-GUIDE.md)

### 1. `leaderboard_global`
**Formula:** `(XP * 1.0) + (Coins * 0.5) + (Streak * 100)`
**Refresh:** Cada hora via CRON
**Indices:** 3 (user_id UNIQUE, rank_position, global_score DESC)

### 2. `leaderboard_coins`
**Ordenamiento:** Por `ml_coins_earned_total DESC`
**Refresh:** Cada hora via CRON

### 3. `leaderboard_xp`
**Ordenamiento:** Por `total_xp DESC`
**Refresh:** Cada hora via CRON

### 4. `leaderboard_streaks`
**Ordenamiento:** Por `current_streak DESC`
**Refresh:** Cada hora via CRON

**Comando de refresh manual:**
```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_global;
```

---

## Tamanos y Performance

### Estimaciones de Tamano

| Tabla | Tamano Estimado | Crecimiento Mensual |
|-------|-----------------|---------------------|
| `profiles` | 500 MB | 50 MB |
| `user_stats` | 200 MB | 20 MB |
| `exercise_attempts` | 5 GB | 500 MB |
| `ml_coins_transactions` | 2 GB | 200 MB |
| `audit_logs` | 10 GB | 1 GB |
| `user_activity_logs` | 50 GB | 5 GB |

**Total estimado:** ~100 GB
**Crecimiento mensual:** ~7-10 GB

### Optimizaciones Aplicadas

1. **Partitioning** (futuro):
   - `audit_logs` por mes
   - `user_activity_logs` por mes
   - `ml_coins_transactions` por trimestre

2. **Archiving** (implementado):
   - Logs > 6 meses a cold storage
   - Transacciones > 1 ano a archivo

3. **Vacuuming**:
   - Auto-vacuum habilitado
   - Manual vacuum analyze semanal

---

## Backup y Recovery

### Estrategia de Backup

**Full Backup:**
- Diario a las 2:00 AM
- Retencion: 30 dias
- Ubicacion: S3 encrypted

**Incremental Backup:**
- Cada 6 horas
- Retencion: 7 dias

**Point-in-Time Recovery:**
- WAL archiving habilitado
- Retencion: 7 dias

### Scripts de Backup

```bash
# Full backup
pg_dump -Fc gamilit_platform > backup_$(date +%Y%m%d).dump

# Schema only
pg_dump --schema-only gamilit_platform > schema_$(date +%Y%m%d).sql

# Data only
pg_dump --data-only gamilit_platform > data_$(date +%Y%m%d).sql
```

---

## Migraciones

Ver guia completa en [MIGRATION-GUIDE.md](./MIGRATION-GUIDE.md)

### Migraciones Recientes (2025-10-28)

**Migration 020:** Agregar `achievement_categories`
- Crear tabla
- Crear indices
- Migrar achievements existentes
- Actualizar relaciones

**Migration 021:** Unificar enum `maya_rank`
- Crear nuevo enum `maya_rank` (mayusculas)
- Agregar columnas nuevas en `modules`
- Migrar datos de `rango_maya` a `maya_rank`
- Actualizar funciones

**Migration 022:** Agregar boosts y transacciones de inventario
- Crear tabla `active_boosts`
- Crear tabla `inventory_transactions`
- Crear indices
- Crear funciones relacionadas

---

## Monitoreo

### Queries Lentos

**Threshold:** > 100ms loggeado automaticamente

**Queries a monitorear:**
```sql
-- Ver queries lentos
SELECT
    query,
    calls,
    total_time,
    mean_time,
    max_time
FROM pg_stat_statements
WHERE mean_time > 100
ORDER BY mean_time DESC
LIMIT 20;
```

### Indices No Usados

```sql
-- Ver indices sin uso
SELECT
    schemaname,
    tablename,
    indexname,
    idx_scan,
    pg_size_pretty(pg_relation_size(indexrelid)) as size
FROM pg_stat_user_indexes
WHERE idx_scan = 0
  AND indexrelname NOT LIKE 'pg_toast%'
ORDER BY pg_relation_size(indexrelid) DESC;
```

### Vacuum y Bloat

```sql
-- Ver tablas que necesitan vacuum
SELECT
    schemaname,
    tablename,
    n_dead_tup,
    n_live_tup,
    round(n_dead_tup::numeric / NULLIF(n_live_tup, 0), 3) as dead_ratio
FROM pg_stat_user_tables
WHERE n_dead_tup > 1000
ORDER BY dead_ratio DESC;
```

---

## Referencias

- [ARQUITECTURA-BACKEND.md](./ARQUITECTURA-BACKEND.md) - Arquitectura general del backend
- [FUNCTIONS-REFERENCE.md](./FUNCTIONS-REFERENCE.md) - Documentacion de funciones PL/pgSQL
- [RLS-POLICIES-GUIDE.md](./RLS-POLICIES-GUIDE.md) - Guia de Row Level Security
- [MATERIALIZED-VIEWS-GUIDE.md](./MATERIALIZED-VIEWS-GUIDE.md) - Guia de vistas materializadas
- [MIGRATION-GUIDE.md](./MIGRATION-GUIDE.md) - Guia de migraciones
- [TYPES-MAPPING.md](./TYPES-MAPPING.md) - Mapeo de tipos PostgreSQL a TypeScript

---

**Documento generado:** 2025-10-28
**Version de PostgreSQL:** 14+
**Framework:** NestJS + TypeScript
**Plataforma:** GAMILIT (Gamified Learning Interactive Toolkit)
