# US-002-05: Aislamiento Seguro Multi-Tenant

**Épica**: [EP-002 Authentication](../EP002-authentication.md)
**ID**: US-002-05
**Título**: Implementación de Seguridad Multi-Tenant con Row-Level Security
**Estado**: 📋 Pendiente
**Responsable**: Security Specialist / Backend Developer
**Fecha Creación**: 2025-10-28
**Última Actualización**: 2025-10-28

---

## Historia de Usuario

**Como** administrador de institución educativa,
**Quiero** garantizar el aislamiento completo de datos entre diferentes instituciones/tenants,
**Para** asegurar la privacidad de datos sensibles, cumplir con regulaciones de protección de datos y prevenir accesos no autorizados entre organizaciones.

---

## Valor de Negocio

### Impacto Directo
- **Compliance**: Cumplimiento con GDPR, FERPA, y regulaciones locales de privacidad de datos educativos
- **Confianza del Cliente**: Las instituciones pueden confiar que sus datos están completamente aislados
- **Prevención de Brechas**: Arquitectura de seguridad que previene accesos cruzados entre tenants
- **Escalabilidad Segura**: Permite onboarding de nuevos clientes sin comprometer seguridad

### Métricas de Éxito
- 100% de queries con tenant isolation automático
- 0 casos de acceso cruzado entre tenants en tests de penetración
- Tiempo de validación de tenant < 5ms por request
- Cobertura de tests de aislamiento >= 95%

---

## Criterios de Aceptación

### 1. PostgreSQL Row-Level Security (RLS)
- [ ] Políticas RLS implementadas en todas las tablas de autenticación:
  - `auth.users` - filtrado por tenant_id
  - `auth.sessions` - filtrado por user.tenant_id
  - `auth.permissions` - filtrado por role.tenant_id
  - `auth.roles` - filtrado por tenant_id
  - `auth.audit_logs` - filtrado por tenant_id
- [ ] RLS habilitado con `ALTER TABLE ... ENABLE ROW LEVEL SECURITY`
- [ ] Políticas separadas para SELECT, INSERT, UPDATE, DELETE
- [ ] Documentación de todas las políticas RLS creadas

### 2. Función de Contexto de Tenant
- [ ] Función `set_tenant_context(tenant_uuid)` implementada en PostgreSQL
- [ ] Contexto almacenado en `current_setting('app.tenant_id', true)`
- [ ] Validación de tenant_uuid (existencia, estado activo)
- [ ] Logging de cambios de contexto para auditoría
- [ ] Performance: Establecimiento de contexto < 2ms

### 3. Middleware de Validación de Tenant
- [ ] Middleware Express/Fastify que intercepta todas las requests
- [ ] Extracción de tenant_id desde header `X-Tenant-ID`
- [ ] Validación de tenant:
  - Tenant existe en base de datos
  - Tenant está activo (no suspendido)
  - Usuario tiene permiso para acceder a ese tenant
- [ ] Inyección automática de tenant_context en conexión de base de datos
- [ ] Respuesta 403 Forbidden si tenant inválido o no autorizado
- [ ] Logging de todas las validaciones de tenant

### 4. Usuario de Base de Datos Sin Privilegios de Bypass
- [ ] Usuario de aplicación creado sin privilege `BYPASSRLS`:
  ```sql
  CREATE USER app_user WITH PASSWORD 'secure_password';
  GRANT CONNECT ON DATABASE gamilit TO app_user;
  -- NO GRANT BYPASSRLS
  ```
- [ ] Permisos mínimos necesarios otorgados (SELECT, INSERT, UPDATE, DELETE en tablas específicas)
- [ ] Usuario superadmin separado solo para migraciones
- [ ] Documentación de separación de usuarios y sus roles

### 5. Prevención de Acceso Cruzado
- [ ] Suite de tests automatizados:
  - Test: Usuario de tenant A no puede ver datos de tenant B
  - Test: Sesión de tenant A no puede modificar datos de tenant B
  - Test: Roles de tenant A no visibles para tenant B
  - Test: Audit logs completamente aislados por tenant
  - Test: Intentos de SQL injection para bypass de tenant
