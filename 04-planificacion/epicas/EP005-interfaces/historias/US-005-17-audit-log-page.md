# US-005-17: AuditLogPage - System Audit Logs

## Información Básica

- **ID**: US-005-17
- **Título**: AuditLogPage - Logs de Auditoría del Sistema
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 4 - Admin Suite
- **Sprint**: TBD
- **Estimación**: 3 Story Points
- **Complejidad**: Baja-Media
- **Prioridad**: Media
- **Estado**: Pendiente
- **Rol**: Administrator

---

## Historia de Usuario

**Como** administrador de la plataforma Gamilit
**Quiero** acceder a logs de auditoría completos de todas las acciones críticas del sistema con búsqueda, filtrado y exportación
**Para** garantizar seguridad, cumplir con regulaciones, investigar incidentes y mantener trazabilidad de cambios

---

## Criterios de Aceptación

### CA-01: Vista de Logs de Auditoría
**Dado** que un admin accede a /admin/audit
**Cuando** la página se carga
**Entonces** debe ver:
- Tabla con columnas: Timestamp, Usuario, Acción, Recurso, Resultado, IP, Detalles
- Paginación (25/50/100/200 registros)
- Auto-refresh cada 30 segundos (opcional)
- Indicadores de severidad:
  - 🔴 Crítico: Eliminaciones, cambios de permisos, acceso no autorizado
  - 🟡 Importante: Ediciones, creaciones, configuraciones
  - 🟢 Informativo: Vistas, consultas, exportaciones
- Total de registros encontrados
- Vista detalle expandible por fila

### CA-02: Búsqueda y Filtrado Avanzado
**Dado** que el admin busca eventos específicos
**Cuando** usa filtros
**Entonces** puede filtrar por:
- **Rango de fechas**: Desde/Hasta con selector de calendario
- **Usuario**: Autocompletado con nombre/email/ID
- **Tipo de acción**: Login, Logout, Crear, Editar, Eliminar, Ver, Configurar, etc.
- **Recurso afectado**: Usuario, Clase, Contenido, Sistema, etc.
- **Resultado**: Éxito, Fallo, Denegado
- **Dirección IP**: Específica o rango
- **Severidad**: Crítico, Importante, Informativo
- Combinación de múltiples filtros con operadores AND
- Guardar búsquedas frecuentes como favoritas

### CA-03: Vista Detallada de Evento
**Dado** que el admin selecciona un log
**Cuando** expande el detalle
**Entonces** debe ver:
- **Información Básica**:
  - Fecha y hora exacta (con milisegundos)
  - Usuario que ejecutó la acción (con link a perfil)
  - Acción ejecutada (descriptiva)
  - Recurso afectado (con link si aplica)
- **Contexto Técnico**:
  - IP Address
  - User Agent (navegador/dispositivo)
  - Ubicación geográfica (si disponible)
  - Request ID (para correlación)
- **Cambios Realizados**:
  - Estado anterior (before)
  - Estado posterior (after)
  - Diff visual de cambios
- **Resultado**:
  - Éxito o error
  - Mensaje de error (si aplica)
  - Código de respuesta HTTP

### CA-04: Categorías de Eventos Auditados
**Dado** que el sistema registra eventos
**Cuando** el admin revisa logs
**Entonces** debe ver registros de:
- **Autenticación**:
  - Login exitoso/fallido
  - Logout
  - Cambio de contraseña
  - Activación 2FA
  - Reset de contraseña
- **Gestión de Usuarios**:
  - Creación de usuario
  - Edición de perfil
  - Cambio de rol/permisos
  - Suspensión/activación
  - Eliminación
- **Gestión de Contenido**:
  - Creación/edición/eliminación de contenido
  - Asignación de actividades
  - Cambios en calificaciones
- **Configuración del Sistema**:
  - Cambios en configuración general
  - Modificación de políticas de seguridad
  - Configuración de integraciones
  - Cambios en economía
- **Acciones Administrativas**:
  - Acciones masivas ejecutadas
  - Exportaciones de datos
  - Backups creados/restaurados
  - Acceso a secciones sensibles

### CA-05: Timeline de Actividad de Usuario
**Dado** que se investiga un usuario específico
**Cuando** el admin filtra por usuario
**Entonces** debe ver:
- Timeline cronológico de todas las acciones del usuario
- Agrupación por sesión
- Duración de sesiones
- Patrones de comportamiento
- Acciones sospechosas marcadas
- Opción de exportar actividad del usuario
- Comparación con comportamiento típico

