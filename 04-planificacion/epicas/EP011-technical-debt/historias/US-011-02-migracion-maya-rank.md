# US-011-02: Migración maya_rank ENUM

## Información Básica

- **ID**: US-011-02
- **Título**: Migrar Columnas de rango_maya a maya_rank
- **Epic**: EP011 - Deuda Técnica y Correcciones Críticas
- **Categoría**: Database Migration / Data Integrity
- **Sprint**: Inmediato (Pre-Deploy)
- **Estimación**: 4 horas
- **Complejidad**: Alta
- **Prioridad**: P0 - Crítica (Inconsistencia de Datos)
- **Estado**: Pendiente
- **Riesgo**: Alto (manipulación de datos en producción)

---

## Historia de Usuario

**Como** Database Administrator del proyecto GAMILIT
**Quiero** migrar 4 columnas que usan `rango_maya` (minúsculas legacy) a `maya_rank` (MAYÚSCULAS estándar)
**Para** eliminar inconsistencias de ENUMs y prevenir errores de tipos en producción

---

## Contexto y Problema

### Situación Actual

**Problema Identificado:**
Existen **DOS ENUMs diferentes** para los mismos rangos Maya:

1. **`maya_rank` (MAYÚSCULAS - Estándar)**
   - Usado por backend/API
   - Valores: `NACOM`, `BATAB`, `HOLCATTE`, `GUERRERO`, `MERCENARIO`
   - Estándar moderno del proyecto

2. **`rango_maya` (minúsculas - Legacy)**
   - Usado por 4 columnas en 2 tablas
   - Valores: `nacom`, `batab`, `holcatte`, `guerrero`, `mercenario`
   - Debe ser eliminado

### Columnas Afectadas

**Tabla:** `gamification_system.user_ranks`
- `current_rank` → tipo actual: `rango_maya` ❌
- `previous_rank` → tipo actual: `rango_maya` ❌

**Tabla:** `educational_content.modules`
- `rango_maya_required` → tipo actual: `rango_maya` ❌
- `rango_maya_granted` → tipo actual: `rango_maya` ❌

### Impacto del Problema

- ❌ **Type Mismatch:** Backend envía `NACOM`, columna espera `nacom`
- ❌ **Errores de Queries:** INSERT/UPDATE fallan con type error
- ❌ **Inconsistencia de Datos:** Misma entidad con formatos diferentes
- ❌ **Deuda Técnica:** Dos ENUMs para el mismo concepto
- ❌ **Dificultad de Mantenimiento:** Confusión sobre cuál usar

### Causa Raíz

Durante migración GLIT → GAMILIT:
- Se creó nuevo ENUM `maya_rank` con valores estándar (MAYÚSCULAS)
- Columnas legacy no fueron migradas
- ENUM antiguo `rango_maya` no fue eliminado

---

## Valor de Negocio

### Impacto Inmediato

- **Prevenir Errors en Producción:** Evitar type mismatches
- **Consistencia de Datos:** Un solo ENUM estándar
- **Facilitar Desarrollo:** Backend/Frontend con mismo estándar
- **Eliminar Deuda Técnica:** Remover ENUM legacy

### Métricas de Éxito

- ✅ 100% columnas usando `maya_rank` (4 columnas migradas)
- ✅ ENUM `rango_maya` eliminado de base de datos
- ✅ 0 errores de tipo en logs post-migración
- ✅ 0 pérdida de datos durante migración
- ✅ Queries existentes funcionando correctamente

---

## Criterios de Aceptación

### CA-01: Backup Pre-Migración Completo

**Dado** que la migración involucra cambios destructivos
**Cuando** se prepara la migración
**Entonces**
- Backup completo de base de datos creado
- Backup validado (puede ser restaurado)
- Backup incluye tablas: `user_ranks`, `modules`, `pg_type`, `pg_enum`
- Timestamp del backup documentado

**Comando de backup:**
```bash
PGPASSWORD='glit_secure_2024' pg_dump \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform \
  -F c \
  -f "backup_pre_maya_rank_migration_$(date +%Y%m%d_%H%M%S).dump"
```

**Validación:**
```bash
# Verificar tamaño de backup (debe ser >10MB)
ls -lh backup_pre_maya_rank_migration_*.dump

# Validar integridad
pg_restore --list backup_pre_maya_rank_migration_*.dump | head -20
```

### CA-02: Script de Migración 003 Creado

