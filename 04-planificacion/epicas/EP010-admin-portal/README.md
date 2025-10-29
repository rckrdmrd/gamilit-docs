# EP010: Admin Portal

## Resumen Ejecutivo

**Épica:** EP010 - Admin Portal
**Prioridad:** Alta (P1)
**Estado:** NOT STARTED
**Owner:** TBD
**Versión:** 1.0
**Fecha Creación:** 2025-10-28

### Métricas Clave

| Métrica | Valor |
|---------|-------|
| **Story Points Totales** | 70 SP |
| **Historias de Usuario** | 4 historias |
| **Endpoints API** | 31 endpoints |
| **Duración Estimada** | 2.5 semanas (5 sprints) |
| **Equipo Requerido** | 2 Backend + 1 Frontend |
| **Presupuesto** | $10,500 USD |
| **Dependencias** | EP001 (Auth), EP005 (Partial Admin) |

### Objetivos de la Épica

Implementar el portal completo de administración del sistema que permita:

1. **Gestión de Usuarios (User Management):** CRUD de usuarios, suspender/activar, reset password, activity logs
2. **Gestión de Organizaciones:** CRUD de organizaciones, subscriptions, feature flags
3. **Gestión de Contenido:** Aprobar/rechazar ejercicios, gestionar multimedia, versiones de contenido
4. **Monitoreo del Sistema:** Health checks, logs, statistics, maintenance mode

### Valor de Negocio

- **Impacto:** CRÍTICO - Sin Admin Portal, no hay forma de gestionar usuarios, organizaciones ni monitorear el sistema
- **ROI Estimado:** Muy Alto - Reduce tiempo de administración manual en 95%
- **Usuarios Afectados:** Super admins (rol crítico para operaciones)
- **Dependencia de Fase 2:** Esta épica cubre 31 endpoints documentados en Fase 2 que NO tienen épica completa (EP005 solo cubre 40%)

---

## Historias de Usuario

### HU-EP010-01: Gestión de Usuarios (20 SP)
**Como** super admin
**Quiero** gestionar usuarios del sistema (CRUD, suspender, activar, reset password)
**Para** mantener control sobre accesos, seguridad y resolución de problemas de usuarios

**Endpoints (10):**
- GET /api/admin/users
- GET /api/admin/users/:id
- PATCH /api/admin/users/:id
- DELETE /api/admin/users/:id (soft delete)
- POST /api/admin/users/:id/suspend
- POST /api/admin/users/:id/unsuspend
- POST /api/admin/users/:id/activate
- POST /api/admin/users/:id/deactivate
- POST /api/admin/users/:id/reset-password
- GET /api/admin/users/:id/activity

**Valor:** Control total sobre usuarios, seguridad, resolución de problemas.

---

### HU-EP010-02: Gestión de Organizaciones (18 SP)
**Como** super admin
**Quiero** gestionar organizaciones/escuelas y sus subscripciones
**Para** controlar features, billing y acceso de instituciones educativas

**Endpoints (8):**
- GET /api/admin/organizations
- GET /api/admin/organizations/:id
- POST /api/admin/organizations
- PUT /api/admin/organizations/:id
- DELETE /api/admin/organizations/:id
- GET /api/admin/organizations/:id/users
- PATCH /api/admin/organizations/:id/subscription
- PATCH /api/admin/organizations/:id/features

**Valor:** Gestión de clientes institucionales, control de features, billing.

---

### HU-EP010-03: Gestión de Contenido (16 SP)
**Como** super admin o content moderator
**Quiero** revisar y aprobar contenido creado por profesores/comunidad
**Para** mantener calidad y seguridad del contenido de la plataforma

**Endpoints (6):**
- GET /api/admin/content/exercises/pending
- POST /api/admin/content/exercises/:id/approve
- POST /api/admin/content/exercises/:id/reject
- GET /api/admin/content/media
- DELETE /api/admin/content/media/:id
- POST /api/admin/content/version

**Valor:** Control de calidad de contenido, seguridad, moderación.

---

### HU-EP010-04: Monitoreo y Sistema (16 SP)
**Como** super admin o system operator
**Quiero** monitorear la salud del sistema y gestionar configuraciones operativas
**Para** asegurar uptime, detectar problemas y realizar mantenimiento

**Endpoints (7):**
- GET /api/admin/system/health
- GET /api/admin/system/users (alternativo)
- PATCH /api/admin/system/users/:id/role
- PATCH /api/admin/system/users/:id/status
- GET /api/admin/system/logs
- POST /api/admin/system/maintenance
- GET /api/admin/system/statistics

**Valor:** Uptime del sistema, detección temprana de problemas, mantenimiento.

---

## Arquitectura Técnica

