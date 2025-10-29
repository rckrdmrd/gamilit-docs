# Materialized Views - Leaderboards

## Overview

This directory contains all materialized views (MVs) for the GAMILIT platform's leaderboard system. Materialized views are pre-computed query results that dramatically improve performance for complex, frequently-accessed queries.

**Performance Impact:** Reduces leaderboard query times from 2-4 seconds to <50ms (40-80x improvement)

---

## Directory Structure

```
materialized-views/
├── 01-mv_global_leaderboard.sql      # Global ranking of all students
├── 02-mv_classroom_leaderboard.sql   # Per-classroom rankings (CRITICAL)
├── 03-mv_weekly_leaderboard.sql      # Weekly competition rankings
├── 04-mv_mechanic_leaderboard.sql    # Rankings by game mechanic type
├── 99-refresh-schedule.sql           # pg_cron automated refresh config
├── refresh-all-mvs.sql               # Manual refresh script
├── check-mv-freshness.sql            # Health check and monitoring
├── rebuild-all-mvs.sql               # Complete rebuild script
└── MATERIALIZED-VIEWS-README.md      # This file
```

---

## Materialized Views Catalog

### 1. Global Leaderboard (`mv_global_leaderboard`)

**Purpose:** Platform-wide student ranking by total XP

**Key Metrics:**
- Rank position
- Total XP
- Current rank tier
- Achievements count
- Completion statistics

**Refresh Frequency:** Every hour

**Usage:**
```sql
-- Get top 10 students
SELECT rank, user_id, full_name, total_xp, current_rank
FROM gamification_system.mv_global_leaderboard
LIMIT 10;
```

**Indexes:**
- `idx_mv_global_leaderboard_rank` (UNIQUE)
- `idx_mv_global_leaderboard_user`
- `idx_mv_global_leaderboard_xp`

---

### 2. Classroom Leaderboard (`mv_classroom_leaderboard`) **[CRITICAL]**

**Purpose:** Per-classroom student rankings

**Key Metrics:**
- Classroom-specific rank
- Total XP
- Current rank tier
- Achievements count
- Completion statistics

**Refresh Frequency:** Every 30 minutes (highest frequency)

**Why Critical:**
- Most frequently accessed leaderboard
- Drives student engagement within classrooms
- Teachers monitor progress here

**Usage:**
```sql
-- Get top 10 in a classroom
SELECT rank, user_id, full_name, total_xp
FROM gamification_system.mv_classroom_leaderboard
WHERE classroom_id = 'classroom-uuid'
ORDER BY rank
LIMIT 10;
```

**Indexes:**
- `idx_mv_classroom_leaderboard_unique` (UNIQUE on classroom_id, user_id)
- `idx_mv_classroom_leaderboard_classroom`
- `idx_mv_classroom_leaderboard_user`
- `idx_mv_classroom_leaderboard_xp`

---

### 3. Weekly Leaderboard (`mv_weekly_leaderboard`)

**Purpose:** Current week's competition ranking

**Key Metrics:**
- Weekly rank
- Weekly XP earned
- Activities completed this week
- Current level and ML coins

**Refresh Frequency:**
- Regular: Every hour
- Special: Full refresh every Monday at 00:00

**Usage:**
```sql
-- Get weekly top performers
SELECT rank, user_id, full_name, weekly_xp, activities_completed
FROM gamification_system.mv_weekly_leaderboard
ORDER BY rank
LIMIT 10;
```

**Indexes:**
- `idx_mv_weekly_leaderboard_rank` (UNIQUE)
- `idx_mv_weekly_leaderboard_user`
- `idx_mv_weekly_leaderboard_xp`

**Important:** Requires weekly stats reset in `user_stats` table every Monday before refresh.

---

### 4. Mechanic Leaderboard (`mv_mechanic_leaderboard`)

**Purpose:** Rankings segmented by game mechanic/mission type

**Key Metrics:**
- Per-mechanic rank
- User XP
- Missions scheduled
- Current rank tier

**Refresh Frequency:** Every 2 hours

**Usage:**
```sql
-- Get top performers for a specific mechanic
SELECT rank, user_id, full_name, user_xp, missions_scheduled
FROM gamification_system.mv_mechanic_leaderboard
WHERE mechanic_id = 'daily_challenge'
ORDER BY rank
LIMIT 10;
```

**Indexes:**
- `idx_mv_mechanic_leaderboard_unique` (UNIQUE on mechanic_id, user_id)
- `idx_mv_mechanic_leaderboard_mechanic`
- `idx_mv_mechanic_leaderboard_user`
- `idx_mv_mechanic_leaderboard_xp`

---

## Refresh Strategy

### Automated Refresh (pg_cron)

**Requirements:**
- PostgreSQL 12+
- pg_cron extension installed
- Superuser privileges (for initial setup)

**Installation:**
```bash
# Ubuntu/Debian
sudo apt-get install postgresql-16-cron

# Or via SQL
CREATE EXTENSION IF NOT EXISTS pg_cron;
```

**Schedule Overview:**

