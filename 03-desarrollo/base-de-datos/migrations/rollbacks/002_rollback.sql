-- Rollback Migration: 002
-- Description: Recreate legacy rango_maya enum type
-- Author: Claude Code
-- Date: 2025-10-28

-- ================================================
-- WARNING
-- ================================================
-- This rollback recreates the rango_maya type that was removed in
-- migration 002. However, this alone is NOT sufficient to fully
-- rollback the entire migration series.
--
-- To fully rollback the maya_rank migration series, you must:
-- 1. Run this rollback (002_rollback.sql)
-- 2. Run 001.7_rollback.sql
-- 3. Run 001.6_rollback.sql
-- 4. Run 001.5_rollback.sql
--
-- IN THAT ORDER (reverse of application order)

-- ================================================
-- PRE-ROLLBACK VALIDATIONS
-- ================================================

DO $$
BEGIN
    -- Verify the migration was applied
    IF NOT EXISTS (
        SELECT 1 FROM public.schema_migrations
        WHERE version = '002'
    ) THEN
        RAISE EXCEPTION 'Migration 002 was never applied, cannot rollback';
    END IF;

    -- Check if rango_maya already exists
    IF EXISTS (SELECT 1 FROM pg_type WHERE typname = 'rango_maya') THEN
        RAISE NOTICE 'rango_maya type already exists, skipping recreation';
        RETURN;
    END IF;

    RAISE NOTICE 'Pre-rollback validations passed';
END $$;

-- ================================================
-- ROLLBACK
-- ================================================

BEGIN;

DO $$
DECLARE
    start_time TIMESTAMPTZ := clock_timestamp();
BEGIN

    -- Step 1: Recreate rango_maya enum type
    CREATE TYPE rango_maya AS ENUM (
        'nacom',
        'batab',
        'holcatte',
        'guerrero',
        'mercenario'
    );

    RAISE NOTICE 'Recreated rango_maya enum type';

    -- Step 2: Add comment
    COMMENT ON TYPE rango_maya IS
        'Maya rank system (LEGACY - use maya_rank instead after migrations)';

    -- Update migration status
    UPDATE public.schema_migrations
    SET status = 'rolled_back',
        notes = 'Rolled back at ' || NOW() || '. Type recreated but not yet in use.'
    WHERE version = '002';

    RAISE NOTICE 'Rollback 002 completed in % ms',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time));

    -- Important notice
    RAISE NOTICE '========================================';
    RAISE NOTICE 'IMPORTANT: Rollback 002 completed';
    RAISE NOTICE '========================================';
    RAISE NOTICE 'The rango_maya type has been recreated.';
    RAISE NOTICE 'However, no tables/functions are using it yet.';
    RAISE NOTICE '';
    RAISE NOTICE 'To complete the full rollback, run:';
    RAISE NOTICE '  1. 001.7_rollback.sql';
    RAISE NOTICE '  2. 001.6_rollback.sql';
    RAISE NOTICE '  3. 001.5_rollback.sql';
    RAISE NOTICE '========================================';

END $$;

COMMIT;

-- ================================================
-- VERIFICATION
-- ================================================

DO $$
DECLARE
    enum_values TEXT[];
BEGIN
    -- Verify rango_maya exists
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'rango_maya') THEN
        RAISE EXCEPTION 'Rollback verification failed: rango_maya type was not created';
    END IF;

    -- Verify enum values
    SELECT array_agg(enumlabel ORDER BY enumsortorder)
    INTO enum_values
    FROM pg_enum
    WHERE enumtypid = 'rango_maya'::regtype;

    IF enum_values != ARRAY['nacom', 'batab', 'holcatte', 'guerrero', 'mercenario'] THEN
        RAISE EXCEPTION 'Rollback verification failed: Enum values are incorrect. Got: %', enum_values;
    END IF;

    RAISE NOTICE 'Rollback verification passed';
END $$;

-- ================================================
-- NOTES
-- ================================================
--
-- This rollback only recreates the type definition.
-- It does NOT:
-- - Migrate any tables back to using rango_maya
-- - Update any functions
-- - Modify any views
--
-- Those operations require running the other rollback scripts
-- in reverse order (001.7, 001.6, 001.5).