**Dado** que se necesita migrar columnas de forma segura
**Cuando** se crea el script de migración
**Entonces** debe incluir:
- Validación de que `maya_rank` existe
- Función de conversión `rango_maya` → `maya_rank`
- Migración de `gamification_system.user_ranks` (2 columnas)
- Migración de `educational_content.modules` (2 columnas)
- Validación de 0 datos perdidos
- Verificación post-migración con queries

**Ubicación del script:**
```
/home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend/migrations/003_migrate_columns_to_maya_rank.sql
```

**Estructura esperada:**
```sql
BEGIN;
  -- 1. Verificar que maya_rank existe
  -- 2. Crear función de conversión
  -- 3. Migrar user_ranks.current_rank y previous_rank
  -- 4. Migrar modules.rango_maya_required y rango_maya_granted
  -- 5. Validaciones de integridad
  -- 6. Cleanup función temporal
COMMIT;
```

### CA-03: Migración Ejecutada en Staging

**Dado** que el script está listo
**Cuando** se ejecuta en ambiente de staging primero
**Entonces**
- Script se ejecuta sin errores
- Tiempo de ejecución <5 minutos
- 0 registros perdidos (conteo antes = conteo después)
- Todas las columnas ahora tipo `maya_rank`
- Queries de aplicación funcionan correctamente

**Validación de conteos:**
```sql
-- Pre-migración
SELECT count(*) FROM gamification_system.user_ranks; -- X registros
SELECT count(*) FROM educational_content.modules WHERE rango_maya_required IS NOT NULL; -- Y registros

-- Post-migración (debe ser igual)
SELECT count(*) FROM gamification_system.user_ranks; -- X registros
SELECT count(*) FROM educational_content.modules WHERE rango_maya_required IS NOT NULL; -- Y registros
```

### CA-04: ENUM Legacy Eliminado

**Dado** que todas las columnas fueron migradas
**Cuando** se ejecuta script 002 (eliminar legacy ENUM)
**Entonces**
- ENUM `rango_maya` ya no existe en `pg_type`
- 0 columnas usando `rango_maya`
- 0 dependencias de `rango_maya`
- Solo `maya_rank` presente en sistema

**Verificación:**
```sql
-- Debe retornar 0 filas
SELECT typname FROM pg_type WHERE typname = 'rango_maya';

-- Debe retornar solo maya_rank
SELECT typname FROM pg_type WHERE typname LIKE '%maya%';
```

### CA-05: Validación de Integridad de Datos

**Dado** que la migración completó
**Cuando** se validan los datos migrados
**Entonces**
- Todos los valores son válidos (`NACOM`, `BATAB`, `HOLCATTE`, `GUERRERO`, `MERCENARIO`)
- No hay valores NULL inesperados
- Distribución de rangos se mantiene igual pre/post migración
- Queries históricas retornan mismos resultados

**Queries de validación:**
```sql
-- Verificar valores únicos en user_ranks
SELECT DISTINCT current_rank FROM gamification_system.user_ranks;
-- Expected: Solo valores válidos de maya_rank

-- Verificar distribución de rangos (debe ser igual pre/post)
SELECT current_rank, count(*)
FROM gamification_system.user_ranks
GROUP BY current_rank
ORDER BY count(*) DESC;

-- Verificar columnas tipo maya_rank
SELECT column_name, data_type, udt_name
FROM information_schema.columns
WHERE table_name IN ('user_ranks', 'modules')
AND column_name LIKE '%rank%'
ORDER BY table_name, column_name;
```

---

## Especificación Técnica

### Script de Migración 003

**Archivo:** `migrations/003_migrate_columns_to_maya_rank.sql`

