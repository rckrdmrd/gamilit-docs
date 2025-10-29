# US-002-03: Sistema RBAC Granular con Permisos

**ID**: US-002-03
**Épica**: EP002 - Sistema de Autenticación y Autorización
**Fecha Creación**: 2025-10-28
**Última Actualización**: 2025-10-28

---

## Historia de Usuario

**Como** administrador del sistema
**Quiero** gestionar roles y permisos de forma granular con herencia y controles basados en recursos
**Para** definir accesos precisos y mantener la seguridad del sistema multi-tenant

---

## Valor de Negocio

Un sistema RBAC (Role-Based Access Control) granular permite definir controles de acceso precisos a nivel de recurso, acción y alcance, reduciendo el riesgo de accesos no autorizados. La jerarquía de 5 niveles (Super Admin → User) con herencia de permisos simplifica la administración al heredar automáticamente permisos de roles superiores. Los 25+ permisos granulares cubren todas las operaciones críticas del sistema, y la UI administrativa reduce errores de configuración manual. Los route guards automáticos protegen endpoints sin código adicional en cada controlador.

---

## Criterios de Aceptación

### CA-001: Jerarquía de 5 Niveles de Roles
**DADO** que se define la estructura de roles
**CUANDO** se configuran las relaciones jerárquicas
**ENTONCES** el sistema debe implementar:
1. **Super Admin** (nivel 1) - Control total del sistema multi-tenant
2. **Admin** (nivel 2) - Administración completa de su tenant
3. **Manager** (nivel 3) - Gestión de equipos y operaciones
4. **Editor** (nivel 4) - Creación y edición de contenido
5. **User** (nivel 5) - Acceso básico de lectura

Y debe cumplir:
- Roles superiores heredan permisos de roles inferiores
- Super Admin tiene TODOS los permisos automáticamente
- Cada rol debe tener descripción y metadata

### CA-002: Definición de 25+ Permisos Granulares
**DADO** que se configuran permisos en el sistema
**CUANDO** se define el catálogo de permisos
**ENTONCES** debe incluir al menos:

**Usuarios y Autenticación:**
- `users:create` - Crear nuevos usuarios
- `users:read` - Ver usuarios
- `users:update` - Modificar usuarios
- `users:delete` - Eliminar usuarios
- `users:manage-roles` - Asignar/remover roles

**Roles y Permisos:**
- `roles:create` - Crear roles personalizados
- `roles:read` - Ver roles y permisos
- `roles:update` - Modificar roles
- `roles:delete` - Eliminar roles
- `permissions:assign` - Asignar permisos a roles

**Tenants (Multi-tenancy):**
- `tenants:create` - Crear nuevos tenants
- `tenants:read` - Ver información de tenants
- `tenants:update` - Modificar configuración de tenant
- `tenants:delete` - Eliminar tenants
- `tenants:switch` - Cambiar entre tenants (Super Admin)

**Contenido/Recursos:**
- `content:create` - Crear contenido
- `content:read` - Ver contenido
- `content:update` - Editar contenido propio
- `content:update:any` - Editar cualquier contenido
- `content:delete` - Eliminar contenido propio
- `content:delete:any` - Eliminar cualquier contenido
- `content:publish` - Publicar contenido

**Sistema:**
- `system:settings` - Modificar configuración del sistema
- `system:logs` - Ver logs de auditoría
- `system:backup` - Realizar backups

### CA-003: Formato de Permisos Resource:Action:Scope
**DADO** que se define un permiso
**CUANDO** se crea la nomenclatura
**ENTONCES** debe seguir el formato:
- `resource:action` - Ej: `users:create`
- `resource:action:scope` - Ej: `content:update:any`

Donde:
- **resource**: Entidad del sistema (users, roles, content, etc.)
- **action**: Operación CRUD (create, read, update, delete) u otra acción
- **scope**: Alcance opcional (own, any, team) - por defecto es "own"

### CA-004: Herencia de Permisos entre Roles
**DADO** que existe una jerarquía de roles
**CUANDO** se consultan permisos de un rol
**ENTONCES** el sistema debe:
- Incluir permisos directamente asignados al rol
- Incluir permisos heredados de roles inferiores
- Resolver herencia recursivamente
- Cachear permisos resueltos en Redis (TTL 1 hora)
- Super Admin siempre retorna TODOS los permisos

