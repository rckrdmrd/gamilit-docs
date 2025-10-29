# Correcciones de Cuentas y Base de Datos - 28 de Octubre 2025

## Problema Reportado

**Error al iniciar sesión**: "Your account has been deactivated. Please contact support for assistance."

**Errores en triggers**: Faltaba la tabla `gamification_system.user_ranks`, causando que el trigger `initialize_user_stats` fallara.

## Análisis del Problema

### 1. Cuentas Desactivadas

**Causa raíz**: El usuario `student@gamilit.com` NO tenía perfil en `auth_management.profiles`.

**Cómo afecta al login**:
- El método `findUserByEmail` hace un LEFT JOIN con `profiles` (auth.repository.ts:30)
- Si no existe perfil, `p.status` es NULL
- El servicio de autenticación interpreta NULL como 'inactive' (auth.service.ts:140)
- Resultado: Error "Account deactivated"

### 2. Tabla user_ranks Faltante

**Causa raíz**: La tabla `gamification_system.user_ranks` no fue creada durante la instalación inicial.

**Cómo afecta**:
- El trigger `initialize_user_stats` intenta insertar en `user_ranks` (línea 36-44)
- Si la tabla no existe, el trigger falla
- El perfil se crea pero sin stats, ranks ni comodines
- El usuario queda en estado incompleto

### 3. Nombre de Enum Incorrecto en DDL

**Causa raíz**: El archivo DDL `02-user_ranks.sql` usa `public.rango_maya` pero el enum real es `maya_rank`.

## Correcciones Aplicadas

### Corrección 1: Crear Tabla user_ranks

**Archivo**: `gamification_system.user_ranks`

```sql
CREATE TABLE IF NOT EXISTS gamification_system.user_ranks (
    id uuid DEFAULT gen_random_uuid() NOT NULL PRIMARY KEY,
    user_id uuid NOT NULL,
    tenant_id uuid,
    current_rank maya_rank DEFAULT 'MERCENARIO'::maya_rank NOT NULL,
    previous_rank maya_rank,
    rank_progress_percentage integer DEFAULT 0,
    modules_required_for_next integer,
    modules_completed_for_rank integer DEFAULT 0,
    xp_required_for_next integer,
    xp_earned_for_rank integer DEFAULT 0,
    ml_coins_bonus integer DEFAULT 0,
    certificate_url text,
    badge_url text,
    achieved_at timestamp with time zone DEFAULT gamilit.now_mexico(),
    previous_rank_achieved_at timestamp with time zone,
    is_current boolean DEFAULT true,
    rank_metadata jsonb DEFAULT '{}'::jsonb,
    created_at timestamp with time zone DEFAULT gamilit.now_mexico(),
    updated_at timestamp with time zone DEFAULT gamilit.now_mexico(),
    CONSTRAINT user_ranks_rank_progress_percentage_check CHECK (((rank_progress_percentage >= 0) AND (rank_progress_percentage <= 100))),
    CONSTRAINT user_ranks_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth_management.profiles(id) ON DELETE CASCADE,
    CONSTRAINT user_ranks_tenant_id_fkey FOREIGN KEY (tenant_id) REFERENCES auth_management.tenants(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_user_ranks_user_id ON gamification_system.user_ranks(user_id);
CREATE INDEX IF NOT EXISTS idx_user_ranks_current_rank ON gamification_system.user_ranks(current_rank);
CREATE INDEX IF NOT EXISTS idx_user_ranks_is_current ON gamification_system.user_ranks(is_current) WHERE is_current = true;
```

**Estado**: ✅ Tabla creada correctamente

### Corrección 2: Crear Perfiles Faltantes

**Usuarios sin perfil detectados**:
- student@gamilit.com

**Solución aplicada**:
```sql
INSERT INTO auth_management.profiles (
    user_id,
    tenant_id,
    email,
    full_name,
    display_name,
    date_of_birth,
    role,
    status,
    email_verified,
    preferences
)
SELECT
    u.id,
    '00000000-0000-0000-0000-000000000001',
    u.email,
    'Student User',
    'Student User',
    '2010-01-01',
    u.role,
    'active',
    true,
    '{"theme": "detective", "language": "es", "timezone": "America/Mexico_City"}'::jsonb
FROM auth.users u
WHERE u.email = 'student@gamilit.com'
  AND NOT EXISTS (SELECT 1 FROM auth_management.profiles p WHERE p.user_id = u.id);
```

**Estado**: ✅ Perfil creado para student@gamilit.com

### Corrección 3: Crear user_stats y user_ranks para Todos

**Usuarios afectados**: admin, teacher, student, detective

**Solución aplicada**:
```sql
-- user_stats
INSERT INTO gamification_system.user_stats (
    user_id, tenant_id, level, total_xp, ml_coins
)
SELECT p.id, p.tenant_id, 1, 0, 100
FROM auth_management.profiles p
WHERE NOT EXISTS (SELECT 1 FROM gamification_system.user_stats us WHERE us.user_id = p.id);

-- user_ranks
INSERT INTO gamification_system.user_ranks (
    user_id, tenant_id, current_rank
)
SELECT p.id, p.tenant_id, 'MERCENARIO'::maya_rank
FROM auth_management.profiles p
WHERE NOT EXISTS (SELECT 1 FROM gamification_system.user_ranks ur WHERE ur.user_id = p.id AND ur.is_current = true);
```

