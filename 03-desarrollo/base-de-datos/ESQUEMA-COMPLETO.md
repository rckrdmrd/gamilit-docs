# Esquema Completo de Base de Datos - GAMILIT Platform

**Plataforma:** GAMILIT (Gamified Learning Interactive Toolkit)
**Base de datos:** PostgreSQL 14+
**Timezone:** America/Mexico_City
**Última actualización:** 2025-10-27

---

## Resumen Ejecutivo

- **Total de Schemas:** 9
- **Total de Tablas:** 44
- **Total de ENUMs:** 24
- **Total de Funciones:** 26
- **Total de Triggers:** 30
- **Total de Índices:** 150+

---

## 1. Arquitectura de Schemas

### 1.1 Schema: `gamilit` (Core Utilities)

**Propósito:** Schema principal para funciones utilitarias de uso transversal en toda la plataforma.

**Funciones:**
- `now_mexico()` - Retorna timestamp en zona horaria de México (America/Mexico_City)
- `update_updated_at()` - Función trigger para actualización automática de timestamps

**Tablas:** 0 (solo funciones utilitarias)

---

### 1.2 Schema: `auth_management` (Autenticación y Gestión de Usuarios)

**Propósito:** Gestión completa de autenticación, perfiles de usuario, roles, sesiones y tenants.

**Tablas:** 9 tablas

#### 1.2.1 Tabla: `tenants`
```sql
CREATE TABLE auth_management.tenants (
    id UUID PRIMARY KEY,
    name TEXT NOT NULL,
    slug TEXT UNIQUE NOT NULL,
    domain TEXT,
    subscription_tier TEXT CHECK (subscription_tier IN
        ('free', 'basic', 'professional', 'enterprise')),
    max_users INTEGER DEFAULT 100,
    max_storage_gb INTEGER DEFAULT 5,
    is_active BOOLEAN DEFAULT true,
    settings JSONB,
    metadata JSONB,
    created_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ
);
```

**Propósito:** Soporte multi-tenant para aislamiento de datos por organización.

**Relaciones:**
- Referenciado por: `profiles`, `schools`, `classrooms`, `teams`

---

#### 1.2.2 Tabla: `profiles`
```sql
CREATE TABLE auth_management.profiles (
    id UUID PRIMARY KEY,
    tenant_id UUID FK -> tenants(id),
    display_name TEXT,
    full_name TEXT,
    email TEXT UNIQUE NOT NULL,
    avatar_url TEXT,
    role gamilit_role DEFAULT 'student',
    status user_status DEFAULT 'active',
    email_verified BOOLEAN DEFAULT false,
    preferences JSONB,
    last_sign_in_at TIMESTAMPTZ,
    last_activity_at TIMESTAMPTZ,
    metadata JSONB,
    created_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ
);
```

**Propósito:** Perfiles de usuario con información básica y configuraciones.

**Roles disponibles:** `student`, `admin_teacher`, `super_admin`

**Triggers:**
- `trg_profiles_updated_at` - Actualiza timestamp automáticamente
- `trg_audit_profile_changes` - Audita cambios de rol/status
- `trg_set_profile_defaults` - Establece valores por defecto
- `trg_initialize_user_stats` - Inicializa datos de gamificación

**Relaciones:**
- Referenciado por: `user_stats`, `user_ranks`, `module_progress`, `exercise_attempts`

---

#### 1.2.3 Tabla: `user_roles`

**Propósito:** Asignación de roles con permisos específicos y caducidad.

**Columnas clave:**
- `role` - gamilit_role ENUM
- `permissions` - JSONB con permisos específicos
- `expires_at` - Fecha de caducidad del rol

---

#### 1.2.4 Tabla: `user_sessions`

**Propósito:** Sesiones activas con información de dispositivo y geolocalización.

**Columnas clave:**
- `session_token` - JWT único
- `refresh_token` - Token de renovación
- `device_type` - (desktop, mobile, tablet, unknown)
- `ip_address` - INET para geolocalización
- `expires_at` - Fecha de expiración obligatoria

