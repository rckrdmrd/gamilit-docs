# API Reference - GAMILIT Platform

**Plataforma:** GAMILIT Platform
**Base URL:** `https://api.gamilit.com/v1`
**Autenticacion:** Bearer JWT Token
**Ultima actualizacion:** 2025-10-28

---

## Endpoints para Nuevas Tablas (2025-10-28)

### 1. Achievement Categories

#### GET `/achievements/categories`
**Descripcion:** Obtener todas las categorias de logros

**Permisos:** Todos los usuarios autenticados

**Response:**
```json
{
  "data": [
    {
      "id": "uuid",
      "name": "educational",
      "description": "Logros relacionados con aprendizaje",
      "icon_url": "https://cdn.gamilit.com/icons/educational.svg",
      "display_order": 1,
      "is_active": true
    }
  ]
}
```

#### GET `/achievements/categories/:id`
**Descripcion:** Obtener categoria especifica con logros

**Response:**
```json
{
  "data": {
    "id": "uuid",
    "name": "educational",
    "description": "Logros relacionados con aprendizaje",
    "icon_url": "https://cdn.gamilit.com/icons/educational.svg",
    "display_order": 1,
    "is_active": true,
    "achievements": [
      {
        "id": "uuid",
        "title": "Primer Ejercicio",
        "description": "Completa tu primer ejercicio",
        "icon_url": "...",
        "rarity": "common"
      }
    ]
  }
}
```

#### POST `/achievements/categories`
**Descripcion:** Crear nueva categoria de logros

**Permisos:** `super_admin` solamente

**Request Body:**
```json
{
  "name": "collection",
  "description": "Logros de coleccion",
  "icon_url": "https://cdn.gamilit.com/icons/collection.svg",
  "display_order": 5
}
```

**Response:** `201 Created`

#### PUT `/achievements/categories/:id`
**Descripcion:** Actualizar categoria existente

**Permisos:** `super_admin` solamente

**Request Body:**
```json
{
  "description": "Nueva descripcion",
  "display_order": 3
}
```

**Response:** `200 OK`

#### DELETE `/achievements/categories/:id`
**Descripcion:** Eliminar categoria (soft delete)

**Permisos:** `super_admin` solamente

**Response:** `204 No Content`

---

### 2. Active Boosts

#### GET `/users/:userId/boosts/active`
**Descripcion:** Obtener boosts activos del usuario

**Permisos:** Propio usuario o admin

**Response:**
```json
{
  "data": [
    {
      "id": "uuid",
      "boost_type": "xp_multiplier",
      "multiplier": 1.5,
      "started_at": "2025-10-28T10:00:00Z",
      "expires_at": "2025-10-28T22:00:00Z",
      "source": "achievement",
      "remaining_time": "11h 30m"
    }
  ]
}
```

#### POST `/users/:userId/boosts/apply`
**Descripcion:** Aplicar un boost al usuario

**Permisos:** Propio usuario o admin

**Request Body:**
```json
{
  "boost_type": "xp_multiplier",
  "multiplier": 1.5,
  "duration_hours": 12,
  "source": "purchase"
}
```

**Response:** `201 Created`

#### GET `/boosts/available`
**Descripcion:** Obtener boosts disponibles para compra

**Response:**
```json
{
  "data": [
    {
      "boost_type": "xp_multiplier",
      "multiplier": 1.5,
      "duration_hours": 12,
      "cost_ml_coins": 150,
      "description": "Multiplica tu XP por 1.5x durante 12 horas"
    }
  ]
}
```

---

### 3. Inventory Transactions

#### GET `/users/:userId/inventory/history`
**Descripcion:** Historial de transacciones de inventario

**Permisos:** Propio usuario o admin

**Query Params:**
- `item_type` (optional) - Filtrar por tipo de item
- `action` (optional) - Filtrar por accion (purchase, use, refund)
- `limit` (default: 50)
- `offset` (default: 0)

**Response:**
```json
{
  "data": [
    {
      "id": "uuid",
      "item_type": "pistas",
      "action": "purchase",
      "quantity": 5,
      "cost_ml_coins": 75,
      "balance_before": 20,
      "balance_after": 25,
      "transaction_at": "2025-10-28T10:30:00Z"
    }
  ],
  "pagination": {
    "total": 150,
    "limit": 50,
    "offset": 0
  }
}
```

#### GET `/users/:userId/inventory/summary`
**Descripcion:** Resumen actual del inventario

**Permisos:** Propio usuario o admin

**Response:**
```json
{
  "data": {
    "pistas": {
      "available": 15,
      "purchased_total": 50,
      "used_total": 35,
      "cost": 15
    },
    "vision_lectora": {
      "available": 8,
      "purchased_total": 20,
      "used_total": 12,
      "cost": 25
    },
    "segunda_oportunidad": {
      "available": 3,
      "purchased_total": 10,
      "used_total": 7,
      "cost": 40
    }
  }
}
```