### Stack Backend
- **Framework:** Node.js + TypeScript + Express
- **Database:** PostgreSQL 16
- **ORM:** Prisma (preferido) o TypeORM
- **Validación:** Joi o Zod
- **Authentication:** JWT (reusa EP001)
- **Audit Logging:** Winston + PostgreSQL audit table
- **Monitoring:** Prometheus metrics (health endpoint)

### Stack Frontend
- **Framework:** React + TypeScript
- **State Management:** Zustand
- **UI Library:** Tailwind CSS + shadcn/ui
- **Admin Dashboard:** React Admin o custom dashboard
- **Tables:** TanStack Table (react-table v8)
- **Charts:** Recharts (para statistics)

### Security Requirements

**Rol Requerido:** `super_admin` (más restrictivo que teacher/student)
**Rate Limiting:** 30 requests/min (más restrictivo que general API)
**Audit Logging:** Todas las acciones admin se loguean automáticamente

**Middleware Stack:**
```typescript
[
  authenticateJWT,        // Verifica JWT válido
  requireSuperAdmin,      // Verifica role = 'super_admin'
  adminRateLimit,         // 30 req/min
  auditAdminAction        // Log automático de acción
]
```

### Schemas de Base de Datos

#### Tablas Requeridas

```sql
-- Admin audit log
CREATE TABLE admin_audit_log (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  admin_user_id UUID NOT NULL REFERENCES auth.users(id),
  action VARCHAR(100) NOT NULL,  -- 'user.suspend', 'org.create', etc.
  resource_type VARCHAR(50),     -- 'user', 'organization', etc.
  resource_id UUID,
  old_values JSONB,
  new_values JSONB,
  ip_address INET,
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Organizations/Schools
CREATE TABLE organizations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(255) NOT NULL,
  type VARCHAR(50),              -- 'school', 'district', 'enterprise'
  contact_email VARCHAR(255),
  contact_phone VARCHAR(50),
  address TEXT,
  subscription_tier VARCHAR(50), -- 'free', 'basic', 'premium', 'enterprise'
  subscription_status VARCHAR(50), -- 'active', 'suspended', 'cancelled'
  subscription_start_date DATE,
  subscription_end_date DATE,
  max_users INTEGER,
  feature_flags JSONB,           -- { "advanced_analytics": true, "api_access": false }
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- User organizations (many-to-many)
CREATE TABLE user_organizations (
  user_id UUID REFERENCES auth.users(id),
  organization_id UUID REFERENCES organizations(id),
  role VARCHAR(50),              -- 'admin', 'teacher', 'student'
  joined_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (user_id, organization_id)
);

-- Content moderation queue
CREATE TABLE content_moderation_queue (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  content_type VARCHAR(50),      -- 'exercise', 'lesson', 'quiz'
  content_id UUID NOT NULL,
  creator_id UUID REFERENCES auth.users(id),
  status VARCHAR(50) DEFAULT 'pending', -- 'pending', 'approved', 'rejected'
  reviewed_by UUID REFERENCES auth.users(id),
  reviewed_at TIMESTAMP,
  rejection_reason TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);

-- System maintenance
CREATE TABLE system_maintenance (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  is_maintenance_mode BOOLEAN DEFAULT false,
  maintenance_message TEXT,
  started_by UUID REFERENCES auth.users(id),
  started_at TIMESTAMP,
  ended_at TIMESTAMP
);
```

---

## Roadmap y Sprints

### Sprint 1 (Semana 1) - User Management (20 SP)
**Duración:** 6 días
**Equipo:** 1 Backend Dev + 1 Frontend Dev

**Tareas Backend:**
- [ ] Implementar GET /api/admin/users con filtros avanzados (3 SP)
- [ ] Implementar GET/PATCH/DELETE /api/admin/users/:id (3 SP)
- [ ] Implementar suspend/unsuspend/activate/deactivate (4 SP)
- [ ] Implementar reset-password y activity log (3 SP)
- [ ] Middleware requireSuperAdmin (1 SP)
- [ ] Audit logging (2 SP)
- [ ] Tests unitarios (2 SP)
- [ ] Tests E2E (2 SP)

**Tareas Frontend:**
- [ ] Componente UserList con filtros (3 SP)
- [ ] Componente UserDetails con actions (3 SP)
- [ ] Modals de confirmación (suspend, delete) (2 SP)
- [ ] Activity log viewer (2 SP)
- [ ] Tests componentes (2 SP)

### Sprint 2 (Semana 1-2) - Organizations Management (18 SP)
**Duración:** 5 días
**Equipo:** 1 Backend Dev + 1 Frontend Dev

