-- Migration: 001
-- Description: Initial database schema
-- Dependencies: None (base schema)
-- Author: GAMILIT Team
-- Date: 2025-10-27
-- Execution time: Variable (depends on schema size)

-- ================================================
-- PURPOSE
-- ================================================
-- This migration represents the initial database schema for the
-- GAMILIT platform. It includes all base tables, types, functions,
-- triggers, views, and RLS policies.
--
-- The actual DDL files are located in:
--   /docs/03-desarrollo/base-de-datos/backup-ddl/gamilit_platform/
--
-- This migration file serves as a reference and tracking record
-- for the base schema.

-- ================================================
-- IMPORTANT NOTE
-- ================================================
-- This migration is NOT meant to be executed directly from this file.
-- Instead, execute the DDL files from the backup-ddl directory in
-- the correct order.
--
-- The base schema includes:
-- - All custom types and enums (including maya_rank)
-- - All schemas (auth_management, gamification_system, etc.)
-- - All tables with constraints
-- - All indexes
-- - All functions and stored procedures
-- - All triggers
-- - All views and materialized views
-- - All RLS policies
-- - Seed data

-- ================================================
-- EXECUTION ORDER FOR INITIAL SETUP
-- ================================================
--
-- To set up the complete initial schema, execute these files in order:
--
-- 1. Create schemas and types:
--    - backup-ddl/gamilit_platform/01-create-schemas.sql
--
-- 2. Create tables by schema (in dependency order):
--    - backup-ddl/gamilit_platform/schemas/auth_management/tables/*.sql
--    - backup-ddl/gamilit_platform/schemas/gamification_system/tables/*.sql
--    - backup-ddl/gamilit_platform/schemas/educational_content/tables/*.sql
--    - backup-ddl/gamilit_platform/schemas/progress_tracking/tables/*.sql
--    - backup-ddl/gamilit_platform/schemas/social_features/tables/*.sql
--    - backup-ddl/gamilit_platform/schemas/content_management/tables/*.sql
--    - backup-ddl/gamilit_platform/schemas/system_configuration/tables/*.sql
--    - backup-ddl/gamilit_platform/schemas/audit_logging/tables/*.sql
--
-- 3. Create functions:
--    - backup-ddl/gamilit_platform/schemas/*/functions/*.sql
--
-- 4. Create triggers:
--    - backup-ddl/gamilit_platform/schemas/*/triggers/*.sql
--
-- 5. Create views:
--    - backup-ddl/gamilit_platform/schemas/*/views/*.sql
--
-- 6. Create RLS policies:
--    - backup-ddl/gamilit_platform/schemas/*/rls-policies/*.sql
--
-- 7. Insert seed data:
--    - backup-ddl/gamilit_platform/seed-data/*/*.sql

-- ================================================
-- MIGRATION TRACKING
-- ================================================

BEGIN;

-- Register this migration as completed
-- (This assumes the base schema was already set up from DDL files)
INSERT INTO public.schema_migrations (
    version,
    description,
    execution_time_ms,
    rollback_available,
    notes
)
VALUES (
    '001',
    'Initial database schema',
    NULL,  -- Execution time varies based on setup
    false, -- Base schema doesn't have a traditional rollback
    'Base schema created from DDL files in backup-ddl/gamilit_platform/. This migration serves as a tracking record.'
)
ON CONFLICT (version) DO UPDATE
SET notes = EXCLUDED.notes || ' | Re-registered at ' || NOW();

COMMIT;

-- ================================================
-- KEY SCHEMA COMPONENTS
-- ================================================
--
-- SCHEMAS:
-- - gamilit (utility functions)
-- - auth_management (users, profiles, sessions)
-- - gamification_system (ranks, stats, achievements)
-- - educational_content (modules, exercises, assessments)
-- - progress_tracking (submissions, progress)
-- - social_features (classrooms, teams, schools)
-- - content_management (media, templates)
-- - system_configuration (settings, feature flags)
-- - audit_logging (system logs, alerts)
--
-- KEY TYPES:
-- - maya_rank: Enum for Maya rank system (nacom, batab, holcatte, guerrero, mercenario)
-- - gamilit_role: User roles (student, teacher, admin, system_admin)
-- - user_status: User account status
-- - difficulty_level: Exercise difficulty
-- - exercise_type: Types of exercises
-- - module_status: Module publication status
-- - submission_status: Exercise submission status
--
-- KEY TABLES:
-- - auth_management.profiles: User profiles
-- - auth_management.user_sessions: Session management
-- - gamification_system.user_stats: User statistics
-- - gamification_system.user_ranks: Maya rank tracking
-- - gamification_system.achievements: Achievement definitions
-- - educational_content.modules: Learning modules
-- - educational_content.exercises: Exercises
-- - progress_tracking.exercise_submissions: Student work
-- - progress_tracking.module_progress: Progress tracking
--
-- REFERENCE:
-- For complete schema documentation, see:
--   /docs/03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md

-- ================================================
-- NOTES
-- ================================================
--
-- This is a reference migration that documents the initial schema.
-- The actual schema is created from the DDL files in backup-ddl.
--
-- Subsequent migrations (001.5, 001.6, 001.7, 002) modify this
-- base schema to standardize on the maya_rank type system.
--
-- Related migrations:
-- - 001.5: Migrate user_ranks to maya_rank
-- - 001.6: Rename modules maya columns
-- - 001.7: Update functions to maya_rank
-- - 002: Remove legacy rango_maya enum
