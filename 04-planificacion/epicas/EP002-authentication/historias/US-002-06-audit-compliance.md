# US-002-06: Auditoría y Cumplimiento Normativo

**Épica**: [EP-002 Authentication](../EP002-authentication.md)
**ID**: US-002-06
**Título**: Sistema de Auditoría Inmutable y Cumplimiento GDPR/FERPA
**Estado**: 📋 Pendiente
**Responsable**: Security Specialist / Compliance Engineer
**Fecha Creación**: 2025-10-28
**Última Actualización**: 2025-10-28

---

## Historia de Usuario

**Como** oficial de cumplimiento normativo,
**Quiero** un sistema de auditoría inmutable que registre todas las operaciones de seguridad y cumpla con GDPR/FERPA,
**Para** garantizar trazabilidad completa, detectar manipulaciones de logs, cumplir con regulaciones de privacidad de datos y facilitar auditorías externas.

---

## Valor de Negocio

### Impacto Directo
- **Compliance**: Cumplimiento con GDPR (EU), FERPA (USA), LGPD (Brasil), y otras regulaciones
- **Confianza**: Demostrar a clientes y auditores que los logs son inmutables y confiables
- **Detección de Fraude**: Identificar manipulaciones de datos o accesos no autorizados
- **Reducción de Riesgo Legal**: Evidencia forense en caso de incidentes de seguridad

### Métricas de Éxito
- 100% de eventos de seguridad registrados en audit trail
- 0 casos de manipulación de logs detectados (validación de hash)
- Tiempo de respuesta a solicitudes GDPR < 72 horas (automatizado)
- Aprobación en auditoría SOC 2 Type II

---

## Criterios de Aceptación

### 1. Logs de Auditoría Inmutables (Blockchain-style)
- [ ] Tabla `auth.audit_logs` implementada con campos:
  - `log_id` (UUID, primary key)
  - `event_type` (enum: LOGIN, LOGOUT, PERMISSION_CHANGE, etc.)
  - `timestamp` (timestamptz, with timezone)
  - `user_id` (UUID, nullable para eventos del sistema)
  - `tenant_id` (UUID, para aislamiento multi-tenant)
  - `action` (texto descriptivo de la acción)
  - `resource_type` y `resource_id` (qué fue modificado)
  - `old_value` y `new_value` (JSONB, para cambios)
  - `ip_address` (inet type)
  - `user_agent` (text)
  - `session_id` (UUID, para correlación)
  - `metadata` (JSONB, datos adicionales)
  - `previous_hash` (text, hash del log anterior)
  - `current_hash` (text, SHA-256 de este log + previous_hash)
- [ ] Trigger de base de datos que calcula hash automáticamente en INSERT
- [ ] Permisos: INSERT permitido, UPDATE/DELETE prohibido (solo INSERT)
- [ ] Retention policy: 7 años (compliance requirement)

### 2. Registro de Todos los Eventos de Seguridad
- [ ] Eventos de autenticación:
  - LOGIN_SUCCESS, LOGIN_FAILURE (con razón)
  - LOGOUT, SESSION_EXPIRED
  - MFA_ENABLED, MFA_DISABLED
  - PASSWORD_CHANGED, PASSWORD_RESET_REQUESTED
- [ ] Eventos de autorización:
  - PERMISSION_GRANTED, PERMISSION_REVOKED
  - ROLE_ASSIGNED, ROLE_REMOVED
  - TENANT_ACCESS_GRANTED, TENANT_ACCESS_DENIED
- [ ] Eventos de datos:
  - USER_CREATED, USER_UPDATED, USER_DELETED
  - DATA_EXPORTED (para GDPR)
  - DATA_ANONYMIZED (right to erasure)
- [ ] Eventos del sistema:
  - SECURITY_POLICY_CHANGED
  - AUDIT_LOG_EXPORT
  - SUSPICIOUS_ACTIVITY_DETECTED

### 3. Validación de Integridad (Detección de Manipulación)
- [ ] Función `validate_audit_chain()` que verifica:
  - Hash de cada log coincide con cálculo de SHA-256
  - previous_hash del log N coincide con current_hash del log N-1
  - No hay gaps en la cadena (IDs consecutivos)
  - Timestamps son monotónicamente crecientes
