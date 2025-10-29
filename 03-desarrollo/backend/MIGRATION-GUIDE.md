# Migration Guide

**Plataforma:** GAMILIT Platform
**PostgreSQL:** 14+
**Ultima actualizacion:** 2025-10-28

---

## Orden de Ejecucion

```bash
cd /path/to/database

# 1. Prerequisites
psql -f 00_prerequisites.sql

# 2. Schemas y ENUMs
psql -f 01_create_schemas.sql
psql -f 02_create_enums.sql

# 3. Tables
for f in clean_ddl/*.sql; do psql -f "$f"; done

# 4. Functions
for f in functions/*.sql; do psql -f "$f"; done

# 5. Triggers
psql -f triggers/REINSTALL_ALL_TRIGGERS.sql

# 6. RLS Policies
for f in rls-policies/*.sql; do psql -f "$f"; done

# 7. Indices
psql -f indices/create_indices.sql

# 8. Materialized Views
for f in views/*.sql; do psql -f "$f"; done

# 9. Seed Data (opcional)
psql -f seed_data/01_achievements.sql
psql -f seed_data/02_system_config.sql
```

---

## Migraciones Recientes (2025-10-28)

### Migration 020: achievement_categories

```sql
-- Crear tabla
CREATE TABLE gamification_system.achievement_categories (...);

-- Migrar datos
UPDATE gamification_system.achievements
SET category_id = (
  SELECT id FROM gamification_system.achievement_categories
  WHERE name = achievements.category
);
```

### Migration 021: Unificar maya_rank

```sql
-- Crear enum nuevo
CREATE TYPE maya_rank AS ENUM ('NACOM', 'BATAB', 'HOLCATTE', 'GUERRERO', 'MERCENARIO');

-- Agregar columnas nuevas
ALTER TABLE educational_content.modules
  ADD COLUMN maya_rank_required maya_rank;

-- Migrar datos (minusculas a mayusculas)
UPDATE educational_content.modules
SET maya_rank_required = UPPER(rango_maya_required::TEXT)::maya_rank;

-- Drop columnas antiguas (despues de validar)
-- ALTER TABLE modules DROP COLUMN rango_maya_required;
```

---

## Rollback Procedures

**Backup antes de migrar:**
```bash
pg_dump -Fc gamilit_platform > backup_before_migration_$(date +%Y%m%d).dump
```

**Restaurar:**
```bash
pg_restore -d gamilit_platform backup_before_migration_20251028.dump
```

---

## Troubleshooting

**Error: "type already exists"**
- DROP TYPE IF EXISTS [name] CASCADE;

**Error: "relation already exists"**
- DROP TABLE IF EXISTS [schema].[table] CASCADE;

**Error: "function already exists with different signature"**
- DROP FUNCTION IF EXISTS [schema].[function]([args]);

---

## Validacion Post-Migracion

```sql
-- Contar tablas
SELECT COUNT(*) FROM information_schema.tables WHERE table_schema NOT IN ('pg_catalog', 'information_schema');
-- Debe retornar: 32

-- Contar funciones
SELECT COUNT(*) FROM pg_proc WHERE proname IN (...);
-- Debe retornar: 25

-- Contar politicas RLS
SELECT COUNT(*) FROM pg_policies;
-- Debe retornar: 90+
```

---

## Referencias

- [DATABASE-SCHEMA.md](./DATABASE-SCHEMA.md)
- [ARQUITECTURA-BACKEND.md](./ARQUITECTURA-BACKEND.md)

**Documento generado:** 2025-10-28
