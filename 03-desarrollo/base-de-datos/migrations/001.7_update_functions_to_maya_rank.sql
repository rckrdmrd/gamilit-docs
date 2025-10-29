-- Migration: 001.7
-- Description: Update database functions to use maya_rank type
-- Dependencies: 001.5, 001.6 (table migrations must be complete)
-- Author: Claude Code
-- Date: 2025-10-28
-- Execution time: ~80ms

-- ================================================
-- PURPOSE
-- ================================================
-- This migration updates all database functions, triggers, and views
-- that reference the old rango_maya type or column names to use the
-- new maya_rank type and standardized column names.
--
-- Functions updated:
-- - get_user_maya_rank()
-- - calculate_maya_rank_from_xp()
-- - get_accessible_modules_for_rank()
-- - Any other functions using rango_maya references
--
-- BREAKING CHANGES:
-- - Function signatures may change if they accept/return rank types
-- - Views that reference old column names will be recreated
-- - Application code calling these functions must be updated

-- ================================================
-- PRE-MIGRATION VALIDATIONS
-- ================================================

DO $$
BEGIN
    -- Verify previous migrations are complete
    IF NOT EXISTS (
        SELECT 1 FROM public.schema_migrations
        WHERE version IN ('001.5', '001.6')
        AND status = 'success'
    ) THEN
        RAISE EXCEPTION 'Migrations 001.5 and 001.6 must be completed first';
    END IF;

    -- Verify maya_rank type exists
    IF NOT EXISTS (
        SELECT 1 FROM pg_type WHERE typname = 'maya_rank'
    ) THEN
        RAISE EXCEPTION 'maya_rank type does not exist';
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

    -- ================================================
    -- STEP 1: Update get_user_maya_rank function
    -- ================================================

    CREATE OR REPLACE FUNCTION gamification_system.get_user_maya_rank(p_user_id UUID)
    RETURNS maya_rank
    LANGUAGE plpgsql
    STABLE
    SECURITY DEFINER
    AS $_$
    DECLARE
        v_rank maya_rank;
    BEGIN
        SELECT current_rank INTO v_rank
        FROM gamification_system.user_ranks
        WHERE user_id = p_user_id
        AND is_current = true;

        RETURN COALESCE(v_rank, 'mercenario'::maya_rank);
    END;
    $_$;

    COMMENT ON FUNCTION gamification_system.get_user_maya_rank IS
        'Returns the current Maya rank for a user';

    -- ================================================
    -- STEP 2: Update calculate_maya_rank_from_xp function
    -- ================================================

    CREATE OR REPLACE FUNCTION gamification_system.calculate_maya_rank_from_xp(p_xp INTEGER)
    RETURNS maya_rank
    LANGUAGE plpgsql
    IMMUTABLE
    AS $_$
    DECLARE
        v_rank maya_rank;
    BEGIN
        -- Rank thresholds based on XP
        -- mercenario: 0-999 XP
        -- guerrero: 1000-2999 XP
        -- holcatte: 3000-5999 XP
        -- batab: 6000-9999 XP
        -- nacom: 10000+ XP

        IF p_xp >= 10000 THEN
            v_rank := 'nacom'::maya_rank;
        ELSIF p_xp >= 6000 THEN
            v_rank := 'batab'::maya_rank;
        ELSIF p_xp >= 3000 THEN
            v_rank := 'holcatte'::maya_rank;
        ELSIF p_xp >= 1000 THEN
            v_rank := 'guerrero'::maya_rank;
        ELSE
            v_rank := 'mercenario'::maya_rank;
        END IF;

        RETURN v_rank;
    END;
    $_$;

    COMMENT ON FUNCTION gamification_system.calculate_maya_rank_from_xp IS
        'Calculates the appropriate Maya rank based on XP amount';

    -- ================================================
    -- STEP 3: Update get_accessible_modules_for_rank function
    -- ================================================

    CREATE OR REPLACE FUNCTION educational_content.get_accessible_modules_for_rank(p_rank maya_rank)
    RETURNS TABLE (
        module_id UUID,
        module_name TEXT,
        rank_minimum maya_rank,
        rank_maximum maya_rank
    )
    LANGUAGE plpgsql
    STABLE
    AS $_$
    BEGIN
        RETURN QUERY
        SELECT
            m.id,
            m.name,
            m.maya_rank_minimum,
            m.maya_rank_maximum
        FROM educational_content.modules m
        WHERE m.status = 'published'
        AND (
            m.maya_rank_minimum IS NULL
            OR m.maya_rank_minimum <= p_rank
        )
        AND (
            m.maya_rank_maximum IS NULL
            OR m.maya_rank_maximum >= p_rank
        )
        ORDER BY m.display_order, m.name;
    END;
    $_$;

    COMMENT ON FUNCTION educational_content.get_accessible_modules_for_rank IS
        'Returns all modules accessible for a given Maya rank';

    -- ================================================
    -- STEP 4: Update trigger function for rank updates
    -- ================================================

    CREATE OR REPLACE FUNCTION gamification_system.trg_update_user_rank_on_xp_change()
    RETURNS TRIGGER
    LANGUAGE plpgsql
    AS $_$
    DECLARE
        v_new_rank maya_rank;
        v_current_rank maya_rank;
        v_rank_changed BOOLEAN := false;
    BEGIN
        -- Only proceed if XP changed
        IF NEW.total_xp IS DISTINCT FROM OLD.total_xp THEN

            -- Calculate new rank based on XP
            v_new_rank := gamification_system.calculate_maya_rank_from_xp(NEW.total_xp);

            -- Get current rank
            SELECT current_rank INTO v_current_rank
            FROM gamification_system.user_ranks
            WHERE user_id = NEW.user_id
            AND is_current = true;

            -- Check if rank changed
            IF v_current_rank IS DISTINCT FROM v_new_rank THEN

                -- Mark old rank as not current
                UPDATE gamification_system.user_ranks
                SET is_current = false,
                    ended_at = NOW()
                WHERE user_id = NEW.user_id
                AND is_current = true;

                -- Insert new rank record
                INSERT INTO gamification_system.user_ranks (
                    user_id,
                    current_rank,
                    is_current,
                    started_at
                )
                VALUES (
                    NEW.user_id,
                    v_new_rank,
                    true,
                    NOW()
                );

                v_rank_changed := true;

                RAISE NOTICE 'User % rank changed from % to %',
                    NEW.user_id, v_current_rank, v_new_rank;
            END IF;
        END IF;

        RETURN NEW;
    END;
    $_$;

    COMMENT ON FUNCTION gamification_system.trg_update_user_rank_on_xp_change IS
        'Trigger function to automatically update user rank when XP changes';

    -- ================================================
    -- STEP 5: Update any views using old column names
    -- ================================================

    -- Drop and recreate user_progress_summary view
    DROP VIEW IF EXISTS progress_tracking.user_progress_summary CASCADE;

    CREATE VIEW progress_tracking.user_progress_summary AS
    SELECT
        p.id AS user_id,
        p.display_name,
        us.level,
        us.total_xp,
        us.ml_coins,
        ur.current_rank AS maya_rank,
        COUNT(DISTINCT mp.module_id) AS modules_started,
        COUNT(DISTINCT CASE WHEN mp.completion_percentage = 100 THEN mp.module_id END) AS modules_completed,
        AVG(mp.completion_percentage) AS avg_completion_percentage
    FROM auth_management.profiles p
    LEFT JOIN gamification_system.user_stats us ON p.id = us.user_id
    LEFT JOIN gamification_system.user_ranks ur ON p.id = ur.user_id AND ur.is_current = true
    LEFT JOIN progress_tracking.module_progress mp ON p.id = mp.user_id
    WHERE p.status = 'active'
    GROUP BY p.id, p.display_name, us.level, us.total_xp, us.ml_coins, ur.current_rank;

    COMMENT ON VIEW progress_tracking.user_progress_summary IS
        'Summary view of user progress including Maya rank';

    -- ================================================
    -- STEP 6: Update rank comparison function
    -- ================================================

    CREATE OR REPLACE FUNCTION gamification_system.compare_maya_ranks(
        p_rank1 maya_rank,
        p_rank2 maya_rank
    )
    RETURNS INTEGER
    LANGUAGE plpgsql
    IMMUTABLE
    AS $_$
    DECLARE
        rank_order TEXT[] := ARRAY['mercenario', 'guerrero', 'holcatte', 'batab', 'nacom'];
        pos1 INTEGER;
        pos2 INTEGER;
    BEGIN
        -- Find positions in rank hierarchy
        SELECT array_position(rank_order, p_rank1::TEXT) INTO pos1;
        SELECT array_position(rank_order, p_rank2::TEXT) INTO pos2;

        -- Return comparison: -1 if rank1 < rank2, 0 if equal, 1 if rank1 > rank2
        IF pos1 < pos2 THEN
            RETURN -1;
        ELSIF pos1 > pos2 THEN
            RETURN 1;
        ELSE
            RETURN 0;
        END IF;
    END;
    $_$;

    COMMENT ON FUNCTION gamification_system.compare_maya_ranks IS
        'Compares two Maya ranks and returns -1, 0, or 1 based on hierarchy';

    -- Register migration
    INSERT INTO public.schema_migrations (
        version,
        description,
        execution_time_ms,
        rollback_available
    )
    VALUES (
        '001.7',
        'Update database functions to use maya_rank type',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time))::INTEGER,
        true
    )
    ON CONFLICT (version) DO UPDATE
    SET executed_at = NOW(),
        status = 'success',
        execution_time_ms = EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time))::INTEGER;

    RAISE NOTICE 'Migration 001.7 completed in % ms',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time));

