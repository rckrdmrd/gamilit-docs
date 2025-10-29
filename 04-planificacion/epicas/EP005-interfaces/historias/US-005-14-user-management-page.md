# US-005-14: UserManagementPage - Admin User Management

## Información Básica

- **ID**: US-005-14
- **Título**: UserManagementPage - Gestión Completa de Usuarios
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
**Quiero** gestionar todos los usuarios (estudiantes, profesores, admins) con capacidades de CRUD, búsqueda avanzada, asignación de roles y acciones masivas
**Para** mantener la base de usuarios actualizada, gestionar permisos, resolver problemas de acceso y garantizar la integridad de los datos

---

## Criterios de Aceptación

### CA-01: Vista de Lista de Usuarios
**Dado** que un admin accede a /admin/users
**Cuando** la página se carga
**Entonces** debe ver:
- Tabla con columnas: Avatar, Nombre completo, Email, Rol, Estado, Última conexión, Acciones
- Filtros avanzados: Por rol (student/teacher/admin), por estado (active/inactive/suspended), por institución, por fecha de registro
- Buscador con autocompletado por: nombre, email, ID
- Paginación: 25/50/100/Todos
- Ordenamiento por cualquier columna
- Indicadores visuales: 🟢 Activo, 🟡 Pendiente verificación, 🔴 Suspendido, ⚫ Inactivo
- Botón [+ Crear Usuario] prominente

### CA-02: Búsqueda Avanzada Multi-Criterio
**Dado** que el admin necesita encontrar usuarios específicos
**Cuando** usa la búsqueda avanzada
**Entonces** puede filtrar por:
- Texto: nombre, apellido, email, ID
- Rol: múltiple selección (student, teacher, admin, coordinator)
- Estado de cuenta
- Institución/Sede
- Rango de fechas: Registro, última conexión
- Rendimiento académico: rango de promedio (solo estudiantes)
- Actividad: activos últimos X días
- Campos personalizados (si existen)
- Guardar búsquedas frecuentes como favoritos

### CA-03: Perfil Detallado de Usuario
**Dado** que el admin selecciona un usuario
**Cuando** accede al perfil completo
**Entonces** debe ver tabs:
- **Información Personal**: Datos de contacto, institución, rol, editar
- **Actividad**: Última conexión, historial de sesiones, dispositivos usados
- **Rendimiento**: (Si es estudiante) Promedio, clases, progreso
- **Permisos**: Roles asignados, permisos específicos, editar
- **Auditoría**: Cambios realizados en la cuenta (quién, cuándo, qué)
- **Acciones**: Botones de gestión rápida

### CA-04: Crear Nuevo Usuario
**Dado** que el admin crea un usuario manualmente
**Cuando** completa el formulario
**Entonces** debe ingresar:
- Nombre completo (requerido)
- Email (requerido, validación de formato)
- Rol: Student, Teacher, Admin, Custom
- Institución/Sede
- Contraseña temporal o enviar link de activación
- Estado inicial: Activo, Pendiente verificación
- Asignar a clases (si es estudiante)
- Permisos especiales (si aplica)
- Notificar al usuario por email
- [Guardar] [Guardar y Crear Otro]

### CA-05: Edición de Usuario
**Dado** que el admin edita un usuario existente
**Cuando** modifica datos
**Entonces** puede cambiar:
- Información personal (nombre, email, etc.)
- Rol (con confirmación si es downgrade)
- Estado de cuenta (activar, suspender, eliminar)
- Contraseña (resetear y enviar nueva)
- Permisos y roles adicionales
- Institución/Clase asignada
- Campos personalizados
- Registro de auditoría automático de cambios

### CA-06: Gestión de Roles y Permisos
**Dado** que el sistema tiene roles personalizables
**Cuando** el admin gestiona permisos
**Entonces** puede:
- Ver roles predefinidos: Student, Teacher, Admin, Coordinator
- Crear roles personalizados con nombre y descripción
- Asignar permisos granulares por módulo:
  - Ver, Crear, Editar, Eliminar (CRUD)
  - Acceso a secciones específicas
  - Límites de acciones (ej: crear max 10 clases)
