-- Migration: 001.6
-- Description: Rename modules table columns from rango_maya to maya_rank
-- Dependencies: 001.5 (user_ranks migration), maya_rank ENUM type must exist
-- Author: Claude Code
-- Date: 2025-10-28
-- Execution time: ~100ms

-- ================================================
-- PURPOSE
-- ================================================
-- This migration renames columns in the modules table from the old
-- naming convention (rango_maya_minimo/maximo) to the new standardized
-- naming (maya_rank_minimum/maximum).
--
-- This is part of the platform-wide standardization to:
-- 1. Use English naming for consistency
-- 2. Use the maya_rank type instead of rango_maya
-- 3. Improve code readability and maintainability
--
-- BREAKING CHANGES:
-- - Column names change: rango_maya_minimo -> maya_rank_minimum
-- - Column names change: rango_maya_maximo -> maya_rank_maximum
-- - Application code must be updated to use new column names

-- ================================================
-- PRE-MIGRATION VALIDATIONS
-- ================================================

DO $$
BEGIN
    -- Verify modules table exists
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.tables
        WHERE table_schema = 'educational_content'
        AND table_name = 'modules'
    ) THEN
        RAISE EXCEPTION 'modules table does not exist';
    END IF;

    -- Verify old columns exist
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'educational_content'
        AND table_name = 'modules'
        AND column_name IN ('rango_maya_minimo', 'rango_maya_maximo')
    ) THEN
        RAISE EXCEPTION 'Old columns rango_maya_minimo/maximo do not exist. Migration may have already been applied.';
    END IF;

    -- Verify maya_rank type exists
    IF NOT EXISTS (
        SELECT 1 FROM pg_type WHERE typname = 'maya_rank'
    ) THEN
        RAISE EXCEPTION 'maya_rank type does not exist. Run migration 001.5 first.';
    END IF;

    RAISE NOTICE 'Pre-migration validations passed';
END $$;

-- ================================================
-- MIGRATION
-- ================================================

BEGIN;

-- Store start time for execution time calculation
DO $$
DECLARE
    start_time TIMESTAMPTZ := clock_timestamp();
    old_type TEXT;
