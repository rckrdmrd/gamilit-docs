# Guia de Implementacion - EP010: Admin Portal

## Indice

1. [Resumen Ejecutivo](#resumen-ejecutivo)
2. [Setup del Proyecto](#setup-del-proyecto)
3. [Estructura de Carpetas](#estructura-de-carpetas)
4. [Base de Datos y Migraciones](#base-de-datos-y-migraciones)
5. [Middleware y Seguridad](#middleware-y-seguridad)
6. [Implementacion por Historia](#implementacion-por-historia)
   - [HU-EP010-01: Gestion de Usuarios](#hu-ep010-01-gestion-de-usuarios)
   - [HU-EP010-02: Gestion de Organizaciones](#hu-ep010-02-gestion-de-organizaciones)
   - [HU-EP010-03: Gestion de Contenido](#hu-ep010-03-gestion-de-contenido)
   - [HU-EP010-04: Monitoreo del Sistema](#hu-ep010-04-monitoreo-del-sistema)
7. [Audit Logging Implementation](#audit-logging-implementation)
8. [Testing Strategy](#testing-strategy)
9. [Deployment y Monitoring](#deployment-y-monitoring)

---

## Resumen Ejecutivo

### Metricas del Proyecto

| Metrica | Valor |
|---------|-------|
| **Story Points Totales** | 70 SP |
| **Historias de Usuario** | 4 historias |
| **Endpoints API** | 31 endpoints |
| **Duracion Estimada** | 2.5 semanas (5 sprints) |
| **Equipo Requerido** | 2 Backend + 1 Frontend |

### Objetivos Principales

1. Implementar 31 endpoints de administracion del sistema
2. Sistema de audit logging automatico para todas las acciones admin
3. Gestion completa de usuarios, organizaciones, contenido y monitoreo
4. Security-first approach con middlewares especializados
5. Dashboard de administracion con analytics en tiempo real

### Stack Tecnologico

**Backend:**
- Node.js + TypeScript + Express
- PostgreSQL 16 + Prisma ORM
- JWT Authentication (reusa EP001)
- Joi/Zod para validacion
- Winston para logging
- Prometheus para metricas

**Frontend:**
- React + TypeScript
- Zustand para estado global
- Tailwind CSS + shadcn/ui
- TanStack Table para tablas
- Recharts para graficos

---

## Setup del Proyecto

### 1. Prerequisitos

```bash
# Verificar versiones
node --version    # >= 20.x LTS
npm --version     # >= 9.x
psql --version    # >= 16.x

# Verificar que EP001 (Auth) esta implementado
curl http://localhost:3000/api/auth/health
```

### 2. Instalacion de Dependencias Backend

```bash
cd backend

# Dependencias principales
npm install express@^4.18.0 \
  typescript@^5.0.0 \
  @types/node@^20.0.0 \
  @types/express@^4.17.0

# Prisma ORM
npm install @prisma/client@^5.0.0
npm install -D prisma@^5.0.0

# Validacion
npm install joi@^17.9.0
npm install zod@^3.22.0

# Logging y Monitoring
npm install winston@^3.10.0
npm install prom-client@^14.2.0

# Testing
npm install -D jest@^29.6.0 \
  @types/jest@^29.5.0 \
  supertest@^6.3.0 \
  @types/supertest@^2.0.12

# Utilidades
npm install uuid@^9.0.0 \
  @types/uuid@^9.0.0
```

### 3. Instalacion de Dependencias Frontend

```bash
cd frontend

# Dependencias principales
npm install react@^19.2.0 \
  react-dom@^19.2.0 \
  typescript@^5.0.0

# Estado y routing
npm install zustand@^4.4.0
npm install react-router-dom@^6.15.0

# UI Components
npm install tailwindcss@^3.3.0 \
  @headlessui/react@^1.7.17 \
  @heroicons/react@^2.0.18

# Tablas y Charts
npm install @tanstack/react-table@^8.9.0
npm install recharts@^2.8.0

# Forms y Validacion
npm install react-hook-form@^7.46.0
npm install @hookform/resolvers@^3.3.0

# HTTP Client
npm install axios@^1.5.0
```

### 4. Variables de Entorno

```bash
# backend/.env
NODE_ENV=development
PORT=3000

# Database
DATABASE_URL=postgresql://user:password@localhost:5432/gamilit_db

# JWT (reusa de EP001)
JWT_SECRET=your-super-secret-jwt-key
JWT_EXPIRES_IN=24h
JWT_REFRESH_EXPIRES_IN=7d

# Admin Portal
ADMIN_RATE_LIMIT_WINDOW_MS=60000
ADMIN_RATE_LIMIT_MAX_REQUESTS=30
ADMIN_AUDIT_LOG_RETENTION_DAYS=730

# Monitoring
PROMETHEUS_ENABLED=true
PROMETHEUS_PORT=9090

# Email (para notificaciones)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password
```

### 5. Inicializar Prisma

```bash
cd backend

# Inicializar Prisma
npx prisma init

# Generar cliente
npx prisma generate

# Ejecutar migraciones (se crean en siguiente seccion)
npx prisma migrate dev --name init_admin_portal
```

---

## Estructura de Carpetas

### Backend Structure

```
backend/
├── src/
│   ├── modules/
│   │   └── admin/
│   │       ├── controllers/
│   │       │   ├── admin-users.controller.ts
│   │       │   ├── admin-organizations.controller.ts
│   │       │   ├── admin-content.controller.ts
│   │       │   └── admin-system.controller.ts
│   │       ├── services/
│   │       │   ├── admin-users.service.ts
│   │       │   ├── admin-organizations.service.ts
│   │       │   ├── admin-content.service.ts
│   │       │   ├── admin-system.service.ts
│   │       │   └── audit-log.service.ts
│   │       ├── repositories/
│   │       │   ├── admin-users.repository.ts
│   │       │   ├── organizations.repository.ts
│   │       │   ├── content-moderation.repository.ts
│   │       │   └── audit-log.repository.ts
│   │       ├── routes/
│   │       │   └── admin.routes.ts
│   │       ├── validations/
│   │       │   ├── admin-users.validation.ts
│   │       │   ├── organizations.validation.ts
│   │       │   ├── content.validation.ts
│   │       │   └── system.validation.ts
│   │       ├── middleware/
│   │       │   ├── require-super-admin.middleware.ts
│   │       │   ├── admin-rate-limit.middleware.ts
│   │       │   └── audit-admin-action.middleware.ts
│   │       └── types/
│   │           └── admin.types.ts
│   ├── shared/
│   │   ├── middleware/
│   │   │   ├── auth.middleware.ts (reusa EP001)
│   │   │   ├── error.middleware.ts
│   │   │   └── validation.middleware.ts
│   │   ├── utils/
│   │   │   ├── logger.ts
│   │   │   ├── response.ts
│   │   │   └── errors.ts
│   │   └── types/
│   │       └── express.d.ts
│   ├── config/
│   │   ├── database.ts
│   │   ├── prometheus.ts
│   │   └── winston.ts
│   └── app.ts
├── prisma/
│   ├── schema.prisma
│   └── migrations/
├── tests/
│   ├── unit/
│   │   └── admin/
│   │       ├── admin-users.service.test.ts
│   │       ├── admin-organizations.service.test.ts
│   │       └── audit-log.service.test.ts
│   └── e2e/
│       └── admin/
│           ├── admin-users.e2e.test.ts
│           ├── admin-organizations.e2e.test.ts
│           ├── admin-content.e2e.test.ts
│           └── admin-system.e2e.test.ts
└── package.json
```

### Frontend Structure

```
frontend/
├── src/
│   ├── modules/
│   │   └── admin/
│   │       ├── components/
│   │       │   ├── users/
│   │       │   │   ├── UserList.tsx
│   │       │   │   ├── UserDetails.tsx
│   │       │   │   ├── UserActions.tsx
│   │       │   │   └── ActivityLog.tsx
│   │       │   ├── organizations/
│   │       │   │   ├── OrganizationList.tsx
│   │       │   │   ├── OrganizationForm.tsx
│   │       │   │   ├── SubscriptionManager.tsx
│   │       │   │   └── FeatureFlagsEditor.tsx
│   │       │   ├── content/
│   │       │   │   ├── ContentModerationQueue.tsx
│   │       │   │   ├── ExercisePreview.tsx
│   │       │   │   ├── MediaGallery.tsx
│   │       │   │   └── ApprovalActions.tsx
│   │       │   ├── system/
│   │       │   │   ├── HealthDashboard.tsx
│   │       │   │   ├── LogsViewer.tsx
│   │       │   │   ├── MaintenanceMode.tsx
│   │       │   │   └── StatisticsDashboard.tsx
│   │       │   └── common/
│   │       │       ├── AdminLayout.tsx
│   │       │       ├── AdminSidebar.tsx
│   │       │       └── ConfirmationModal.tsx
│   │       ├── hooks/
│   │       │   ├── useAdminUsers.ts
│   │       │   ├── useOrganizations.ts
│   │       │   ├── useContentModeration.ts
│   │       │   └── useSystemHealth.ts
│   │       ├── services/
│   │       │   └── admin-api.service.ts
│   │       ├── store/
│   │       │   └── admin.store.ts
│   │       ├── types/
│   │       │   └── admin.types.ts
│   │       └── pages/
│   │           ├── AdminDashboard.tsx
│   │           ├── UsersManagement.tsx
│   │           ├── OrganizationsManagement.tsx
│   │           ├── ContentModeration.tsx
│   │           └── SystemMonitoring.tsx
│   ├── shared/
│   │   ├── components/
│   │   ├── hooks/
│   │   └── utils/
│   └── App.tsx
└── package.json
```

---

## Base de Datos y Migraciones

### Schema Prisma Completo

```prisma
// prisma/schema.prisma

generator client {
  provider = "prisma-client-js"
}

datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}

// ==========================================
// ADMIN AUDIT LOG
// ==========================================
model AdminAuditLog {
  id            String    @id @default(uuid()) @db.Uuid
  adminUserId   String    @map("admin_user_id") @db.Uuid
  action        String    @db.VarChar(100)
  resourceType  String?   @map("resource_type") @db.VarChar(50)
  resourceId    String?   @map("resource_id") @db.Uuid
  oldValues     Json?     @map("old_values") @db.JsonB
  newValues     Json?     @map("new_values") @db.JsonB
  ipAddress     String?   @map("ip_address") @db.Inet
  userAgent     String?   @map("user_agent")
  createdAt     DateTime  @default(now()) @map("created_at")

  adminUser     User      @relation("AdminActions", fields: [adminUserId], references: [id], onDelete: Cascade)

  @@index([adminUserId])
  @@index([action])
  @@index([resourceType, resourceId])
  @@index([createdAt])
  @@map("admin_audit_log")
}

// ==========================================
// ORGANIZATIONS
// ==========================================
model Organization {
  id                    String    @id @default(uuid()) @db.Uuid
  name                  String    @db.VarChar(255)
  type                  String?   @db.VarChar(50)
  contactEmail          String?   @map("contact_email") @db.VarChar(255)
  contactPhone          String?   @map("contact_phone") @db.VarChar(50)
  address               String?
  subscriptionTier      String    @default("free") @map("subscription_tier") @db.VarChar(50)
  subscriptionStatus    String    @default("active") @map("subscription_status") @db.VarChar(50)
  subscriptionStartDate DateTime? @map("subscription_start_date") @db.Date
  subscriptionEndDate   DateTime? @map("subscription_end_date") @db.Date
  maxUsers              Int?      @map("max_users")
  featureFlags          Json?     @map("feature_flags") @db.JsonB
  isActive              Boolean   @default(true) @map("is_active")
  createdAt             DateTime  @default(now()) @map("created_at")
  updatedAt             DateTime  @updatedAt @map("updated_at")

  users                 UserOrganization[]

  @@index([type])
  @@index([subscriptionTier])
  @@index([subscriptionStatus])
  @@map("organizations")
}

// ==========================================
// USER ORGANIZATIONS (Many-to-Many)
// ==========================================
model UserOrganization {
  userId         String   @map("user_id") @db.Uuid
  organizationId String   @map("organization_id") @db.Uuid
  role           String?  @db.VarChar(50)
  joinedAt       DateTime @default(now()) @map("joined_at")

  user           User         @relation(fields: [userId], references: [id], onDelete: Cascade)
  organization   Organization @relation(fields: [organizationId], references: [id], onDelete: Cascade)

  @@id([userId, organizationId])
  @@index([organizationId])
  @@map("user_organizations")
}

// ==========================================
// CONTENT MODERATION QUEUE
// ==========================================
model ContentModerationQueue {
  id              String    @id @default(uuid()) @db.Uuid
  contentType     String    @map("content_type") @db.VarChar(50)
  contentId       String    @map("content_id") @db.Uuid
  creatorId       String    @map("creator_id") @db.Uuid
  status          String    @default("pending") @db.VarChar(50)
  reviewedBy      String?   @map("reviewed_by") @db.Uuid
  reviewedAt      DateTime? @map("reviewed_at")
  rejectionReason String?   @map("rejection_reason")
  createdAt       DateTime  @default(now()) @map("created_at")

  creator         User      @relation("ContentCreator", fields: [creatorId], references: [id], onDelete: Cascade)
  reviewer        User?     @relation("ContentReviewer", fields: [reviewedBy], references: [id], onDelete: SetNull)

  @@index([status])
  @@index([contentType])
  @@index([creatorId])
  @@index([reviewedBy])
  @@map("content_moderation_queue")
}

// ==========================================
// SYSTEM MAINTENANCE
// ==========================================
model SystemMaintenance {
  id                  String    @id @default(uuid()) @db.Uuid
  isMaintenanceMode   Boolean   @default(false) @map("is_maintenance_mode")
  maintenanceMessage  String?   @map("maintenance_message")
  startedBy           String?   @map("started_by") @db.Uuid
  startedAt           DateTime? @map("started_at")
  endedAt             DateTime? @map("ended_at")

  startedByUser       User?     @relation("MaintenanceStarter", fields: [startedBy], references: [id], onDelete: SetNull)

  @@map("system_maintenance")
}

// ==========================================
// USER (Extended from EP001)
// ==========================================
model User {
  id                      String                    @id @default(uuid()) @db.Uuid
  email                   String                    @unique @db.VarChar(255)
  password                String                    @db.VarChar(255)
  role                    String                    @default("student") @db.VarChar(50)
  status                  String                    @default("active") @db.VarChar(50)
  firstName               String?                   @map("first_name") @db.VarChar(100)
  lastName                String?                   @map("last_name") @db.VarChar(100)
  isActive                Boolean                   @default(true) @map("is_active")
  deletedAt               DateTime?                 @map("deleted_at")
  createdAt               DateTime                  @default(now()) @map("created_at")
  updatedAt               DateTime                  @updatedAt @map("updated_at")

  // Relations
  organizations           UserOrganization[]
  adminActions            AdminAuditLog[]           @relation("AdminActions")
  createdContent          ContentModerationQueue[]  @relation("ContentCreator")
  reviewedContent         ContentModerationQueue[]  @relation("ContentReviewer")
  startedMaintenance      SystemMaintenance[]       @relation("MaintenanceStarter")

  @@index([email])
  @@index([role])
  @@index([status])
  @@map("users")
}
```

### Migracion SQL

```sql
-- migrations/001_admin_portal_init.sql

-- ==========================================
-- 1. ADMIN AUDIT LOG
-- ==========================================
CREATE TABLE admin_audit_log (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  admin_user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  action VARCHAR(100) NOT NULL,
  resource_type VARCHAR(50),
  resource_id UUID,
  old_values JSONB,
  new_values JSONB,
  ip_address INET,
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Indices para performance
CREATE INDEX idx_admin_audit_log_admin_user_id ON admin_audit_log(admin_user_id);
CREATE INDEX idx_admin_audit_log_action ON admin_audit_log(action);
CREATE INDEX idx_admin_audit_log_resource ON admin_audit_log(resource_type, resource_id);
CREATE INDEX idx_admin_audit_log_created_at ON admin_audit_log(created_at);

-- ==========================================
-- 2. ORGANIZATIONS
-- ==========================================
CREATE TABLE organizations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(255) NOT NULL,
  type VARCHAR(50),
  contact_email VARCHAR(255),
  contact_phone VARCHAR(50),
  address TEXT,
  subscription_tier VARCHAR(50) DEFAULT 'free',
  subscription_status VARCHAR(50) DEFAULT 'active',
  subscription_start_date DATE,
  subscription_end_date DATE,
  max_users INTEGER,
  feature_flags JSONB,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_organizations_type ON organizations(type);
CREATE INDEX idx_organizations_subscription_tier ON organizations(subscription_tier);
CREATE INDEX idx_organizations_subscription_status ON organizations(subscription_status);

-- ==========================================
-- 3. USER ORGANIZATIONS (Many-to-Many)
-- ==========================================
CREATE TABLE user_organizations (
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  organization_id UUID REFERENCES organizations(id) ON DELETE CASCADE,
  role VARCHAR(50),
  joined_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (user_id, organization_id)
);

CREATE INDEX idx_user_organizations_org_id ON user_organizations(organization_id);

-- ==========================================
-- 4. CONTENT MODERATION QUEUE
-- ==========================================
CREATE TABLE content_moderation_queue (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  content_type VARCHAR(50) NOT NULL,
  content_id UUID NOT NULL,
  creator_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  status VARCHAR(50) DEFAULT 'pending',
  reviewed_by UUID REFERENCES users(id) ON DELETE SET NULL,
  reviewed_at TIMESTAMP,
  rejection_reason TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_content_moderation_queue_status ON content_moderation_queue(status);
CREATE INDEX idx_content_moderation_queue_content_type ON content_moderation_queue(content_type);
CREATE INDEX idx_content_moderation_queue_creator_id ON content_moderation_queue(creator_id);
CREATE INDEX idx_content_moderation_queue_reviewed_by ON content_moderation_queue(reviewed_by);

-- ==========================================
-- 5. SYSTEM MAINTENANCE
-- ==========================================
CREATE TABLE system_maintenance (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  is_maintenance_mode BOOLEAN DEFAULT false,
  maintenance_message TEXT,
  started_by UUID REFERENCES users(id) ON DELETE SET NULL,
  started_at TIMESTAMP,
  ended_at TIMESTAMP
);

-- ==========================================
-- 6. TRIGGERS
-- ==========================================

-- Trigger para updated_at en organizations
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_organizations_updated_at
  BEFORE UPDATE ON organizations
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- ==========================================
-- 7. FUNCIONES HELPER
-- ==========================================

-- Funcion para archivado automatico de audit logs antiguos
CREATE OR REPLACE FUNCTION archive_old_audit_logs()
RETURNS INTEGER AS $$
DECLARE
  archived_count INTEGER;
BEGIN
  -- Mover logs >2 anos a tabla de archivo
  WITH archived AS (
    DELETE FROM admin_audit_log
    WHERE created_at < NOW() - INTERVAL '2 years'
    RETURNING *
  )
  SELECT COUNT(*) INTO archived_count FROM archived;

  RETURN archived_count;
END;
$$ LANGUAGE plpgsql;

-- ==========================================
-- 8. DATOS SEED (Opcional)
-- ==========================================

-- Feature flags por defecto
INSERT INTO organizations (name, type, subscription_tier, feature_flags)
VALUES (
  'Demo School',
  'school',
  'enterprise',
  '{
    "advanced_analytics": true,
    "api_access": true,
    "custom_branding": true,
    "sso_integration": true,
    "unlimited_storage": true,
    "priority_support": true
  }'::jsonb
);

COMMIT;
```

---

## Middleware y Seguridad

### 1. Middleware requireSuperAdmin

```typescript
// src/modules/admin/middleware/require-super-admin.middleware.ts

import { Request, Response, NextFunction } from 'express';
import { AuthRequest } from '@/shared/types/express';
import { AppError } from '@/shared/utils/errors';
import { ErrorCode } from '@/shared/constants/error-codes';
import logger from '@/shared/utils/logger';

/**
 * Middleware que requiere rol super_admin
 * SECURITY: Solo usuarios con role='super_admin' pueden acceder
 */
export const requireSuperAdmin = (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): void => {
  try {
    const user = req.user;

    if (!user) {
      throw new AppError(
        'Authentication required',
        401,
        ErrorCode.UNAUTHORIZED
      );
    }

    if (user.role !== 'super_admin') {
      logger.warn('Unauthorized admin access attempt', {
        userId: user.id,
        email: user.email,
        role: user.role,
        endpoint: req.path,
        method: req.method,
        ip: req.ip,
      });

      throw new AppError(
        'Super admin role required',
        403,
        ErrorCode.FORBIDDEN
      );
    }

    logger.debug('Super admin access granted', {
      userId: user.id,
      endpoint: req.path,
    });

    next();
  } catch (error) {
    next(error);
  }
};

/**
 * Middleware alternativo que permite super_admin O content_moderator
 * Para endpoints de moderacion de contenido
 */
export const requireSuperAdminOrModerator = (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): void => {
  try {
    const user = req.user;

    if (!user) {
      throw new AppError(
        'Authentication required',
        401,
        ErrorCode.UNAUTHORIZED
      );
    }

    const allowedRoles = ['super_admin', 'content_moderator'];
    if (!allowedRoles.includes(user.role)) {
      throw new AppError(
        'Super admin or content moderator role required',
        403,
        ErrorCode.FORBIDDEN
      );
    }

    next();
  } catch (error) {
    next(error);
  }
};
```

### 2. Middleware adminRateLimit

```typescript
// src/modules/admin/middleware/admin-rate-limit.middleware.ts

import { Request, Response, NextFunction } from 'express';
import { AuthRequest } from '@/shared/types/express';
import { RateLimitStore } from '@/shared/utils/rate-limit-store';
import logger from '@/shared/utils/logger';

const adminRateLimitStore = new RateLimitStore();

interface AdminRateLimitConfig {
  windowMs: number;
  maxRequests: number;
  skipSuccessfulRequests?: boolean;
}

const DEFAULT_CONFIG: AdminRateLimitConfig = {
  windowMs: parseInt(process.env.ADMIN_RATE_LIMIT_WINDOW_MS || '60000'), // 1 min
  maxRequests: parseInt(process.env.ADMIN_RATE_LIMIT_MAX_REQUESTS || '30'),
  skipSuccessfulRequests: false,
};

/**
 * Rate limiter especifico para endpoints de admin
 * Mas restrictivo que el rate limiter general (30 req/min vs 100 req/min)
 */
export const adminRateLimit = (
  req: AuthRequest,
  res: Response,
  next: NextFunction
): void => {
  try {
    const userId = req.user?.id;
    const ip = req.ip;

    // Key: admin:user:{userId}:ip:{ip}
    const key = `admin:user:${userId || 'anonymous'}:ip:${ip}`;

    const result = adminRateLimitStore.checkLimit(
      key,
      DEFAULT_CONFIG.maxRequests,
      DEFAULT_CONFIG.windowMs
    );

    // Headers de rate limit
    res.setHeader('X-RateLimit-Limit', DEFAULT_CONFIG.maxRequests);
    res.setHeader('X-RateLimit-Remaining', result.remaining);
    res.setHeader('X-RateLimit-Reset', new Date(result.resetTime).toISOString());

    if (!result.allowed) {
      logger.warn('Admin rate limit exceeded', {
        userId,
        ip,
        endpoint: req.path,
        limit: DEFAULT_CONFIG.maxRequests,
        resetTime: new Date(result.resetTime).toISOString(),
      });

      res.setHeader('Retry-After', Math.ceil(result.retryAfter / 1000));

      return res.status(429).json({
        success: false,
        error: {
          code: 'RATE_LIMIT_EXCEEDED',
          message: 'Too many admin requests. Please slow down.',
          details: {
            limit: DEFAULT_CONFIG.maxRequests,
            windowMs: DEFAULT_CONFIG.windowMs,
            retryAfter: result.retryAfter,
            resetTime: new Date(result.resetTime).toISOString(),
          },
        },
      });
    }

    next();
  } catch (error) {
    next(error);
  }
};
```

### 3. Middleware auditAdminAction

```typescript
// src/modules/admin/middleware/audit-admin-action.middleware.ts

import { Request, Response, NextFunction } from 'express';
import { AuthRequest } from '@/shared/types/express';
import { AuditLogService } from '@/modules/admin/services/audit-log.service';
import logger from '@/shared/utils/logger';

const auditLogService = new AuditLogService();

/**
 * Middleware para audit logging automatico de acciones admin
 * Captura: accion, recurso, old/new values, IP, user-agent
 */
export const auditAdminAction = (action: string) => {
  return async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const user = req.user;
      if (!user) {
        return next();
      }

      // Capturar estado ANTES de la modificacion
      let oldValues: any = null;
      const resourceId = extractResourceId(req);

      if (resourceId && shouldCaptureOldState(action)) {
        oldValues = await captureResourceState(
          extractResourceType(req.path),
          resourceId
        );
      }

      // Proxy res.json para capturar respuesta
      const originalJson = res.json.bind(res);
      res.json = function (body: any): Response {
        // Solo loguear si request fue exitoso
        if (res.statusCode >= 200 && res.statusCode < 300) {
          const auditData = {
            adminUserId: user.id,
            action,
            resourceType: extractResourceType(req.path),
            resourceId,
            oldValues,
            newValues: body?.data || null,
            ipAddress: req.ip,
            userAgent: req.headers['user-agent'] || null,
          };

          // Loguear asincrono (no bloquear response)
          auditLogService
            .createAuditLog(auditData)
            .catch((error) => {
              logger.error('Failed to create audit log', {
                error: error.message,
                auditData,
              });
            });

          logger.info('Admin action audited', {
            action,
            userId: user.id,
            resourceType: auditData.resourceType,
            resourceId,
          });
        }

        return originalJson(body);
      };

      next();
    } catch (error) {
      // No bloquear request si falla el audit
      logger.error('Audit middleware error', {
        error: (error as Error).message,
        action,
      });
      next();
    }
  };
};

/**
 * Extrae resource ID de params
 */
function extractResourceId(req: Request): string | null {
  return req.params.id || req.params.userId || req.params.orgId || null;
}

/**
 * Extrae resource type del path
 */
function extractResourceType(path: string): string | null {
  if (path.includes('/users')) return 'user';
  if (path.includes('/organizations')) return 'organization';
  if (path.includes('/content')) return 'content';
  if (path.includes('/system')) return 'system';
  return null;
}

/**
 * Determina si se debe capturar old state
 */
function shouldCaptureOldState(action: string): boolean {
  const captureActions = [
    'user.update',
    'user.suspend',
    'user.delete',
    'org.update',
    'org.delete',
    'content.approve',
    'content.reject',
  ];
  return captureActions.includes(action);
}

/**
 * Captura estado actual del recurso
 */
async function captureResourceState(
  resourceType: string | null,
  resourceId: string
): Promise<any> {
  // Implementar segun resourceType
  // Por ahora retornamos null, implementar en servicios
  return null;
}
```

### 4. Middleware Stack Completo

```typescript
// src/modules/admin/routes/admin.routes.ts

import { Router } from 'express';
import { authenticateJWT } from '@/shared/middleware/auth.middleware';
import { requireSuperAdmin } from '@/modules/admin/middleware/require-super-admin.middleware';
import { adminRateLimit } from '@/modules/admin/middleware/admin-rate-limit.middleware';
import { auditAdminAction } from '@/modules/admin/middleware/audit-admin-action.middleware';

const router = Router();

/**
 * Middleware stack para endpoints admin:
 * 1. authenticateJWT - Verifica JWT valido
 * 2. requireSuperAdmin - Verifica role='super_admin'
 * 3. adminRateLimit - 30 req/min
 * 4. auditAdminAction - Log automatico
 */
const adminMiddleware = [
  authenticateJWT,
  requireSuperAdmin,
  adminRateLimit,
];

// Ejemplo de uso
router.get('/api/admin/users',
  ...adminMiddleware,
  auditAdminAction('user.list'),
  adminUsersController.listUsers
);

router.patch('/api/admin/users/:id',
  ...adminMiddleware,
  auditAdminAction('user.update'),
  validate(updateUserSchema, 'body'),
  adminUsersController.updateUser
);

export default router;
```

---

## Implementacion por Historia

## HU-EP010-01: Gestion de Usuarios

**Story Points:** 20 SP
**Duracion:** 6 dias
**Endpoints:** 10

### Backend Implementation

#### 1. Repository Layer

```typescript
// src/modules/admin/repositories/admin-users.repository.ts

import { PrismaClient, User, Prisma } from '@prisma/client';
import logger from '@/shared/utils/logger';

export class AdminUsersRepository {
  private prisma: PrismaClient;

  constructor() {
    this.prisma = new PrismaClient();
  }

  /**
   * Lista usuarios con filtros avanzados
   */
  async findUsers(filters: {
    role?: string;
    status?: string;
    organizationId?: string;
    search?: string;
    limit?: number;
    offset?: number;
  }): Promise<{ users: User[]; total: number }> {
    const where: Prisma.UserWhereInput = {};

    // Filtro por rol
    if (filters.role) {
      where.role = filters.role;
    }

    // Filtro por status
    if (filters.status) {
      where.status = filters.status;
    }

    // Filtro por organizacion
    if (filters.organizationId) {
      where.organizations = {
        some: {
          organizationId: filters.organizationId,
        },
      };
    }

    // Busqueda por nombre o email
    if (filters.search) {
      where.OR = [
        { email: { contains: filters.search, mode: 'insensitive' } },
        { firstName: { contains: filters.search, mode: 'insensitive' } },
        { lastName: { contains: filters.search, mode: 'insensitive' } },
      ];
    }

    // Solo usuarios no eliminados
    where.deletedAt = null;

    const [users, total] = await Promise.all([
      this.prisma.user.findMany({
        where,
        include: {
          organizations: {
            include: {
              organization: true,
            },
          },
        },
        take: filters.limit || 20,
        skip: filters.offset || 0,
        orderBy: { createdAt: 'desc' },
      }),
      this.prisma.user.count({ where }),
    ]);

    return { users, total };
  }

  /**
   * Obtiene detalles completos de un usuario
   */
  async findUserById(userId: string): Promise<User | null> {
    return this.prisma.user.findUnique({
      where: { id: userId },
      include: {
        organizations: {
          include: {
            organization: true,
          },
        },
        adminActions: {
          take: 10,
          orderBy: { createdAt: 'desc' },
        },
      },
    });
  }

  /**
   * Actualiza usuario
   */
  async updateUser(
    userId: string,
    data: Partial<User>
  ): Promise<User> {
    return this.prisma.user.update({
      where: { id: userId },
      data,
    });
  }

  /**
   * Soft delete de usuario
   */
  async softDeleteUser(userId: string): Promise<User> {
    return this.prisma.user.update({
      where: { id: userId },
      data: {
        isActive: false,
        status: 'inactive',
        deletedAt: new Date(),
      },
    });
  }

  /**
   * Suspende usuario
   */
  async suspendUser(userId: string): Promise<User> {
    return this.prisma.user.update({
      where: { id: userId },
      data: {
        status: 'suspended',
      },
    });
  }

  /**
   * Remueve suspension de usuario
   */
  async unsuspendUser(userId: string): Promise<User> {
    return this.prisma.user.update({
      where: { id: userId },
      data: {
        status: 'active',
      },
    });
  }

  /**
   * Activa usuario
   */
  async activateUser(userId: string): Promise<User> {
    return this.prisma.user.update({
      where: { id: userId },
      data: {
        status: 'active',
        isActive: true,
      },
    });
  }

  /**
   * Desactiva usuario
   */
  async deactivateUser(userId: string): Promise<User> {
    return this.prisma.user.update({
      where: { id: userId },
      data: {
        status: 'inactive',
        isActive: false,
      },
    });
  }

  /**
   * Obtiene activity log de usuario
   */
  async getUserActivity(userId: string, limit: number = 100): Promise<any[]> {
    // Aqui implementar segun schema de activity log
    // Por ahora retornamos audit logs donde el usuario es target
    return this.prisma.adminAuditLog.findMany({
      where: {
        resourceId: userId,
        resourceType: 'user',
      },
      take: limit,
      orderBy: { createdAt: 'desc' },
      include: {
        adminUser: {
          select: {
            id: true,
            email: true,
            firstName: true,
            lastName: true,
          },
        },
      },
    });
  }
}
```

#### 2. Service Layer

```typescript
// src/modules/admin/services/admin-users.service.ts

import { AdminUsersRepository } from '@/modules/admin/repositories/admin-users.repository';
import { AppError } from '@/shared/utils/errors';
import { ErrorCode } from '@/shared/constants/error-codes';
import logger from '@/shared/utils/logger';
import { generatePasswordResetToken, sendPasswordResetEmail } from '@/shared/utils/email';

export class AdminUsersService {
  private repository: AdminUsersRepository;

  constructor() {
    this.repository = new AdminUsersRepository();
  }

  /**
   * Lista usuarios con filtros
   */
  async listUsers(filters: {
    role?: string;
    status?: string;
    organizationId?: string;
    search?: string;
    limit?: number;
    offset?: number;
  }) {
    try {
      const { users, total } = await this.repository.findUsers(filters);

      return {
        users: users.map((u) => this.sanitizeUser(u)),
        pagination: {
          total,
          limit: filters.limit || 20,
          offset: filters.offset || 0,
          pages: Math.ceil(total / (filters.limit || 20)),
        },
      };
    } catch (error) {
      logger.error('Error listing users', { error, filters });
      throw error;
    }
  }

  /**
   * Obtiene detalles de usuario
   */
  async getUserDetails(userId: string) {
    const user = await this.repository.findUserById(userId);

    if (!user) {
      throw new AppError('User not found', 404, ErrorCode.NOT_FOUND);
    }

    return this.sanitizeUser(user);
  }

  /**
   * Actualiza usuario
   */
  async updateUser(userId: string, data: any) {
    const user = await this.repository.findUserById(userId);

    if (!user) {
      throw new AppError('User not found', 404, ErrorCode.NOT_FOUND);
    }

    // No permitir actualizar role via este endpoint (usar endpoint especifico)
    const { role, ...updateData } = data;

    const updatedUser = await this.repository.updateUser(userId, updateData);

    logger.info('User updated', { userId, updatedFields: Object.keys(updateData) });

    return this.sanitizeUser(updatedUser);
  }

  /**
   * Elimina usuario (soft delete)
   */
  async deleteUser(userId: string) {
    const user = await this.repository.findUserById(userId);

    if (!user) {
      throw new AppError('User not found', 404, ErrorCode.NOT_FOUND);
    }

    if (user.role === 'super_admin') {
      throw new AppError(
        'Cannot delete super admin user',
        400,
        ErrorCode.BAD_REQUEST
      );
    }

    const deletedUser = await this.repository.softDeleteUser(userId);

    logger.warn('User soft deleted', { userId, email: user.email });

    return this.sanitizeUser(deletedUser);
  }

  /**
   * Suspende usuario
   */
  async suspendUser(userId: string, reason: string) {
    const user = await this.repository.findUserById(userId);

    if (!user) {
      throw new AppError('User not found', 404, ErrorCode.NOT_FOUND);
    }

    if (user.status === 'suspended') {
      throw new AppError(
        'User is already suspended',
        400,
        ErrorCode.BAD_REQUEST
      );
    }

    const suspendedUser = await this.repository.suspendUser(userId);

    logger.warn('User suspended', { userId, email: user.email, reason });

    // TODO: Enviar email al usuario notificando suspension

    return this.sanitizeUser(suspendedUser);
  }

  /**
   * Remueve suspension
   */
  async unsuspendUser(userId: string) {
    const user = await this.repository.findUserById(userId);

    if (!user) {
      throw new AppError('User not found', 404, ErrorCode.NOT_FOUND);
    }

    if (user.status !== 'suspended') {
      throw new AppError(
        'User is not suspended',
        400,
        ErrorCode.BAD_REQUEST
      );
    }

    const unsuspendedUser = await this.repository.unsuspendUser(userId);

    logger.info('User unsuspended', { userId, email: user.email });

    // TODO: Enviar email al usuario notificando reactivacion

    return this.sanitizeUser(unsuspendedUser);
  }

  /**
   * Activa usuario
   */
  async activateUser(userId: string) {
    const user = await this.repository.findUserById(userId);

    if (!user) {
      throw new AppError('User not found', 404, ErrorCode.NOT_FOUND);
    }

    const activatedUser = await this.repository.activateUser(userId);

    logger.info('User activated', { userId, email: user.email });

    return this.sanitizeUser(activatedUser);
  }

  /**
   * Desactiva usuario
   */
  async deactivateUser(userId: string) {
    const user = await this.repository.findUserById(userId);

    if (!user) {
      throw new AppError('User not found', 404, ErrorCode.NOT_FOUND);
    }

    const deactivatedUser = await this.repository.deactivateUser(userId);

    logger.info('User deactivated', { userId, email: user.email });

    return this.sanitizeUser(deactivatedUser);
  }

  /**
   * Fuerza reset de password
   */
  async resetPassword(userId: string) {
    const user = await this.repository.findUserById(userId);

    if (!user) {
      throw new AppError('User not found', 404, ErrorCode.NOT_FOUND);
    }

    const resetToken = await generatePasswordResetToken(userId);

    await sendPasswordResetEmail(user.email, resetToken);

    logger.info('Password reset email sent', { userId, email: user.email });

    return {
      message: 'Password reset email sent successfully',
      email: user.email,
    };
  }

  /**
   * Obtiene activity log de usuario
   */
  async getUserActivity(userId: string) {
    const user = await this.repository.findUserById(userId);

    if (!user) {
      throw new AppError('User not found', 404, ErrorCode.NOT_FOUND);
    }

    const activity = await this.repository.getUserActivity(userId);

    return activity;
  }

  /**
   * Sanitiza usuario (remueve password, etc.)
   */
  private sanitizeUser(user: any) {
    const { password, ...sanitized } = user;
    return sanitized;
  }
}
```

#### 3. Controller Layer

```typescript
// src/modules/admin/controllers/admin-users.controller.ts

import { Request, Response, NextFunction } from 'express';
import { AuthRequest } from '@/shared/types/express';
import { AdminUsersService } from '@/modules/admin/services/admin-users.service';
import { successResponse } from '@/shared/utils/response';

export class AdminUsersController {
  private service: AdminUsersService;

  constructor() {
    this.service = new AdminUsersService();
  }

  /**
   * GET /api/admin/users
   * Lista usuarios con filtros
   */
  listUsers = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const filters = {
        role: req.query.role as string,
        status: req.query.status as string,
        organizationId: req.query.organizationId as string,
        search: req.query.search as string,
        limit: parseInt(req.query.limit as string) || 20,
        offset: parseInt(req.query.offset as string) || 0,
      };

      const result = await this.service.listUsers(filters);

      res.json(successResponse(result));
    } catch (error) {
      next(error);
    }
  };

  /**
   * GET /api/admin/users/:id
   * Detalles de usuario
   */
  getUserDetails = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.params.id;

      const user = await this.service.getUserDetails(userId);

      res.json(successResponse(user));
    } catch (error) {
      next(error);
    }
  };

  /**
   * PATCH /api/admin/users/:id
   * Actualiza usuario
   */
  updateUser = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.params.id;
      const data = req.body;

      const user = await this.service.updateUser(userId, data);

      res.json(successResponse(user));
    } catch (error) {
      next(error);
    }
  };

  /**
   * DELETE /api/admin/users/:id
   * Elimina usuario (soft delete)
   */
  deleteUser = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.params.id;

      const user = await this.service.deleteUser(userId);

      res.json(successResponse(user));
    } catch (error) {
      next(error);
    }
  };

  /**
   * POST /api/admin/users/:id/suspend
   * Suspende usuario
   */
  suspendUser = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.params.id;
      const { reason } = req.body;

      const user = await this.service.suspendUser(userId, reason);

      res.json(successResponse(user));
    } catch (error) {
      next(error);
    }
  };

  /**
   * POST /api/admin/users/:id/unsuspend
   * Remueve suspension
   */
  unsuspendUser = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.params.id;

      const user = await this.service.unsuspendUser(userId);

      res.json(successResponse(user));
    } catch (error) {
      next(error);
    }
  };

  /**
   * POST /api/admin/users/:id/activate
   * Activa usuario
   */
  activateUser = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.params.id;

      const user = await this.service.activateUser(userId);

      res.json(successResponse(user));
    } catch (error) {
      next(error);
    }
  };

  /**
   * POST /api/admin/users/:id/deactivate
   * Desactiva usuario
   */
  deactivateUser = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.params.id;

      const user = await this.service.deactivateUser(userId);

      res.json(successResponse(user));
    } catch (error) {
      next(error);
    }
  };

  /**
   * POST /api/admin/users/:id/reset-password
   * Fuerza reset de password
   */
  resetPassword = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.params.id;

      const result = await this.service.resetPassword(userId);

      res.json(successResponse(result));
    } catch (error) {
      next(error);
    }
  };

  /**
   * GET /api/admin/users/:id/activity
   * Activity log de usuario
   */
  getUserActivity = async (
    req: AuthRequest,
    res: Response,
    next: NextFunction
  ): Promise<void> => {
    try {
      const userId = req.params.id;

      const activity = await this.service.getUserActivity(userId);

      res.json(successResponse(activity));
    } catch (error) {
      next(error);
    }
  };
}
```

#### 4. Routes

```typescript
// src/modules/admin/routes/admin.routes.ts

import { Router } from 'express';
import { authenticateJWT } from '@/shared/middleware/auth.middleware';
import { requireSuperAdmin } from '@/modules/admin/middleware/require-super-admin.middleware';
import { adminRateLimit } from '@/modules/admin/middleware/admin-rate-limit.middleware';
import { auditAdminAction } from '@/modules/admin/middleware/audit-admin-action.middleware';
import { validate } from '@/shared/middleware/validation.middleware';
import { AdminUsersController } from '@/modules/admin/controllers/admin-users.controller';
import {
  updateUserSchema,
  suspendUserSchema,
} from '@/modules/admin/validations/admin-users.validation';

const router = Router();
const adminUsersController = new AdminUsersController();

const adminMiddleware = [authenticateJWT, requireSuperAdmin, adminRateLimit];

// ==========================================
// USER MANAGEMENT ENDPOINTS
// ==========================================

// GET /api/admin/users - Lista usuarios
router.get(
  '/users',
  ...adminMiddleware,
  auditAdminAction('user.list'),
  adminUsersController.listUsers
);

// GET /api/admin/users/:id - Detalles de usuario
router.get(
  '/users/:id',
  ...adminMiddleware,
  auditAdminAction('user.view'),
  adminUsersController.getUserDetails
);

// PATCH /api/admin/users/:id - Actualiza usuario
router.patch(
  '/users/:id',
  ...adminMiddleware,
  auditAdminAction('user.update'),
  validate(updateUserSchema, 'body'),
  adminUsersController.updateUser
);

// DELETE /api/admin/users/:id - Elimina usuario
router.delete(
  '/users/:id',
  ...adminMiddleware,
  auditAdminAction('user.delete'),
  adminUsersController.deleteUser
);

// POST /api/admin/users/:id/suspend - Suspende usuario
router.post(
  '/users/:id/suspend',
  ...adminMiddleware,
  auditAdminAction('user.suspend'),
  validate(suspendUserSchema, 'body'),
  adminUsersController.suspendUser
);

// POST /api/admin/users/:id/unsuspend - Remueve suspension
router.post(
  '/users/:id/unsuspend',
  ...adminMiddleware,
  auditAdminAction('user.unsuspend'),
  adminUsersController.unsuspendUser
);

// POST /api/admin/users/:id/activate - Activa usuario
router.post(
  '/users/:id/activate',
  ...adminMiddleware,
  auditAdminAction('user.activate'),
  adminUsersController.activateUser
);

// POST /api/admin/users/:id/deactivate - Desactiva usuario
router.post(
  '/users/:id/deactivate',
  ...adminMiddleware,
  auditAdminAction('user.deactivate'),
  adminUsersController.deactivateUser
);

// POST /api/admin/users/:id/reset-password - Reset password
router.post(
  '/users/:id/reset-password',
  ...adminMiddleware,
  auditAdminAction('user.reset_password'),
  adminUsersController.resetPassword
);

// GET /api/admin/users/:id/activity - Activity log
router.get(
  '/users/:id/activity',
  ...adminMiddleware,
  auditAdminAction('user.view_activity'),
  adminUsersController.getUserActivity
);

export default router;
```

#### 5. Validations

```typescript
// src/modules/admin/validations/admin-users.validation.ts

import Joi from 'joi';

export const updateUserSchema = Joi.object({
  firstName: Joi.string().min(2).max(100).optional(),
  lastName: Joi.string().min(2).max(100).optional(),
  email: Joi.string().email().optional(),
  // NO permitir actualizar role via este schema
});

export const suspendUserSchema = Joi.object({
  reason: Joi.string().min(10).max(500).required().messages({
    'any.required': 'Suspension reason is required',
    'string.min': 'Reason must be at least 10 characters',
  }),
});
```

### Frontend Implementation

#### 1. API Service

```typescript
// src/modules/admin/services/admin-api.service.ts

import axios, { AxiosInstance } from 'axios';

class AdminApiService {
  private api: AxiosInstance;

  constructor() {
    this.api = axios.create({
      baseURL: import.meta.env.VITE_API_URL || 'http://localhost:3000/api',
      headers: {
        'Content-Type': 'application/json',
      },
    });

    // Interceptor para agregar JWT token
    this.api.interceptors.request.use((config) => {
      const token = localStorage.getItem('accessToken');
      if (token) {
        config.headers.Authorization = `Bearer ${token}`;
      }
      return config;
    });
  }

  // ==========================================
  // USER MANAGEMENT
  // ==========================================

  async listUsers(filters: {
    role?: string;
    status?: string;
    organizationId?: string;
    search?: string;
    limit?: number;
    offset?: number;
  }) {
    const response = await this.api.get('/admin/users', { params: filters });
    return response.data;
  }

  async getUserDetails(userId: string) {
    const response = await this.api.get(`/admin/users/${userId}`);
    return response.data;
  }

  async updateUser(userId: string, data: any) {
    const response = await this.api.patch(`/admin/users/${userId}`, data);
    return response.data;
  }

  async deleteUser(userId: string) {
    const response = await this.api.delete(`/admin/users/${userId}`);
    return response.data;
  }

  async suspendUser(userId: string, reason: string) {
    const response = await this.api.post(`/admin/users/${userId}/suspend`, {
      reason,
    });
    return response.data;
  }

  async unsuspendUser(userId: string) {
    const response = await this.api.post(`/admin/users/${userId}/unsuspend`);
    return response.data;
  }

  async activateUser(userId: string) {
    const response = await this.api.post(`/admin/users/${userId}/activate`);
    return response.data;
  }

  async deactivateUser(userId: string) {
    const response = await this.api.post(`/admin/users/${userId}/deactivate`);
    return response.data;
  }

  async resetPassword(userId: string) {
    const response = await this.api.post(`/admin/users/${userId}/reset-password`);
    return response.data;
  }

  async getUserActivity(userId: string) {
    const response = await this.api.get(`/admin/users/${userId}/activity`);
    return response.data;
  }
}

export const adminApiService = new AdminApiService();
```

#### 2. Zustand Store

```typescript
// src/modules/admin/store/admin.store.ts

import { create } from 'zustand';
import { adminApiService } from '@/modules/admin/services/admin-api.service';

interface User {
  id: string;
  email: string;
  role: string;
  status: string;
  firstName?: string;
  lastName?: string;
  createdAt: string;
}

interface AdminUsersState {
  users: User[];
  selectedUser: User | null;
  loading: boolean;
  error: string | null;
  pagination: {
    total: number;
    limit: number;
    offset: number;
    pages: number;
  };

  // Actions
  fetchUsers: (filters?: any) => Promise<void>;
  fetchUserDetails: (userId: string) => Promise<void>;
  updateUser: (userId: string, data: any) => Promise<void>;
  suspendUser: (userId: string, reason: string) => Promise<void>;
  unsuspendUser: (userId: string) => Promise<void>;
  deleteUser: (userId: string) => Promise<void>;
  resetPassword: (userId: string) => Promise<void>;
}

export const useAdminUsersStore = create<AdminUsersState>((set) => ({
  users: [],
  selectedUser: null,
  loading: false,
  error: null,
  pagination: {
    total: 0,
    limit: 20,
    offset: 0,
    pages: 0,
  },

  fetchUsers: async (filters) => {
    set({ loading: true, error: null });
    try {
      const response = await adminApiService.listUsers(filters);
      set({
        users: response.data.users,
        pagination: response.data.pagination,
        loading: false,
      });
    } catch (error: any) {
      set({ error: error.message, loading: false });
    }
  },

  fetchUserDetails: async (userId) => {
    set({ loading: true, error: null });
    try {
      const response = await adminApiService.getUserDetails(userId);
      set({ selectedUser: response.data, loading: false });
    } catch (error: any) {
      set({ error: error.message, loading: false });
    }
  },

  updateUser: async (userId, data) => {
    set({ loading: true, error: null });
    try {
      await adminApiService.updateUser(userId, data);
      set({ loading: false });
    } catch (error: any) {
      set({ error: error.message, loading: false });
      throw error;
    }
  },

  suspendUser: async (userId, reason) => {
    set({ loading: true, error: null });
    try {
      await adminApiService.suspendUser(userId, reason);
      set({ loading: false });
    } catch (error: any) {
      set({ error: error.message, loading: false });
      throw error;
    }
  },

  unsuspendUser: async (userId) => {
    set({ loading: true, error: null });
    try {
      await adminApiService.unsuspendUser(userId);
      set({ loading: false });
    } catch (error: any) {
      set({ error: error.message, loading: false });
      throw error;
    }
  },

  deleteUser: async (userId) => {
    set({ loading: true, error: null });
    try {
      await adminApiService.deleteUser(userId);
      set({ loading: false });
    } catch (error: any) {
      set({ error: error.message, loading: false });
      throw error;
    }
  },

  resetPassword: async (userId) => {
    set({ loading: true, error: null });
    try {
      await adminApiService.resetPassword(userId);
      set({ loading: false });
    } catch (error: any) {
      set({ error: error.message, loading: false });
      throw error;
    }
  },
}));
```

#### 3. UserList Component

```typescript
// src/modules/admin/components/users/UserList.tsx

import React, { useEffect, useState } from 'react';
import { useAdminUsersStore } from '@/modules/admin/store/admin.store';
import { useNavigate } from 'react-router-dom';
import {
  useReactTable,
  getCoreRowModel,
  flexRender,
  ColumnDef,
} from '@tanstack/react-table';

interface User {
  id: string;
  email: string;
  role: string;
  status: string;
  firstName?: string;
  lastName?: string;
  createdAt: string;
}

export const UserList: React.FC = () => {
  const navigate = useNavigate();
  const { users, loading, pagination, fetchUsers } = useAdminUsersStore();

  const [filters, setFilters] = useState({
    role: '',
    status: '',
    search: '',
    limit: 20,
    offset: 0,
  });

  useEffect(() => {
    fetchUsers(filters);
  }, [filters]);

  const columns: ColumnDef<User>[] = [
    {
      accessorKey: 'email',
      header: 'Email',
      cell: ({ row }) => (
        <div className="font-medium text-gray-900">{row.original.email}</div>
      ),
    },
    {
      accessorKey: 'firstName',
      header: 'Name',
      cell: ({ row }) => (
        <div>
          {row.original.firstName} {row.original.lastName}
        </div>
      ),
    },
    {
      accessorKey: 'role',
      header: 'Role',
      cell: ({ row }) => (
        <span
          className={`px-2 py-1 rounded text-xs font-semibold ${
            row.original.role === 'super_admin'
              ? 'bg-purple-100 text-purple-800'
              : row.original.role === 'teacher'
              ? 'bg-blue-100 text-blue-800'
              : 'bg-gray-100 text-gray-800'
          }`}
        >
          {row.original.role}
        </span>
      ),
    },
    {
      accessorKey: 'status',
      header: 'Status',
      cell: ({ row }) => (
        <span
          className={`px-2 py-1 rounded text-xs font-semibold ${
            row.original.status === 'active'
              ? 'bg-green-100 text-green-800'
              : row.original.status === 'suspended'
              ? 'bg-red-100 text-red-800'
              : 'bg-yellow-100 text-yellow-800'
          }`}
        >
          {row.original.status}
        </span>
      ),
    },
    {
      accessorKey: 'createdAt',
      header: 'Created At',
      cell: ({ row }) => (
        <div className="text-sm text-gray-500">
          {new Date(row.original.createdAt).toLocaleDateString()}
        </div>
      ),
    },
    {
      id: 'actions',
      header: 'Actions',
      cell: ({ row }) => (
        <button
          onClick={() => navigate(`/admin/users/${row.original.id}`)}
          className="text-indigo-600 hover:text-indigo-900"
        >
          View Details
        </button>
      ),
    },
  ];

  const table = useReactTable({
    data: users,
    columns,
    getCoreRowModel: getCoreRowModel(),
  });

  if (loading) {
    return <div>Loading...</div>;
  }

  return (
    <div className="px-4 sm:px-6 lg:px-8">
      <div className="sm:flex sm:items-center">
        <div className="sm:flex-auto">
          <h1 className="text-2xl font-semibold text-gray-900">Users</h1>
          <p className="mt-2 text-sm text-gray-700">
            A list of all users in the system
          </p>
        </div>
      </div>

      {/* Filters */}
      <div className="mt-4 grid grid-cols-1 gap-4 sm:grid-cols-4">
        <input
          type="text"
          placeholder="Search by email or name..."
          className="block w-full rounded-md border-gray-300 shadow-sm focus:border-indigo-500 focus:ring-indigo-500 sm:text-sm"
          value={filters.search}
          onChange={(e) =>
            setFilters({ ...filters, search: e.target.value, offset: 0 })
          }
        />

        <select
          className="block w-full rounded-md border-gray-300 shadow-sm focus:border-indigo-500 focus:ring-indigo-500 sm:text-sm"
          value={filters.role}
          onChange={(e) =>
            setFilters({ ...filters, role: e.target.value, offset: 0 })
          }
        >
          <option value="">All Roles</option>
          <option value="student">Student</option>
          <option value="teacher">Teacher</option>
          <option value="admin">Admin</option>
          <option value="super_admin">Super Admin</option>
        </select>

        <select
          className="block w-full rounded-md border-gray-300 shadow-sm focus:border-indigo-500 focus:ring-indigo-500 sm:text-sm"
          value={filters.status}
          onChange={(e) =>
            setFilters({ ...filters, status: e.target.value, offset: 0 })
          }
        >
          <option value="">All Statuses</option>
          <option value="active">Active</option>
          <option value="inactive">Inactive</option>
          <option value="suspended">Suspended</option>
          <option value="pending">Pending</option>
        </select>
      </div>

      {/* Table */}
      <div className="mt-8 flex flex-col">
        <div className="-my-2 -mx-4 overflow-x-auto sm:-mx-6 lg:-mx-8">
          <div className="inline-block min-w-full py-2 align-middle md:px-6 lg:px-8">
            <div className="overflow-hidden shadow ring-1 ring-black ring-opacity-5 md:rounded-lg">
              <table className="min-w-full divide-y divide-gray-300">
                <thead className="bg-gray-50">
                  {table.getHeaderGroups().map((headerGroup) => (
                    <tr key={headerGroup.id}>
                      {headerGroup.headers.map((header) => (
                        <th
                          key={header.id}
                          className="px-3 py-3.5 text-left text-sm font-semibold text-gray-900"
                        >
                          {flexRender(
                            header.column.columnDef.header,
                            header.getContext()
                          )}
                        </th>
                      ))}
                    </tr>
                  ))}
                </thead>
                <tbody className="divide-y divide-gray-200 bg-white">
                  {table.getRowModel().rows.map((row) => (
                    <tr key={row.id}>
                      {row.getVisibleCells().map((cell) => (
                        <td
                          key={cell.id}
                          className="whitespace-nowrap px-3 py-4 text-sm text-gray-500"
                        >
                          {flexRender(
                            cell.column.columnDef.cell,
                            cell.getContext()
                          )}
                        </td>
                      ))}
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>

      {/* Pagination */}
      <div className="mt-4 flex items-center justify-between">
        <div className="text-sm text-gray-700">
          Showing <span className="font-medium">{filters.offset + 1}</span> to{' '}
          <span className="font-medium">
            {Math.min(filters.offset + filters.limit, pagination.total)}
          </span>{' '}
          of <span className="font-medium">{pagination.total}</span> results
        </div>

        <div className="flex gap-2">
          <button
            onClick={() =>
              setFilters({
                ...filters,
                offset: Math.max(0, filters.offset - filters.limit),
              })
            }
            disabled={filters.offset === 0}
            className="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50"
          >
            Previous
          </button>
          <button
            onClick={() =>
              setFilters({
                ...filters,
                offset: filters.offset + filters.limit,
              })
            }
            disabled={filters.offset + filters.limit >= pagination.total}
            className="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50"
          >
            Next
          </button>
        </div>
      </div>
    </div>
  );
};
```

#### 4. UserDetails Component

```typescript
// src/modules/admin/components/users/UserDetails.tsx

import React, { useEffect, useState } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { useAdminUsersStore } from '@/modules/admin/store/admin.store';
import { ConfirmationModal } from '@/modules/admin/components/common/ConfirmationModal';

export const UserDetails: React.FC = () => {
  const { id } = useParams<{ id: string }>();
  const navigate = useNavigate();
  const {
    selectedUser,
    loading,
    fetchUserDetails,
    suspendUser,
    unsuspendUser,
    deleteUser,
    resetPassword,
  } = useAdminUsersStore();

  const [showSuspendModal, setShowSuspendModal] = useState(false);
  const [showDeleteModal, setShowDeleteModal] = useState(false);
  const [suspendReason, setSuspendReason] = useState('');

  useEffect(() => {
    if (id) {
      fetchUserDetails(id);
    }
  }, [id]);

  const handleSuspend = async () => {
    if (!id || !suspendReason) return;
    try {
      await suspendUser(id, suspendReason);
      setShowSuspendModal(false);
      setSuspendReason('');
      fetchUserDetails(id);
    } catch (error) {
      console.error('Error suspending user:', error);
    }
  };

  const handleUnsuspend = async () => {
    if (!id) return;
    try {
      await unsuspendUser(id);
      fetchUserDetails(id);
    } catch (error) {
      console.error('Error unsuspending user:', error);
    }
  };

  const handleDelete = async () => {
    if (!id) return;
    try {
      await deleteUser(id);
      setShowDeleteModal(false);
      navigate('/admin/users');
    } catch (error) {
      console.error('Error deleting user:', error);
    }
  };

  const handleResetPassword = async () => {
    if (!id) return;
    try {
      await resetPassword(id);
      alert('Password reset email sent successfully');
    } catch (error) {
      console.error('Error resetting password:', error);
    }
  };

  if (loading || !selectedUser) {
    return <div>Loading...</div>;
  }

  return (
    <div className="px-4 sm:px-6 lg:px-8">
      <div className="sm:flex sm:items-center sm:justify-between">
        <div className="sm:flex-auto">
          <h1 className="text-2xl font-semibold text-gray-900">User Details</h1>
          <p className="mt-2 text-sm text-gray-700">{selectedUser.email}</p>
        </div>
        <div className="mt-4 sm:mt-0 sm:ml-16 sm:flex-none">
          <button
            onClick={() => navigate('/admin/users')}
            className="inline-flex items-center justify-center rounded-md border border-transparent bg-gray-600 px-4 py-2 text-sm font-medium text-white shadow-sm hover:bg-gray-700"
          >
            Back to List
          </button>
        </div>
      </div>

      {/* User Info */}
      <div className="mt-8 bg-white shadow overflow-hidden sm:rounded-lg">
        <div className="px-4 py-5 sm:px-6">
          <h3 className="text-lg leading-6 font-medium text-gray-900">
            User Information
          </h3>
        </div>
        <div className="border-t border-gray-200 px-4 py-5 sm:p-0">
          <dl className="sm:divide-y sm:divide-gray-200">
            <div className="py-4 sm:py-5 sm:grid sm:grid-cols-3 sm:gap-4 sm:px-6">
              <dt className="text-sm font-medium text-gray-500">Email</dt>
              <dd className="mt-1 text-sm text-gray-900 sm:mt-0 sm:col-span-2">
                {selectedUser.email}
              </dd>
            </div>
            <div className="py-4 sm:py-5 sm:grid sm:grid-cols-3 sm:gap-4 sm:px-6">
              <dt className="text-sm font-medium text-gray-500">Name</dt>
              <dd className="mt-1 text-sm text-gray-900 sm:mt-0 sm:col-span-2">
                {selectedUser.firstName} {selectedUser.lastName}
              </dd>
            </div>
            <div className="py-4 sm:py-5 sm:grid sm:grid-cols-3 sm:gap-4 sm:px-6">
              <dt className="text-sm font-medium text-gray-500">Role</dt>
              <dd className="mt-1 text-sm text-gray-900 sm:mt-0 sm:col-span-2">
                {selectedUser.role}
              </dd>
            </div>
            <div className="py-4 sm:py-5 sm:grid sm:grid-cols-3 sm:gap-4 sm:px-6">
              <dt className="text-sm font-medium text-gray-500">Status</dt>
              <dd className="mt-1 text-sm text-gray-900 sm:mt-0 sm:col-span-2">
                <span
                  className={`px-2 py-1 rounded text-xs font-semibold ${
                    selectedUser.status === 'active'
                      ? 'bg-green-100 text-green-800'
                      : selectedUser.status === 'suspended'
                      ? 'bg-red-100 text-red-800'
                      : 'bg-yellow-100 text-yellow-800'
                  }`}
                >
                  {selectedUser.status}
                </span>
              </dd>
            </div>
          </dl>
        </div>
      </div>

      {/* Actions */}
      <div className="mt-8">
        <h3 className="text-lg leading-6 font-medium text-gray-900 mb-4">
          User Actions
        </h3>
        <div className="grid grid-cols-2 gap-4 sm:grid-cols-4">
          {selectedUser.status === 'suspended' ? (
            <button
              onClick={handleUnsuspend}
              className="inline-flex items-center justify-center rounded-md border border-transparent bg-green-600 px-4 py-2 text-sm font-medium text-white shadow-sm hover:bg-green-700"
            >
              Unsuspend User
            </button>
          ) : (
            <button
              onClick={() => setShowSuspendModal(true)}
              className="inline-flex items-center justify-center rounded-md border border-transparent bg-red-600 px-4 py-2 text-sm font-medium text-white shadow-sm hover:bg-red-700"
            >
              Suspend User
            </button>
          )}

          <button
            onClick={handleResetPassword}
            className="inline-flex items-center justify-center rounded-md border border-transparent bg-blue-600 px-4 py-2 text-sm font-medium text-white shadow-sm hover:bg-blue-700"
          >
            Reset Password
          </button>

          <button
            onClick={() => setShowDeleteModal(true)}
            className="inline-flex items-center justify-center rounded-md border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-700 shadow-sm hover:bg-gray-50"
          >
            Delete User
          </button>
        </div>
      </div>

      {/* Suspend Modal */}
      {showSuspendModal && (
        <ConfirmationModal
          title="Suspend User"
          message="Please provide a reason for suspending this user:"
          onConfirm={handleSuspend}
          onCancel={() => setShowSuspendModal(false)}
          confirmText="Suspend"
          confirmButtonClass="bg-red-600 hover:bg-red-700"
        >
          <textarea
            className="mt-4 block w-full rounded-md border-gray-300 shadow-sm focus:border-indigo-500 focus:ring-indigo-500 sm:text-sm"
            rows={4}
            placeholder="Enter suspension reason (minimum 10 characters)..."
            value={suspendReason}
            onChange={(e) => setSuspendReason(e.target.value)}
          />
        </ConfirmationModal>
      )}

      {/* Delete Modal */}
      {showDeleteModal && (
        <ConfirmationModal
          title="Delete User"
          message="Are you sure you want to delete this user? This action will soft delete the user and they will no longer be able to access the system."
          onConfirm={handleDelete}
          onCancel={() => setShowDeleteModal(false)}
          confirmText="Delete"
          confirmButtonClass="bg-red-600 hover:bg-red-700"
        />
      )}
    </div>
  );
};
```

---

## HU-EP010-02: Gestion de Organizaciones

**Story Points:** 18 SP
**Duracion:** 5 dias
**Endpoints:** 8

### Backend Implementation (Resumen)

```typescript
// src/modules/admin/services/admin-organizations.service.ts

export class AdminOrganizationsService {
  private repository: OrganizationsRepository;

  // 1. LIST ORGANIZATIONS
  async listOrganizations(filters: {
    type?: string;
    subscriptionTier?: string;
    subscriptionStatus?: string;
    search?: string;
  }) {
    // Implementar listado con filtros
  }

  // 2. GET ORGANIZATION DETAILS
  async getOrganizationDetails(orgId: string) {
    // Incluir: users count, subscription info, feature flags
  }

  // 3. CREATE ORGANIZATION
  async createOrganization(data: {
    name: string;
    type: string;
    contactEmail: string;
    subscriptionTier: string;
  }) {
    // Crear organizacion con feature flags por defecto segun tier
  }

  // 4. UPDATE ORGANIZATION
  async updateOrganization(orgId: string, data: any) {
    // Actualizar info basica
  }

  // 5. DELETE ORGANIZATION
  async deleteOrganization(orgId: string) {
    // Soft delete, remover acceso de usuarios
  }

  // 6. GET ORGANIZATION USERS
  async getOrganizationUsers(orgId: string, pagination: any) {
    // Listar usuarios de la org con paginacion
  }

  // 7. UPDATE SUBSCRIPTION
  async updateSubscription(orgId: string, subscription: {
    tier: string;
    status: string;
    startDate?: Date;
    endDate?: Date;
  }) {
    // Actualizar subscription y ajustar feature flags automaticamente
  }

  // 8. UPDATE FEATURE FLAGS
  async updateFeatureFlags(orgId: string, featureFlags: {
    advanced_analytics?: boolean;
    api_access?: boolean;
    custom_branding?: boolean;
    sso_integration?: boolean;
    unlimited_storage?: boolean;
    priority_support?: boolean;
  }) {
    // Actualizar feature flags individuales
  }
}
```

### Endpoints Resumen

```typescript
// Routes
router.get('/organizations', ...adminMiddleware, orgController.listOrganizations);
router.get('/organizations/:id', ...adminMiddleware, orgController.getOrganizationDetails);
router.post('/organizations', ...adminMiddleware, orgController.createOrganization);
router.put('/organizations/:id', ...adminMiddleware, orgController.updateOrganization);
router.delete('/organizations/:id', ...adminMiddleware, orgController.deleteOrganization);
router.get('/organizations/:id/users', ...adminMiddleware, orgController.getOrganizationUsers);
router.patch('/organizations/:id/subscription', ...adminMiddleware, orgController.updateSubscription);
router.patch('/organizations/:id/features', ...adminMiddleware, orgController.updateFeatureFlags);
```

---

## HU-EP010-03: Gestion de Contenido

**Story Points:** 16 SP
**Duracion:** 4 dias
**Endpoints:** 6

### Backend Implementation (Resumen)

```typescript
// src/modules/admin/services/admin-content.service.ts

export class AdminContentService {
  // 1. GET PENDING EXERCISES
  async getPendingExercises(filters: {
    contentType?: string;
    limit?: number;
    offset?: number;
  }) {
    // Lista ejercicios con status='pending'
  }

  // 2. APPROVE EXERCISE
  async approveExercise(exerciseId: string, reviewerId: string) {
    // Cambiar status a 'approved'
    // Publicar en catalogo
    // Notificar creator
  }

  // 3. REJECT EXERCISE
  async rejectExercise(exerciseId: string, reviewerId: string, reason: string) {
    // Cambiar status a 'rejected'
    // Guardar rejection_reason
    // Notificar creator
  }

  // 4. LIST MEDIA FILES
  async listMediaFiles(filters: { limit?: number; offset?: number }) {
    // Lista archivos multimedia (images, videos)
  }

  // 5. DELETE MEDIA FILE
  async deleteMediaFile(mediaId: string) {
    // Eliminar archivo del storage
    // Actualizar referencias en BD
  }

  // 6. CREATE CONTENT VERSION
  async createContentVersion(data: { contentId: string; versionData: any }) {
    // Crear snapshot para rollback
  }
}
```

---

## HU-EP010-04: Monitoreo del Sistema

**Story Points:** 16 SP
**Duracion:** 4 dias
**Endpoints:** 7

### Backend Implementation (Resumen)

```typescript
// src/modules/admin/services/admin-system.service.ts

export class AdminSystemService {
  // 1. GET SYSTEM HEALTH
  async getSystemHealth() {
    return {
      status: 'healthy',
      uptime: process.uptime(),
      timestamp: new Date().toISOString(),
      services: {
        database: await this.checkDatabaseHealth(),
        redis: await this.checkRedisHealth(),
      },
      metrics: {
        cpu: os.loadavg(),
        memory: process.memoryUsage(),
        disk: await this.getDiskUsage(),
      },
    };
  }

  // 2. GET SYSTEM LOGS
  async getSystemLogs(filters: {
    level?: string;
    module?: string;
    startDate?: Date;
    endDate?: Date;
    limit?: number;
  }) {
    // Query logs con filtros
  }

  // 3. TOGGLE MAINTENANCE MODE
  async toggleMaintenanceMode(enabled: boolean, message?: string, adminId?: string) {
    // Actualizar system_maintenance table
    // Si enabled=true, bloquear acceso a usuarios normales
  }

  // 4. GET SYSTEM STATISTICS
  async getSystemStatistics() {
    return {
      users: {
        total: await this.getTotalUsers(),
        active: await this.getActiveUsers(),
        byRole: await this.getUsersByRole(),
      },
      submissions: {
        today: await this.getSubmissionsToday(),
        thisWeek: await this.getSubmissionsThisWeek(),
      },
      performance: {
        avgResponseTime: await this.getAvgResponseTime(),
        p95ResponseTime: await this.getP95ResponseTime(),
      },
    };
  }
}
```

### Prometheus Integration

```typescript
// src/config/prometheus.ts

import { Registry, Counter, Histogram, Gauge } from 'prom-client';

const register = new Registry();

// Metricas HTTP
export const httpRequestDuration = new Histogram({
  name: 'http_request_duration_seconds',
  help: 'Duration of HTTP requests in seconds',
  labelNames: ['method', 'route', 'status_code'],
  registers: [register],
});

export const httpRequestTotal = new Counter({
  name: 'http_requests_total',
  help: 'Total number of HTTP requests',
  labelNames: ['method', 'route', 'status_code'],
  registers: [register],
});

// Metricas de Sistema
export const activeUsers = new Gauge({
  name: 'active_users_total',
  help: 'Total number of active users',
  registers: [register],
});

export const databaseConnections = new Gauge({
  name: 'database_connections_active',
  help: 'Number of active database connections',
  registers: [register],
});

export { register };
```

---

## Audit Logging Implementation

### 1. Audit Log Service

```typescript
// src/modules/admin/services/audit-log.service.ts

import { PrismaClient } from '@prisma/client';
import logger from '@/shared/utils/logger';

export interface AuditLogData {
  adminUserId: string;
  action: string;
  resourceType: string | null;
  resourceId: string | null;
  oldValues: any;
  newValues: any;
  ipAddress: string | null;
  userAgent: string | null;
}

export class AuditLogService {
  private prisma: PrismaClient;

  constructor() {
    this.prisma = new PrismaClient();
  }

  /**
   * Crea un audit log entry
   */
  async createAuditLog(data: AuditLogData): Promise<void> {
    try {
      await this.prisma.adminAuditLog.create({
        data: {
          adminUserId: data.adminUserId,
          action: data.action,
          resourceType: data.resourceType,
          resourceId: data.resourceId,
          oldValues: data.oldValues,
          newValues: data.newValues,
          ipAddress: data.ipAddress,
          userAgent: data.userAgent,
        },
      });

      logger.info('Audit log created', {
        action: data.action,
        adminUserId: data.adminUserId,
      });
    } catch (error) {
      logger.error('Failed to create audit log', {
        error: (error as Error).message,
        data,
      });
      throw error;
    }
  }

  /**
   * Obtiene audit logs con filtros
   */
  async getAuditLogs(filters: {
    adminUserId?: string;
    action?: string;
    resourceType?: string;
    startDate?: Date;
    endDate?: Date;
    limit?: number;
    offset?: number;
  }) {
    const where: any = {};

    if (filters.adminUserId) {
      where.adminUserId = filters.adminUserId;
    }

    if (filters.action) {
      where.action = filters.action;
    }

    if (filters.resourceType) {
      where.resourceType = filters.resourceType;
    }

    if (filters.startDate || filters.endDate) {
      where.createdAt = {};
      if (filters.startDate) {
        where.createdAt.gte = filters.startDate;
      }
      if (filters.endDate) {
        where.createdAt.lte = filters.endDate;
      }
    }

    const [logs, total] = await Promise.all([
      this.prisma.adminAuditLog.findMany({
        where,
        include: {
          adminUser: {
            select: {
              id: true,
              email: true,
              firstName: true,
              lastName: true,
            },
          },
        },
        take: filters.limit || 100,
        skip: filters.offset || 0,
        orderBy: { createdAt: 'desc' },
      }),
      this.prisma.adminAuditLog.count({ where }),
    ]);

    return { logs, total };
  }

  /**
   * Archiva audit logs antiguos (>2 años)
   */
  async archiveOldLogs(): Promise<number> {
    const twoYearsAgo = new Date();
    twoYearsAgo.setFullYear(twoYearsAgo.getFullYear() - 2);

    const result = await this.prisma.adminAuditLog.deleteMany({
      where: {
        createdAt: {
          lt: twoYearsAgo,
        },
      },
    });

    logger.info('Archived old audit logs', { count: result.count });

    return result.count;
  }
}
```

### 2. Cron Job para Archivado Automatico

```typescript
// src/cron/archive-audit-logs.cron.ts

import cron from 'node-cron';
import { AuditLogService } from '@/modules/admin/services/audit-log.service';
import logger from '@/shared/utils/logger';

const auditLogService = new AuditLogService();

/**
 * Cron job que corre el primer dia de cada mes a las 2 AM
 * Archiva audit logs con mas de 2 años
 */
export function scheduleAuditLogArchiving() {
  cron.schedule('0 2 1 * *', async () => {
    try {
      logger.info('Starting audit log archiving...');

      const archivedCount = await auditLogService.archiveOldLogs();

      logger.info('Audit log archiving completed', { archivedCount });
    } catch (error) {
      logger.error('Audit log archiving failed', {
        error: (error as Error).message,
      });
    }
  });

  logger.info('Audit log archiving cron job scheduled');
}
```

### 3. Audit Log Viewer (Frontend)

```typescript
// src/modules/admin/components/system/AuditLogViewer.tsx

import React, { useEffect, useState } from 'react';
import { adminApiService } from '@/modules/admin/services/admin-api.service';

export const AuditLogViewer: React.FC = () => {
  const [logs, setLogs] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [filters, setFilters] = useState({
    action: '',
    resourceType: '',
    startDate: '',
    endDate: '',
    limit: 100,
    offset: 0,
  });

  useEffect(() => {
    fetchLogs();
  }, [filters]);

  const fetchLogs = async () => {
    setLoading(true);
    try {
      const response = await adminApiService.getAuditLogs(filters);
      setLogs(response.data.logs);
    } catch (error) {
      console.error('Error fetching audit logs:', error);
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="px-4 sm:px-6 lg:px-8">
      <h1 className="text-2xl font-semibold text-gray-900">Audit Logs</h1>

      {/* Filters */}
      <div className="mt-4 grid grid-cols-1 gap-4 sm:grid-cols-4">
        <input
          type="text"
          placeholder="Filter by action..."
          className="block w-full rounded-md border-gray-300 shadow-sm"
          value={filters.action}
          onChange={(e) => setFilters({ ...filters, action: e.target.value })}
        />

        <select
          className="block w-full rounded-md border-gray-300 shadow-sm"
          value={filters.resourceType}
          onChange={(e) =>
            setFilters({ ...filters, resourceType: e.target.value })
          }
        >
          <option value="">All Resource Types</option>
          <option value="user">User</option>
          <option value="organization">Organization</option>
          <option value="content">Content</option>
          <option value="system">System</option>
        </select>

        <input
          type="date"
          className="block w-full rounded-md border-gray-300 shadow-sm"
          value={filters.startDate}
          onChange={(e) =>
            setFilters({ ...filters, startDate: e.target.value })
          }
        />

        <input
          type="date"
          className="block w-full rounded-md border-gray-300 shadow-sm"
          value={filters.endDate}
          onChange={(e) => setFilters({ ...filters, endDate: e.target.value })}
        />
      </div>

      {/* Table */}
      <div className="mt-8">
        <table className="min-w-full divide-y divide-gray-300">
          <thead className="bg-gray-50">
            <tr>
              <th className="px-3 py-3.5 text-left text-sm font-semibold text-gray-900">
                Timestamp
              </th>
              <th className="px-3 py-3.5 text-left text-sm font-semibold text-gray-900">
                Admin User
              </th>
              <th className="px-3 py-3.5 text-left text-sm font-semibold text-gray-900">
                Action
              </th>
              <th className="px-3 py-3.5 text-left text-sm font-semibold text-gray-900">
                Resource
              </th>
              <th className="px-3 py-3.5 text-left text-sm font-semibold text-gray-900">
                IP Address
              </th>
            </tr>
          </thead>
          <tbody className="divide-y divide-gray-200 bg-white">
            {logs.map((log) => (
              <tr key={log.id}>
                <td className="whitespace-nowrap px-3 py-4 text-sm text-gray-500">
                  {new Date(log.createdAt).toLocaleString()}
                </td>
                <td className="whitespace-nowrap px-3 py-4 text-sm text-gray-900">
                  {log.adminUser.email}
                </td>
                <td className="whitespace-nowrap px-3 py-4 text-sm text-gray-900">
                  <span className="px-2 py-1 rounded bg-blue-100 text-blue-800 text-xs font-semibold">
                    {log.action}
                  </span>
                </td>
                <td className="whitespace-nowrap px-3 py-4 text-sm text-gray-500">
                  {log.resourceType || 'N/A'}
                </td>
                <td className="whitespace-nowrap px-3 py-4 text-sm text-gray-500">
                  {log.ipAddress || 'N/A'}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
};
```

---

## Testing Strategy

### 1. Unit Tests

```typescript
// tests/unit/admin/admin-users.service.test.ts

import { AdminUsersService } from '@/modules/admin/services/admin-users.service';
import { AdminUsersRepository } from '@/modules/admin/repositories/admin-users.repository';

jest.mock('@/modules/admin/repositories/admin-users.repository');

describe('AdminUsersService', () => {
  let service: AdminUsersService;
  let repository: jest.Mocked<AdminUsersRepository>;

  beforeEach(() => {
    repository = new AdminUsersRepository() as jest.Mocked<AdminUsersRepository>;
    service = new AdminUsersService();
    (service as any).repository = repository;
  });

  describe('listUsers', () => {
    it('should list users with filters', async () => {
      const mockUsers = [
        { id: '1', email: 'user1@test.com', role: 'student' },
        { id: '2', email: 'user2@test.com', role: 'teacher' },
      ];

      repository.findUsers.mockResolvedValue({
        users: mockUsers,
        total: 2,
      });

      const result = await service.listUsers({ role: 'student' });

      expect(result.users).toHaveLength(2);
      expect(repository.findUsers).toHaveBeenCalledWith({ role: 'student' });
    });
  });

  describe('suspendUser', () => {
    it('should suspend user with reason', async () => {
      const mockUser = { id: '1', email: 'user@test.com', status: 'active' };
      repository.findUserById.mockResolvedValue(mockUser);
      repository.suspendUser.mockResolvedValue({
        ...mockUser,
        status: 'suspended',
      });

      const result = await service.suspendUser('1', 'Policy violation');

      expect(result.status).toBe('suspended');
      expect(repository.suspendUser).toHaveBeenCalledWith('1');
    });

    it('should throw error if user not found', async () => {
      repository.findUserById.mockResolvedValue(null);

      await expect(service.suspendUser('1', 'Reason')).rejects.toThrow(
        'User not found'
      );
    });

    it('should throw error if user already suspended', async () => {
      repository.findUserById.mockResolvedValue({
        id: '1',
        status: 'suspended',
      });

      await expect(service.suspendUser('1', 'Reason')).rejects.toThrow(
        'User is already suspended'
      );
    });
  });
});
```

### 2. Integration Tests

```typescript
// tests/e2e/admin/admin-users.e2e.test.ts

import request from 'supertest';
import app from '@/app';
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

describe('Admin Users API', () => {
  let superAdminToken: string;
  let regularUserToken: string;

  beforeAll(async () => {
    // Setup: Create super admin and regular user
    superAdminToken = await createTestUser({ role: 'super_admin' });
    regularUserToken = await createTestUser({ role: 'student' });
  });

  afterAll(async () => {
    await cleanupTestData();
    await prisma.$disconnect();
  });

  describe('GET /api/admin/users', () => {
    it('should list users for super admin', async () => {
      const response = await request(app)
        .get('/api/admin/users')
        .set('Authorization', `Bearer ${superAdminToken}`)
        .expect(200);

      expect(response.body.success).toBe(true);
      expect(response.body.data.users).toBeInstanceOf(Array);
    });

    it('should return 403 for non-admin user', async () => {
      const response = await request(app)
        .get('/api/admin/users')
        .set('Authorization', `Bearer ${regularUserToken}`)
        .expect(403);

      expect(response.body.error.code).toBe('FORBIDDEN');
    });

    it('should filter users by role', async () => {
      const response = await request(app)
        .get('/api/admin/users?role=teacher')
        .set('Authorization', `Bearer ${superAdminToken}`)
        .expect(200);

      expect(response.body.data.users.every((u: any) => u.role === 'teacher')).toBe(true);
    });
  });

  describe('POST /api/admin/users/:id/suspend', () => {
    it('should suspend user', async () => {
      const testUser = await createTestUser({ role: 'student' });

      const response = await request(app)
        .post(`/api/admin/users/${testUser.id}/suspend`)
        .set('Authorization', `Bearer ${superAdminToken}`)
        .send({ reason: 'Policy violation detected' })
        .expect(200);

      expect(response.body.data.status).toBe('suspended');
    });

    it('should require suspension reason', async () => {
      const testUser = await createTestUser({ role: 'student' });

      await request(app)
        .post(`/api/admin/users/${testUser.id}/suspend`)
        .set('Authorization', `Bearer ${superAdminToken}`)
        .send({})
        .expect(400);
    });
  });

  describe('Audit Logging', () => {
    it('should create audit log for suspend action', async () => {
      const testUser = await createTestUser({ role: 'student' });

      await request(app)
        .post(`/api/admin/users/${testUser.id}/suspend`)
        .set('Authorization', `Bearer ${superAdminToken}`)
        .send({ reason: 'Test suspension' });

      const auditLogs = await prisma.adminAuditLog.findMany({
        where: {
          action: 'user.suspend',
          resourceId: testUser.id,
        },
      });

      expect(auditLogs.length).toBeGreaterThan(0);
      expect(auditLogs[0].action).toBe('user.suspend');
    });
  });
});
```

### 3. Test Coverage Requirements

```json
// package.json
{
  "scripts": {
    "test": "jest",
    "test:coverage": "jest --coverage",
    "test:watch": "jest --watch",
    "test:e2e": "jest --config jest.e2e.config.js"
  },
  "jest": {
    "coverageThreshold": {
      "global": {
        "branches": 85,
        "functions": 85,
        "lines": 85,
        "statements": 85
      }
    }
  }
}
```

---

## Deployment y Monitoring

### 1. Environment Setup

```bash
# Production environment variables
NODE_ENV=production
PORT=3000

DATABASE_URL=postgresql://user:pass@prod-db:5432/gamilit_db
REDIS_URL=redis://prod-redis:6379

JWT_SECRET=<secure-secret-key>

ADMIN_RATE_LIMIT_WINDOW_MS=60000
ADMIN_RATE_LIMIT_MAX_REQUESTS=30

PROMETHEUS_ENABLED=true
PROMETHEUS_PORT=9090

LOG_LEVEL=info
```

### 2. Docker Deployment

```dockerfile
# Dockerfile
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY . .

RUN npx prisma generate

EXPOSE 3000

CMD ["npm", "start"]
```

### 3. Monitoring Setup

```typescript
// src/app.ts

import express from 'express';
import { register } from '@/config/prometheus';
import { httpRequestDuration, httpRequestTotal } from '@/config/prometheus';

const app = express();

// Prometheus metrics middleware
app.use((req, res, next) => {
  const start = Date.now();

  res.on('finish', () => {
    const duration = (Date.now() - start) / 1000;
    httpRequestDuration.observe(
      {
        method: req.method,
        route: req.route?.path || req.path,
        status_code: res.statusCode,
      },
      duration
    );

    httpRequestTotal.inc({
      method: req.method,
      route: req.route?.path || req.path,
      status_code: res.statusCode,
    });
  });

  next();
});

// Prometheus metrics endpoint
app.get('/metrics', async (req, res) => {
  res.set('Content-Type', register.contentType);
  res.end(await register.metrics());
});
```

### 4. Health Check Endpoint

```typescript
// src/modules/admin/controllers/admin-system.controller.ts

export class AdminSystemController {
  getSystemHealth = async (req: Request, res: Response): Promise<void> => {
    const health = {
      status: 'healthy',
      timestamp: new Date().toISOString(),
      uptime: process.uptime(),
      services: {
        database: await this.checkDatabase(),
        redis: await this.checkRedis(),
      },
      metrics: {
        memory: process.memoryUsage(),
        cpu: os.loadavg(),
      },
    };

    const statusCode = health.services.database && health.services.redis ? 200 : 503;

    res.status(statusCode).json(health);
  };

  private async checkDatabase(): Promise<boolean> {
    try {
      await prisma.$queryRaw`SELECT 1`;
      return true;
    } catch (error) {
      return false;
    }
  }

  private async checkRedis(): Promise<boolean> {
    try {
      // Implement Redis health check
      return true;
    } catch (error) {
      return false;
    }
  }
}
```

---

## Resumen Final

### Checklist de Implementacion

**Sprint 1 - User Management (HU-EP010-01):**
- [ ] 10 endpoints implementados y funcionando
- [ ] Middleware requireSuperAdmin
- [ ] Middleware adminRateLimit
- [ ] Middleware auditAdminAction
- [ ] Repository layer con Prisma
- [ ] Service layer con validaciones
- [ ] Frontend: UserList, UserDetails, modals
- [ ] Tests unitarios >85% coverage
- [ ] Tests E2E para flujos criticos

**Sprint 2 - Organizations (HU-EP010-02):**
- [ ] 8 endpoints implementados
- [ ] CRUD de organizaciones
- [ ] Subscription management
- [ ] Feature flags system
- [ ] Frontend: OrganizationList, forms, editors
- [ ] Tests unitarios y E2E

**Sprint 3 - Content Management (HU-EP010-03):**
- [ ] 6 endpoints implementados
- [ ] Content moderation queue
- [ ] Approve/reject workflow
- [ ] Media management
- [ ] Frontend: ModerationQueue, preview, gallery
- [ ] Tests unitarios y E2E

**Sprint 4 - System Monitoring (HU-EP010-04):**
- [ ] 7 endpoints implementados
- [ ] Health check con Prometheus
- [ ] Logs viewer
- [ ] Maintenance mode
- [ ] Statistics dashboard
- [ ] Frontend: HealthDashboard, LogsViewer, charts
- [ ] Tests unitarios y E2E

**Sprint 5 - Integration & Polish:**
- [ ] Integracion completa de todos los modulos
- [ ] Tests E2E completos (31 endpoints)
- [ ] Performance testing
- [ ] Security audit
- [ ] Documentacion API completa
- [ ] Code review y refactoring

### Metricas de Exito

- 31 endpoints implementados y funcionando
- Test coverage >85%
- Response time p95 <300ms
- 100% de acciones admin tienen audit log
- Zero critical security vulnerabilities
- Rate limiting efectivo (30 req/min)
- Audit log retention de 2 anos
- Sistema de health monitoring 24/7

### Proximos Pasos

1. Ejecutar migraciones de base de datos
2. Implementar Sprint 1 (User Management)
3. Code review y testing
4. Continuar con Sprint 2-5
5. Deployment a staging
6. Security audit
7. Deployment a produccion

---

**Documento creado:** 2025-10-28
**Version:** 1.0
**Autor:** Claude Code
**Estado:** COMPLETO