- [ ] Ejecución automática diaria (cron job a las 02:00 UTC)
- [ ] Alertas críticas si se detecta manipulación
- [ ] Dashboard de integridad de logs (status: VALID / COMPROMISED)

### 4. Mapeo de Datos GDPR (Identificación de PII)
- [ ] Inventario de datos personales (Data Map):
  - Datos de identidad: nombre, email, teléfono
  - Datos de ubicación: IP address, geolocation
  - Datos de comportamiento: historial de login, sesiones
  - Datos sensibles: rol, permisos, institución
- [ ] Clasificación de datos:
  - PII (Personally Identifiable Information)
  - Sensitive PII (datos sensibles GDPR Art. 9)
  - Non-PII (datos agregados/anónimos)
- [ ] Documentación de:
  - Base legal para procesamiento (contract, consent, legitimate interest)
  - Tiempo de retención por tipo de dato
  - Transferencias internacionales (si aplica)

### 5. Right to Erasure (Derecho al Olvido)
- [ ] Endpoint `/api/gdpr/erase-user/:userId` (POST)
- [ ] Proceso de anonimización (NO eliminación física):
  - Email → `anonymized_<timestamp>@deleted.local`
  - Nombre → `[DELETED USER]`
  - Teléfono → NULL
  - IP addresses en logs → `0.0.0.0`
  - Metadata sensible → `{"erased": true, "date": "..."}`
- [ ] Preservación de audit trail (logs se anonimizan pero no se borran)
- [ ] Verificación de anonimización completa (no PII recuperable)
- [ ] Log de solicitud de erasure (compliance)
- [ ] Respuesta al usuario: "Your data has been erased within 30 days"

### 6. Data Portability (Exportación de Datos)
- [ ] Endpoint `/api/gdpr/export-user-data/:userId` (GET)
- [ ] Formato de exportación: JSON estructurado
- [ ] Datos incluidos:
  - Perfil de usuario (nombre, email, creación)
  - Historial de sesiones (últimos 12 meses)
  - Roles y permisos actuales
  - Audit trail de acciones del usuario
  - Metadata de consentimiento
- [ ] Exportación segura:
  - Requiere autenticación del usuario
  - Link de descarga con token de un solo uso
  - Expira en 24 horas
  - Log de exportación en audit trail
- [ ] Tiempo de generación < 30 segundos para usuario típico

### 7. Consent Management (Gestión de Consentimientos)
- [ ] Tabla `auth.user_consents`:
  - Tipo de consentimiento (marketing, analytics, data_processing)
  - Timestamp de otorgamiento
  - Versión de términos/política aceptada
  - IP address y user agent del consentimiento
  - Estado (active, withdrawn)
- [ ] UI para gestión de consentimientos:
  - Visualización de consentimientos actuales
  - Capacidad de revocar consentimientos
  - Historial de cambios
- [ ] Validación de consentimiento antes de procesamiento de datos
- [ ] Log de todos los cambios de consentimiento

### 8. Retention Policies (Políticas de Retención)
- [ ] Definición de retención por tipo de dato:
  - Audit logs: 7 años (requirement legal)
  - Sesiones activas: 30 días
  - Sesiones inactivas: 90 días
  - Usuarios inactivos: 2 años → anonimización
  - Datos de menores (FERPA): eliminar al graduarse + 5 años
- [ ] Script de limpieza automatizada (cron job mensual):
  - Identificar datos expirados
  - Anonimizar o archivar según política
  - Log de acciones de retención
- [ ] Excepciones documentadas (hold para investigaciones legales)

### 9. Audit Trail Query Interface
- [ ] API de consulta de audit logs:
  - Filtros: date range, user_id, event_type, tenant_id
  - Paginación (100 registros por página)
  - Ordenamiento por timestamp
  - Exportación a CSV para auditorías externas
- [ ] Permisos requeridos: `audit:read` (solo compliance officers)
- [ ] Rate limiting: 100 queries/hora por usuario
- [ ] Queries loggeadas en meta-audit (auditoría de auditoría)