- Asignar rol a usuario con fecha de expiración (opcional)
- Ver todos los usuarios con un rol específico
- Clonar rol existente para personalización

### CA-07: Acciones Masivas
**Dado** que el admin selecciona múltiples usuarios
**Cuando** aplica una acción masiva
**Entonces** puede:
- Seleccionar usuarios mediante checkboxes o "Seleccionar todos"
- Acciones disponibles:
  - Cambiar estado (activar, suspender, eliminar)
  - Cambiar rol
  - Asignar a institución/clase
  - Enviar notificación/email masivo
  - Exportar datos seleccionados
  - Resetear contraseñas (con confirmación)
- Confirmación antes de ejecutar acción crítica
- Progreso visual para operaciones largas
- Reporte de éxito/errores al finalizar

### CA-08: Suspensión y Eliminación Segura
**Dado** que un usuario debe ser suspendido o eliminado
**Cuando** el admin ejecuta la acción
**Entonces** el sistema debe:
- **Suspender**: Bloquea acceso pero mantiene todos los datos, puede reactivarse
- **Eliminar Soft**: Marca como eliminado, datos ocultos pero recuperables
- **Eliminar Hard**: Eliminación permanente (requiere confirmación triple)
  - Modal de advertencia con checkbox: "Entiendo que esto es irreversible"
  - Ingresar texto de confirmación: "ELIMINAR PERMANENTEMENTE"
  - Solo super-admins pueden ejecutar
- Antes de eliminar: Opción de exportar datos del usuario
- Registro completo en audit log

### CA-09: Historial de Actividad de Usuario
**Dado** que el admin necesita auditar actividad
**Cuando** visualiza el historial
**Entonces** debe ver:
- Timeline cronológico de acciones del usuario
- Por evento: fecha/hora, tipo de acción, IP, dispositivo, resultado
- Filtros: Por tipo de acción, por fecha, por resultado (éxito/error)
- Eventos importantes:
  - Login exitoso/fallido
  - Cambios de contraseña
  - Acceso a secciones sensibles
  - Creación/modificación de contenido
  - Transacciones económicas
- Exportar historial como CSV/JSON
- Flagging de actividad sospechosa

### CA-10: Exportación e Importación de Usuarios
**Dado** que se necesita gestión masiva
**Cuando** el admin importa/exporta
**Entonces** puede:
- **Exportar**:
  - Formato: CSV, Excel, JSON
  - Alcance: Todos, Filtrados, Seleccionados
  - Campos incluidos: Todos o selección personalizada
  - Incluir datos sensibles (con confirmación)
- **Importar**:
  - Template CSV/Excel descargable
  - Validación de datos antes de importar
  - Preview de cambios
  - Manejo de errores: reporte de filas inválidas
  - Opción: Crear nuevos o actualizar existentes
  - Rollback automático si hay errores críticos

---

## Notas Técnicas

### Frontend Components
```
src/pages/admin/users/
├── UserManagementPage.tsx
├── UserListTable.tsx
├── UserDetailPanel.tsx
├── CreateUserModal.tsx
├── EditUserModal.tsx
├── RolePermissionsManager.tsx
├── BulkActionsPanel.tsx
├── UserActivityTimeline.tsx
└── ImportExportTools.tsx
```

### TypeScript Interfaces
```typescript
interface User {
  id: string;
  email: string;
  fullName: string;
  role: UserRole;
  status: 'active' | 'inactive' | 'suspended' | 'pending_verification';
  institutionId?: string;
  createdAt: Date;
  lastLogin?: Date;
  permissions: Permission[];
  metadata: UserMetadata;
}

interface UserRole {
  id: string;
  name: string;
  displayName: string;
  permissions: Permission[];
  isCustom: boolean;
  expiresAt?: Date;
}

interface Permission {
  resource: string;           // 'users', 'classes', 'content', etc.
  actions: ('view' | 'create' | 'edit' | 'delete')[];
  constraints?: Constraint[];  // Limitations or conditions
}

interface UserActivity {
  id: string;
  userId: string;
  action: string;
  details: any;
  ipAddress: string;
  userAgent: string;
  timestamp: Date;
  result: 'success' | 'failure';
  isSuspicious: boolean;
}

interface BulkAction {
  action: 'activate' | 'suspend' | 'delete' | 'change_role' | 'notify';
  userIds: string[];
  payload?: any;
  confirmation: boolean;
}
```

