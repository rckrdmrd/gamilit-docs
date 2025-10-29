-- Migration: 002
-- Description: Remove legacy rango_maya enum type
-- Dependencies: 001.5, 001.6, 001.7 (all maya_rank migrations must be complete)
-- Author: Claude Code
-- Date: 2025-10-28
-- Execution time: ~50ms

-- ================================================
-- PURPOSE
-- ================================================
-- This migration removes the legacy rango_maya enum type after all
-- tables, functions, and views have been migrated to use the new
-- maya_rank type. This completes the maya_rank standardization effort.
--
-- This is the final step in the rank type migration series:
-- 001.5 -> Migrated user_ranks table
-- 001.6 -> Migrated modules table columns
-- 001.7 -> Migrated all functions and views
-- 002   -> Remove legacy type (this migration)
--
-- BREAKING CHANGES:
-- - rango_maya type will be completely removed
-- - Any remaining code using rango_maya will fail
-- - This migration is IRREVERSIBLE without data loss
--
-- WARNING:
-- This is a destructive migration. Ensure all dependencies have been
-- migrated to maya_rank before running this migration.

-- ================================================
-- PRE-MIGRATION VALIDATIONS
-- ================================================

DO $$
DECLARE
    dependent_count INTEGER;
    dependent_objects TEXT;
BEGIN
    -- Verify all previous migrations are complete
    IF NOT EXISTS (
        SELECT 1
        FROM public.schema_migrations
        WHERE version IN ('001.5', '001.6', '001.7')
        AND status = 'success'
        HAVING COUNT(*) = 3
    ) THEN
        RAISE EXCEPTION 'All previous migrations (001.5, 001.6, 001.7) must be completed successfully first';
    END IF;

    -- Check if rango_maya type exists
    IF NOT EXISTS (
        SELECT 1 FROM pg_type WHERE typname = 'rango_maya'
    ) THEN
        RAISE NOTICE 'rango_maya type does not exist. Migration may have already been applied.';
        RETURN;
    END IF;

    -- Find any remaining dependencies on rango_maya
    SELECT COUNT(*)
    INTO dependent_count
    FROM pg_attribute a
    JOIN pg_class c ON a.attrelid = c.oid
    JOIN pg_namespace n ON c.relnamespace = n.oid
    JOIN pg_type t ON a.atttypid = t.oid
    WHERE t.typname = 'rango_maya'
    AND c.relkind IN ('r', 'v', 'm')  -- tables, views, materialized views
    AND NOT a.attisdropped;

    IF dependent_count > 0 THEN
        -- Get details of dependent objects
        SELECT string_agg(
            n.nspname || '.' || c.relname || '.' || a.attname,
            ', '
        )
        INTO dependent_objects
        FROM pg_attribute a
        JOIN pg_class c ON a.attrelid = c.oid
        JOIN pg_namespace n ON c.relnamespace = n.oid
        JOIN pg_type t ON a.atttypid = t.oid
        WHERE t.typname = 'rango_maya'
        AND c.relkind IN ('r', 'v', 'm')
        AND NOT a.attisdropped;

        RAISE EXCEPTION 'Cannot remove rango_maya: % columns still use it: %',
            dependent_count, dependent_objects;
    END IF;

    -- Check for function dependencies
    SELECT COUNT(*)
    INTO dependent_count
    FROM pg_proc p
    WHERE p.prorettype = 'rango_maya'::regtype
    OR 'rango_maya'::regtype = ANY(p.proargtypes);

    IF dependent_count > 0 THEN
        RAISE EXCEPTION 'Cannot remove rango_maya: % functions still reference it',
            dependent_count;
    END IF;

    RAISE NOTICE 'Pre-migration validations passed: No dependencies on rango_maya found';
END $$;

-- ================================================
-- MIGRATION
-- ================================================

BEGIN;

-- Store start time for execution time calculation
DO $$
DECLARE
    start_time TIMESTAMPTZ := clock_timestamp();
    type_exists BOOLEAN;
BEGIN

    -- Check if type exists
    SELECT EXISTS (
        SELECT 1 FROM pg_type WHERE typname = 'rango_maya'
    ) INTO type_exists;

    IF type_exists THEN

        -- Step 1: Drop the legacy enum type
        -- CASCADE will drop any remaining dependencies (should be none if validations passed)
        DROP TYPE IF EXISTS rango_maya CASCADE;

        RAISE NOTICE 'Legacy rango_maya enum type has been removed';

    ELSE
        RAISE NOTICE 'rango_maya type does not exist, skipping removal';
    END IF;

    -- Register migration
    INSERT INTO public.schema_migrations (
        version,
        description,
        execution_time_ms,
        rollback_available
    )
    VALUES (
        '002',
        'Remove legacy rango_maya enum type',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time))::INTEGER,
        false  -- This migration is NOT reversible without recreating the type
    )
    ON CONFLICT (version) DO UPDATE
    SET executed_at = NOW(),
        status = 'success',
        execution_time_ms = EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time))::INTEGER,
        rollback_available = false;

    RAISE NOTICE 'Migration 002 completed in % ms',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time));