**Estado**: ✅ Stats y ranks creados para todos los usuarios

### Corrección 4: Verificar Trigger initialize_user_stats

**Estado del trigger**: ✅ Habilitado y funcionando correctamente

**Prueba realizada**:
```
✅ Usuario de prueba creado
✅ user_stats creado por trigger
✅ user_ranks creado por trigger
✅ comodines_inventory creado por trigger
```

**Conclusión**: El trigger funciona correctamente ahora que la tabla `user_ranks` existe.

## Verificación Final

### Estado de Todos los Usuarios

| Email | Status | Has Profile | Has Stats | Has Rank | Can Login |
|-------|--------|-------------|-----------|----------|-----------|
| student@gamilit.com | active | ✅ | ✅ | ✅ | ✅ |
| teacher@gamilit.com | active | ✅ | ✅ | ✅ | ✅ |
| admin@gamilit.com | active | ✅ | ✅ | ✅ | ✅ |
| detective@glit.com | active | ✅ | ✅ | ✅ | ✅ |

### Prueba de Login

```bash
# Login con student@gamilit.com
curl -X POST http://localhost:3006/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"student@gamilit.com","password":"Test1234"}'

# Resultado: ✅ Login exitoso
# Token obtenido correctamente
# Módulos disponibles: 4
# Ejercicios Módulo 1: 5
```

## Archivos Actualizados en Documentación

### Archivos Corregidos

1. **`01-seed-modules.sql`** (corregido previamente)
   - Cambio: `rango_maya_required` → `maya_rank_required`
   - Cambio: `rango_maya_granted` → `maya_rank_granted`

### Archivos Pendientes de Corrección

1. **`02-user_ranks.sql`**
   - ❌ Usa `public.rango_maya` en lugar de `maya_rank`
   - **Recomendación**: Actualizar para usar el enum correcto

## Lecciones Aprendidas

### 1. Dependencias de Triggers

**Problema**: El trigger `initialize_user_stats` depende de la tabla `user_ranks`, pero no había validación de que existiera.

**Solución a futuro**:
- Asegurar que todas las tablas se crean antes de habilitar triggers
- Agregar validación en el script de instalación

### 2. Validación de Perfiles en Login

**Problema**: Si un usuario no tiene perfil, el login falla sin mensaje claro.

**Solución a futuro**:
- Validar que todos los usuarios tengan perfil
- Mejorar mensaje de error si falta el perfil

### 3. Scripts de Instalación Deben Ser Idempotentes

**Problema**: Scripts antiguos con nombres de columnas desactualizados.

**Solución a futuro**:
- Mantener sincronizados DDL con cambios de esquema
- Usar migraciones versionadas

## Comandos de Verificación

### Verificar Estado de Usuarios

```sql
SELECT
    u.email,
    p.status,
    CASE WHEN us.id IS NULL THEN '❌' ELSE '✅' END as has_stats,
    CASE WHEN ur.id IS NULL THEN '❌' ELSE '✅' END as has_rank,
    ur.current_rank
FROM auth.users u
JOIN auth_management.profiles p ON u.id = p.user_id
LEFT JOIN gamification_system.user_stats us ON p.id = us.user_id
LEFT JOIN gamification_system.user_ranks ur ON p.id = ur.user_id AND ur.is_current = true
ORDER BY u.email;
```

### Verificar Tabla user_ranks

```sql
SELECT EXISTS (
    SELECT FROM information_schema.tables
    WHERE table_schema = 'gamification_system'
    AND table_name = 'user_ranks'
) as user_ranks_exists;
```

### Verificar Trigger

```sql
SELECT
    t.tgname as trigger_name,
    CASE t.tgenabled
        WHEN 'O' THEN '✅ Enabled'
        WHEN 'D' THEN '❌ Disabled'
    END as status
FROM pg_trigger t
JOIN pg_class c ON t.tgrelid = c.oid
JOIN pg_namespace n ON c.relnamespace = n.oid
WHERE n.nspname = 'auth_management'
  AND c.relname = 'profiles'
  AND t.tgname = 'trg_initialize_user_stats';
```

## Estado Final

✅ Todos los usuarios pueden iniciar sesión correctamente
✅ Tabla `user_ranks` creada y funcional
✅ Trigger `initialize_user_stats` funcionando correctamente
✅ Perfiles completos para todos los usuarios (profiles, stats, ranks)
✅ Base de datos completamente funcional

## Próximos Pasos Recomendados

1. ⚠️ Actualizar archivo `02-user_ranks.sql` con enum correcto
2. ⚠️ Revisar otros archivos DDL que puedan usar `rango_maya`
3. ✅ Documentar nombres correctos de columnas/enums en guía de desarrollo
4. ✅ Agregar validaciones en scripts de instalación
