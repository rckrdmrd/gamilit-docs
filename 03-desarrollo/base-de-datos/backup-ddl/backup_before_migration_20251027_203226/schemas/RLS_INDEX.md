# RLS Policies - Índice de Navegación
**Base de datos:** glit_platform

---

## Resumen Rápido

- **Total políticas:** 41
- **Tablas con RLS:** 14
- **Schemas:** 8
- **Archivos generados:** 23

Ver: [RLS_POLICIES_SUMMARY.md](./RLS_POLICIES_SUMMARY.md) para documentación completa.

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

### 2. auth_management (4 policies)
**Ruta:** `/schemas/auth_management/rls-policies/`

- [01-enable-rls.sql](./auth_management/rls-policies/01-enable-rls.sql) - Solo profiles
- [02-policies.sql](./auth_management/rls-policies/02-policies.sql) - 4 políticas (SELECT + UPDATE)
- [03-grants.sql](./auth_management/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** profiles (única con RLS)

**Patrón:** Admin full access + user ownership (SELECT + UPDATE)

---

### 3. content_management (2 policies)
**Ruta:** `/schemas/content_management/rls-policies/`

- [01-enable-rls.sql](./content_management/rls-policies/01-enable-rls.sql) - 3 tablas
- [02-policies.sql](./content_management/rls-policies/02-policies.sql) - 2 políticas (marie_curie_content)
- [03-grants.sql](./content_management/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** content_templates, marie_curie_content, media_files

**Patrón:** Admin full access + published content visibility

---

### 4. educational_content (6 policies)
**Ruta:** `/schemas/educational_content/rls-policies/`

- [01-enable-rls.sql](./educational_content/rls-policies/01-enable-rls.sql) - 2 tablas
- [02-policies.sql](./educational_content/rls-policies/02-policies.sql) - 6 políticas (exercises + modules)
- [03-grants.sql](./educational_content/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** assessment_rubrics, media_resources (+ exercises, modules con políticas)

**Patrón:** Admin full access + active/published content visibility

---

### 5. gamification_system (10 policies)
**Ruta:** `/schemas/gamification_system/rls-policies/`

- [01-enable-rls.sql](./gamification_system/rls-policies/01-enable-rls.sql) - 4 tablas
- [02-policies.sql](./gamification_system/rls-policies/02-policies.sql) - 10 políticas (4 tablas)
- [03-grants.sql](./gamification_system/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** achievements, ml_coins_transactions, user_achievements, user_stats

**Patrón:** Admin full access + user ownership + system updates

**Especial:** user_stats_update_system permite actualizaciones automáticas por triggers

---

### 6. progress_tracking (9 policies) ⭐
**Ruta:** `/schemas/progress_tracking/rls-policies/`

- [01-enable-rls.sql](./progress_tracking/rls-policies/01-enable-rls.sql) - 1 tabla
- [02-policies.sql](./progress_tracking/rls-policies/02-policies.sql) - 9 políticas (exercise_attempts + module_progress)
- [03-grants.sql](./progress_tracking/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** learning_sessions (+ exercise_attempts, module_progress con políticas)

**Patrón:** Multi-rol complejo (Admin + Teacher + Student)

**Especial:** Profesores pueden ver progreso de sus estudiantes a través de classroom relationship

---

### 7. social_features (8 policies) ⭐
**Ruta:** `/schemas/social_features/rls-policies/`

- [01-enable-rls.sql](./social_features/rls-policies/01-enable-rls.sql) - 1 tabla
- [02-policies.sql](./social_features/rls-policies/02-policies.sql) - 8 políticas (classrooms + classroom_members)
- [03-grants.sql](./social_features/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** teams (+ classrooms, classroom_members con políticas)

**Patrón:** Multi-rol complejo (Admin + Teacher + Student)

**Especial:** Profesores gestionan (ALL) sus aulas y miembros

---

### 8. system_configuration (0 policies)
**Ruta:** `/schemas/system_configuration/rls-policies/`

- [01-enable-rls.sql](./system_configuration/rls-policies/01-enable-rls.sql) - 2 tablas
- [03-grants.sql](./system_configuration/rls-policies/03-grants.sql) - Permisos del schema

**Tablas:** feature_flags, system_settings

**Estado:** RLS habilitado pero SIN políticas definidas (acceso denegado por defecto)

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
PGPASSWORD='...' psql -h localhost -p 5432 -U glit_user -d glit_platform -c "
SELECT schemaname, tablename, policyname, cmd
FROM pg_policies
WHERE schemaname = 'progress_tracking'
ORDER BY tablename, policyname;"
```

### Aplicar todas las políticas de un schema
```bash
cd /home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/backup-ddl/gamilit_platform/schemas

# Ejemplo: progress_tracking
psql -U glit_user -d glit_platform -f progress_tracking/rls-policies/01-enable-rls.sql
psql -U glit_user -d glit_platform -f progress_tracking/rls-policies/02-policies.sql
psql -U glit_user -d glit_platform -f progress_tracking/rls-policies/03-grants.sql
```

### Verificar tablas con RLS habilitado
```bash
PGPASSWORD='...' psql -h localhost -p 5432 -U glit_user -d glit_platform -c "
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

**Generado:** 2025-10-27
**Base de datos:** glit_platform
**Usuario:** glit_user
