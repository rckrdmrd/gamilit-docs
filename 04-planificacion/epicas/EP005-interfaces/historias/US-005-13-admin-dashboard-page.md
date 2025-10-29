# US-005-13: AdminDashboardPage - Admin Main Dashboard

## Información Básica

- **ID**: US-005-13
- **Título**: AdminDashboardPage - Dashboard Administrativo Principal
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 4 - Admin Suite
- **Sprint**: TBD
- **Estimación**: 13 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente
- **Rol**: Administrator

---

## Historia de Usuario

**Como** administrador de la plataforma Gamilit
**Quiero** acceder a un dashboard que me muestre métricas globales de la plataforma, estado del sistema, usuarios activos y herramientas de administración
**Para** monitorear la salud de la plataforma, gestionar recursos, detectar problemas y tomar decisiones estratégicas basadas en datos

---

## Criterios de Aceptación

### CA-01: Vista Principal Administrativa
**Dado** que un administrador accede a /admin/dashboard
**Cuando** la página se carga con autenticación y permisos validados
**Entonces** debe visualizar:
- Header con: logo institucional, nombre del admin, rol, notificaciones críticas
- Navegación: Dashboard, Usuarios, Sistema, Analytics, Configuración, Auditoría
- Selector de alcance: Institución completa, Sede específica, Período temporal
- Indicadores de estado del sistema: Operational (verde), Degraded (amarillo), Critical (rojo)
- Acceso rápido a funciones críticas
- Layout responsive para desktop

### CA-02: KPIs Globales de la Plataforma
**Dado** que el admin visualiza métricas principales
**Cuando** accede a la sección de KPIs
**Entonces** debe ver widgets con:

**Usuarios Totales**
- Total de usuarios registrados (estudiantes + profesores)
- Usuarios activos (últimas 24h, 7 días, 30 días)
- Nuevos registros (día, semana, mes)
- Tasa de crecimiento (%)
- Gráfico de tendencia temporal

**Rendimiento Académico Global**
- Promedio general de todas las clases
- Tasa de completación de módulos
- Actividades completadas (total)
- Tiempo promedio de estudio por estudiante
- Distribución de calificaciones (histograma)

**Uso de la Plataforma**
- Usuarios concurrentes actuales
- Sesiones activas
- Pico de conexiones (horario)
- Tiempo promedio de sesión
- Páginas más visitadas

**Salud del Sistema**
- Uptime (disponibilidad)
- Latencia promedio de APIs (ms)
- Tasa de errores (%)
- Uso de recursos: CPU, RAM, Storage
- Alertas activas (críticas/warning)

### CA-03: Gestión de Usuarios Rápida
**Dado** que el admin necesita gestionar usuarios
**Cuando** accede al panel de usuarios
**Entonces** debe ver:
- Últimos usuarios registrados (5 recientes)
- Usuarios pendientes de activación/aprobación
- Acciones rápidas:
  - [Aprobar Cuenta]
  - [Suspender Usuario]
  - [Restablecer Contraseña]
  - [Cambiar Rol]
- Búsqueda rápida de usuario por email, nombre, ID
- Indicadores de riesgo (cuentas sospechosas, múltiples intentos fallidos)

### CA-04: Monitoreo de Clases e Instituciones
**Dado** que la plataforma tiene múltiples instituciones/sedes
**Cuando** el admin visualiza el panel institucional
**Entonces** debe ver:
- Lista de instituciones con métricas por cada una:
  - Nombre, # de profesores, # de estudiantes, # de clases
  - Rendimiento promedio
  - Estado de licenciamiento (activo, por vencer, vencido)
  - Última actividad
- Comparativa entre instituciones (gráfico de barras)
- Clases más grandes
- Clases con problemas detectados
- Acceso rápido a gestión detallada

### CA-05: Alertas y Notificaciones Críticas
**Dado** que ocurren eventos importantes en el sistema
**Cuando** el admin revisa notificaciones
**Entonces** debe ver:
- Panel de alertas con categorías:
  - 🔴 Críticas: Sistema caído, error de BD, ataque detectado
  - 🟡 Importantes: Uso alto de recursos, errores recurrentes
  - 🔵 Informativas: Actualizaciones, reportes programados
- Por alerta:
  - Timestamp
  - Descripción del problema
  - Componente afectado
  - Severidad
  - Acciones sugeridas
  - Botón [Resolver] [Escalar] [Ignorar]
- Historial de alertas resueltas
- Configuración de umbrales de alertas

### CA-06: Analíticas de Contenido
**Dado** que hay contenido educativo en la plataforma
**Cuando** el admin visualiza analytics de contenido
**Entonces** debe ver:
- Módulos más populares (mayor uso)
- Mecánicas educativas más usadas
- Contenido con mayor tasa de abandono
- Contenido con mejor rendimiento académico
- Tiempo promedio por tipo de actividad
- Sugerencias de optimización de contenido

