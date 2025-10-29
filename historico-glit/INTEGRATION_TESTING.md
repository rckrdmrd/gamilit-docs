# GLIT Platform - Authentication Refactor Integration Testing Guide

**Document Version**: 1.0.0
**Date**: 2025-10-21
**Status**: Ready for Testing
**Author**: Integration Testing Team

---

## Table of Contents

1. [Pre-Deployment Checklist](#1-pre-deployment-checklist)
2. [Manual Testing Scenarios](#2-manual-testing-scenarios)
3. [API Testing Scenarios](#3-api-testing-scenarios)
4. [Database Validation](#4-database-validation)
5. [Rollback Plan](#5-rollback-plan)
6. [Troubleshooting Guide](#6-troubleshooting-guide)

---

## 1. Pre-Deployment Checklist

### 1.1 Database Migration Validation

#### Prerequisites Check
- [ ] PostgreSQL version 14+ installed and running
- [ ] Database user `glit_user` exists with proper permissions
- [ ] Database `glit_db` exists and is accessible
- [ ] Current database backup created and verified
- [ ] Migration file accessible at `/home/isem/workspace/projects/glit/database/migrations/001_auth_advanced_tables.sql`

#### Migration Execution Checklist
```bash
# 1. Check database connection
psql -h localhost -U glit_user -d glit_db -c "SELECT version();"

# 2. Verify schema exists
psql -h localhost -U glit_user -d glit_db -c "SELECT schema_name FROM information_schema.schemata WHERE schema_name = 'auth_management';"

# 3. Check existing tables
psql -h localhost -U glit_user -d glit_db -c "\dt auth_management.*"

# 4. Run migration
psql -h localhost -U glit_user -d glit_db -f /home/isem/workspace/projects/glit/database/migrations/001_auth_advanced_tables.sql

# 5. Verify new tables created
psql -h localhost -U glit_user -d glit_db -c "\d auth_management.password_reset_tokens"
psql -h localhost -U glit_user -d glit_db -c "\d auth_management.email_verification_tokens"
psql -h localhost -U glit_user -d glit_db -c "\d auth_management.security_events"
```

**Expected Results:**
- [ ] Migration completes without errors
- [ ] Message: "Migration 001_auth_advanced_tables.sql completed successfully"
- [ ] All 3 new tables exist with proper columns
- [ ] All indexes created successfully
- [ ] Permissions granted to `glit_user`

#### Verification Queries
```sql
-- Verify table structure
SELECT table_name, table_type
FROM information_schema.tables
WHERE table_schema = 'auth_management'
  AND table_name IN ('password_reset_tokens', 'email_verification_tokens', 'security_events');

-- Verify indexes
SELECT indexname, tablename
FROM pg_indexes
WHERE schemaname = 'auth_management';

-- Verify permissions
SELECT grantee, privilege_type
FROM information_schema.table_privileges
WHERE table_schema = 'auth_management'
  AND grantee = 'glit_user';
```

**Acceptance Criteria:**
- [ ] 3 tables returned (password_reset_tokens, email_verification_tokens, security_events)
- [ ] Minimum 8 indexes created across all tables
- [ ] glit_user has SELECT, INSERT, UPDATE, DELETE permissions

---

### 1.2 Backend Test Results

#### Unit Tests Execution
```bash
cd /home/isem/workspace/projects/glit/backend

# Run all auth module tests
npm test -- src/modules/auth/__tests__

# Expected tests:
# - auth.service.test.ts
# - auth.middleware.test.ts
```

**Test Checklist:**
- [ ] All existing auth tests pass
- [ ] No regression in authentication flow
- [ ] JWT token generation working
- [ ] Password hashing working
- [ ] Role-based guards functional

#### Backend Service Tests
```bash
# Test password recovery service (manual verification)
npm run dev

# In another terminal, test the services are loaded correctly
curl http://localhost:3001/api/health
```

**Service Loading Checklist:**
- [ ] Password recovery service loaded
- [ ] Email verification service loaded
- [ ] Session management service loaded
- [ ] Security service loaded
- [ ] Permission middleware registered
- [ ] Rate limiting middleware registered

#### Code Quality Checks
```bash
# TypeScript compilation
npm run build

# Linting
npm run lint

# Type checking
npm run type-check
```

**Quality Gates:**
- [ ] No TypeScript compilation errors
- [ ] No linting errors (warnings acceptable)
- [ ] All types properly defined
- [ ] No console.error statements (console.log acceptable for mock emails)

---

### 1.3 Frontend Test Results

#### Component Tests
```bash
cd /home/isem/workspace/projects/glit/frontend

# Run auth store tests
npm test -- src/features/auth/__tests__
```

**Frontend Checklist:**
- [ ] Auth store tests passing
- [ ] useAuth hook functional
- [ ] useUser hook functional
- [ ] useSession hook functional
- [ ] usePermissions hook functional
- [ ] useRole hook functional

#### Build Verification
```bash
# Development build
npm run dev

# Production build test
npm run build
```

**Build Checklist:**
- [ ] Development server starts without errors
- [ ] Production build completes successfully
- [ ] No TypeScript errors
- [ ] Bundle size acceptable (check for significant increases)

---

### 1.4 Environment Variable Checks

#### Backend Environment Variables
```bash
cd /home/isem/workspace/projects/glit/backend

# Check .env file exists
test -f .env && echo "✅ .env exists" || echo "❌ .env missing"

# Verify required variables (without exposing values)
grep -q "DATABASE_URL" .env && echo "✅ DATABASE_URL set" || echo "❌ DATABASE_URL missing"
grep -q "JWT_SECRET" .env && echo "✅ JWT_SECRET set" || echo "❌ JWT_SECRET missing"
grep -q "JWT_REFRESH_SECRET" .env && echo "✅ JWT_REFRESH_SECRET set" || echo "❌ JWT_REFRESH_SECRET missing"
grep -q "PORT" .env && echo "✅ PORT set" || echo "❌ PORT missing"
grep -q "NODE_ENV" .env && echo "✅ NODE_ENV set" || echo "❌ NODE_ENV missing"
grep -q "CORS_ORIGIN" .env && echo "✅ CORS_ORIGIN set" || echo "❌ CORS_ORIGIN missing"
```

**Backend Environment Checklist:**
- [ ] DATABASE_URL configured (format: `postgresql://user:pass@host:5432/db`)
- [ ] JWT_SECRET set (minimum 32 characters)
- [ ] JWT_REFRESH_SECRET set (different from JWT_SECRET)
- [ ] JWT_EXPIRES_IN set (default: 7d)
- [ ] JWT_REFRESH_EXPIRES_IN set (default: 30d)
- [ ] PORT set (default: 3001)
- [ ] NODE_ENV set (development/production)
- [ ] CORS_ORIGIN configured

#### Frontend Environment Variables
```bash
cd /home/isem/workspace/projects/glit/frontend

# Check .env file exists
test -f .env && echo "✅ .env exists" || echo "❌ .env missing"

# Verify required variables
grep -q "VITE_API_BASE_URL" .env && echo "✅ VITE_API_BASE_URL set" || echo "❌ VITE_API_BASE_URL missing"
```

**Frontend Environment Checklist:**
- [ ] VITE_API_BASE_URL set (default: http://localhost:3001/api)
- [ ] VITE_WEBSOCKET_URL set (default: http://localhost:3002)
- [ ] VITE_APP_ENV set (development/staging/production)

---

## 2. Manual Testing Scenarios

### 2.1 Full Registration Flow (Student)

#### Test Case: REG-001 - New Student Registration

**Objective:** Verify complete student registration with email verification

**Prerequisites:**
- Backend server running on http://localhost:3001
- Frontend server running on http://localhost:3000
- Database accessible
- Fresh test email address

**Test Steps:**

1. **Navigate to Registration Page**
   - Open browser: http://localhost:3000/register
   - [ ] Registration form displayed correctly
   - [ ] All fields visible (email, password, firstName, lastName)

2. **Submit Registration**
   ```bash
   # Using API (alternative to UI)
   curl -X POST http://localhost:3001/api/auth/register \
     -H "Content-Type: application/json" \
     -d '{
       "email": "newstudent@test.com",
       "password": "SecurePass123!",
       "firstName": "Test",
       "lastName": "Student"
     }'
   ```

   **Expected Response:**
   ```json
   {
     "success": true,
     "data": {
       "user": {
         "id": "uuid-here",
         "email": "newstudent@test.com",
         "firstName": "Test",
         "lastName": "Student",
         "role": "student"
       },
       "token": "jwt-token-here",
       "refreshToken": "refresh-token-here"
     }
   }
   ```

   **Validation:**
   - [ ] HTTP 200/201 status code
   - [ ] User object returned with correct details
   - [ ] JWT token returned
   - [ ] Refresh token returned
   - [ ] User role is "student"

3. **Check Email Verification Email Sent**
   - [ ] Console shows mock email with verification link
   - [ ] Verification token included in link
   - [ ] Token format correct (alphanumeric string)

4. **Verify Database Entry**
   ```sql
   -- Check user created
   SELECT id, email, role, created_at
   FROM auth.users
   WHERE email = 'newstudent@test.com';

   -- Check verification token created
   SELECT user_id, email, token_hash, expires_at, verified_at
   FROM auth_management.email_verification_tokens
   WHERE email = 'newstudent@test.com'
   ORDER BY created_at DESC
   LIMIT 1;
   ```

   **Expected Results:**
   - [ ] User record exists
   - [ ] Email matches
   - [ ] Role is 'student'
   - [ ] Verification token exists
   - [ ] Token not yet verified (verified_at is NULL)
   - [ ] Token expires_at is 48 hours in future

5. **Verify Email Address**
   ```bash
   # Extract token from console log, then verify
   curl -X POST http://localhost:3001/api/auth/verify-email \
     -H "Content-Type: application/json" \
     -d '{
       "token": "ACTUAL_TOKEN_FROM_CONSOLE"
     }'
   ```

   **Expected Response:**
   ```json
   {
     "success": true,
     "data": {
       "message": "Email verified successfully",
       "email": "newstudent@test.com"
     }
   }
   ```

   **Validation:**
   - [ ] HTTP 200 status
   - [ ] Success message returned
   - [ ] Database updated (verified_at set)

6. **Login with Verified Account**
   ```bash
   curl -X POST http://localhost:3001/api/auth/login \
     -H "Content-Type: application/json" \
     -d '{
       "email": "newstudent@test.com",
       "password": "SecurePass123!"
     }'
   ```

   **Expected Response:**
   ```json
   {
     "success": true,
     "data": {
       "user": { /* user object */ },
       "token": "new-jwt-token",
       "refreshToken": "new-refresh-token"
     }
   }
   ```

**Test Result:** PASS / FAIL
**Notes:** _______________

---

### 2.2 Login with Inactive Account

#### Test Case: AUTH-002 - Login Attempt with Inactive Account

**Objective:** Verify system prevents login for inactive users

**Prerequisites:**
- User account created but marked as inactive
- Database access to set inactive status

**Setup:**
```sql
-- Create test user and mark as inactive
-- (Assuming there's an 'active' column or status field)
UPDATE auth.users
SET active = false
WHERE email = 'inactive@test.com';
```

**Test Steps:**

1. **Attempt Login**
   ```bash
   curl -X POST http://localhost:3001/api/auth/login \
     -H "Content-Type: application/json" \
     -d '{
       "email": "inactive@test.com",
       "password": "CorrectPassword123"
     }'
   ```

2. **Verify Response**
   **Expected Response:**
   ```json
   {
     "success": false,
     "error": {
       "code": "ACCOUNT_INACTIVE",
       "message": "Account is inactive. Please contact support.",
       "statusCode": 403
     }
   }
   ```

**Validation Checklist:**
- [ ] HTTP 403 Forbidden status
- [ ] Error code is ACCOUNT_INACTIVE
- [ ] Clear error message returned
- [ ] No JWT token issued
- [ ] Login attempt logged in auth_attempts table

**Verify Database Logging:**
```sql
SELECT email, success, reason, ip_address, created_at
FROM auth_management.auth_attempts
WHERE email = 'inactive@test.com'
ORDER BY created_at DESC
LIMIT 1;
```

**Expected:**
- [ ] Login attempt recorded
- [ ] success = false
- [ ] reason = 'Account inactive' or similar

**Test Result:** PASS / FAIL
**Notes:** _______________

---

### 2.3 Login with Suspended Account

#### Test Case: AUTH-003 - Login Attempt with Suspended Account

**Objective:** Verify system prevents login for suspended users

**Prerequisites:**
- User account exists and is suspended
- Suspension reason documented

**Setup:**
```sql
-- Create test user and mark as suspended
UPDATE auth.users
SET suspended = true,
    suspension_reason = 'Policy violation',
    suspended_at = NOW()
WHERE email = 'suspended@test.com';
```

**Test Steps:**

1. **Attempt Login**
   ```bash
   curl -X POST http://localhost:3001/api/auth/login \
     -H "Content-Type: application/json" \
     -d '{
       "email": "suspended@test.com",
       "password": "CorrectPassword123"
     }'
   ```

2. **Verify Response**
   **Expected Response:**
   ```json
   {
     "success": false,
     "error": {
       "code": "ACCOUNT_SUSPENDED",
       "message": "Account has been suspended. Reason: Policy violation",
       "statusCode": 403
     }
   }
   ```

**Validation Checklist:**
- [ ] HTTP 403 Forbidden status
- [ ] Error code is ACCOUNT_SUSPENDED
- [ ] Suspension reason included in message
- [ ] No JWT token issued
- [ ] Security event logged

**Verify Security Event:**
```sql
SELECT event_type, severity, description, user_id, created_at
FROM auth_management.security_events
WHERE user_id = (SELECT id FROM auth.users WHERE email = 'suspended@test.com')
ORDER BY created_at DESC
LIMIT 1;
```

**Expected:**
- [ ] Event logged with type 'suspended_account_login_attempt'
- [ ] Severity level appropriate (medium/high)

**Test Result:** PASS / FAIL
**Notes:** _______________

---

### 2.4 Admin Activate/Deactivate Workflow

#### Test Case: ADMIN-001 - Account Status Management

**Objective:** Verify admin can activate/deactivate user accounts

**Prerequisites:**
- Admin user account with proper permissions
- Test student account
- Admin panel accessible

**Test Steps:**

1. **Admin Login**
   ```bash
   curl -X POST http://localhost:3001/api/auth/login \
     -H "Content-Type: application/json" \
     -d '{
       "email": "admin@glit.com",
       "password": "AdminPass123"
     }'
   ```

   Save the admin token for subsequent requests.

2. **Deactivate User Account**
   ```bash
   curl -X PATCH http://localhost:3001/api/admin/users/USER_ID/deactivate \
     -H "Authorization: Bearer ADMIN_TOKEN" \
     -H "Content-Type: application/json"
   ```

   **Expected Response:**
   ```json
   {
     "success": true,
     "data": {
       "message": "User account deactivated successfully",
       "userId": "uuid-here",
       "status": "inactive"
     }
   }
   ```

3. **Verify User Cannot Login**
   ```bash
   curl -X POST http://localhost:3001/api/auth/login \
     -H "Content-Type: application/json" \
     -d '{
       "email": "targetuser@test.com",
       "password": "UserPassword123"
     }'
   ```

   **Expected:** Account inactive error (HTTP 403)

4. **Reactivate User Account**
   ```bash
   curl -X PATCH http://localhost:3001/api/admin/users/USER_ID/activate \
     -H "Authorization: Bearer ADMIN_TOKEN" \
     -H "Content-Type: application/json"
   ```

   **Expected Response:**
   ```json
   {
     "success": true,
     "data": {
       "message": "User account activated successfully",
       "userId": "uuid-here",
       "status": "active"
     }
   }
   ```

5. **Verify User Can Now Login**
   ```bash
   curl -X POST http://localhost:3001/api/auth/login \
     -H "Content-Type: application/json" \
     -d '{
       "email": "targetuser@test.com",
       "password": "UserPassword123"
     }'
   ```

   **Expected:** Successful login (HTTP 200) with JWT token

**Validation Checklist:**
- [ ] Admin can deactivate accounts
- [ ] Deactivated users cannot login
- [ ] Admin can reactivate accounts
- [ ] Reactivated users can login
- [ ] All actions logged in audit trail
- [ ] Security events recorded

**Verify Audit Trail:**
```sql
SELECT event_type, description, user_id, created_at
FROM auth_management.security_events
WHERE event_type IN ('account_deactivated', 'account_activated')
ORDER BY created_at DESC
LIMIT 10;
```

**Test Result:** PASS / FAIL
**Notes:** _______________

---

### 2.5 Gamification Initialization Verification

#### Test Case: GAME-001 - New User Gamification Setup

**Objective:** Verify gamification systems initialize correctly on registration

**Prerequisites:**
- Fresh user registration
- Gamification tables exist in database
- Default values configured

**Test Steps:**

1. **Register New User**
   ```bash
   curl -X POST http://localhost:3001/api/auth/register \
     -H "Content-Type: application/json" \
     -d '{
       "email": "gametest@test.com",
       "password": "GameTest123",
       "firstName": "Game",
       "lastName": "Tester"
     }'
   ```

2. **Verify ML Coins Initialization**
   ```sql
   SELECT user_id, total_coins, earned_coins, spent_coins
   FROM gamification.user_coins
   WHERE user_id = (SELECT id FROM auth.users WHERE email = 'gametest@test.com');
   ```

   **Expected:**
   - [ ] Record exists
   - [ ] total_coins = 100 (default starting amount)
   - [ ] earned_coins = 100
   - [ ] spent_coins = 0

3. **Verify Maya Rank Initialization**
   ```sql
   SELECT user_id, current_rank, total_xp, level
   FROM gamification.user_ranks
   WHERE user_id = (SELECT id FROM auth.users WHERE email = 'gametest@test.com');
   ```

   **Expected:**
   - [ ] Record exists
   - [ ] current_rank = 'nacom' (default rank)
   - [ ] total_xp = 0
   - [ ] level = 1

4. **Verify User Profile Created**
   ```sql
   SELECT id, email, first_name, last_name, avatar_url
   FROM auth_management.profiles
   WHERE id = (SELECT id FROM auth.users WHERE email = 'gametest@test.com');
   ```

   **Expected:**
   - [ ] Profile record exists
   - [ ] Email matches
   - [ ] Names populated correctly
   - [ ] Default avatar assigned

5. **Verify Achievement Tracking Ready**
   ```sql
   SELECT COUNT(*) as achievement_count
   FROM gamification.user_achievements
   WHERE user_id = (SELECT id FROM auth.users WHERE email = 'gametest@test.com');
   ```

   **Expected:**
   - [ ] Returns 0 or default achievements (e.g., "New Student" badge)

**Validation Checklist:**
- [ ] User coins initialized correctly
- [ ] User rank initialized correctly
- [ ] User profile created
- [ ] Achievement system ready
- [ ] All foreign keys valid
- [ ] No orphaned records

**Test Result:** PASS / FAIL
**Notes:** _______________

---

## 3. API Testing Scenarios

### 3.1 Test All Authentication Endpoints

#### Endpoint Test Matrix

| Endpoint | Method | Auth Required | Rate Limited | Status |
|----------|--------|---------------|--------------|--------|
| `/api/auth/register` | POST | No | 5/15min | [ ] |
| `/api/auth/login` | POST | No | 5/15min | [ ] |
| `/api/auth/refresh` | POST | No | None | [ ] |
| `/api/auth/forgot-password` | POST | No | 1/hour | [ ] |
| `/api/auth/reset-password` | POST | No | None | [ ] |
| `/api/auth/verify-email` | POST | No | None | [ ] |
| `/api/auth/me` | GET | Yes | None | [ ] |
| `/api/auth/password` | PUT | Yes | None | [ ] |
| `/api/auth/logout` | POST | Yes | None | [ ] |
| `/api/auth/resend-verification` | POST | Yes | 3/hour | [ ] |
| `/api/auth/sessions` | GET | Yes | None | [ ] |
| `/api/auth/sessions/:id` | DELETE | Yes | None | [ ] |
| `/api/auth/sessions/all` | DELETE | Yes | None | [ ] |

---

#### API-001: Register Endpoint

```bash
curl -v -X POST http://localhost:3001/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "apitest@test.com",
    "password": "ApiTest123!",
    "firstName": "API",
    "lastName": "Test"
  }'
```

**Expected Response (200/201):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "email": "apitest@test.com",
      "firstName": "API",
      "lastName": "Test",
      "role": "student"
    },
    "token": "eyJhbGc...",
    "refreshToken": "eyJhbGc..."
  }
}
```

**Test Cases:**
- [ ] Valid registration succeeds (200/201)
- [ ] Duplicate email fails (409 Conflict)
- [ ] Missing fields fail (400 Bad Request)
- [ ] Weak password fails (400 Bad Request)
- [ ] Invalid email format fails (400 Bad Request)
- [ ] Rate limit enforced (429 after 5 requests in 15min)

---

#### API-002: Login Endpoint

```bash
curl -v -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "apitest@test.com",
    "password": "ApiTest123!"
  }'
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "email": "apitest@test.com",
      "role": "student"
    },
    "token": "eyJhbGc...",
    "refreshToken": "eyJhbGc...",
    "expiresIn": 604800
  }
}
```

**Test Cases:**
- [ ] Valid credentials succeed (200)
- [ ] Invalid password fails (401 Unauthorized)
- [ ] Non-existent user fails (401 Unauthorized)
- [ ] Missing fields fail (400 Bad Request)
- [ ] Rate limit enforced (429 after 5 attempts in 15min)
- [ ] Account locked after 5 failed attempts

---

#### API-003: Token Refresh Endpoint

```bash
curl -v -X POST http://localhost:3001/api/auth/refresh \
  -H "Content-Type: application/json" \
  -d '{
    "refreshToken": "REFRESH_TOKEN_HERE"
  }'
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "token": "new-jwt-token",
    "refreshToken": "new-refresh-token",
    "expiresIn": 604800
  }
}
```

**Test Cases:**
- [ ] Valid refresh token succeeds (200)
- [ ] Invalid token fails (401)
- [ ] Expired token fails (401)
- [ ] Revoked token fails (401)
- [ ] Missing token fails (400)

---

#### API-004: Forgot Password Endpoint

```bash
curl -v -X POST http://localhost:3001/api/auth/forgot-password \
  -H "Content-Type: application/json" \
  -d '{
    "email": "apitest@test.com"
  }'
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "message": "If the email exists, a password reset link has been sent"
  }
}
```

**Test Cases:**
- [ ] Valid email succeeds (200)
- [ ] Non-existent email returns same message (200) - no enumeration
- [ ] Rate limit enforced (429 after 1 request per hour)
- [ ] Reset token created in database
- [ ] Mock email logged to console
- [ ] Token expires in 24 hours

---

#### API-005: Reset Password Endpoint

```bash
curl -v -X POST http://localhost:3001/api/auth/reset-password \
  -H "Content-Type: application/json" \
  -d '{
    "token": "RESET_TOKEN_FROM_EMAIL",
    "newPassword": "NewSecure123!"
  }'
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "message": "Password reset successfully"
  }
}
```

**Test Cases:**
- [ ] Valid token succeeds (200)
- [ ] Invalid token fails (400/401)
- [ ] Expired token fails (400)
- [ ] Used token fails (400)
- [ ] Weak password fails (400)
- [ ] Password updated in database
- [ ] Token marked as used

---

#### API-006: Verify Email Endpoint

```bash
curl -v -X POST http://localhost:3001/api/auth/verify-email \
  -H "Content-Type: application/json" \
  -d '{
    "token": "VERIFICATION_TOKEN_FROM_EMAIL"
  }'
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "message": "Email verified successfully",
    "email": "apitest@test.com"
  }
}
```

**Test Cases:**
- [ ] Valid token succeeds (200)
- [ ] Invalid token fails (400)
- [ ] Expired token fails (400)
- [ ] Already verified token handled gracefully
- [ ] Email marked as verified in database

---

#### API-007: Get Current User (Protected)

```bash
curl -v -X GET http://localhost:3001/api/auth/me \
  -H "Authorization: Bearer JWT_TOKEN_HERE"
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "email": "apitest@test.com",
      "firstName": "API",
      "lastName": "Test",
      "role": "student",
      "emailVerified": true
    }
  }
}
```

**Test Cases:**
- [ ] Valid token succeeds (200)
- [ ] Missing token fails (401)
- [ ] Invalid token fails (401)
- [ ] Expired token fails (401)

---

#### API-008: Update Password (Protected)

```bash
curl -v -X PUT http://localhost:3001/api/auth/password \
  -H "Authorization: Bearer JWT_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{
    "currentPassword": "ApiTest123!",
    "newPassword": "NewPassword456!"
  }'
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "message": "Password updated successfully"
  }
}
```

**Test Cases:**
- [ ] Valid passwords succeed (200)
- [ ] Wrong current password fails (401)
- [ ] Weak new password fails (400)
- [ ] Missing fields fail (400)
- [ ] Requires authentication (401 without token)

---

#### API-009: Get User Sessions (Protected)

```bash
curl -v -X GET http://localhost:3001/api/auth/sessions \
  -H "Authorization: Bearer JWT_TOKEN_HERE"
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "sessions": [
      {
        "id": "uuid",
        "deviceType": "desktop",
        "browser": "Chrome",
        "os": "Windows",
        "ipAddress": "192.168.1.1",
        "country": "Mexico",
        "city": "Mexico City",
        "createdAt": "2025-10-21T10:00:00Z",
        "lastActivityAt": "2025-10-21T11:30:00Z",
        "isCurrent": true
      }
    ]
  }
}
```

**Test Cases:**
- [ ] Returns all active sessions (200)
- [ ] Current session marked correctly
- [ ] Device info parsed correctly
- [ ] Requires authentication (401 without token)

---

#### API-010: Revoke Session (Protected)

```bash
curl -v -X DELETE http://localhost:3001/api/auth/sessions/SESSION_ID \
  -H "Authorization: Bearer JWT_TOKEN_HERE"
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "message": "Session revoked successfully"
  }
}
```

**Test Cases:**
- [ ] Valid session ID succeeds (200)
- [ ] Invalid session ID fails (404)
- [ ] Cannot revoke other user's sessions (403)
- [ ] Session removed from database
- [ ] Requires authentication (401 without token)

---

#### API-011: Revoke All Sessions (Protected)

```bash
curl -v -X DELETE http://localhost:3001/api/auth/sessions/all \
  -H "Authorization: Bearer JWT_TOKEN_HERE"
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "message": "2 session(s) revoked successfully",
    "revokedCount": 2
  }
}
```

**Test Cases:**
- [ ] Revokes all except current (200)
- [ ] Returns count of revoked sessions
- [ ] Current session remains active
- [ ] Requires authentication (401 without token)

---

### 3.2 Test Admin User Management Endpoints

#### Admin Endpoint Test Matrix

| Endpoint | Method | Permission Required | Status |
|----------|--------|---------------------|--------|
| `/api/admin/users` | GET | users.list | [ ] |
| `/api/admin/users/:id` | GET | users.read | [ ] |
| `/api/admin/users/:id` | PUT | users.update | [ ] |
| `/api/admin/users/:id` | DELETE | users.delete | [ ] |
| `/api/admin/users/:id/activate` | PATCH | users.update | [ ] |
| `/api/admin/users/:id/deactivate` | PATCH | users.update | [ ] |
| `/api/admin/users/:id/roles` | PUT | users.manage_roles | [ ] |

---

#### ADMIN-API-001: List All Users

```bash
curl -v -X GET "http://localhost:3001/api/admin/users?page=1&limit=20" \
  -H "Authorization: Bearer ADMIN_TOKEN_HERE"
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "users": [
      {
        "id": "uuid",
        "email": "student@test.com",
        "firstName": "Test",
        "lastName": "Student",
        "role": "student",
        "active": true,
        "emailVerified": true,
        "createdAt": "2025-10-21T10:00:00Z"
      }
    ],
    "pagination": {
      "page": 1,
      "limit": 20,
      "total": 45,
      "totalPages": 3
    }
  }
}
```

**Test Cases:**
- [ ] Admin can list users (200)
- [ ] Pagination works correctly
- [ ] Filtering works (by role, status)
- [ ] Student cannot access (403)
- [ ] Teacher cannot access without permission (403)
- [ ] Requires authentication (401 without token)

---

#### ADMIN-API-002: Get User Details

```bash
curl -v -X GET http://localhost:3001/api/admin/users/USER_ID \
  -H "Authorization: Bearer ADMIN_TOKEN_HERE"
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "email": "student@test.com",
      "firstName": "Test",
      "lastName": "Student",
      "role": "student",
      "active": true,
      "emailVerified": true,
      "createdAt": "2025-10-21T10:00:00Z",
      "lastLoginAt": "2025-10-21T11:00:00Z"
    }
  }
}
```

**Test Cases:**
- [ ] Admin can view user details (200)
- [ ] Invalid user ID fails (404)
- [ ] Insufficient permissions fail (403)
- [ ] Requires authentication (401)

---

#### ADMIN-API-003: Update User

```bash
curl -v -X PUT http://localhost:3001/api/admin/users/USER_ID \
  -H "Authorization: Bearer ADMIN_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{
    "firstName": "Updated",
    "lastName": "Name",
    "email": "updated@test.com"
  }'
