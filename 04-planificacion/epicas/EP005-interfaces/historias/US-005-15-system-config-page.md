# US-005-15: SystemConfigPage - System Configuration

## Información Básica

- **ID**: US-005-15
- **Título**: SystemConfigPage - Configuración del Sistema
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 4 - Admin Suite
- **Sprint**: TBD
- **Estimación**: 8 Story Points
- **Complejidad**: Media-Alta
- **Prioridad**: Alta
- **Estado**: Pendiente
- **Rol**: Administrator

---

## Historia de Usuario

**Como** administrador de la plataforma Gamilit
**Quiero** configurar parámetros globales del sistema, ajustes de seguridad, integraciones y personalizaciones institucionales
**Para** adaptar la plataforma a las necesidades específicas de la institución, garantizar seguridad y optimizar funcionamiento

---

## Criterios de Aceptación

### CA-01: Navegación de Configuración
**Dado** que un admin accede a /admin/settings
**Cuando** la página se carga
**Entonces** debe ver secciones:
- General: Información institucional, logo, idioma, zona horaria
- Seguridad: Políticas de contraseñas, 2FA, sesiones
- Notificaciones: Configuración de emails, SMS, push
- Integraciones: LMS externos, SSO, APIs
- Economía: Configuración de Cacao Coins, precios
- Contenido: Moderación, límites, políticas
- Avanzado: Caché, logs, mantenimiento

### CA-02: Configuración General
**Dado** que el admin configura ajustes generales
**Cuando** edita configuración institucional
**Entonces** puede:
- Nombre de institución
- Logo (upload, dimensiones recomendadas)
- Colores corporativos (theme personalizado)
- Idioma por defecto (ES, EN, otros)
- Zona horaria
- Formatos: Fecha, hora, moneda
- Información de contacto
- URLs personalizadas (dominio custom)
- [Guardar Cambios] con confirmación visual

### CA-03: Políticas de Seguridad
**Dado** que se configuran políticas de seguridad
**Cuando** el admin ajusta parámetros
**Entonces** puede definir:
- **Contraseñas**:
  - Longitud mínima (8-20 caracteres)
  - Complejidad: mayúsculas, números, símbolos
  - Expiración (días, nunca)
  - Historial: No repetir últimas X contraseñas
- **Autenticación**:
  - 2FA obligatorio para: Todos, Solo admins/profesores, Opcional
  - Métodos 2FA: App, SMS, Email
  - Recordar dispositivo (días)
- **Sesiones**:
  - Timeout de inactividad (minutos)
  - Sesiones concurrentes permitidas
  - Cerrar sesiones remotamente
- **Bloqueos**:
  - Intentos fallidos antes de bloqueo
  - Duración de bloqueo (minutos)
  - Whitelist de IPs (opcional)

### CA-04: Configuración de Notificaciones
**Dado** que el sistema envía notificaciones
**Cuando** el admin configura canales
**Entonces** puede:
- **Email**:
  - Servidor SMTP: host, puerto, usuario, contraseña
  - Email remitente (from)
  - Templates de emails personalizables
  - Test de envío
- **Push Notifications**:
  - Activar/desactivar
  - Proveedor: Firebase, OneSignal, custom
  - Credenciales API
- **SMS** (opcional):
  - Proveedor: Twilio, etc.
  - Credenciales
  - Número remitente
- **Preferencias por tipo**:
  - Qué eventos generan notificación
  - Canales por tipo de usuario

### CA-05: Integraciones Externas
**Dado** que la institución usa sistemas externos
**Cuando** el admin configura integraciones
**Entonces** puede:
- **SSO (Single Sign-On)**:
  - Proveedor: Google, Microsoft, SAML custom
  - Configuración de credenciales
  - Mapeo de roles
  - Activar/desactivar auto-provisioning
- **LMS Integration**:
  - Moodle, Canvas, Blackboard
  - API keys
  - Sincronización de clases/estudiantes
  - Periodicidad de sync
- **Google Classroom**:
  - OAuth credentials
  - Sincronización bidireccional
- **APIs Custom**:
  - Webhooks para eventos
  - API keys para integraciones externas
  - Rate limits

### CA-06: Economía y Gamificación
**Dado** que la plataforma usa Cacao Coins
**Cuando** el admin configura economía
**Entonces** puede:
- Balance inicial de nuevos estudiantes
- Tasas de recompensa por actividad:
  - XP por actividad completada
  - Coins por puntuación obtenida
  - Multiplicadores por racha
- Precios de items en tienda (ajuste global con %)
- Límites de acumulación
- Política de expiración de coins (nunca/fecha)
- Eventos económicos (doble coins en fechas)

### CA-07: Moderación de Contenido
**Dado** que usuarios crean contenido
**Cuando** el admin configura moderación
**Entonces** puede:
- Activar moderación previa (revisar antes de publicar)
- Palabras prohibidas (blacklist)
- Límites de caracteres por contenido
- Auto-detección de contenido inapropiado
- Reportes de usuarios: workflow de revisión
- Sanciones automáticas (tras X reportes)

