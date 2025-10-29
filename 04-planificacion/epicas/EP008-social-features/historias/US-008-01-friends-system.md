# US-008-01: Friends System

## Información Básica

- **ID**: US-008-01
- **Título**: Sistema Completo de Gestión de Amigos
- **Epic**: EPIC-008 - Social Features
- **Sprint**: Sprint 15
- **Estimación**: 21 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante de la plataforma Gamilit
**Quiero** conectar con otros estudiantes, buscar amigos, enviar solicitudes y ver las actividades de mis amigos
**Para** colaborar, competir sanamente, compartir logros y mantenerme motivado con una comunidad de aprendizaje

---

## Valor de Negocio

### Impacto en Engagement
- **Social Motivation**: Los usuarios con amigos tienen 3x más engagement que usuarios solos
- **Retention**: +25% retención D7 en usuarios con ≥3 amigos
- **Session Duration**: +40% tiempo de sesión al interactuar con features sociales
- **Viral Growth**: Invitaciones de amigos son el canal de adquisición #1 (30% de nuevos usuarios)

### Métricas de Éxito
- **Adoption**: >40% de usuarios activos con ≥1 amigo en 2 semanas
- **Friend Request Accept Rate**: >70% tasa de aceptación
- **Active Friendships**: >60% de conexiones interactúan al menos 1x/semana
- **Recommendation Quality**: >50% de usuarios aceptan ≥1 recomendación
- **Search Usage**: >35% usuarios usan búsqueda de amigos
- **User Satisfaction**: Rating >4.2/5 en features de amigos

---

## Criterios de Aceptación

