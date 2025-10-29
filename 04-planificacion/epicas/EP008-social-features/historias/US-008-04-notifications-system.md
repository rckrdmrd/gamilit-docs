# US-008-04: Notifications System

## Información Básica

- **ID**: US-008-04
- **Título**: Sistema de Notificaciones en Tiempo Real con WebSocket
- **Epic**: EPIC-008 - Social Features
- **Sprint**: Sprint 18
- **Estimación**: 19 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante de Gamilit
**Quiero** recibir notificaciones en tiempo real sobre achievements, amigos, gremios, misiones y eventos importantes
**Para** estar siempre informado de actividades relevantes, responder rápidamente a interacciones sociales y no perderme contenido importante

---

## Valor de Negocio

### Impacto en Engagement
- **Re-engagement**: Notificaciones aumentan retorno a plataforma en +60%
- **Interaction Rate**: +45% tasa de respuesta a solicitudes sociales con notificaciones real-time
- **Session Initiation**: 38% de sesiones iniciadas por notificación
- **FOMO Effect**: Notificaciones de actividad de amigos impulsan engagement en +52%

### Métricas de Éxito
- **WebSocket Latency**: <500ms entrega de notificaciones
- **Delivery Rate**: >99% notificaciones entregadas exitosamente
- **Click-Through Rate**: >40% usuarios hacen click en notificaciones
- **WebSocket Uptime**: >99.9% disponibilidad de servicio
- **Connection Stability**: <2% tasa de desconexión involuntaria
- **User Satisfaction**: >4.3/5 rating en sistema de notificaciones

---

## Criterios de Aceptación

### CA-01: Infraestructura WebSocket con Socket.IO
**Dado** que se requiere comunicación en tiempo real
**Cuando** un usuario se conecta a la plataforma
**Entonces** debe establecerse conexión WebSocket:

**Configuración del Servidor**:
- Socket.IO server en puerto 3001 (separado de API REST)
- Autenticación vía JWT token
- Rooms por usuario: `user:${userId}`
- Reconnection automática con backoff exponencial
- Heartbeat cada 25 segundos para mantener conexión activa
- Redis adapter para horizontal scaling (múltiples servidores)
- Compression habilitada para reducir bandwidth
- CORS configurado correctamente

**Cliente (Frontend)**:
```typescript
const socket = io('wss://notifications.gamilit.com', {
  auth: { token: authToken },
  reconnection: true,
  reconnectionDelay: 1000,
  reconnectionDelayMax: 5000,
  reconnectionAttempts: 5
});
```

### CA-02: Tipos de Notificaciones Soportadas
**Dado** que ocurren eventos en la plataforma
**Cuando** el sistema detecta actividad relevante
**Entonces** debe generar notificaciones para estos tipos:

**1. Achievements (Logros)**:
- `achievement:unlocked` - Nuevo logro desbloqueado
- `achievement:milestone` - Hito de logros alcanzado (ej: 50 glyphs)
- **Payload**: `{ achievementId, name, rarity, rewards }`

**2. Friends (Amigos)**:
- `friend:request` - Nueva solicitud de amistad
- `friend:accepted` - Solicitud aceptada
- `friend:online` - Amigo se conectó
- `friend:activity` - Amigo completó algo importante
- **Payload**: `{ friendId, friendName, avatar, action }`

**3. Guilds (Gremios)**:
- `guild:invitation` - Invitación a gremio
- `guild:accepted` - Aceptado en gremio
- `guild:challenge:new` - Nuevo desafío de gremio
- `guild:challenge:complete` - Desafío completado
- `guild:leaderboard` - Gremio subió en ranking
- `guild:member:joined` - Nuevo miembro se unió
- **Payload**: `{ guildId, guildName, icon, message, data }`

**4. Missions (Misiones)**:
- `mission:completed` - Misión completada (auto-detectada)
- `mission:renewed` - Nuevas misiones disponibles
- `mission:expiring` - Misión expira pronto (24h)
- `mission:streak:milestone` - Hito de streak alcanzado
- **Payload**: `{ missionId, type, progress, rewards }`

**5. System (Sistema)**:
- `system:announcement` - Anuncio importante de plataforma
- `system:maintenance` - Mantenimiento programado
- `system:event:new` - Nuevo evento especial
- **Payload**: `{ title, message, priority, actionUrl }`