Ejemplo: Manager hereda de Editor y User automáticamente.

### CA-005: Middleware de Verificación de Permisos
**DADO** que una ruta requiere permisos específicos
**CUANDO** se recibe una petición autenticada
**ENTONCES** el middleware debe:
- Extraer usuario del JWT (req.user)
- Cargar permisos del rol del usuario (con herencia)
- Verificar que el usuario tiene el permiso requerido
- Permitir acceso si tiene permiso (next())
- Rechazar con 403 Forbidden si no tiene permiso
- Registrar intento de acceso no autorizado en audit log

### CA-006: Decoradores de Route Guards
**DADO** que se define un endpoint protegido
**CUANDO** se aplica el decorador de permisos
**ENTONCES** debe funcionar así:

```typescript
@RequirePermissions('users:create')
@Post('users')
async createUser() { ... }

@RequirePermissions('content:delete:any', 'content:publish')
@Delete('content/:id')
async deleteContent() { ... }
```

Y debe:
- Validar automáticamente permisos antes de ejecutar handler
- Soportar múltiples permisos (requiere TODOS)
- Soportar OR lógico con `@RequireAnyPermission(['p1', 'p2'])`
- Generar documentación OpenAPI automática

### CA-007: UI de Gestión de Roles
**DADO** que un Admin accede a la gestión de roles
**CUANDO** interactúa con la interfaz
**ENTONCES** debe poder:
- Ver lista de roles con cantidad de usuarios asignados
- Crear rol personalizado con nombre y descripción
- Seleccionar permisos mediante checkboxes agrupados por recurso
- Ver jerarquía de herencia visualmente
- Editar rol existente (nombre, permisos)
- Eliminar rol (con validación de usuarios asignados)
- Buscar y filtrar permisos por nombre/recurso
- Visualizar preview de permisos finales con herencia

### CA-008: Validación de Asignación de Roles
**DADO** que se asigna un rol a un usuario
**CUANDO** se procesa la asignación
**ENTONCES** el sistema debe:
- Verificar que el rol existe
- Validar que el usuario que asigna tiene permiso `users:manage-roles`
- Prevenir asignación de rol superior al rol del asignador (Manager no puede crear Admin)
- Permitir asignar múltiples roles (uso avanzado)
- Registrar cambio de rol en audit log
- Invalidar caché de permisos del usuario

### CA-009: Validación de Alcance (Scope)
**DADO** que un usuario intenta una acción con alcance
**CUANDO** se verifica el permiso
**ENTONCES** el sistema debe:
- Para `content:update:own`: Validar que `resource.owner_id === user.id`
- Para `content:update:any`: Permitir sin validar ownership
- Para `content:update:team`: Validar que `resource.team_id === user.team_id`
- Rechazar con 403 si no cumple alcance
- Soportar custom scope validators

### CA-010: Performance y Caché de Permisos
**DADO** que se consultan permisos frecuentemente
**CUANDO** se carga un usuario autenticado
**ENTONCES** el sistema debe:
- Cachear permisos resueltos en Redis con key `permissions:user:{userId}`
- TTL de 1 hora para el caché
- Invalidar caché al cambiar rol del usuario
- Invalidar caché al modificar permisos del rol
- Cargar permisos en JWT claims (max 25 permisos para evitar token grande)
- Middleware debe validar contra caché primero, luego DB

---

## Definition of Done

- [ ] **Tabla `roles`** creada con jerarquía (5 niveles definidos)
- [ ] **Tabla `permissions`** creada con 25+ permisos iniciales
- [ ] **Tabla `role_permissions`** para relación many-to-many
- [ ] **Seeds de datos** con roles y permisos iniciales
- [ ] **Servicio de RBAC** implementado con lógica de herencia
- [ ] **Middleware `@RequirePermissions`** funcional
- [ ] **Decoradores** `@RequirePermissions()` y `@RequireAnyPermission()` implementados
- [ ] **Caché de permisos** en Redis con invalidación
- [ ] **API endpoints** para gestión de roles:
  - `GET /api/roles` - Listar roles
  - `POST /api/roles` - Crear rol
  - `PUT /api/roles/:id` - Actualizar rol
  - `DELETE /api/roles/:id` - Eliminar rol
  - `GET /api/roles/:id/permissions` - Ver permisos de rol
  - `POST /api/roles/:id/permissions` - Asignar permisos