BEGIN

    -- Step 1: Check current column type
    SELECT data_type INTO old_type
    FROM information_schema.columns
    WHERE table_schema = 'educational_content'
    AND table_name = 'modules'
    AND column_name = 'rango_maya_minimo';

    RAISE NOTICE 'Current column type: %', old_type;

    -- Step 2: Rename columns (keeping the same type temporarily)
    ALTER TABLE educational_content.modules
        RENAME COLUMN rango_maya_minimo TO maya_rank_minimum;

    ALTER TABLE educational_content.modules
        RENAME COLUMN rango_maya_maximo TO maya_rank_maximum;

    -- Step 3: If columns are not already maya_rank type, convert them
    IF old_type != 'USER-DEFINED' OR old_type != 'maya_rank' THEN

        -- Add temporary columns with new type
        ALTER TABLE educational_content.modules
            ADD COLUMN maya_rank_minimum_new maya_rank;

        ALTER TABLE educational_content.modules
            ADD COLUMN maya_rank_maximum_new maya_rank;

        -- Migrate data with proper type casting
        UPDATE educational_content.modules
        SET
            maya_rank_minimum_new = CASE
                WHEN LOWER(maya_rank_minimum::TEXT) = 'nacom' THEN 'nacom'::maya_rank
                WHEN LOWER(maya_rank_minimum::TEXT) = 'batab' THEN 'batab'::maya_rank
                WHEN LOWER(maya_rank_minimum::TEXT) = 'holcatte' THEN 'holcatte'::maya_rank
                WHEN LOWER(maya_rank_minimum::TEXT) = 'guerrero' THEN 'guerrero'::maya_rank
                WHEN LOWER(maya_rank_minimum::TEXT) = 'mercenario' THEN 'mercenario'::maya_rank
                ELSE NULL
            END,
            maya_rank_maximum_new = CASE
                WHEN LOWER(maya_rank_maximum::TEXT) = 'nacom' THEN 'nacom'::maya_rank
                WHEN LOWER(maya_rank_maximum::TEXT) = 'batab' THEN 'batab'::maya_rank
                WHEN LOWER(maya_rank_maximum::TEXT) = 'holcatte' THEN 'holcatte'::maya_rank
                WHEN LOWER(maya_rank_maximum::TEXT) = 'guerrero' THEN 'guerrero'::maya_rank
                WHEN LOWER(maya_rank_maximum::TEXT) = 'mercenario' THEN 'mercenario'::maya_rank
                ELSE NULL
            END;

        -- Drop old columns
        ALTER TABLE educational_content.modules
            DROP COLUMN maya_rank_minimum,
            DROP COLUMN maya_rank_maximum;

        -- Rename new columns to final names
        ALTER TABLE educational_content.modules
            RENAME COLUMN maya_rank_minimum_new TO maya_rank_minimum;

        ALTER TABLE educational_content.modules
            RENAME COLUMN maya_rank_maximum_new TO maya_rank_maximum;

    END IF;

    -- Step 4: Recreate indexes with new column names
    DROP INDEX IF EXISTS educational_content.idx_modules_rango_minimo;
    DROP INDEX IF EXISTS educational_content.idx_modules_rango_maximo;

    CREATE INDEX IF NOT EXISTS idx_modules_maya_rank_minimum
        ON educational_content.modules(maya_rank_minimum);

    CREATE INDEX IF NOT EXISTS idx_modules_maya_rank_maximum
        ON educational_content.modules(maya_rank_maximum);

    -- Step 5: Update comments
    COMMENT ON COLUMN educational_content.modules.maya_rank_minimum IS
        'Minimum Maya rank required to access this module';

    COMMENT ON COLUMN educational_content.modules.maya_rank_maximum IS
        'Maximum Maya rank for which this module is relevant';

    -- Register migration
    INSERT INTO public.schema_migrations (
        version,
        description,
        execution_time_ms,
        rollback_available
    )
    VALUES (
        '001.6',
        'Rename modules table columns from rango_maya to maya_rank',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time))::INTEGER,
        true
    )
    ON CONFLICT (version) DO UPDATE
    SET executed_at = NOW(),
        status = 'success',
        execution_time_ms = EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time))::INTEGER;

    RAISE NOTICE 'Migration 001.6 completed in % ms',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time));

END $$;

COMMIT;

-- ================================================
-- POST-MIGRATION VERIFICATION
-- ================================================

DO $$
DECLARE
    min_col_exists BOOLEAN;
    max_col_exists BOOLEAN;
    old_cols_exist BOOLEAN;
BEGIN
    -- Verify new columns exist
    SELECT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'educational_content'
        AND table_name = 'modules'
        AND column_name = 'maya_rank_minimum'
    ) INTO min_col_exists;

    SELECT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'educational_content'
        AND table_name = 'modules'
        AND column_name = 'maya_rank_maximum'
    ) INTO max_col_exists;

    -- Verify old columns don't exist
    SELECT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'educational_content'
        AND table_name = 'modules'
        AND column_name IN ('rango_maya_minimo', 'rango_maya_maximo')
    ) INTO old_cols_exist;

    IF NOT min_col_exists OR NOT max_col_exists THEN
        RAISE EXCEPTION 'Verification failed: New columns do not exist';
    END IF;

    IF old_cols_exist THEN
        RAISE EXCEPTION 'Verification failed: Old columns still exist';
    END IF;

    RAISE NOTICE 'Verification passed: Column rename successful';
END $$;

-- ================================================
-- NOTES
-- ================================================
--
-- This migration is REVERSIBLE using the rollback script:
--   001.6_rename_modules_maya_columns_rollback.sql
--
-- Post-migration actions required:
-- 1. Update all application code referencing these columns:
--    - OLD: rango_maya_minimo -> NEW: maya_rank_minimum
--    - OLD: rango_maya_maximo -> NEW: maya_rank_maximum
-- 2. Update API documentation
-- 3. Update GraphQL schema/resolvers
-- 4. Update frontend queries
-- 5. Run comprehensive tests on module filtering
--
-- Related migrations:
-- - 001.5: Migrate user_ranks to maya_rank
-- - 001.7: Update functions to maya_rank
-- - 002: Remove legacy rango_maya enum