**6. Gamification**:
- `xp:level_up` - Subió de nivel K'in
- `cacao:milestone` - Alcanzó hito de Cacao (ej: 10,000)
- **Payload**: `{ oldLevel, newLevel, rewards }`

### CA-03: Centro de Notificaciones (Notification Center)
**Dado** que un usuario accede al centro de notificaciones
**Cuando** hace click en el icono de campana
**Entonces** debe ver:

**UI del Centro**:
- Lista de notificaciones (últimas 50)
- Ordenamiento cronológico (más recientes primero)
- Badge con contador de no leídas (número rojo)
- Indicador visual de leído/no leído
- Filtros por tipo: Todas, Amigos, Gremios, Misiones, Logros
- Botón "Marcar todas como leídas"
- Botón "Borrar todas" (solo notificaciones leídas)
- Acción directa al hacer click (navegar a perfil, gremio, misión, etc.)
- Scroll infinito para cargar más notificaciones
- Timestamps relativos ("hace 2 minutos", "hace 1 hora", "hace 3 días")

**Persistencia**:
- Notificaciones guardadas en base de datos (tabla `notifications`)
- Accesibles incluso si usuario estaba offline
- Retención de 30 días (auto-eliminadas después)

### CA-04: Notificaciones Toast (In-app)
**Dado** que un usuario está activo en la plataforma
**Cuando** llega una notificación en tiempo real
**Entonces** debe mostrarse toast notification:

**Características del Toast**:
- Aparece en esquina superior derecha (desktop) o superior centro (mobile)
- Duración: 5 segundos (auto-dismiss)
- Tipos visuales:
  - **Info** (azul): Notificaciones generales
  - **Success** (verde): Logros, completaciones
  - **Warning** (amarillo): Expiraciones, advertencias
  - **Error** (rojo): Errores críticos
- Incluye:
  - Icono del tipo de notificación
  - Avatar del usuario (si aplica)
  - Título conciso
  - Mensaje breve (max 80 caracteres)
  - Botón de acción (opcional): "Ver", "Aceptar", "Ir a..."
  - Botón de cerrar (X)
- Sonido opcional (activable/desactivable en settings)
- Máximo 3 toasts simultáneos (stack)
- Animación de entrada/salida suave

### CA-05: Preferencias de Notificaciones
**Dado** que un usuario configura preferencias
**Cuando** accede a Settings > Notifications
**Entonces** debe poder configurar:

**Configuraciones Disponibles**:

**In-App (WebSocket)**:
- [ ] Notificaciones en tiempo real habilitadas (ON/OFF)
- [ ] Mostrar toasts (ON/OFF)
- [ ] Sonido de notificaciones (ON/OFF)
- [ ] Vibración en móviles (ON/OFF)

**Por Tipo**:
- [ ] Achievements: Todos, Solo raros/épicos, Ninguno
- [ ] Amigos: Todos, Solo solicitudes, Ninguno
- [ ] Gremios: Todos, Solo desafíos, Ninguno
- [ ] Misiones: Todos, Solo completadas, Ninguno
- [ ] Sistema: Todos, Solo importantes, Ninguno

**Email Notifications** (futuro):
- [ ] Resumen diario de notificaciones
- [ ] Notificaciones importantes inmediatas
- [ ] Desactivar todos los emails

**Push Notifications** (futuro - infraestructura solo):
- [ ] Placeholder para configuración de push (iOS/Android)
- Backend preparado para enviar push notifications
- No implementado en cliente móvil (v1)

**Aplicación**:
- Cambios aplicados inmediatamente
- Validados en backend antes de guardar
- Respetados en todos los canales

### CA-06: Sistema de Prioridades
**Dado** que existen múltiples notificaciones
**Cuando** el sistema decide orden de entrega
**Entonces** debe priorizar según:

**Niveles de Prioridad**:
1. **Crítico (P0)**: Sistema en mantenimiento, errores de seguridad
2. **Alto (P1)**: Solicitudes de amistad, invitaciones de gremio, eventos especiales
3. **Medio (P2)**: Logros raros/épicos, desafíos de gremio, misiones completadas
4. **Bajo (P3)**: Logros comunes, actividades de amigos, misiones disponibles

