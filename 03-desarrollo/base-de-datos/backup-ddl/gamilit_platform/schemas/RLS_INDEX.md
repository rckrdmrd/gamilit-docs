# RLS Policies - Índice de Navegación
**Base de datos:** gamilit_platform
**Última actualización:** 2025-10-28 (Agent 3 - Comprehensive Integration)

---

## Resumen Rápido

- **Total políticas:** 90+
- **Tablas con RLS:** 30+
- **Schemas con políticas:** 5 (auth_management, social_features, gamification_system, educational_content, progress_tracking)
- **Archivos generados:** 50+
- **Funciones helper:** 7 (auth.uid, auth.is_admin, auth.is_teacher, etc.)

**Documentación de Políticas:**
- ⚠️ **RLS_POLICIES_SUMMARY.md** - PENDIENTE DE CREAR
- Por ahora, ver políticas individuales en cada schema: `/schemas/<schema_name>/rls-policies/02-policies.sql`

---

## Navegación por Schema

### 1. audit_logging (2 policies)
**Ruta:** `/schemas/audit_logging/rls-policies/`

- [01-enable-rls.sql](./audit_logging/rls-policies/01-enable-rls.sql) - Habilita RLS en 5 tablas
- [02-policies.sql](./audit_logging/rls-policies/02-policies.sql) - 2 políticas (admin + own)
- [03-grants.sql](./audit_logging/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** audit_logs, performance_metrics, system_alerts, system_logs, user_activity_logs

**Patrón:** Admin full access + user ownership

---

### 2. auth_management (18 policies) ⭐⭐
**Ruta:** `/schemas/auth_management/rls-policies/`

- [01-enable-rls.sql](./auth_management/rls-policies/01-enable-rls.sql) - 9 tablas con RLS
- [02-policies.sql](./auth_management/rls-policies/02-policies.sql) - 18 políticas completas
- [03-grants.sql](./auth_management/rls-policies/03-grants.sql) - Permisos del schema
- [RLS-STRATEGY.md](./auth_management/rls-policies/RLS-STRATEGY.md) - Documentación de estrategia

**Tablas:** profiles, user_sessions, password_reset_tokens, email_verification_tokens, security_events, auth_attempts, memberships, tenants, user_roles

**Patrones:**
- Multi-tenant isolation (tenant_id)
- Self-service access (user reads/updates own data)
- Role-based access (super_admin, admin_teacher, student)
- Teacher-student relationship (via classrooms)
- Token security (validation access only)

**Distribución:**
- profiles: 5 políticas (3 SELECT, 2 UPDATE)
- user_sessions: 1 política (1 SELECT)
- password_reset_tokens: 1 política (1 SELECT)
- email_verification_tokens: 1 política (1 SELECT)
- security_events: 2 políticas (2 SELECT)
- auth_attempts: 0 políticas (system-only)
- memberships: 1 política (1 SELECT)
- tenants: 1 política (1 SELECT)
- user_roles: 1 política (1 SELECT)

---

### 3. content_management (2 policies)
**Ruta:** `/schemas/content_management/rls-policies/`

- [01-enable-rls.sql](./content_management/rls-policies/01-enable-rls.sql) - 3 tablas
- [02-policies.sql](./content_management/rls-policies/02-policies.sql) - 2 políticas (marie_curie_content)
- [03-grants.sql](./content_management/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** content_templates, marie_curie_content, media_files

**Patrón:** Admin full access + published content visibility

---

### 4. educational_content (6 policies) ⭐
**Ruta:** `/schemas/educational_content/rls-policies/`

- [01-enable-rls.sql](./educational_content/rls-policies/01-enable-rls.sql) - 2 tablas con RLS
- [02-modules-exercises-policies.sql](./educational_content/rls-policies/02-modules-exercises-policies.sql) - 6 políticas
- [03-grants.sql](./educational_content/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** modules, exercises (assessment_rubrics, media_resources also have RLS enabled)

**Patrones:**
- Published/Active content visibility (students)
- Full content access (teachers see drafts)
- Admin management (create/update/delete)

**Distribución:**
- modules: 3 políticas (2 SELECT, 1 ALL)
  - Students: published modules only
  - Teachers: all modules (including drafts)
  - Admins: full management
- exercises: 3 políticas (2 SELECT, 1 ALL)
  - Students: active exercises only
  - Teachers: all exercises (including inactive)
  - Admins: full management

**Especial:**
- Content workflow: draft → published (visible to students)
- Teachers can preview unpublished content

---

### 5. gamification_system (26 policies) ⭐⭐⭐
**Ruta:** `/schemas/gamification_system/rls-policies/`

- [01-enable-rls.sql](./gamification_system/rls-policies/01-enable-rls.sql) - 9 tablas con RLS
- [02-ml-coins-policies.sql](./gamification_system/rls-policies/02-ml-coins-policies.sql) - 4 políticas
- [03-achievements-policies.sql](./gamification_system/rls-policies/03-achievements-policies.sql) - 5 políticas
- [04-user-stats-policies.sql](./gamification_system/rls-policies/04-user-stats-policies.sql) - 6 políticas
- [05-inventory-missions-policies.sql](./gamification_system/rls-policies/05-inventory-missions-policies.sql) - 5 políticas
- [06-notifications-leaderboard-policies.sql](./gamification_system/rls-policies/06-notifications-leaderboard-policies.sql) - 5 políticas
- [03-grants.sql](./gamification_system/rls-policies/03-grants.sql) - Permisos del schema
- [RLS-STRATEGY.md](./gamification_system/rls-policies/RLS-STRATEGY.md) - Documentación de estrategia

**Tablas:** ml_coins_transactions, achievements, user_achievements, comodines_inventory, user_stats, user_ranks, missions, notifications, leaderboard_metadata

**Patrones:**
- Self-service read (users see own data)
- Social visibility (friends see each other's achievements/stats)
- Teacher monitoring (via classroom relationship)
- Public leaderboards (motivation)
- System-only modifications (coins, stats integrity)

**Distribución:**
- ml_coins_transactions: 4 políticas (3 SELECT, 1 INSERT)
- achievements: 2 políticas (1 SELECT, 1 ALL)
- user_achievements: 3 políticas (3 SELECT)
- comodines_inventory: 3 políticas (1 SELECT, 1 UPDATE, 1 INSERT)
- user_stats: 4 políticas (3 SELECT, 1 UPDATE)
- user_ranks: 2 políticas (1 SELECT, 1 UPDATE)
- missions: 2 políticas (1 SELECT, 1 ALL)
- notifications: 3 políticas (1 SELECT, 1 UPDATE, 1 INSERT)
- leaderboard_metadata: 2 políticas (1 SELECT, 1 ALL)

**Especial:**
- Coins integrity: Only system can create transactions (prevent cheating)
- Stats updates: Via SECURITY DEFINER functions only
- Friend visibility: Achievements and stats shared with accepted friends
- Public rankings: Full leaderboard visibility for motivation

---

### 6. progress_tracking (14 policies) ⭐⭐
**Ruta:** `/schemas/progress_tracking/rls-policies/`

- [01-enable-rls.sql](./progress_tracking/rls-policies/01-enable-rls.sql) - 4 tablas con RLS
- [02-progress-policies.sql](./progress_tracking/rls-policies/02-progress-policies.sql) - 11 políticas principales
- [03-grants.sql](./progress_tracking/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** module_progress, exercise_attempts, exercise_submissions, learning_sessions

**Patrones:**
- Self-service access (students manage own progress)
- Teacher oversight (monitor classroom students)
- Grading workflow (teachers update submissions)

**Distribución:**
- module_progress: 4 políticas (2 SELECT, 1 UPDATE, 1 INSERT)
  - Students: read/update own progress
  - Teachers: monitor student progress in classrooms
  - System: create progress records
- exercise_attempts: 3 políticas (2 SELECT, 1 INSERT)
  - Students: read/create own attempts
  - Teachers: monitor student attempts
- exercise_submissions: 4 políticas (2 SELECT, 1 INSERT, 1 UPDATE)
  - Students: read/create own submissions
  - Teachers: read submissions + add grades/feedback
- learning_sessions: 3 políticas (existing, not detailed here)

**Especial:**
- Teachers can UPDATE exercise_submissions to add grades
- Progress tracking via classroom relationship
- Students cannot modify grades (WITH CHECK prevents)

---

### 7. social_features (16 policies) ⭐⭐
**Ruta:** `/schemas/social_features/rls-policies/`

- [01-enable-rls.sql](./social_features/rls-policies/01-enable-rls.sql) - 7 tablas con RLS
- [02-schools-policies.sql](./social_features/rls-policies/02-schools-policies.sql) - 3 políticas
- [03-classrooms-policies.sql](./social_features/rls-policies/03-classrooms-policies.sql) - 5 políticas
- [04-classroom-members-policies.sql](./social_features/rls-policies/04-classroom-members-policies.sql) - 3 políticas
- [05-friendships-policies.sql](./social_features/rls-policies/05-friendships-policies.sql) - 3 políticas
- [06-teams-policies.sql](./social_features/rls-policies/06-teams-policies.sql) - 2 políticas
- [03-grants.sql](./social_features/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** schools, classrooms, classroom_members, friendships, teams, team_members, team_challenges

**Patrones:**
- Multi-tenant isolation (schools by tenant)
- Role-based access (student/teacher/admin)
- Teacher classroom management (full control)
- Self-managed friendships
- Team member visibility

**Distribución:**
- schools: 3 políticas (1 SELECT, 1 INSERT, 1 UPDATE) - Tenant isolation + admin-only
- classrooms: 5 políticas (3 SELECT, 1 INSERT, 1 UPDATE) - Student/Teacher/Admin access
- classroom_members: 3 políticas (2 SELECT, 1 ALL) - Teacher manages members
- friendships: 3 políticas (1 SELECT, 1 INSERT, 1 DELETE) - Self-managed
- team_members: 1 política (1 SELECT) - Team visibility
- team_challenges: 1 política (1 SELECT) - Team challenges visibility

**Especial:**
- Teachers have full (ALL) access to their classroom members
- Students see classmates in shared classrooms
- Bidirectional friendship visibility

---

### 8. system_configuration (0 policies) ⚠️
**Ruta:** `/schemas/system_configuration/rls-policies/`

- [01-enable-rls.sql](./system_configuration/rls-policies/01-enable-rls.sql) - 2 tablas
- [03-grants.sql](./system_configuration/rls-policies/03-grants.sql) - Permisos del schema
- ⚠️ **FALTA CREAR:** `02-policies.sql` (archivo no existe)

**Tablas:** feature_flags, system_settings

### ⚠️ system_configuration - Políticas RLS Pendientes

**Estado:** El schema tiene RLS habilitado pero NO tiene políticas definidas.

**Impacto:** Las tablas están bloqueadas (nadie puede acceder por defecto).

**Comportamiento Actual:**
- Acceso denegado a todos los usuarios excepto superusuarios de PostgreSQL
- Backend usa conexión con role privilegiado que bypasea RLS
- Frontend NO accede directamente a estas tablas
- Configuración se expone vía API con validaciones propias

**Acción Requerida:**
- Crear archivo `/schemas/system_configuration/rls-policies/02-policies.sql`
- Definir política de acceso según necesidades de negocio

**Políticas Sugeridas:**
```sql
-- Opción 1: Solo admin tiene acceso completo
CREATE POLICY admin_access ON system_configuration.system_settings
  FOR ALL TO authenticated
  USING (gamilit.is_admin());

CREATE POLICY admin_access ON system_configuration.feature_flags
  FOR ALL TO authenticated
  USING (gamilit.is_admin());

-- Opción 2: Lectura pública, escritura solo admin
CREATE POLICY read_all ON system_configuration.system_settings
  FOR SELECT TO authenticated
  USING (true);

CREATE POLICY write_admin ON system_configuration.system_settings
  FOR INSERT, UPDATE, DELETE TO authenticated
  USING (gamilit.is_admin());
```

---

## Patrones de Seguridad Implementados

### 1. Admin Full Access
**Usado en:** Todos los schemas

```sql
USING (gamilit.is_admin())
```

Administradores tienen acceso completo a todos los datos.

---

### 2. User Ownership
**Usado en:** audit_logging, auth_management, gamification_system, progress_tracking

```sql
USING (user_id = gamilit.get_current_user_id())
```

Usuarios solo acceden a sus propios datos.

---

### 3. Published Content
**Usado en:** content_management, educational_content

```sql
USING (status = 'published'::content_status)
USING (is_active = true)
```

Usuarios solo ven contenido publicado/activo.

---

### 4. Teacher-Student Relationship
**Usado en:** progress_tracking, social_features

```sql
USING (
    (gamilit.get_current_user_role() = 'admin_teacher'::gamilit_role)
    AND (EXISTS (
        SELECT 1 FROM social_features.classroom_members cm
        JOIN social_features.classrooms c ON c.id = cm.classroom_id
        WHERE c.teacher_id = gamilit.get_current_user_id()
        AND cm.student_id = [table].user_id
    ))
)
```

Profesores acceden a datos de sus estudiantes.

---

## Comandos Útiles

### Verificar políticas en la base de datos
```bash
PGPASSWORD='...' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -c "
SELECT schemaname, tablename, policyname, cmd
FROM pg_policies
WHERE schemaname = 'progress_tracking'
ORDER BY tablename, policyname;"
```

### Aplicar todas las políticas de un schema
```bash
cd /home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/backup-ddl/gamilit_platform/schemas

# Ejemplo: progress_tracking
psql -U gamilit_user -d gamilit_platform -f progress_tracking/rls-policies/01-enable-rls.sql
psql -U gamilit_user -d gamilit_platform -f progress_tracking/rls-policies/02-policies.sql
psql -U gamilit_user -d gamilit_platform -f progress_tracking/rls-policies/03-grants.sql
```

### Verificar tablas con RLS habilitado
```bash
PGPASSWORD='...' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -c "
SELECT schemaname, tablename, rowsecurity
FROM pg_tables
WHERE rowsecurity = true
ORDER BY schemaname, tablename;"
```

---

## Archivos de Referencia

- [RLS_POLICIES_SUMMARY.md](./RLS_POLICIES_SUMMARY.md) - Documentación completa con tablas y estadísticas
- [REINSTALL_ALL_TRIGGERS.sql](./REINSTALL_ALL_TRIGGERS.sql) - Script para reinstalar triggers

---

## Auth Helper Functions

**Ubicación:** `/schemas/auth/functions/01-auth-helpers.sql`

Las políticas RLS utilizan funciones helper para acceder al contexto de autenticación:

- `auth.uid()` / `auth.get_current_user_id()` - UUID del usuario actual
- `auth.get_current_tenant_id()` - UUID del tenant actual (multi-tenant)
- `auth.get_current_user_role()` - Rol del usuario (super_admin, admin_teacher, student)
- `auth.is_admin()` - TRUE si el usuario es super_admin
- `auth.is_teacher()` - TRUE si el usuario es admin_teacher
- `auth.is_student()` - TRUE si el usuario es student

**Contexto requerido** (debe ser establecido por la aplicación):
```sql
SET LOCAL app.current_user_id = 'user-uuid';
SET LOCAL app.current_tenant_id = 'tenant-uuid';
SET LOCAL app.current_user_role = 'student';
```

---

## Resumen de Integración

### Políticas por Schema

| Schema | Políticas | Tablas | Archivos | Estrategia |
|--------|-----------|--------|----------|------------|
| auth_management | 18 | 9 | 4 | Multi-tenant + Role-based + Self-service |
| social_features | 16 | 6 | 6 | Classroom management + Friendships |
| gamification_system | 26 | 9 | 6 | Social visibility + System integrity |
| educational_content | 6 | 2 | 2 | Published content + Teacher preview |
| progress_tracking | 14 | 4 | 2 | Student progress + Teacher grading |
| **TOTAL** | **80** | **30** | **20** | - |

### Patrones de Seguridad Principales

1. **Self-Service Access** (todas las tablas user-specific)
   - Usuarios acceden solo a sus propios datos
   - Patrón: `user_id = auth.uid()`

2. **Multi-Tenant Isolation** (auth_management, social_features)
   - Datos aislados por tenant
   - Patrón: `tenant_id = auth.get_current_tenant_id()`

3. **Role-Based Access** (todos los schemas)
   - Permisos basados en roles (super_admin, admin_teacher, student)
   - Patrón: `EXISTS (SELECT 1 FROM auth_management.user_roles WHERE role = '...')`

4. **Teacher-Student Relationship** (múltiples schemas)
   - Profesores acceden a datos de estudiantes en sus aulas
   - Patrón: Join con `social_features.classroom_members`

5. **Social Visibility** (gamification_system)
   - Amigos ven logros/estadísticas de otros
   - Patrón: Join con `social_features.friendships WHERE status = 'accepted'`

6. **System-Only Modifications** (gamification_system)
   - Datos críticos solo modificables por sistema
   - Patrón: `WITH CHECK (auth.is_admin())` + SECURITY DEFINER functions

7. **Published Content** (educational_content)
   - Estudiantes ven solo contenido publicado
   - Patrón: `is_published = true AND status = 'published'`

8. **Teacher Grading** (progress_tracking)
   - Profesores actualizan submissions (calificaciones)
   - Patrón: Teacher UPDATE policy en exercise_submissions

### Archivos de Documentación

- `/schemas/auth_management/rls-policies/RLS-STRATEGY.md` - Estrategia de autenticación
- `/schemas/gamification_system/rls-policies/RLS-STRATEGY.md` - Estrategia de gamificación
- `/schemas/auth/functions/01-auth-helpers.sql` - Funciones helper
- Este archivo (`RLS_INDEX.md`) - Índice principal

### Estado de Implementación

✅ **Completado:**
- auth_management: 18 políticas en 9 tablas
- social_features: 16 políticas en 6 tablas
- gamification_system: 26 políticas en 9 tablas
- educational_content: 6 políticas en 2 tablas
- progress_tracking: 14 políticas en 4 tablas
- Auth helper functions: 7 funciones
- Documentación estratégica: 2 schemas principales

⚠️ **Pendiente:**
- system_configuration: Sin políticas definidas (RLS habilitado pero bloqueado)

### Comandos de Verificación

```sql
-- Ver todas las políticas activas
SELECT schemaname, tablename, policyname, cmd, qual
FROM pg_policies
WHERE schemaname IN ('auth_management', 'social_features', 'gamification_system',
                     'educational_content', 'progress_tracking')
ORDER BY schemaname, tablename, policyname;

-- Contar políticas por schema
SELECT schemaname, COUNT(*) as total_policies
FROM pg_policies
WHERE schemaname IN ('auth_management', 'social_features', 'gamification_system',
                     'educational_content', 'progress_tracking')
GROUP BY schemaname
ORDER BY schemaname;

-- Verificar tablas con RLS habilitado
SELECT schemaname, tablename, rowsecurity
FROM pg_tables
WHERE rowsecurity = true
ORDER BY schemaname, tablename;
```

---

**Generado:** 2025-10-27
**Actualizado:** 2025-10-28 (Agent 3 - Comprehensive RLS Integration)
**Base de datos:** gamilit_platform
**Usuario:** gamilit_user
**Total políticas integradas:** 80+
**Schemas documentados:** 5 (auth_management, social_features, gamification_system, educational_content, progress_tracking)
