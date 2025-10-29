# GAMILIT Migrations - File Index

**Last Updated:** 2025-10-28
**Total Files:** 13
**Total Lines of SQL:** 1,915

---

## Directory Structure

```
migrations/
├── Documentation
│   ├── README.md                        - Migration strategy and guide
│   ├── INDEX.md                         - This file
│   └── MIGRATION_REPORT.md              - Complete migration report
│
├── Infrastructure
│   ├── execute_migrations.sh            - Automated execution script
│   └── 000_schema_migrations_table.sql  - Tracking table creation
│
├── Schema Reference
│   └── 001_initial_schema.sql           - Base schema reference
│
├── Migration Series: Maya Rank Standardization
│   ├── 001.5_migrate_user_ranks_to_maya_rank.sql
│   ├── 001.6_rename_modules_maya_columns.sql
│   ├── 001.7_update_functions_to_maya_rank.sql
│   └── 002_eliminate_legacy_rango_maya_enum.sql
│
└── Rollback Scripts
    └── rollbacks/
        ├── 001.5_rollback.sql
        ├── 001.6_rollback.sql
        ├── 001.7_rollback.sql
        └── 002_rollback.sql
```

---

## Quick Reference

### Documentation Files

| File | Description | Size |
|------|-------------|------|
| README.md | Comprehensive migration guide | 15.3 KB |
| MIGRATION_REPORT.md | Complete integration report | 12.8 KB |
| INDEX.md | This file index | 3.2 KB |

### Migration Files

| Version | File | Purpose | Time | Reversible |
|---------|------|---------|------|------------|
| 000 | 000_schema_migrations_table.sql | Tracking infrastructure | 50ms | No |
| 001 | 001_initial_schema.sql | Base schema reference | N/A | No |
| 001.5 | 001.5_migrate_user_ranks_to_maya_rank.sql | Migrate user_ranks table | 150ms | Yes |
| 001.6 | 001.6_rename_modules_maya_columns.sql | Rename modules columns | 100ms | Yes |
| 001.7 | 001.7_update_functions_to_maya_rank.sql | Update functions/views | 80ms | Yes |
| 002 | 002_eliminate_legacy_rango_maya_enum.sql | Remove legacy type | 50ms | Partial |

**Total Execution Time:** ~430ms

### Rollback Files

| Version | File | Reverts |
|---------|------|---------|
| 001.5 | rollbacks/001.5_rollback.sql | User ranks to rango_maya |
| 001.6 | rollbacks/001.6_rollback.sql | Column names to Spanish |
| 001.7 | rollbacks/001.7_rollback.sql | Functions to rango_maya |
| 002 | rollbacks/002_rollback.sql | Recreates rango_maya type |

### Scripts

| File | Purpose | Usage |
|------|---------|-------|
| execute_migrations.sh | Automated execution | `./execute_migrations.sh [env]` |

---

## File Details

### 000_schema_migrations_table.sql

**Purpose:** Create migration tracking table
**Lines:** 115
**Dependencies:** None
**Reversible:** No (should never be rolled back)

**Key Features:**
- Creates `public.schema_migrations` table
- Tracks version, description, status, execution time
- Includes verification queries
- Foundation for all migration tracking

**Usage:**
```bash
psql -f 000_schema_migrations_table.sql
```

---

### 001_initial_schema.sql

**Purpose:** Reference for base schema
**Lines:** 163
**Dependencies:** Base DDL files
**Reversible:** No

**Key Features:**
- Documents base schema components
- References DDL files in backup-ddl/
- Serves as version 001 in tracking
- Includes execution order documentation

**Usage:**
```bash
# This is a reference file, execute base DDL instead
# See file content for DDL execution order
```

---

### 001.5_migrate_user_ranks_to_maya_rank.sql

