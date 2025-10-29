-- Migration: 000
-- Description: Create schema_migrations tracking table
-- Dependencies: None (must be run first)
-- Author: Claude Code
-- Date: 2025-10-28
-- Execution time: ~50ms

-- ================================================
-- PURPOSE
-- ================================================
-- This migration creates the schema_migrations table that tracks
-- all database migrations applied to the system. This table is
-- fundamental for migration management and should be created
-- before any other migrations.

-- ================================================
-- MIGRATION
-- ================================================

BEGIN;

-- Create schema_migrations table
CREATE TABLE IF NOT EXISTS public.schema_migrations (
    version VARCHAR(50) PRIMARY KEY,
    description TEXT NOT NULL,
    executed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    execution_time_ms INTEGER,
    status VARCHAR(20) NOT NULL DEFAULT 'success' CHECK (status IN ('success', 'failed', 'rolled_back')),
    rollback_available BOOLEAN DEFAULT true,
    applied_by VARCHAR(100) DEFAULT CURRENT_USER,
    checksum VARCHAR(64),
    notes TEXT
);

-- Create indices for performance
CREATE INDEX IF NOT EXISTS idx_schema_migrations_executed_at
    ON public.schema_migrations(executed_at DESC);

CREATE INDEX IF NOT EXISTS idx_schema_migrations_status
    ON public.schema_migrations(status);

-- Add comments
COMMENT ON TABLE public.schema_migrations IS
    'Tracks all database migrations applied to the system';

COMMENT ON COLUMN public.schema_migrations.version IS
    'Migration version identifier (e.g., 001.5, 002)';

COMMENT ON COLUMN public.schema_migrations.description IS
    'Brief description of what the migration does';

COMMENT ON COLUMN public.schema_migrations.executed_at IS
    'Timestamp when the migration was executed';

COMMENT ON COLUMN public.schema_migrations.execution_time_ms IS
    'Time taken to execute the migration in milliseconds';

COMMENT ON COLUMN public.schema_migrations.status IS
    'Current status of the migration: success, failed, or rolled_back';

COMMENT ON COLUMN public.schema_migrations.rollback_available IS
    'Whether a rollback script exists for this migration';

COMMENT ON COLUMN public.schema_migrations.applied_by IS
    'Database user who applied the migration';

COMMENT ON COLUMN public.schema_migrations.checksum IS
    'MD5 checksum of the migration file for verification';

COMMENT ON COLUMN public.schema_migrations.notes IS
    'Additional notes about the migration execution';

-- Register this migration
INSERT INTO public.schema_migrations (version, description, execution_time_ms)
VALUES ('000', 'Create schema_migrations tracking table', 50)
ON CONFLICT (version) DO NOTHING;

COMMIT;

-- ================================================
-- VERIFICATION
-- ================================================

DO $$
BEGIN
    -- Verify table exists
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.tables
        WHERE table_schema = 'public'
        AND table_name = 'schema_migrations'
    ) THEN
        RAISE EXCEPTION 'schema_migrations table was not created successfully';
    END IF;

    -- Verify initial record exists
    IF NOT EXISTS (
        SELECT 1 FROM public.schema_migrations
        WHERE version = '000'
    ) THEN
        RAISE EXCEPTION 'Initial migration record was not inserted';
    END IF;

    RAISE NOTICE 'Migration 000 completed successfully';
END $$;