- [ ] **UI de administración** (React) para gestión de roles
- [ ] **Tests unitarios** (>85% coverage):
  - Test: Herencia de permisos correcta
  - Test: Super Admin tiene todos los permisos
  - Test: Middleware rechaza sin permiso
  - Test: Scope validation (own vs any)
  - Test: Caché de permisos funciona
  - Test: Invalidación de caché al cambiar rol
- [ ] **Tests de integración** para flujos completos
- [ ] **Tests de seguridad**:
  - Privilege escalation (Manager no puede crear Admin)
  - Permission bypass (modificar JWT claims)
  - Scope bypass (acceder recurso de otro usuario)
- [ ] **Documentación API** con ejemplos de permisos
- [ ] **Code review** aprobado por security team

---

## Notas Técnicas

### Esquema de Base de Datos

```sql
-- Tabla de roles con jerarquía
CREATE TABLE auth_management.roles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(50) NOT NULL,
  description TEXT,
  level INTEGER NOT NULL, -- 1=Super Admin, 2=Admin, 3=Manager, 4=Editor, 5=User
  is_system_role BOOLEAN DEFAULT false, -- No editable/eliminable
  tenant_id UUID REFERENCES tenants(id) ON DELETE CASCADE, -- NULL para roles sistema
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(name, tenant_id) -- Nombres únicos por tenant
);

-- Tabla de permisos
CREATE TABLE auth_management.permissions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(100) NOT NULL UNIQUE, -- Ej: users:create, content:update:any
  resource VARCHAR(50) NOT NULL, -- users, roles, content, etc.
  action VARCHAR(50) NOT NULL, -- create, read, update, delete
  scope VARCHAR(20) DEFAULT 'own', -- own, any, team
  description TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Relación roles-permisos
CREATE TABLE auth_management.role_permissions (
  role_id UUID REFERENCES auth_management.roles(id) ON DELETE CASCADE,
  permission_id UUID REFERENCES auth_management.permissions(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  PRIMARY KEY (role_id, permission_id)
);

-- Índices para performance
CREATE INDEX idx_roles_level ON auth_management.roles(level);
CREATE INDEX idx_permissions_resource ON auth_management.permissions(resource);
CREATE INDEX idx_role_permissions_role ON auth_management.role_permissions(role_id);
```

### Seed de Roles y Permisos

```typescript
// backend/src/database/seeds/roles-permissions.seed.ts
export const SYSTEM_ROLES = [
  { name: 'Super Admin', level: 1, is_system_role: true },
  { name: 'Admin', level: 2, is_system_role: true },
  { name: 'Manager', level: 3, is_system_role: true },
  { name: 'Editor', level: 4, is_system_role: true },
  { name: 'User', level: 5, is_system_role: true },
];

export const SYSTEM_PERMISSIONS = [
  // Users
  { name: 'users:create', resource: 'users', action: 'create' },
  { name: 'users:read', resource: 'users', action: 'read' },
  { name: 'users:update', resource: 'users', action: 'update' },
  { name: 'users:delete', resource: 'users', action: 'delete' },
  { name: 'users:manage-roles', resource: 'users', action: 'manage-roles' },

  // Roles
  { name: 'roles:create', resource: 'roles', action: 'create' },
  { name: 'roles:read', resource: 'roles', action: 'read' },
  { name: 'roles:update', resource: 'roles', action: 'update' },
  { name: 'roles:delete', resource: 'roles', action: 'delete' },
  { name: 'permissions:assign', resource: 'permissions', action: 'assign' },

  // Tenants
  { name: 'tenants:create', resource: 'tenants', action: 'create' },
  { name: 'tenants:read', resource: 'tenants', action: 'read' },
  { name: 'tenants:update', resource: 'tenants', action: 'update' },
  { name: 'tenants:delete', resource: 'tenants', action: 'delete' },
  { name: 'tenants:switch', resource: 'tenants', action: 'switch' },

  // Content
  { name: 'content:create', resource: 'content', action: 'create' },
  { name: 'content:read', resource: 'content', action: 'read' },
  { name: 'content:update', resource: 'content', action: 'update', scope: 'own' },
  { name: 'content:update:any', resource: 'content', action: 'update', scope: 'any' },
  { name: 'content:delete', resource: 'content', action: 'delete', scope: 'own' },
  { name: 'content:delete:any', resource: 'content', action: 'delete', scope: 'any' },
  { name: 'content:publish', resource: 'content', action: 'publish' },

  // System
  { name: 'system:settings', resource: 'system', action: 'settings' },
  { name: 'system:logs', resource: 'system', action: 'logs' },
  { name: 'system:backup', resource: 'system', action: 'backup' },
];

// Asignación por defecto
export const DEFAULT_ROLE_PERMISSIONS = {
  'User': ['content:read'],
  'Editor': ['content:create', 'content:update', 'content:delete'],
  'Manager': ['users:read', 'content:publish', 'content:update:any'],
  'Admin': ['users:create', 'users:update', 'users:delete', 'users:manage-roles', 'roles:read'],
  // Super Admin obtiene todos automáticamente
};
```

