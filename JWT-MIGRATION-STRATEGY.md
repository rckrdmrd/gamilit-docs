# JWT Migration Strategy: GLIT → GAMILIT

## Overview

This document outlines the safe migration strategy for updating JWT configuration values from `glit-platform`/`glit-users` to `gamilit-platform`/`gamilit-users` without invalidating existing user tokens.

## Current Status

**Location:** `/home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend/src/config/jwt.ts`

**Current Values:**
- `issuer: 'glit-platform'` ⚠️ Needs migration
- `audience: 'glit-users'` ⚠️ Needs migration

## Problem Statement

Changing the `issuer` and `audience` values in JWT configuration will **immediately invalidate ALL existing JWT tokens** in production. This means:

- All logged-in users will be forcefully logged out
- Active sessions will be terminated
- Users will need to re-authenticate
- Poor user experience and potential support tickets

## Migration Strategies

### Option 1: Dual Token Validation (RECOMMENDED)

Support both old and new issuer/audience values during a transition period.

**Implementation Steps:**

1. **Phase 1: Dual Acceptance (Week 1-2)**
   ```typescript
   // In jwt validation middleware
   export const validateJWT = async (token: string) => {
     try {
       // Try with new values first
       return jwt.verify(token, secret, {
         issuer: 'gamilit-platform',
         audience: 'gamilit-users'
       });
     } catch (error) {
       // Fallback to old values
       return jwt.verify(token, secret, {
         issuer: 'glit-platform',
         audience: 'glit-users'
       });
     }
   };
   ```

2. **Phase 2: New Token Generation**
   - Update `jwtConfig` to use new values
   - New logins receive tokens with `gamilit-platform`/`gamilit-users`
   - Old tokens still valid and accepted

3. **Phase 3: Monitor & Wait**
   - Monitor token usage analytics
   - Wait for most users to naturally refresh their tokens
   - Typical JWT expiration: 24-48 hours

4. **Phase 4: Remove Legacy Support**
   - After 2-4 weeks (2x max token lifetime)
   - Remove fallback validation
   - All active tokens now use new values

**Pros:**
- Zero downtime
- No forced logouts
- Gradual migration
- Reversible

**Cons:**
- Requires code changes in validation logic
- Temporary complexity in codebase
- Needs monitoring

### Option 2: Scheduled Maintenance Window

Perform the migration during a scheduled maintenance window with user notification.

**Implementation Steps:**

1. **Pre-Migration (1 week before)**
   - Notify users via email/platform notification
   - Announce scheduled maintenance window
   - Recommend users save their work

2. **Migration Day**
   - Enable maintenance mode
   - Update JWT configuration values
   - Clear all active sessions in database
   - Deploy updated configuration
   - Disable maintenance mode

3. **Post-Migration**
   - Monitor login success rates
   - Provide user support for re-authentication issues

**Pros:**
- Simple implementation
- Clean cutover
- No dual validation code

**Cons:**
- Forces all users to re-authenticate
- Requires maintenance window
- Negative user experience
- Not suitable for 24/7 platforms

### Option 3: Ignore issuer/audience Validation

Remove strict validation of issuer/audience claims (NOT RECOMMENDED for production).

**Pros:**
- Can change values anytime
- No migration needed

**Cons:**
- Reduces JWT security
- Violates JWT best practices
- Not recommended for production systems

## Recommended Implementation: Option 1

### Detailed Implementation Plan

#### Step 1: Create Migration Middleware

Create a new file: `src/middleware/jwt-migration.middleware.ts`

