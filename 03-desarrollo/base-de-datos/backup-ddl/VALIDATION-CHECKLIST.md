# Checklist de Validación - Base de Datos Gamilit

## 📋 Validación Post-Deploy

Usar este checklist después de ejecutar `install-all.sh` o recrear la base de datos.

### ✅ 1. Estructura de Base de Datos

```bash
# Verificar schemas creados
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name NOT IN ('pg_catalog', 'information_schema', 'pg_toast')
ORDER BY schema_name;"
```

**Esperado:** Al menos 10 schemas (auth, auth_management, audit_logging, content_management, educational_content, gamification_system, gamilit, progress_tracking, social_features, system_configuration)

### ✅ 2. Tablas Creadas

```bash
# Contar tablas por schema
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT schemaname, COUNT(*) as table_count
FROM pg_tables
WHERE schemaname NOT IN ('pg_catalog', 'information_schema')
GROUP BY schemaname
ORDER BY schemaname;"
```

**Esperado:** Mínimo 40-50 tablas distribuidas en los schemas

### ✅ 3. Funciones Críticas

```bash
# Verificar función de inicialización
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT proname, pg_get_functiondef(p.oid)
FROM pg_proc p
JOIN pg_namespace n ON p.pronamespace = n.oid
WHERE n.nspname = 'gamilit'
  AND p.proname = 'initialize_user_stats';"
```

**Verificar:**
- La función debe usar `NEW.user_id` (NO `NEW.id`)
- Debe incluir `ON CONFLICT (user_id) DO NOTHING`

### ✅ 4. Triggers Activos

```bash
# Verificar trigger de inicialización
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT
  t.tgname as trigger_name,
  CASE t.tgenabled
    WHEN 'O' THEN 'Enabled'
    WHEN 'D' THEN 'Disabled'
  END as status,
  c.relname as table_name
FROM pg_trigger t
JOIN pg_class c ON t.tgrelid = c.oid
JOIN pg_namespace n ON c.relnamespace = n.oid
WHERE n.nspname = 'auth_management'
  AND c.relname = 'profiles'
  AND t.tgname = 'trg_initialize_user_stats';"
```

**Esperado:**
- trigger_name: `trg_initialize_user_stats`
- status: `Enabled`
- table_name: `profiles`

### ✅ 5. Datos Seed Cargados

```bash
# Verificar seeds básicos
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT
  'Users' as table_name,
  COUNT(*) as records
FROM auth.users WHERE deleted_at IS NULL

UNION ALL

SELECT
  'Modules',
  COUNT(*)
FROM educational_content.modules

UNION ALL

SELECT
  'Exercises',
  COUNT(*)
FROM educational_content.exercises

UNION ALL

SELECT
  'Ranks (Maya)',
  COUNT(*)
FROM gamification_system.maya_ranks

UNION ALL

SELECT
  'Achievements',
  COUNT(*)
FROM gamification_system.achievements;"
```

**Esperado:**
- Users: Al menos 3 (student, teacher, admin)
- Modules: Al menos 4
- Exercises: Al menos 11
- Ranks (Maya): 7 (MERCENARIO a KUKULKAN)
- Achievements: Variable (según seeds cargados)

### ✅ 6. Integridad de Foreign Keys

```bash
# Verificar que no hay registros huérfanos en user_stats
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT
  'Orphan user_stats' as issue,
  COUNT(*) as count
FROM gamification_system.user_stats us
LEFT JOIN auth.users u ON us.user_id = u.id
WHERE u.id IS NULL

UNION ALL

SELECT
  'Orphan user_ranks',
  COUNT(*)
FROM gamification_system.user_ranks ur
LEFT JOIN auth.users u ON ur.user_id = u.id
WHERE u.id IS NULL;"
```

**Esperado:** Ambos counts deben ser 0

### ✅ 7. Test de Inicialización de Usuario

```bash
# Crear usuario de prueba
curl -X POST http://localhost:3006/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "validation-test@gamilit.com",
    "password": "Test1234!",
    "firstName": "Validation",
    "lastName": "Test",
    "role": "student"
  }'
```

Luego verificar:

```bash
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT
  u.email,
  CASE WHEN us.id IS NOT NULL THEN '✓' ELSE '✗' END as has_stats,
  CASE WHEN ur.id IS NOT NULL THEN '✓' ELSE '✗' END as has_rank,
  CASE WHEN ci.id IS NOT NULL THEN '✓' ELSE '✗' END as has_inventory,
  us.level,
  us.ml_coins,
  ur.current_rank
FROM auth.users u
LEFT JOIN gamification_system.user_stats us ON u.id = us.user_id
LEFT JOIN gamification_system.user_ranks ur ON u.id = ur.user_id AND ur.is_current = true
LEFT JOIN gamification_system.comodines_inventory ci ON u.id = ci.user_id
WHERE u.email = 'validation-test@gamilit.com';"
```

**Esperado:**
- has_stats: ✓
- has_rank: ✓
- has_inventory: ✓
- level: 1
- ml_coins: 100
- current_rank: MERCENARIO

### ✅ 8. Permisos RLS

```bash
# Verificar políticas RLS en tablas críticas
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT
  schemaname,
  tablename,
  COUNT(*) as policy_count
FROM pg_policies
WHERE schemaname IN ('auth', 'auth_management', 'gamification_system', 'educational_content')
GROUP BY schemaname, tablename
ORDER BY schemaname, tablename;"
```

**Verificar:** Que tablas sensibles tengan políticas RLS configuradas

### ✅ 9. Extensiones PostgreSQL

```bash
# Verificar extensiones instaladas
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT extname, extversion
FROM pg_extension
WHERE extname IN ('uuid-ossp', 'pgcrypto');"
```

**Esperado:**
- uuid-ossp: instalada
- pgcrypto: instalada

### ✅ 10. Índices Críticos

```bash
# Verificar índices en tablas principales
PGPASSWORD='<pass>' psql -h <host> -U gamilit_user -d gamilit_platform -c "
SELECT
  schemaname,
  tablename,
  indexname
FROM pg_indexes
WHERE schemaname = 'gamification_system'
  AND tablename IN ('user_stats', 'user_ranks')
ORDER BY tablename, indexname;"
```

**Verificar:** Que existan índices en:
- user_stats.user_id
- user_ranks.user_id
- user_ranks.current_rank

---

## 🔴 Problemas Conocidos y Soluciones

### Problema: Usuario sin gamificación

**Síntoma:** Nuevo usuario no tiene stats/ranks

**Diagnóstico:**
```sql
SELECT pg_get_functiondef(p.oid)::text LIKE '%NEW.user_id%'
FROM pg_proc p
JOIN pg_namespace n ON p.pronamespace = n.oid
WHERE n.nspname = 'gamilit'
  AND p.proname = 'initialize_user_stats';
```

**Esperado:** true (debe usar NEW.user_id, no NEW.id)

**Solución:** Ejecutar `fix-existing-users-gamification.sql`

### Problema: Misiones no se crean

**Causa:** Las misiones se crean en el primer login, no en el registro

**Verificación:**
```sql
-- Login una vez con el usuario, luego verificar:
SELECT user_id, mission_type, COUNT(*)
FROM gamification_system.missions
WHERE user_id = '<user-id>'
GROUP BY user_id, mission_type;
```

**Esperado:** 3 daily, 5 weekly

---

## 📊 Reporte de Validación

### Fecha: __________
### Ambiente: [ ] Dev [ ] Staging [ ] Prod
### Ejecutado por: __________

| Check | Status | Notas |
|-------|--------|-------|
| 1. Schemas | ⬜ | |
| 2. Tablas | ⬜ | |
| 3. Funciones críticas | ⬜ | |
| 4. Triggers activos | ⬜ | |
| 5. Seeds cargados | ⬜ | |
| 6. Foreign Keys | ⬜ | |
| 7. Test usuario nuevo | ⬜ | |
| 8. Permisos RLS | ⬜ | |
| 9. Extensiones | ⬜ | |
| 10. Índices | ⬜ | |

**Resultado Final:** [ ] ✅ Todo OK [ ] ⚠️ Con warnings [ ] ❌ Errores críticos

**Comentarios adicionales:**
_______________________________________________
_______________________________________________
_______________________________________________
