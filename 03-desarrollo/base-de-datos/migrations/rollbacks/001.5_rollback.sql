-- Rollback Migration: 001.5
-- Description: Rollback user_ranks table from maya_rank back to rango_maya
-- Author: Claude Code
-- Date: 2025-10-28

-- ================================================
-- WARNING
-- ================================================
-- This rollback script will revert the user_ranks table to use
-- rango_maya type instead of maya_rank. Use with caution.
--
-- Prerequisites:
-- - rango_maya type must exist
-- - If type was deleted, recreate it first
-- - Backup database before running this rollback

-- ================================================
-- PRE-ROLLBACK VALIDATIONS
-- ================================================

DO $$
BEGIN
    -- Verify the migration was applied
    IF NOT EXISTS (
        SELECT 1 FROM public.schema_migrations
        WHERE version = '001.5'
    ) THEN
        RAISE EXCEPTION 'Migration 001.5 was never applied, cannot rollback';
    END IF;

    -- Verify user_ranks table exists
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.tables
        WHERE table_schema = 'gamification_system'
        AND table_name = 'user_ranks'
    ) THEN
        RAISE EXCEPTION 'user_ranks table does not exist';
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

    -- Step 1: Recreate rango_maya type if it doesn't exist
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'rango_maya') THEN
        CREATE TYPE rango_maya AS ENUM (
            'nacom', 'batab', 'holcatte', 'guerrero', 'mercenario'
        );
        RAISE NOTICE 'Recreated rango_maya type';
    END IF;

    -- Step 2: Add temporary column with rango_maya type
    ALTER TABLE gamification_system.user_ranks
        ADD COLUMN IF NOT EXISTS current_rank_old rango_maya;

    -- Step 3: Copy data from maya_rank to rango_maya
    UPDATE gamification_system.user_ranks
    SET current_rank_old = current_rank::TEXT::rango_maya;

    -- Step 4: Drop maya_rank column
    ALTER TABLE gamification_system.user_ranks
        DROP COLUMN IF EXISTS current_rank;

    -- Step 5: Rename column back
    ALTER TABLE gamification_system.user_ranks
        RENAME COLUMN current_rank_old TO current_rank;

    -- Step 6: Recreate constraints
    ALTER TABLE gamification_system.user_ranks
        ALTER COLUMN current_rank SET NOT NULL;

    ALTER TABLE gamification_system.user_ranks
        ALTER COLUMN current_rank SET DEFAULT 'mercenario'::rango_maya;

    -- Step 7: Recreate indexes
    CREATE INDEX IF NOT EXISTS idx_user_ranks_current_rank
        ON gamification_system.user_ranks(current_rank);

    -- Update migration status
    UPDATE public.schema_migrations
    SET status = 'rolled_back',
        notes = 'Rolled back at ' || NOW()
    WHERE version = '001.5';

    RAISE NOTICE 'Rollback 001.5 completed in % ms',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time));

END $$;

COMMIT;

-- ================================================
-- VERIFICATION
-- ================================================

DO $$
BEGIN
    -- Verify column is rango_maya type
    IF NOT EXISTS (
        SELECT 1
        FROM information_schema.columns c
        JOIN pg_type t ON c.udt_name = t.typname
        WHERE c.table_schema = 'gamification_system'
        AND c.table_name = 'user_ranks'
        AND c.column_name = 'current_rank'
        AND t.typname = 'rango_maya'
    ) THEN
        RAISE EXCEPTION 'Rollback verification failed: current_rank is not rango_maya type';
    END IF;

    RAISE NOTICE 'Rollback verification passed';
END $$;