#### POST `/users/:userId/inventory/purchase`
**Descripcion:** Comprar items para el inventario

**Permisos:** Propio usuario

**Request Body:**
```json
{
  "item_type": "pistas",
  "quantity": 5
}
```

**Response:** `201 Created`

**Validation:**
- Verificar saldo de ML Coins suficiente
- Usar funcion `validate_inventory_action()`

#### POST `/users/:userId/inventory/use`
**Descripcion:** Usar un item del inventario

**Permisos:** Propio usuario

**Request Body:**
```json
{
  "item_type": "pistas",
  "exercise_id": "uuid"
}
```

**Response:** `200 OK`

---

### 4. User Preferences

#### GET `/users/:userId/preferences`
**Descripcion:** Obtener preferencias del usuario

**Permisos:** Propio usuario o admin

**Response:**
```json
{
  "data": {
    "theme": "dark",
    "language": "es_MX",
    "notifications_enabled": true,
    "email_notifications": true,
    "push_notifications": false,
    "sound_effects": true,
    "music_enabled": false,
    "accessibility_settings": {
      "high_contrast": false,
      "font_size": "medium",
      "screen_reader": false
    },
    "privacy_settings": {
      "show_profile": true,
      "show_progress": true,
      "show_in_leaderboard": true
    },
    "tutorial_completed": true,
    "preferred_difficulty": "intermediate"
  }
}
```

#### PUT `/users/:userId/preferences`
**Descripcion:** Actualizar todas las preferencias

**Permisos:** Propio usuario

**Request Body:** (mismo formato que response)

**Response:** `200 OK`

#### PATCH `/users/:userId/preferences`
**Descripcion:** Actualizar preferencias parcialmente

**Permisos:** Propio usuario

**Request Body:**
```json
{
  "theme": "dark",
  "sound_effects": false
}
```

**Response:** `200 OK`

---

### 5. Scheduled Missions

#### GET `/classrooms/:classroomId/missions/scheduled`
**Descripcion:** Obtener misiones programadas de un aula

**Permisos:** Teacher del aula o admin

**Query Params:**
- `status` (optional) - active, completed, expired
- `start_date` (optional)
- `end_date` (optional)

**Response:**
```json
{
  "data": [
    {
      "id": "uuid",
      "mission_template_id": "uuid",
      "mission_title": "Mision Diaria: Lectura Rapida",
      "scheduled_start": "2025-10-29T08:00:00Z",
      "scheduled_end": "2025-10-29T23:59:59Z",
      "auto_assign": true,
      "target_students": ["uuid1", "uuid2"],
      "recurrence_pattern": "daily",
      "is_active": true,
      "assigned_count": 25,
      "completed_count": 18
    }
  ]
}
```

#### POST `/classrooms/:classroomId/missions/schedule`
**Descripcion:** Programar nueva mision para un aula

**Permisos:** Teacher del aula o admin

**Request Body:**
```json
{
  "mission_template_id": "uuid",
  "scheduled_start": "2025-10-29T08:00:00Z",
  "scheduled_end": "2025-10-29T23:59:59Z",
  "auto_assign": true,
  "target_students": ["uuid1", "uuid2"],
  "recurrence_pattern": "daily"
}
```

**Response:** `201 Created`

**Validation:**
- Verificar que teacher pertenece al aula
- Verificar que target_students pertenecen al aula
- Validar fechas (start < end)

#### PUT `/missions/scheduled/:id`
**Descripcion:** Actualizar mision programada

**Permisos:** Teacher creador o admin

**Request Body:**
```json
{
  "scheduled_start": "2025-10-29T09:00:00Z",
  "target_students": ["uuid1", "uuid2", "uuid3"],
  "is_active": false
}
```

**Response:** `200 OK`

#### DELETE `/missions/scheduled/:id`
**Descripcion:** Eliminar mision programada

**Permisos:** Teacher creador o admin

**Response:** `204 No Content`

#### GET `/missions/scheduled/:id/assignments`
**Descripcion:** Ver asignaciones de mision programada

**Permisos:** Teacher del aula o admin

**Response:**
```json
{
  "data": [
    {
      "student_id": "uuid",
      "student_name": "Juan Perez",
      "assigned_at": "2025-10-29T08:00:00Z",
      "status": "in_progress",
      "progress_percentage": 60,
      "completed_at": null
    }
  ]
}
```

---

## Endpoints Existentes (Actualizados)

### Achievements

#### GET `/achievements`
**Cambio:** Ahora incluye `category_id` y `category_name`