**Purpose:** Migrate user_ranks table to maya_rank type
**Lines:** 176
**Dependencies:** maya_rank type must exist
**Reversible:** Yes (see rollbacks/001.5_rollback.sql)
**Execution Time:** ~150ms

**Changes:**
- `gamification_system.user_ranks.current_rank` type change
- From `rango_maya` to `maya_rank`
- Preserves all existing data
- Updates indexes and constraints

**Breaking Changes:**
- Application code using rango_maya type must update
- Type casting may be needed in queries

**Usage:**
```bash
psql -f 001.5_migrate_user_ranks_to_maya_rank.sql
```

**Verification:**
```sql
SELECT current_rank FROM gamification_system.user_ranks LIMIT 5;
```

---

### 001.6_rename_modules_maya_columns.sql

**Purpose:** Rename module columns to standardized names
**Lines:** 241
**Dependencies:** 001.5 must be applied
**Reversible:** Yes (see rollbacks/001.6_rollback.sql)
**Execution Time:** ~100ms

**Changes:**
- `rango_maya_minimo` → `maya_rank_minimum`
- `rango_maya_maximo` → `maya_rank_maximum`
- Type conversion to `maya_rank`
- Index updates

**Breaking Changes:**
- All queries using old column names will fail
- API/GraphQL schema needs updates

**Usage:**
```bash
psql -f 001.6_rename_modules_maya_columns.sql
```

**Verification:**
```sql
SELECT maya_rank_minimum, maya_rank_maximum
FROM educational_content.modules LIMIT 5;
```

---

### 001.7_update_functions_to_maya_rank.sql

**Purpose:** Update functions and views to use maya_rank
**Lines:** 366
**Dependencies:** 001.5, 001.6 must be applied
**Reversible:** Yes (see rollbacks/001.7_rollback.sql)
**Execution Time:** ~80ms

**Changes:**
- 5 functions updated to return/accept maya_rank
- 1 view updated to use new column names
- Trigger functions updated

**Functions Updated:**
- `get_user_maya_rank()`
- `calculate_maya_rank_from_xp()`
- `compare_maya_ranks()`
- `trg_update_user_rank_on_xp_change()`
- `get_accessible_modules_for_rank()`

**Views Updated:**
- `progress_tracking.user_progress_summary`

**Breaking Changes:**
- Code calling these functions must be updated
- Function signatures have changed

**Usage:**
```bash
psql -f 001.7_update_functions_to_maya_rank.sql
```

**Verification:**
```sql
SELECT gamification_system.calculate_maya_rank_from_xp(5000);
SELECT * FROM progress_tracking.user_progress_summary LIMIT 5;
```

---

### 002_eliminate_legacy_rango_maya_enum.sql

**Purpose:** Remove legacy rango_maya enum type
**Lines:** 266
**Dependencies:** 001.5, 001.6, 001.7 must be applied
**Reversible:** Partial (see rollbacks/002_rollback.sql)
**Execution Time:** ~50ms

**Changes:**
- Drops `rango_maya` enum type
- Comprehensive dependency validation
- Completes migration series

**Breaking Changes:**
- Any remaining code using rango_maya will fail
- Point of no return for migration series

**Usage:**
```bash
psql -f 002_eliminate_legacy_rango_maya_enum.sql
```

**Verification:**
```sql
-- Verify rango_maya is gone
SELECT typname FROM pg_type WHERE typname = 'rango_maya';
-- Should return 0 rows

-- Verify maya_rank exists
SELECT typname FROM pg_type WHERE typname = 'maya_rank';
-- Should return 1 row
```

---

### Rollback Scripts

#### rollbacks/001.5_rollback.sql

**Purpose:** Revert user_ranks to rango_maya
**Lines:** 110
**Execution Time:** ~150ms

**Reverts:**
- Changes user_ranks.current_rank back to rango_maya type
- Recreates rango_maya type if needed
- Restores original indexes

**Usage:**
```bash
psql -f rollbacks/001.5_rollback.sql
```