- [ ] 100% de tests de aislamiento pasando
- [ ] Tests de penetración documentados y aprobados
- [ ] Validación en CI/CD pipeline (tests fallan si hay breach)

### 6. Inyección Automática de Tenant ID
- [ ] ORM configurado para inyectar tenant_id automáticamente:
  - Prisma/TypeORM middleware para set_tenant_context
  - Todos los queries automáticamente filtrados
  - Imposibilidad de omitir filtro de tenant sin permisos especiales
- [ ] Validación de inyección en queries generados
- [ ] Tests de verificación de inyección automática

### 7. UI de Selección de Tenant (Admin Panel)
- [ ] Dropdown de selección de tenant en dashboard de admin
- [ ] Solo admins con permiso `manage:tenants` pueden cambiar tenant
- [ ] Indicador visual claro de tenant actual (header, badge)
- [ ] Confirmación requerida al cambiar de tenant
- [ ] Logging de cambios de tenant en audit trail

### 8. Logging de Auditoría de Accesos
- [ ] Todos los accesos a datos de tenant registrados en `auth.audit_logs`
- [ ] Campos: timestamp, user_id, tenant_id, action, resource, ip_address
- [ ] Detección de intentos de acceso cruzado (logged como security events)
- [ ] Dashboard de auditoría filtrable por tenant
- [ ] Retención de logs: 7 años (compliance)

### 9. Validación de Integridad
- [ ] Script de validación que verifica:
  - No existen registros sin tenant_id (excepto tablas globales)
  - No existen foreign keys que crucen tenants
  - RLS está habilitado en todas las tablas críticas
- [ ] Ejecución automática en CI/CD
- [ ] Alertas si se detectan inconsistencias

### 10. Documentación de Seguridad
- [ ] Documento de arquitectura multi-tenant
- [ ] Guía de desarrollo: cómo agregar nuevas tablas con RLS
- [ ] Runbook de respuesta a incidentes de acceso cruzado
- [ ] Checklist de seguridad para code reviews

---

## Definition of Done

### Implementación Técnica
- [x] Políticas RLS creadas y habilitadas en todas las tablas de autenticación
- [x] Función `set_tenant_context()` implementada y probada
- [x] Middleware de validación de tenant deployado
- [x] Usuario de base de datos sin BYPASSRLS configurado

### Testing y Validación
- [x] Suite completa de tests de aislamiento (>50 test cases)
- [x] 100% de tests de prevención de acceso cruzado pasando
- [x] Tests de penetración ejecutados y documentados
- [x] Performance tests: validación de tenant < 5ms

### Seguridad y Compliance
- [x] Security review aprobado por equipo de seguridad
- [x] Compliance review para GDPR/FERPA completado
- [x] Audit logging completo y verificado
- [x] Validación de integridad pasando en CI/CD

### Documentación
- [x] Arquitectura multi-tenant documentada
- [x] Guías de desarrollo actualizadas
- [x] Runbook de incidentes creado
- [x] Code reviews con checklist de seguridad

### Deployment
- [x] Migración de base de datos ejecutada en staging
- [x] Validación en staging: 0 accesos cruzados detectados
- [x] Rollback plan documentado y probado
- [x] Deployment a producción exitoso con monitoreo activo

---

## Notas Técnicas

### Ejemplo de Política RLS