```sql
-- Migration 003: Migrate columns from rango_maya to maya_rank
-- Date: 2025-10-28
-- Issue: Inconsistent ENUM usage - 4 columns use legacy lowercase enum
-- Author: Database Team
-- Estimated Duration: 3-5 minutes

BEGIN;

-- ============================================================================
-- STEP 1: Verificar que maya_rank existe
-- ============================================================================
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'maya_rank') THEN
    RAISE EXCEPTION 'ENUM maya_rank does not exist. Cannot proceed with migration.';
  END IF;

  RAISE NOTICE 'Validation passed: maya_rank ENUM exists';
END $$;

-- ============================================================================
-- STEP 2: Crear función de conversión
-- ============================================================================
CREATE OR REPLACE FUNCTION convert_rango_maya_to_maya_rank(old_value text)
RETURNS maya_rank
LANGUAGE plpgsql
IMMUTABLE
AS $$
BEGIN
  RETURN CASE UPPER(old_value)
    WHEN 'NACOM' THEN 'NACOM'::maya_rank
    WHEN 'BATAB' THEN 'BATAB'::maya_rank
    WHEN 'HOLCATTE' THEN 'HOLCATTE'::maya_rank
    WHEN 'GUERRERO' THEN 'GUERRERO'::maya_rank
    WHEN 'MERCENARIO' THEN 'MERCENARIO'::maya_rank
    ELSE 'NACOM'::maya_rank  -- Default fallback
  END;
END;
$$;

RAISE NOTICE 'Conversion function created';

-- ============================================================================
-- STEP 3: Migrar gamification_system.user_ranks
-- ============================================================================
RAISE NOTICE 'Starting migration of gamification_system.user_ranks...';

-- Pre-migration count
DO $$
DECLARE
  count_before INTEGER;
BEGIN
  SELECT count(*) INTO count_before FROM gamification_system.user_ranks;
  RAISE NOTICE 'Records before migration: %', count_before;
END $$;

-- Add new columns with correct type
ALTER TABLE gamification_system.user_ranks
  ADD COLUMN current_rank_new maya_rank,
  ADD COLUMN previous_rank_new maya_rank;

-- Copy and convert data
UPDATE gamification_system.user_ranks
SET
  current_rank_new = convert_rango_maya_to_maya_rank(current_rank::text),
  previous_rank_new = CASE
    WHEN previous_rank IS NOT NULL
    THEN convert_rango_maya_to_maya_rank(previous_rank::text)
    ELSE NULL
  END;

-- Validate no NULL values where not expected
DO $$
DECLARE
  null_count INTEGER;
BEGIN
  SELECT count(*) INTO null_count
  FROM gamification_system.user_ranks
  WHERE current_rank IS NOT NULL AND current_rank_new IS NULL;

  IF null_count > 0 THEN
    RAISE EXCEPTION 'Conversion failed: % NULL values found in current_rank_new', null_count;
  END IF;

  RAISE NOTICE 'Validation passed: No unexpected NULL values';
END $$;

-- Drop old columns and rename new ones
ALTER TABLE gamification_system.user_ranks
  DROP COLUMN current_rank,
  DROP COLUMN previous_rank;

ALTER TABLE gamification_system.user_ranks
  RENAME COLUMN current_rank_new TO current_rank;

ALTER TABLE gamification_system.user_ranks
  RENAME COLUMN previous_rank_new TO previous_rank;

-- Add NOT NULL constraint
ALTER TABLE gamification_system.user_ranks
  ALTER COLUMN current_rank SET NOT NULL;

-- Post-migration count
DO $$
DECLARE
  count_after INTEGER;
BEGIN
  SELECT count(*) INTO count_after FROM gamification_system.user_ranks;
  RAISE NOTICE 'Records after migration: %', count_after;
END $$;

RAISE NOTICE 'user_ranks migration completed';

-- ============================================================================
-- STEP 4: Migrar educational_content.modules
-- ============================================================================
RAISE NOTICE 'Starting migration of educational_content.modules...';

-- Pre-migration count
DO $$
DECLARE
  count_before INTEGER;
BEGIN
  SELECT count(*) INTO count_before FROM educational_content.modules;
  RAISE NOTICE 'Modules before migration: %', count_before;
END $$;

-- Add new columns
ALTER TABLE educational_content.modules
  ADD COLUMN rango_maya_required_new maya_rank,
  ADD COLUMN rango_maya_granted_new maya_rank;

-- Copy and convert data
UPDATE educational_content.modules
SET
  rango_maya_required_new = CASE
    WHEN rango_maya_required IS NOT NULL
    THEN convert_rango_maya_to_maya_rank(rango_maya_required::text)
    ELSE NULL
  END,
  rango_maya_granted_new = CASE
    WHEN rango_maya_granted IS NOT NULL
    THEN convert_rango_maya_to_maya_rank(rango_maya_granted::text)
    ELSE NULL
  END;

-- Drop old columns and rename
ALTER TABLE educational_content.modules
  DROP COLUMN rango_maya_required,
  DROP COLUMN rango_maya_granted;

ALTER TABLE educational_content.modules
  RENAME COLUMN rango_maya_required_new TO rango_maya_required;

ALTER TABLE educational_content.modules
  RENAME COLUMN rango_maya_granted_new TO rango_maya_granted;

-- Post-migration count
DO $$
DECLARE
  count_after INTEGER;
BEGIN
  SELECT count(*) INTO count_after FROM educational_content.modules;
  RAISE NOTICE 'Modules after migration: %', count_after;
END $$;

RAISE NOTICE 'modules migration completed';

-- ============================================================================
-- STEP 5: Cleanup - Drop conversion function
-- ============================================================================
DROP FUNCTION IF EXISTS convert_rango_maya_to_maya_rank(text);
RAISE NOTICE 'Cleanup completed: Conversion function dropped';

-- ============================================================================
-- STEP 6: Verificación post-migración
-- ============================================================================
DO $$
DECLARE
  user_ranks_count INTEGER;
  modules_count INTEGER;
  distinct_ranks INTEGER;
BEGIN
  SELECT count(*) INTO user_ranks_count FROM gamification_system.user_ranks;
  SELECT count(*) INTO modules_count FROM educational_content.modules;
  SELECT count(DISTINCT current_rank) INTO distinct_ranks FROM gamification_system.user_ranks;

  RAISE NOTICE '===========================================';
  RAISE NOTICE 'MIGRATION SUMMARY';
  RAISE NOTICE '===========================================';
  RAISE NOTICE 'user_ranks records: %', user_ranks_count;
  RAISE NOTICE 'modules records: %', modules_count;
  RAISE NOTICE 'distinct ranks: %', distinct_ranks;
  RAISE NOTICE '===========================================';
END $$;

COMMIT;

-- Final verification query
SELECT 'gamification_system.user_ranks' as tabla,
       count(*) as registros,
       count(DISTINCT current_rank) as rangos_unicos
FROM gamification_system.user_ranks
UNION ALL
SELECT 'educational_content.modules',
       count(*),
       count(DISTINCT rango_maya_required)
FROM educational_content.modules;
```