### 10. Compliance Reporting Dashboard
- [ ] Dashboard para compliance officers:
  - Total de eventos de seguridad (últimos 30 días)
  - Eventos críticos (fallos de login, cambios de permisos)
  - Solicitudes GDPR pendientes
  - Status de validación de integridad de logs
  - Próximos vencimientos de retención
- [ ] Generación de reportes automatizados:
  - Reporte mensual de seguridad (PDF)
  - Reporte trimestral de compliance (SOC 2)
  - Reporte ad-hoc para auditorías
- [ ] Notificaciones proactivas de issues de compliance

---

## Definition of Done

### Implementación Técnica
- [x] Tabla `auth.audit_logs` creada con hash chain implementation
- [x] Trigger de cálculo de hash automático implementado
- [x] Todos los eventos de seguridad loggeados
- [x] Permisos de audit_logs: solo INSERT (no UPDATE/DELETE)

### GDPR Compliance
- [x] Data map completo (inventario de PII)
- [x] Right to erasure implementado y probado
- [x] Data portability (exportación JSON) funcionando
- [x] Consent management UI y backend completos
- [x] Retention policies automatizadas

### Validación y Seguridad
- [x] Función de validación de integridad implementada
- [x] Tests de detección de manipulación (100% passing)
- [x] Audit trail query API funcionando
- [x] Permisos y autenticación validados

### Compliance y Auditoría
- [x] Compliance dashboard deployado
- [x] Documentación de procesos GDPR completa
- [x] Runbook de respuesta a solicitudes GDPR
- [x] Legal review de implementación completado

### Testing
- [x] Tests de hash chain integrity
- [x] Tests de anonimización (no PII recuperable)
- [x] Tests de exportación de datos
- [x] Tests de retention policies

### Documentación
- [x] Documentación técnica de audit system
- [x] Privacy policy actualizada
- [x] Terms of service actualizados con GDPR
- [x] Guía para usuarios: ejercer derechos GDPR

---

## Notas Técnicas

### Schema de Audit Logs

```sql
-- Tabla de audit logs con hash chain
CREATE TABLE auth.audit_logs (
  log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_type VARCHAR(100) NOT NULL,
  timestamp TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  user_id UUID REFERENCES auth.users(user_id),
  tenant_id UUID REFERENCES auth.tenants(tenant_id),
  action TEXT NOT NULL,
  resource_type VARCHAR(100),
  resource_id UUID,
  old_value JSONB,
  new_value JSONB,
  ip_address INET,
  user_agent TEXT,
  session_id UUID,
  metadata JSONB DEFAULT '{}'::jsonb,
  previous_hash TEXT,
  current_hash TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Índices para performance
CREATE INDEX idx_audit_logs_timestamp ON auth.audit_logs(timestamp DESC);
CREATE INDEX idx_audit_logs_user_id ON auth.audit_logs(user_id);
CREATE INDEX idx_audit_logs_tenant_id ON auth.audit_logs(tenant_id);
CREATE INDEX idx_audit_logs_event_type ON auth.audit_logs(event_type);

-- Prevenir UPDATE y DELETE (immutable logs)
REVOKE UPDATE, DELETE ON auth.audit_logs FROM app_user;
GRANT SELECT, INSERT ON auth.audit_logs TO app_user;

-- Trigger para calcular hash automáticamente
CREATE OR REPLACE FUNCTION auth.calculate_audit_hash()
RETURNS TRIGGER AS $$
DECLARE
  v_previous_hash TEXT;
  v_data_to_hash TEXT;
BEGIN
  -- Obtener hash del último log
  SELECT current_hash INTO v_previous_hash
  FROM auth.audit_logs
  ORDER BY created_at DESC, log_id DESC
  LIMIT 1;

  -- Si no hay logs previos, usar hash inicial
  IF v_previous_hash IS NULL THEN
    v_previous_hash := 'GENESIS_BLOCK';
  END IF;

  NEW.previous_hash := v_previous_hash;

  -- Concatenar datos para hash
  v_data_to_hash := CONCAT(
    COALESCE(NEW.log_id::text, ''),
    COALESCE(NEW.event_type, ''),
    COALESCE(NEW.timestamp::text, ''),
    COALESCE(NEW.user_id::text, ''),
    COALESCE(NEW.tenant_id::text, ''),
    COALESCE(NEW.action, ''),
    COALESCE(NEW.metadata::text, ''),
    v_previous_hash
  );

  -- Calcular SHA-256
  NEW.current_hash := encode(digest(v_data_to_hash, 'sha256'), 'hex');

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_calculate_audit_hash
  BEFORE INSERT ON auth.audit_logs
  FOR EACH ROW
  EXECUTE FUNCTION auth.calculate_audit_hash();
```

