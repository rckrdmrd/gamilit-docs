-- Rollback Migration: 001.6
-- Description: Rollback modules columns from maya_rank naming back to rango_maya
-- Author: Claude Code
-- Date: 2025-10-28

-- ================================================
-- WARNING
-- ================================================
-- This rollback script will revert column names from English
-- (maya_rank_minimum/maximum) back to Spanish (rango_maya_minimo/maximo).

-- ================================================
-- PRE-ROLLBACK VALIDATIONS
-- ================================================

DO $$
BEGIN
    -- Verify the migration was applied
    IF NOT EXISTS (
        SELECT 1 FROM public.schema_migrations
        WHERE version = '001.6'
    ) THEN
        RAISE EXCEPTION 'Migration 001.6 was never applied, cannot rollback';
    END IF;

    -- Verify new columns exist
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'educational_content'
        AND table_name = 'modules'
        AND column_name IN ('maya_rank_minimum', 'maya_rank_maximum')
    ) THEN
        RAISE EXCEPTION 'New columns do not exist, migration may not have been applied correctly';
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

    -- Step 1: Recreate rango_maya type if needed
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'rango_maya') THEN
        CREATE TYPE rango_maya AS ENUM (
            'nacom', 'batab', 'holcatte', 'guerrero', 'mercenario'
        );
    END IF;

    -- Step 2: Rename columns back to Spanish names
    ALTER TABLE educational_content.modules
        RENAME COLUMN maya_rank_minimum TO rango_maya_minimo;

    ALTER TABLE educational_content.modules
        RENAME COLUMN maya_rank_maximum TO rango_maya_maximo;

    -- Step 3: If columns need type conversion back to rango_maya
    -- Add temporary columns
    ALTER TABLE educational_content.modules
        ADD COLUMN IF NOT EXISTS rango_maya_minimo_old rango_maya;

    ALTER TABLE educational_content.modules
        ADD COLUMN IF NOT EXISTS rango_maya_maximo_old rango_maya;

    -- Copy data
    UPDATE educational_content.modules
    SET
        rango_maya_minimo_old = rango_maya_minimo::TEXT::rango_maya,
        rango_maya_maximo_old = rango_maya_maximo::TEXT::rango_maya;

    -- Drop new columns
    ALTER TABLE educational_content.modules
        DROP COLUMN IF EXISTS rango_maya_minimo,
        DROP COLUMN IF EXISTS rango_maya_maximo;

    -- Rename back
    ALTER TABLE educational_content.modules
        RENAME COLUMN rango_maya_minimo_old TO rango_maya_minimo;

    ALTER TABLE educational_content.modules
        RENAME COLUMN rango_maya_maximo_old TO rango_maya_maximo;

    -- Step 4: Recreate indexes with old names
    DROP INDEX IF EXISTS educational_content.idx_modules_maya_rank_minimum;
    DROP INDEX IF EXISTS educational_content.idx_modules_maya_rank_maximum;

    CREATE INDEX IF NOT EXISTS idx_modules_rango_minimo
        ON educational_content.modules(rango_maya_minimo);

    CREATE INDEX IF NOT EXISTS idx_modules_rango_maximo
        ON educational_content.modules(rango_maya_maximo);

    -- Update migration status
    UPDATE public.schema_migrations
    SET status = 'rolled_back',
        notes = 'Rolled back at ' || NOW()
    WHERE version = '001.6';

    RAISE NOTICE 'Rollback 001.6 completed in % ms',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time));

END $$;

COMMIT;

-- ================================================
-- VERIFICATION
-- ================================================

DO $$
BEGIN
    -- Verify old column names exist
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'educational_content'
        AND table_name = 'modules'
        AND column_name IN ('rango_maya_minimo', 'rango_maya_maximo')
    ) THEN
        RAISE EXCEPTION 'Rollback verification failed: Old column names do not exist';
    END IF;

    -- Verify new column names don't exist
    IF EXISTS (
        SELECT 1 FROM information_schema.columns
        WHERE table_schema = 'educational_content'
        AND table_name = 'modules'
        AND column_name IN ('maya_rank_minimum', 'maya_rank_maximum')
    ) THEN
        RAISE EXCEPTION 'Rollback verification failed: New column names still exist';
    END IF;

    RAISE NOTICE 'Rollback verification passed';
END $$;