**Tareas Backend:**
- [ ] Implementar CRUD organizations (4 SP)
- [ ] Implementar GET /organizations/:id/users (2 SP)
- [ ] Implementar PATCH subscription y features (3 SP)
- [ ] Lógica de feature flags (2 SP)
- [ ] Tests unitarios (2 SP)
- [ ] Tests E2E (2 SP)

**Tareas Frontend:**
- [ ] Componente OrganizationList (2 SP)
- [ ] Formulario Create/Edit Organization (3 SP)
- [ ] Subscription management UI (2 SP)
- [ ] Feature flags editor (2 SP)
- [ ] Tests componentes (2 SP)

### Sprint 3 (Semana 2) - Content Management (16 SP)
**Duración:** 4 días
**Equipo:** 1 Backend Dev + 1 Frontend Dev

**Tareas Backend:**
- [ ] Implementar GET pending exercises (2 SP)
- [ ] Implementar approve/reject endpoints (3 SP)
- [ ] Implementar media management (3 SP)
- [ ] Implementar content versioning (2 SP)
- [ ] Tests unitarios (2 SP)
- [ ] Tests E2E (2 SP)

**Tareas Frontend:**
- [ ] Componente ContentModerationQueue (3 SP)
- [ ] Preview de ejercicios (2 SP)
- [ ] Approve/Reject UI (2 SP)
- [ ] Media gallery (2 SP)
- [ ] Tests componentes (2 SP)

### Sprint 4 (Semana 2-3) - System Monitoring (16 SP)
**Duración:** 4 días
**Equipo:** 1 Backend Dev + 1 Frontend Dev

**Tareas Backend:**
- [ ] Implementar GET /system/health con Prometheus metrics (3 SP)
- [ ] Implementar GET /system/logs con filtros (3 SP)
- [ ] Implementar POST /system/maintenance (2 SP)
- [ ] Implementar GET /system/statistics (dashboard data) (3 SP)
- [ ] Tests unitarios (2 SP)
- [ ] Tests E2E (2 SP)

**Tareas Frontend:**
- [ ] Dashboard de health metrics (3 SP)
- [ ] Logs viewer con filtros (3 SP)
- [ ] Maintenance mode toggle (2 SP)
- [ ] Statistics dashboard con charts (3 SP)
- [ ] Tests componentes (2 SP)

### Sprint 5 (Semana 3) - Integration & Polish (Incluido en 70 SP)
**Duración:** 3 días
**Equipo:** 2 Backend Devs + 1 Frontend Dev

**Tareas:**
- [ ] Integración completa de todos los módulos (3 SP)
- [ ] Tests E2E completos (31 endpoints) (3 SP)
- [ ] Performance testing (2 SP)
- [ ] Security audit (role-based access) (2 SP)
- [ ] Documentación final API (2 SP)
- [ ] Code review y refactoring (2 SP)
- [ ] Bug fixing (2 SP)

---

## Dependencias

### Dependencias Bloqueantes
1. **EP001 (Auth System):** REQUIRED - Necesita JWT authentication y role='super_admin'
2. **Database Schema:** REQUIRED - Tablas users, organizations deben existir

### Dependencias Opcionales
1. **EP005 (Admin Module Partial):** Reemplaza/completa - EP005 solo cubre 40% de endpoints Admin
2. **Prometheus:** Nice to have - Para health metrics avanzadas

### Riesgos y Mitigación

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Conflicto con EP005 | Alta | Medio | Revisar EP005, merge endpoints, evitar duplicados |
| Security vulnerabilities | Media | Crítico | Security audit, code review exhaustivo, rate limiting estricto |
| Audit log performance | Media | Medio | Indexes en admin_audit_log, considerar archiving de logs antiguos |
| Feature flags complexity | Baja | Medio | Usar librería establecida (LaunchDarkly, Unleash, o custom simple) |

---

## Métricas de Éxito

### KPIs Técnicos
- ✓ 31 endpoints implementados y funcionando
- ✓ Test coverage >85% (mayor exigencia por ser admin)
- ✓ Response time p95 <300ms
- ✓ 100% de acciones admin tienen audit log
- ✓ Zero critical security vulnerabilities
- ✓ Rate limiting efectivo (30 req/min)

### KPIs de Negocio
- ✓ 100% de super admins pueden gestionar usuarios
- ✓ Tiempo de gestión de usuario: <2 minutos
- ✓ Tiempo de moderación de contenido: <5 minutos
- ✓ System health monitoring 24/7 funcional
- ✓ >90% satisfaction rate de super admins

### Métricas de Performance
- Response time promedio: <150ms
- Response time p95: <300ms
- Throughput: >500 req/s
- Error rate: <0.05%
- Uptime: >99.95%

---

## Presupuesto Detallado

### Costos de Desarrollo