END $$;

COMMIT;

-- ================================================
-- POST-MIGRATION VERIFICATION
-- ================================================

DO $$
DECLARE
    type_exists BOOLEAN;
    maya_rank_exists BOOLEAN;
BEGIN
    -- Verify rango_maya no longer exists
    SELECT EXISTS (
        SELECT 1 FROM pg_type WHERE typname = 'rango_maya'
    ) INTO type_exists;

    IF type_exists THEN
        RAISE EXCEPTION 'Verification failed: rango_maya type still exists';
    END IF;

    -- Verify maya_rank still exists
    SELECT EXISTS (
        SELECT 1 FROM pg_type WHERE typname = 'maya_rank'
    ) INTO maya_rank_exists;

    IF NOT maya_rank_exists THEN
        RAISE EXCEPTION 'Verification failed: maya_rank type does not exist';
    END IF;

    RAISE NOTICE 'Verification passed: Legacy type removed, maya_rank type intact';
END $$;

-- ================================================
-- MIGRATION SERIES COMPLETION CHECK
-- ================================================

DO $$
DECLARE
    all_migrations_complete BOOLEAN;
BEGIN
    -- Check if all migrations in the maya_rank series are complete
    SELECT COUNT(*) = 4
    INTO all_migrations_complete
    FROM public.schema_migrations
    WHERE version IN ('001.5', '001.6', '001.7', '002')
    AND status = 'success';

    IF all_migrations_complete THEN
        RAISE NOTICE '========================================';
        RAISE NOTICE 'MAYA RANK MIGRATION SERIES COMPLETE';
        RAISE NOTICE '========================================';
        RAISE NOTICE 'All 4 migrations have been successfully applied:';
        RAISE NOTICE '  ✓ 001.5 - Migrate user_ranks to maya_rank';
        RAISE NOTICE '  ✓ 001.6 - Rename modules maya columns';
        RAISE NOTICE '  ✓ 001.7 - Update functions to maya_rank';
        RAISE NOTICE '  ✓ 002   - Remove legacy rango_maya enum';
        RAISE NOTICE '========================================';
        RAISE NOTICE 'Platform is now fully standardized on maya_rank type';
        RAISE NOTICE '========================================';
    ELSE
        RAISE WARNING 'Some migrations in the series are not complete';
    END IF;
END $$;

-- ================================================
-- NOTES
-- ================================================
--
-- This migration is NOT REVERSIBLE in the traditional sense.
-- If you need to rollback, you must:
-- 1. Recreate rango_maya type
-- 2. Run rollback scripts for 001.7, 001.6, 001.5 in reverse order
-- 3. Migrate all data back to rango_maya
--
-- This is a DESTRUCTIVE operation and should only be performed after:
-- 1. All migrations 001.5, 001.6, 001.7 are complete
-- 2. All application code has been updated to use maya_rank
-- 3. Thorough testing has been performed
-- 4. Database backup has been created
--
-- Post-migration actions required:
-- 1. Verify all application functionality works with maya_rank
-- 2. Update deployment documentation to reflect new type
-- 3. Remove any references to rango_maya from:
--    - Application code
--    - Documentation
--    - Migration templates
--    - Seed data scripts
-- 4. Celebrate! The migration series is complete.
--
-- Migration Series Summary:
-- This completes a 4-part migration series to standardize Maya rank
-- types across the entire GAMILIT platform. The platform now uses
-- a single, consistent maya_rank type with English naming conventions.
--
-- Benefits achieved:
-- - Consistent nomenclature across all schemas
-- - English naming for better international collaboration
-- - Type safety with strongly-typed enums
-- - Improved code maintainability
-- - Reduced risk of type confusion
--
-- Related migrations:
-- - 001.5: Migrate user_ranks to maya_rank (COMPLETED)
-- - 001.6: Rename modules maya columns (COMPLETED)
-- - 001.7: Update functions to maya_rank (COMPLETED)
-- - 002: Remove legacy rango_maya enum (THIS MIGRATION)