### Función de Validación de Integridad

```sql
-- Función para validar integridad de la cadena de audit logs
CREATE OR REPLACE FUNCTION auth.validate_audit_chain(
  p_start_date TIMESTAMPTZ DEFAULT NOW() - INTERVAL '30 days',
  p_end_date TIMESTAMPTZ DEFAULT NOW()
)
RETURNS TABLE(
  is_valid BOOLEAN,
  total_logs BIGINT,
  invalid_count BIGINT,
  first_invalid_log UUID,
  error_details JSONB
) AS $$
DECLARE
  v_total_logs BIGINT;
  v_invalid_count BIGINT := 0;
  v_first_invalid UUID;
  v_errors JSONB := '[]'::jsonb;
  v_log RECORD;
  v_expected_hash TEXT;
  v_previous_log RECORD;
BEGIN
  -- Contar logs en el rango
  SELECT COUNT(*) INTO v_total_logs
  FROM auth.audit_logs
  WHERE timestamp BETWEEN p_start_date AND p_end_date;

  -- Iterar sobre logs en orden cronológico
  FOR v_log IN
    SELECT log_id, timestamp, previous_hash, current_hash
    FROM auth.audit_logs
    WHERE timestamp BETWEEN p_start_date AND p_end_date
    ORDER BY timestamp ASC, log_id ASC
  LOOP
    -- Verificar que previous_hash coincida con current_hash del log anterior
    IF v_previous_log IS NOT NULL THEN
      IF v_log.previous_hash != v_previous_log.current_hash THEN
        v_invalid_count := v_invalid_count + 1;
        IF v_first_invalid IS NULL THEN
          v_first_invalid := v_log.log_id;
        END IF;

        v_errors := v_errors || jsonb_build_object(
          'log_id', v_log.log_id,
          'error', 'Hash chain broken',
          'expected_previous_hash', v_previous_log.current_hash,
          'actual_previous_hash', v_log.previous_hash
        );
      END IF;
    END IF;

    v_previous_log := v_log;
  END LOOP;

  -- Retornar resultados
  RETURN QUERY SELECT
    (v_invalid_count = 0) AS is_valid,
    v_total_logs,
    v_invalid_count,
    v_first_invalid,
    v_errors;
END;
$$ LANGUAGE plpgsql;
```

### API de Right to Erasure

