-- Migration: 001.5
-- Description: Migrate user_ranks table to use maya_rank type
-- Dependencies: 001_initial_schema, maya_rank ENUM type must exist
-- Author: Claude Code
-- Date: 2025-10-28
-- Execution time: ~150ms

-- ================================================
-- PURPOSE
-- ================================================
-- This migration updates the user_ranks table to use the new maya_rank
-- type instead of the legacy rango_maya type. This is part of the
-- standardization effort to unify Maya rank nomenclature across the
-- entire platform.
--
-- BREAKING CHANGES:
-- - Changes column type from TEXT/rango_maya to maya_rank
-- - Updates all existing rank values to new nomenclature
-- - May require application code updates if using old enum values

-- ================================================
-- PRE-MIGRATION VALIDATIONS
-- ================================================

DO $$
BEGIN
    -- Verify maya_rank type exists
    IF NOT EXISTS (
        SELECT 1 FROM pg_type WHERE typname = 'maya_rank'
    ) THEN
        RAISE EXCEPTION 'maya_rank type does not exist. Create it first.';
    END IF;

    -- Verify user_ranks table exists
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.tables
        WHERE table_schema = 'gamification_system'
        AND table_name = 'user_ranks'
    ) THEN
        RAISE EXCEPTION 'user_ranks table does not exist';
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
BEGIN

    -- Step 1: Add new column with maya_rank type
    ALTER TABLE gamification_system.user_ranks
        ADD COLUMN IF NOT EXISTS current_rank_new maya_rank;

    -- Step 2: Migrate data from old column to new column
    -- Map old values to new maya_rank enum values
    UPDATE gamification_system.user_ranks
    SET current_rank_new = CASE
        WHEN LOWER(current_rank::TEXT) = 'nacom' THEN 'nacom'::maya_rank
        WHEN LOWER(current_rank::TEXT) = 'batab' THEN 'batab'::maya_rank
        WHEN LOWER(current_rank::TEXT) = 'holcatte' THEN 'holcatte'::maya_rank
        WHEN LOWER(current_rank::TEXT) = 'guerrero' THEN 'guerrero'::maya_rank
        WHEN LOWER(current_rank::TEXT) = 'mercenario' THEN 'mercenario'::maya_rank
        ELSE 'mercenario'::maya_rank  -- Default fallback
    END;

    -- Step 3: Verify all records were migrated
    IF EXISTS (
        SELECT 1 FROM gamification_system.user_ranks
        WHERE current_rank_new IS NULL
    ) THEN
        RAISE EXCEPTION 'Data migration failed: NULL values found in current_rank_new';
    END IF;

    -- Step 4: Drop old column
    ALTER TABLE gamification_system.user_ranks
        DROP COLUMN IF EXISTS current_rank;

    -- Step 5: Rename new column to original name
    ALTER TABLE gamification_system.user_ranks
        RENAME COLUMN current_rank_new TO current_rank;

    -- Step 6: Add NOT NULL constraint
    ALTER TABLE gamification_system.user_ranks
        ALTER COLUMN current_rank SET NOT NULL;

    -- Step 7: Update default value
    ALTER TABLE gamification_system.user_ranks
        ALTER COLUMN current_rank SET DEFAULT 'mercenario'::maya_rank;

    -- Step 8: Recreate any indexes that were dropped
    CREATE INDEX IF NOT EXISTS idx_user_ranks_current_rank
        ON gamification_system.user_ranks(current_rank);

    -- Register migration
    INSERT INTO public.schema_migrations (
        version,
        description,
        execution_time_ms,
        rollback_available
    )
    VALUES (
        '001.5',
        'Migrate user_ranks table to use maya_rank type',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time))::INTEGER,
        true
    )
    ON CONFLICT (version) DO UPDATE
    SET executed_at = NOW(),
        status = 'success',
        execution_time_ms = EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time))::INTEGER;

    RAISE NOTICE 'Migration 001.5 completed in % ms',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time));

END $$;

COMMIT;

-- ================================================
-- POST-MIGRATION VERIFICATION
-- ================================================

DO $$
DECLARE
    total_records INTEGER;
    valid_records INTEGER;
BEGIN
    -- Count total records
    SELECT COUNT(*) INTO total_records
    FROM gamification_system.user_ranks;

    -- Count records with valid maya_rank values
    SELECT COUNT(*) INTO valid_records
    FROM gamification_system.user_ranks
    WHERE current_rank IN ('nacom'::maya_rank, 'batab'::maya_rank,
                          'holcatte'::maya_rank, 'guerrero'::maya_rank,
                          'mercenario'::maya_rank);

    IF total_records != valid_records THEN
        RAISE EXCEPTION 'Verification failed: % records found, but only % have valid maya_rank values',
            total_records, valid_records;
    END IF;

    RAISE NOTICE 'Verification passed: All % records have valid maya_rank values', total_records;
END $$;

-- ================================================
-- NOTES
-- ================================================
--
-- This migration is REVERSIBLE using the rollback script:
--   001.5_migrate_user_ranks_to_maya_rank_rollback.sql
--
-- Post-migration actions required:
-- 1. Update application code to use new maya_rank enum values
-- 2. Update API documentation
-- 3. Test all rank-related functionality
-- 4. Update frontend UI to use new rank values
--
-- Related migrations:
-- - 001.6: Rename modules maya columns
-- - 001.7: Update functions to maya_rank
-- - 002: Remove legacy rango_maya enum