### Servicio de RBAC

```typescript
// backend/src/auth/services/rbac.service.ts
import { Injectable } from '@nestjs/common';
import { RedisService } from '@/shared/services/redis.service';

@Injectable()
export class RBACService {
  constructor(
    private db: DatabaseService,
    private redis: RedisService,
  ) {}

  async getUserPermissions(userId: string): Promise<string[]> {
    // 1. Intentar desde caché
    const cached = await this.redis.get(`permissions:user:${userId}`);
    if (cached) {
      return JSON.parse(cached);
    }

    // 2. Cargar usuario con rol
    const user = await this.db.users.findOne({
      where: { id: userId },
      include: { role: { include: 'permissions' } },
    });

    if (!user) return [];

    // 3. Super Admin tiene TODOS los permisos
    if (user.role.name === 'Super Admin') {
      const allPermissions = await this.db.permissions.findAll();
      const permissionNames = allPermissions.map(p => p.name);
      await this.cachePermissions(userId, permissionNames);
      return permissionNames;
    }

    // 4. Resolver herencia de permisos
    const permissions = await this.resolvePermissionsWithInheritance(user.role);

    // 5. Cachear por 1 hora
    await this.cachePermissions(userId, permissions);

    return permissions;
  }

  private async resolvePermissionsWithInheritance(role: Role): Promise<string[]> {
    const permissions = new Set<string>();

    // Permisos directos del rol
    role.permissions.forEach(p => permissions.add(p.name));

    // Permisos heredados de roles de nivel superior
    const inheritedRoles = await this.db.roles.findAll({
      where: { level: { $gte: role.level } },
      include: 'permissions',
    });

    inheritedRoles.forEach(inheritedRole => {
      inheritedRole.permissions.forEach(p => permissions.add(p.name));
    });

    return Array.from(permissions);
  }

  async hasPermission(userId: string, permission: string): Promise<boolean> {
    const permissions = await this.getUserPermissions(userId);
    return permissions.includes(permission);
  }

  async hasAnyPermission(userId: string, permissions: string[]): Promise<boolean> {
    const userPermissions = await this.getUserPermissions(userId);
    return permissions.some(p => userPermissions.includes(p));
  }

  async hasAllPermissions(userId: string, permissions: string[]): Promise<boolean> {
    const userPermissions = await this.getUserPermissions(userId);
    return permissions.every(p => userPermissions.includes(p));
  }

  private async cachePermissions(userId: string, permissions: string[]): Promise<void> {
    await this.redis.setex(
      `permissions:user:${userId}`,
      3600, // 1 hora
      JSON.stringify(permissions)
    );
  }

  async invalidateUserPermissions(userId: string): Promise<void> {
    await this.redis.del(`permissions:user:${userId}`);
  }
}
```

### Middleware y Decoradores

```typescript
// backend/src/auth/decorators/require-permissions.decorator.ts
import { SetMetadata } from '@nestjs/common';

export const PERMISSIONS_KEY = 'permissions';
export const RequirePermissions = (...permissions: string[]) =>
  SetMetadata(PERMISSIONS_KEY, permissions);

export const PERMISSIONS_ANY_KEY = 'permissions_any';
export const RequireAnyPermission = (permissions: string[]) =>
  SetMetadata(PERMISSIONS_ANY_KEY, permissions);
```

