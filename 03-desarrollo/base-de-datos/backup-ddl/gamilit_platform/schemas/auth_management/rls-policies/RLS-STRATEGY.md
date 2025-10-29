# RLS Strategy: auth_management

## Overview
Authentication and authorization management with multi-tenant isolation and role-based access control.

## Security Goals
1. **Multi-tenant isolation**: Users can only access data within their tenant
2. **Self-service access**: Users can manage their own authentication data
3. **Role-based visibility**: Teachers can see student data, admins see all
4. **Token security**: Sensitive tokens (password reset, email verification) are protected

## Tables & Policies

### 1. profiles (5 policies)
**Strategy**: Multi-role access with tenant isolation

- **profiles_read_own**: Users read their own profile
- **profiles_read_teacher**: Teachers read student profiles in their classrooms
- **profiles_read_admin**: Admins read all profiles in tenant
- **profiles_update_own**: Users update their own profile
- **profiles_update_admin**: Admins update any profile in tenant

**Key Pattern**: Classroom relationship check for teachers
```sql
AND id IN (
    SELECT cm.student_id FROM social_features.classroom_members cm
    JOIN social_features.classrooms c ON c.id = cm.classroom_id
    WHERE c.teacher_id = current_setting('app.current_user_id', true)::uuid
)
```

### 2. user_sessions (1 policy)
**Strategy**: Self-service only

- **user_sessions_read_own**: Users see their own active sessions

### 3. password_reset_tokens (1 policy)
**Strategy**: Validation access only

- **password_reset_read_own**: Users can validate their own tokens

### 4. email_verification_tokens (1 policy)
**Strategy**: Validation access only

- **email_verification_read_own**: Users can validate their own tokens

### 5. security_events (2 policies)
**Strategy**: Self-monitoring + admin oversight

- **security_events_read_own**: Users see their security events
- **security_events_read_admin**: Admins see all security events

### 6. auth_attempts (0 policies)
**Strategy**: System-only access

- No policies defined
- Managed entirely by SECURITY DEFINER functions
- Users cannot query authentication attempt logs

### 7. memberships (1 policy)
**Strategy**: Tenant isolation

- **memberships_read_tenant**: Users see memberships in their tenant

### 8. tenants (1 policy)
**Strategy**: Own tenant only

- **tenants_read_own**: Users see their own tenant information

### 9. user_roles (1 policy)
**Strategy**: Self-service read

- **user_roles_read_own**: Users see their own role assignments

## Security Patterns Used

### Pattern 1: Self-Service Access
```sql
USING (user_id = current_setting('app.current_user_id', true)::uuid)
```
Used in: profiles, user_sessions, tokens, security_events, user_roles

### Pattern 2: Tenant Isolation
```sql
USING (tenant_id = current_setting('app.current_tenant_id', true)::uuid)
```
Used in: profiles, memberships, tenants

### Pattern 3: Role-Based Access
```sql
USING (
    EXISTS (
        SELECT 1 FROM auth_management.user_roles ur
        WHERE ur.user_id = current_setting('app.current_user_id', true)::uuid
            AND ur.role = 'super_admin'
    )
)
```
Used in: profiles, security_events

### Pattern 4: Teacher-Student Relationship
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
Used in: profiles (for teacher access to student profiles)

## Roles

- **student**: Self-service access only
- **admin_teacher**: Access to student data in their classrooms
- **super_admin**: Full access within tenant

## Critical Notes

1. **auth_attempts has no policies**: This is intentional for security. Authentication attempts should only be accessed through SECURITY DEFINER functions.

2. **Tenant isolation is critical**: The profiles_read_admin policy MUST include tenant check to prevent cross-tenant data leaks.

3. **Token tables**: Password reset and email verification tokens have minimal policies - only validation access. Creation/deletion should be via SECURITY DEFINER functions.

4. **Session context required**: All policies depend on `app.current_user_id`, `app.current_tenant_id`, and `app.current_user_role` being set by the application layer.

## Testing Checklist

- [ ] Users can only see their own profile
- [ ] Teachers can see student profiles in their classrooms
- [ ] Teachers cannot see students from other classrooms
- [ ] Admins can see all profiles in their tenant
- [ ] Admins cannot see profiles from other tenants
- [ ] Users can only see their own sessions and tokens
- [ ] Users can update their own profile
- [ ] Teachers cannot update student profiles
- [ ] Admins can update any profile in tenant
