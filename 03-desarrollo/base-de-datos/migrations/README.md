# GAMILIT Database Migrations

**Platform:** GAMILIT (Gamified Learning Interactive Toolkit)
**Database:** PostgreSQL 14+
**Last Updated:** 2025-10-28

---

## Table of Contents

1. [Overview](#overview)
2. [Migration Strategy](#migration-strategy)
3. [Migration Tracking System](#migration-tracking-system)
4. [How to Execute Migrations](#how-to-execute-migrations)
5. [How to Rollback Migrations](#how-to-rollback-migrations)
6. [Migration Catalog](#migration-catalog)
7. [Best Practices](#best-practices)
8. [Troubleshooting](#troubleshooting)

---

## Overview

This directory contains all database migrations for the GAMILIT platform. Migrations are version-controlled changes to the database schema, data, or functions that allow the platform to evolve while maintaining data integrity and consistency.

### Key Principles

- **Incremental Changes**: Each migration represents a single, atomic change
- **Version Control**: All migrations are tracked in the `schema_migrations` table
- **Reversibility**: Most migrations include rollback scripts
- **Testing**: All migrations must be tested in development before production
- **Documentation**: Each migration includes comprehensive documentation

---

## Migration Strategy

### Naming Convention

Migrations follow this naming pattern:

```
[VERSION]_[DESCRIPTION].sql

Examples:
- 000_schema_migrations_table.sql
- 001.5_migrate_user_ranks_to_maya_rank.sql
- 002_eliminate_legacy_rango_maya_enum.sql
```

**Version Numbering:**
- Integers (001, 002, 003): Major schema changes
- Decimals (001.5, 001.6): Minor changes related to a major version
- Leading zeros: Ensures proper alphabetical sorting

### Migration Types

1. **Schema Migrations**: Create/alter tables, indexes, constraints
2. **Data Migrations**: Transform or migrate existing data
3. **Function Migrations**: Create/update stored procedures, triggers, views
4. **Cleanup Migrations**: Remove deprecated objects

### File Structure

```
migrations/
├── README.md                                    # This file
├── 000_schema_migrations_table.sql              # Migration tracking table
├── 001.5_migrate_user_ranks_to_maya_rank.sql   # User ranks migration
├── 001.6_rename_modules_maya_columns.sql        # Modules columns migration
├── 001.7_update_functions_to_maya_rank.sql     # Functions migration
├── 002_eliminate_legacy_rango_maya_enum.sql    # Cleanup migration
└── rollbacks/
    ├── 001.5_rollback.sql
    ├── 001.6_rollback.sql
    ├── 001.7_rollback.sql
    └── 002_rollback.sql
```

---

## Migration Tracking System

### schema_migrations Table

All applied migrations are tracked in the `public.schema_migrations` table:

```sql
CREATE TABLE public.schema_migrations (
    version VARCHAR(50) PRIMARY KEY,           -- Migration version (e.g., '001.5')
    description TEXT NOT NULL,                 -- Brief description
    executed_at TIMESTAMPTZ DEFAULT NOW(),     -- When applied
    execution_time_ms INTEGER,                 -- Execution time in milliseconds
    status VARCHAR(20) DEFAULT 'success',      -- success, failed, rolled_back
    rollback_available BOOLEAN DEFAULT true,   -- Whether rollback exists
    applied_by VARCHAR(100) DEFAULT CURRENT_USER,
    checksum VARCHAR(64),                      -- MD5 checksum for verification
    notes TEXT                                 -- Additional notes
);
```

### Check Migration Status

```sql
-- View all applied migrations
SELECT version, description, executed_at, status
FROM public.schema_migrations
ORDER BY version;

-- Check if a specific migration was applied
SELECT * FROM public.schema_migrations WHERE version = '001.5';

-- View only successful migrations
SELECT * FROM public.schema_migrations WHERE status = 'success';
```

---

## How to Execute Migrations

### Prerequisites

1. **Database Backup**: Always backup before running migrations
   ```bash
   pg_dump -h localhost -U postgres -d gamilit_platform > backup_$(date +%Y%m%d_%H%M%S).sql
   ```

2. **Check Current State**: Verify which migrations have been applied
   ```sql
   SELECT version FROM public.schema_migrations ORDER BY version;
   ```

3. **Environment**: Ensure you're connected to the correct database
   ```bash
   psql -h localhost -U postgres -d gamilit_platform
   ```

### Execution Steps

#### Step 1: Initialize Migration Tracking (First Time Only)

```bash
psql -h localhost -U postgres -d gamilit_platform \
  -f 000_schema_migrations_table.sql
```

#### Step 2: Execute Migrations in Order

Migrations must be executed in the correct order to maintain dependencies:

```bash
# Execute individual migration
psql -h localhost -U postgres -d gamilit_platform \
  -f 001.5_migrate_user_ranks_to_maya_rank.sql

# Or execute all migrations in order
for file in 001.5_*.sql 001.6_*.sql 001.7_*.sql 002_*.sql; do
    echo "Executing $file..."
    psql -h localhost -U postgres -d gamilit_platform -f "$file"
done
```

#### Step 3: Verify Execution

```sql
-- Check migration was recorded
SELECT * FROM public.schema_migrations WHERE version = '001.5';

-- Run verification queries included in the migration
-- (each migration has a VERIFICATION section)
```

### Migration Order

For the maya_rank migration series, execute in this order:

1. `000_schema_migrations_table.sql` (if not already applied)
2. `001.5_migrate_user_ranks_to_maya_rank.sql`
3. `001.6_rename_modules_maya_columns.sql`
4. `001.7_update_functions_to_maya_rank.sql`
5. `002_eliminate_legacy_rango_maya_enum.sql`

**Dependencies:**
- 001.6 depends on 001.5
- 001.7 depends on 001.5 and 001.6
- 002 depends on 001.5, 001.6, and 001.7

---

## How to Rollback Migrations

### When to Rollback

- Migration caused unexpected issues in production
- Data integrity problems detected after migration
- Application incompatibility discovered
- Testing revealed critical bugs

### Rollback Process

Rollbacks must be executed in **REVERSE ORDER** of application:

```bash
# Rollback order for maya_rank series
psql -h localhost -U postgres -d gamilit_platform \
  -f rollbacks/002_rollback.sql

psql -h localhost -U postgres -d gamilit_platform \
  -f rollbacks/001.7_rollback.sql

psql -h localhost -U postgres -d gamilit_platform \
  -f rollbacks/001.6_rollback.sql

psql -h localhost -U postgres -d gamilit_platform \
  -f rollbacks/001.5_rollback.sql
```

### Rollback Availability

| Migration | Rollback Available | Notes |
|-----------|-------------------|-------|
| 000 | No | Fundamental table, should not be rolled back |
| 001.5 | Yes | Reverts user_ranks to rango_maya |
| 001.6 | Yes | Reverts column names to Spanish |
| 001.7 | Yes | Reverts functions to rango_maya |
| 002 | Partial | Recreates type but requires other rollbacks |

### Verify Rollback

After rollback, verify the database state:

```sql
-- Check migration status
SELECT * FROM public.schema_migrations WHERE version = '001.5';
-- Should show status = 'rolled_back'

-- Verify schema changes were reverted
-- (see specific verification queries in each rollback script)
```

---

## Migration Catalog

### Migration 000: Schema Migrations Table

**Version:** 000
**Description:** Create schema_migrations tracking table
**Dependencies:** None
**Execution Time:** ~50ms
**Rollback:** Not recommended

Creates the fundamental tracking table for all migrations.

### Migration 001.5: Migrate user_ranks to maya_rank

**Version:** 001.5
**Description:** Migrate user_ranks table to use maya_rank type
**Dependencies:** maya_rank ENUM type must exist
**Execution Time:** ~150ms
**Rollback:** Yes (`rollbacks/001.5_rollback.sql`)

**Changes:**
- Updates `gamification_system.user_ranks.current_rank` column
- Changes type from `rango_maya` to `maya_rank`
- Preserves all existing data

**Breaking Changes:**
- Application code using `rango_maya` type must be updated
- May affect GraphQL schema

**Verification:**
```sql
SELECT current_rank
FROM gamification_system.user_ranks
LIMIT 5;
-- Should return maya_rank enum values
```

### Migration 001.6: Rename modules maya columns

**Version:** 001.6
**Description:** Rename modules table columns from rango_maya to maya_rank
**Dependencies:** 001.5 must be applied
**Execution Time:** ~100ms
**Rollback:** Yes (`rollbacks/001.6_rollback.sql`)

**Changes:**
- `rango_maya_minimo` → `maya_rank_minimum`
- `rango_maya_maximo` → `maya_rank_maximum`
- Updates column types to `maya_rank`

**Breaking Changes:**
- All queries referencing old column names will fail
- API/GraphQL must be updated

**Verification:**
```sql
SELECT maya_rank_minimum, maya_rank_maximum
FROM educational_content.modules
LIMIT 5;
```

### Migration 001.7: Update functions to maya_rank

**Version:** 001.7
**Description:** Update database functions to use maya_rank type
**Dependencies:** 001.5, 001.6 must be applied
**Execution Time:** ~80ms
**Rollback:** Yes (`rollbacks/001.7_rollback.sql`)

**Functions Updated:**
- `gamification_system.get_user_maya_rank()`
- `gamification_system.calculate_maya_rank_from_xp()`
- `gamification_system.compare_maya_ranks()`
- `gamification_system.trg_update_user_rank_on_xp_change()`
- `educational_content.get_accessible_modules_for_rank()`

**Views Updated:**
- `progress_tracking.user_progress_summary`

**Breaking Changes:**
- Application code calling these functions must be updated
- Function signatures have changed

**Verification:**
```sql
-- Test function
SELECT gamification_system.get_user_maya_rank(
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11'::UUID
);

-- Verify view
SELECT * FROM progress_tracking.user_progress_summary LIMIT 5;
```

### Migration 002: Eliminate legacy rango_maya enum

**Version:** 002
**Description:** Remove legacy rango_maya enum type
**Dependencies:** 001.5, 001.6, 001.7 must be applied
**Execution Time:** ~50ms
**Rollback:** Partial (`rollbacks/002_rollback.sql`)

**Changes:**
- Drops `rango_maya` enum type completely
- This is a cleanup migration

**Breaking Changes:**
- Any remaining code using `rango_maya` will fail
- This migration is largely irreversible

**Verification:**
```sql
-- Verify rango_maya is gone
SELECT typname FROM pg_type WHERE typname = 'rango_maya';
-- Should return 0 rows

-- Verify maya_rank exists
SELECT typname FROM pg_type WHERE typname = 'maya_rank';
-- Should return 1 row
```

**Important:**
After this migration, the platform is fully standardized on `maya_rank`. This completes the migration series.

---

## Best Practices

### Before Creating a Migration

1. **Plan the Change**: Document what you're changing and why
2. **Check Dependencies**: Identify tables, functions, views affected
3. **Test Locally**: Always test on a local copy first
4. **Write Rollback**: Create rollback script before applying

### Migration File Structure

Each migration should include:

```sql
-- Migration: [VERSION]
-- Description: [What it does]
-- Dependencies: [Prerequisites]
-- Author: [Name]
-- Date: [YYYY-MM-DD]
-- Execution time: ~[X]ms

-- ================================================
-- PURPOSE
-- ================================================
-- Detailed explanation of why this migration exists

-- ================================================
-- PRE-MIGRATION VALIDATIONS
-- ================================================
-- Checks to ensure migration can be safely applied

-- ================================================
-- MIGRATION
-- ================================================
BEGIN;
-- Actual migration code
COMMIT;

-- ================================================
-- POST-MIGRATION VERIFICATION
-- ================================================
-- Queries to verify migration succeeded

-- ================================================
-- NOTES
-- ================================================
-- Additional information, breaking changes, etc.
```

### During Execution

1. **Backup First**: Always backup before running migrations
2. **Test Environment**: Apply to staging/dev first
3. **Monitor Performance**: Watch for long-running operations
4. **Verify Results**: Run verification queries after each migration

### After Execution

1. **Update Documentation**: Document any breaking changes
2. **Update Application**: Deploy code updates that use new schema
3. **Monitor Logs**: Watch for errors in production
4. **Communicate**: Notify team of changes

### Idempotency

All migrations should be idempotent where possible:

```sql
-- Good: Idempotent
CREATE TABLE IF NOT EXISTS my_table (...);
ALTER TABLE my_table ADD COLUMN IF NOT EXISTS my_column TEXT;

-- Bad: Not idempotent (will fail on second run)
CREATE TABLE my_table (...);
ALTER TABLE my_table ADD COLUMN my_column TEXT;
```

### Transactions

Wrap migrations in transactions:

```sql
BEGIN;
-- Migration code here
COMMIT;
```

For operations that can't use transactions (like `CREATE INDEX CONCURRENTLY`), document this clearly.

---

## Troubleshooting

### Migration Failed

1. **Check Error Message**: Read the PostgreSQL error carefully
2. **Check Prerequisites**: Verify dependencies are met
3. **Check Database State**: Query current schema state
4. **Rollback if Needed**: Use rollback scripts to revert

### Deadlock During Migration

```sql
-- Check for blocking queries
SELECT pid, query, state
FROM pg_stat_activity
WHERE state != 'idle'
AND pid != pg_backend_pid();

-- Kill blocking query if necessary (use with caution)
SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE pid = [PID];
```

### Migration Status Inconsistent

```sql
-- Fix migration status
UPDATE public.schema_migrations
SET status = 'failed',
    notes = 'Manual correction: [reason]'
WHERE version = '[VERSION]';
```

### Rollback Failed

1. **Check rollback logs**: Review error messages
2. **Manual intervention**: May need to manually revert changes
3. **Restore from backup**: Last resort if rollback fails

### Verification Failed

1. **Check migration logs**: Look for warnings/errors
2. **Run verification queries**: Manually verify expected state
3. **Check data integrity**: Ensure no data loss occurred

---

## Common Commands Reference

```bash
# Connect to database
psql -h localhost -U postgres -d gamilit_platform

# Execute migration
psql -h localhost -U postgres -d gamilit_platform -f [migration_file.sql]

# Execute rollback
psql -h localhost -U postgres -d gamilit_platform -f rollbacks/[rollback_file.sql]

# Check migration status
psql -h localhost -U postgres -d gamilit_platform -c \
  "SELECT * FROM public.schema_migrations ORDER BY version;"

# Backup database
pg_dump -h localhost -U postgres -d gamilit_platform > backup.sql

# Restore database
psql -h localhost -U postgres -d gamilit_platform < backup.sql
```

---

## Related Documentation

- **Schema Documentation**: `/docs/03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md`
- **Migration History**: `/docs/03-desarrollo/base-de-datos/MIGRACIONES.md`
- **Functions Index**: `/docs/03-desarrollo/base-de-datos/FUNCTIONS_INDEX.md`
- **Types & Enums**: `/docs/03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md`

---

## Support

For questions or issues with migrations:

1. Check this README first
2. Review the specific migration file documentation
3. Check related documentation in `/docs/03-desarrollo/base-de-datos/`
4. Contact the database team

---

**Last Updated:** 2025-10-28
**Maintained By:** GAMILIT Development Team