```

**Expected Response (200):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "email": "updated@test.com",
      "firstName": "Updated",
      "lastName": "Name"
    }
  }
}
```

**Test Cases:**
- [ ] Admin can update user (200)
- [ ] Email uniqueness enforced (409)
- [ ] Invalid data fails (400)
- [ ] Insufficient permissions fail (403)
- [ ] Requires authentication (401)

---

### 3.3 Verify Error Responses

#### Error Response Standards

All error responses should follow this format:

```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "statusCode": 400,
    "details": {
      "field": "additional context"
    }
  }
}
```

#### Error Code Test Matrix

| HTTP Status | Error Code | Scenario | Status |
|-------------|------------|----------|--------|
| 400 | VALIDATION_ERROR | Invalid input data | [ ] |
| 401 | UNAUTHORIZED | Missing/invalid token | [ ] |
| 401 | INVALID_CREDENTIALS | Wrong email/password | [ ] |
| 403 | FORBIDDEN | Insufficient permissions | [ ] |
| 403 | ACCOUNT_INACTIVE | Inactive account | [ ] |
| 403 | ACCOUNT_SUSPENDED | Suspended account | [ ] |
| 404 | NOT_FOUND | Resource not found | [ ] |
| 409 | CONFLICT | Duplicate resource | [ ] |
| 429 | RATE_LIMIT_EXCEEDED | Too many requests | [ ] |
| 500 | INTERNAL_SERVER_ERROR | Server error | [ ] |