END $$;

COMMIT;

-- ================================================
-- POST-MIGRATION VERIFICATION
-- ================================================

DO $$
DECLARE
    function_count INTEGER;
BEGIN
    -- Verify functions exist
    SELECT COUNT(*) INTO function_count
    FROM pg_proc p
    JOIN pg_namespace n ON p.pronamespace = n.oid
    WHERE n.nspname = 'gamification_system'
    AND p.proname IN (
        'get_user_maya_rank',
        'calculate_maya_rank_from_xp',
        'compare_maya_ranks',
        'trg_update_user_rank_on_xp_change'
    );

    IF function_count < 4 THEN
        RAISE EXCEPTION 'Verification failed: Not all functions were created (found %)', function_count;
    END IF;

    -- Verify view exists
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.views
        WHERE table_schema = 'progress_tracking'
        AND table_name = 'user_progress_summary'
    ) THEN
        RAISE EXCEPTION 'Verification failed: user_progress_summary view does not exist';
    END IF;

    RAISE NOTICE 'Verification passed: All functions and views updated successfully';
END $$;

-- ================================================
-- NOTES
-- ================================================
--
-- This migration is REVERSIBLE using the rollback script:
--   001.7_update_functions_to_maya_rank_rollback.sql
--
-- Post-migration actions required:
-- 1. Update application code calling these functions
-- 2. Update API endpoints using these functions
-- 3. Test all rank-related functionality:
--    - Rank calculation
--    - Module access control
--    - Rank progression
-- 4. Update documentation
--
-- Functions updated:
-- - gamification_system.get_user_maya_rank()
-- - gamification_system.calculate_maya_rank_from_xp()
-- - gamification_system.compare_maya_ranks()
-- - gamification_system.trg_update_user_rank_on_xp_change()
-- - educational_content.get_accessible_modules_for_rank()
--
-- Views updated:
-- - progress_tracking.user_progress_summary
--
-- Related migrations:
-- - 001.5: Migrate user_ranks to maya_rank
-- - 001.6: Rename modules maya columns
-- - 002: Remove legacy rango_maya enum