### CA-07: Logs de Sistema en Tiempo Real
**Dado** que el admin necesita monitorear actividad
**Cuando** accede al stream de logs
**Entonces** debe ver:
- Feed en tiempo real de eventos del sistema
- Tipos de eventos: Login, Logout, Creación de contenido, Errores, Transacciones
- Filtros: Por tipo, por usuario, por módulo, por severidad
- Búsqueda en logs con palabras clave
- Opción de pausar stream
- Exportar logs como JSON/CSV
- Integración con herramientas externas (Sentry, DataDog)

### CA-08: Gestión de Licencias y Facturación
**Dado** que la plataforma tiene modelo de licenciamiento
**Cuando** el admin visualiza estado de licencias
**Entonces** debe ver:
- Licencias activas por institución
- Fecha de vencimiento próximo (alertas)
- Uso vs capacidad contratada
- Histórico de facturación
- Botones:
  - [Renovar Licencia]
  - [Upgrade de Plan]
  - [Generar Factura]
  - [Contactar Soporte]

### CA-09: Acciones Masivas y Herramientas
**Dado** que el admin necesita ejecutar operaciones
**Cuando** usa herramientas administrativas
**Entonces** puede:
- Enviar anuncio global a todos los usuarios
- Programar mantenimiento con notificación automática
- Ejecutar scripts de limpieza de datos
- Regenerar caché global
- Exportar datos masivos
- Ejecutar backups manuales
- Sincronizar con sistemas externos (LMS, SIS)
- Acceso a consola de comandos (con permisos especiales)

### CA-10: Reportes Ejecutivos
**Dado** que se necesitan reportes para directivos
**Cuando** el admin genera reportes
**Entonces** puede crear:
- Reporte mensual de uso de plataforma
- Reporte de rendimiento académico institucional
- Reporte de crecimiento de usuarios
- Reporte financiero (si aplica)
- Reporte de incidencias técnicas
- Formato: PDF ejecutivo, Excel con datos, Dashboard interactivo
- Programar envío automático por email
- Templates personalizables

---

## Notas Técnicas

### Frontend Components
```
src/pages/admin/
├── AdminDashboardPage.tsx
├── KPIWidgets.tsx
├── UserManagementPanel.tsx
├── InstitutionMonitor.tsx
├── AlertsPanel.tsx
├── ContentAnalytics.tsx
├── SystemLogsStream.tsx
├── LicensingPanel.tsx
├── AdminTools.tsx
└── ExecutiveReports.tsx
```

### TypeScript Interfaces
```typescript
interface AdminDashboard {
  admin: AdminProfile;
  kpis: GlobalKPIs;
  users: UserMetrics;
  institutions: InstitutionMetrics[];
  alerts: SystemAlert[];
  contentAnalytics: ContentAnalytics;
  systemHealth: SystemHealth;
  licensing: LicensingInfo;
}

interface GlobalKPIs {
  totalUsers: number;
  activeUsers: {
    last24h: number;
    last7days: number;
    last30days: number;
  };
  newRegistrations: {
    today: number;
    thisWeek: number;
    thisMonth: number;
  };
  growthRate: number;
  averageAcademicPerformance: number;
  totalActivitiesCompleted: number;
  concurrentUsers: number;
  systemUptime: number;
  errorRate: number;
}

interface SystemAlert {
  id: string;
  type: 'critical' | 'important' | 'info';
  category: 'system' | 'security' | 'performance' | 'business';
  title: string;
  description: string;
  component: string;
  timestamp: Date;
  status: 'active' | 'resolved' | 'ignored';
  actions: AlertAction[];
}

interface SystemHealth {
  status: 'operational' | 'degraded' | 'critical';
  uptime: number;
  latency: number;
  errorRate: number;
  resources: {
    cpu: number;
    memory: number;
    storage: number;
  };
  services: ServiceStatus[];
}

interface LicensingInfo {
  institutionId: string;
  plan: 'basic' | 'professional' | 'enterprise';
  maxUsers: number;
  currentUsers: number;
  expiresAt: Date;
  status: 'active' | 'expiring_soon' | 'expired';
  features: string[];
  billing: BillingInfo;
}
```

### Backend API Endpoints
```typescript
// GET /api/admin/dashboard
// GET /api/admin/kpis?scope=global&period=30d
// GET /api/admin/users/summary
// GET /api/admin/institutions
// GET /api/admin/alerts?status=active
// GET /api/admin/content/analytics
// GET /api/admin/system/health
// GET /api/admin/system/logs?limit=100
// GET /api/admin/licensing/:institutionId
// POST /api/admin/tools/execute
// POST /api/admin/reports/generate
```