---

#### Test Error Scenarios

**ERR-001: Validation Error (400)**
```bash
curl -X POST http://localhost:3001/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "invalid-email",
    "password": "weak"
  }'
```

**Expected:**
```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Validation failed",
    "statusCode": 400,
    "details": {
      "email": "Invalid email format",
      "password": "Password must be at least 8 characters"
    }
  }
}
```

**ERR-002: Unauthorized (401)**
```bash
curl -X GET http://localhost:3001/api/auth/me \
  -H "Authorization: Bearer invalid-token"
```

**Expected:**
```json
{
  "success": false,
  "error": {
    "code": "UNAUTHORIZED",
    "message": "Invalid or expired token",
    "statusCode": 401
  }
}
```

**ERR-003: Forbidden (403)**
```bash
curl -X GET http://localhost:3001/api/admin/users \
  -H "Authorization: Bearer STUDENT_TOKEN"
```

**Expected:**
```json
{
  "success": false,
  "error": {
    "code": "FORBIDDEN",
    "message": "Insufficient permissions",
    "statusCode": 403,
    "details": {
      "required": "users.list",
      "userRole": "student"
    }
  }
}
```

**ERR-004: Rate Limit (429)**
```bash
# Make 6 rapid login attempts
for i in {1..6}; do
  curl -X POST http://localhost:3001/api/auth/login \
    -H "Content-Type: application/json" \
    -d '{"email":"test@test.com","password":"wrong"}'
  sleep 1
done
```