```sql
-- Habilitar RLS en tabla users
ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

-- Política para SELECT: solo ver usuarios del mismo tenant
CREATE POLICY tenant_isolation_select ON auth.users
  FOR SELECT
  USING (tenant_id = current_setting('app.tenant_id', true)::uuid);

-- Política para INSERT: solo crear usuarios en tenant actual
CREATE POLICY tenant_isolation_insert ON auth.users
  FOR INSERT
  WITH CHECK (tenant_id = current_setting('app.tenant_id', true)::uuid);

-- Política para UPDATE: solo actualizar usuarios del mismo tenant
CREATE POLICY tenant_isolation_update ON auth.users
  FOR UPDATE
  USING (tenant_id = current_setting('app.tenant_id', true)::uuid)
  WITH CHECK (tenant_id = current_setting('app.tenant_id', true)::uuid);

-- Política para DELETE: solo eliminar usuarios del mismo tenant
CREATE POLICY tenant_isolation_delete ON auth.users
  FOR DELETE
  USING (tenant_id = current_setting('app.tenant_id', true)::uuid);

-- Política especial para super admins (bypass RLS con permiso explícito)
CREATE POLICY super_admin_bypass ON auth.users
  FOR ALL
  TO app_admin
  USING (true)
  WITH CHECK (true);
```

### Función de Contexto de Tenant

```sql
-- Función para establecer contexto de tenant
CREATE OR REPLACE FUNCTION auth.set_tenant_context(p_tenant_id uuid)
RETURNS void AS $$
DECLARE
  v_tenant_active boolean;
BEGIN
  -- Validar que el tenant existe y está activo
  SELECT is_active INTO v_tenant_active
  FROM auth.tenants
  WHERE tenant_id = p_tenant_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Tenant % does not exist', p_tenant_id;
  END IF;

  IF NOT v_tenant_active THEN
    RAISE EXCEPTION 'Tenant % is not active', p_tenant_id;
  END IF;

  -- Establecer contexto
  PERFORM set_config('app.tenant_id', p_tenant_id::text, false);

  -- Log para auditoría
  INSERT INTO auth.audit_logs (event_type, tenant_id, metadata)
  VALUES ('tenant_context_set', p_tenant_id, jsonb_build_object(
    'set_at', now(),
    'session_user', current_user
  ));
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
```

### Middleware de Validación (Node.js/TypeScript)

```typescript
// middleware/tenantValidation.ts
import { Request, Response, NextFunction } from 'express';
import { prisma } from '../lib/prisma';

export async function validateTenant(
  req: Request,
  res: Response,
  next: NextFunction
) {
  const tenantId = req.headers['x-tenant-id'] as string;
  const userId = req.user?.id; // Asume autenticación previa

  // Validar header presente
  if (!tenantId) {
    return res.status(400).json({
      error: 'Missing tenant identifier',
      code: 'TENANT_REQUIRED'
    });
  }

  try {
    // Validar tenant existe y está activo
    const tenant = await prisma.tenant.findUnique({
      where: { tenant_id: tenantId },
      select: { is_active: true, name: true }
    });

    if (!tenant) {
      return res.status(403).json({
        error: 'Invalid tenant',
        code: 'TENANT_INVALID'
      });
    }

    if (!tenant.is_active) {
      return res.status(403).json({
        error: 'Tenant is suspended',
        code: 'TENANT_SUSPENDED'
      });
    }

    // Validar usuario tiene acceso a este tenant
    const userTenantAccess = await prisma.user.findFirst({
      where: {
        user_id: userId,
        tenant_id: tenantId
      }
    });

    if (!userTenantAccess) {
      // Log intento de acceso no autorizado
      await logSecurityEvent({
        type: 'UNAUTHORIZED_TENANT_ACCESS',
        userId,
        attemptedTenantId: tenantId,
        ipAddress: req.ip
      });

      return res.status(403).json({
        error: 'Unauthorized tenant access',
        code: 'TENANT_UNAUTHORIZED'
      });
    }

    // Establecer contexto de tenant en la conexión
    await prisma.$executeRaw`SELECT auth.set_tenant_context(${tenantId}::uuid)`;

    // Agregar tenant info al request para uso posterior
    req.tenant = {
      id: tenantId,
      name: tenant.name
    };

    // Log acceso exitoso
    await logAuditEvent({
      type: 'TENANT_ACCESS',
      userId,
      tenantId,
      ipAddress: req.ip
    });

    next();
  } catch (error) {
    console.error('Tenant validation error:', error);
    return res.status(500).json({
      error: 'Tenant validation failed',
      code: 'TENANT_VALIDATION_ERROR'
    });
  }
}
```