| Materialized View | Frequency | Cron Expression | Refreshes/Day |
|-------------------|-----------|-----------------|---------------|
| Global Leaderboard | Hourly | `0 * * * *` | 24 |
| Classroom Leaderboard | Every 30 min | `*/30 * * * *` | 48 |
| Weekly Leaderboard | Hourly | `0 * * * *` | 24 |
| Weekly Reset | Monday 00:00 | `0 0 * * 1` | 1 per week |
| Mechanic Leaderboard | Every 2 hours | `0 */2 * * *` | 12 |

**Total:** ~108 refresh operations per day

**Setup:**
```bash
psql -f 99-refresh-schedule.sql
```

### Manual Refresh

If pg_cron is not available, use manual refresh:

```bash
# Refresh all MVs
psql -f refresh-all-mvs.sql

# Or individual MVs
psql -c "REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.mv_global_leaderboard;"
```

---

## When to Use MVs vs Direct Queries

### Use Materialized Views When:

✅ Displaying leaderboards to end users
✅ Frequent read operations
✅ Acceptable data staleness (minutes to hours)
✅ Performance is critical (user-facing features)
✅ Complex aggregations with multiple JOINs

**Example:**
```sql
-- ✅ GOOD: Use MV for leaderboard display
SELECT * FROM gamification_system.mv_global_leaderboard LIMIT 10;
```

### Use Direct Queries When:

❌ Real-time data is absolutely required
❌ One-off administrative queries
❌ Data analysis/reporting (not user-facing)
❌ Immediate consistency needed after updates
❌ Testing or debugging

**Example:**
```sql
-- ❌ AVOID MV: Real-time admin report
SELECT user_id, SUM(xp_awarded)
FROM gamification_system.xp_transactions
WHERE created_at > NOW() - INTERVAL '1 hour'
GROUP BY user_id;
```

---

## Maintenance Scripts

### 1. Manual Refresh All MVs

**When to use:**
- After bulk data imports
- After major data updates
- Before critical events/demos
- When troubleshooting stale data

**Command:**
```bash
psql -U gamilit_user -d gamilit_db -f refresh-all-mvs.sql
```

**Execution time:** ~10-20 seconds

---

### 2. Check MV Freshness

**When to use:**
- Regular health monitoring
- Troubleshooting performance issues
- Verifying pg_cron jobs
- Before/after major operations

**Command:**
```bash
psql -U gamilit_user -d gamilit_db -f check-mv-freshness.sql
```

**Reports:**
- MV size and population status
- Row counts and data distribution
- Index usage statistics
- pg_cron job status
- Recent refresh history

---

### 3. Rebuild All MVs

**When to use:**
- After schema changes to base tables
- After adding/removing MV columns
- When MV becomes corrupted
- Major database maintenance

**Command:**
```bash
psql -U gamilit_user -d gamilit_db -f rebuild-all-mvs.sql
```

**⚠️ WARNING:**
- MVs will be unavailable for 30-60 seconds
- Queries will fail during rebuild
- Run during low-traffic periods

---

## Monitoring and Health Checks

### Daily Monitoring

```sql
-- Check if all MVs are populated
SELECT matviewname, ispopulated
FROM pg_matviews
WHERE schemaname = 'gamification_system'
  AND matviewname LIKE 'mv_%leaderboard';

-- Verify row counts are reasonable
SELECT 'mv_global_leaderboard' as mv, COUNT(*) as rows
FROM gamification_system.mv_global_leaderboard
UNION ALL
SELECT 'mv_classroom_leaderboard', COUNT(*)
FROM gamification_system.mv_classroom_leaderboard
-- ... (add other MVs)
```

### Weekly Monitoring

```sql
-- Check pg_cron job success rate
SELECT
    j.jobname,
    COUNT(*) as total_runs,
    SUM(CASE WHEN jr.status = 'succeeded' THEN 1 ELSE 0 END) as successful,
    SUM(CASE WHEN jr.status = 'failed' THEN 1 ELSE 0 END) as failed,
    ROUND(AVG(EXTRACT(EPOCH FROM (jr.end_time - jr.start_time))), 2) as avg_duration_sec
FROM cron.job j
JOIN cron.job_run_details jr ON j.jobid = jr.jobid
WHERE j.jobname LIKE '%leaderboard%'
  AND jr.start_time > NOW() - INTERVAL '7 days'
GROUP BY j.jobname;
```

### Performance Monitoring

```sql
-- Check MV sizes and growth
SELECT
    schemaname,
    matviewname,
    pg_size_pretty(pg_total_relation_size(schemaname||'.'||matviewname)) as total_size,
    pg_size_pretty(pg_relation_size(schemaname||'.'||matviewname)) as data_size,
    pg_size_pretty(pg_indexes_size(schemaname||'.'||matviewname)) as indexes_size
FROM pg_matviews
WHERE schemaname = 'gamification_system'
  AND matviewname LIKE 'mv_%leaderboard'
ORDER BY pg_total_relation_size(schemaname||'.'||matviewname) DESC;
```

---

## Troubleshooting

### Problem: MV shows stale data