**Expected on 6th request:**
```json
{
  "success": false,
  "error": {
    "code": "RATE_LIMIT_EXCEEDED",
    "message": "Too many requests, please try again later",
    "statusCode": 429,
    "details": {
      "retryAfter": 840,
      "resetTime": "2025-10-21T12:00:00Z"
    }
  }
}
```

**Validation Checklist:**
- [ ] All error responses include `success: false`
- [ ] All errors have appropriate status codes
- [ ] Error codes are consistent and descriptive
- [ ] Error messages are clear and helpful
- [ ] Sensitive information not exposed
- [ ] Details object provides context where appropriate

---

### 3.4 Postman/cURL Testing Examples

#### Postman Collection Structure

Create a Postman collection with the following structure:

```
GLIT Auth Testing
├── 1. Authentication
│   ├── Register
│   ├── Login
│   ├── Refresh Token
│   ├── Get Current User
│   ├── Update Password
│   └── Logout
├── 2. Password Recovery
│   ├── Forgot Password
│   └── Reset Password
├── 3. Email Verification
│   ├── Verify Email
│   └── Resend Verification
├── 4. Session Management
│   ├── Get Sessions
│   ├── Revoke Session
│   └── Revoke All Sessions
├── 5. Admin - User Management
│   ├── List Users
│   ├── Get User
│   ├── Update User
│   ├── Activate User
│   └── Deactivate User
└── 6. Error Scenarios
    ├── Invalid Credentials
    ├── Rate Limit Test
    ├── Permission Denied
    └── Validation Errors
```

#### Environment Variables (Postman)

```json
{
  "apiBaseUrl": "http://localhost:3001/api",
  "authToken": "",
  "refreshToken": "",
  "adminToken": "",
  "testUserId": "",
  "testEmail": "test@example.com",
  "testPassword": "Test123!"
}
```