### Configuración de Usuario de Base de Datos

```sql
-- Crear usuario de aplicación sin privilegios de bypass
CREATE USER app_user WITH PASSWORD 'CHANGE_IN_PRODUCTION';

-- Otorgar permisos básicos
GRANT CONNECT ON DATABASE gamilit TO app_user;
GRANT USAGE ON SCHEMA auth TO app_user;

-- Permisos específicos en tablas
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE auth.users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE auth.sessions TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE auth.roles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE auth.permissions TO app_user;
GRANT SELECT, INSERT ON TABLE auth.audit_logs TO app_user;

-- Permiso para ejecutar función de contexto
GRANT EXECUTE ON FUNCTION auth.set_tenant_context(uuid) TO app_user;

-- IMPORTANTE: NO otorgar BYPASSRLS
-- REVOKE BYPASSRLS ON DATABASE gamilit FROM app_user; -- Si existe

-- Usuario separado para migraciones (solo para scripts)
CREATE USER migration_user WITH PASSWORD 'MIGRATION_PASSWORD' BYPASSRLS;
GRANT ALL PRIVILEGES ON DATABASE gamilit TO migration_user;
```

### Test de Aislamiento

```typescript
// tests/security/tenant-isolation.test.ts
import { describe, it, expect, beforeEach } from 'vitest';
import { createTestTenant, createTestUser, authenticateUser } from './helpers';

describe('Tenant Isolation Security Tests', () => {
  let tenantA: Tenant;
  let tenantB: Tenant;
  let userA: User;
  let userB: User;

  beforeEach(async () => {
    // Setup tenants y usuarios
    tenantA = await createTestTenant('Institution A');
    tenantB = await createTestTenant('Institution B');
    userA = await createTestUser(tenantA.id, 'user-a@tenant-a.com');
    userB = await createTestUser(tenantB.id, 'user-b@tenant-b.com');
  });

  it('should prevent user from tenant A accessing data from tenant B', async () => {
    const sessionA = await authenticateUser(userA);

    // Intentar acceder a datos de tenant B con sesión de tenant A
    const response = await fetch('/api/users', {
      headers: {
        'Authorization': `Bearer ${sessionA.token}`,
        'X-Tenant-ID': tenantB.id // Intentar acceder a otro tenant
      }
    });

    expect(response.status).toBe(403);
    expect(await response.json()).toMatchObject({
      code: 'TENANT_UNAUTHORIZED'
    });
  });

  it('should isolate user queries at database level', async () => {
    // Establecer contexto de tenant A
    await prisma.$executeRaw`SELECT auth.set_tenant_context(${tenantA.id}::uuid)`;

    // Query sin filtro explícito de tenant (RLS debe aplicar automáticamente)
    const users = await prisma.user.findMany();

    // Solo debe retornar usuarios de tenant A
    expect(users).toHaveLength(1);
    expect(users[0].tenant_id).toBe(tenantA.id);
    expect(users.every(u => u.tenant_id === tenantA.id)).toBe(true);
  });

  it('should prevent SQL injection bypass of tenant isolation', async () => {
    const sessionA = await authenticateUser(userA);

    // Intentar SQL injection para bypass de RLS
    const maliciousPayload = "' OR '1'='1' --";

    const response = await fetch('/api/users/search', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${sessionA.token}`,
        'X-Tenant-ID': tenantA.id,
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({ query: maliciousPayload })
    });

    const data = await response.json();

    // Solo debe retornar usuarios de tenant A (RLS protege contra injection)
    expect(data.users.every(u => u.tenant_id === tenantA.id)).toBe(true);
  });

  it('should log unauthorized tenant access attempts', async () => {
    const sessionA = await authenticateUser(userA);

    // Intentar acceso no autorizado
    await fetch('/api/users', {
      headers: {
        'Authorization': `Bearer ${sessionA.token}`,
        'X-Tenant-ID': tenantB.id
      }
    });

    // Verificar que se loggeó el intento
    const securityEvents = await prisma.auditLog.findMany({
      where: {
        event_type: 'UNAUTHORIZED_TENANT_ACCESS',
        user_id: userA.id
      }
    });

    expect(securityEvents).toHaveLength(1);
    expect(securityEvents[0].metadata).toMatchObject({
      attemptedTenantId: tenantB.id
    });
  });
});
```

### Performance Considerations

- **Caching de Validación**: Cache tenant validation results por 5 minutos para reducir queries
- **Connection Pooling**: Usar pools separados por tenant para hot tenants (> 1000 requests/min)
- **Índices**: Asegurar índice en `tenant_id` en todas las tablas con RLS
- **Monitoring**: Alertas si validación de tenant > 10ms (indica problema de performance)

---

## Mockups/Diseños

### UI de Selección de Tenant (Admin Dashboard)

```
┌─────────────────────────────────────────────────────────────┐
│ Gamilit Admin Dashboard                    [User Menu ▼]    │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│  Current Tenant: [Institution A          ▼]  [Switch]        │
│  ┌──────────────────────────────────────────────────────┐   │
│  │ ⚠ Switching tenants will reload the dashboard        │   │
│  │   and show data only for the selected institution    │   │
│  └──────────────────────────────────────────────────────┘   │
│                                                               │
│  Tenant Information:                                          │
│  ┌────────────────────────────────────────┐                 │
│  │ ID: 550e8400-e29b-41d4-a716-446655440000│                 │
│  │ Name: Institution A                     │                 │
│  │ Status: ● Active                        │                 │
│  │ Users: 245                              │                 │
│  │ Created: 2024-01-15                     │                 │
│  └────────────────────────────────────────┘                 │
│                                                               │
│  Recent Tenant Access Log:                                   │
│  ┌──────────────────────────────────────────────────────┐   │
│  │ 2025-10-28 14:32 - admin@inst-a.com - Switch to A    │   │
│  │ 2025-10-28 14:15 - admin@inst-a.com - Switch to B    │   │
│  │ 2025-10-28 13:45 - admin@inst-a.com - Switch to A    │   │
│  └──────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