```typescript
// backend/src/auth/guards/permissions.guard.ts
import { Injectable, CanActivate, ExecutionContext, ForbiddenException } from '@nestjs/common';
import { Reflector } from '@nestjs/core';
import { PERMISSIONS_KEY, PERMISSIONS_ANY_KEY } from '../decorators';

@Injectable()
export class PermissionsGuard implements CanActivate {
  constructor(
    private reflector: Reflector,
    private rbacService: RBACService,
  ) {}

  async canActivate(context: ExecutionContext): Promise<boolean> {
    // Verificar si requiere permisos (todos)
    const requiredPermissions = this.reflector.getAllAndOverride<string[]>(PERMISSIONS_KEY, [
      context.getHandler(),
      context.getClass(),
    ]);

    // Verificar si requiere algún permiso (OR)
    const requiredAnyPermissions = this.reflector.getAllAndOverride<string[]>(
      PERMISSIONS_ANY_KEY,
      [context.getHandler(), context.getClass()]
    );

    if (!requiredPermissions && !requiredAnyPermissions) {
      return true; // Sin restricción de permisos
    }

    const request = context.switchToHttp().getRequest();
    const user = request.user;

    if (!user) {
      throw new ForbiddenException('Usuario no autenticado');
    }

    // Validar permisos ALL
    if (requiredPermissions) {
      const hasAll = await this.rbacService.hasAllPermissions(user.id, requiredPermissions);
      if (!hasAll) {
        throw new ForbiddenException(
          `Requiere permisos: ${requiredPermissions.join(', ')}`
        );
      }
    }

    // Validar permisos ANY
    if (requiredAnyPermissions) {
      const hasAny = await this.rbacService.hasAnyPermission(user.id, requiredAnyPermissions);
      if (!hasAny) {
        throw new ForbiddenException(
          `Requiere al menos uno de: ${requiredAnyPermissions.join(', ')}`
        );
      }
    }

    return true;
  }
}
```

### Uso en Controladores

```typescript
// backend/src/users/users.controller.ts
import { Controller, Get, Post, UseGuards } from '@nestjs/common';
import { JwtAuthGuard } from '@/auth/guards/jwt-auth.guard';
import { PermissionsGuard } from '@/auth/guards/permissions.guard';
import { RequirePermissions } from '@/auth/decorators/require-permissions.decorator';

@Controller('users')
@UseGuards(JwtAuthGuard, PermissionsGuard)
export class UsersController {
  @Get()
  @RequirePermissions('users:read')
  async findAll() {
    return this.usersService.findAll();
  }

  @Post()
  @RequirePermissions('users:create')
  async create(@Body() dto: CreateUserDto) {
    return this.usersService.create(dto);
  }

  @Delete(':id')
  @RequirePermissions('users:delete')
  async delete(@Param('id') id: string) {
    return this.usersService.delete(id);
  }
}
```

### Validación de Scope

```typescript
// backend/src/auth/services/scope-validator.service.ts
import { Injectable, ForbiddenException } from '@nestjs/common';

@Injectable()
export class ScopeValidatorService {
  async validateScope(
    user: User,
    permission: string,
    resource: any
  ): Promise<void> {
    const [, , scope] = permission.split(':');

    if (!scope || scope === 'own') {
      // Validar ownership
      if (resource.owner_id !== user.id && resource.user_id !== user.id) {
        throw new ForbiddenException('No tienes permiso para acceder a este recurso');
      }
    } else if (scope === 'team') {
      // Validar team
      if (resource.team_id !== user.team_id) {
        throw new ForbiddenException('No tienes permiso para acceder a recursos de otro equipo');
      }
    }
    // 'any' scope no requiere validación adicional
  }
}
```

---

## Mockups/Diseños

### UI de Gestión de Roles