#### Pre-request Scripts

**Auto Token Refresh:**
```javascript
// Add to collection pre-request script
const token = pm.environment.get("authToken");
const tokenExpiry = pm.environment.get("tokenExpiry");

if (!token || Date.now() > tokenExpiry) {
    const refreshToken = pm.environment.get("refreshToken");

    pm.sendRequest({
        url: pm.environment.get("apiBaseUrl") + "/auth/refresh",
        method: 'POST',
        header: 'Content-Type: application/json',
        body: {
            mode: 'raw',
            raw: JSON.stringify({ refreshToken })
        }
    }, (err, res) => {
        if (!err) {
            const newToken = res.json().data.token;
            pm.environment.set("authToken", newToken);
            pm.environment.set("tokenExpiry", Date.now() + 3600000); // 1 hour
        }
    });
}
```

#### Test Scripts

**Register Test:**
```javascript
pm.test("Status code is 201", function () {
    pm.response.to.have.status(201);
});

pm.test("Response has token", function () {
    var jsonData = pm.response.json();
    pm.expect(jsonData.success).to.be.true;
    pm.expect(jsonData.data.token).to.be.a('string');

    // Save token for future requests
    pm.environment.set("authToken", jsonData.data.token);
    pm.environment.set("refreshToken", jsonData.data.refreshToken);
    pm.environment.set("testUserId", jsonData.data.user.id);
});

pm.test("User has correct role", function () {
    var jsonData = pm.response.json();
    pm.expect(jsonData.data.user.role).to.eql("student");
});
```

**Login Test:**
```javascript
pm.test("Login successful", function () {
    pm.response.to.have.status(200);

    var jsonData = pm.response.json();
    pm.expect(jsonData.success).to.be.true;
    pm.expect(jsonData.data.token).to.be.a('string');

    // Update environment
    pm.environment.set("authToken", jsonData.data.token);
});

pm.test("Response time is acceptable", function () {
    pm.expect(pm.response.responseTime).to.be.below(500);
});
```

#### cURL Test Script

Create `test-auth-endpoints.sh`:

```bash
#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

API_BASE="http://localhost:3001/api"
TEST_EMAIL="test_$(date +%s)@test.com"
TEST_PASSWORD="TestPassword123!"

echo -e "${YELLOW}Starting Authentication API Tests${NC}\n"

# Test 1: Register
echo -e "${YELLOW}Test 1: User Registration${NC}"
REGISTER_RESPONSE=$(curl -s -X POST "$API_BASE/auth/register" \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"$TEST_EMAIL\",\"password\":\"$TEST_PASSWORD\",\"firstName\":\"Test\",\"lastName\":\"User\"}")

if echo "$REGISTER_RESPONSE" | grep -q '"success":true'; then
    echo -e "${GREEN}✓ Registration successful${NC}"
    TOKEN=$(echo "$REGISTER_RESPONSE" | jq -r '.data.token')
    USER_ID=$(echo "$REGISTER_RESPONSE" | jq -r '.data.user.id')
else
    echo -e "${RED}✗ Registration failed${NC}"
    echo "$REGISTER_RESPONSE"
    exit 1
fi

# Test 2: Login
echo -e "\n${YELLOW}Test 2: User Login${NC}"
LOGIN_RESPONSE=$(curl -s -X POST "$API_BASE/auth/login" \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"$TEST_EMAIL\",\"password\":\"$TEST_PASSWORD\"}")

if echo "$LOGIN_RESPONSE" | grep -q '"success":true'; then
    echo -e "${GREEN}✓ Login successful${NC}"
    TOKEN=$(echo "$LOGIN_RESPONSE" | jq -r '.data.token')
else
    echo -e "${RED}✗ Login failed${NC}"
    exit 1
fi

# Test 3: Get Current User
echo -e "\n${YELLOW}Test 3: Get Current User${NC}"
ME_RESPONSE=$(curl -s -X GET "$API_BASE/auth/me" \
  -H "Authorization: Bearer $TOKEN")

if echo "$ME_RESPONSE" | grep -q '"success":true'; then
    echo -e "${GREEN}✓ Get current user successful${NC}"
else
    echo -e "${RED}✗ Get current user failed${NC}"
    exit 1
fi

# Test 4: Get Sessions
echo -e "\n${YELLOW}Test 4: Get User Sessions${NC}"
SESSIONS_RESPONSE=$(curl -s -X GET "$API_BASE/auth/sessions" \
  -H "Authorization: Bearer $TOKEN")

if echo "$SESSIONS_RESPONSE" | grep -q '"success":true'; then
    echo -e "${GREEN}✓ Get sessions successful${NC}"
    echo "  Active sessions: $(echo "$SESSIONS_RESPONSE" | jq '.data.sessions | length')"
else
    echo -e "${RED}✗ Get sessions failed${NC}"
fi

# Test 5: Forgot Password
echo -e "\n${YELLOW}Test 5: Forgot Password${NC}"
FORGOT_RESPONSE=$(curl -s -X POST "$API_BASE/auth/forgot-password" \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"$TEST_EMAIL\"}")

if echo "$FORGOT_RESPONSE" | grep -q '"success":true'; then
    echo -e "${GREEN}✓ Forgot password request successful${NC}"
else
    echo -e "${RED}✗ Forgot password failed${NC}"
fi

# Test 6: Invalid Credentials
echo -e "\n${YELLOW}Test 6: Invalid Credentials (Should Fail)${NC}"
INVALID_RESPONSE=$(curl -s -X POST "$API_BASE/auth/login" \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"$TEST_EMAIL\",\"password\":\"WrongPassword123\"}")

if echo "$INVALID_RESPONSE" | grep -q '"success":false'; then
    echo -e "${GREEN}✓ Invalid credentials correctly rejected${NC}"
else
    echo -e "${RED}✗ Invalid credentials not properly handled${NC}"
fi

# Test 7: Rate Limit
echo -e "\n${YELLOW}Test 7: Rate Limiting${NC}"
echo "Making 6 rapid requests to trigger rate limit..."
for i in {1..6}; do
    RATE_RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" -X POST "$API_BASE/auth/login" \
      -H "Content-Type: application/json" \
      -d "{\"email\":\"rate@test.com\",\"password\":\"wrong\"}")

    if [ $i -eq 6 ]; then
        if [ "$RATE_RESPONSE" -eq 429 ]; then
            echo -e "${GREEN}✓ Rate limiting working (HTTP 429)${NC}"
        else
            echo -e "${YELLOW}⚠ Rate limit not triggered (got HTTP $RATE_RESPONSE)${NC}"
        fi
    fi
    sleep 1
done

echo -e "\n${GREEN}All tests completed!${NC}"
```

Make executable:
```bash
chmod +x test-auth-endpoints.sh
```

Run tests:
```bash
./test-auth-endpoints.sh
```

---

## 4. Database Validation

### 4.1 Verify Migration Executed Correctly

#### Migration Status Check

```sql
-- Check if migration has been run
SELECT EXISTS (
    SELECT FROM information_schema.tables
    WHERE table_schema = 'auth_management'
    AND table_name IN ('password_reset_tokens', 'email_verification_tokens', 'security_events')
) AS migration_completed;
```

**Expected:** `migration_completed = true`

#### Table Structure Validation

```sql
-- Verify password_reset_tokens structure
SELECT
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'auth_management'
    AND table_name = 'password_reset_tokens'
ORDER BY ordinal_position;
```

**Expected Columns:**
- [ ] id (uuid, not null, default gen_random_uuid())
- [ ] user_id (uuid, not null)
- [ ] token_hash (varchar(255), not null)
- [ ] expires_at (timestamp with time zone, not null)
- [ ] used_at (timestamp with time zone, nullable)
- [ ] ip_address (inet, nullable)
- [ ] created_at (timestamp with time zone, default NOW())

```sql
-- Verify email_verification_tokens structure
SELECT
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'auth_management'
    AND table_name = 'email_verification_tokens'
ORDER BY ordinal_position;
```

**Expected Columns:**
- [ ] id (uuid, not null, default gen_random_uuid())
- [ ] user_id (uuid, not null)
- [ ] token_hash (varchar(255), not null)
- [ ] email (varchar(255), not null)
- [ ] expires_at (timestamp with time zone, not null)
- [ ] verified_at (timestamp with time zone, nullable)
- [ ] created_at (timestamp with time zone, default NOW())

```sql
-- Verify security_events structure
SELECT
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'auth_management'
    AND table_name = 'security_events'
ORDER BY ordinal_position;
```