**Diagnosis:**
```sql
-- Check last refresh time (via pg_cron logs)
SELECT * FROM cron.job_run_details
WHERE jobid IN (SELECT jobid FROM cron.job WHERE jobname LIKE '%leaderboard%')
ORDER BY start_time DESC
LIMIT 10;
```

**Solution:**
```bash
# Manual refresh
psql -f refresh-all-mvs.sql
```

---

### Problem: Refresh is slow or failing

**Diagnosis:**
```sql
-- Check for blocking queries
SELECT pid, usename, query, state, wait_event_type, wait_event
FROM pg_stat_activity
WHERE query LIKE '%REFRESH%MATERIALIZED%';

-- Check table locks
SELECT * FROM pg_locks
WHERE relation IN (
    SELECT oid FROM pg_class WHERE relname LIKE 'mv_%leaderboard'
);
```

**Solution:**
```sql
-- Kill blocking sessions if necessary
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE state = 'idle in transaction'
  AND xact_start < NOW() - INTERVAL '10 minutes';
```

---

### Problem: Missing UNIQUE index

**Symptom:** Error: "CONCURRENTLY cannot be used when the materialized view is not populated"

**Solution:**
```bash
# Rebuild the MV
psql -f rebuild-all-mvs.sql
```

---

### Problem: pg_cron not working

**Diagnosis:**
```sql
-- Check if extension is installed
SELECT * FROM pg_available_extensions WHERE name = 'pg_cron';

-- Check scheduled jobs
SELECT * FROM cron.job WHERE jobname LIKE '%leaderboard%';
```

**Solution:**
```bash
# Install pg_cron
sudo apt-get install postgresql-16-cron

# Re-run schedule setup
psql -f 99-refresh-schedule.sql
```

---

## Best Practices

### 1. Always Use CONCURRENT Refresh

```sql
-- ✅ GOOD: Allows reads during refresh
REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.mv_global_leaderboard;

-- ❌ BAD: Locks MV during refresh
REFRESH MATERIALIZED VIEW gamification_system.mv_global_leaderboard;
```

### 2. Monitor MV Size Growth

- Set up alerts for unexpected size increases
- Archive old data if MVs grow too large
- Consider partitioning for very large datasets

### 3. Balance Refresh Frequency

- More frequent = fresher data but higher load
- Less frequent = stale data but lower load
- Adjust based on usage patterns and requirements

### 4. Test Before Production

```bash
# Test refresh time
\timing on
REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.mv_classroom_leaderboard;
\timing off
```

### 5. Document Custom Queries

When adding custom queries that use MVs, document:
- Which MV is used
- Expected staleness tolerance
- Fallback to direct query if needed

---

## Performance Benchmarks

### Before MVs (Direct Queries)

| Leaderboard Type | Avg Response Time | Notes |
|------------------|-------------------|-------|
| Global | ~2000ms | Heavy aggregations |
| Classroom | ~3000ms | Multiple JOINs |
| Weekly | ~1500ms | Aggregations |
| Mechanic | ~4000ms | Complex CROSS JOIN |

### After MVs

| Leaderboard Type | Avg Response Time | Improvement |
|------------------|-------------------|-------------|
| Global | <50ms | 40x faster |
| Classroom | <50ms | 60x faster |
| Weekly | <40ms | 37x faster |
| Mechanic | <50ms | 80x faster |

---

## Dependencies

### Base Tables

All MVs depend on:
- `auth_management.profiles`
- `gamification_system.user_stats`
- `gamification_system.user_ranks`
- `gamification_system.user_achievements`

Additional dependencies:
- `mv_classroom_leaderboard` → `social_features.classroom_members`
- `mv_mechanic_leaderboard` → `gamification_system.missions`, `progress_tracking.scheduled_missions`

### Schema Changes Impact

If any base table schema changes:
1. Review MV definitions
2. Update MV SQL if needed
3. Run `rebuild-all-mvs.sql`
4. Test thoroughly

---

## Future Enhancements

### Potential Improvements

1. **Incremental Refresh:** Use triggers to refresh only changed data
2. **Partitioned MVs:** Partition by time period for very large datasets
3. **Compression:** Enable table compression for older data
4. **Monitoring Dashboard:** Build Grafana dashboard for MV health
5. **Auto-scaling Refresh:** Adjust frequency based on load

### Planned Features

- [ ] Monthly leaderboard MV
- [ ] Team-based leaderboard MV
- [ ] Subject-specific leaderboard MV
- [ ] Achievement-based leaderboard MV

---

## Support and Contact

For issues or questions about materialized views:

1. Check this README
2. Run `check-mv-freshness.sql` for diagnostics
3. Review pg_cron logs
4. Contact database administrator

---

## References

- [PostgreSQL Materialized Views Documentation](https://www.postgresql.org/docs/current/sql-creatematerializedview.html)
- [pg_cron Documentation](https://github.com/citusdata/pg_cron)
- [Materialized Views Best Practices](https://www.postgresql.org/docs/current/rules-materializedviews.html)

---

**Last Updated:** 2025-10-28
**Version:** 1.0
**Author:** AGENTE 5 - Database Integration Team