---

#### 1.2.5 Tabla: `auth_attempts`

**Propósito:** Registro de intentos de autenticación para seguridad.

**Índices especiales:**
- `idx_auth_attempts_failed` - Índice parcial para intentos fallidos

---

#### 1.2.6 Tabla: `memberships`

**Propósito:** Relaciones usuario-tenant con permisos.

**Constraint único:** `(user_id, tenant_id)`

---

#### Tablas adicionales:
- `password_reset_tokens` - Tokens para recuperación de contraseña
- `email_verification_tokens` ⚠️ DEPRECATED (Oct 2025) - Tokens para verificación de email (ver nota más abajo)
- `security_events` - Eventos de seguridad (intentos de acceso no autorizado, etc.)

#### email_verification_tokens ⚠️ DEPRECATED (Oct 2025)

**Estado:** Tabla obsoleta - Email verification fue removido del sistema

**Acción:** Mantener por compatibilidad histórica. No usar en nuevo código.

**Referencia:** Ver ADR-001 en documentación de decisiones arquitectónicas

---

### 1.3 Schema: `gamification_system` (Gamificación y Economía)

**Propósito:** Sistema completo de gamificación incluyendo ML Coins, rangos Maya, achievements y power-ups.

**Tablas:** 7 tablas

#### 1.3.1 Tabla: `user_stats`
```sql
CREATE TABLE gamification_system.user_stats (
    id UUID PRIMARY KEY,
    user_id UUID UNIQUE FK -> profiles(id),
    tenant_id UUID FK -> tenants(id),

    -- Experiencia y Niveles
    level INTEGER DEFAULT 1 CHECK (level > 0),
    total_xp INTEGER DEFAULT 0 CHECK (total_xp >= 0),
    xp_to_next_level INTEGER DEFAULT 100,

    -- Economía ML Coins
    ml_coins INTEGER DEFAULT 100 CHECK (ml_coins >= 0),
    ml_coins_earned_total INTEGER DEFAULT 100,
    ml_coins_spent_total INTEGER DEFAULT 0,
    ml_coins_earned_today INTEGER DEFAULT 0,

    -- Rachas
    current_streak INTEGER DEFAULT 0,
    max_streak INTEGER DEFAULT 0,
    days_active_total INTEGER DEFAULT 0,

    -- Contadores de Progreso
    exercises_completed INTEGER DEFAULT 0,
    modules_completed INTEGER DEFAULT 0,
    total_score INTEGER DEFAULT 0,
    average_score NUMERIC(5,2),

    -- Rankings (cached)
    global_rank_position INTEGER,
    class_rank_position INTEGER,
    school_rank_position INTEGER,

    created_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ
);
```

**Propósito:** Estadísticas centrales de gamificación por usuario.

**Fórmula de nivel:** `level = floor(sqrt(total_xp / 100)) + 1`

**Triggers:**
- `trg_user_stats_updated_at`
- `trg_recalculate_level_on_xp_change` - Recalcula nivel automáticamente

---

#### 1.3.2 Tabla: `user_ranks`

**Propósito:** Progresión de rangos Maya con historial.

**Rangos Maya (en orden de progresión):**
1. **MERCENARIO** (Starter/Inicial) - Multiplicador: 1.0x
2. **HOLCATTE** (2 módulos) - Multiplicador: 1.25x
3. **GUERRERO** (3 módulos) - Multiplicador: 1.5x
4. **BATAB** (4 módulos) - Multiplicador: 1.75x
5. **NACOM** (5 módulos - Máximo) - Multiplicador: 2.0x

**Columnas clave:**
- `current_rank` - rango_maya ENUM
- `rank_progress_percentage` - CHECK (0-100)
- `ml_coins_bonus` - Bonus otorgado al alcanzar el rango

---

#### 1.3.3 Tabla: `achievements`