**Comportamiento**:
- Notificaciones P0/P1: Envío inmediato, toast prominente, sonido
- Notificaciones P2: Envío inmediato, toast normal
- Notificaciones P3: Batch cada 5 minutos, toast discreto
- Notificaciones agrupadas si >10 del mismo tipo en 1 minuto (ej: "5 amigos se conectaron")

### CA-07: Rate Limiting y Anti-Spam
**Dado** que se previene spam de notificaciones
**Cuando** el sistema genera notificaciones
**Entonces** debe aplicar límites:

**Límites Globales**:
- Máximo 50 notificaciones/usuario/hora
- Máximo 200 notificaciones/usuario/día
- Deduplicación: No enviar 2x la misma notificación en 5 minutos
- Agrupación: Consolidar notificaciones similares (ej: "Ana y 4 más te agregaron")

**Límites por Tipo**:
- Friends: Max 10 solicitudes/hora (prevenir spam)
- Guilds: Max 20 notificaciones/gremio/hora
- System: Sin límite (alta prioridad)

**Comportamiento al Exceder**:
- Notificaciones adicionales en cola (procesadas cuando limite se resetea)
- Log de notificaciones suprimidas para análisis
- Alert a admins si usuario excede límites consistentemente (posible bot)

### CA-08: Persistencia y Sincronización
**Dado** que un usuario puede estar offline
**Cuando** se reconecta a la plataforma
**Entonces** debe:

**Sincronización al Reconectar**:
- Cargar notificaciones no leídas desde última conexión (max 50)
- Actualizar contador de badge
- Mostrar notificaciones importantes como toasts
- Marcar notificaciones antiguas como vistas automáticamente después de 7 días

**Offline Handling**:
- Cliente guarda notificaciones en localStorage mientras está offline
- Al reconectar, sincroniza con servidor
- Notificaciones guardadas en servidor hasta 30 días

### CA-09: Analytics y Monitoring
**Dado** que se monitorea el sistema de notificaciones
**Cuando** se recolectan métricas
**Entonces** debe trackear:

**Métricas de Performance**:
- Latencia de entrega (P50, P95, P99)
- Tasa de entrega exitosa (%)
- Número de conexiones WebSocket activas
- Tasa de desconexión/reconexión
- Throughput (notificaciones/segundo)

**Métricas de Engagement**:
- Click-through rate por tipo de notificación
- Notificaciones leídas vs no leídas
- Tasa de opt-out por tipo
- Tiempo hasta primera acción (desde notificación)

**Alertas**:
- Latencia >1s por más de 5 minutos
- Tasa de error >1%
- WebSocket server caído
- Redis adapter desconectado

### CA-10: Seguridad y Privacidad
**Dado** que se manejan notificaciones sensibles
**Cuando** el sistema procesa y entrega notificaciones
**Entonces** debe:

**Seguridad**:
- Autenticación JWT obligatoria para WebSocket
- Validación de permisos antes de enviar notificación
- Encriptación TLS/SSL en tránsito
- Sanitización de contenido (prevenir XSS)
- Rate limiting estricto contra abuse

**Privacidad**:
- Usuarios solo reciben sus propias notificaciones
- Respeto de preferencias de privacidad (ej: no notificar si perfil es privado)
- No compartir datos de notificaciones con terceros
- Compliance con GDPR (right to delete, data portability)
- Logs de notificaciones anonimizados para analytics

---

## Notas Técnicas

### WebSocket Server Setup

```typescript
// server/websocket/notificationServer.ts
import { Server } from 'socket.io';
import { createAdapter } from '@socket.io/redis-adapter';
import Redis from 'ioredis';

const io = new Server(3001, {
  cors: { origin: process.env.FRONTEND_URL },
  transports: ['websocket', 'polling'],
  pingTimeout: 60000,
  pingInterval: 25000
});

// Redis adapter for horizontal scaling
const pubClient = new Redis(process.env.REDIS_URL);
const subClient = pubClient.duplicate();
io.adapter(createAdapter(pubClient, subClient));

// Authentication middleware
io.use(async (socket, next) => {
  const token = socket.handshake.auth.token;
  try {
    const user = await verifyJWT(token);
    socket.userId = user.id;
    socket.join(`user:${user.id}`);
    next();
  } catch (error) {
    next(new Error('Authentication failed'));
  }
});

// Connection handler
io.on('connection', (socket) => {
  console.log(`User ${socket.userId} connected`);

  socket.on('disconnect', () => {
    console.log(`User ${socket.userId} disconnected`);
  });
});

// Emit notification to user
export function emitNotification(userId: string, notification: Notification) {
  io.to(`user:${userId}`).emit(notification.type, notification.data);
}
```

