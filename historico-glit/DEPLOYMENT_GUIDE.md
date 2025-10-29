# GLIT Platform - Authentication Refactor Deployment Guide

**Document Version:** 1.0.0
**Date:** 2025-10-21
**Status:** Production Ready
**Author:** DevOps Team

---

## Table of Contents

1. [Deployment Order](#1-deployment-order)
2. [Environment Setup](#2-environment-setup)
3. [Post-Deployment Validation](#3-post-deployment-validation)
4. [Troubleshooting](#4-troubleshooting)

---

## 1. Deployment Order

### Critical Deployment Sequence

The authentication refactor MUST be deployed in this exact order:

```
1. Database Migration (First)
   ↓
2. Backend Deployment (Second)
   ↓
3. Frontend Deployment (Third)
```

**IMPORTANT:** Do not deploy out of order. Database must be updated before backend, and backend must be deployed before frontend.

---

### 1.1 Database Changes First

#### Why Database First?

- Backend expects new tables to exist
- Migration adds tables without breaking existing functionality
- Rollback is straightforward if issues arise
- Zero downtime for existing users

#### Pre-Deployment Database Checklist

- [ ] PostgreSQL 14+ installed and accessible
- [ ] Database user has CREATE TABLE permissions
- [ ] Current database backup created (< 1 hour old)
- [ ] Backup verified and restorable
- [ ] Maintenance window scheduled (if needed)
- [ ] Database connection pool size adequate

#### Database Deployment Steps

**Step 1: Create Full Database Backup**

```bash
# Create comprehensive backup
BACKUP_FILE="glit_backup_$(date +%Y%m%d_%H%M%S).sql"
pg_dump -h localhost -U glit_user -d glit_db -F c -f "$BACKUP_FILE"

# Verify backup size (should be > 0 bytes)
ls -lh "$BACKUP_FILE"

# Test backup is valid
pg_restore --list "$BACKUP_FILE" | head -20

# Store backup securely
mv "$BACKUP_FILE" /backups/glit/
```

**Expected:**
- [ ] Backup file created successfully
- [ ] File size > 0 bytes
- [ ] Backup contains all expected tables
- [ ] Stored in secure location

**Step 2: Execute Migration**

```bash
# Navigate to migrations directory
cd /home/isem/workspace/projects/glit/database/migrations

# Execute migration with logging
psql -h localhost -U glit_user -d glit_db \
    -f 001_auth_advanced_tables.sql \
    2>&1 | tee migration_001_$(date +%Y%m%d_%H%M%S).log

# Check for errors in output
grep -i error migration_001_*.log
```

**Expected Output:**
```
CREATE SCHEMA
CREATE TABLE
CREATE INDEX
CREATE INDEX
...
GRANT
 status
-----------------------------------------------
 Migration 001_auth_advanced_tables.sql completed successfully
(1 row)
```

**Validation:**
- [ ] No ERROR messages in output
- [ ] "completed successfully" message appears
- [ ] Migration log saved

**Step 3: Verify Migration**

```sql
-- Connect to database
psql -h localhost -U glit_user -d glit_db

-- Verify new tables exist
SELECT table_name, table_type
FROM information_schema.tables
WHERE table_schema = 'auth_management'
  AND table_name IN (
    'password_reset_tokens',
    'email_verification_tokens',
    'security_events'
  )
ORDER BY table_name;
```

**Expected Result:**
```
        table_name           | table_type
-----------------------------+------------
 email_verification_tokens   | BASE TABLE
 password_reset_tokens       | BASE TABLE
 security_events             | BASE TABLE
(3 rows)
```

**Verify Indexes:**

```sql
-- Check indexes created
SELECT schemaname, tablename, indexname
FROM pg_indexes
WHERE schemaname = 'auth_management'
  AND tablename IN (
    'password_reset_tokens',
    'email_verification_tokens',
    'security_events'
  )
ORDER BY tablename, indexname;
```

**Expected:** Minimum 8 indexes across the 3 tables

**Verify Permissions:**

```sql
-- Check glit_user has permissions
SELECT grantee, table_schema, table_name, privilege_type
FROM information_schema.table_privileges
WHERE grantee = 'glit_user'
  AND table_schema = 'auth_management'
  AND table_name IN (
    'password_reset_tokens',
    'email_verification_tokens',
    'security_events'
  )
ORDER BY table_name, privilege_type;
```

**Expected:** SELECT, INSERT, UPDATE, DELETE permissions for all 3 tables

**Step 4: Post-Migration Health Check**

```sql
-- Test insert capability
INSERT INTO auth_management.security_events
    (event_type, severity, ip_address, description)
VALUES
    ('deployment_test', 'low', '127.0.0.1', 'Migration verification test')
RETURNING id, created_at;

-- Verify insert worked
SELECT COUNT(*) FROM auth_management.security_events
WHERE event_type = 'deployment_test';

-- Clean up test data
DELETE FROM auth_management.security_events
WHERE event_type = 'deployment_test';
```

**Expected:**
- [ ] Insert succeeds and returns id
- [ ] Count query returns 1
- [ ] Delete succeeds

**Database Deployment Complete Checklist:**
- [ ] Backup created and verified
- [ ] Migration executed without errors
- [ ] All 3 tables created
- [ ] Indexes created
- [ ] Permissions granted
- [ ] Test insert/delete successful
- [ ] Migration logged

**Estimated Time:** 10-15 minutes
**Downtime Required:** None (additive changes only)

---

### 1.2 Backend Deployment Second

#### Why Backend Second?

- Database tables now exist
- Backend can start using new features
- Frontend not yet updated (graceful transition)
- Old frontend still works with new backend

#### Pre-Deployment Backend Checklist

- [ ] Database migration completed successfully
- [ ] All backend tests passing locally
- [ ] TypeScript compilation successful
- [ ] Environment variables configured
- [ ] JWT secrets rotated (if production deployment)
- [ ] Rate limiting configured appropriately

#### Backend Deployment Steps (Development)

**Step 1: Update Dependencies**

```bash
cd /home/isem/workspace/projects/glit/backend

# Install/update dependencies
npm install

# Verify no vulnerabilities
npm audit
```

**Expected:**
- [ ] Dependencies installed successfully
- [ ] No critical vulnerabilities
- [ ] Package-lock.json updated (if needed)

**Step 2: Environment Configuration**

```bash
# Verify environment variables
cat .env | grep -E "DATABASE_URL|JWT_SECRET|JWT_REFRESH_SECRET|PORT|NODE_ENV"

# Required variables checklist:
```

**Required Backend Environment Variables:**

```bash
# Database (REQUIRED)
DATABASE_URL=postgresql://glit_user:password@localhost:5432/glit_db

# JWT Secrets (REQUIRED - must be 32+ characters)
JWT_SECRET=your_super_secret_jwt_key_min_32_chars
JWT_REFRESH_SECRET=your_different_refresh_secret_min_32_chars
JWT_EXPIRES_IN=7d
JWT_REFRESH_EXPIRES_IN=30d

# Server Configuration (REQUIRED)
PORT=3001
NODE_ENV=development  # or production
CORS_ORIGIN=http://localhost:3000

# Optional (for production)
LOG_LEVEL=info  # debug | info | warn | error
RATE_LIMIT_ENABLED=true
```

**Generate JWT Secrets (if needed):**

```bash
# Generate JWT_SECRET
node -e "console.log('JWT_SECRET=' + require('crypto').randomBytes(32).toString('hex'))"

# Generate JWT_REFRESH_SECRET
node -e "console.log('JWT_REFRESH_SECRET=' + require('crypto').randomBytes(32).toString('hex'))"

# Add to .env file
```

**Step 3: Build Backend**

```bash
# Clean previous build
rm -rf dist/

# TypeScript compilation
npm run build

# Check for errors
echo $?  # Should output: 0
```

**Expected:**
- [ ] Build completes without errors
- [ ] `dist/` directory created
- [ ] Exit code 0

**Step 4: Run Tests**

```bash
# Run auth module tests
npm test -- src/modules/auth/__tests__

# Run all tests
npm test
```

**Expected:**
- [ ] All tests pass
- [ ] No new test failures
- [ ] Coverage acceptable (if configured)

**Step 5: Start Backend Server**

**Development:**
```bash
# Stop existing server if running
pkill -f "node.*backend" || true

# Start development server
npm run dev
```

**Production (using PM2):**
```bash
# Install PM2 globally (if not installed)
npm install -g pm2

# Start with PM2
pm2 start ecosystem.config.js --env production

# Or direct start
pm2 start dist/server.js --name glit-backend

# Save PM2 configuration
pm2 save

# Enable startup on boot
pm2 startup
```

**Step 6: Health Check**

```bash
# Wait 5 seconds for server to start
sleep 5

# Test health endpoint
curl -f http://localhost:3001/api/health

# Test database connection
curl -f http://localhost:3001/api/health/db
```

**Expected Response:**
```json
{
  "status": "ok",
  "timestamp": "2025-10-21T12:00:00.000Z",
  "uptime": 5.234
}
```

**Step 7: Test New Endpoints**

```bash
# Test password reset endpoint exists
curl -X POST http://localhost:3001/api/auth/forgot-password \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com"}' \
  -w "\nHTTP Status: %{http_code}\n"

# Expected: HTTP 200 (even if email doesn't exist)
```

```bash
# Test sessions endpoint (requires auth)
# First login to get token
TOKEN=$(curl -s -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@glit.com","password":"yourpassword"}' \
  | jq -r '.data.token')

# Test sessions endpoint
curl -X GET http://localhost:3001/api/auth/sessions \
  -H "Authorization: Bearer $TOKEN" \
  -w "\nHTTP Status: %{http_code}\n"

# Expected: HTTP 200 with sessions list
```

**Step 8: Verify Logs**

```bash
# Check for startup errors
tail -50 logs/backend.log | grep -i error

# Or if using PM2
pm2 logs glit-backend --lines 50 --nostream | grep -i error
```

**Expected:**
- [ ] No ERROR level logs
- [ ] "Server started" message present
- [ ] "Database connected" message present

**Backend Deployment Complete Checklist:**
- [ ] Dependencies installed
- [ ] Environment configured
- [ ] Build successful
- [ ] Tests passing
- [ ] Server started
- [ ] Health checks passing
- [ ] New endpoints responding
- [ ] No errors in logs

**Estimated Time:** 15-20 minutes
**Downtime Required:** 30-60 seconds (server restart)

---

### 1.3 Frontend Deployment Third

#### Why Frontend Last?

- Backend ready to handle new requests
- Can verify backend working before frontend update
- Minimal risk of API mismatch
- Easy rollback if issues arise

#### Pre-Deployment Frontend Checklist

- [ ] Backend deployed and healthy
- [ ] Backend endpoints tested
- [ ] Frontend build successful locally
- [ ] Environment variables configured
- [ ] Browser cache clear strategy planned

#### Frontend Deployment Steps (Development)

**Step 1: Update Dependencies**

```bash
cd /home/isem/workspace/projects/glit/frontend

# Install/update dependencies
npm install

# Verify no vulnerabilities
npm audit
```

**Step 2: Environment Configuration**

```bash
# Verify frontend .env file
cat .env | grep VITE_

# Required variables:
```

**Required Frontend Environment Variables:**

```bash
# Backend API (REQUIRED)
VITE_API_BASE_URL=http://localhost:3001/api

# WebSocket (if using real-time features)
VITE_WEBSOCKET_URL=http://localhost:3002

# Storage (if using file uploads)
VITE_STORAGE_URL=http://localhost:9000

# Application Config
VITE_APP_NAME=GLIT Platform
VITE_APP_ENV=development  # or production

# Feature Flags (optional)
VITE_ENABLE_DEBUG_MODE=true
VITE_ENABLE_ANALYTICS=false
```

**Step 3: Build Frontend**

```bash
# Clean previous build
rm -rf dist/

# Production build
npm run build

# Check build size
du -sh dist/
```

**Expected:**
- [ ] Build completes without errors
- [ ] `dist/` directory created
- [ ] Bundle size reasonable (< 5MB for main chunk)

**TypeScript Check:**

```bash
# Verify TypeScript compilation
npm run type-check
```

**Expected:**
- [ ] No TypeScript errors
- [ ] All types properly defined

**Step 4: Test Build Locally**

```bash
# Preview production build
npm run preview
```

**Expected:**
- [ ] Preview server starts on http://localhost:4173
- [ ] Application loads correctly
- [ ] No console errors

**Step 5: Deploy Frontend**

**Development (Local):**
```bash
# Stop existing dev server if running
pkill -f "vite" || true

# Start development server
npm run dev
```

**Production (Static Hosting):**

**Option A: Nginx**
```bash
# Copy build to web server
sudo cp -r dist/* /var/www/glit-platform/

# Reload Nginx
sudo nginx -t
sudo systemctl reload nginx
```

**Option B: Vercel**
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
vercel --prod
```

**Option C: Netlify**
```bash
# Install Netlify CLI
npm install -g netlify-cli

# Deploy
netlify deploy --prod --dir=dist
```

**Step 6: Verify Frontend Deployment**

```bash
# Test frontend accessible
curl -f http://localhost:3000

# Or for production
curl -f https://glit-platform.com
```

**Expected:**
- [ ] HTTP 200 response
- [ ] HTML content returned
- [ ] No 404 errors

**Step 7: Browser Testing**

Open browser and test:

1. **Navigate to Application:**
   - URL: http://localhost:3000 (or production URL)
   - [ ] Page loads without errors
   - [ ] No console errors
   - [ ] No network errors

2. **Test Login:**
   - Navigate to login page
   - [ ] Login form visible
   - [ ] Can enter credentials
   - [ ] Login button functional

3. **Test Authentication Flow:**
   ```
   - Login with valid credentials
   - [ ] Redirected to dashboard
   - [ ] User name displayed
   - [ ] Auth token stored (check DevTools > Application > Local Storage)
   ```

4. **Test New Features:**
   ```
   - Navigate to password reset
   - [ ] "Forgot Password" link works
   - [ ] Reset form accessible
   - [ ] Can request password reset
   ```

5. **Test Session Management:**
   ```
   - Login from browser
   - [ ] Session visible in user menu
   - [ ] Can view active sessions
   - [ ] Can logout from specific session
   ```

**Step 8: Clear Browser Cache (Users)**

If deploying to production, ensure users clear cache:

**Cache-Busting Headers (Nginx):**
```nginx
# /etc/nginx/sites-available/glit

location /assets/ {
    expires 1y;
    add_header Cache-Control "public, immutable";
}

location / {
    expires -1;
    add_header Cache-Control "no-store, no-cache, must-revalidate, proxy-revalidate, max-age=0";
}
```

**Versioned Deployment:**
```bash
# Update version in package.json
npm version patch  # or minor, major

# Rebuild with new version
npm run build

# Deploy new version
```

**Frontend Deployment Complete Checklist:**
- [ ] Dependencies installed
- [ ] Environment configured
- [ ] Build successful
- [ ] Local preview working
- [ ] Deployed to server/CDN
- [ ] Frontend accessible
- [ ] Login working
- [ ] New features functional
- [ ] No console errors

**Estimated Time:** 10-15 minutes
**Downtime Required:** None (new build served immediately)

---

## 2. Environment Setup

### 2.1 Required Environment Variables

#### Backend Environment Variables

**File:** `/home/isem/workspace/projects/glit/backend/.env`

```bash
# ============================================
# DATABASE CONFIGURATION (REQUIRED)
# ============================================
DATABASE_URL=postgresql://glit_user:your_password@localhost:5432/glit_db
DB_HOST=localhost
DB_PORT=5432
DB_NAME=glit_db
DB_USER=glit_user
DB_PASSWORD=your_secure_password

# Database Connection Pool
DB_POOL_MIN=2
DB_POOL_MAX=10

# ============================================
# JWT CONFIGURATION (REQUIRED)
# ============================================
# CRITICAL: Generate new secrets for production!
# Use: node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
JWT_SECRET=generate_your_own_32_plus_character_secret
JWT_REFRESH_SECRET=generate_different_32_plus_character_secret
JWT_EXPIRES_IN=7d
JWT_REFRESH_EXPIRES_IN=30d

# ============================================
# SERVER CONFIGURATION (REQUIRED)
# ============================================
PORT=3001
NODE_ENV=development  # development | production | test
CORS_ORIGIN=http://localhost:3000

# For multiple origins (production)
# CORS_ORIGIN=https://app.glit.com,https://www.glit.com

# ============================================
# SECURITY & RATE LIMITING (RECOMMENDED)
# ============================================
# Rate Limiting
RATE_LIMIT_ENABLED=true
RATE_LIMIT_MAX_REQUESTS=100
RATE_LIMIT_WINDOW_MS=60000

# Session Security
SESSION_MAX_AGE=604800000  # 7 days in milliseconds
SESSION_MAX_CONCURRENT=5

# ============================================
# EMAIL CONFIGURATION (OPTIONAL - for production)
# ============================================
# SMTP Settings
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-specific-password
EMAIL_FROM=noreply@glit.com

# Email Service (alternative to SMTP)
# EMAIL_SERVICE=sendgrid
# SENDGRID_API_KEY=your-sendgrid-api-key

# ============================================
# STORAGE CONFIGURATION (OPTIONAL)
# ============================================
STORAGE_ENDPOINT=localhost
STORAGE_PORT=9000
STORAGE_ACCESS_KEY=minioadmin
STORAGE_SECRET_KEY=minioadmin
STORAGE_BUCKET=glit-content
STORAGE_USE_SSL=false

# ============================================
# LOGGING (OPTIONAL)
# ============================================
LOG_LEVEL=info  # debug | info | warn | error
ENABLE_QUERY_LOGGING=false  # Set true for debugging
LOG_FILE_PATH=./logs/backend.log

# ============================================
# REDIS CONFIGURATION (OPTIONAL - for production)
# ============================================
# Use Redis for distributed rate limiting
# REDIS_URL=redis://localhost:6379
# REDIS_PASSWORD=your-redis-password

# ============================================
# FEATURE FLAGS (OPTIONAL)
# ============================================
ENABLE_EMAIL_VERIFICATION=true
ENABLE_PASSWORD_RECOVERY=true
ENABLE_SESSION_MANAGEMENT=true
ENABLE_RATE_LIMITING=true

# ============================================
# MONITORING & ANALYTICS (OPTIONAL)
# ============================================
# SENTRY_DSN=https://your-sentry-dsn
# NEW_RELIC_LICENSE_KEY=your-new-relic-key
```

---

#### Frontend Environment Variables

**File:** `/home/isem/workspace/projects/glit/frontend/.env`

```bash
# ============================================
# BACKEND API CONFIGURATION (REQUIRED)
# ============================================
VITE_API_BASE_URL=http://localhost:3001/api

# Production example:
# VITE_API_BASE_URL=https://api.glit.com/api

# ============================================
# WEBSOCKET CONFIGURATION (OPTIONAL)
# ============================================
VITE_WEBSOCKET_URL=http://localhost:3002

# Production example:
# VITE_WEBSOCKET_URL=wss://ws.glit.com

# ============================================
# STORAGE CONFIGURATION (OPTIONAL)
# ============================================
VITE_STORAGE_URL=http://localhost:9000

# Production example:
# VITE_STORAGE_URL=https://storage.glit.com

# ============================================
# APPLICATION CONFIGURATION (REQUIRED)
# ============================================
VITE_APP_NAME=GLIT Platform
VITE_APP_VERSION=1.0.0
VITE_APP_ENV=development  # development | staging | production

# ============================================
# FEATURE FLAGS (OPTIONAL)
# ============================================
VITE_ENABLE_DEBUG_MODE=true
VITE_ENABLE_ANALYTICS=false
VITE_ENABLE_ACHIEVEMENTS=true
VITE_ENABLE_LEADERBOARDS=true
VITE_ENABLE_SOCIAL_FEATURES=true

# ============================================
# AUTHENTICATION (OPTIONAL)
# ============================================
VITE_SESSION_TIMEOUT_MINUTES=30
VITE_REMEMBER_ME_DAYS=30

# ============================================
# GAMIFICATION (OPTIONAL)
# ============================================
VITE_STARTING_ML_COINS=100
VITE_EXERCISE_BASE_REWARD=20
VITE_MODULE_COMPLETION_BONUS=50

# Power-up Pricing
VITE_HINT_COST=15
VITE_VISION_COST=25
VITE_RETRY_COST=40

# ============================================
# ANALYTICS (OPTIONAL - for production)
# ============================================
# VITE_GOOGLE_ANALYTICS_ID=G-XXXXXXXXXX
# VITE_SENTRY_DSN=https://your-sentry-dsn

# ============================================
# DEVELOPMENT PORTS (OPTIONAL)
# ============================================
VITE_SHELL_PORT=3000
VITE_STUDENT_PORT=3002
VITE_TEACHER_PORT=3003
VITE_ADMIN_PORT=3004
```

---

### 2.2 Configuration Changes

#### Database Configuration

**Connection Pool Settings:**

For production, adjust connection pool based on expected load:

```bash
# Small deployment (< 100 concurrent users)
DB_POOL_MIN=2
DB_POOL_MAX=10

# Medium deployment (100-500 concurrent users)
DB_POOL_MIN=5
DB_POOL_MAX=20

# Large deployment (500+ concurrent users)
DB_POOL_MIN=10
DB_POOL_MAX=50
```

**PostgreSQL Configuration:**

Update `/etc/postgresql/*/main/postgresql.conf`:

```conf
# Connection Settings
max_connections = 100  # Adjust based on pool settings

# Memory Settings
shared_buffers = 256MB  # 25% of RAM
effective_cache_size = 1GB  # 50-75% of RAM

# Write Performance
wal_buffers = 16MB
checkpoint_completion_target = 0.9

# Query Performance
random_page_cost = 1.1  # For SSD
effective_io_concurrency = 200  # For SSD
```

---

#### JWT Configuration

**Token Expiration Strategy:**

```bash
# Development (longer expiration for convenience)
JWT_EXPIRES_IN=7d
JWT_REFRESH_EXPIRES_IN=30d

# Production (shorter for security)
JWT_EXPIRES_IN=1h  # 1 hour access token
JWT_REFRESH_EXPIRES_IN=7d  # 7 day refresh token
```

**Secret Rotation (Production):**

```bash
# Generate new secrets periodically (every 90 days recommended)

# Generate new JWT_SECRET
NEW_JWT_SECRET=$(node -e "console.log(require('crypto').randomBytes(32).toString('hex'))")

# Update .env with new secret
# Keep old secret for 24 hours to allow existing tokens to remain valid

# After 24 hours, remove old secret
```

---

#### CORS Configuration

**Development:**
```bash
CORS_ORIGIN=http://localhost:3000
```

**Production (Single Domain):**
```bash
CORS_ORIGIN=https://app.glit.com
```

**Production (Multiple Domains):**
```bash
CORS_ORIGIN=https://app.glit.com,https://www.glit.com,https://admin.glit.com
```

---

#### Rate Limiting Configuration

**Development (Relaxed):**
```bash
RATE_LIMIT_ENABLED=false
# Or lenient limits
RATE_LIMIT_MAX_REQUESTS=1000
RATE_LIMIT_WINDOW_MS=60000
```

**Production (Strict):**
```bash
RATE_LIMIT_ENABLED=true

# Authentication endpoints: 5 requests per 15 minutes
AUTH_RATE_LIMIT_MAX=5
AUTH_RATE_LIMIT_WINDOW=900000

# Password reset: 1 request per hour
PASSWORD_RESET_RATE_LIMIT_MAX=1
PASSWORD_RESET_RATE_LIMIT_WINDOW=3600000

# General API: 100 requests per 15 minutes
API_RATE_LIMIT_MAX=100
API_RATE_LIMIT_WINDOW=900000
```

---

### 2.3 Feature Flags

Feature flags allow enabling/disabling features without code deployment.

**Backend Feature Flags:**

```bash
# Enable/disable email verification
ENABLE_EMAIL_VERIFICATION=true

# Enable/disable password recovery
ENABLE_PASSWORD_RECOVERY=true

# Enable/disable session management
ENABLE_SESSION_MANAGEMENT=true

# Enable/disable rate limiting
ENABLE_RATE_LIMITING=true

# Enable/disable security event logging
ENABLE_SECURITY_LOGGING=true
```

**Frontend Feature Flags:**

```bash
# Enable debug mode (logs, error messages)
VITE_ENABLE_DEBUG_MODE=true

# Enable analytics tracking
VITE_ENABLE_ANALYTICS=false

# Enable gamification features
VITE_ENABLE_ACHIEVEMENTS=true
VITE_ENABLE_LEADERBOARDS=true
VITE_ENABLE_SOCIAL_FEATURES=true

# Enable experimental features
VITE_ENABLE_AI_HINTS=false
VITE_ENABLE_VOICE_INPUT=false
```

**Usage in Code:**

```typescript
// Backend
if (process.env.ENABLE_EMAIL_VERIFICATION === 'true') {
  await emailVerificationService.sendVerificationEmail(userId, email);
}

// Frontend
if (import.meta.env.VITE_ENABLE_DEBUG_MODE === 'true') {
  console.log('Debug info:', data);
}
```

---

## 3. Post-Deployment Validation

### 3.1 Smoke Tests

Smoke tests verify critical functionality works after deployment.

#### Backend Smoke Tests

**Test 1: Health Check**

```bash
# Server health
curl -f http://localhost:3001/api/health
# Expected: {"status":"ok","timestamp":"..."}

# Database health
curl -f http://localhost:3001/api/health/db
# Expected: {"status":"ok","database":"connected"}
```

**Status:** [ ] PASS / [ ] FAIL

---

**Test 2: User Registration**

```bash
TEST_EMAIL="smoke_test_$(date +%s)@test.com"

curl -X POST http://localhost:3001/api/auth/register \
  -H "Content-Type: application/json" \
  -d "{
    \"email\": \"$TEST_EMAIL\",
    \"password\": \"SmokeTest123!\",
    \"firstName\": \"Smoke\",
    \"lastName\": \"Test\"
  }" \
  -w "\nHTTP Status: %{http_code}\n"
```

**Expected:**
- HTTP 200 or 201
- Response contains: `"success": true`
- Response contains: `"token"`

**Status:** [ ] PASS / [ ] FAIL

---

**Test 3: User Login**

```bash
curl -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d "{
    \"email\": \"$TEST_EMAIL\",
    \"password\": \"SmokeTest123!\"
  }" \
  -w "\nHTTP Status: %{http_code}\n"
```

**Expected:**
- HTTP 200
- Response contains: `"token"`
- Response contains: `"refreshToken"`

**Status:** [ ] PASS / [ ] FAIL

---

**Test 4: Password Reset Flow**

```bash
# Request password reset
curl -X POST http://localhost:3001/api/auth/forgot-password \
  -H "Content-Type: application/json" \
  -d "{\"email\": \"$TEST_EMAIL\"}" \
  -w "\nHTTP Status: %{http_code}\n"
```

**Expected:**
- HTTP 200
- Response contains: `"success": true`
- Console shows mock email (development)

**Status:** [ ] PASS / [ ] FAIL

---

**Test 5: Get Sessions**

```bash
# Login and get token
TOKEN=$(curl -s -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"$TEST_EMAIL\",\"password\":\"SmokeTest123!\"}" \
  | jq -r '.data.token')

# Get sessions
curl -X GET http://localhost:3001/api/auth/sessions \
  -H "Authorization: Bearer $TOKEN" \
  -w "\nHTTP Status: %{http_code}\n"
```

**Expected:**
- HTTP 200
- Response contains: `"sessions"` array
- At least one session listed

**Status:** [ ] PASS / [ ] FAIL

---

#### Frontend Smoke Tests

**Test 1: Application Loads**

```bash
# Check frontend accessible
curl -f http://localhost:3000
echo "Status: $?"
```

**Expected:**
- Exit code 0
- HTML content returned

**Manual Check:**
- [ ] Open http://localhost:3000 in browser
- [ ] Page loads without errors
- [ ] No console errors
- [ ] No 404s in Network tab

**Status:** [ ] PASS / [ ] FAIL

---

**Test 2: Login Page Functional**

**Manual Steps:**
1. Navigate to login page
2. Enter credentials
3. Click login button
4. Verify redirect to dashboard

**Checklist:**
- [ ] Login form visible
- [ ] Email field accepts input
- [ ] Password field accepts input
- [ ] Login button clickable
- [ ] Successful login redirects
- [ ] JWT token stored in localStorage

**Status:** [ ] PASS / [ ] FAIL

---

**Test 3: Session Management UI**

**Manual Steps:**
1. Login to application
2. Navigate to profile/settings
3. Find "Active Sessions" section
4. Verify current session listed

**Checklist:**
- [ ] Sessions page accessible
- [ ] Current session shown
- [ ] Device info displayed
- [ ] "Logout" buttons functional

**Status:** [ ] PASS / [ ] FAIL

---

**Test 4: Password Reset UI**

**Manual Steps:**
1. Navigate to login page
2. Click "Forgot Password" link
3. Enter email address
4. Submit form
5. Verify success message

**Checklist:**
- [ ] "Forgot Password" link visible
- [ ] Reset form accessible
- [ ] Can enter email
- [ ] Form submits successfully
- [ ] Success message shown

**Status:** [ ] PASS / [ ] FAIL

---

### 3.2 Health Checks

#### Application Health Endpoints

**Backend Health:**

```bash
# Basic health check
curl http://localhost:3001/api/health

# Expected response:
{
  "status": "ok",
  "timestamp": "2025-10-21T12:00:00.000Z",
  "uptime": 3600.5,
  "environment": "development"
}
```

**Database Health:**

```bash
# Database connectivity check
curl http://localhost:3001/api/health/db

# Expected response:
{
  "status": "ok",
  "database": "connected",
  "latency": 5,
  "pool": {
    "total": 10,
    "idle": 8,
    "waiting": 0
  }
}
```

**Detailed Health Check:**

```bash
# Comprehensive health status
curl http://localhost:3001/api/health/detailed

# Expected response:
{
  "status": "ok",
  "checks": {
    "database": "ok",
    "redis": "ok",
    "storage": "ok"
  },
  "version": "1.0.0",
  "uptime": 3600.5,
  "memory": {
    "used": 150,
    "total": 512,
    "percentage": 29
  }
}
```

---

#### Database Health Checks

**Connection Test:**

```sql
-- Quick connection test
SELECT 1 AS connection_test;
-- Expected: 1
```

**Table Count:**

```sql
-- Verify new tables exist
SELECT COUNT(*) as new_tables
FROM information_schema.tables
WHERE table_schema = 'auth_management'
  AND table_name IN (
    'password_reset_tokens',
    'email_verification_tokens',
    'security_events'
  );
-- Expected: 3
```

**Active Connections:**

```sql
-- Check active database connections
SELECT
    count(*) as total_connections,
    state,
    query
FROM pg_stat_activity
WHERE datname = 'glit_db'
GROUP BY state, query;
```

**Expected:**
- Total connections < max_connections
- Mostly idle connections
- No long-running queries stuck

---

#### Service Health Checks

**Authentication Service:**

```bash
# Test auth service responding
curl -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"wrong"}' \
  -s -o /dev/null -w "HTTP %{http_code}\n"

# Expected: HTTP 401 (service working, credentials wrong)
```

**Password Recovery Service:**

```bash
# Test password recovery service
curl -X POST http://localhost:3001/api/auth/forgot-password \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com"}' \
  -s -o /dev/null -w "HTTP %{http_code}\n"

# Expected: HTTP 200
```

**Session Management Service:**

```bash
# Test sessions endpoint (requires auth)
curl -X GET http://localhost:3001/api/auth/sessions \
  -H "Authorization: Bearer invalid-token" \
  -s -o /dev/null -w "HTTP %{http_code}\n"

# Expected: HTTP 401 (endpoint exists, token invalid)
```

---

### 3.3 Monitoring Checklist

#### Application Monitoring

**Metrics to Monitor:**

| Metric | Tool | Threshold | Alert |
|--------|------|-----------|-------|
| Response Time | APM | < 500ms | > 1s |
| Error Rate | Logs | < 1% | > 5% |
| CPU Usage | Server | < 70% | > 85% |
| Memory Usage | Server | < 80% | > 90% |
| Database Connections | PostgreSQL | < 80% of max | > 90% |
| Request Rate | Load Balancer | Baseline ± 50% | ± 100% |

**Setup Monitoring:**

```bash
# Install monitoring agent (example: New Relic)
npm install newrelic --save

# Or use PM2 monitoring
pm2 install pm2-server-monit

# View metrics
pm2 monit
```

---

#### Log Monitoring

**Backend Logs:**

```bash
# Real-time log monitoring
tail -f /var/log/glit/backend.log

# Or with PM2
pm2 logs glit-backend

# Search for errors
tail -1000 /var/log/glit/backend.log | grep -i error

# Count errors in last hour
grep -c ERROR /var/log/glit/backend.log
```

**Log Levels:**

```bash
# Filter by log level
tail -f backend.log | grep "ERROR"   # Errors only
tail -f backend.log | grep "WARN"    # Warnings only
tail -f backend.log | grep "INFO"    # Info only
```

**Critical Events to Monitor:**

- Authentication failures
- Database connection errors
- Rate limit triggers
- Security events (suspicious activity)
- Unhandled exceptions

---

#### Database Monitoring

**Query Performance:**

```sql
-- Slow queries (> 1 second)
SELECT
    query,
    calls,
    total_time,
    mean_time,
    max_time
FROM pg_stat_statements
WHERE mean_time > 1000
ORDER BY mean_time DESC
LIMIT 10;
```

**Connection Pool:**

```sql
-- Current connection stats
SELECT
    count(*) FILTER (WHERE state = 'active') as active,
    count(*) FILTER (WHERE state = 'idle') as idle,
    count(*) FILTER (WHERE state = 'idle in transaction') as idle_in_transaction,
    count(*) as total
FROM pg_stat_activity
WHERE datname = 'glit_db';
```

**Table Sizes:**

```sql
-- Monitor growth of new tables
SELECT
    schemaname,
    tablename,
    pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS size
FROM pg_tables
WHERE schemaname = 'auth_management'
ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC;
```

---

#### Security Monitoring

**Failed Login Attempts:**

```sql
-- Failed logins in last 24 hours
SELECT
    email,
    COUNT(*) as failed_attempts,
    MAX(created_at) as last_attempt
FROM auth_management.auth_attempts
WHERE success = false
    AND created_at > NOW() - INTERVAL '24 hours'
GROUP BY email
HAVING COUNT(*) > 3
ORDER BY failed_attempts DESC;
```

**Security Events:**

```sql
-- Recent security events
SELECT
    event_type,
    severity,
    COUNT(*) as count,
    MAX(created_at) as last_occurrence
FROM auth_management.security_events
WHERE created_at > NOW() - INTERVAL '24 hours'
GROUP BY event_type, severity
ORDER BY severity DESC, count DESC;
```

**Active Sessions:**

```sql
-- Current active sessions count
SELECT COUNT(*) as active_sessions
FROM auth_management.user_sessions
WHERE revoked_at IS NULL
    AND expires_at > NOW();
```

---

## 4. Troubleshooting

### 4.1 Common Issues and Solutions

#### Issue 1: Migration Failed - Permission Denied

**Error:**
```
ERROR: permission denied for schema auth_management
```

**Diagnosis:**
```sql
-- Check user permissions
SELECT grantee, privilege_type
FROM information_schema.schema_privileges
WHERE schema_name = 'auth_management'
  AND grantee = 'glit_user';
```

**Solution:**
```sql
-- Grant necessary permissions
GRANT USAGE ON SCHEMA auth_management TO glit_user;
GRANT CREATE ON SCHEMA auth_management TO glit_user;
GRANT ALL ON ALL TABLES IN SCHEMA auth_management TO glit_user;

-- Retry migration
\i /path/to/001_auth_advanced_tables.sql
```

**Prevention:**
- Ensure database user has proper permissions before migration
- Use superuser for initial schema creation if needed

---

#### Issue 2: Backend Won't Start - Module Not Found

**Error:**
```
Error: Cannot find module './modules/auth/password-recovery.service'
```

**Diagnosis:**
```bash
# Check if file exists
ls -l /home/isem/workspace/projects/glit/backend/src/modules/auth/password-recovery.service.ts

# Check TypeScript compilation
npm run build 2>&1 | grep -i error
```

**Solution:**
```bash
# Clean and rebuild
rm -rf dist/
rm -rf node_modules/
npm install
npm run build

# If still failing, check for syntax errors
npx tsc --noEmit
```

**Prevention:**
- Always run `npm run build` before deployment
- Verify all new files are included in version control

---

#### Issue 3: CORS Errors on Frontend

**Error:**
```
Access to XMLHttpRequest at 'http://localhost:3001/api/auth/login'
from origin 'http://localhost:3000' has been blocked by CORS policy
```

**Diagnosis:**
```bash
# Check CORS configuration
cat /home/isem/workspace/projects/glit/backend/.env | grep CORS_ORIGIN
```

**Solution:**
```bash
# Update backend .env
echo "CORS_ORIGIN=http://localhost:3000" >> .env

# For multiple origins
echo "CORS_ORIGIN=http://localhost:3000,http://localhost:5173" >> .env

# Restart backend
pkill -f "node.*backend"
npm run dev
```

**Verification:**
```bash
# Test CORS headers
curl -I -X OPTIONS http://localhost:3001/api/auth/login \
  -H "Origin: http://localhost:3000" \
  -H "Access-Control-Request-Method: POST"

# Should see:
# Access-Control-Allow-Origin: http://localhost:3000
```

**Prevention:**
- Configure CORS_ORIGIN before first backend start
- Document required origins for each environment

---

#### Issue 4: Rate Limiting Too Aggressive

**Error:**
```
{
  "error": {
    "code": "RATE_LIMIT_EXCEEDED",
    "message": "Too many requests"
  }
}
```

**Diagnosis:**
```bash
# Check rate limit configuration
grep -E "RATE_LIMIT|authRateLimiter" backend/src/middleware/rate-limit.middleware.ts
```

**Solution (Development):**
```bash
# Temporarily disable rate limiting
echo "RATE_LIMIT_ENABLED=false" >> .env

# Or increase limits
# In rate-limit.middleware.ts, adjust:
export const authRateLimiter = createRateLimiter({
  max: 100,  // Increase from 5
  windowMs: 60000  // Shorten window
});

# Restart backend
```

**Solution (Production):**
```bash
# Whitelist specific IPs (if needed)
# Add to rate-limit middleware:

const whitelist = ['192.168.1.100', '10.0.0.1'];

if (whitelist.includes(req.ip)) {
  return next();
}
```

**Prevention:**
- Use lenient rate limits in development
- Gradually tighten limits based on usage patterns in production

---

#### Issue 5: JWT Token Expired Immediately

**Error:**
```
{
  "error": {
    "code": "TOKEN_EXPIRED",
    "message": "Token has expired"
  }
}
```

**Diagnosis:**
```bash
# Check JWT expiration configuration
cat backend/.env | grep JWT_EXPIRES_IN

# Decode a token to check expiration
# Use jwt.io or:
echo "TOKEN_HERE" | cut -d'.' -f2 | base64 -d | jq
```

**Solution:**
```bash
# Update .env with appropriate expiration
echo "JWT_EXPIRES_IN=7d" >> backend/.env
echo "JWT_REFRESH_EXPIRES_IN=30d" >> backend/.env

# Restart backend
npm run dev
```

**Verification:**
```bash
# Login and check token expiration
TOKEN=$(curl -s -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"test"}' \
  | jq -r '.data.token')

# Decode token (requires jq and base64)
echo $TOKEN | cut -d'.' -f2 | base64 -d | jq '.exp'

# Should be timestamp ~7 days in future
```

**Prevention:**
- Set appropriate token lifetimes during initial setup
- Document token expiration policy

---

#### Issue 6: Email Verification Not Sending

**Error:**
No email received after registration (even in development logs)

**Diagnosis:**
```bash
# Check if email service is called
tail -f backend.log | grep -i "email\|verification"

# Check database for token
psql -U glit_user -d glit_db -c "
  SELECT email, created_at, expires_at
  FROM auth_management.email_verification_tokens
  WHERE created_at > NOW() - INTERVAL '1 hour'
  ORDER BY created_at DESC
  LIMIT 5;
"
```

**Solution:**
```bash
# Verify feature flag enabled
cat backend/.env | grep ENABLE_EMAIL_VERIFICATION
# Should output: ENABLE_EMAIL_VERIFICATION=true

# If missing, add it
echo "ENABLE_EMAIL_VERIFICATION=true" >> backend/.env

# Check code is calling email service
grep -n "sendVerificationEmail" backend/src/modules/auth/auth.controller.ts

# Restart backend
npm run dev
```

**Development Note:**
- In development, emails are logged to console (not actually sent)
- Look for mock email output in backend logs

**Prevention:**
- Verify email service integration during initial deployment
- Add tests for email verification flow

---

#### Issue 7: Database Connection Pool Exhausted

**Error:**
```
Error: Connection pool exhausted
PoolConnectionTimeoutError: Timeout acquiring a connection
```

**Diagnosis:**
```sql
-- Check current connections
SELECT
    count(*) as total,
    state,
    wait_event_type
FROM pg_stat_activity
WHERE datname = 'glit_db'
GROUP BY state, wait_event_type
ORDER BY total DESC;
```

**Solution:**
```bash
# Increase pool size in backend .env
echo "DB_POOL_MAX=20" >> backend/.env  # Increase from 10

# Or in database configuration
# /etc/postgresql/*/main/postgresql.conf
# max_connections = 200

# Restart PostgreSQL (if changed max_connections)
sudo systemctl restart postgresql

# Restart backend
npm run dev
```

**Long-term Solution:**
```typescript
// Implement connection release in all queries
try {
  const client = await pool.connect();
  try {
    const result = await client.query('SELECT * FROM users');
    return result.rows;
  } finally {
    client.release();  // Always release connection
  }
} catch (error) {
  console.error('Database error:', error);
  throw error;
}
```

**Prevention:**
- Always release database connections in finally blocks
- Monitor connection pool usage
- Set appropriate pool limits based on load

---

### 4.2 Error Message Reference

#### HTTP Status Codes

| Status | Code | Meaning | Action Required |
|--------|------|---------|-----------------|
| 200 | OK | Success | None - request successful |
| 201 | CREATED | Resource created | None - creation successful |
| 400 | BAD_REQUEST | Invalid input | Check request body/parameters |
| 401 | UNAUTHORIZED | Authentication failed | Check credentials/token |
| 403 | FORBIDDEN | Access denied | Check permissions/account status |
| 404 | NOT_FOUND | Resource not found | Verify resource exists |
| 409 | CONFLICT | Resource conflict | Use different identifier |
| 429 | RATE_LIMIT_EXCEEDED | Too many requests | Wait and retry |
| 500 | INTERNAL_SERVER_ERROR | Server error | Check logs, contact support |
| 503 | SERVICE_UNAVAILABLE | Service down | Wait for service recovery |

---

#### Application Error Codes

| Error Code | Cause | Solution |
|------------|-------|----------|
| `VALIDATION_ERROR` | Invalid input data | Verify request format, check required fields |
| `INVALID_CREDENTIALS` | Wrong email/password | Check credentials, verify account exists |
| `UNAUTHORIZED` | Missing/invalid token | Include valid JWT in Authorization header |
| `TOKEN_EXPIRED` | Expired JWT | Use refresh token to get new access token |
| `FORBIDDEN` | Insufficient permissions | Check user role has required permission |
| `ACCOUNT_INACTIVE` | Account disabled | Admin must activate account |
| `ACCOUNT_SUSPENDED` | Account suspended | Contact support for details |
| `EMAIL_ALREADY_EXISTS` | Duplicate email | Use different email or login instead |
| `INVALID_TOKEN` | Invalid reset/verification token | Request new token |
| `TOKEN_EXPIRED` | Token past expiration | Request new token |
| `RATE_LIMIT_EXCEEDED` | Too many requests | Wait for rate limit reset, check retryAfter |
| `DATABASE_ERROR` | Database operation failed | Check database connection, contact DBA |
| `INTERNAL_SERVER_ERROR` | Unexpected server error | Check server logs, report to developers |

---

#### Database Error Codes

| PostgreSQL Error | Code | Meaning | Solution |
|------------------|------|---------|----------|
| `relation does not exist` | 42P01 | Table not found | Run migration |
| `permission denied` | 42501 | Access denied | Grant permissions |
| `duplicate key value` | 23505 | Unique constraint violation | Use different value |
| `foreign key violation` | 23503 | Referenced record missing | Create parent record first |
| `connection refused` | 08006 | Can't connect | Check PostgreSQL running |
| `authentication failed` | 28P01 | Wrong password | Check credentials |
| `too many connections` | 53300 | Connection limit reached | Increase max_connections |

---

### 4.3 Support Contacts

#### Internal Support

| Team | Responsibility | Contact | Response Time |
|------|----------------|---------|---------------|
| Backend Team | API, Services, Auth | backend@company.com | < 1 hour |
| Frontend Team | UI, Client-side | frontend@company.com | < 2 hours |
| Database Team | Schema, Performance | dba@company.com | < 30 min (critical) |
| DevOps Team | Deployment, Infrastructure | devops@company.com | < 30 min (critical) |
| Security Team | Security events, Breaches | security@company.com | Immediate (critical) |

---

#### Escalation Procedure

**Level 1: Self-Service (0-15 minutes)**
- Check this documentation
- Review logs
- Consult error message reference
- Search internal wiki

**Level 2: Team Support (15-60 minutes)**
- Contact component team via email/Slack
- Provide error messages, logs
- Share steps to reproduce

**Level 3: Lead Escalation (1-4 hours)**
- Escalate to team lead if no resolution
- Schedule quick sync call
- Involve multiple teams if needed

**Level 4: Emergency Response (Critical Issues)**
- Page on-call engineer
- Contact CTO/VP Engineering
- Initiate incident response protocol

---

#### Incident Report Template

```markdown
# Incident Report

**Date:** 2025-10-21
**Time:** 14:30 UTC
**Severity:** High / Medium / Low
**Status:** Investigating / Resolved / Monitoring

## Summary
Brief description of the issue

## Impact
- Users affected: 150
- Services impacted: Authentication
- Revenue impact: None

## Timeline
- 14:30 - Issue detected
- 14:35 - Team notified
- 14:45 - Root cause identified
- 15:00 - Fix deployed
- 15:30 - Monitoring resumed

## Root Cause
Detailed explanation of what went wrong

## Resolution
What was done to fix it

## Prevention
How to prevent recurrence

## Action Items
- [ ] Update documentation
- [ ] Add monitoring
- [ ] Implement safeguards
```

---

#### Useful Resources

**Documentation:**
- [Integration Testing Guide](./INTEGRATION_TESTING.md)
- [Auth Refactor Summary](./AUTH_REFACTOR_SUMMARY.md)
- [Backend API Reference](./01-architecture/backend-api-reference.md)
- [Database Schema](./06-database/schema-overview.md)
- [Environment Variables](./02-setup/environment-variables.md)

**External Resources:**
- PostgreSQL Documentation: https://www.postgresql.org/docs/
- Node.js Best Practices: https://github.com/goldbergyoni/nodebestpractices
- JWT Best Practices: https://tools.ietf.org/html/rfc8725
- Security Headers: https://securityheaders.com/

**Monitoring Tools:**
- Application: PM2, New Relic, DataDog
- Database: pgAdmin, pg_stat_statements
- Logs: Elasticsearch, Splunk, CloudWatch
- Errors: Sentry, Rollbar

---

## Deployment Summary Checklist

### Pre-Deployment
- [ ] Database backup created
- [ ] All tests passing
- [ ] Environment variables configured
- [ ] Team notified of deployment

### Deployment Execution
- [ ] Database migration completed
- [ ] Backend deployed successfully
- [ ] Frontend deployed successfully
- [ ] All deployments in correct order

### Post-Deployment
- [ ] All smoke tests passed
- [ ] Health checks green
- [ ] Monitoring active
- [ ] No critical errors in logs
- [ ] Rollback plan ready

### Communication
- [ ] Team notified of completion
- [ ] Users informed (if needed)
- [ ] Documentation updated
- [ ] Deployment logged

---

**Document Status:** Production Ready
**Last Updated:** 2025-10-21
**Next Review:** After First Production Deployment
**Maintained By:** DevOps Team