**Propósito:** Definiciones de logros con condiciones y recompensas.

**Categorías:** progress, streak, completion, social, special, mastery, exploration

**Rareza:** common, rare, epic, legendary

**Estructura de condiciones (JSONB):**
```json
{
    "type": "progress",
    "requirements": {
        "exercises_completed": 10
    }
}
```

**Estructura de recompensas (JSONB):**
```json
{
    "ml_coins": 50,
    "xp": 100,
    "badge": "first_exercise"
}
```

---

#### 1.3.4 Tabla: `user_achievements`

**Propósito:** Logros desbloqueados por usuario con progreso.

**Constraint único:** `(user_id, achievement_id)`

---

#### 1.3.5 Tabla: `ml_coins_transactions`

**Propósito:** Ledger completo de transacciones de ML Coins.

**Tipos de transacción:**
- Ganadas: `earned_exercise`, `earned_achievement`, `earned_daily_bonus`, `earned_rank_promotion`
- Gastadas: `spent_hint`, `spent_unlock_content`, `spent_customization`
- Otros: `refund`, `admin_adjustment`, `gift`

**Columnas clave:**
- `amount` - Cantidad (positiva o negativa)
- `balance_before` / `balance_after` - Saldos para auditoría
- `multiplier` - Multiplicador de rango aplicado

---

#### 1.3.6 Tabla: `comodines_inventory`

**Propósito:** Inventario de power-ups del usuario.

**Power-ups disponibles:**
- **Pistas** - 15 ML Coins
- **Visión Lectora** - 25 ML Coins
- **Segunda Oportunidad** - 40 ML Coins

**Columnas para cada comodín:**
- `[tipo]_available` - Cantidad actual
- `[tipo]_purchased_total` - Total comprado
- `[tipo]_used_total` - Total usado
- `[tipo]_cost` - Costo actual

---

#### 1.3.7 Tabla: `missions`

**Propósito:** Misiones/quests diarias, semanales y especiales.

**Tipos:** daily, weekly, special

**Estados:** active, in_progress, completed, claimed, expired

**RLS:** Habilitado (usuarios solo ven sus propias misiones)

---

### 1.4 Schema: `educational_content` (Contenido Educativo)

**Propósito:** Módulos educativos, ejercicios, rúbricas de evaluación y recursos multimedia.

**Tablas:** 4 tablas

#### 1.4.1 Tabla: `modules`
```sql
CREATE TABLE educational_content.modules (
    id UUID PRIMARY KEY,
    tenant_id UUID FK -> tenants(id),
    title TEXT NOT NULL,
    description TEXT,
    content JSONB, -- marie_curie_story, historical_context, etc.
    order_index INTEGER NOT NULL,
    difficulty_level difficulty_level,
    grade_levels TEXT[] DEFAULT ['6','7','8'],
    subjects TEXT[] DEFAULT ['Literatura','Ciencias'],
    learning_objectives TEXT[],
    competencies TEXT[],
    skills_developed TEXT[],
    prerequisites UUID[], -- Array de module IDs
    rango_maya_required rango_maya,
    rango_maya_granted rango_maya,
    xp_reward INTEGER DEFAULT 100,
    ml_coins_reward INTEGER DEFAULT 50,
    status content_status,
    is_published BOOLEAN DEFAULT false,
    version INTEGER DEFAULT 1,
    created_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ
);
```

**Propósito:** Módulos educativos sobre Marie Curie (5 módulos principales).

**Búsqueda full-text:** Índice GIN en español para title+description

---

#### 1.4.2 Tabla: `exercises`

**Propósito:** Ejercicios con 27 tipos de mecánicas diferentes.

**Tipos de ejercicios (27):**
- Básicos: multiple_choice, multiple_selection, true_false, fill_in_blank
- Interactivos: matching, ordering, classification, word_search, crossword
- Multimedia: drag_and_drop, image_selection, audio_question, video_question
- Avanzados: timeline, map_interaction, code_exercise, essay, short_answer
- Colaborativos: discussion, peer_review, simulation, virtual_lab
- Analíticos: interactive_diagram, calculation, graphing, data_analysis