### Frontend WebSocket Client

```typescript
// hooks/useNotifications.ts
import { useEffect, useState } from 'react';
import { io, Socket } from 'socket.io-client';
import { useAuth } from './useAuth';

export function useNotifications() {
  const { token, user } = useAuth();
  const [socket, setSocket] = useState<Socket | null>(null);
  const [notifications, setNotifications] = useState<Notification[]>([]);
  const [unreadCount, setUnreadCount] = useState(0);

  useEffect(() => {
    if (!token) return;

    const socketInstance = io('wss://notifications.gamilit.com', {
      auth: { token },
      reconnection: true,
      reconnectionAttempts: 5,
      reconnectionDelay: 1000
    });

    // Listen to all notification types
    const notificationTypes = [
      'achievement:unlocked',
      'friend:request',
      'friend:accepted',
      'guild:challenge:new',
      'mission:completed',
      // ... more types
    ];

    notificationTypes.forEach(type => {
      socketInstance.on(type, (data) => {
        const notification = { type, data, timestamp: Date.now(), read: false };
        setNotifications(prev => [notification, ...prev]);
        setUnreadCount(prev => prev + 1);
        showToast(notification);
      });
    });

    setSocket(socketInstance);

    return () => {
      socketInstance.disconnect();
    };
  }, [token]);

  const markAsRead = async (notificationId: string) => {
    await api.put(`/notifications/${notificationId}/read`);
    setNotifications(prev =>
      prev.map(n => n.id === notificationId ? { ...n, read: true } : n)
    );
    setUnreadCount(prev => Math.max(0, prev - 1));
  };

  return { socket, notifications, unreadCount, markAsRead };
}
```

### API Endpoints (6 endpoints)

```typescript
// Notification Management
GET    /api/notifications                // Get user's notifications (paginated)
GET    /api/notifications/unread/count   // Get unread count
PUT    /api/notifications/:id/read       // Mark notification as read
PUT    /api/notifications/read-all       // Mark all as read
DELETE /api/notifications/:id            // Delete notification
GET    /api/notifications/preferences    // Get notification preferences
PUT    /api/notifications/preferences    // Update preferences
```

### Database Schema

```sql
-- Notifications table
CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  type VARCHAR(50) NOT NULL,
  priority VARCHAR(10) CHECK (priority IN ('critical', 'high', 'medium', 'low')) DEFAULT 'medium',
  title VARCHAR(100) NOT NULL,
  message TEXT,
  data JSONB,
  action_url VARCHAR(255),
  read BOOLEAN DEFAULT false,
  read_at TIMESTAMP,
  expires_at TIMESTAMP DEFAULT (NOW() + INTERVAL '30 days'),
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Notification preferences
CREATE TABLE notification_preferences (
  user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  in_app_enabled BOOLEAN DEFAULT true,
  toast_enabled BOOLEAN DEFAULT true,
  sound_enabled BOOLEAN DEFAULT true,
  vibration_enabled BOOLEAN DEFAULT true,
  email_enabled BOOLEAN DEFAULT false,
  push_enabled BOOLEAN DEFAULT false,
  preferences_by_type JSONB DEFAULT '{}', -- {achievements: 'all', friends: 'requests_only'}
  updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_notifications_user_unread ON notifications(user_id, read) WHERE read = false;
CREATE INDEX idx_notifications_created ON notifications(created_at DESC);
CREATE INDEX idx_notifications_type ON notifications(type);
CREATE INDEX idx_notifications_expires ON notifications(expires_at) WHERE expires_at < NOW();
```

---

## Wireframe Mobile - Notification Center