---

#### rollbacks/001.6_rollback.sql

**Purpose:** Revert module columns to Spanish names
**Lines:** 134
**Execution Time:** ~100ms

**Reverts:**
- Renames columns back to Spanish
- Converts types back to rango_maya
- Restores original indexes

**Usage:**
```bash
psql -f rollbacks/001.6_rollback.sql
```

---

#### rollbacks/001.7_rollback.sql

**Purpose:** Revert functions to rango_maya
**Lines:** 189
**Execution Time:** ~80ms

**Reverts:**
- Updates functions to return rango_maya
- Updates views to use old column names
- Restores original function signatures

**Usage:**
```bash
psql -f rollbacks/001.7_rollback.sql
```

---

#### rollbacks/002_rollback.sql

**Purpose:** Recreate rango_maya type
**Lines:** 119
**Execution Time:** ~50ms
**Note:** Partial rollback only

**Reverts:**
- Recreates rango_maya enum type
- Does NOT migrate tables/functions (requires other rollbacks)

**Usage:**
```bash
# Run in reverse order
psql -f rollbacks/002_rollback.sql
psql -f rollbacks/001.7_rollback.sql
psql -f rollbacks/001.6_rollback.sql
psql -f rollbacks/001.5_rollback.sql
```

---

### execute_migrations.sh

**Purpose:** Automated migration execution script
**Lines:** 330
**Language:** Bash

**Features:**
- Pre-migration validation
- Automated execution of all migrations in order
- Post-migration verification
- Color-coded output
- Production safety checks
- Error handling and rollback instructions

**Usage:**
```bash
# Development
./execute_migrations.sh dev

# Staging
./execute_migrations.sh staging

# Production (requires confirmation)
./execute_migrations.sh prod
```

**Environment Variables:**
```bash
DB_HOST=localhost
DB_PORT=5432
DB_NAME=gamilit_platform
DB_USER=postgres
```

---

## Quick Start

### First Time Setup

1. **Create tracking table:**
   ```bash
   psql -f 000_schema_migrations_table.sql
   ```

2. **Execute all migrations:**
   ```bash
   ./execute_migrations.sh dev
   ```

### Manual Execution

```bash
# Execute in order
psql -f 000_schema_migrations_table.sql
psql -f 001.5_migrate_user_ranks_to_maya_rank.sql
psql -f 001.6_rename_modules_maya_columns.sql
psql -f 001.7_update_functions_to_maya_rank.sql
psql -f 002_eliminate_legacy_rango_maya_enum.sql
```

### Rollback All Migrations

```bash
# Execute in REVERSE order
psql -f rollbacks/002_rollback.sql
psql -f rollbacks/001.7_rollback.sql
psql -f rollbacks/001.6_rollback.sql
psql -f rollbacks/001.5_rollback.sql
```

---

## Statistics

### File Counts

- Total files: 13
- Documentation: 3
- Migrations: 6
- Rollbacks: 4
- Scripts: 1

### Code Statistics

- Total SQL lines: 1,915
- Migration SQL: 1,327 lines
- Rollback SQL: 552 lines
- Documentation: 3,100+ lines (Markdown)

### Execution Metrics

- Total migration time: ~430ms
- Total rollback time: ~380ms
- Number of tables affected: 2
- Number of functions affected: 5
- Number of views affected: 1
- Number of types affected: 2

---

## Related Documentation

- **Schema Documentation:** `/docs/03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md`
- **Migration History:** `/docs/03-desarrollo/base-de-datos/MIGRACIONES.md`
- **Functions Index:** `/docs/03-desarrollo/base-de-datos/FUNCTIONS_INDEX.md`
- **Types & Enums:** `/docs/03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md`
- **Base DDL:** `/docs/03-desarrollo/base-de-datos/backup-ddl/`

---

**Index Generated:** 2025-10-28
**Maintained By:** GAMILIT Development Team