**Estructura de contenido (JSONB):**
```json
{
    "question": "¿Cuándo nació Marie Curie?",
    "options": ["1867", "1870", "1875"],
    "correct_answers": ["1867"],
    "explanations": {
        "1867": "Correcto - Marie nació el 7 de noviembre de 1867",
        "1870": "Incorrecto - Nació 3 años antes",
        "1875": "Incorrecto - Nació 8 años antes"
    }
}
```

**Comodines permitidos:**
- Array `comodin_type[]`: ['pistas', 'vision_lectora', 'segunda_oportunidad']

---

#### 1.4.3 Tabla: `assessment_rubrics`

**Propósito:** Rúbricas de evaluación para ejercicios y módulos.

**Tipos de evaluación:** automatic, manual, hybrid, peer_review

---

#### 1.4.4 Tabla: `media_resources`

**Propósito:** Recursos multimedia para contenido educativo.

**Tipos de media:** image, video, audio, document, animation, 3d_model

---

### 1.5 Schema: `progress_tracking` (Seguimiento de Progreso)

**Propósito:** Tracking completo del progreso del estudiante.

**Tablas:** 3 tablas

#### 1.5.1 Tabla: `module_progress`

**Propósito:** Progreso del estudiante por módulo.

**Estados:** not_started, in_progress, completed, locked

**Columnas de analytics:**
- `completed_exercises` / `total_exercises`
- `progress_percentage` - CHECK (0-100)
- `total_score` / `max_possible_score` / `average_score`
- `time_spent` - INTERVAL
- `hints_used_total` / `comodines_used_total`

**Constraint único:** `(user_id, module_id)`

---

#### 1.5.2 Tabla: `exercise_attempts`

**Propósito:** Intentos de ejercicios con respuestas y puntuaciones.

**Columnas clave:**
- `attempt_number` - Número del intento
- `submitted_answers` - JSONB con respuestas del alumno
- `is_correct` - Boolean de resultado
- `score` - Puntuación obtenida
- `hints_used` - Cantidad de pistas usadas
- `comodines_used` - JSONB con comodines aplicados

**Trigger:** `trg_update_user_stats_on_exercise` - Actualiza stats al completar

---

#### 1.5.3 Tabla: `learning_sessions`

**Propósito:** Sesiones de aprendizaje con métricas de engagement.

**Tipos de sesión:** learning, practice, assessment, review

**Métricas capturadas:**
- `duration` / `active_time` / `idle_time`
- `exercises_attempted` / `exercises_completed`
- `clicks_count` / `page_views` / `resource_downloads`
- `device_info` / `browser_info` / `connection_quality`

---

### 1.6 Schema: `social_features` (Características Sociales)

**Propósito:** Escuelas, aulas, equipos y características sociales.

**Tablas:** 7 tablas

#### 1.6.1 Tabla: `schools`

**Propósito:** Instituciones educativas.

**Columnas clave:**
- `code` - Código único UNIQUE
- `grade_levels` - TEXT[] DEFAULT ['6','7','8']
- `max_students` / `current_students_count`

---

#### 1.6.2 Tabla: `classrooms`

**Propósito:** Aulas virtuales por profesor.

**Columnas clave:**
- `teacher_id` - FK a profiles(id)
- `co_teachers` - UUID[] para co-profesores
- `capacity` / `current_students_count`

**Triggers:**
- `trg_classrooms_updated_at`
- `trg_update_classroom_count` - Actualiza contador de estudiantes

---

#### 1.6.3 Tabla: `classroom_members`

**Propósito:** Inscripción de estudiantes en aulas.

**Métodos de inscripción:** teacher_invite, self_enroll, admin_add, bulk_import