```typescript
import jwt from 'jsonwebtoken';
import { envConfig } from '../config/env';

interface JWTValidationOptions {
  issuer: string;
  audience: string;
}

const NEW_CONFIG: JWTValidationOptions = {
  issuer: 'gamilit-platform',
  audience: 'gamilit-users'
};

const LEGACY_CONFIG: JWTValidationOptions = {
  issuer: 'glit-platform',
  audience: 'glit-users'
};

export const verifyTokenWithMigration = (token: string): any => {
  // Try new config first
  try {
    return jwt.verify(token, envConfig.jwt.secret, {
      issuer: NEW_CONFIG.issuer,
      audience: NEW_CONFIG.audience
    });
  } catch (newConfigError) {
    // Fallback to legacy config
    try {
      const decoded = jwt.verify(token, envConfig.jwt.secret, {
        issuer: LEGACY_CONFIG.issuer,
        audience: LEGACY_CONFIG.audience
      });

      // Log for monitoring
      console.log('[JWT Migration] Legacy token used:', {
        userId: decoded.sub,
        expiresAt: new Date(decoded.exp * 1000)
      });

      return decoded;
    } catch (legacyConfigError) {
      // Both failed, throw the new config error
      throw newConfigError;
    }
  }
};
```

#### Step 2: Update Authentication Middleware

Update: `src/middleware/auth.middleware.ts`

```typescript
import { verifyTokenWithMigration } from './jwt-migration.middleware';

// Replace existing jwt.verify() calls with:
const decoded = verifyTokenWithMigration(token);
```

#### Step 3: Update JWT Configuration for New Tokens

Update: `src/config/jwt.ts`

```typescript
export const jwtConfig = {
  secret: envConfig.jwt.secret,
  expiresIn: envConfig.jwt.expiresIn,
  refreshExpiresIn: envConfig.jwt.refreshExpiresIn,
  issuer: 'gamilit-platform',  // Updated
  audience: 'gamilit-users',    // Updated
};
```

#### Step 4: Deploy and Monitor

- Deploy to production
- Monitor logs for legacy token usage
- Track percentage of new vs old tokens
- Collect metrics for 2-4 weeks

#### Step 5: Remove Legacy Support

After monitoring period (when <5% tokens are legacy):

```typescript
// Revert to simple verification
export const verifyToken = (token: string): any => {
  return jwt.verify(token, envConfig.jwt.secret, {
    issuer: 'gamilit-platform',
    audience: 'gamilit-users'
  });
};
```

## Monitoring Queries

Track migration progress with database queries:

```sql
-- Track token refresh rates
SELECT
  DATE(created_at) as date,
  COUNT(*) as new_tokens
FROM auth.sessions
WHERE created_at > NOW() - INTERVAL '7 days'
GROUP BY DATE(created_at)
ORDER BY date;

-- Track active sessions
SELECT COUNT(*) as active_sessions
FROM auth.sessions
WHERE expires_at > NOW();
```

## Rollback Plan

If issues arise during migration:

1. Revert `jwtConfig` values back to `glit-platform`/`glit-users`
2. Keep dual validation middleware active
3. Investigate issues
4. Re-attempt migration after fixes

## Testing Checklist

Before production deployment:

- [ ] Test new token generation with updated config
- [ ] Test legacy token validation works
- [ ] Test new token validation works
- [ ] Test invalid token rejection
- [ ] Test expired token rejection
- [ ] Load test with mixed old/new tokens
- [ ] Verify all authentication endpoints
- [ ] Verify refresh token flow
- [ ] Test logout functionality
- [ ] Monitor logs for errors

## Timeline

**Recommended Timeline:**

- **Week 0:** Planning and code review (this document)
- **Week 1:** Implement dual validation middleware
- **Week 2:** Deploy to staging environment
- **Week 3:** Deploy to production, begin monitoring
- **Week 4-6:** Monitor legacy token usage
- **Week 7:** Remove legacy support if <5% usage
- **Week 8:** Final validation and documentation

## Security Considerations

- Maintain JWT secret security throughout migration
- Don't log full JWT tokens, only metadata
- Ensure both validation paths enforce same security checks
- Monitor for unusual authentication patterns
- Consider rate limiting during migration period

## Success Criteria

Migration is considered successful when:

- [ ] 95%+ of active tokens use new issuer/audience
- [ ] Zero authentication-related incidents
- [ ] No increase in support tickets
- [ ] Monitoring shows normal login patterns
- [ ] All automated tests pass
- [ ] Legacy validation code removed cleanly

---

**Document Status:** Draft
**Last Updated:** 2025-10-28
**Owner:** Backend Team
**Reviewers:** Security Team, DevOps Team