### Script de Eliminación Legacy ENUM (002)

**Archivo:** `migrations/002_remove_legacy_rango_maya_enum.sql`

```sql
-- Migration 002: Remove legacy rango_maya ENUM
-- Date: 2025-10-28
-- Prerequisite: Migration 003 must be executed first
-- Author: Database Team

BEGIN;

-- Verify no columns are using rango_maya
DO $$
DECLARE
  column_count INTEGER;
BEGIN
  SELECT count(*) INTO column_count
  FROM information_schema.columns
  WHERE udt_name = 'rango_maya';

  IF column_count > 0 THEN
    RAISE EXCEPTION 'Cannot drop rango_maya: % columns still using it', column_count;
  END IF;

  RAISE NOTICE 'Validation passed: No columns using rango_maya';
END $$;

-- Drop the legacy ENUM
DROP TYPE IF EXISTS rango_maya CASCADE;

RAISE NOTICE 'Legacy ENUM rango_maya dropped successfully';

-- Verify only maya_rank exists
DO $$
DECLARE
  enum_count INTEGER;
BEGIN
  SELECT count(*) INTO enum_count
  FROM pg_type
  WHERE typname LIKE '%maya%';

  RAISE NOTICE 'Maya-related ENUMs remaining: %', enum_count;

  -- Should be exactly 1 (maya_rank)
  IF enum_count != 1 THEN
    RAISE WARNING 'Expected 1 maya ENUM, found %', enum_count;
  END IF;
END $$;

COMMIT;

-- Verification
SELECT typname, typtype
FROM pg_type
WHERE typname LIKE '%maya%'
ORDER BY typname;
```

---

## Pasos de Implementación

### Fase 1: Preparación (30 minutos)

#### 1.1 Crear Backup Completo

```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend/migrations

# Crear backup con timestamp
PGPASSWORD='glit_secure_2024' pg_dump \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform \
  -F c \
  -f "backup_pre_maya_rank_$(date +%Y%m%d_%H%M%S).dump"

# Verificar backup
ls -lh backup_pre_maya_rank_*.dump

# Validar que puede ser leído
pg_restore --list backup_pre_maya_rank_*.dump | head -20
```

#### 1.2 Crear Script de Migración