**Constraint único:** `(classroom_id, student_id)`

**Trigger:** `trg_update_classroom_count`

---

#### 1.6.4 Tabla: `teams`

**Propósito:** Equipos colaborativos de estudiantes.

**Columnas clave:**
- `team_code` - UNIQUE para invitaciones
- `leader_id` / `creator_id`
- `max_members` DEFAULT 5
- `total_xp` / `total_ml_coins` - Stats del equipo

---

#### Tablas adicionales:
- `friendships` - Relaciones de amistad entre usuarios
- `team_members` - Miembros de equipos
- `team_challenges` - Desafíos asignados a equipos

---

### 1.7 Schema: `content_management` (Gestión de Contenido)

**Propósito:** Contenido de Marie Curie, archivos multimedia y plantillas.

**Tablas:** 4 tablas

#### 1.7.1 Tabla: `marie_curie_content`

**Propósito:** Contenido educativo curado sobre Marie Curie.

**Categorías:**
- biography, discoveries, historical_context
- scientific_method, radioactivity, nobel_prizes
- women_in_science, modern_physics, legacy

**Búsqueda full-text:** Índice GIN en español

---

#### 1.7.2 Tabla: `media_files`

**Propósito:** Metadata de archivos multimedia subidos.

**Estados de procesamiento:** uploading, processing, ready, error, optimizing

---

#### 1.7.3 Tabla: `content_templates`

**Propósito:** Plantillas reutilizables de contenido.

**Tipos:** exercise, module, assessment, announcement, feedback

---

#### 1.7.4 Tabla: `flagged_content`

**Propósito:** Contenido marcado para moderación.

**Tipos de contenido:** exercise, comment, profile, post, message

**Estados:** pending, approved, rejected, removed

---

### 1.8 Schema: `system_configuration` (Configuración del Sistema)

**Propósito:** Configuración global y feature flags.

**Tablas:** 2 tablas

#### 1.8.1 Tabla: `system_settings`

**Propósito:** Configuración global de la plataforma.

**Categorías:** general, gamification, security, email, storage, analytics, integrations

**Tipos de valores:** string, number, boolean, json, array

---

#### 1.8.2 Tabla: `feature_flags`

**Propósito:** Feature toggles para despliegue gradual.

**Columnas clave:**
- `is_enabled` - Boolean de activación
- `rollout_percentage` - INTEGER (0-100) para A/B testing
- `target_users` / `target_roles` - Segmentación

---

### 1.9 Schema: `audit_logging` (Auditoría y Logs)

**Propósito:** Logs de sistema, auditoría, métricas de performance y alertas.

**Tablas:** 6 tablas

#### 1.9.1 Tabla: `audit_logs`

**Propósito:** Trail de auditoría completo de acciones del sistema.

**Columnas clave:**
- `event_type` / `action` / `resource_type`
- `actor_id` / `actor_type` (user, system, api, cron)
- `old_values` / `new_values` / `changes` - JSONB
- `severity` (debug, info, warning, error, critical)

---

#### 1.9.2 Tabla: `system_logs`

**Propósito:** Logs a nivel de sistema.

**Niveles:** TRACE, DEBUG, INFO, WARN, ERROR, FATAL

---

#### 1.9.3 Tabla: `performance_metrics`

**Propósito:** Métricas de performance.

**Tipos de métrica:** counter, gauge, histogram, timer

---

#### 1.9.4 Tabla: `user_activity_logs`

**Propósito:** Tracking de actividad de usuario para analytics.

**Tipos de actividad:**
- page_view, button_click, form_submit
- exercise_start, exercise_complete, module_access
- video_play, resource_download, search_query

---

#### 1.9.5 Tabla: `system_alerts`

**Propósito:** Alertas del sistema.

**Tipos:** performance_degradation, high_error_rate, security_breach, resource_limit

**Severidades:** low, medium, high, critical

---

#### 1.9.6 Tabla: `user_activity`

