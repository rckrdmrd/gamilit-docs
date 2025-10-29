# Sistema de Amigos - Documentación Técnica

## Tabla de Contenidos

1. [Visión General](#visión-general)
2. [Arquitectura del Sistema](#arquitectura-del-sistema)
3. [Base de Datos](#base-de-datos)
4. [API Endpoints](#api-endpoints)
5. [Flujos de Usuario](#flujos-de-usuario)
6. [Algoritmo de Recomendaciones](#algoritmo-de-recomendaciones)
7. [Integración con Activity Feed](#integración-con-activity-feed)
8. [Configuración de Privacidad](#configuración-de-privacidad)
9. [Optimización y Rendimiento](#optimización-y-rendimiento)
10. [Seguridad](#seguridad)

---

## Visión General

El Sistema de Amigos permite a los usuarios conectarse entre sí, creando una red social dentro de Gamilit. Los usuarios pueden:
- Buscar otros usuarios por nombre de usuario o email
- Enviar y recibir solicitudes de amistad
- Gestionar su lista de amigos
- Recibir recomendaciones de amigos basadas en conexiones mutuas
- Ver actividades de sus amigos
- Configurar preferencias de privacidad

### Objetivos del Sistema

1. **Conectividad Social**: Facilitar la conexión entre usuarios para fomentar la colaboración
2. **Engagement**: Aumentar la retención mediante interacciones sociales
3. **Competencia Amistosa**: Permitir comparar progreso con amigos en leaderboards
4. **Privacidad**: Dar control a los usuarios sobre su visibilidad

### Métricas Clave

- **Friend Connection Rate**: >40% de usuarios activos con al menos 1 amigo
- **Friend Request Acceptance Rate**: >70% de solicitudes aceptadas
- **Average Friends per User**: 5-10 amigos
- **Search Performance**: <200ms tiempo de respuesta
- **Recommendation Accuracy**: >60% de recomendaciones resultan en conexión

---

## Arquitectura del Sistema

### Componentes Principales

```
┌─────────────────────────────────────────────────────────────┐
│                     Cliente (Frontend)                      │
│  - FriendSearchBar  - FriendRequestCard  - FriendListItem  │
└───────────────┬─────────────────────────────────────────────┘
                │
                │ HTTP/REST
                ▼
┌─────────────────────────────────────────────────────────────┐
│                  API Layer (Express)                         │
│  - friendRoutes.js  - friendController.js                   │
└───────────────┬─────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────┐
│                   Service Layer                              │
│  - friendService.js  - recommendationService.js             │
│  - searchService.js  - privacyService.js                    │
└───────────────┬─────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────┐
│                   Data Layer                                 │
│  - PostgreSQL (friends table)                               │
│  - Redis (cache de búsquedas y recomendaciones)            │
└─────────────────────────────────────────────────────────────┘
```

### Flujo de Datos

#### 1. Enviar Solicitud de Amistad
```
Usuario A → POST /api/friends/request → friendService.sendRequest()
  → Validar usuarios existen
  → Validar no son ya amigos
  → Crear registro en friends (status: pending)
  → Crear notificación para Usuario B
  → Emitir evento WebSocket (notification:new)
  → Retornar confirmación
```

#### 2. Buscar Usuarios
```
Usuario → GET /api/users/search?q=john
  → Verificar cache Redis (key: search:john)
  → Si cache hit: retornar resultados
  → Si cache miss:
    → Query PostgreSQL con fuzzy matching
    → Incluir información de estado de amistad
    → Guardar en Redis (TTL: 5 minutos)
    → Retornar resultados
```

#### 3. Obtener Recomendaciones
```
Usuario → GET /api/friends/recommendations
  → Verificar cache Redis (key: recommendations:{userId})
  → Si cache hit: retornar recomendaciones
  → Si cache miss:
    → Ejecutar algoritmo de recomendación
    → Calcular scores
    → Ordenar por score (top 10)
    → Guardar en Redis (TTL: 24 horas)
    → Retornar recomendaciones
```

---

## Base de Datos

### Tabla: `friends`

```sql
CREATE TABLE friends (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  friend_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  status VARCHAR(20) NOT NULL DEFAULT 'pending', -- pending, accepted, rejected, blocked
  requester_id UUID NOT NULL REFERENCES users(id), -- quien envió la solicitud
  message TEXT, -- mensaje opcional con la solicitud
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW(),

  -- Constraints
  CONSTRAINT unique_friendship UNIQUE (user_id, friend_id),
  CONSTRAINT no_self_friendship CHECK (user_id != friend_id),
  CONSTRAINT valid_status CHECK (status IN ('pending', 'accepted', 'rejected', 'blocked'))
);

-- Índices para optimización
CREATE INDEX idx_friends_user_id ON friends(user_id);
CREATE INDEX idx_friends_friend_id ON friends(friend_id);
CREATE INDEX idx_friends_status ON friends(status);
CREATE INDEX idx_friends_created_at ON friends(created_at);
CREATE INDEX idx_friends_requester_id ON friends(requester_id);

-- Índice compuesto para consultas comunes
CREATE INDEX idx_friends_user_status ON friends(user_id, status);
CREATE INDEX idx_friends_friend_status ON friends(friend_id, status);
```

### Estados de Amistad

| Estado | Descripción | Transiciones Permitidas |
|--------|-------------|-------------------------|
| `pending` | Solicitud enviada, esperando respuesta | → `accepted`, `rejected` |
| `accepted` | Amigos activos | → `blocked` |
| `rejected` | Solicitud rechazada | → `pending` (reenviar) |
| `blocked` | Usuario bloqueado | → `accepted` (desbloquear) |

### Relaciones

```
users (1) ────────── (N) friends
  │                       │
  │                       │
  └───────────────────────┘
    (self-referencing)
```

### Consultas Importantes

#### 1. Obtener Lista de Amigos
```sql
SELECT u.id, u.username, u.email, u.profile_picture, u.level, u.last_seen,
       CASE
         WHEN u.last_seen > NOW() - INTERVAL '5 minutes' THEN 'online'
         WHEN u.last_seen > NOW() - INTERVAL '24 hours' THEN 'away'
         ELSE 'offline'
       END as online_status
FROM friends f
JOIN users u ON (f.friend_id = u.id)
WHERE f.user_id = $1 AND f.status = 'accepted'
ORDER BY
  CASE
    WHEN u.last_seen > NOW() - INTERVAL '5 minutes' THEN 1
    WHEN u.last_seen > NOW() - INTERVAL '24 hours' THEN 2
    ELSE 3
  END,
  u.username ASC
LIMIT $2 OFFSET $3;
```

#### 2. Obtener Solicitudes Pendientes
```sql
SELECT f.id as request_id, f.message, f.created_at,
       u.id, u.username, u.email, u.profile_picture, u.level,
       (SELECT COUNT(*) FROM friends
        WHERE (user_id = $1 AND friend_id IN (
          SELECT friend_id FROM friends WHERE user_id = f.requester_id AND status = 'accepted'
        ))
        OR (friend_id = $1 AND user_id IN (
          SELECT friend_id FROM friends WHERE user_id = f.requester_id AND status = 'accepted'
        ))
       ) as mutual_friends_count
FROM friends f
JOIN users u ON f.requester_id = u.id
WHERE f.friend_id = $1 AND f.status = 'pending'
ORDER BY f.created_at DESC;
```

#### 3. Verificar Estado de Amistad
```sql
SELECT status, requester_id
FROM friends
WHERE (user_id = $1 AND friend_id = $2)
   OR (user_id = $2 AND friend_id = $1)
LIMIT 1;
```

#### 4. Contar Amigos Mutuos
```sql
SELECT COUNT(*) as mutual_friends
FROM friends f1
JOIN friends f2 ON f1.friend_id = f2.friend_id
WHERE f1.user_id = $1
  AND f2.user_id = $2
  AND f1.status = 'accepted'
  AND f2.status = 'accepted';
```

---

## API Endpoints

### 1. Enviar Solicitud de Amistad

**Endpoint**: `POST /api/friends/request`

**Autenticación**: JWT requerido

**Request Body**:
```json
{
  "userId": "550e8400-e29b-41d4-a716-446655440000",
  "message": "¡Hola! Me gustaría conectar contigo."
}
```

**Validaciones**:
- `userId` debe existir
- `userId` no debe ser el mismo que el usuario autenticado
- No debe existir una amistad activa
- No debe existir una solicitud pendiente

**Response**: 201 Created
```json
{
  "requestId": "660e8400-e29b-41d4-a716-446655440000",
  "status": "pending",
  "createdAt": "2025-10-28T10:00:00Z"
}
```

**Errores**:
- `400 Bad Request`: Validación fallida
- `404 Not Found`: Usuario no existe
- `409 Conflict`: Ya existe solicitud o amistad

**Implementación**:
```javascript
async function sendFriendRequest(requesterId, userId, message) {
  // 1. Validar que el usuario existe
  const user = await User.findById(userId);
  if (!user) throw new NotFoundError('User not found');

  // 2. Validar que no son el mismo usuario
  if (requesterId === userId) {
    throw new BadRequestError('Cannot send friend request to yourself');
  }

  // 3. Verificar estado de amistad existente
  const existingFriendship = await Friend.findOne({
    where: {
      [Op.or]: [
        { user_id: requesterId, friend_id: userId },
        { user_id: userId, friend_id: requesterId }
      ]
    }
  });

  if (existingFriendship) {
    if (existingFriendship.status === 'accepted') {
      throw new ConflictError('Already friends');
    }
    if (existingFriendship.status === 'pending') {
      throw new ConflictError('Friend request already pending');
    }
  }

  // 4. Crear solicitud de amistad
  const friendRequest = await Friend.create({
    user_id: requesterId,
    friend_id: userId,
    requester_id: requesterId,
    status: 'pending',
    message: message
  });

  // 5. Crear notificación
  await notificationService.create({
    userId: userId,
    type: 'friend_request',
    title: 'New friend request',
    message: `${requester.username} sent you a friend request`,
    data: {
      requestId: friendRequest.id,
      userId: requesterId,
      username: requester.username,
      profilePicture: requester.profilePicture
    }
  });

  // 6. Invalidar cache de recomendaciones
  await redis.del(`recommendations:${requesterId}`);
  await redis.del(`recommendations:${userId}`);

  return friendRequest;
}
```

---

### 2. Aceptar Solicitud de Amistad

**Endpoint**: `POST /api/friends/accept/:requestId`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "friend": {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "username": "johndoe",
    "profilePicture": "https://example.com/avatar.jpg",
    "level": 15
  },
  "createdAt": "2025-10-28T10:00:00Z"
}
```

**Implementación**:
```javascript
async function acceptFriendRequest(userId, requestId) {
  // 1. Buscar solicitud
  const friendRequest = await Friend.findOne({
    where: {
      id: requestId,
      friend_id: userId,
      status: 'pending'
    }
  });

  if (!friendRequest) {
    throw new NotFoundError('Friend request not found');
  }

  // 2. Actualizar estado a accepted
  friendRequest.status = 'accepted';
  friendRequest.updated_at = new Date();
  await friendRequest.save();

  // 3. Crear amistad inversa (bidireccional)
  await Friend.create({
    user_id: userId,
    friend_id: friendRequest.requester_id,
    requester_id: friendRequest.requester_id,
    status: 'accepted'
  });

  // 4. Crear actividad para ambos usuarios
  await activityService.create({
    userId: userId,
    type: 'friend_added',
    data: {
      friendId: friendRequest.requester_id,
      friendUsername: requester.username
    }
  });

  await activityService.create({
    userId: friendRequest.requester_id,
    type: 'friend_added',
    data: {
      friendId: userId,
      friendUsername: user.username
    }
  });

  // 5. Notificar al solicitante
  await notificationService.create({
    userId: friendRequest.requester_id,
    type: 'friend_accepted',
    title: 'Friend request accepted',
    message: `${user.username} accepted your friend request`
  });

  // 6. Invalidar caches
  await redis.del(`friends:${userId}`);
  await redis.del(`friends:${friendRequest.requester_id}`);

  return friendRequest;
}
```

---

### 3. Rechazar Solicitud de Amistad

**Endpoint**: `POST /api/friends/decline/:requestId`

**Autenticación**: JWT requerido

**Response**: 200 OK

**Implementación**:
```javascript
async function declineFriendRequest(userId, requestId) {
  const friendRequest = await Friend.findOne({
    where: {
      id: requestId,
      friend_id: userId,
      status: 'pending'
    }
  });

  if (!friendRequest) {
    throw new NotFoundError('Friend request not found');
  }

  // Actualizar estado a rejected
  friendRequest.status = 'rejected';
  friendRequest.updated_at = new Date();
  await friendRequest.save();

  // No notificar al solicitante (para evitar incomodidad)

  return { success: true };
}
```

---

### 4. Eliminar Amigo

**Endpoint**: `DELETE /api/friends/:friendId`

**Autenticación**: JWT requerido

**Response**: 204 No Content

**Implementación**:
```javascript
async function removeFriend(userId, friendId) {
  // Eliminar ambas relaciones (bidireccional)
  await Friend.destroy({
    where: {
      [Op.or]: [
        { user_id: userId, friend_id: friendId },
        { user_id: friendId, friend_id: userId }
      ],
      status: 'accepted'
    }
  });

  // Invalidar caches
  await redis.del(`friends:${userId}`);
  await redis.del(`friends:${friendId}`);

  return { success: true };
}
```

---

### 5. Obtener Lista de Amigos

**Endpoint**: `GET /api/friends?page=1&limit=20&sort=online`

**Autenticación**: JWT requerido

**Query Parameters**:
- `page`: Número de página (default: 1)
- `limit`: Resultados por página (default: 20, max: 100)
- `sort`: Ordenamiento - `online` (por estado online), `name` (alfabético), `level` (por nivel), `recent` (por último login)

**Response**: 200 OK
```json
{
  "friends": [
    {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "username": "johndoe",
      "email": "john@example.com",
      "profilePicture": "https://example.com/avatar.jpg",
      "level": 15,
      "onlineStatus": "online",
      "lastSeen": "2025-10-28T10:00:00Z"
    }
  ],
  "total": 45,
  "page": 1,
  "totalPages": 3,
  "hasMore": true
}
```

**Implementación con Cache**:
```javascript
async function getFriendList(userId, page = 1, limit = 20, sort = 'online') {
  const cacheKey = `friends:${userId}:page:${page}:sort:${sort}`;

  // Intentar obtener de cache
  const cached = await redis.get(cacheKey);
  if (cached) return JSON.parse(cached);

  const offset = (page - 1) * limit;

  // Query con ordenamiento
  let orderClause;
  switch (sort) {
    case 'online':
      orderClause = [
        [literal("CASE WHEN last_seen > NOW() - INTERVAL '5 minutes' THEN 1 WHEN last_seen > NOW() - INTERVAL '24 hours' THEN 2 ELSE 3 END"), 'ASC'],
        ['username', 'ASC']
      ];
      break;
    case 'name':
      orderClause = [['username', 'ASC']];
      break;
    case 'level':
      orderClause = [['level', 'DESC']];
      break;
    case 'recent':
      orderClause = [['last_seen', 'DESC']];
      break;
  }

  const { rows: friends, count } = await User.findAndCountAll({
    include: [{
      model: Friend,
      as: 'friendships',
      where: { user_id: userId, status: 'accepted' },
      attributes: []
    }],
    attributes: ['id', 'username', 'email', 'profile_picture', 'level', 'last_seen'],
    order: orderClause,
    limit,
    offset
  });

  // Determinar estado online
  const friendsWithStatus = friends.map(friend => ({
    ...friend.toJSON(),
    onlineStatus: determineOnlineStatus(friend.last_seen)
  }));

  const result = {
    friends: friendsWithStatus,
    total: count,
    page,
    totalPages: Math.ceil(count / limit),
    hasMore: (page * limit) < count
  };

  // Guardar en cache (5 minutos)
  await redis.setex(cacheKey, 300, JSON.stringify(result));

  return result;
}

function determineOnlineStatus(lastSeen) {
  const now = new Date();
  const diff = now - new Date(lastSeen);

  if (diff < 5 * 60 * 1000) return 'online';       // 5 minutos
  if (diff < 24 * 60 * 60 * 1000) return 'away';   // 24 horas
  return 'offline';
}
```

---

### 6. Obtener Solicitudes Pendientes

**Endpoint**: `GET /api/friends/requests/pending`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "requests": [
    {
      "id": "660e8400-e29b-41d4-a716-446655440000",
      "from": {
        "id": "550e8400-e29b-41d4-a716-446655440000",
        "username": "johndoe",
        "profilePicture": "https://example.com/avatar.jpg",
        "level": 15
      },
      "message": "¡Hola! Me gustaría conectar contigo.",
      "mutualFriends": 3,
      "createdAt": "2025-10-28T10:00:00Z"
    }
  ],
  "total": 1
}
```

---

### 7. Obtener Solicitudes Enviadas

**Endpoint**: `GET /api/friends/requests/sent`

**Autenticación**: JWT requerido

**Response**: 200 OK (estructura similar a pending)

---

### 8. Buscar Usuarios

**Endpoint**: `GET /api/users/search?q=john&limit=20&excludeFriends=true`

**Autenticación**: JWT requerido

**Query Parameters**:
- `q`: Consulta de búsqueda (mínimo 2 caracteres)
- `limit`: Resultados (default: 20, max: 50)
- `excludeFriends`: Excluir amigos actuales (default: false)

**Response**: 200 OK
```json
{
  "users": [
    {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "username": "johndoe",
      "email": "john@example.com",
      "profilePicture": "https://example.com/avatar.jpg",
      "level": 15,
      "mutualFriends": 3,
      "friendStatus": "none"
    }
  ],
  "total": 5
}
```

**Friend Status Values**:
- `none`: No hay relación
- `friend`: Ya son amigos
- `pending`: Solicitud pendiente (tú enviaste)
- `requested`: Solicitud pendiente (te enviaron)
- `blocked`: Usuario bloqueado

**Implementación con Fuzzy Search**:
```javascript
async function searchUsers(searcherId, query, limit = 20, excludeFriends = false) {
  if (query.length < 2) {
    throw new BadRequestError('Query must be at least 2 characters');
  }

  const cacheKey = `search:${searcherId}:${query}:${limit}:${excludeFriends}`;

  // Cache check
  const cached = await redis.get(cacheKey);
  if (cached) return JSON.parse(cached);

  // Fuzzy search con PostgreSQL
  const users = await sequelize.query(`
    SELECT
      u.id, u.username, u.email, u.profile_picture, u.level,
      (SELECT COUNT(*) FROM friends f1
       JOIN friends f2 ON f1.friend_id = f2.friend_id
       WHERE f1.user_id = :searcherId
         AND f2.user_id = u.id
         AND f1.status = 'accepted'
         AND f2.status = 'accepted'
      ) as mutual_friends,
      (SELECT status FROM friends
       WHERE (user_id = :searcherId AND friend_id = u.id)
          OR (user_id = u.id AND friend_id = :searcherId)
       LIMIT 1
      ) as friend_status_raw,
      (SELECT requester_id FROM friends
       WHERE (user_id = :searcherId AND friend_id = u.id)
          OR (user_id = u.id AND friend_id = :searcherId)
       LIMIT 1
      ) as requester_id,
      similarity(u.username, :query) as username_similarity,
      similarity(u.email, :query) as email_similarity
    FROM users u
    WHERE u.id != :searcherId
      AND (
        u.username ILIKE :queryPattern
        OR u.email ILIKE :queryPattern
        OR similarity(u.username, :query) > 0.3
      )
      ${excludeFriends ? `
        AND NOT EXISTS (
          SELECT 1 FROM friends
          WHERE (user_id = :searcherId AND friend_id = u.id AND status = 'accepted')
             OR (user_id = u.id AND friend_id = :searcherId AND status = 'accepted')
        )
      ` : ''}
    ORDER BY
      GREATEST(username_similarity, email_similarity) DESC,
      mutual_friends DESC,
      u.level DESC
    LIMIT :limit
  `, {
    replacements: {
      searcherId,
      query,
      queryPattern: `%${query}%`,
      limit
    },
    type: QueryTypes.SELECT
  });

  // Determinar friendStatus
  const usersWithStatus = users.map(user => ({
    id: user.id,
    username: user.username,
    email: user.email,
    profilePicture: user.profile_picture,
    level: user.level,
    mutualFriends: parseInt(user.mutual_friends),
    friendStatus: determineFriendStatus(
      user.friend_status_raw,
      user.requester_id,
      searcherId
    )
  }));

  const result = {
    users: usersWithStatus,
    total: usersWithStatus.length
  };

  // Cache por 5 minutos
  await redis.setex(cacheKey, 300, JSON.stringify(result));

  return result;
}

function determineFriendStatus(status, requesterId, currentUserId) {
  if (!status) return 'none';
  if (status === 'accepted') return 'friend';
  if (status === 'blocked') return 'blocked';
  if (status === 'pending') {
    return requesterId === currentUserId ? 'pending' : 'requested';
  }
  return 'none';
}
```

---

### 9. Obtener Recomendaciones de Amigos

**Endpoint**: `GET /api/friends/recommendations?limit=10`

**Autenticación**: JWT requerido

**Query Parameters**:
- `limit`: Número de recomendaciones (default: 10, max: 20)

**Response**: 200 OK
```json
{
  "recommendations": [
    {
      "id": "550e8400-e29b-41d4-a716-446655440000",
      "username": "janedoe",
      "profilePicture": "https://example.com/avatar2.jpg",
      "level": 18,
      "reason": "5 mutual friends",
      "mutualFriends": 5,
      "commonAchievements": 8,
      "score": 0.78
    }
  ],
  "total": 10
}
```

**Implementación**: Ver sección [Algoritmo de Recomendaciones](#algoritmo-de-recomendaciones)

---

### 10. Obtener Actividades de Amigo

**Endpoint**: `GET /api/friends/:friendId/activities?page=1&limit=20`

**Autenticación**: JWT requerido

**Validación**: Solo amigos pueden ver actividades privadas

**Response**: 200 OK
```json
{
  "activities": [
    {
      "id": "770e8400-e29b-41d4-a716-446655440000",
      "type": "achievement_earned",
      "data": {
        "achievementId": "880e8400-e29b-41d4-a716-446655440000",
        "achievementName": "First Steps",
        "achievementIcon": "https://example.com/achievement.png"
      },
      "createdAt": "2025-10-28T10:00:00Z"
    }
  ],
  "total": 34,
  "page": 1
}
```

---

## Flujos de Usuario

### Flujo 1: Enviar y Aceptar Solicitud de Amistad

```
┌─────────────┐                              ┌─────────────┐
│  Usuario A  │                              │  Usuario B  │
└──────┬──────┘                              └──────┬──────┘
       │                                            │
       │ 1. Buscar "Usuario B"                     │
       ├────────────────────────────────────────►  │
       │                                            │
       │ 2. Enviar solicitud de amistad            │
       ├────────────────────────────────────────►  │
       │                                            │
       │                              3. Notificación recibida
       │                              ◄─────────────┤
       │                                            │
       │                              4. Ver solicitud pendiente
       │                              ◄─────────────┤
       │                                            │
       │                              5. Aceptar solicitud
       │                              ◄─────────────┤
       │                                            │
       │ 6. Notificación de aceptación              │
       ◄────────────────────────────────────────────┤
       │                                            │
       │ 7. Aparece en lista de amigos              │
       ├────────────────────────────────────────────┤
       │                              7. Aparece en lista de amigos
       │                                            │
```

### Flujo 2: Buscar Usuario y Enviar Solicitud

```
┌─────────────┐
│   Usuario   │
└──────┬──────┘
       │
       │ 1. Abrir búsqueda de amigos
       ├─────►
       │
       │ 2. Escribir "john"
       ├─────►
       │
       │ 3. Sistema busca en DB
       │    - Fuzzy matching en username/email
       │    - Excluir amigos existentes
       │    - Calcular amigos mutuos
       ◄─────┤
       │
       │ 4. Ver resultados
       │    - johndoe (3 amigos mutuos)
       │    - johnsmith (1 amigo mutuo)
       ◄─────┤
       │
       │ 5. Click "Agregar" en johndoe
       ├─────►
       │
       │ 6. Modal de confirmación
       │    "¿Quieres enviar solicitud a johndoe?"
       ◄─────┤
       │
       │ 7. Confirmar y enviar solicitud
       ├─────►
       │
       │ 8. Notificación enviada a johndoe
       │    johndoe recibe notificación en tiempo real
       ├─────►
       │
       │ 9. Confirmación
       │    "Solicitud enviada a johndoe"
       ◄─────┤
```

### Flujo 3: Ver Recomendaciones de Amigos

```
┌─────────────┐
│   Usuario   │
└──────┬──────┘
       │
       │ 1. Abrir "Recomendaciones"
       ├─────►
       │
       │ 2. Sistema calcula recomendaciones
       │    - Buscar amigos de amigos
       │    - Usuarios con achievements similares
       │    - Miembros del mismo gremio
       │    - Calcular scores
       ◄─────┤
       │
       │ 3. Ver top 10 recomendaciones
       │    - janedoe (5 amigos mutuos, score: 0.78)
       │    - mike_87 (3 amigos mutuos, score: 0.65)
       │    - sarah_j (2 amigos mutuos, mismo gremio, score: 0.72)
       ◄─────┤
       │
       │ 4. Click "Agregar" en janedoe
       ├─────►
       │
       │ 5. Solicitud enviada
       ◄─────┤
       │
       │ 6. Recomendación removida de lista
       ◄─────┤
```

---

## Algoritmo de Recomendaciones

### Objetivo
Recomendar usuarios con los que el usuario actual tiene mayor probabilidad de conectar, basándose en:
1. Amigos mutuos (mayor peso)
2. Achievements comunes (peso medio)
3. Mismo gremio (menor peso)

### Fórmula de Score

```
score = (mutualFriends * 0.5) + (commonAchievements * 0.3) + (sameGuild * 0.2)

Donde:
- mutualFriends = número de amigos en común (normalizado 0-1)
- commonAchievements = número de achievements en común (normalizado 0-1)
- sameGuild = 1 si están en el mismo gremio, 0 si no
```

### Normalización

Para normalizar los valores:
```javascript
function normalize(value, max) {
  return Math.min(value / max, 1.0);
}

// Ejemplo:
// Si el usuario tiene máximo 10 amigos en común con alguien,
// y encontramos un candidato con 5 amigos mutuos:
normalizedMutualFriends = normalize(5, 10) = 0.5
```

### Implementación

```javascript
async function getFriendRecommendations(userId, limit = 10) {
  const cacheKey = `recommendations:${userId}`;

  // Verificar cache (24 horas)
  const cached = await redis.get(cacheKey);
  if (cached) return JSON.parse(cached);

  // 1. Obtener amigos actuales del usuario
  const currentFriends = await Friend.findAll({
    where: { user_id: userId, status: 'accepted' },
    attributes: ['friend_id']
  });
  const currentFriendIds = currentFriends.map(f => f.friend_id);

  // 2. Obtener solicitudes pendientes (para excluir)
  const pendingRequests = await Friend.findAll({
    where: {
      [Op.or]: [
        { user_id: userId, status: 'pending' },
        { friend_id: userId, status: 'pending' }
      ]
    },
    attributes: ['user_id', 'friend_id']
  });
  const pendingUserIds = pendingRequests.flatMap(r => [r.user_id, r.friend_id])
    .filter(id => id !== userId);

  // 3. Encontrar amigos de amigos (candidatos)
  const friendsOfFriends = await sequelize.query(`
    SELECT
      u.id,
      u.username,
      u.profile_picture,
      u.level,
      COUNT(DISTINCT f2.user_id) as mutual_friends_count,
      (
        SELECT COUNT(*) FROM user_achievements ua1
        JOIN user_achievements ua2 ON ua1.achievement_id = ua2.achievement_id
        WHERE ua1.user_id = :userId AND ua2.user_id = u.id
      ) as common_achievements_count,
      (
        SELECT CASE WHEN COUNT(*) > 0 THEN 1 ELSE 0 END
        FROM guild_members gm1
        JOIN guild_members gm2 ON gm1.guild_id = gm2.guild_id
        WHERE gm1.user_id = :userId AND gm2.user_id = u.id
      ) as same_guild
    FROM users u
    JOIN friends f2 ON u.id = f2.friend_id
    WHERE f2.user_id IN :currentFriendIds
      AND f2.status = 'accepted'
      AND u.id != :userId
      AND u.id NOT IN :excludeIds
    GROUP BY u.id, u.username, u.profile_picture, u.level
    HAVING COUNT(DISTINCT f2.user_id) > 0
  `, {
    replacements: {
      userId,
      currentFriendIds: currentFriendIds.length > 0 ? currentFriendIds : [null],
      excludeIds: [...currentFriendIds, ...pendingUserIds, userId]
    },
    type: QueryTypes.SELECT
  });

  // 4. Calcular scores
  const MAX_MUTUAL_FRIENDS = 10;
  const MAX_COMMON_ACHIEVEMENTS = 20;

  const recommendationsWithScores = friendsOfFriends.map(candidate => {
    const mutualFriends = parseInt(candidate.mutual_friends_count);
    const commonAchievements = parseInt(candidate.common_achievements_count);
    const sameGuild = parseInt(candidate.same_guild);

    // Normalizar valores
    const normalizedMutual = Math.min(mutualFriends / MAX_MUTUAL_FRIENDS, 1.0);
    const normalizedAchievements = Math.min(commonAchievements / MAX_COMMON_ACHIEVEMENTS, 1.0);

    // Calcular score
    const score = (normalizedMutual * 0.5) +
                  (normalizedAchievements * 0.3) +
                  (sameGuild * 0.2);

    // Generar razón de recomendación
    let reason;
    if (mutualFriends > 0 && sameGuild) {
      reason = `${mutualFriends} mutual friends and same guild`;
    } else if (mutualFriends > 0) {
      reason = `${mutualFriends} mutual friend${mutualFriends > 1 ? 's' : ''}`;
    } else if (commonAchievements > 0) {
      reason = `${commonAchievements} common achievements`;
    } else if (sameGuild) {
      reason = 'Same guild member';
    } else {
      reason = 'Suggested for you';
    }

    return {
      id: candidate.id,
      username: candidate.username,
      profilePicture: candidate.profile_picture,
      level: candidate.level,
      reason,
      mutualFriends,
      commonAchievements,
      sameGuild: Boolean(sameGuild),
      score: parseFloat(score.toFixed(2))
    };
  });

  // 5. Ordenar por score descendente
  recommendationsWithScores.sort((a, b) => b.score - a.score);

  // 6. Limitar resultados
  const topRecommendations = recommendationsWithScores.slice(0, limit);

  const result = {
    recommendations: topRecommendations,
    total: topRecommendations.length
  };

  // 7. Guardar en cache (24 horas)
  await redis.setex(cacheKey, 86400, JSON.stringify(result));

  return result;
}
```

### Ejemplo de Cálculo

**Usuario**: John (id: 123)

**Candidatos**:

1. **Jane** (id: 456)
   - Amigos mutuos: 5
   - Achievements comunes: 12
   - Mismo gremio: Sí

   ```
   normalizedMutual = 5 / 10 = 0.5
   normalizedAchievements = 12 / 20 = 0.6
   sameGuild = 1

   score = (0.5 * 0.5) + (0.6 * 0.3) + (1 * 0.2)
        = 0.25 + 0.18 + 0.2
        = 0.63
   ```

2. **Mike** (id: 789)
   - Amigos mutuos: 8
   - Achievements comunes: 5
   - Mismo gremio: No

   ```
   normalizedMutual = 8 / 10 = 0.8
   normalizedAchievements = 5 / 20 = 0.25
   sameGuild = 0

   score = (0.8 * 0.5) + (0.25 * 0.3) + (0 * 0.2)
        = 0.40 + 0.075 + 0
        = 0.475
   ```

**Resultado**: Jane (score: 0.63) se recomienda antes que Mike (score: 0.475)

---

## Integración con Activity Feed

### Eventos que Crean Actividades

1. **Solicitud de amistad aceptada**
   ```javascript
   await activityService.create({
     userId: userId,
     type: 'friend_added',
     data: {
       friendId: friendId,
       friendUsername: friend.username,
       friendProfilePicture: friend.profilePicture
     }
   });
   ```

2. **Hito de amigos alcanzado**
   ```javascript
   // Cuando usuario alcanza 10, 25, 50, 100 amigos
   if ([10, 25, 50, 100].includes(friendCount)) {
     await activityService.create({
       userId: userId,
       type: 'friend_milestone',
       data: {
         milestone: friendCount,
         message: `Reached ${friendCount} friends!`
       }
     });
   }
   ```

### Visualización en Activity Feed

Los amigos ven estas actividades en su feed:
- "John added Jane as a friend"
- "John reached 25 friends!"

---

## Configuración de Privacidad

### Tabla: `user_privacy_settings`

```sql
CREATE TABLE user_privacy_settings (
  user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  show_online_status BOOLEAN DEFAULT true,
  show_friend_list BOOLEAN DEFAULT true,
  allow_friend_requests BOOLEAN DEFAULT true,
  show_activities BOOLEAN DEFAULT true,
  activity_visibility VARCHAR(20) DEFAULT 'friends', -- all, friends, guilds, private
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### Configuraciones Disponibles

| Configuración | Opciones | Default | Descripción |
|---------------|----------|---------|-------------|
| `show_online_status` | true/false | true | Mostrar estado online a otros |
| `show_friend_list` | true/false | true | Otros pueden ver tu lista de amigos |
| `allow_friend_requests` | true/false | true | Permitir recibir solicitudes |
| `show_activities` | true/false | true | Mostrar actividades en feed |
| `activity_visibility` | all/friends/guilds/private | friends | Quién puede ver actividades |

### Validación en Endpoints

```javascript
// Ejemplo: Verificar si usuario permite solicitudes
async function canSendFriendRequest(targetUserId) {
  const privacy = await UserPrivacySettings.findByPk(targetUserId);

  if (!privacy || !privacy.allow_friend_requests) {
    throw new ForbiddenError('User is not accepting friend requests');
  }

  return true;
}

// Ejemplo: Filtrar actividades según privacidad
async function getActivitiesForUser(viewerId, targetUserId) {
  const privacy = await UserPrivacySettings.findByPk(targetUserId);

  if (!privacy.show_activities) {
    return [];
  }

  // Verificar visibilidad
  switch (privacy.activity_visibility) {
    case 'private':
      return viewerId === targetUserId ? activities : [];

    case 'friends':
      const areFriends = await Friend.findOne({
        where: {
          [Op.or]: [
            { user_id: viewerId, friend_id: targetUserId },
            { user_id: targetUserId, friend_id: viewerId }
          ],
          status: 'accepted'
        }
      });
      return areFriends ? activities : [];

    case 'guilds':
      const shareGuild = await sequelize.query(`
        SELECT 1 FROM guild_members gm1
        JOIN guild_members gm2 ON gm1.guild_id = gm2.guild_id
        WHERE gm1.user_id = ? AND gm2.user_id = ?
        LIMIT 1
      `, { replacements: [viewerId, targetUserId] });
      return shareGuild.length > 0 ? activities : [];

    case 'all':
    default:
      return activities;
  }
}
```

---

## Optimización y Rendimiento

### 1. Indexación de Base de Datos

```sql
-- Índices ya creados en la tabla friends
CREATE INDEX idx_friends_user_id ON friends(user_id);
CREATE INDEX idx_friends_friend_id ON friends(friend_id);
CREATE INDEX idx_friends_status ON friends(status);
CREATE INDEX idx_friends_user_status ON friends(user_id, status);
CREATE INDEX idx_friends_friend_status ON friends(friend_id, status);

-- Índices adicionales para búsqueda
CREATE EXTENSION IF NOT EXISTS pg_trgm; -- Para fuzzy matching

CREATE INDEX idx_users_username_trgm ON users USING gin(username gin_trgm_ops);
CREATE INDEX idx_users_email_trgm ON users USING gin(email gin_trgm_ops);
```

### 2. Estrategia de Caching

#### Cache Keys
```
friends:{userId}                          - Lista de amigos (TTL: 5 min)
friends:{userId}:page:{page}:sort:{sort}  - Página específica (TTL: 5 min)
search:{userId}:{query}:{limit}           - Resultados de búsqueda (TTL: 5 min)
recommendations:{userId}                  - Recomendaciones (TTL: 24 horas)
friendship-status:{userId}:{friendId}     - Estado de amistad (TTL: 10 min)
```

#### Invalidación de Cache
```javascript
async function invalidateFriendCaches(userId, friendId) {
  const pattern = `friends:${userId}*`;
  const keys = await redis.keys(pattern);

  if (keys.length > 0) {
    await redis.del(...keys);
  }

  // Invalidar también cache del amigo
  const friendPattern = `friends:${friendId}*`;
  const friendKeys = await redis.keys(friendPattern);

  if (friendKeys.length > 0) {
    await redis.del(...friendKeys);
  }

  // Invalidar recomendaciones
  await redis.del(`recommendations:${userId}`);
  await redis.del(`recommendations:${friendId}`);
}
```

### 3. Consultas Optimizadas

#### Uso de JOINs Eficientes
```sql
-- En lugar de múltiples queries, usar JOIN
SELECT u.*,
       COUNT(DISTINCT f2.friend_id) as mutual_friends_count
FROM users u
LEFT JOIN friends f1 ON u.id = f1.friend_id AND f1.user_id = ?
LEFT JOIN friends f2 ON f2.user_id IN (
  SELECT friend_id FROM friends WHERE user_id = ? AND status = 'accepted'
) AND f2.friend_id = u.id AND f2.status = 'accepted'
WHERE u.id != ?
GROUP BY u.id;
```

#### Paginación Eficiente
```sql
-- Usar LIMIT y OFFSET
SELECT * FROM friends
WHERE user_id = ? AND status = 'accepted'
ORDER BY created_at DESC
LIMIT 20 OFFSET 0;

-- Para grandes conjuntos, usar cursor-based pagination
SELECT * FROM friends
WHERE user_id = ?
  AND status = 'accepted'
  AND created_at < ?  -- último created_at de página anterior
ORDER BY created_at DESC
LIMIT 20;
```

### 4. Connection Pooling

```javascript
// Configuración de Sequelize con pool
const sequelize = new Sequelize(database, username, password, {
  host: 'localhost',
  dialect: 'postgres',
  pool: {
    max: 20,
    min: 5,
    acquire: 30000,
    idle: 10000
  }
});
```

### 5. Lazy Loading de Datos

No cargar datos innecesarios:
```javascript
// Malo: Cargar toda la información del usuario
const friends = await User.findAll({ include: [Friend] });

// Bueno: Solo campos necesarios
const friends = await User.findAll({
  attributes: ['id', 'username', 'profile_picture', 'level'],
  include: [{
    model: Friend,
    attributes: []
  }]
});
```

---

## Seguridad

### 1. Validación de Entrada

```javascript
// Usar Joi para validación
const friendRequestSchema = Joi.object({
  userId: Joi.string().uuid().required(),
  message: Joi.string().max(500).optional()
});

// En el controller
const { error, value } = friendRequestSchema.validate(req.body);
if (error) {
  throw new BadRequestError(error.details[0].message);
}
```

### 2. Autorización

```javascript
// Middleware de autorización
async function authorizeFriendAction(req, res, next) {
  const { friendId } = req.params;
  const userId = req.user.id;

  // Verificar que la amistad existe y el usuario tiene permiso
  const friendship = await Friend.findOne({
    where: {
      [Op.or]: [
        { user_id: userId, friend_id: friendId },
        { user_id: friendId, friend_id: userId }
      ]
    }
  });

  if (!friendship) {
    return res.status(403).json({ error: 'Not authorized' });
  }

  req.friendship = friendship;
  next();
}
```

### 3. Rate Limiting

```javascript
// Limitar solicitudes de amistad
const friendRequestLimiter = rateLimit({
  windowMs: 60 * 60 * 1000, // 1 hora
  max: 10, // máximo 10 solicitudes por hora
  message: 'Too many friend requests. Please try again later.'
});

app.post('/api/friends/request', friendRequestLimiter, sendFriendRequest);
```

### 4. Prevención de Spam

```javascript
// Verificar que usuario no envía muchas solicitudes al mismo usuario
async function checkSpam(requesterId, targetId) {
  const recentAttempts = await Friend.count({
    where: {
      requester_id: requesterId,
      friend_id: targetId,
      created_at: {
        [Op.gte]: new Date(Date.now() - 24 * 60 * 60 * 1000) // últimas 24 horas
      }
    }
  });

  if (recentAttempts >= 3) {
    throw new TooManyRequestsError('Too many friend requests to this user');
  }
}
```

### 5. SQL Injection Prevention

```javascript
// Usar parametrized queries SIEMPRE
const users = await sequelize.query(
  'SELECT * FROM users WHERE username LIKE :query',
  {
    replacements: { query: `%${searchQuery}%` },
    type: QueryTypes.SELECT
  }
);
```

### 6. XSS Prevention

```javascript
// Sanitizar mensajes de solicitud
const sanitizeHtml = require('sanitize-html');

function sanitizeMessage(message) {
  return sanitizeHtml(message, {
    allowedTags: [],
    allowedAttributes: {}
  });
}

// En el service
const cleanMessage = sanitizeMessage(message);
```

---

## Testing

### Unit Tests

```javascript
describe('FriendService', () => {
  describe('sendFriendRequest', () => {
    it('should send friend request successfully', async () => {
      const requesterId = 'user-1';
      const targetId = 'user-2';

      const result = await friendService.sendFriendRequest(
        requesterId,
        targetId,
        'Hello!'
      );

      expect(result.status).toBe('pending');
      expect(result.requester_id).toBe(requesterId);
    });

    it('should throw error if users are already friends', async () => {
      // Setup: Create existing friendship
      await Friend.create({
        user_id: 'user-1',
        friend_id: 'user-2',
        status: 'accepted'
      });

      await expect(
        friendService.sendFriendRequest('user-1', 'user-2')
      ).rejects.toThrow('Already friends');
    });
  });

  describe('getFriendRecommendations', () => {
    it('should return recommendations sorted by score', async () => {
      const recommendations = await friendService.getFriendRecommendations('user-1');

      expect(recommendations.recommendations.length).toBeLessThanOrEqual(10);

      // Verificar que están ordenados por score
      for (let i = 0; i < recommendations.recommendations.length - 1; i++) {
        expect(recommendations.recommendations[i].score)
          .toBeGreaterThanOrEqual(recommendations.recommendations[i + 1].score);
      }
    });
  });
});
```

### Integration Tests

```javascript
describe('Friend API Endpoints', () => {
  let authToken;
  let userId;

  beforeAll(async () => {
    // Setup: Create test user and get auth token
    const user = await User.create({ username: 'testuser', email: 'test@example.com' });
    userId = user.id;
    authToken = generateToken(user);
  });

  it('POST /api/friends/request - should send friend request', async () => {
    const targetUser = await User.create({ username: 'target', email: 'target@example.com' });

    const res = await request(app)
      .post('/api/friends/request')
      .set('Authorization', `Bearer ${authToken}`)
      .send({ userId: targetUser.id, message: 'Hi!' })
      .expect(201);

    expect(res.body.requestId).toBeDefined();
    expect(res.body.status).toBe('pending');
  });

  it('GET /api/friends - should return friend list', async () => {
    // Setup: Create friendship
    const friend = await User.create({ username: 'friend', email: 'friend@example.com' });
    await Friend.create({
      user_id: userId,
      friend_id: friend.id,
      status: 'accepted'
    });

    const res = await request(app)
      .get('/api/friends')
      .set('Authorization', `Bearer ${authToken}`)
      .expect(200);

    expect(res.body.friends).toHaveLength(1);
    expect(res.body.friends[0].username).toBe('friend');
  });
});
```

---

## Métricas y Monitoreo

### Métricas a Trackear

1. **Friend Request Metrics**
   - Solicitudes enviadas por día
   - Tasa de aceptación
   - Tiempo promedio de respuesta

2. **Search Metrics**
   - Búsquedas realizadas por día
   - Tiempo de respuesta de búsqueda
   - Tasa de conversión (búsqueda → solicitud)

3. **Recommendation Metrics**
   - Vistas de recomendaciones por día
   - Tasa de conversión (recomendación → solicitud)
   - Precisión del algoritmo

4. **Performance Metrics**
   - Latencia de API endpoints
   - Cache hit rate
   - Database query time

### Logging

```javascript
// Ejemplo de logging con Winston
logger.info('Friend request sent', {
  requesterId: userId,
  targetId: friendId,
  timestamp: new Date(),
  endpoint: '/api/friends/request'
});

logger.error('Friend request failed', {
  requesterId: userId,
  targetId: friendId,
  error: error.message,
  stack: error.stack
});
```

---

## Conclusión

El Sistema de Amigos es un componente fundamental para el engagement social en Gamilit. Esta documentación cubre:

✅ Arquitectura completa del sistema
✅ Esquema de base de datos optimizado
✅ 10 API endpoints con implementaciones detalladas
✅ Algoritmo de recomendaciones basado en scores
✅ Integración con Activity Feed
✅ Configuración de privacidad
✅ Optimizaciones de rendimiento
✅ Medidas de seguridad
✅ Estrategias de testing

**Próximos Pasos**:
1. Implementar los endpoints en Sprint 15
2. Configurar cron jobs para actualizar recomendaciones
3. Integrar con sistema de notificaciones (US-008-04)
4. Realizar testing de carga con >1000 usuarios

---

**Versión**: 1.0
**Fecha**: 2025-10-28
**Mantenido por**: Backend Team