**Response:**
```json
{
  "data": [
    {
      "id": "uuid",
      "title": "Primer Ejercicio",
      "description": "Completa tu primer ejercicio",
      "category_id": "uuid",
      "category_name": "educational",
      "rarity": "common",
      "icon_url": "...",
      "rewards": {
        "ml_coins": 50,
        "xp": 100
      }
    }
  ]
}
```

### Modules

#### GET `/modules/:id`
**Cambio:** Campos renombrados

**Response:**
```json
{
  "data": {
    "id": "uuid",
    "title": "Modulo 1: Biografia de Marie Curie",
    "maya_rank_required": "MERCENARIO",
    "maya_rank_granted": "GUERRERO",
    "xp_reward": 500,
    "ml_coins_reward": 100
  }
}
```

**Nota:** Campos antiguos `rango_maya_required` y `rango_maya_granted` deprecados.

### User Stats

#### GET `/users/:userId/stats`
**Cambio:** Incluye boosts activos

**Response:**
```json
{
  "data": {
    "level": 15,
    "total_xp": 22500,
    "ml_coins": 1250,
    "current_streak": 7,
    "exercises_completed": 150,
    "active_boosts": [
      {
        "boost_type": "xp_multiplier",
        "multiplier": 1.5,
        "expires_at": "2025-10-28T22:00:00Z"
      }
    ]
  }
}
```

---

## Autenticacion y Seguridad

### Headers Requeridos

```
Authorization: Bearer <jwt_token>
Content-Type: application/json
X-Tenant-ID: <tenant_uuid> (opcional, se infiere del JWT)
```

### JWT Claims

```json
{
  "sub": "user_uuid",
  "role": "student|admin_teacher|super_admin",
  "tenant_id": "tenant_uuid",
  "email": "user@example.com",
  "iat": 1234567890,
  "exp": 1234571490
}
```

### Permisos por Rol

| Endpoint | Student | Teacher | Super Admin |
|----------|---------|---------|-------------|
| GET categories | ✅ | ✅ | ✅ |
| POST category | ❌ | ❌ | ✅ |
| GET own boosts | ✅ | ✅ | ✅ |
| POST own boosts | ✅ | ✅ | ✅ |
| GET inventory | ✅ | ✅ | ✅ |
| GET preferences | ✅ | ✅ | ✅ |
| Schedule missions | ❌ | ✅ | ✅ |

---

## Rate Limiting

**Limits:**
- 100 requests/minute por usuario autenticado
- 1000 requests/hora por tenant
- Endpoints criticos (purchase, use): 10 requests/minute

**Headers de Response:**
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 87
X-RateLimit-Reset: 1234567890
```

---

## Error Responses

### Formato Estandar

```json
{
  "error": {
    "code": "INSUFFICIENT_COINS",
    "message": "No tienes suficientes ML Coins para esta compra",
    "details": {
      "required": 150,
      "available": 75
    }
  }
}
```

### Codigos de Error Comunes

| Codigo | HTTP Status | Descripcion |
|--------|-------------|-------------|
| `INSUFFICIENT_COINS` | 400 | ML Coins insuficientes |
| `ITEM_OUT_OF_STOCK` | 400 | Item no disponible |
| `BOOST_ALREADY_ACTIVE` | 409 | Boost del mismo tipo ya activo |
| `INVALID_MISSION_DATES` | 400 | Fechas de mision invalidas |
| `STUDENT_NOT_IN_CLASSROOM` | 400 | Estudiante no pertenece al aula |
| `UNAUTHORIZED` | 401 | Token invalido o expirado |
| `FORBIDDEN` | 403 | Sin permisos suficientes |
| `NOT_FOUND` | 404 | Recurso no encontrado |
| `RATE_LIMIT_EXCEEDED` | 429 | Limite de requests excedido |

---

## Webhook Events (Futuro)

**Eventos a implementar:**

```
achievement.unlocked
boost.activated
boost.expired
mission.scheduled
mission.completed
inventory.purchase
inventory.depleted
rank.promoted
```

---

## Referencias

- [ARQUITECTURA-BACKEND.md](./ARQUITECTURA-BACKEND.md) - Arquitectura del backend
- [DATABASE-SCHEMA.md](./DATABASE-SCHEMA.md) - Esquema de base de datos
- [TYPES-MAPPING.md](./TYPES-MAPPING.md) - Mapeo de tipos TypeScript
- [RLS-POLICIES-GUIDE.md](./RLS-POLICIES-GUIDE.md) - Seguridad RLS

---

**Documento generado:** 2025-10-28
**API Version:** v1
**Base URL:** `https://api.gamilit.com/v1`
**Plataforma:** GAMILIT Platform