**Expected Columns:**
- [ ] id (uuid, not null, default gen_random_uuid())
- [ ] user_id (uuid, nullable)
- [ ] event_type (varchar(100), not null)
- [ ] severity (varchar(50), not null) - CHECK constraint
- [ ] description (text, nullable)
- [ ] ip_address (inet, nullable)
- [ ] user_agent (text, nullable)
- [ ] metadata (jsonb, nullable)
- [ ] created_at (timestamp with time zone, default NOW())

---

### 4.2 Check Triggers Are Working

#### Verify Existing Triggers

```sql
-- List all triggers in auth_management schema
SELECT
    trigger_name,
    event_manipulation,
    event_object_table,
    action_statement
FROM information_schema.triggers
WHERE trigger_schema = 'auth_management'
ORDER BY event_object_table, trigger_name;
```

**Document Found Triggers:**
- ___________________________
- ___________________________
- ___________________________

#### Test Token Cleanup Trigger (if exists)

```sql
-- Insert expired token
INSERT INTO auth_management.password_reset_tokens
    (user_id, token_hash, expires_at, ip_address)
VALUES
    ((SELECT id FROM auth.users LIMIT 1),
     'test_expired_hash',
     NOW() - INTERVAL '1 day',
     '127.0.0.1'::inet);

-- Check if cleanup trigger removes it (if such trigger exists)
-- Or manually call cleanup function
```

---

### 4.3 Validate Default Values

#### Test Default Values on Insert

```sql
-- Test password reset token defaults
INSERT INTO auth_management.password_reset_tokens
    (user_id, token_hash, expires_at)
VALUES
    ((SELECT id FROM auth.users LIMIT 1),
     'test_token_hash_12345',
     NOW() + INTERVAL '24 hours')
RETURNING id, created_at, used_at;
```

**Expected:**
- [ ] id is auto-generated (UUID format)
- [ ] created_at is set to current timestamp
- [ ] used_at is NULL

```sql
-- Test security event defaults
INSERT INTO auth_management.security_events
    (event_type, severity, ip_address, description)
VALUES
    ('test_event', 'low', '192.168.1.1'::inet, 'Test security event')
RETURNING id, created_at, metadata;
```

**Expected:**
- [ ] id is auto-generated
- [ ] created_at is set to current timestamp
- [ ] metadata is empty object `{}`

#### Cleanup Test Data

```sql
-- Remove test entries
DELETE FROM auth_management.password_reset_tokens
WHERE token_hash = 'test_token_hash_12345';

DELETE FROM auth_management.security_events
WHERE event_type = 'test_event';
```

---

### 4.4 Test Data Integrity

#### Foreign Key Constraints

```sql
-- Test foreign key on password_reset_tokens
-- This should fail (good!)
INSERT INTO auth_management.password_reset_tokens
    (user_id, token_hash, expires_at)
VALUES
    ('00000000-0000-0000-0000-000000000000',
     'invalid_user_token',
     NOW() + INTERVAL '24 hours');
```

**Expected:** ERROR: violates foreign key constraint
- [ ] Foreign key constraint working

```sql
-- Test foreign key on email_verification_tokens
INSERT INTO auth_management.email_verification_tokens
    (user_id, email, token_hash, expires_at)
VALUES
    ('00000000-0000-0000-0000-000000000000',
     'fake@test.com',
     'invalid_verification_token',
     NOW() + INTERVAL '48 hours');
```

**Expected:** ERROR: violates foreign key constraint
- [ ] Foreign key constraint working

#### Unique Constraints

```sql
-- Create a valid token
DO $$
DECLARE
    test_user_id UUID;
BEGIN
    SELECT id INTO test_user_id FROM auth.users LIMIT 1;

    INSERT INTO auth_management.password_reset_tokens
        (user_id, token_hash, expires_at)
    VALUES
        (test_user_id, 'unique_test_token', NOW() + INTERVAL '24 hours');

    -- Try to insert duplicate - should fail
    INSERT INTO auth_management.password_reset_tokens
        (user_id, token_hash, expires_at)
    VALUES
        (test_user_id, 'unique_test_token', NOW() + INTERVAL '24 hours');
END $$;
```

**Expected:** ERROR: duplicate key value violates unique constraint
- [ ] Unique constraint on token_hash working

#### Cleanup

```sql
DELETE FROM auth_management.password_reset_tokens
WHERE token_hash = 'unique_test_token';
```

#### Check Constraints

```sql
-- Test severity check constraint on security_events
INSERT INTO auth_management.security_events
    (event_type, severity, ip_address)
VALUES
    ('test_event', 'invalid_severity', '127.0.0.1'::inet);
```

**Expected:** ERROR: new row violates check constraint "security_events_severity_check"
- [ ] Check constraint working (only allows: low, medium, high, critical)

#### Cascading Deletes

```sql
-- Test cascade delete on user removal
DO $$
DECLARE
    test_user_id UUID;
BEGIN
    -- Create test user
    INSERT INTO auth.users (email, encrypted_password)
    VALUES ('cascade_test@test.com', 'hashed_password')
    RETURNING id INTO test_user_id;

    -- Create related records
    INSERT INTO auth_management.password_reset_tokens
        (user_id, token_hash, expires_at)
    VALUES
        (test_user_id, 'cascade_test_token', NOW() + INTERVAL '24 hours');

    INSERT INTO auth_management.email_verification_tokens
        (user_id, email, token_hash, expires_at)
    VALUES
        (test_user_id, 'cascade_test@test.com', 'cascade_verify_token', NOW() + INTERVAL '48 hours');

    -- Delete user
    DELETE FROM auth.users WHERE id = test_user_id;

    -- Check if related records are deleted
    IF EXISTS (SELECT 1 FROM auth_management.password_reset_tokens WHERE token_hash = 'cascade_test_token') THEN
        RAISE EXCEPTION 'Cascade delete failed for password_reset_tokens';
    END IF;

    IF EXISTS (SELECT 1 FROM auth_management.email_verification_tokens WHERE token_hash = 'cascade_verify_token') THEN
        RAISE EXCEPTION 'Cascade delete failed for email_verification_tokens';
    END IF;

    RAISE NOTICE 'Cascade delete test passed';
END $$;
```

**Expected:** NOTICE: Cascade delete test passed
- [ ] Cascade delete working for password_reset_tokens
- [ ] Cascade delete working for email_verification_tokens

#### Data Integrity Summary

**All Checks:**
- [ ] Foreign keys enforced
- [ ] Unique constraints working
- [ ] Check constraints enforced
- [ ] Cascade deletes functioning
- [ ] Default values applied correctly
- [ ] NOT NULL constraints enforced

---

## 5. Rollback Plan

### 5.1 Database Migration Rollback

#### Create Rollback Script

Create file: `/home/isem/workspace/projects/glit/database/migrations/001_auth_advanced_tables_ROLLBACK.sql`

```sql
-- =====================================================
-- Migration Rollback: 001_auth_advanced_tables.sql
-- Description: Remove advanced auth tables
-- Date: 2025-10-21
-- WARNING: This will delete all data in these tables!
-- =====================================================

BEGIN;

-- Drop tables in reverse order (dependencies first)
DROP TABLE IF EXISTS auth_management.security_events CASCADE;
DROP TABLE IF EXISTS auth_management.email_verification_tokens CASCADE;
DROP TABLE IF EXISTS auth_management.password_reset_tokens CASCADE;

-- Verify tables removed
DO $$
BEGIN
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'auth_management' AND table_name = 'password_reset_tokens') THEN
        RAISE EXCEPTION 'Failed to drop password_reset_tokens';
    END IF;

    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'auth_management' AND table_name = 'email_verification_tokens') THEN
        RAISE EXCEPTION 'Failed to drop email_verification_tokens';
    END IF;

    IF EXISTS (SELECT FROM information_schema.tables WHERE table_schema = 'auth_management' AND table_name = 'security_events') THEN
        RAISE EXCEPTION 'Failed to drop security_events';
    END IF;

    RAISE NOTICE 'All tables successfully removed';
END $$;

COMMIT;

SELECT 'Rollback 001_auth_advanced_tables.sql completed successfully' AS status;
```

#### Rollback Execution Steps

**CRITICAL:** Create backup before rollback!