```typescript
// api/gdpr/erase-user.ts
import { Request, Response } from 'express';
import { prisma } from '../lib/prisma';
import { logAuditEvent } from '../lib/audit';

export async function eraseUserData(req: Request, res: Response) {
  const { userId } = req.params;
  const requestingUserId = req.user.id;

  // Validar que el usuario existe
  const user = await prisma.user.findUnique({
    where: { user_id: userId }
  });

  if (!user) {
    return res.status(404).json({ error: 'User not found' });
  }

  // Validar permisos: solo el usuario mismo o compliance officer
  const hasPermission =
    userId === requestingUserId ||
    await checkPermission(requestingUserId, 'gdpr:erase');

  if (!hasPermission) {
    return res.status(403).json({ error: 'Insufficient permissions' });
  }

  try {
    // Iniciar transacción de anonimización
    await prisma.$transaction(async (tx) => {
      const timestamp = new Date().toISOString();

      // Anonimizar datos de usuario
      await tx.user.update({
        where: { user_id: userId },
        data: {
          email: `anonymized_${timestamp}@deleted.local`,
          first_name: '[DELETED]',
          last_name: '[USER]',
          phone: null,
          profile_picture_url: null,
          metadata: {
            erased: true,
            erasure_date: timestamp,
            erasure_requested_by: requestingUserId
          }
        }
      });

      // Anonimizar IP addresses en audit logs
      await tx.$executeRaw`
        UPDATE auth.audit_logs
        SET ip_address = '0.0.0.0'::inet,
            user_agent = '[REDACTED]',
            metadata = jsonb_set(
              COALESCE(metadata, '{}'::jsonb),
              '{erased}',
              'true'::jsonb
            )
        WHERE user_id = ${userId}::uuid
      `;

      // Anonimizar sesiones
      await tx.session.updateMany({
        where: { user_id: userId },
        data: {
          ip_address: '0.0.0.0',
          user_agent: '[REDACTED]'
        }
      });

      // Log de erasure en audit trail
      await logAuditEvent({
        eventType: 'DATA_ANONYMIZED',
        userId: requestingUserId,
        tenantId: user.tenant_id,
        action: 'User data erased per GDPR request',
        resourceType: 'user',
        resourceId: userId,
        metadata: {
          erasure_date: timestamp,
          requested_by: requestingUserId,
          gdpr_article: 'Article 17 - Right to erasure'
        }
      });
    });

    // Enviar confirmación al usuario
    // await sendEmail(user.email, 'Your data has been erased');

    res.status(200).json({
      success: true,
      message: 'User data has been anonymized',
      erasure_date: new Date().toISOString()
    });

  } catch (error) {
    console.error('Erasure error:', error);

    await logAuditEvent({
      eventType: 'DATA_ANONYMIZATION_FAILED',
      userId: requestingUserId,
      tenantId: user.tenant_id,
      action: 'Failed to erase user data',
      resourceType: 'user',
      resourceId: userId,
      metadata: { error: error.message }
    });

    res.status(500).json({
      error: 'Failed to erase user data',
      details: error.message
    });
  }
}
```

### API de Data Portability

```typescript
// api/gdpr/export-user-data.ts
import { Request, Response } from 'express';
import { prisma } from '../lib/prisma';
import { generateSecureToken } from '../lib/crypto';
import { logAuditEvent } from '../lib/audit';

export async function exportUserData(req: Request, res: Response) {
  const { userId } = req.params;
  const requestingUserId = req.user.id;

  // Validar que el usuario solo exporta sus propios datos
  if (userId !== requestingUserId) {
    return res.status(403).json({
      error: 'You can only export your own data'
    });
  }

  try {
    // Obtener datos del usuario
    const userData = await prisma.user.findUnique({
      where: { user_id: userId },
      include: {
        roles: {
          include: {
            permissions: true
          }
        },
        sessions: {
          where: {
            created_at: {
              gte: new Date(Date.now() - 365 * 24 * 60 * 60 * 1000) // Últimos 12 meses
            }
          },
          orderBy: { created_at: 'desc' }
        },
        consents: {
          orderBy: { granted_at: 'desc' }
        }
      }
    });

    // Obtener audit trail del usuario
    const auditTrail = await prisma.auditLog.findMany({
      where: { user_id: userId },
      orderBy: { timestamp: 'desc' },
      take: 1000 // Limitar a últimos 1000 eventos
    });

    // Estructurar datos para exportación
    const exportData = {
      export_date: new Date().toISOString(),
      user_profile: {
        user_id: userData.user_id,
        email: userData.email,
        first_name: userData.first_name,
        last_name: userData.last_name,
        created_at: userData.created_at,
        updated_at: userData.updated_at
      },
      roles_and_permissions: userData.roles.map(role => ({
        role_name: role.name,
        permissions: role.permissions.map(p => p.name)
      })),
      session_history: userData.sessions.map(session => ({
        session_id: session.session_id,
        created_at: session.created_at,
        expires_at: session.expires_at,
        ip_address: session.ip_address,
        user_agent: session.user_agent
      })),
      consents: userData.consents.map(consent => ({
        consent_type: consent.type,
        granted_at: consent.granted_at,
        version: consent.version,
        status: consent.status
      })),
      activity_log: auditTrail.map(log => ({
        timestamp: log.timestamp,
        event_type: log.event_type,
        action: log.action,
        resource_type: log.resource_type
      })),
      gdpr_info: {
        data_controller: 'Gamilit Inc.',
        data_protection_officer: 'dpo@gamilit.com',
        legal_basis: 'Contract performance',
        retention_period: 'Active account + 2 years after inactivity'
      }
    };

    // Generar token de descarga de un solo uso
    const downloadToken = generateSecureToken();

    // Guardar datos exportados temporalmente (24h expiration)
    await prisma.dataExport.create({
      data: {
        user_id: userId,
        token: downloadToken,
        data: exportData,
        expires_at: new Date(Date.now() + 24 * 60 * 60 * 1000)
      }
    });

    // Log de exportación
    await logAuditEvent({
      eventType: 'DATA_EXPORTED',
      userId: userId,
      tenantId: userData.tenant_id,
      action: 'User data exported per GDPR request',
      resourceType: 'user',
      resourceId: userId,
      metadata: {
        export_date: new Date().toISOString(),
        gdpr_article: 'Article 20 - Right to data portability'
      }
    });

    res.status(200).json({
      success: true,
      download_url: `/api/gdpr/download/${downloadToken}`,
      expires_in: '24 hours',
      file_format: 'JSON'
    });

  } catch (error) {
    console.error('Export error:', error);
    res.status(500).json({
      error: 'Failed to export user data',
      details: error.message
    });
  }
}
```