---

## Dependencias

### Dependencias Técnicas (Requeridas)
- **US-001-01**: Implementación de Base de Datos PostgreSQL
  - *Razón*: Requiere esquema `auth` y tablas base con columna `tenant_id`
  - *Impacto*: Bloqueante - No se puede implementar RLS sin schema base

- **US-002-03**: Sistema de Roles y Permisos (RBAC)
  - *Razón*: Roles deben estar aislados por tenant; permiso `manage:tenants` necesario
  - *Impacto*: Bloqueante - Validación de permisos depende de RBAC

### Dependencias de Datos
- Tabla `auth.tenants` debe existir con campos: `tenant_id`, `name`, `is_active`
- Todas las tablas de auth deben tener columna `tenant_id UUID NOT NULL`
- Índices en `tenant_id` para performance de RLS

### APIs/Servicios Externos
- Ninguna (implementación self-contained)

---

## Estimación

**Story Points**: 15 SP
**Horas Estimadas**: 20 horas (2.5 días)
**Complejidad**: 🔴 Alta
**Riesgo**: 🔴 Alto (seguridad crítica)

### Desglose de Esfuerzo

1. **Diseño de Políticas RLS** (4 horas)
   - Definir políticas para cada tabla
   - Documentar casos edge
   - Review de seguridad

2. **Implementación de RLS y Función** (6 horas)
   - Crear políticas SQL
   - Implementar `set_tenant_context()`
   - Configurar usuario sin BYPASSRLS
   - Migraciones de base de datos

3. **Middleware de Validación** (4 horas)
   - Implementar middleware Express/Fastify
   - Integrar con autenticación existente
   - Manejo de errores y logging

4. **Testing Comprehensivo** (5 horas)
   - Tests unitarios de función
   - Tests de integración de middleware
   - Tests de penetración (acceso cruzado)
   - Tests de performance

5. **Documentación y UI** (1 hora)
   - Documentación técnica
   - UI de selección de tenant
   - Runbook de seguridad

### Riesgos Identificados