```bash
# 1. Create backup
pg_dump -h localhost -U glit_user -d glit_db \
    -t 'auth_management.password_reset_tokens' \
    -t 'auth_management.email_verification_tokens' \
    -t 'auth_management.security_events' \
    > auth_tables_backup_$(date +%Y%m%d_%H%M%S).sql

# 2. Verify backup created
ls -lh auth_tables_backup_*.sql

# 3. Execute rollback
psql -h localhost -U glit_user -d glit_db \
    -f /home/isem/workspace/projects/glit/database/migrations/001_auth_advanced_tables_ROLLBACK.sql

# 4. Verify tables removed
psql -h localhost -U glit_user -d glit_db \
    -c "SELECT table_name FROM information_schema.tables WHERE table_schema = 'auth_management';"
```

**Rollback Checklist:**
- [ ] Backup created and verified
- [ ] Rollback script executed without errors
- [ ] Tables removed from database
- [ ] No orphaned data
- [ ] Application can still start (without new features)

---

### 5.2 Backend Code Rollback

#### Git Rollback Strategy

**Option A: Revert Specific Commits**

```bash
cd /home/isem/workspace/projects/glit/backend

# List recent commits
git log --oneline -10

# Identify auth refactor commits
git log --oneline --grep="auth" --grep="password" --grep="email verification"

# Revert commits (newest first)
git revert COMMIT_HASH_1
git revert COMMIT_HASH_2
git revert COMMIT_HASH_3
```

**Option B: Reset to Previous State**

```bash
# DANGER: This discards commits permanently
# Only use if not pushed to remote

# Find commit before auth refactor
git log --oneline -20

# Reset to that commit
git reset --hard COMMIT_HASH_BEFORE_REFACTOR

# If already pushed, force push (DANGER!)
# git push origin main --force
```

**Option C: Create Rollback Branch**

```bash
# Safer approach: create rollback branch

# Create branch from commit before refactor
git checkout -b rollback/auth-refactor COMMIT_HASH_BEFORE_REFACTOR

# Test application
npm install
npm run dev

# If working, merge to main
git checkout main
git merge rollback/auth-refactor
```

#### Manual File Removal (if needed)

If not using git:

```bash
cd /home/isem/workspace/projects/glit/backend/src

# Remove new files
rm -f modules/auth/auth.permissions.ts
rm -f modules/auth/password-recovery.service.ts
rm -f modules/auth/email-verification.service.ts
rm -f modules/auth/session-management.service.ts
rm -f modules/auth/security.service.ts
rm -f middleware/permission.middleware.ts
rm -f middleware/rate-limit.middleware.ts

# Restore backed up files
cp modules/auth/auth.types.ts.backup modules/auth/auth.types.ts
cp modules/auth/auth.controller.ts.backup modules/auth/auth.controller.ts
cp modules/auth/auth.routes.ts.backup modules/auth/auth.routes.ts

# Rebuild
npm run build
```

#### Restart Backend

```bash
# Stop current process
pkill -f "node.*backend"

# Clear compiled files
rm -rf dist/

# Reinstall dependencies (if package.json changed)
npm install

# Rebuild
npm run build

# Start server
npm run dev
```

**Backend Rollback Checklist:**
- [ ] Code reverted to previous state
- [ ] New files removed
- [ ] Modified files restored
- [ ] Dependencies reinstalled
- [ ] Application builds successfully
- [ ] Server starts without errors
- [ ] Basic auth endpoints working (login, register)

---

### 5.3 Frontend Code Rollback

#### Git Rollback

```bash
cd /home/isem/workspace/projects/glit/frontend

# Identify commits to revert
git log --oneline --grep="auth" -10

# Revert auth refactor commits
git revert COMMIT_HASH_1
git revert COMMIT_HASH_2

# Or reset (if not pushed)
git reset --hard COMMIT_HASH_BEFORE_REFACTOR
```

#### Manual File Removal

```bash
cd /home/isem/workspace/projects/glit/frontend/src

# Remove auth feature files (if added in refactor)
# Only do this if auth feature was added, not modified
# rm -rf features/auth/

# Restore backed up files
cp features/auth/store/authStore.ts.backup features/auth/store/authStore.ts
cp features/auth/api/authApi.ts.backup features/auth/api/authApi.ts
```

#### Clear Cache and Rebuild

```bash
cd /home/isem/workspace/projects/glit/frontend

# Clear Vite cache
rm -rf node_modules/.vite

# Clear build artifacts
rm -rf dist/

# Reinstall dependencies
npm install

# Start dev server
npm run dev
```

**Frontend Rollback Checklist:**
- [ ] Code reverted
- [ ] Cache cleared
- [ ] Application builds successfully
- [ ] Dev server starts
- [ ] Login page accessible
- [ ] Basic auth working

---

### 5.4 Emergency Procedures

#### Critical Failure Response

**Scenario 1: Database Corruption**

```bash
# 1. Stop all applications immediately
systemctl stop glit-backend  # or kill processes

# 2. Restore database from backup
psql -h localhost -U glit_user -d glit_db < /path/to/backup/latest_backup.sql

# 3. Verify database integrity
psql -h localhost -U glit_user -d glit_db -c "SELECT COUNT(*) FROM auth.users;"

# 4. Restart in safe mode (without new features)
export FEATURE_NEW_AUTH=false
npm run dev
```

**Scenario 2: Production Outage**

```bash
# Emergency rollback procedure

# 1. Notify stakeholders
echo "Emergency rollback in progress" | mail -s "GLIT Platform Alert" ops@company.com

# 2. Switch to previous deployment
# (If using containers)
docker rollback glit-backend --to-previous-revision

# (If using PM2)
pm2 delete glit-backend
pm2 start ecosystem.config.js --env production-previous

# 3. Verify service health
curl http://localhost:3001/api/health

# 4. Monitor error logs
tail -f /var/log/glit/backend-error.log
```

**Scenario 3: Data Loss Prevention**

```bash
# If migration is failing/corrupting data

# 1. IMMEDIATELY create database dump
pg_dump -h localhost -U glit_user -d glit_db -F c -f emergency_backup_$(date +%Y%m%d_%H%M%S).dump

# 2. Stop all write operations
# Revoke write permissions temporarily
psql -h localhost -U postgres -d glit_db -c "REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA auth_management FROM glit_user;"

# 3. Analyze issue
psql -h localhost -U glit_user -d glit_db -c "SELECT * FROM auth_management.password_reset_tokens LIMIT 10;"

# 4. Restore permissions after fix
psql -h localhost -U postgres -d glit_db -c "GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA auth_management TO glit_user;"
```

#### Emergency Contacts

| Role | Contact | Escalation Time |
|------|---------|-----------------|
| Database Admin | dba@company.com | Immediate |
| Backend Lead | backend-lead@company.com | < 5 minutes |
| DevOps Team | devops@company.com | < 10 minutes |
| CTO | cto@company.com | < 30 minutes |

#### Emergency Rollback Decision Matrix

| Issue Severity | Response Time | Action |
|----------------|---------------|--------|
| **Critical** - Complete outage | Immediate | Full rollback + restore backup |
| **High** - Major feature broken | < 15 min | Rollback affected components |
| **Medium** - Minor issues | < 1 hour | Hot-fix or rollback |
| **Low** - UI glitches | < 4 hours | Bug fix in next release |

#### Post-Rollback Verification

```bash
# 1. Check all critical endpoints
curl http://localhost:3001/api/health
curl -X POST http://localhost:3001/api/auth/login -d '{"email":"test@test.com","password":"test"}'

# 2. Verify database state
psql -h localhost -U glit_user -d glit_db -c "SELECT COUNT(*) FROM auth.users;"

# 3. Check logs for errors
tail -n 100 /var/log/glit/backend.log | grep ERROR

# 4. Monitor for 30 minutes
watch -n 60 'curl -s http://localhost:3001/api/health | jq'
```

**Emergency Rollback Checklist:**
- [ ] Stakeholders notified
- [ ] Database backup created
- [ ] Services rolled back
- [ ] Health checks passing
- [ ] Error logs reviewed
- [ ] Monitoring active
- [ ] Post-mortem scheduled

---

## 6. Troubleshooting Guide

### 6.1 Common Issues and Solutions

#### Issue: Migration Fails with Permission Error

**Symptom:**
```
ERROR: permission denied for schema auth_management
```

**Solution:**
```sql
-- Grant schema permissions
GRANT USAGE ON SCHEMA auth_management TO glit_user;
GRANT CREATE ON SCHEMA auth_management TO glit_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA auth_management TO glit_user;

-- Retry migration
psql -h localhost -U glit_user -d glit_db -f migrations/001_auth_advanced_tables.sql
```

---

#### Issue: Backend Won't Start After Migration

**Symptom:**
```
Error: relation "auth_management.password_reset_tokens" does not exist
```