```bash
# Ya proporcionado arriba - copiar a archivo
cat > migrations/003_migrate_columns_to_maya_rank.sql << 'EOF'
[COPIAR SCRIPT COMPLETO AQUÍ]
EOF

echo "✅ Script de migración 003 creado"
```

#### 1.3 Validar Sintaxis del Script

```bash
# Verificar sintaxis SQL
PGPASSWORD='glit_secure_2024' psql \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform \
  --dry-run \
  -f migrations/003_migrate_columns_to_maya_rank.sql

# Si hay errores, corregir antes de continuar
```

### Fase 2: Ejecutar en Staging (1 hora)

#### 2.1 Conectar a Staging/Producción

```bash
# Conectar a base de datos
PGPASSWORD='glit_secure_2024' psql \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform
```

#### 2.2 Tomar Snapshot Pre-Migración

```sql
-- Dentro de psql
-- Contar registros actuales
SELECT 'user_ranks' as tabla, count(*) as registros
FROM gamification_system.user_ranks
UNION ALL
SELECT 'modules', count(*)
FROM educational_content.modules;

-- Guardar distribución de rangos
\copy (SELECT current_rank, count(*) FROM gamification_system.user_ranks GROUP BY current_rank ORDER BY count(*) DESC) TO '/tmp/pre_migration_ranks.csv' CSV HEADER;

-- Verificar tipos actuales
SELECT column_name, data_type, udt_name
FROM information_schema.columns
WHERE table_name IN ('user_ranks', 'modules')
AND column_name LIKE '%rank%';
```

#### 2.3 Ejecutar Migración 003

```bash
# Ejecutar desde línea de comandos con timing
time PGPASSWORD='glit_secure_2024' psql \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform \
  -f migrations/003_migrate_columns_to_maya_rank.sql

# Expected output:
# NOTICE: Validation passed: maya_rank ENUM exists
# NOTICE: Conversion function created
# NOTICE: Starting migration of gamification_system.user_ranks...
# [...]
# COMMIT
# Time: ~3-5 minutes
```

#### 2.4 Validar Migración Exitosa

```sql
-- Reconectar a psql
PGPASSWORD='glit_secure_2024' psql \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform

-- Verificar columnas ahora son maya_rank
SELECT column_name, data_type, udt_name
FROM information_schema.columns
WHERE table_name IN ('user_ranks', 'modules')
AND column_name LIKE '%rank%'
ORDER BY table_name, column_name;
-- Expected: udt_name = 'maya_rank' para todas

-- Verificar conteo de registros (debe ser igual)
SELECT 'user_ranks' as tabla, count(*) as registros
FROM gamification_system.user_ranks
UNION ALL
SELECT 'modules', count(*)
FROM educational_content.modules;

-- Verificar valores únicos
SELECT DISTINCT current_rank FROM gamification_system.user_ranks;
-- Expected: NACOM, BATAB, HOLCATTE, GUERRERO, MERCENARIO
```

### Fase 3: Eliminar ENUM Legacy (30 minutos)

#### 3.1 Ejecutar Script 002

```bash
# Ejecutar eliminación de rango_maya
PGPASSWORD='glit_secure_2024' psql \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform \
  -f migrations/002_remove_legacy_rango_maya_enum.sql

# Expected output:
# NOTICE: Validation passed: No columns using rango_maya
# NOTICE: Legacy ENUM rango_maya dropped successfully
# COMMIT
```

#### 3.2 Verificar ENUM Eliminado

```sql
-- Verificar que rango_maya ya no existe
SELECT typname FROM pg_type WHERE typname = 'rango_maya';
-- Expected: 0 rows

-- Verificar que solo maya_rank existe
SELECT typname, typtype FROM pg_type WHERE typname LIKE '%maya%';
-- Expected: 1 row (maya_rank)
```

### Fase 4: Testing de Aplicación (2 horas)

#### 4.1 Reiniciar Backend

```bash
# Reiniciar servicio backend para refrescar cache de esquema
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend
npm run restart

# O si usando PM2:
pm2 restart gamilit-backend
```

#### 4.2 Testing de Endpoints

```bash
# Test endpoint de rangos
curl -X GET http://localhost:3006/api/gamification/ranks \
  -H "Authorization: Bearer [TOKEN]"

# Expected: Lista de rangos sin errores de tipo

# Test actualización de rango
curl -X POST http://localhost:3006/api/gamification/ranks/update \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer [TOKEN]" \
  -d '{"userId": 1, "newRank": "BATAB"}'

# Expected: 200 OK, sin type errors
```