### Backend API Endpoints
```typescript
// GET /api/admin/users?page=1&limit=50&filters=...
// GET /api/admin/users/:userId
// POST /api/admin/users
// PUT /api/admin/users/:userId
// DELETE /api/admin/users/:userId
// POST /api/admin/users/bulk
// GET /api/admin/users/:userId/activity
// GET /api/admin/roles
// POST /api/admin/roles
// PUT /api/admin/roles/:roleId
// DELETE /api/admin/roles/:roleId
// POST /api/admin/users/export
// POST /api/admin/users/import
```

### Security Measures
```typescript
// Audit logging for all user management actions
const auditUserAction = async (
  adminId: string,
  action: string,
  targetUserId: string,
  changes: any
) => {
  await db.query(`
    INSERT INTO admin_audit_log (admin_id, action, target_user_id, changes, ip_address, user_agent)
    VALUES ($1, $2, $3, $4, $5, $6)
  `, [adminId, action, targetUserId, JSON.stringify(changes), req.ip, req.headers['user-agent']]);
};

// Permission validation middleware
const requirePermission = (resource: string, action: string) => {
  return async (req, res, next) => {
    const hasPermission = await checkUserPermission(
      req.admin.id,
      resource,
      action
    );

    if (!hasPermission) {
      auditUserAction(req.admin.id, 'permission_denied', req.params.userId, { resource, action });
      return res.status(403).json({ error: 'Insufficient permissions' });
    }

    next();
  };
};
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Página de gestión de usuarios implementada
- [ ] CRUD completo de usuarios
- [ ] Búsqueda avanzada multi-criterio
- [ ] Perfil detallado de usuario
- [ ] Sistema de roles y permisos
- [ ] Acciones masivas
- [ ] Suspensión y eliminación segura
- [ ] Historial de actividad
- [ ] Importación/Exportación
- [ ] Diseño responsive

### Backend
- [ ] API endpoints completos
- [ ] Sistema de permisos granulares
- [ ] Audit logging completo
- [ ] Validaciones de seguridad
- [ ] Manejo de importación CSV/Excel
- [ ] Soft delete implementation

### Testing
- [ ] Tests unitarios (>80%)
- [ ] Tests de permisos
- [ ] Tests de seguridad
- [ ] Tests de importación/exportación
- [ ] Penetration testing

### Documentación
- [ ] API documentation
- [ ] Manual de gestión de usuarios
- [ ] Guía de roles y permisos
- [ ] Template de importación

---

## Dependencias

### Depende de
- **US-005-13**: AdminDashboardPage - Navegación
- **US-001-01**: Sistema de autenticación

### Bloquea a
- Otras funcionalidades admin que requieren gestión de usuarios

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Eliminación accidental de usuarios | Media | Crítico | Soft delete, confirmaciones múltiples, backups |
| Escalada de privilegios | Baja | Crítico | Validación estricta de permisos, audit logging |
| Importación de datos corruptos | Alta | Alto | Validación exhaustiva, preview, rollback |

---

## Estimación Detallada (13 SP = 2.5 días)

| Tarea | Horas |
|-------|-------|
| Diseño UX/UI | 10h |
| Componentes de gestión | 12h |
| Sistema de roles/permisos | 12h |
| API endpoints | 12h |
| Acciones masivas | 8h |
| Importación/Exportación | 10h |
| Sistema de auditoría | 8h |
| Testing | 12h |
| Documentación | 6h |
| **TOTAL** | **90h** |

---

## Tags

#admin-interface #user-management #permissions #roles #security #audit-log #crud #pending #phase4

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente
**Versión**: 1.0