- **Performance de RLS**: Políticas mal diseñadas pueden ralentizar queries
  - *Mitigación*: Índices adecuados, performance testing

- **Bypass de RLS**: Configuración incorrecta puede permitir acceso cruzado
  - *Mitigación*: Suite comprehensiva de tests, security review

- **Complejidad de Debugging**: RLS puede ocultar errores
  - *Mitigación*: Logging extensivo, herramientas de debugging

---

## Información Adicional

**Prioridad**: 🔴 CRÍTICA
**Sprint**: Sprint 2
**Asignado a**: Security Specialist + Backend Developer (pair programming recomendado)
**Etiquetas**: `#multi-tenant` `#rls` `#security` `#compliance` `#postgresql` `#critical`

### Contexto del Negocio
Este user story es crítico para el modelo de negocio SaaS multi-tenant de Gamilit. Sin aislamiento robusto de datos, no podemos:
- Certificar compliance con GDPR/FERPA
- Pasar auditorías de seguridad de clientes enterprise
- Garantizar SLAs de privacidad de datos

### Regulaciones Aplicables
- **GDPR (EU)**: Art. 32 - Seguridad del tratamiento
- **FERPA (USA)**: Protección de datos educativos
- **ISO 27001**: Controles de acceso y segregación de datos
- **SOC 2 Type II**: CC6.1 - Logical access controls

### Stakeholders
- **Primary**: CTO (responsable de arquitectura de seguridad)
- **Secondary**: Compliance Officer, Legal Team
- **Reviewers**: Security Team, Lead Backend Developer

### Recursos Adicionales
- [PostgreSQL RLS Documentation](https://www.postgresql.org/docs/current/ddl-rowsecurity.html)
- [Multi-Tenant Architecture Best Practices](https://docs.aws.amazon.com/whitepapers/latest/saas-architecture-fundamentals/multi-tenant-data-isolation.html)
- [OWASP Multi-Tenancy Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Multitenant_Security_Cheat_Sheet.html)

---

## Progreso

- [ ] 0% - Historia refinada y aprobada por equipo
- [ ] 15% - Diseño de políticas RLS completado y revisado
- [ ] 35% - Implementación de RLS y función de contexto
- [ ] 50% - Middleware de validación implementado
- [ ] 70% - Testing comprehensivo completado (100% passing)
- [ ] 85% - Security review y penetration testing aprobado
- [ ] 100% - Deployado a producción y validado

**Progreso Actual**: 0% - Pendiente de inicio

---

## Comentarios

### Security Considerations (Critical)

**Threat Model**:
1. **Insider Threat**: Developer con acceso a DB intenta acceder datos de otro tenant
   - *Mitigación*: RLS + audit logging + privilegios mínimos

2. **SQL Injection**: Atacante intenta bypass de tenant context
   - *Mitigación*: RLS a nivel de DB (no bypasseable con SQL injection)

3. **Session Hijacking**: Atacante roba token de tenant A, usa en tenant B
   - *Mitigación*: Validación de tenant en cada request + session binding

**Defense in Depth**:
- Layer 1: Middleware validation (application level)
- Layer 2: RLS policies (database level)
- Layer 3: Audit logging (detection level)
- Layer 4: Monitoring & alerting (response level)

### Code Review Checklist
- [ ] ¿Todas las nuevas tablas tienen política RLS?
- [ ] ¿Se establece tenant context antes de cada query?
- [ ] ¿Hay tests de aislamiento para nuevas features?
- [ ] ¿Los logs de auditoría capturan cambios de tenant?
- [ ] ¿Se usa usuario sin BYPASSRLS en producción?

### Notas de Implementación
- Considerar usar Prisma middleware para inyección automática de tenant context
- Implementar circuit breaker si validación de tenant falla repetidamente
- Cache de validación de tenant con TTL corto (5 min) para performance
- Monitoring de latencia de validación (alert si > 10ms)

---

**Última Revisión**: 2025-10-28
**Próxima Revisión**: Sprint Planning - Sprint 2
**Aprobado por**: Pendiente