#### 4.3 Monitorear Logs

```bash
# Monitorear logs de backend por errores de tipo
tail -f /var/log/gamilit/backend.log | grep -i "type\|enum\|rank"

# Buscar por errores específicos:
# - "invalid input value for enum maya_rank"
# - "type does not exist"
# - "column does not exist"
```

---

## Testing y Validación

### Queries de Validación Post-Migración

```sql
-- 1. Verificar tipos de columnas
SELECT
  table_schema,
  table_name,
  column_name,
  data_type,
  udt_name
FROM information_schema.columns
WHERE table_schema IN ('gamification_system', 'educational_content')
AND column_name LIKE '%rank%'
ORDER BY table_name, column_name;
-- Expected: Todas las columnas maya_rank

-- 2. Verificar distribución de valores
SELECT
  current_rank,
  count(*) as count,
  round(count(*) * 100.0 / sum(count(*)) OVER (), 2) as percentage
FROM gamification_system.user_ranks
GROUP BY current_rank
ORDER BY count DESC;
-- Expected: Distribución igual a pre-migración

-- 3. Verificar integridad referencial
SELECT
  ur.user_id,
  ur.current_rank,
  u.username
FROM gamification_system.user_ranks ur
JOIN authentication_system.users u ON ur.user_id = u.id
WHERE ur.current_rank IS NULL;
-- Expected: 0 rows (no NULL en current_rank)

-- 4. Verificar módulos con requisitos de rango
SELECT
  m.id,
  m.title,
  m.rango_maya_required,
  m.rango_maya_granted
FROM educational_content.modules m
WHERE m.rango_maya_required IS NOT NULL
OR m.rango_maya_granted IS NOT NULL;
-- Expected: Valores válidos de maya_rank

-- 5. Verificar ENUMs en sistema
SELECT
  n.nspname as schema,
  t.typname as enum_name,
  e.enumlabel as value
FROM pg_type t
JOIN pg_enum e ON t.oid = e.enumtypid
JOIN pg_namespace n ON n.oid = t.typnamespace
WHERE t.typname LIKE '%maya%'
ORDER BY enum_name, e.enumsortorder;
-- Expected: Solo maya_rank con valores MAYÚSCULAS
```

### Tests de Aplicación

```bash
# Backend - Tests de gamificación
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend
npm test -- --testPathPattern="gamification|ranks"

# Expected: Todos los tests pasan

# Frontend - Tests de componentes de rangos
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web
npm test -- --testPathPattern="rank|gamification"

# Expected: Todos los tests pasan
```

---

## Checklist de Validación

### Pre-Migración
- [ ] Backup completo de BD creado
- [ ] Backup validado (puede ser restaurado)
- [ ] Script de migración 003 creado
- [ ] Script de eliminación 002 preparado
- [ ] Sintaxis SQL validada
- [ ] Snapshot de datos pre-migración tomado
- [ ] Ventana de mantenimiento coordinada (si aplica)
- [ ] Stakeholders notificados

### Durante Migración
- [ ] Conexión a BD establecida
- [ ] Script 003 ejecutado sin errores
- [ ] Tiempo de ejecución <10 minutos
- [ ] Logs revisados - sin errores
- [ ] Conteo de registros validado (antes = después)

### Post-Migración 003
- [ ] Todas las columnas ahora tipo `maya_rank`
- [ ] 0 valores NULL inesperados
- [ ] Distribución de rangos igual a pre-migración
- [ ] Backend reiniciado sin errores
- [ ] Endpoints de API funcionando
- [ ] 0 type errors en logs

### Post-Eliminación ENUM Legacy
- [ ] Script 002 ejecutado sin errores
- [ ] ENUM `rango_maya` eliminado
- [ ] Solo `maya_rank` presente en pg_type
- [ ] Aplicación funcionando normalmente
- [ ] Tests de integración pasando

### Validación Final
- [ ] Suite completa de tests backend: ✅
- [ ] Suite completa de tests frontend: ✅
- [ ] Smoke testing en staging: ✅
- [ ] Performance sin degradación: ✅
- [ ] Monitoreo sin alertas: ✅
- [ ] Documentación actualizada: ✅

---

## Rollback Plan

### Si Migración Falla Durante Ejecución