### CA-06: Detección de Anomalías
**Dado** que el sistema detecta patrones sospechosos
**Cuando** ocurren eventos anómalos
**Entonces** debe:
- Marcar automáticamente eventos sospechosos:
  - Login desde IP/ubicación inusual
  - Múltiples intentos fallidos
  - Acceso fuera de horario habitual
  - Cambios masivos inusuales
  - Escalada de privilegios
- Sección "Alertas de Seguridad" destacada
- Notificar a admins de eventos críticos
- Sugerir acciones remediales

### CA-07: Exportación de Logs
**Dado** que se requiere documentación
**Cuando** el admin exporta logs
**Entonces** puede:
- Exportar en formatos: CSV, JSON, Excel, PDF
- Alcance de export:
  - Logs visibles (filtrados)
  - Rango de fechas personalizado
  - Usuario específico
  - Tipo de eventos
- Incluir:
  - Resumen ejecutivo (para PDF)
  - Detalles completos
  - Solo eventos críticos
- Programar exports automáticos periódicos
- Envío automático a compliance team

### CA-08: Cumplimiento y Retención
**Dado** que existen regulaciones de compliance
**Cuando** el admin gestiona retención
**Entonces** puede:
- Ver política de retención actual (días)
- Configurar diferentes retenciones por tipo:
  - Eventos críticos: retención indefinida
  - Importantes: 365 días
  - Informativos: 90 días
- Archivar logs antiguos (storage frío)
- Restaurar logs archivados para investigación
- Garantizar inmutabilidad de logs (no editables)

### CA-09: Búsqueda Full-Text
**Dado** que el admin busca un evento específico
**Cuando** usa búsqueda de texto
**Entonces** puede:
- Buscar en todos los campos de logs
- Búsqueda de palabras clave
- Operadores: AND, OR, NOT
- Búsqueda por fragmento de mensaje de error
- Búsqueda por ID de recurso
- Resultados ordenados por relevancia
- Highlighting de términos encontrados

### CA-10: Integración con SIEM
**Dado** que la organización usa herramientas SIEM
**Cuando** se configura integración
**Entonces** puede:
- Enviar logs en tiempo real a:
  - Splunk
  - ELK Stack (Elasticsearch, Logstash, Kibana)
  - Azure Sentinel
  - Custom SIEM
- Formato de logs configurable (JSON, Syslog)
- Webhook para eventos críticos
- API para consumo de logs externos

---

## Notas Técnicas

### Frontend Components
```
src/pages/admin/audit/
├── AuditLogPage.tsx
├── AuditLogTable.tsx
├── LogDetailPanel.tsx
├── AdvancedFilters.tsx
├── UserTimeline.tsx
├── SecurityAlerts.tsx
└── ExportTools.tsx
```

### TypeScript Interfaces
```typescript
interface AuditLog {
  id: string;
  timestamp: Date;
  userId: string;
  userName: string;
  action: AuditAction;
  resource: string;
  resourceId?: string;
  result: 'success' | 'failure' | 'denied';
  severity: 'critical' | 'important' | 'info';
  ipAddress: string;
  userAgent: string;
  location?: GeoLocation;
  changes?: {
    before: any;
    after: any;
  };
  errorMessage?: string;
  metadata?: Record<string, any>;
}

enum AuditAction {
  LOGIN = 'auth.login',
  LOGOUT = 'auth.logout',
  USER_CREATE = 'user.create',
  USER_UPDATE = 'user.update',
  USER_DELETE = 'user.delete',
  ROLE_CHANGE = 'user.role_change',
  CONTENT_CREATE = 'content.create',
  CONTENT_UPDATE = 'content.update',
  CONTENT_DELETE = 'content.delete',
  CONFIG_UPDATE = 'config.update',
  DATA_EXPORT = 'data.export',
  // ... más acciones
}

interface AuditFilter {
  startDate?: Date;
  endDate?: Date;
  userId?: string;
  actions?: AuditAction[];
  resources?: string[];
  result?: ('success' | 'failure' | 'denied')[];
  severity?: ('critical' | 'important' | 'info')[];
  ipAddress?: string;
  searchText?: string;
}
```

### Backend API Endpoints
```typescript
// GET /api/admin/audit?page=1&limit=50&filters=...
// GET /api/admin/audit/:logId
// GET /api/admin/audit/user/:userId
// GET /api/admin/audit/alerts
// POST /api/admin/audit/export
// GET /api/admin/audit/retention-policy
// PUT /api/admin/audit/retention-policy
// POST /api/admin/audit/archive
```