### CA-01: Búsqueda de Usuarios
**Dado** que un usuario quiere encontrar amigos
**Cuando** ingresa un término de búsqueda (nombre, username, email)
**Entonces** el sistema debe:
- Buscar usuarios por: nombre completo, username, o email (parcial o completo)
- Mostrar resultados en tiempo real con debouncing (300ms)
- Incluir avatar, nombre, username, nivel (K'in Rank)
- Indicar si ya son amigos o hay solicitud pendiente
- Limitar resultados a 20 usuarios
- Respetar configuraciones de privacidad (usuarios privados no aparecen)
- Mostrar badge de "Suggested" en usuarios recomendados
- Tiempo de respuesta <200ms

### CA-02: Envío de Solicitudes de Amistad
**Dado** que un usuario encuentra a alguien que quiere agregar
**Cuando** envía una solicitud de amistad
**Entonces** el sistema debe:
- Validar que no exista solicitud previa (activa o rechazada <30 días)
- Crear solicitud con estado "pending"
- Enviar notificación en tiempo real al destinatario (WebSocket)
- Enviar notificación por email (configurable)
- Mostrar estado "Solicitud Enviada" en la UI
- Permitir cancelar solicitud antes de aceptación
- Registrar timestamp de solicitud
- Aplicar rate limiting (máx 10 solicitudes/hora)

### CA-03: Gestión de Solicitudes Recibidas
**Dado** que un usuario recibe una solicitud de amistad
**Cuando** visualiza sus solicitudes pendientes
**Entonces** debe poder:
- Ver lista de todas las solicitudes pendientes
- Ver perfil básico del solicitante (avatar, nombre, nivel, achievements)
- Ver amigos en común (si existen)
- **Aceptar** solicitud: Crear relación bidireccional de amistad
- **Rechazar** solicitud: Cambiar estado a "rejected" (no notificar al solicitante)
- **Bloquear** usuario: Rechazar y prevenir futuras solicitudes
- Recibir notificación de cada nueva solicitud
- Auto-expirar solicitudes pendientes después de 30 días

### CA-04: Lista de Amigos
**Dado** que un usuario accede a su lista de amigos
**Cuando** visualiza la interfaz de amigos
**Entonces** debe ver:
- Lista completa de todos los amigos aceptados
- Estado de conexión (online, offline, última vez activo)
- Información básica: avatar, nombre, K'in rank, badge principal
- Actividad reciente del amigo (último logro, última lección)
- Ordenamiento por: alfabético, nivel, actividad reciente
- Filtros por: online/offline, nivel K'in, clase compartida
- Búsqueda dentro de amigos
- Contador total de amigos
- Acceso rápido a perfil del amigo

### CA-05: Eliminación de Amigos
**Dado** que un usuario quiere eliminar un amigo
**Cuando** selecciona "Eliminar Amigo"
**Entonces** el sistema debe:
- Mostrar confirmación: "¿Seguro que quieres eliminar a [nombre]?"
- Al confirmar, eliminar relación bidireccional
- No notificar al amigo eliminado
- Remover de listas de amigos de ambos usuarios
- Mantener historial de amistad en base de datos (soft delete)
- Permitir re-enviar solicitud en el futuro
- Actualizar contadores de amigos

### CA-06: Sistema de Recomendaciones de Amigos
**Dado** que un usuario accede a la sección de recomendaciones
**Cuando** el sistema genera sugerencias
**Entonces** debe recomendar usuarios basándose en:
- **Amigos de amigos**: Usuarios con ≥2 amigos en común (peso: 40%)
- **Misma clase**: Estudiantes en las mismas clases (peso: 25%)
- **Mismo nivel**: Usuarios en nivel K'in similar (±1 nivel) (peso: 15%)
- **Achievements similares**: Usuarios con glyphs similares desbloqueados (peso: 10%)
- **Intereses comunes**: Basado en módulos completados (peso: 10%)
- Mostrar razón de recomendación: "3 amigos en común", "En tu clase de Matemáticas"
- Limitar a 10 recomendaciones
- Actualizar recomendaciones cada 24 horas
- Permitir descartar recomendaciones ("No mostrar más")

### CA-07: Activity Feed de Amigos
**Dado** que un usuario quiere ver qué hacen sus amigos
**Cuando** accede al feed de actividades
**Entonces** debe ver:
- Actividades recientes de amigos (últimas 48 horas)
- Tipos de actividades:
  - Nuevos logros desbloqueados
  - Subida de nivel K'in
  - Completación de módulos/lecciones
  - Entrada a nuevos gremios
  - Compras especiales en la tienda (items épicos/legendarios)
- Cada actividad incluye: avatar, nombre, descripción, timestamp relativo
- Ordenamiento cronológico (más reciente primero)
- Paginación (20 actividades por página)
- Opción de dar "like" a actividades
- Opción de comentar (si US-008-05 está implementado)
- Filtro por tipo de actividad

### CA-08: Privacidad y Configuración
**Dado** que un usuario configura su privacidad
**Cuando** accede a Settings > Privacy > Friends
**Entonces** debe poder configurar:
- **Visibilidad de perfil**: Público, Solo Amigos, Privado
- **Quién puede enviarme solicitudes**: Todos, Solo amigos de amigos, Nadie
- **Mostrarme en búsquedas**: Sí/No
- **Mostrar mi estado online**: Sí/No
- **Compartir actividades con amigos**: Sí/No
- **Notificaciones de solicitudes**: Email, Push, In-app (múltiple selección)
- Todas las configuraciones aplicadas inmediatamente
- Cambios reflejados en toda la plataforma

### CA-09: Moderación y Bloqueo
**Dado** que un usuario experimenta comportamiento inapropiado
**Cuando** bloquea a otro usuario
**Entonces** el sistema debe:
- Eliminar amistad si existe
- Prevenir que el bloqueado:
  - Vea el perfil del bloqueador
  - Envíe solicitudes de amistad
  - Vea actividades del bloqueador
  - Aparezca en recomendaciones
- No notificar al usuario bloqueado
- Permitir desbloquear en cualquier momento
- Mantener lista de usuarios bloqueados en Settings
- Aplicar bloqueo bidireccional para evitar interacciones

### CA-10: Notificaciones Real-time
**Dado** que ocurre una acción relacionada con amigos
**Cuando** el sistema detecta el evento
**Entonces** debe enviar notificación vía WebSocket para:
- Nueva solicitud de amistad recibida
- Solicitud de amistad aceptada
- Amigo sube de nivel K'in
- Amigo desbloquea logro raro/épico/legendario
- Amigo completa un desafío importante
- Notificaciones deben aparecer como toast en la UI
- Incluir botón de acción directa (ej: "Ver Perfil")
- Mantener historial de notificaciones en centro de notificaciones
- Marcar como leídas al interactuar

---

## Notas Técnicas

### Frontend

#### Componentes Principales

```typescript
// components/social/friends/FriendsList.tsx
interface FriendsListProps {
  userId: string;
  sortBy?: 'alphabetical' | 'level' | 'activity';
  filterBy?: 'online' | 'offline' | 'all';
}

// components/social/friends/FriendSearch.tsx
interface FriendSearchProps {
  onSelectUser: (user: User) => void;
  placeholder?: string;
  maxResults?: number;
}

// components/social/friends/FriendRequests.tsx
interface FriendRequestsProps {
  userId: string;
  onAccept: (requestId: string) => void;
  onReject: (requestId: string) => void;
}

// components/social/friends/FriendRecommendations.tsx
interface FriendRecommendationsProps {
  userId: string;
  limit?: number;
  onDismiss: (userId: string) => void;
}

// components/social/friends/FriendActivityFeed.tsx
interface FriendActivityFeedProps {
  userId: string;
  filterType?: ActivityType[];
  pageSize?: number;
}
```

#### State Management (Zustand)

```typescript
interface FriendsStore {
  friends: Friend[];
  pendingRequests: FriendRequest[];
  sentRequests: FriendRequest[];
  recommendations: UserRecommendation[];
  onlineStatus: Map<string, boolean>;

  // Actions
  fetchFriends: () => Promise<void>;
  fetchRequests: () => Promise<void>;
  sendRequest: (userId: string) => Promise<void>;
  acceptRequest: (requestId: string) => Promise<void>;
  rejectRequest: (requestId: string) => Promise<void>;
  removeFriend: (friendId: string) => Promise<void>;
  blockUser: (userId: string) => Promise<void>;
  searchUsers: (query: string) => Promise<User[]>;
}
```

#### WebSocket Integration

```typescript
// Real-time notifications via Socket.IO
const socket = io('wss://api.gamilit.com', {
  auth: { token: authToken }
});

socket.on('friend:request', (data: FriendRequestNotification) => {
  // Show toast notification
  toast.info(`${data.requesterName} te envió solicitud de amistad`);
  // Update pending requests count
  updateRequestsCount();
});

socket.on('friend:accepted', (data: FriendAcceptedNotification) => {
  toast.success(`¡${data.friendName} aceptó tu solicitud!`);
  refreshFriendsList();
});

socket.on('friend:online', (data: { userId: string }) => {
  updateOnlineStatus(data.userId, true);
});
```

### Backend

#### API Endpoints

```typescript
// Friend Management
GET    /api/friends                    // Get user's friends list
GET    /api/friends/requests/pending   // Get pending friend requests
GET    /api/friends/requests/sent      // Get sent friend requests
POST   /api/friends/request            // Send friend request
POST   /api/friends/accept/:requestId  // Accept friend request
POST   /api/friends/reject/:requestId  // Reject friend request
DELETE /api/friends/:friendId          // Remove friend

// Search and Discovery
GET    /api/users/search?q=query       // Search users
GET    /api/friends/recommendations    // Get friend recommendations
POST   /api/friends/dismiss/:userId    // Dismiss recommendation

// Privacy and Blocking
POST   /api/users/block/:userId        // Block user
DELETE /api/users/block/:userId        // Unblock user
GET    /api/users/blocked              // Get blocked users list
PUT    /api/users/privacy/friends      // Update friend privacy settings

// Activity Feed
GET    /api/friends/activities         // Get friends' activity feed
```

#### Database Schema

```sql
-- Friends table (relación bidireccional)
CREATE TABLE friends (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  friend_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  status VARCHAR(20) NOT NULL CHECK (status IN ('pending', 'accepted', 'rejected', 'blocked')),
  requested_by UUID NOT NULL REFERENCES users(id),
  requested_at TIMESTAMP NOT NULL DEFAULT NOW(),
  accepted_at TIMESTAMP,
  rejected_at TIMESTAMP,
  deleted_at TIMESTAMP, -- Soft delete
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
  UNIQUE(user_id, friend_id),
  CHECK (user_id < friend_id) -- Ensure canonical ordering to avoid duplicates
);

-- Friend recommendations (caché temporal)
CREATE TABLE friend_recommendations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  recommended_user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  reason VARCHAR(100) NOT NULL, -- "3 friends in common", "Same class"
  score INTEGER NOT NULL, -- Recommendation score (0-100)
  dismissed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  expires_at TIMESTAMP NOT NULL DEFAULT (NOW() + INTERVAL '24 hours'),
  UNIQUE(user_id, recommended_user_id)
);

-- Blocked users
CREATE TABLE blocked_users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  blocker_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  blocked_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  reason TEXT,
  blocked_at TIMESTAMP NOT NULL DEFAULT NOW(),
  UNIQUE(blocker_id, blocked_id)
);

-- Indexes for performance
CREATE INDEX idx_friends_user_id ON friends(user_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_friends_friend_id ON friends(friend_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_friends_status ON friends(status) WHERE deleted_at IS NULL;
CREATE INDEX idx_friends_requested_at ON friends(requested_at DESC);
CREATE INDEX idx_blocked_users_blocker ON blocked_users(blocker_id);
CREATE INDEX idx_blocked_users_blocked ON blocked_users(blocked_id);
```

#### Friend Recommendation Algorithm

```typescript
// services/friendRecommendationService.ts

interface RecommendationScore {
  userId: string;
  score: number;
  reasons: string[];
}

class FriendRecommendationService {
  async generateRecommendations(userId: string): Promise<UserRecommendation[]> {
    const scores: Map<string, RecommendationScore> = new Map();

    // 1. Friends of friends (40% weight)
    const mutualFriends = await this.findMutualFriends(userId);
    mutualFriends.forEach(({ userId, count }) => {
      this.addScore(scores, userId, count * 8, `${count} amigos en común`);
    });

    // 2. Same class (25% weight)
    const classmates = await this.findClassmates(userId);
    classmates.forEach(classmateId => {
      this.addScore(scores, classmateId, 25, 'En tu clase');
    });

    // 3. Similar K'in level (15% weight)
    const similarLevel = await this.findSimilarLevel(userId);
    similarLevel.forEach(({ userId: uid, levelDiff }) => {
      this.addScore(scores, uid, Math.max(0, 15 - levelDiff * 5), 'Nivel similar');
    });

    // 4. Similar achievements (10% weight)
    const similarAchievements = await this.findSimilarAchievements(userId);
    similarAchievements.forEach(({ userId: uid, similarity }) => {
      this.addScore(scores, uid, similarity * 10, 'Logros similares');
    });

    // 5. Common interests (10% weight)
    const commonInterests = await this.findCommonInterests(userId);
    commonInterests.forEach(({ userId: uid, similarity }) => {
      this.addScore(scores, uid, similarity * 10, 'Intereses comunes');
    });

    // Sort by score and take top 10
    const topRecommendations = Array.from(scores.entries())
      .sort((a, b) => b[1].score - a[1].score)
      .slice(0, 10);

    // Save to cache
    await this.saveRecommendations(userId, topRecommendations);

    return topRecommendations.map(([uid, data]) => ({
      userId: uid,
      score: data.score,
      reasons: data.reasons
    }));
  }

  private addScore(
    scores: Map<string, RecommendationScore>,
    userId: string,
    points: number,
    reason: string
  ) {
    const current = scores.get(userId) || { userId, score: 0, reasons: [] };
    current.score += points;
    if (!current.reasons.includes(reason)) {
      current.reasons.push(reason);
    }
    scores.set(userId, current);
  }
}
```

#### Rate Limiting

```typescript
// middleware/rateLimitMiddleware.ts
import rateLimit from 'express-rate-limit';
import RedisStore from 'rate-limit-redis';

// Friend request rate limiting
export const friendRequestLimiter = rateLimit({
  store: new RedisStore({ client: redisClient }),
  windowMs: 60 * 60 * 1000, // 1 hour
  max: 10, // Max 10 requests per hour
  message: 'Demasiadas solicitudes de amistad. Intenta de nuevo en 1 hora.',
  standardHeaders: true,
  legacyHeaders: false,
});

// Search rate limiting
export const searchLimiter = rateLimit({
  store: new RedisStore({ client: redisClient }),
  windowMs: 60 * 1000, // 1 minute
  max: 30, // Max 30 searches per minute
  message: 'Demasiadas búsquedas. Intenta de nuevo en 1 minuto.',
});
```

### Performance Optimization

#### Caching Strategy

```typescript
// Cache friend list (5 minutes TTL)
const CACHE_TTL_FRIENDS = 300;

async function getUserFriends(userId: string): Promise<Friend[]> {
  const cacheKey = `friends:${userId}`;

  // Check cache
  const cached = await redis.get(cacheKey);
  if (cached) return JSON.parse(cached);

  // Query database
  const friends = await db.query(`
    SELECT u.id, u.username, u.avatar, u.kin_level, u.last_seen
    FROM friends f
    JOIN users u ON (f.friend_id = u.id)
    WHERE f.user_id = $1 AND f.status = 'accepted' AND f.deleted_at IS NULL
    ORDER BY u.username ASC
  `, [userId]);

  // Cache result
  await redis.setex(cacheKey, CACHE_TTL_FRIENDS, JSON.stringify(friends));

  return friends;
}

// Invalidate cache on friend changes
async function invalidateFriendsCache(userId: string) {
  await redis.del(`friends:${userId}`);
}
```

---

## Mockups y Diseño

### Wireframe Desktop - Friends List

```
┌─────────────────────────────────────────────────────────────────────┐
│  [← Dashboard]  Amigos (42)                    [⚙️ Privacidad]  [👤] │
├─────────────────────────────────────────────────────────────────────┤
│                                                                       │
│  ┌───────────────────┐  ┌──────────────────────────────────────┐   │
│  │  SOLICITUDES (5)  │  │  BUSCAR AMIGOS                       │   │
│  │                   │  │  [🔍 Buscar por nombre o email...]   │   │
│  │  👤 Ana García    │  │                                      │   │
│  │  Nivel 8 K'in     │  │  SUGERENCIAS (10)                    │   │
│  │  3 amigos común   │  │                                      │   │
│  │  [✓] [✗]          │  │  👤 Carlos Ruiz      ☀️ Nivel 7    │   │
│  │                   │  │  5 amigos en común                   │   │
│  │  👤 Pedro López   │  │  [+ Agregar]                         │   │
│  │  Nivel 5 K'in     │  │                                      │   │
│  │  En tu clase      │  │  👤 María Torres     ☀️ Nivel 6    │   │
│  │  [✓] [✗]          │  │  En tu clase de Matemáticas          │   │
│  │                   │  │  [+ Agregar]                         │   │
│  └───────────────────┘  │                                      │   │
│                         │  👤 Luis Fernández   ☀️ Nivel 7    │   │
│  MIS AMIGOS (42)        │  Logros similares                    │   │
│                         │  [+ Agregar]                         │   │
│  Ordenar: [Nombre ▼]    └──────────────────────────────────────┘   │
│  Filtro: [Todos ▼]                                                  │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │ 🟢 👤 Juan Pérez          ☀️ Nivel 9 - Ah K'in             │   │
│  │     Último logro: "Triple Threat" hace 2 horas               │   │
│  │     [Ver Perfil] [Mensaje] [...]                             │   │
│  ├─────────────────────────────────────────────────────────────┤   │
│  │ ⚪ 👤 Sofía Martínez       ☀️ Nivel 8 - Chak               │   │
│  │     Completó Módulo 5 hace 1 día                             │   │
│  │     [Ver Perfil] [Mensaje] [...]                             │   │
│  ├─────────────────────────────────────────────────────────────┤   │
│  │ 🟢 👤 Diego Ramírez        ☀️ Nivel 7 - Ox Te'             │   │
│  │     Subió a Nivel 7 hace 3 horas                             │   │
│  │     [Ver Perfil] [Mensaje] [...]                             │   │
│  ├─────────────────────────────────────────────────────────────┤   │
│  │ ⚪ 👤 Laura Sánchez        ☀️ Nivel 6 - Hun K'in           │   │
│  │     Última conexión: hace 2 días                             │   │
│  │     [Ver Perfil] [Mensaje] [...]                             │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  [Cargar Más...]                                                    │
└─────────────────────────────────────────────────────────────────────┘
```

### Wireframe Mobile - Friends

```
┌─────────────────────────┐
│ [←] Amigos (42)     [⚙️] │
├─────────────────────────┤
│                         │
│  [🔍 Buscar amigos...]  │
│                         │
│  🔴 SOLICITUDES (5)     │
│                         │
│  👤 Ana García          │
│  ☀️ Nivel 8 • 3 amigos │
│  [✓ Aceptar] [✗]        │
│  ─────────────────      │
│  👤 Pedro López         │
│  ☀️ Nivel 5 • Tu clase │
│  [✓ Aceptar] [✗]        │
│                         │
│  💡 SUGERENCIAS (10)    │
│                         │
│  👤 Carlos Ruiz         │
│  ☀️ Nivel 7             │
│  5 amigos en común      │
│  [+ Agregar Amigo]      │
│  ─────────────────      │
│  👤 María Torres        │
│  ☀️ Nivel 6             │
│  En tu clase            │
│  [+ Agregar Amigo]      │
│                         │
│  👥 MIS AMIGOS (42)     │
│  [Ordenar ▼] [Filtro ▼] │
│                         │
│  🟢 Juan Pérez          │
│  ☀️ Nivel 9 - Ah K'in  │
│  Último logro hace 2h   │
│  ─────────────────      │
│  ⚪ Sofía Martínez      │
│  ☀️ Nivel 8 - Chak     │
│  Activa hace 1 día      │
│  ─────────────────      │
│  🟢 Diego Ramírez       │
│  ☀️ Nivel 7 - Ox Te'   │
│  Subió nivel hace 3h    │
│                         │
│  [Cargar más...]        │
└─────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Todos los componentes React implementados con TypeScript
- [ ] Sistema de búsqueda con debouncing funcional
- [ ] Gestión de solicitudes (enviar, aceptar, rechazar) operativa
- [ ] Lista de amigos con filtros y ordenamiento
- [ ] Sistema de recomendaciones con algoritmo implementado
- [ ] Bloqueo de usuarios funcional
- [ ] Configuraciones de privacidad aplicadas correctamente
- [ ] Integración con WebSocket para notificaciones real-time
- [ ] Diseño responsive mobile-first completo (320px-2560px)
- [ ] Accesibilidad WCAG 2.1 AA completa

### Backend
- [ ] 10 API endpoints implementados y documentados (Swagger)
- [ ] Schema de base de datos creado con migraciones
- [ ] Rate limiting aplicado (friend requests, search)
- [ ] Algoritmo de recomendaciones optimizado (<200ms)
- [ ] Caching con Redis implementado (friends list, recommendations)
- [ ] WebSocket events configurados (friend:request, friend:accepted, etc.)
- [ ] Privacy controls validados en backend
- [ ] Soft delete implementado para amistades

### Testing
- [ ] Tests unitarios: Componentes React (>85% cobertura)
- [ ] Tests unitarios: Algoritmo de recomendaciones
- [ ] Tests de integración: API endpoints
- [ ] Tests E2E: Flujo completo de amistad (enviar → aceptar → interactuar)
- [ ] Tests de performance: <200ms en búsquedas y queries
- [ ] Tests de seguridad: Privacy controls y rate limiting
- [ ] Tests de WebSocket: Notificaciones en tiempo real
- [ ] Load testing: 1000+ usuarios concurrentes

### Documentación
- [ ] README de componentes con ejemplos
- [ ] API documentation (Swagger/OpenAPI)
- [ ] Documentación de algoritmo de recomendaciones
- [ ] Guía de configuración de privacidad
- [ ] Diagramas de flujo de datos
- [ ] Guía de troubleshooting

### QA
- [ ] Code review aprobado por Tech Lead
- [ ] Testing manual en: Chrome, Firefox, Safari, Edge
- [ ] Testing en dispositivos: iOS, Android, Desktop
- [ ] Validación de privacidad con usuarios reales
- [ ] Performance: Lighthouse score >90
- [ ] Sin bugs P0 o P1 en Jira

### Deploy
- [ ] Deploy a staging exitoso
- [ ] Validación en staging (smoke tests)
- [ ] Deploy a producción con feature flag
- [ ] Monitoreo configurado (Sentry, DataDog)
- [ ] Alertas configuradas (errores, latencia, rate limiting)
- [ ] Rollback plan documentado

---

## Dependencias

### Depende de (Bloqueantes)
- **EPIC-001**: Autenticación - Requiere sistema de usuarios y sesiones
- **EPIC-002**: Core API - Requiere infraestructura base de APIs
- **EPIC-004**: Achievements - Para mostrar logros de amigos en feed

### Bloquea a (Posteriores)
- **US-008-02**: Guilds/Teams System - Usa lista de amigos para invitaciones
- **US-008-03**: Missions System - Misiones sociales requieren amigos
- **US-008-04**: Notifications System - Notificaciones de eventos de amigos
- **US-008-05**: Activities Feed - Feed de actividades de amigos

### Relacionadas
- **WebSocket Infrastructure**: Requerido para notificaciones real-time
- **Redis Setup**: Necesario para caching y rate limiting
- **Email Service**: Para notificaciones por email

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Algoritmo de recomendaciones lento con muchos usuarios | Media | Alto | Implementar caché de 24h, pre-calcular recomendaciones con cron job nocturno |
| Spam de solicitudes de amistad | Alta | Medio | Rate limiting estricto (10/hora), sistema de reportes, auto-ban temporal |
| Performance de búsqueda con millones de usuarios | Media | Alto | Elasticsearch para búsqueda avanzada, indexes optimizados, paginación |
| Privacy leaks en búsquedas | Baja | Alto | Validar privacy settings en cada query, auditoría de seguridad, tests exhaustivos |
| WebSocket no escala con muchos usuarios | Media | Alto | Redis adapter para Socket.IO, horizontal scaling, fallback a polling |

---

## Estimación Detallada

### Desglose de Tareas (21 SP = 3-4 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseño de wireframes y flujos UX | 8h | UX Designer |
| Schema de base de datos + migraciones | 6h | Backend Dev |
| API endpoints (10 endpoints) | 16h | Backend Dev |
| Algoritmo de recomendaciones | 12h | Backend Dev |
| Rate limiting y seguridad | 6h | Backend Dev |
| Componentes React (7 componentes) | 20h | Frontend Dev |
| WebSocket integration (client) | 8h | Frontend Dev |
| Sistema de búsqueda con debouncing | 6h | Frontend Dev |
| Privacy controls UI | 6h | Frontend Dev |
| Responsive design + CSS | 10h | Frontend Dev |
| Caching con Redis | 8h | Backend Dev |
| Testing unitario + integración | 16h | QA + Devs |
| Testing E2E + manual | 10h | QA |
| Documentación técnica | 6h | Tech Lead |
| **TOTAL** | **138h** | **~3.5 días (equipo de 6)** |

---

## Progreso

### Estado Actual: ❌ PENDIENTE

**Frontend**: 0%
- [ ] Componentes no creados
- [ ] WebSocket client no configurado

**Backend**: 0%
- [ ] APIs no implementadas
- [ ] Schema no creado
- [ ] Recomendaciones no implementadas

**Testing**: 0%
- [ ] Sin tests

**Documentación**: 0%
- [ ] Sin documentación técnica

---

## Tags

#social #friends #epic008 #us-008-01 #friend-system #recommendations #search #privacy #websocket #real-time #pending #sprint15

---

## Referencias

- [Socket.IO Documentation](https://socket.io/docs/)
- [Friend Recommendation Algorithms](https://en.wikipedia.org/wiki/Recommendation_system)
- [GDPR Privacy Guidelines](https://gdpr.eu/)
- [Rate Limiting Best Practices](https://redis.io/docs/manual/patterns/rate-limiter/)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente - Sprint 15