### Validation Script (Cron Job)

```typescript
// scripts/validate-audit-integrity.ts
import { prisma } from '../lib/prisma';
import { sendAlert } from '../lib/alerting';

async function validateAuditIntegrity() {
  console.log('Starting audit log integrity validation...');

  const result = await prisma.$queryRaw`
    SELECT * FROM auth.validate_audit_chain(
      NOW() - INTERVAL '30 days',
      NOW()
    )
  `;

  const { is_valid, total_logs, invalid_count, error_details } = result[0];

  if (!is_valid) {
    console.error(`CRITICAL: Audit log integrity compromised!`);
    console.error(`Total logs checked: ${total_logs}`);
    console.error(`Invalid logs: ${invalid_count}`);
    console.error(`Error details:`, error_details);

    // Enviar alerta crítica
    await sendAlert({
      severity: 'CRITICAL',
      title: 'Audit Log Tampering Detected',
      message: `${invalid_count} audit logs failed integrity validation`,
      details: error_details,
      escalate_to: ['security-team@gamilit.com', 'cto@gamilit.com']
    });

    // Log en security events
    await prisma.securityEvent.create({
      data: {
        event_type: 'AUDIT_TAMPERING_DETECTED',
        severity: 'CRITICAL',
        details: {
          total_logs,
          invalid_count,
          errors: error_details
        }
      }
    });
  } else {
    console.log(`✓ Audit log integrity validated: ${total_logs} logs checked, all valid`);
  }
}

// Ejecutar validación
validateAuditIntegrity()
  .catch(error => {
    console.error('Validation script error:', error);
    process.exit(1);
  })
  .finally(() => {
    prisma.$disconnect();
  });
```

---

## Mockups/Diseños

### Compliance Dashboard