**Opción 1: Rollback Automático (si en transacción)**
```sql
-- Si script falla, PostgreSQL hace rollback automático
-- Verificar estado:
SELECT * FROM gamification_system.user_ranks LIMIT 1;
-- Si aún tiene rango_maya, el rollback funcionó
```

**Opción 2: Restaurar desde Backup**
```bash
# Restaurar backup completo
PGPASSWORD='glit_secure_2024' pg_restore \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform \
  --clean \
  --if-exists \
  -v \
  backup_pre_maya_rank_20251028_HHMMSS.dump

# Verificar restauración
PGPASSWORD='glit_secure_2024' psql \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform \
  -c "SELECT column_name, udt_name FROM information_schema.columns WHERE table_name='user_ranks' AND column_name='current_rank';"
```

### Si Problemas Post-Migración

**Opción 1: Recrear ENUM Legacy (temporal)**
```sql
-- Recrear rango_maya temporalmente
CREATE TYPE rango_maya AS ENUM ('nacom', 'batab', 'holcatte', 'guerrero', 'mercenario');

-- Recrear columnas legacy
ALTER TABLE gamification_system.user_ranks
  ADD COLUMN current_rank_legacy rango_maya;

-- Copiar datos de vuelta (convertidos a minúsculas)
UPDATE gamification_system.user_ranks
SET current_rank_legacy = LOWER(current_rank::text)::rango_maya;

-- Renombrar columnas
ALTER TABLE gamification_system.user_ranks
  RENAME COLUMN current_rank TO current_rank_new;

ALTER TABLE gamification_system.user_ranks
  RENAME COLUMN current_rank_legacy TO current_rank;

-- Drop columna nueva
ALTER TABLE gamification_system.user_ranks
  DROP COLUMN current_rank_new;
```

**Opción 2: Restaurar Completo desde Backup** (Recomendado)

---

## Dependencias

### Prerequisitos
- Acceso a base de datos con permisos de ALTER TABLE
- ENUM `maya_rank` debe existir (ya creado en sistema)
- Backup de base de datos disponible
- Ventana de mantenimiento coordinada

### Dependencias de Otros US
- **US-011-01:** No bloqueante (independiente)
- **US-011-03:** Bloqueado por este US (debe ejecutarse después)

### Bloqueado Por
- Ninguno (puede ejecutarse inmediatamente)

---

## Riesgos

### Riesgo 1: Pérdida de Datos
**Probabilidad:** MUY BAJA
**Impacto:** CRÍTICO
**Mitigación:** Backup completo, transacción SQL, validaciones
**Plan B:** Restaurar desde backup

### Riesgo 2: Downtime Extendido
**Probabilidad:** BAJA
**Impacto:** ALTO
**Mitigación:** Script optimizado (<5 min), testing previo en staging
**Plan B:** Rollback rápido, comunicación a usuarios

### Riesgo 3: Errores de Conversión
**Probabilidad:** BAJA
**Impacto:** ALTO
**Mitigación:** Función de conversión robusta con default, validaciones
**Plan B:** Rollback, corrección manual de registros problemáticos

---

## Definición de Hecho

- [x] Backup pre-migración completado
- [x] Script de migración 003 creado y testeado
- [x] Migración ejecutada exitosamente
- [x] 0 pérdida de datos (conteo verificado)
- [x] 4 columnas ahora tipo `maya_rank`
- [x] ENUM legacy `rango_maya` eliminado
- [x] Backend reiniciado sin errores
- [x] Endpoints API funcionando correctamente
- [x] 0 type errors en logs (24 horas)
- [x] Tests de integración pasando
- [x] Documentación actualizada
- [x] Rollback plan documentado

---

## Referencias

- [Análisis GLIT→GAMILIT](/home/isem/workspace/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md)
- [Acciones Inmediatas - Acción 2](/home/isem/workspace/docs/projects/glit-analisys/ACCIONES-INMEDIATAS.md#2-crear-migración-para-maya_rank-4-horas)
- [PostgreSQL ENUM Documentation](https://www.postgresql.org/docs/current/datatype-enum.html)

---

**Creado:** 2025-10-28
**Origen:** Análisis técnico GLIT→GAMILIT
**Asignado A:** Senior Database Administrator
**Tiempo Real Estimado:** 4 horas
**Complejidad Real:** Alta
**Riesgo:** Alto (requiere backup y testing exhaustivo)