### Audit Logging Implementation
```typescript
// Middleware to log all actions
const auditMiddleware = async (req, res, next) => {
  const startTime = Date.now();

  // Store original res.json
  const originalJson = res.json;

  res.json = function(data) {
    const duration = Date.now() - startTime;

    // Log after response
    logAuditEvent({
      userId: req.user?.id,
      action: determineAction(req.method, req.path),
      resource: determineResource(req.path),
      resourceId: req.params.id,
      result: res.statusCode < 400 ? 'success' : 'failure',
      severity: determineSeverity(req.method, req.path, res.statusCode),
      ipAddress: req.ip,
      userAgent: req.headers['user-agent'],
      changes: captureChanges(req.method, req.body),
      duration,
      errorMessage: res.statusCode >= 400 ? data.error : undefined
    });

    return originalJson.call(this, data);
  };

  next();
};

// Anomaly detection
const detectAnomalies = async (log: AuditLog) => {
  const checks = [
    checkUnusualLocation(log),
    checkUnusualTime(log),
    checkRapidActions(log),
    checkPrivilegeEscalation(log),
    checkMassActions(log)
  ];

  const anomalies = await Promise.all(checks);
  const suspicious = anomalies.some(a => a.isSuspicious);

  if (suspicious) {
    await createSecurityAlert({
      logId: log.id,
      userId: log.userId,
      anomalies: anomalies.filter(a => a.isSuspicious),
      severity: 'high',
      requiresAction: true
    });

    await notifySecurityTeam(log, anomalies);
  }
};
```

### Database Schema
```sql
CREATE TABLE audit_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  timestamp TIMESTAMP NOT NULL DEFAULT NOW(),
  user_id UUID REFERENCES users(id),
  action VARCHAR(100) NOT NULL,
  resource VARCHAR(100) NOT NULL,
  resource_id VARCHAR(100),
  result VARCHAR(20) NOT NULL CHECK (result IN ('success', 'failure', 'denied')),
  severity VARCHAR(20) NOT NULL CHECK (severity IN ('critical', 'important', 'info')),
  ip_address INET NOT NULL,
  user_agent TEXT,
  location JSONB,
  changes JSONB,
  error_message TEXT,
  metadata JSONB,
  is_suspicious BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Partitioning by month for performance
CREATE TABLE audit_logs_y2024m01 PARTITION OF audit_logs
    FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');

-- Indexes
CREATE INDEX idx_audit_timestamp ON audit_logs(timestamp DESC);
CREATE INDEX idx_audit_user ON audit_logs(user_id, timestamp DESC);
CREATE INDEX idx_audit_action ON audit_logs(action);
CREATE INDEX idx_audit_suspicious ON audit_logs(is_suspicious) WHERE is_suspicious = TRUE;
CREATE INDEX idx_audit_search ON audit_logs USING gin(to_tsvector('english',
  coalesce(action, '') || ' ' || coalesce(resource, '') || ' ' || coalesce(error_message, '')));
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Página de audit logs implementada
- [ ] Tabla con paginación y ordenamiento
- [ ] Filtros avanzados multi-criterio
- [ ] Vista detallada de logs
- [ ] Timeline de usuario
- [ ] Detección de anomalías
- [ ] Sistema de exportación
- [ ] Búsqueda full-text
- [ ] Diseño responsive

### Backend
- [ ] API endpoints de audit
- [ ] Middleware de auditoría universal
- [ ] Sistema de detección de anomalías
- [ ] Queries optimizadas (partitioning)
- [ ] Sistema de retención y archivado
- [ ] Integración con SIEM
- [ ] Inmutabilidad de logs

### Testing
- [ ] Tests unitarios
- [ ] Tests de middleware de audit
- [ ] Tests de detección de anomalías
- [ ] Tests de performance (búsqueda en millones de logs)

### Documentación
- [ ] API documentation
- [ ] Guía de interpretación de logs
- [ ] Procedimientos de investigación
- [ ] Política de retención

---

## Dependencias

### Depende de
- **US-005-13**: AdminDashboardPage - Navegación
- Todas las funcionalidades que generan logs

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Performance con millones de logs | Alta | Alto | Partitioning, índices, archivado |
| Pérdida de logs críticos | Baja | Crítico | Replicación, backups, inmutabilidad |
| Falsos positivos en anomalías | Media | Medio | Ajuste de algoritmos, feedback loop |

---

## Estimación Detallada (3 SP = 0.5 días)

| Tarea | Horas |
|-------|-------|
| Diseño UX/UI | 4h |
| Componentes frontend | 6h |
| API endpoints | 6h |
| Middleware de auditoría | 6h |
| Detección de anomalías | 6h |
| Sistema de export | 4h |
| Testing | 4h |
| **TOTAL** | **36h** |

---

## Tags

#admin-interface #audit-logs #security #compliance #monitoring #anomaly-detection #forensics #pending #phase4

---

**Creado**: 2025-10-28
**Estado**: Pendiente
**Versión**: 1.0