```
┌─────────────────────────────────────────────────────────────┐
│  Gestión de Roles                            [+ Crear Rol]  │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Super Admin (Sistema)                         👥 1   │   │
│  │ Control total del sistema multi-tenant              │   │
│  │ [No editable]                                       │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Admin                                         👥 3   │   │
│  │ Administración completa del tenant                  │   │
│  │ [Editar] [Ver permisos]                             │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Manager                                       👥 8   │   │
│  │ Gestión de equipos y operaciones                    │   │
│  │ Hereda de: Editor, User                             │   │
│  │ [Editar] [Ver permisos] [Eliminar]                  │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Editor                                        👥 15  │   │
│  │ Creación y edición de contenido                     │   │
│  │ Hereda de: User                                     │   │
│  │ [Editar] [Ver permisos] [Eliminar]                  │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ User                                          👥 50  │   │
│  │ Acceso básico de lectura                            │   │
│  │ [Editar] [Ver permisos]                             │   │
│  └─────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

### Modal de Edición de Permisos

```
┌─────────────────────────────────────────────────────────────┐
│  Editar Rol: Manager                              [✕]       │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Nombre del Rol                                             │
│  ┌───────────────────────────────────────────────────────┐ │
│  │ Manager                                               │ │
│  └───────────────────────────────────────────────────────┘ │
│                                                             │
│  Descripción                                                │
│  ┌───────────────────────────────────────────────────────┐ │
│  │ Gestión de equipos y operaciones                      │ │
│  └───────────────────────────────────────────────────────┘ │
│                                                             │
│  Permisos (15 seleccionados)          [Buscar permisos...] │
│  ┌───────────────────────────────────────────────────────┐ │
│  │ 👥 Usuarios                                           │ │
│  │   ☑ users:read          Ver usuarios                 │ │
│  │   ☑ users:update        Modificar usuarios           │ │
│  │   ☐ users:delete        Eliminar usuarios            │ │
│  │   ☐ users:manage-roles  Asignar roles                │ │
│  │                                                       │ │
│  │ 📝 Contenido                                          │ │
│  │   ☑ content:create      Crear contenido              │ │
│  │   ☑ content:read        Ver contenido                │ │
│  │   ☑ content:update:any  Editar cualquier contenido   │ │
│  │   ☑ content:delete      Eliminar contenido propio    │ │
│  │   ☑ content:publish     Publicar contenido           │ │
│  │                                                       │ │
│  │ 🏢 Tenants                                            │ │
│  │   ☑ tenants:read        Ver tenants                  │ │
│  │   ☐ tenants:update      Modificar tenant             │ │
│  └───────────────────────────────────────────────────────┘ │
│                                                             │
│  ℹ️ Este rol hereda automáticamente permisos de:           │
│     Editor (4 permisos), User (1 permiso)                  │
│                                                             │
│  [Cancelar]                               [Guardar Cambios]│
└─────────────────────────────────────────────────────────────┘
```

---

## Dependencias

### Depende de:
- **US-002-02**: Sistema de Login JWT (requiere claims de rol/permisos en token)
- **US-001-01**: Esquema de Base de Datos (tablas de roles/permissions)

### Bloquea a:
- **US-003-01**: Dashboard Multi-Tenant (requiere RBAC para filtrado de datos)
- **US-004-XX**: Cualquier funcionalidad que requiera autorización

---

## Estimación

- **Story Points**: 18 SP
- **Horas Estimadas**: 24 horas (3 días)
- **Complejidad**: Alta
- **Riesgo**: Alto (funcionalidad crítica de seguridad)

### Desglose:
- Diseño de esquema DB + seeds: 3 horas
- Servicio RBAC + herencia: 5 horas
- Middleware + decoradores: 4 horas
- API de gestión de roles: 4 horas
- UI de administración (React): 5 horas
- Tests (unit + integration + security): 3 horas

---

## Información Adicional

- **Prioridad**: CRÍTICA
- **Sprint**: Sprint 2 (Week 2)
- **Asignado a**: Backend Lead + Frontend Developer
- **Estado**: TODO
- **Tags**: `#authorization` `#rbac` `#permissions` `#security` `#roles` `#access-control`
- **Fecha Límite**: 2025-11-12

---

## Progreso

- [ ] **0% - Análisis**: Diseño de jerarquía de roles y permisos
- [ ] **15% - Database**: Creación de tablas + seeds de datos
- [ ] **30% - RBAC Service**: Implementación de lógica de herencia
- [ ] **50% - Middleware**: Guards y decoradores de permisos
- [ ] **65% - API**: Endpoints de gestión de roles
- [ ] **80% - UI**: Interfaz de administración
- [ ] **95% - Tests**: Unit + integration + security testing
- [ ] **100% - Completado**: Code review aprobado, en producción

---

## Comentarios

<!-- Espacio para comentarios del equipo durante el desarrollo -->