**Propósito:** Log de actividad de usuarios para administración.

---

## 2. Diagrama de Relaciones (ERD ASCII)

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
└─┬─────┬────┬────────┬────────────┬──────────┬────────┬────┘
  │     │    │        │            │          │        │
  │ 1:1 │1:N │ 1:N    │ 1:N        │ 1:N      │ 1:N    │ 1:N
  ▼     ▼    ▼        ▼            ▼          ▼        ▼
┌──────┐ ┌─────┐ ┌──────────┐ ┌─────────┐ ┌────────┐ ┌──────────┐
│USER  │ │USER │ │  MODULE  │ │EXERCISE │ │CLASSRM │ │  TEAMS   │
│STATS │ │RANKS│ │ PROGRESS │ │ATTEMPTS │ │MEMBERS │ │ MEMBERS  │
└──────┘ └─────┘ └─────┬────┘ └────┬────┘ └────────┘ └──────────┘
                       │           │
                    N:1│        N:1│
                       ▼           ▼
              ┌─────────┐    ┌──────────┐
              │ MODULES │    │EXERCISES │
              └────┬────┘    └──────────┘
                   │
                1:N│
                   ▼
              ┌──────────┐
              │EXERCISES │
              └──────────┘

┌─────────────────────────────────────────────────────────────┐
│                    GAMIFICATION SYSTEM                      │
├─────────────────────────────────────────────────────────────┤
│  user_stats (1:1)      user_ranks (1:N)                    │
│  achievements (N)      user_achievements (N:M)              │
│  ml_coins_transactions (1:N)                                │
│  comodines_inventory (1:1)                                  │
│  missions (1:N)                                             │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│                    EDUCATIONAL CONTENT                      │
├─────────────────────────────────────────────────────────────┤
│  modules (N)           exercises (N)                        │
│  assessment_rubrics    media_resources                      │
│                                                             │
│  modules ──1:N──> exercises                                │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│                    SOCIAL FEATURES                          │
├─────────────────────────────────────────────────────────────┤
│  schools ──1:N──> classrooms ──N:M──> profiles             │
│  teams ──N:M──> profiles (via team_members)                │
│  friendships (N:M profiles ↔ profiles)                     │
└─────────────────────────────────────────────────────────────┘
```

---

## 3. Relaciones Clave

### Relaciones Principales (Foreign Keys Tradicionales)

| Desde | Hacia | Tipo | Descripción |
|-------|-------|------|-------------|
| tenants | profiles | 1:N | Tenant tiene múltiples usuarios |
| profiles | user_stats | 1:1 | Usuario tiene un registro de stats |
| profiles | user_ranks | 1:N | Historial de progresión de rangos |
| modules | exercises | 1:N | Módulo contiene múltiples ejercicios |
| profiles | exercise_attempts | 1:N | Usuario puede tener múltiples intentos |
| profiles | module_progress | N:M | Progreso de usuario en módulos |
| schools | classrooms | 1:N | Escuela tiene múltiples aulas |
| classrooms | profiles | N:M | Aula con múltiples estudiantes (via classroom_members) |
| teams | profiles | N:M | Equipo con múltiples miembros (via team_members) |
| achievements | profiles | N:M | Logros desbloqueados (via user_achievements) |

### Relaciones Especiales - Arrays como Foreign Keys

Algunas relaciones se implementan mediante **arrays de UUIDs** en lugar de tablas junction tradicionales o Foreign Keys formales. Esto es intencional por flexibilidad y rendimiento.

#### media_resources → modules/exercises

```sql
-- Tabla: educational_content.media_resources
CREATE TABLE educational_content.media_resources (
    id UUID PRIMARY KEY,
    used_in_modules UUID[],    -- Array de module IDs (relación implícita)
    used_in_exercises UUID[],  -- Array de exercise IDs (relación implícita)
    ...
);
```

**Tipo de Relación:** Many-to-Many via arrays

**Ventajas:**
- Mayor flexibilidad para asociar recursos a múltiples entidades
- Menos JOINs en consultas comunes
- Simplicidad en queries de "recursos usados en X"

**Desventajas:**
- No hay constraint FK nativo de PostgreSQL
- Integridad referencial debe validarse en capa de aplicación

**Uso común:**
```sql
-- Buscar recursos usados en un módulo específico
SELECT * FROM educational_content.media_resources
WHERE 'uuid-del-modulo' = ANY(used_in_modules);
```

---

#### modules.prerequisites → modules (self-referencing)

```sql
-- Tabla: educational_content.modules
CREATE TABLE educational_content.modules (
    id UUID PRIMARY KEY,
    prerequisites UUID[],  -- Array de module IDs requeridos (auto-referencia)
    ...
);
```

**Tipo de Relación:** Self-referencing Many-to-Many

**Propósito:** Define orden de módulos y dependencias de aprendizaje

**Ejemplo:**
- Módulo 3 "Descubrimientos" tiene prerequisites: [módulo-1-uuid, módulo-2-uuid]
- Un estudiante debe completar módulos 1 y 2 antes de acceder al 3

**Ventajas:**
- Estructura flexible para grafos de dependencias
- Facilita validaciones de "módulo desbloqueado"
- No requiere tabla junction adicional

**Validación en backend:**
```typescript
// Ejemplo: Verificar si usuario puede acceder a módulo
const canAccessModule = (moduleId: string, completedModules: string[]) => {
  const module = await getModule(moduleId);
  const prerequisites = module.prerequisites || [];

  return prerequisites.every(prereqId =>
    completedModules.includes(prereqId)
  );
};
```

---

#### classrooms.co_teachers → profiles

```sql
-- Tabla: social_features.classrooms
CREATE TABLE social_features.classrooms (
    id UUID PRIMARY KEY,
    teacher_id UUID,        -- Profesor principal (FK estándar)
    co_teachers UUID[],     -- Co-profesores adicionales (array, relación implícita)
    ...
);
```

**Tipo de Relación:** One-to-Many via array

**Propósito:** Múltiples profesores pueden co-gestionar un aula

**Diferencia con teacher_id:**
- `teacher_id` (FK formal): Profesor principal con permisos completos
- `co_teachers` (array): Profesores auxiliares con permisos limitados

**Ventajas:**
- Simplicidad: no requiere tabla `classroom_teachers` junction
- Queries rápidos: "¿qué aulas gestiono?" se resuelve con ANY()
- Flexible: agregar/remover co-teachers es actualización de array

**Nota de Implementación:**

⚠️ **Importante:** Estas relaciones via arrays NO tienen constraints FK nativos de PostgreSQL.

**Implicaciones:**
1. La integridad referencial debe validarse en la **capa de aplicación** (backend)
2. No hay CASCADE DELETE automático
3. Posibles UUIDs "huérfanos" si se eliminan registros referenciados
4. Considerar triggers o funciones de validación para integridad

**Estrategia de Validación Recomendada:**
- Backend valida existencia de UUIDs antes de insertar/actualizar arrays
- Limpieza periódica de UUIDs inválidos con jobs programados
- Logging de inconsistencias en `audit_logs`

**Ejemplo de validación:**
```typescript
// Validar que todos los UUIDs en array existen
const validateArrayForeignKeys = async (
  uuids: string[],
  table: string
) => {
  const existing = await db.query(
    `SELECT id FROM ${table} WHERE id = ANY($1)`,
    [uuids]
  );

  if (existing.length !== uuids.length) {
    throw new Error('Invalid foreign key in array');
  }
};
```

### Restricciones de Integridad

**Unique Constraints importantes:**
- `(user_id, module_id)` en `module_progress`
- `(user_id, achievement_id)` en `user_achievements`
- `(classroom_id, student_id)` en `classroom_members`
- `(user_id, tenant_id, role)` en `user_roles`
- `(user_id, tenant_id)` en `memberships`

**Check Constraints importantes:**
- `ml_coins >= 0` en `user_stats`
- `progress_percentage BETWEEN 0 AND 100`
- `rollout_percentage BETWEEN 0 AND 100` en `feature_flags`
- Email format validation con regex

---

## 4. Configuración de Zona Horaria

**Todas las tablas usan `TIMESTAMPTZ` con zona horaria de México:**
```sql
-- Función utilitaria
CREATE FUNCTION gamilit.now_mexico()
RETURNS TIMESTAMPTZ AS $$
BEGIN
    RETURN NOW() AT TIME ZONE 'America/Mexico_City';
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- Uso en defaults
created_at TIMESTAMPTZ DEFAULT gamilit.now_mexico()
```

---

## 5. Patrones de Diseño Implementados

### 5.1 Soft Delete Pattern
Implementado mediante campos `is_active` y `deleted_at` en lugar de DELETE físico.

### 5.2 Audit Trail Pattern
Tabla `audit_logs` captura todos los cambios con `old_values` y `new_values` en JSONB.

### 5.3 Multi-tenancy Pattern
Aislamiento de datos mediante `tenant_id` en todas las tablas principales.

### 5.4 Event Sourcing (Partial)
`ml_coins_transactions` funciona como ledger con balance_before/balance_after.

### 5.5 JSONB for Flexibility
Uso extensivo de JSONB para:
- Settings y configuraciones
- Metadata dinámica
- Contenido educativo estructurado
- Condiciones de achievements

---

## 6. Notas Importantes

### Convenciones de Nombrado
- Schemas: `snake_case`
- Tablas: `snake_case` en plural
- Columnas: `snake_case`
- ENUMs: `snake_case`
- Funciones: `snake_case()`

### Grados Escolares
La plataforma está diseñada para grados **6, 7 y 8** (primaria superior/secundaria).

### Materias
Enfoque principal en **Literatura** y **Ciencias** (especialmente física y biografías científicas).

### Contenido Temático
Los 5 módulos principales están centrados en la vida y obra de **Marie Curie**:
1. Biografía y contexto histórico
2. Descubrimientos científicos (radio, polonio)
3. Premios Nobel
4. Mujeres en la ciencia
5. Legado en física moderna

---

## 7. Archivos SQL de Referencia

### DDL Limpio (Clean DDL)
```
/home/isem/workspace/projects/glit/database/clean_ddl/
├── 00_prerequisites.sql           # Schemas y ENUMs
├── 01_auth_management_tables.sql  # Autenticación
├── 02_gamification_tables.sql     # Gamificación
├── 03_educational_content_tables.sql
├── 04_progress_tracking_tables.sql
├── 05_social_features_tables.sql
├── 06_content_management_tables.sql
├── 07_system_configuration_tables.sql
├── 08_audit_logging_tables.sql
├── 09_constraints_and_indexes.sql # Índices adicionales
├── 10_functions.sql               # Funciones de negocio
├── 11_triggers.sql                # Triggers
└── 12_rls_policies.sql            # Row Level Security
```

### Migraciones
```
/home/isem/workspace/projects/glit/database/migrations/
├── 001_auth_advanced_tables.sql
├── 002_admin_tables.sql
├── 003_add_exercise_types.sql
├── 004_missions_tables.sql
├── 005_teacher_tables.sql
├── 006_teacher_module_updates.sql
├── 007_notifications_table.sql
├── 008_admin_module_tables.sql
├── 009_create_leaderboards_views.sql
├── 010_update_notification_types.sql
├── 011_fix_enums_critical.sql
├── 012_validate_enums.sql
├── 013_hash_refresh_tokens_security_fix.sql
└── backfill-user-levels.sql
```

---

**Documento generado:** 2025-10-27
**Versión de base de datos:** PostgreSQL 14+
**Plataforma:** GLIT (Gamified Learning Interactive Toolkit)