**Solution:**
```bash
# 1. Verify migration ran
psql -h localhost -U glit_user -d glit_db -c "\dt auth_management.*"

# 2. If tables missing, run migration
psql -h localhost -U glit_user -d glit_db -f migrations/001_auth_advanced_tables.sql

# 3. Restart backend
npm run dev
```

---

#### Issue: Rate Limiting Not Working

**Symptom:**
Can make unlimited requests without being rate limited

**Solution:**
```bash
# Check if rate limiting middleware is registered
# In auth.routes.ts, verify:

# Should see:
import { authRateLimiter, passwordResetRateLimiter } from '../middleware/rate-limit.middleware';

router.post('/login', authRateLimiter, authController.login);
router.post('/forgot-password', passwordResetRateLimiter, authController.forgotPassword);

# If missing, add middleware to routes and restart
```

---

#### Issue: Email Verification Token Invalid

**Symptom:**
```
{
  "error": {
    "code": "INVALID_TOKEN",
    "message": "Invalid or expired verification token"
  }
}
```

**Solutions:**

1. **Token Expired:**
```sql
-- Check token expiration
SELECT token_hash, expires_at, verified_at, created_at
FROM auth_management.email_verification_tokens
WHERE email = 'user@test.com'
ORDER BY created_at DESC LIMIT 1;

-- If expired, resend verification
curl -X POST http://localhost:3001/api/auth/resend-verification \
  -H "Authorization: Bearer USER_TOKEN"
```

2. **Token Already Used:**
```sql
-- Check if already verified
SELECT verified_at FROM auth_management.email_verification_tokens
WHERE token_hash = 'HASHED_TOKEN';

-- If verified_at is not null, token was already used
```

3. **Wrong Token:**
- Ensure using token from most recent email
- Check for typos in token string
- Verify token from correct environment (dev vs prod)

---

#### Issue: Password Reset Link Not Working

**Symptom:**
Token from email doesn't work for password reset

**Diagnosis:**
```sql
-- Find user's reset tokens
SELECT id, token_hash, expires_at, used_at, created_at
FROM auth_management.password_reset_tokens
WHERE user_id = (SELECT id FROM auth.users WHERE email = 'user@test.com')
ORDER BY created_at DESC LIMIT 5;
```

**Solutions:**

1. **Token Expired (> 24 hours):**
```bash
# Request new password reset
curl -X POST http://localhost:3001/api/auth/forgot-password \
  -H "Content-Type: application/json" \
  -d '{"email":"user@test.com"}'
```

2. **Token Hash Mismatch:**
- Token in email is plaintext
- Token in DB is hashed (SHA-256)
- Backend should hash incoming token before comparison
- Verify hash function is consistent

---

#### Issue: JWT Token Expired Immediately

**Symptom:**
Token expires right after login

**Check Environment Variables:**
```bash
# Backend .env
cat .env | grep JWT_EXPIRES_IN

# Should show: JWT_EXPIRES_IN=7d
# Not: JWT_EXPIRES_IN=0 or very short time
```

**Fix:**
```bash
# Update .env
echo "JWT_EXPIRES_IN=7d" >> .env
echo "JWT_REFRESH_EXPIRES_IN=30d" >> .env

# Restart backend
npm run dev
```

---

#### Issue: CORS Error on Frontend

**Symptom:**
```
Access to XMLHttpRequest blocked by CORS policy
```

**Solution:**
```bash
# Backend .env - verify CORS_ORIGIN
echo "CORS_ORIGIN=http://localhost:3000" >> .env

# If using multiple origins
echo "CORS_ORIGIN=http://localhost:3000,http://localhost:5173" >> .env

# Restart backend
npm run dev
```

---

#### Issue: Database Connection Failed

**Symptom:**
```
Error: connect ECONNREFUSED 127.0.0.1:5432
```

**Solutions:**

1. **Check PostgreSQL Running:**
```bash
# Check status
sudo systemctl status postgresql

# Start if stopped
sudo systemctl start postgresql

# Check connection
psql -h localhost -U glit_user -d glit_db -c "SELECT 1;"
```

2. **Verify Connection String:**
```bash
# Check DATABASE_URL format
cat .env | grep DATABASE_URL

# Should be: postgresql://user:password@host:port/database
# Example: postgresql://glit_user:mypassword@localhost:5432/glit_db
```

3. **Check PostgreSQL Listening:**
```bash
# Check pg_hba.conf allows connections
sudo cat /etc/postgresql/*/main/pg_hba.conf | grep "local\|host"

# Should include:
# local   all             all                                     md5
# host    all             all             127.0.0.1/32            md5
```

---

#### Issue: Permission Middleware Not Working

**Symptom:**
Student can access admin endpoints

**Diagnosis:**
```typescript
// Check route protection
// In admin.routes.ts:

router.get('/users',
  authenticateJWT,  // ← Authentication middleware
  requirePermission(Permissions.USERS_LIST),  // ← Permission middleware
  adminController.listUsers
);
```

**Solutions:**

1. **Middleware Not Applied:**
```typescript
// Ensure permission middleware imported and applied
import { requirePermission } from '../middleware/permission.middleware';
import { Permissions } from '../modules/auth/auth.permissions';

// Apply to route
router.get('/admin/users',
  authenticateJWT,
  requirePermission(Permissions.USERS_LIST),
  handler
);
```

2. **Permissions Not Loaded:**
```typescript
// Verify user has permissions in JWT
// Decode token at jwt.io

// Should include:
{
  "userId": "uuid",
  "role": "admin_teacher",
  "permissions": ["users.list", "users.read", ...]
}
```

---

### 6.2 Error Message Reference

| Error Code | HTTP Status | Meaning | Solution |
|------------|-------------|---------|----------|
| `VALIDATION_ERROR` | 400 | Invalid input data | Check request body format and required fields |
| `INVALID_CREDENTIALS` | 401 | Wrong email/password | Verify credentials, check if account exists |
| `UNAUTHORIZED` | 401 | Missing or invalid token | Include valid JWT in Authorization header |
| `TOKEN_EXPIRED` | 401 | JWT token has expired | Use refresh token to get new access token |
| `FORBIDDEN` | 403 | Insufficient permissions | User role lacks required permission |
| `ACCOUNT_INACTIVE` | 403 | Account is disabled | Admin must activate account |
| `ACCOUNT_SUSPENDED` | 403 | Account is suspended | Contact support for suspension details |
| `NOT_FOUND` | 404 | Resource doesn't exist | Check resource ID is correct |
| `CONFLICT` | 409 | Resource already exists | Email already registered, use different email |
| `RATE_LIMIT_EXCEEDED` | 429 | Too many requests | Wait for rate limit window to reset |
| `INTERNAL_SERVER_ERROR` | 500 | Server error | Check backend logs, report to development team |

---

### 6.3 Support Contacts

#### Development Team

| Component | Contact | Hours |
|-----------|---------|-------|
| Backend API | backend-team@company.com | 24/7 |
| Frontend | frontend-team@company.com | 9am-6pm |
| Database | dba@company.com | 24/7 |
| DevOps | devops@company.com | 24/7 |

#### Escalation Path

1. **Level 1:** Check this troubleshooting guide
2. **Level 2:** Contact component team
3. **Level 3:** Escalate to team lead
4. **Level 4:** Emergency on-call engineer

#### Useful Resources

- **API Documentation:** `/workspace-gamilit/docs/historico-glit/01-architecture/backend-api-reference.md`
- **Database Schema:** `/workspace-gamilit/docs/historico-glit/06-database/schema-overview.md`
- **Environment Setup:** `/workspace-gamilit/docs/historico-glit/02-setup/environment-variables.md`
- **Backend Logs:** `/var/log/glit/backend.log` or `npm run dev` console
- **Frontend Logs:** Browser DevTools Console

---

## Summary Checklist

### Pre-Deployment
- [ ] Database migration validated
- [ ] Backend tests passing
- [ ] Frontend tests passing
- [ ] Environment variables configured

### Manual Testing
- [ ] Student registration flow tested
- [ ] Inactive account login blocked
- [ ] Suspended account login blocked
- [ ] Admin activate/deactivate working
- [ ] Gamification initialized correctly

### API Testing
- [ ] All 13 authentication endpoints tested
- [ ] Admin endpoints tested
- [ ] Error responses validated
- [ ] Postman collection created

### Database Testing
- [ ] Migration executed successfully
- [ ] Triggers working
- [ ] Default values correct
- [ ] Data integrity verified

### Rollback Preparedness
- [ ] Database rollback script ready
- [ ] Backend code backup created
- [ ] Frontend code backup created
- [ ] Emergency procedures documented

---

**Document Status:** Ready for Use
**Last Updated:** 2025-10-21
**Next Review:** Before Production Deployment