```
┌─────────────────────────┐
│ [←] Notificaciones  [⚙️] │
├─────────────────────────┤
│ No leídas (12) [Marcar] │
│                         │
│ [Todas] [Amigos] [+]    │
│                         │
│ ● 🏆 ¡Nuevo logro!      │
│   Desbloqueaste "Triple │
│   Threat" - Raro        │
│   Hace 2 minutos        │
│   ─────────────────     │
│                         │
│ ● 👤 Solicitud amistad  │
│   Ana García te envió   │
│   solicitud de amistad  │
│   Hace 15 minutos       │
│   [Aceptar] [Rechazar]  │
│   ─────────────────     │
│                         │
│ ● 🎯 Misión completada  │
│   Completaste "Gana 50  │
│   XP" ¡Reclama +75 XP!  │
│   Hace 1 hora           │
│   [Reclamar]            │
│   ─────────────────     │
│                         │
│ ○ 🛡️ Desafío gremio    │
│   Nuevo desafío: Meta   │
│   Semanal de 10,000 XP  │
│   Hace 2 horas          │
│   ─────────────────     │
│                         │
│ ○ 👤 Amigo conectado    │
│   Juan Pérez está en    │
│   línea                 │
│   Hace 3 horas          │
│   ─────────────────     │
│                         │
│ ○ 🏆 Nuevo nivel        │
│   ¡Subiste a Nivel 8!   │
│   Chak - Estudiante     │
│   Hace 5 horas          │
│   ─────────────────     │
│                         │
│  [Cargar más...]        │
└─────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] WebSocket server (Socket.IO) implementado en puerto 3001
- [ ] Redis adapter configurado para horizontal scaling
- [ ] Cliente WebSocket integrado en frontend (React hook)
- [ ] Centro de notificaciones (UI component) completo
- [ ] Toast notifications con animaciones
- [ ] Preferencias de notificaciones (Settings page)
- [ ] 6 tipos de notificaciones implementados
- [ ] Sistema de prioridades funcional
- [ ] Rate limiting aplicado

### Backend
- [ ] 6 API endpoints REST implementados
- [ ] Schema de base de datos (2 tablas) creado
- [ ] Validación de permisos antes de enviar notificación
- [ ] Persistencia de notificaciones en PostgreSQL
- [ ] Cron job para limpiar notificaciones expiradas (>30 días)
- [ ] Monitoring y alertas configurados (Sentry, DataDog)

### Testing
- [ ] Tests unitarios: WebSocket server
- [ ] Tests de integración: Envío y recepción de notificaciones
- [ ] Tests E2E: Usuario recibe notificación → hace click → navega a destino
- [ ] Load testing: 1000+ conexiones WebSocket concurrentes
- [ ] Tests de reconnection (simular caída de conexión)
- [ ] Tests de latency (<500ms)

### Documentación
- [ ] API docs (REST endpoints)
- [ ] WebSocket events documentation
- [ ] Guía de integración de notificaciones
- [ ] Troubleshooting guide

---

## Dependencias

### Depende de
- **US-008-01**: Friends - Notificaciones de amigos
- **US-008-02**: Guilds - Notificaciones de gremios
- **US-008-03**: Missions - Notificaciones de misiones
- **EPIC-004**: Achievements - Notificaciones de logros

### Bloquea a
- **US-008-05**: Activity Feed - Notificaciones de actividades

---

## Riesgos

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| WebSocket no escala con miles de usuarios | Media | Alto | Redis adapter, horizontal scaling, fallback a long polling |
| Alta latencia en notificaciones | Baja | Alto | Monitoring estricto, Redis en mismo datacenter, CDN |
| Desconexiones frecuentes | Media | Medio | Reconnection automática con backoff exponencial |
| Spam de notificaciones degrada UX | Alta | Medio | Rate limiting, agrupación, sistema de prioridades |
| Redis adapter failure | Baja | Alto | Fallback a single-server mode, monitoring, auto-restart |

---

## Estimación: 19 SP = 3 días (equipo de 6)

---

## Tags

#notifications #websocket #socket-io #real-time #redis #push #toast #epic008 #sprint18 #pending

---

**Creado**: 2025-10-28
**Estado**: Pendiente - Sprint 18
