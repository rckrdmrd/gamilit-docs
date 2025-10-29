-- Rollback Migration: 001.7
-- Description: Rollback functions back to use rango_maya type
-- Author: Claude Code
-- Date: 2025-10-28

-- ================================================
-- WARNING
-- ================================================
-- This rollback script will revert all functions back to using
-- rango_maya type instead of maya_rank.

-- ================================================
-- PRE-ROLLBACK VALIDATIONS
-- ================================================

DO $$
BEGIN
    -- Verify the migration was applied
    IF NOT EXISTS (
        SELECT 1 FROM public.schema_migrations
        WHERE version = '001.7'
    ) THEN
        RAISE EXCEPTION 'Migration 001.7 was never applied, cannot rollback';
    END IF;

    -- Verify rango_maya type exists
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'rango_maya') THEN
        RAISE EXCEPTION 'rango_maya type does not exist. Recreate it first or run rollback 001.5/001.6 first.';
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

    -- Revert get_user_maya_rank function to return rango_maya
    CREATE OR REPLACE FUNCTION gamification_system.get_user_maya_rank(p_user_id UUID)
    RETURNS rango_maya
    LANGUAGE plpgsql
    STABLE
    SECURITY DEFINER
    AS $_$
    DECLARE
        v_rank rango_maya;
    BEGIN
        SELECT current_rank INTO v_rank
        FROM gamification_system.user_ranks
        WHERE user_id = p_user_id
        AND is_current = true;

        RETURN COALESCE(v_rank, 'mercenario'::rango_maya);
    END;
    $_$;

    -- Revert calculate_maya_rank_from_xp
    CREATE OR REPLACE FUNCTION gamification_system.calculate_maya_rank_from_xp(p_xp INTEGER)
    RETURNS rango_maya
    LANGUAGE plpgsql
    IMMUTABLE
    AS $_$
    DECLARE
        v_rank rango_maya;
    BEGIN
        IF p_xp >= 10000 THEN
            v_rank := 'nacom'::rango_maya;
        ELSIF p_xp >= 6000 THEN
            v_rank := 'batab'::rango_maya;
        ELSIF p_xp >= 3000 THEN
            v_rank := 'holcatte'::rango_maya;
        ELSIF p_xp >= 1000 THEN
            v_rank := 'guerrero'::rango_maya;
        ELSE
            v_rank := 'mercenario'::rango_maya;
        END IF;

        RETURN v_rank;
    END;
    $_$;

    -- Revert get_accessible_modules_for_rank (using old column names)
    CREATE OR REPLACE FUNCTION educational_content.get_accessible_modules_for_rank(p_rank rango_maya)
    RETURNS TABLE (
        module_id UUID,
        module_name TEXT,
        rank_minimum rango_maya,
        rank_maximum rango_maya
    )
    LANGUAGE plpgsql
    STABLE
    AS $_$
    BEGIN
        RETURN QUERY
        SELECT
            m.id,
            m.name,
            m.rango_maya_minimo,
            m.rango_maya_maximo
        FROM educational_content.modules m
        WHERE m.status = 'published'
        AND (
            m.rango_maya_minimo IS NULL
            OR m.rango_maya_minimo <= p_rank
        )
        AND (
            m.rango_maya_maximo IS NULL
            OR m.rango_maya_maximo >= p_rank
        )
        ORDER BY m.display_order, m.name;
    END;
    $_$;

    -- Revert trigger function
    CREATE OR REPLACE FUNCTION gamification_system.trg_update_user_rank_on_xp_change()
    RETURNS TRIGGER
    LANGUAGE plpgsql
    AS $_$
    DECLARE
        v_new_rank rango_maya;
        v_current_rank rango_maya;
    BEGIN
        IF NEW.total_xp IS DISTINCT FROM OLD.total_xp THEN
            v_new_rank := gamification_system.calculate_maya_rank_from_xp(NEW.total_xp);

            SELECT current_rank INTO v_current_rank
            FROM gamification_system.user_ranks
            WHERE user_id = NEW.user_id
            AND is_current = true;

            IF v_current_rank IS DISTINCT FROM v_new_rank THEN
                UPDATE gamification_system.user_ranks
                SET is_current = false, ended_at = NOW()
                WHERE user_id = NEW.user_id AND is_current = true;

                INSERT INTO gamification_system.user_ranks (
                    user_id, current_rank, is_current, started_at
                )
                VALUES (NEW.user_id, v_new_rank, true, NOW());
            END IF;
        END IF;
        RETURN NEW;
    END;
    $_$;

    -- Revert compare function
    CREATE OR REPLACE FUNCTION gamification_system.compare_maya_ranks(
        p_rank1 rango_maya,
        p_rank2 rango_maya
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
        SELECT array_position(rank_order, p_rank1::TEXT) INTO pos1;
        SELECT array_position(rank_order, p_rank2::TEXT) INTO pos2;

        IF pos1 < pos2 THEN RETURN -1;
        ELSIF pos1 > pos2 THEN RETURN 1;
        ELSE RETURN 0;
        END IF;
    END;
    $_$;

    -- Revert view (using old column names)
    DROP VIEW IF EXISTS progress_tracking.user_progress_summary CASCADE;

    CREATE VIEW progress_tracking.user_progress_summary AS
    SELECT
        p.id AS user_id,
        p.display_name,
        us.level,
        us.total_xp,
        us.ml_coins,
        ur.current_rank AS rango_maya,
        COUNT(DISTINCT mp.module_id) AS modules_started,
        COUNT(DISTINCT CASE WHEN mp.completion_percentage = 100 THEN mp.module_id END) AS modules_completed,
        AVG(mp.completion_percentage) AS avg_completion_percentage
    FROM auth_management.profiles p
    LEFT JOIN gamification_system.user_stats us ON p.id = us.user_id
    LEFT JOIN gamification_system.user_ranks ur ON p.id = ur.user_id AND ur.is_current = true
    LEFT JOIN progress_tracking.module_progress mp ON p.id = mp.user_id
    WHERE p.status = 'active'
    GROUP BY p.id, p.display_name, us.level, us.total_xp, us.ml_coins, ur.current_rank;

    -- Update migration status
    UPDATE public.schema_migrations
    SET status = 'rolled_back',
        notes = 'Rolled back at ' || NOW()
    WHERE version = '001.7';

    RAISE NOTICE 'Rollback 001.7 completed in % ms',
        EXTRACT(MILLISECONDS FROM (clock_timestamp() - start_time));

END $$;

COMMIT;

RAISE NOTICE 'Rollback complete. Functions now use rango_maya type.';