### Security & Permissions
```typescript
// Role-based access control
enum AdminPermission {
  VIEW_DASHBOARD = 'admin:dashboard:view',
  MANAGE_USERS = 'admin:users:manage',
  VIEW_ANALYTICS = 'admin:analytics:view',
  SYSTEM_CONFIG = 'admin:system:config',
  EXECUTE_TOOLS = 'admin:tools:execute',
  MANAGE_LICENSING = 'admin:licensing:manage',
  VIEW_AUDIT_LOGS = 'admin:audit:view'
}

// Middleware for permission checking
const requirePermission = (permission: AdminPermission) => {
  return (req, res, next) => {
    if (!req.user.permissions.includes(permission)) {
      return res.status(403).json({ error: 'Forbidden' });
    }
    next();
  };
};
```

### Real-Time Monitoring
```typescript
// WebSocket for real-time admin updates
class AdminDashboardWebSocket {
  connect(adminId: string) {
    this.ws = new WebSocket(`wss://api.gamilit.com/ws/admin/${adminId}`);

    this.ws.onmessage = (event) => {
      const message = JSON.parse(event.data);

      switch (message.type) {
        case 'alert.created':
          this.handleNewAlert(message.data);
          break;
        case 'user.registered':
          this.updateUserMetrics(message.data);
          break;
        case 'system.health_change':
          this.updateSystemHealth(message.data);
          break;
        case 'concurrent_users.updated':
          this.updateConcurrentUsers(message.data);
          break;
      }
    };
  }
}
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] AdminDashboardPage implementada
- [ ] Widgets de KPIs globales
- [ ] Panel de gestión de usuarios
- [ ] Monitoreo de instituciones
- [ ] Sistema de alertas con acciones
- [ ] Analytics de contenido
- [ ] Stream de logs en tiempo real
- [ ] Panel de licenciamiento
- [ ] Herramientas administrativas
- [ ] Generación de reportes ejecutivos
- [ ] WebSocket para updates en tiempo real
- [ ] Diseño responsive

### Backend
- [ ] API endpoints de admin
- [ ] Queries optimizadas para métricas globales
- [ ] Sistema de alertas automáticas
- [ ] Agregación de analytics
- [ ] WebSocket server para admin
- [ ] Sistema de permisos granulares
- [ ] Logging y auditoría
- [ ] Generación de reportes PDF/Excel

### Testing
- [ ] Tests unitarios (>80%)
- [ ] Tests de permisos y seguridad
- [ ] Tests de integración API
- [ ] Tests de performance (dashboard <2s)
- [ ] Tests de WebSocket
- [ ] Penetration testing

### Documentación
- [ ] API documentation
- [ ] Manual de administración
- [ ] Guía de resolución de alertas
- [ ] Documentación de permisos

### Seguridad
- [ ] Autenticación 2FA para admins
- [ ] Rate limiting en endpoints sensibles
- [ ] Audit logging completo
- [ ] Encriptación de datos sensibles
- [ ] Revisión de seguridad aprobada

---

## Dependencias

### Depende de
- **US-001-01**: Sistema de autenticación con roles
- **US-005-14**: UserManagementPage - Gestión detallada de usuarios
- **US-005-15**: SystemConfigPage - Configuración del sistema

### Bloquea a
- **US-005-14**: UserManagementPage - Navegación
- **US-005-15**: SystemConfigPage - Navegación
- **US-005-16**: AnalyticsPage - Navegación
- **US-005-17**: AuditLogPage - Navegación

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Exposición de datos sensibles | Baja | Crítico | Permisos granulares, auditoría, encriptación |
| Performance con datos masivos | Alta | Alto | Agregación previa, caching, paginación |
| Acceso no autorizado | Baja | Crítico | 2FA obligatorio, rate limiting, monitoring |
| Complejidad UI abrumadora | Media | Medio | Personalización, roles con vistas específicas |

---

## Estimación Detallada (13 SP = 2.5 días)

| Tarea | Horas |
|-------|-------|
| Diseño UX/UI | 10h |
| Componentes de KPIs | 10h |
| Sistema de alertas | 8h |
| API endpoints | 12h |
| Sistema de permisos | 8h |
| WebSocket real-time | 10h |
| Panel de licenciamiento | 6h |
| Herramientas admin | 10h |
| Generación de reportes | 8h |
| Sistema de seguridad | 10h |
| Testing | 12h |
| Documentación | 6h |
| **TOTAL** | **110h** |

---

## Tags

#admin-dashboard #platform-monitoring #kpis #system-health #alerts #licensing #security #admin-interface #pending #phase4

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente
**Versión**: 1.0