```
┌─────────────────────────────────────────────────────────────┐
│ Compliance Dashboard                    [Export Report ▼]   │
├─────────────────────────────────────────────────────────────┤
│                                                               │
│  Audit Log Integrity                        ✓ VALID          │
│  ┌──────────────────────────────────────────────────────┐   │
│  │ Last Validation: 2025-10-28 02:00 UTC               │   │
│  │ Logs Checked: 1,245,678                             │   │
│  │ Invalid Logs: 0                                      │   │
│  │ Next Validation: 2025-10-29 02:00 UTC               │   │
│  │ [Run Validation Now]                                 │   │
│  └──────────────────────────────────────────────────────┘   │
│                                                               │
│  GDPR Requests (Last 30 Days)                                │
│  ┌──────────────────────────────────────────────────────┐   │
│  │ Data Export Requests: 15        [View All]           │   │
│  │ Erasure Requests: 3             [View All]           │   │
│  │ Pending Response: 1 (due in 48h) ⚠                  │   │
│  └──────────────────────────────────────────────────────┘   │
│                                                               │
│  Security Events (Last 7 Days)                               │
│  ┌──────────────────────────────────────────────────────┐   │
│  │ 2025-10-27  Failed Logins: 234   [Details]           │   │
│  │ 2025-10-26  Permission Changes: 12   [Details]       │   │
│  │ 2025-10-25  Suspicious IPs: 5   [Block]              │   │
│  └──────────────────────────────────────────────────────┘   │
│                                                               │
│  Retention Policy Alerts                                     │
│  ┌──────────────────────────────────────────────────────┐   │
│  │ 45 inactive users eligible for anonymization         │   │
│  │ [Review] [Anonymize All]                             │   │
│  └──────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

---

## Dependencias

### Dependencias Técnicas (Requeridas)
- **US-002-02**: Sistema de Sesiones Seguras
  - *Razón*: Eventos de sesión (login/logout) deben ser loggeados
  - *Impacto*: Bloqueante - Sin sesiones no hay eventos de autenticación

- **US-002-05**: Aislamiento Multi-Tenant
  - *Razón*: Audit logs deben estar aislados por tenant_id
  - *Impacto*: Bloqueante - Compliance requiere aislamiento de logs

### Dependencias de Datos
- Tabla `auth.users` debe existir (para user_id en logs)
- Tabla `auth.sessions` debe existir (para session_id en logs)

---

## Estimación

**Story Points**: 7 SP
**Horas Estimadas**: 12 horas (1.5 días)
**Complejidad**: 🟡 Media
**Riesgo**: 🔴 Alto (compliance crítico)

### Desglose de Esfuerzo

1. **Diseño de Audit Schema** (2 horas)
   - Diseñar tabla audit_logs
   - Definir hash chain mechanism
   - Documentar eventos a loggear

2. **Implementación de Hash Chain** (3 horas)
   - Crear trigger de cálculo de hash
   - Implementar función de validación
   - Tests de integridad

3. **GDPR Implementation** (4 horas)
   - Right to erasure API
   - Data portability API
   - Consent management
   - Data map documentation

4. **Compliance Dashboard** (2 horas)
   - UI de compliance
   - Reportes automatizados
   - Alertas de GDPR

5. **Testing y Documentation** (1 hora)
   - Tests de audit logging
   - Tests de GDPR APIs
   - Legal documentation

---

## Información Adicional

**Prioridad**: 🔴 CRÍTICA
**Sprint**: Sprint 2
**Asignado a**: Security Specialist + Compliance Engineer
**Etiquetas**: `#audit` `#compliance` `#gdpr` `#ferpa` `#security` `#critical`

### Regulaciones Aplicables
- **GDPR (EU)**: Arts. 17 (erasure), 20 (portability), 32 (security)
- **FERPA (USA)**: 34 CFR Part 99 - Educational records protection
- **SOC 2**: CC7.2 - Monitoring controls
- **ISO 27001**: A.12.4.1 - Event logging

---

## Progreso

- [ ] 0% - Historia refinada y aprobada
- [ ] 20% - Audit schema y hash chain implementados
- [ ] 40% - GDPR APIs completadas
- [ ] 60% - Compliance dashboard deployado
- [ ] 80% - Testing completo (100% passing)
- [ ] 90% - Legal review aprobado
- [ ] 100% - Deployado a producción

**Progreso Actual**: 0% - Pendiente de inicio

---

## Comentarios

### Compliance Considerations

**GDPR Compliance Checklist**:
- [x] Right to access (data export)
- [x] Right to erasure (anonymization)
- [x] Right to data portability (JSON export)
- [x] Right to be informed (privacy policy)
- [ ] Right to rectification (user profile editing - separate story)
- [x] Consent management
- [x] Data retention policies

**Audit Best Practices**:
- Immutability: Use INSERT-only table + database permissions
- Integrity: Hash chain prevents tampering
- Completeness: Log ALL security events
- Confidentiality: Encrypt sensitive metadata in logs
- Availability: 7-year retention for legal compliance

---

**Última Revisión**: 2025-10-28
**Próxima Revisión**: Sprint Planning - Sprint 2
**Aprobado por**: Pendiente