**Backend Development:**
- Sprint 1 (User Management): 20 SP × $75/SP = $1,500
- Sprint 2 (Organizations): 18 SP × $75/SP = $1,350
- Sprint 3 (Content): 16 SP × $75/SP = $1,200
- Sprint 4 (System): 16 SP × $75/SP = $1,200
- **Subtotal Backend:** $5,250

**Frontend Development:**
- Sprint 1-4 (Admin UI): 30 SP × $75/SP = $2,250
- **Subtotal Frontend:** $2,250

**Testing & QA:**
- Unit tests: 8 SP × $75/SP = $600
- Integration tests: 6 SP × $75/SP = $450
- E2E tests: 5 SP × $75/SP = $375
- Security audit: 3 SP × $75/SP = $225
- **Subtotal Testing:** $1,650

**DevOps & Infrastructure:**
- Audit logging setup: 2 SP × $75/SP = $150
- Monitoring setup (Prometheus): 2 SP × $75/SP = $150
- **Subtotal DevOps:** $300

**Project Management:**
- Planning & coordination: 5% = $437
- **Subtotal PM:** $437

**Contingencia (10%):** $958

**TOTAL PRESUPUESTO:** $10,845 ≈ **$10,500 USD**

---

## Notas de Implementación

### Mejores Prácticas

1. **Security First (Crítico para Admin):**
   - Siempre verificar role='super_admin' antes de cualquier operación
   - Implementar rate limiting estricto (30 req/min vs 100 para usuarios normales)
   - Audit logging automático en TODAS las acciones (middleware auditAdminAction)
   - Input validation exhaustiva (Joi/Zod)
   - IP whitelisting opcional para super admins (configuración)

2. **Audit Logging:**
   - Toda acción admin debe registrarse en admin_audit_log
   - Incluir: admin_user_id, action, resource_type, resource_id, old_values, new_values, ip_address, user_agent
   - Retention policy: 2 años (cumplimiento regulatorio)
   - Archiving automático de logs >1 año

3. **Performance:**
   - Paginación obligatoria en listados (max 100 items por página)
   - Indexes en tablas admin_audit_log, organizations, user_organizations
   - Cache de statistics (TTL: 5 minutos)
   - Lazy loading en frontend

4. **Feature Flags:**
```typescript
interface OrganizationFeatureFlags {
  advanced_analytics: boolean;
  api_access: boolean;
  custom_branding: boolean;
  sso_integration: boolean;
  unlimited_storage: boolean;
  priority_support: boolean;
}
```

5. **Code Quality:**
   - TypeScript strict mode
   - ESLint + Prettier
   - Code review obligatorio (2 approvals + security review)
   - Conventional commits
   - Zero TODOs críticos en producción

### Middleware Implementation

```typescript
// middleware/requireSuperAdmin.ts
export const requireSuperAdmin = (req: Request, res: Response, next: NextFunction) => {
  if (req.user?.role !== 'super_admin') {
    return res.status(403).json({
      success: false,
      error: {
        code: 'FORBIDDEN',
        message: 'Super admin role required',
      },
    });
  }
  next();
};

// middleware/auditAdminAction.ts
export const auditAdminAction = (action: string) => {
  return async (req: Request, res: Response, next: NextFunction) => {
    const oldValues = await getResourceState(req); // Before modification

    // Proxy res.json to capture response
    const originalJson = res.json.bind(res);
    res.json = (body: any) => {
      if (res.statusCode >= 200 && res.statusCode < 300) {
        auditLogService.create({
          admin_user_id: req.user.id,
          action,
          resource_type: extractResourceType(req.path),
          resource_id: extractResourceId(req.params),
          old_values: oldValues,
          new_values: body.data || null,
          ip_address: req.ip,
          user_agent: req.headers['user-agent'],
        });
      }
      return originalJson(body);
    };

    next();
  };
};
```

### Referencias de Documentación

- **API Spec:** `/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md` (líneas 2131-2187)
- **Database Schema:** `/docs/03-desarrollo/base-de-datos/schemas/`
- **Fase 2 Report:** `/docs/projects/glit-analisys/05-REPORTE-FINAL-FASE-2-DOCUMENTACION.md`
- **EP005 (Partial Admin):** `/docs/04-planificacion/epicas/EP005-admin-module/` (revisar para merge)

---

## Aprobaciones

| Rol | Nombre | Fecha | Firma |
|-----|--------|-------|-------|
| Product Owner | TBD | - | - |
| Tech Lead | TBD | - | - |
| Security Lead | TBD | - | - |
| Backend Lead | TBD | - | - |
| Frontend Lead | TBD | - | - |

---

**Última actualización:** 2025-10-28
**Versión:** 1.0
**Estado:** DRAFT - Pendiente aprobación y merge con EP005