### CA-08: Configuración Avanzada
**Dado** que el admin necesita ajustes técnicos
**Cuando** accede a configuración avanzada
**Entonces** puede:
- **Caché**:
  - Activar/desactivar caching
  - TTL (time to live) por tipo de datos
  - Limpiar caché manualmente
- **Logs**:
  - Nivel de logging: Error, Warning, Info, Debug
  - Retención de logs (días)
  - Integración con servicios externos (Sentry)
- **Mantenimiento**:
  - Programar ventana de mantenimiento
  - Mensaje de mantenimiento personalizado
  - Modo "Solo lectura" temporal
- **Performance**:
  - Límites de rate limiting por endpoint
  - Configuración de CDN
  - Optimización de imágenes

### CA-09: Backup y Restauración
**Dado** que se requieren respaldos
**Cuando** el admin gestiona backups
**Entonces** puede:
- Ver backups programados (frecuencia, hora)
- Ejecutar backup manual inmediato
- Listar backups históricos con fecha/tamaño
- Descargar backup específico
- Restaurar desde backup (con confirmación crítica)
- Configurar almacenamiento: Local, S3, Google Cloud
- Retención: Cuánto tiempo mantener backups

### CA-10: Validación y Preview de Cambios
**Dado** que se modifican configuraciones críticas
**Cuando** el admin guarda cambios
**Entonces** el sistema debe:
- Validar valores ingresados (rangos, formatos)
- Mostrar preview de impacto de cambios importantes
- Confirmar cambios críticos con password de admin
- Opción de "Aplicar y Revertir en 5 min si hay problemas"
- Registro en audit log de todas las modificaciones
- Notificar a otros admins de cambios críticos
- Opción de restaurar configuración previa (rollback)

---

## Notas Técnicas

### Frontend Components
```
src/pages/admin/settings/
├── SystemConfigPage.tsx
├── GeneralSettings.tsx
├── SecuritySettings.tsx
├── NotificationSettings.tsx
├── IntegrationSettings.tsx
├── EconomySettings.tsx
├── ContentModerationSettings.tsx
├── AdvancedSettings.tsx
└── BackupManagement.tsx
```

### TypeScript Interfaces
```typescript
interface SystemConfig {
  general: GeneralConfig;
  security: SecurityConfig;
  notifications: NotificationConfig;
  integrations: IntegrationConfig;
  economy: EconomyConfig;
  moderation: ModerationConfig;
  advanced: AdvancedConfig;
}

interface SecurityConfig {
  passwords: {
    minLength: number;
    requireUppercase: boolean;
    requireNumbers: boolean;
    requireSymbols: boolean;
    expirationDays: number | null;
    preventReuse: number;
  };
  twoFactor: {
    enabled: boolean;
    required: 'all' | 'admins_teachers' | 'optional';
    methods: ('app' | 'sms' | 'email')[];
  };
  sessions: {
    inactivityTimeout: number;
    maxConcurrent: number;
  };
}

interface IntegrationConfig {
  sso: {
    enabled: boolean;
    provider: 'google' | 'microsoft' | 'saml';
    credentials: any;
    autoProvision: boolean;
  };
  lms: {
    provider?: 'moodle' | 'canvas' | 'blackboard';
    apiKey?: string;
    syncEnabled: boolean;
    syncFrequency: number;
  };
}
```

### Backend API Endpoints
```typescript
// GET /api/admin/config
// PUT /api/admin/config/general
// PUT /api/admin/config/security
// PUT /api/admin/config/notifications
// PUT /api/admin/config/integrations
// PUT /api/admin/config/economy
// PUT /api/admin/config/moderation
// PUT /api/admin/config/advanced
// POST /api/admin/config/test (test configurations)
// GET /api/admin/backups
// POST /api/admin/backups/create
// POST /api/admin/backups/:id/restore
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Página de configuración implementada
- [ ] Secciones de configuración por categoría
- [ ] Validaciones de formularios
- [ ] Preview de cambios críticos
- [ ] Gestión de backups
- [ ] Tests de configuración (envío email, SSO)
- [ ] Diseño responsive

### Backend
- [ ] API endpoints de configuración
- [ ] Validación de valores
- [ ] Sistema de rollback
- [ ] Integración con providers externos
- [ ] Gestión de backups automáticos
- [ ] Audit logging de cambios

### Testing
- [ ] Tests unitarios
- [ ] Tests de integraciones
- [ ] Tests de seguridad

### Documentación
- [ ] Manual de configuración
- [ ] Guía de integraciones
- [ ] Best practices

---

## Dependencias

### Depende de
- **US-005-13**: AdminDashboardPage - Navegación
- **US-001-01**: Sistema de autenticación

---

## Estimación Detallada (8 SP = 1.5 días)

| Tarea | Horas |
|-------|-------|
| Diseño UX/UI | 6h |
| Componentes de configuración | 10h |
| API endpoints | 10h |
| Sistema de validación | 6h |
| Integración con providers | 8h |
| Gestión de backups | 6h |
| Testing | 8h |
| Documentación | 4h |
| **TOTAL** | **58h** |

---

## Tags

#admin-interface #system-configuration #security #integrations #settings #backups #pending #phase4

---

**Creado**: 2025-10-28
**Estado**: Pendiente
**Versión**: 1.0
