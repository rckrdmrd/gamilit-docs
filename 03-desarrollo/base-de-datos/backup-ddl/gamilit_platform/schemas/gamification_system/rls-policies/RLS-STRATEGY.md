# RLS Strategy: gamification_system

## Overview
Gamification features including achievements, coins, stats, missions, and leaderboards with social visibility and teacher monitoring.

## Security Goals
1. **Privacy**: Users control visibility of their own gamification data
2. **Social sharing**: Friends can see each other's achievements and stats
3. **Teacher monitoring**: Teachers track student progress via gamification metrics
4. **Public competition**: Leaderboards are visible to all for motivation
5. **System integrity**: Only admins/system can modify critical data (coins, stats)

## Tables & Policies

### 1. ml_coins_transactions (4 policies)
**Strategy**: Self-service read + teacher monitoring + admin-only creation

- **ml_coins_read_own**: Users see their transaction history
- **ml_coins_read_teacher**: Teachers see student transactions in their classrooms
- **ml_coins_read_admin**: Admins see all transactions
- **ml_coins_insert_system**: Only admins create transactions

**Key Security**: Coin creation restricted to prevent cheating

### 2. achievements (2 policies)
**Strategy**: Public catalog + admin management

- **achievements_read_public**: All users see active, non-secret achievements
- **achievements_manage_admin**: Admins create/update/delete achievements

**Secret Achievements**: Hidden until unlocked (is_secret = true)

### 3. user_achievements (3 policies)
**Strategy**: Self + social visibility + teacher monitoring

- **user_achievements_read_own**: Users see their unlocked achievements
- **user_achievements_read_friends**: Users see friends' achievements
- **user_achievements_read_teacher**: Teachers see student achievements

**Social Feature**: Friends can compare achievements for motivation

### 4. comodines_inventory (3 policies)
**Strategy**: Private inventory + system grants

- **comodines_read_own**: Users see their power-up inventory
- **comodines_update_own**: Users consume/use power-ups
- **comodines_insert_system**: System grants power-ups (rewards)

**Integrity**: Users cannot grant themselves power-ups

### 5. user_stats (4 policies)
**Strategy**: Self + friends + teacher visibility

- **user_stats_read_own**: Users see detailed personal statistics
- **user_stats_read_friends**: Users see friends' stats for comparison
- **user_stats_read_teacher**: Teachers monitor student statistics
- **user_stats_update_system**: Only system updates stats

**Critical**: Stats updates via SECURITY DEFINER functions only

### 6. user_ranks (2 policies)
**Strategy**: Public leaderboard + system updates

- **user_ranks_read_all**: All users see rankings (public competition)
- **user_ranks_update_system**: System updates ranking positions

**Motivation**: Public visibility encourages healthy competition

### 7. missions (2 policies)
**Strategy**: Active missions visible + admin management

- **missions_read_own**: Users see active/in-progress missions
- **missions_manage_admin**: Admins create/update missions

**Privacy**: Completed missions hidden from view

### 8. notifications (3 policies)
**Strategy**: Private notifications + self-management

- **notifications_read_own**: Users see their notifications
- **notifications_update_own**: Users mark notifications as read
- **notifications_insert_system**: System creates notifications

**User Control**: Users manage notification state

### 9. leaderboard_metadata (2 policies)
**Strategy**: Public configuration + admin management

- **leaderboard_metadata_read_all**: All users see leaderboard config
- **leaderboard_metadata_manage_admin**: Admins configure leaderboards

**Transparency**: Public metadata for leaderboard rules

## Security Patterns Used

### Pattern 1: Self-Service Read
```sql
USING (user_id = current_setting('app.current_user_id', true)::uuid)
```
Used in: all user-specific tables

### Pattern 2: Friend Visibility
```sql
USING (
    user_id IN (
        SELECT friend_id FROM social_features.friendships
        WHERE user_id = current_setting('app.current_user_id', true)::uuid
            AND status = 'accepted'
        UNION
        SELECT user_id FROM social_features.friendships
        WHERE friend_id = current_setting('app.current_user_id', true)::uuid
            AND status = 'accepted'
    )
)
```
Used in: user_achievements, user_stats

### Pattern 3: Teacher Monitoring
```sql
USING (
    EXISTS (SELECT 1 FROM auth_management.user_roles WHERE role = 'admin_teacher')
    AND user_id IN (
        SELECT cm.student_id FROM social_features.classroom_members cm
        JOIN social_features.classrooms c ON c.id = cm.classroom_id
        WHERE c.teacher_id = current_setting('app.current_user_id', true)::uuid
    )
)
```
Used in: ml_coins_transactions, user_achievements, user_stats

### Pattern 4: Public Visibility
```sql
USING (true)
```
Used in: user_ranks, leaderboard_metadata

### Pattern 5: System-Only Modification
```sql
WITH CHECK (
    EXISTS (
        SELECT 1 FROM auth_management.user_roles ur
        WHERE ur.user_id = current_setting('app.current_user_id', true)::uuid
            AND ur.role = 'super_admin'
    )
)
```
Used in: ml_coins_transactions, user_stats, user_ranks, notifications

## Roles

- **student**:
  - See own data + public data + friends' data
  - Cannot modify coins, stats, or rankings
  - Can consume power-ups

- **admin_teacher**:
  - All student permissions
  - Monitor student gamification metrics in classrooms
  - Cannot modify system data

- **super_admin**:
  - Full access to all gamification data
  - Can create achievements, missions, coins
  - Manage leaderboard configuration

## Critical Notes

1. **Coin Integrity**: Only system (via SECURITY DEFINER) can create ML Coins transactions. Direct INSERT must be blocked to prevent cheating.

2. **Stats Updates**: user_stats should only be updated via triggered functions with SECURITY DEFINER, never directly by users.

3. **Friend System**: Achievement and stats visibility depends on accepted friendships. Pending/rejected friendship requests don't grant visibility.

4. **Secret Achievements**: The achievements_read_public policy filters out secret achievements (`is_secret = false`). Users discover secrets when they unlock them.

5. **Public Leaderboards**: Rankings are fully public (`USING (true)`) to encourage competition. Consider privacy implications.

## Social Features Integration

The gamification system integrates with social_features schema:
- **Friendships**: Enable social comparison of achievements/stats
- **Classrooms**: Enable teacher monitoring of student gamification
- **Teams**: Can be extended for team-based challenges

## Testing Checklist

- [ ] Users can see their own coins, achievements, stats
- [ ] Users can see friends' achievements and stats
- [ ] Users cannot see non-friend achievements/stats
- [ ] Teachers can see student gamification data in their classrooms
- [ ] Teachers cannot see students from other classrooms
- [ ] Admins can see all gamification data
- [ ] Users cannot directly create coin transactions
- [ ] Users cannot directly update their stats
- [ ] All users can see public leaderboards
- [ ] Users can mark their notifications as read
- [ ] Users can consume their power-ups
- [ ] Secret achievements are hidden until unlocked
