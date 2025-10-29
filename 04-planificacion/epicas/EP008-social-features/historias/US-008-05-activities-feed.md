# US-008-05: Activities and Feed

## Información Básica

- **ID**: US-008-05
- **Título**: Sistema de Feed de Actividades Sociales
- **Epic**: EPIC-008 - Social Features
- **Sprint**: Sprint 19
- **Estimación**: 13 Story Points
- **Complejidad**: Media
- **Prioridad**: Alta
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante de Gamilit
**Quiero** ver un feed agregado de las actividades de mis amigos, gremios y propias acciones, con capacidad de interactuar mediante likes y comentarios
**Para** mantenerme conectado con mi comunidad de aprendizaje, celebrar logros de compañeros y motivarme con el progreso colectivo

---

## Valor de Negocio

### Impacto en Engagement
- **Social Discovery**: Feed aumenta descubrimiento de features en +42%
- **Peer Motivation**: Ver logros de amigos incrementa engagement en +35%
- **Community Building**: Interacciones en feed mejoran retención D30 en +28%
- **Viral Content**: Actividades compartibles impulsan invitaciones en +25%

### Métricas de Éxito
- **Feed Engagement**: >25% usuarios interactúan con feed diariamente
- **Like Rate**: >15% actividades reciben ≥1 like
- **Comment Rate**: >8% actividades reciben ≥1 comentario
- **Share Rate**: >5% actividades son compartidas
- **Time on Feed**: Promedio 3-5 minutos por sesión
- **Return Rate**: >60% usuarios regresan al feed en 24h

---

## Criterios de Aceptación

### CA-01: Feed Principal de Actividades
**Dado** que un usuario accede al feed de actividades
**Cuando** visualiza la página principal del feed
**Entonces** debe ver:

**Contenido del Feed**:
- Actividades de los últimos 7 días (o últimas 100 actividades)
- Ordenamiento cronológico inverso (más recientes primero)
- Tipos de actividades mostradas:
  1. **Logros de amigos**: "Juan desbloqueó 'Triple Threat' (Raro)"
  2. **Subida de nivel**: "Ana subió a Nivel 9 - Ah K'in"
  3. **Completación de módulos**: "Carlos completó Módulo 5: Ecosistemas"
  4. **Desafíos de gremio**: "Guerreros K'in completaron desafío semanal"
  5. **Nuevos miembros en gremios**: "María se unió a Los Sabios"
  6. **Compras especiales**: "Diego compró Avatar Legendario 'Chaac'"
  7. **Streaks largos**: "Laura mantiene streak de 30 días"
  8. **Misiones especiales**: "Pedro completó Evento: Desafío Fin de Mes"
- Cada actividad incluye:
  - Avatar del usuario
  - Nombre del usuario
  - Descripción de la actividad
  - Timestamp relativo ("hace 2 horas", "ayer", "hace 3 días")
  - Icono representativo de la acción
  - Contador de likes
  - Contador de comentarios
  - Botón para like
  - Botón para comentar
  - Menú de opciones (reportar, ocultar)

**Performance**:
- Carga inicial: <300ms
- Scroll infinito para cargar más actividades (20 por lote)
- Lazy loading de imágenes y avatares
- Pull-to-refresh en mobile

### CA-02: Filtros y Personalización del Feed
**Dado** que un usuario quiere personalizar su feed
**Cuando** selecciona filtros
**Entonces** debe poder filtrar por:

**Filtros Disponibles**:
- **Todos** (default): Todas las actividades
- **Amigos**: Solo actividades de amigos
- **Gremios**: Solo actividades de mis gremios
- **Propias**: Solo mis propias actividades (historial personal)
- **Tipo de actividad**:
  - Logros
  - Niveles
  - Módulos completados
  - Gremios
  - Misiones
  - Compras

**Ordenamiento**:
- Recientes (default)
- Más populares (más likes)
- Más comentadas

**Configuración Guardada**:
- Preferencias de filtros guardadas en localStorage
- Aplicadas automáticamente en próxima visita

### CA-03: Sistema de Likes (Reacciones)
**Dado** que un usuario ve una actividad en el feed
**Cuando** hace click en el botón de like
**Entonces** debe:

**Comportamiento de Like**:
- Click en botón: Agregar like (corazón rojo lleno)
- Click de nuevo: Quitar like (corazón gris vacío)
- Actualización en tiempo real (WebSocket)
- Mostrar contador de likes actualizado
- Animación sutil al dar like (corazón late)
- Límite: 1 like por usuario por actividad

**Visualización de Likes**:
- Contador visible debajo de cada actividad
- Tooltip al hover: "Juan, Ana y 5 más"
- Modal al click en contador: Lista completa de usuarios que dieron like
- Avatar de usuarios más recientes (max 3) con "+X más"

**Notificaciones**:
- Usuario recibe notificación cuando alguien da like a su actividad
- Agrupadas si múltiples likes: "Juan y 4 más dieron like a tu logro"

### CA-04: Sistema de Comentarios
**Dado** que un usuario quiere comentar una actividad
**Cuando** hace click en "Comentar"
**Entonces** debe poder:

**Crear Comentarios**:
- Input de texto expandible (max 500 caracteres)
- Contador de caracteres
- Botón "Publicar" (habilitado solo con ≥1 carácter)
- Botón "Cancelar"
- Emoji picker integrado
- Mención de usuarios con @ (autocomplete)
- Preview del comentario antes de publicar

**Visualizar Comentarios**:
- Lista de comentarios debajo de actividad
- Ordenamiento: Más antiguos primero (conversación)
- Cada comentario muestra:
  - Avatar del autor
  - Nombre del autor
  - Texto del comentario
  - Timestamp relativo
  - Botón de like en comentario (opcional)
  - Botón "Eliminar" (solo para autor o admin)
- Colapsar comentarios si >3 (botón "Ver X comentarios más")
- Actualización en tiempo real de nuevos comentarios (WebSocket)

**Moderación de Comentarios**:
- Reportar comentario inapropiado
- Eliminar propio comentario en cualquier momento
- Owner de la actividad puede eliminar cualquier comentario
- Filtro de palabras ofensivas (profanity filter)

**Notificaciones**:
- Usuario recibe notificación cuando alguien comenta su actividad
- Usuario recibe notificación cuando es mencionado en comentario

### CA-05: Generación Automática de Actividades
**Dado** que un usuario realiza acciones en la plataforma
**Cuando** el sistema detecta eventos relevantes
**Entonces** debe crear actividades automáticamente:

**Triggers de Actividades**:

**Achievements**:
```typescript
// Al desbloquear logro
if (achievement.rarity in ['rare', 'epic', 'legendary']) {
  createActivity({
    userId,
    type: 'achievement:unlocked',
    description: `${user.name} desbloqueó "${achievement.name}" (${achievement.rarity})`,
    data: { achievementId, rarity, icon },
    visibility: user.settings.activityVisibility // 'public', 'friends', 'private'
  });
}
```

**Level Up**:
```typescript
// Al subir de nivel K'in
if (newLevel > oldLevel && newLevel >= 5) {
  createActivity({
    userId,
    type: 'level_up',
    description: `${user.name} subió a Nivel ${newLevel} - ${kinRankName}`,
    data: { oldLevel, newLevel, kinRank },
    visibility: 'public'
  });
}
```

**Guild Challenges**:
```typescript
// Al completar desafío de gremio
createActivity({
  userId: guild.ownerId,
  type: 'guild:challenge:complete',
  description: `${guild.name} completaron desafío "${challenge.title}"`,
  data: { guildId, challengeId, membersContributed },
  visibility: 'public'
});
```

**Special Events**:
```typescript
// Streaks largos (7, 14, 30, 100 días)
if (streak in [7, 14, 30, 100]) {
  createActivity({
    userId,
    type: 'streak:milestone',
    description: `${user.name} mantiene streak de ${streak} días 🔥`,
    data: { streak },
    visibility: 'friends'
  });
}
```

### CA-06: Configuración de Privacidad de Actividades
**Dado** que un usuario configura privacidad
**Cuando** accede a Settings > Privacy > Activity Feed
**Entonces** debe poder configurar:

**Opciones de Visibilidad**:
- **Pública**: Todos los usuarios pueden ver mis actividades
- **Solo Amigos** (default): Solo amigos ven mis actividades
- **Privada**: Nadie ve mis actividades (no se generan)

**Por Tipo de Actividad**:
- [ ] Mostrar logros: Sí/No
- [ ] Mostrar subidas de nivel: Sí/No
- [ ] Mostrar actividades de gremio: Sí/No
- [ ] Mostrar compras en tienda: Sí/No (default: No)
- [ ] Mostrar misiones completadas: Sí/No

**Aplicación**:
- Actividades existentes respetan nueva configuración
- Actividades privadas solo visibles para el usuario mismo

### CA-07: Compartir Actividades (Social Sharing)
**Dado** que un usuario quiere compartir una actividad
**Cuando** hace click en botón "Compartir"
**Entonces** debe poder:

**Opciones de Compartir**:
- **Copiar enlace**: URL única de la actividad
- **Compartir en feed**: Re-publicar en propio feed
- **Compartir con amigo**: Enviar como mensaje privado (futuro)
- **Compartir fuera de plataforma** (futuro):
  - Twitter
  - Facebook
  - WhatsApp

**Formato de Enlace Compartido**:
```
https://gamilit.com/activity/{activityId}
```

**Visualización**:
- Actividad compartida muestra badge "Compartida por {nombre}"
- Contador de veces compartida

### CA-08: Moderación y Reportes
**Dado** que un usuario ve contenido inapropiado
**Cuando** reporta una actividad o comentario
**Entonces** debe:

**Flujo de Reporte**:
- Botón "Reportar" en menú de opciones (...)
- Modal con razones:
  - Spam
  - Contenido ofensivo/inapropiado
  - Acoso o bullying
  - Información falsa
  - Otro (texto libre)
- Confirmación de reporte enviado
- Actividad oculta del feed del reportador
- Notificación a equipo de moderación

**Acciones de Moderación** (Admin only):
- Eliminar actividad reportada
- Advertir/suspender usuario
- Historial de reportes por usuario

### CA-09: Caché y Performance
**Dado** que el feed debe ser rápido con muchas actividades
**Cuando** el sistema carga el feed
**Entonces** debe:

**Estrategia de Caché**:
- Cache en Redis de feed pre-renderizado (5 min TTL)
- Paginación: 20 actividades por página
- Lazy loading de imágenes (IntersectionObserver)
- Debouncing de scroll para evitar múltiples requests
- Pre-fetch de página siguiente al llegar a 80% de scroll

**Optimizaciones de Queries**:
```sql
-- Query optimizada con índices
SELECT
  a.id, a.type, a.description, a.data, a.created_at,
  u.id as user_id, u.username, u.avatar,
  COUNT(DISTINCT l.id) as likes_count,
  COUNT(DISTINCT c.id) as comments_count,
  EXISTS(SELECT 1 FROM activity_likes WHERE activity_id = a.id AND user_id = $1) as user_liked
FROM activities a
JOIN users u ON a.user_id = u.id
LEFT JOIN activity_likes l ON a.id = l.activity_id
LEFT JOIN activity_comments c ON a.id = c.activity_id
WHERE
  a.user_id IN (SELECT friend_id FROM friends WHERE user_id = $1 AND status = 'accepted')
  OR a.user_id = $1
  OR a.visibility = 'public'
GROUP BY a.id, u.id
ORDER BY a.created_at DESC
LIMIT 20 OFFSET $2
```

**Indexes**:
```sql
CREATE INDEX idx_activities_user_created ON activities(user_id, created_at DESC);
CREATE INDEX idx_activities_created ON activities(created_at DESC);
CREATE INDEX idx_activities_visibility ON activities(visibility);
CREATE INDEX idx_activity_likes_activity ON activity_likes(activity_id);
CREATE INDEX idx_activity_comments_activity ON activity_comments(activity_id);
```

### CA-10: Analytics de Feed
**Dado** que se trackea engagement del feed
**Cuando** usuarios interactúan
**Entonces** debe recolectar métricas:

**Eventos Trackeados**:
- `feed:viewed` - Usuario accede al feed
- `feed:scrolled` - Usuario hace scroll (profundidad)
- `activity:liked` - Usuario da like
- `activity:unliked` - Usuario quita like
- `activity:commented` - Usuario comenta
- `activity:shared` - Usuario comparte
- `activity:reported` - Usuario reporta
- `activity:clicked` - Usuario hace click en actividad

**Métricas Calculadas**:
- Engagement rate por tipo de actividad
- Actividades más populares (más likes/comentarios)
- Usuarios más activos en feed
- Tiempo promedio en feed
- Tasa de scroll completo

---

## Notas Técnicas

### Frontend Components

```typescript
// components/social/activities/ActivityFeed.tsx
interface ActivityFeedProps {
  filter?: 'all' | 'friends' | 'guilds' | 'own';
  sortBy?: 'recent' | 'popular' | 'commented';
}

// components/social/activities/ActivityCard.tsx
interface ActivityCardProps {
  activity: Activity;
  currentUserId: string;
  onLike: (activityId: string) => void;
  onComment: (activityId: string, comment: string) => void;
  onShare: (activityId: string) => void;
}

// components/social/activities/CommentList.tsx
interface CommentListProps {
  activityId: string;
  comments: Comment[];
  onAddComment: (text: string) => void;
  onDeleteComment: (commentId: string) => void;
}
```

### Backend API Endpoints (5 endpoints)

```typescript
// Activity Feed
GET    /api/activities/feed             // Get activity feed (paginated)
POST   /api/activities/:id/like         // Like activity
DELETE /api/activities/:id/like         // Unlike activity
POST   /api/activities/:id/comment      // Add comment
DELETE /api/activities/:id/comment/:commentId // Delete comment
POST   /api/activities/:id/share        // Share activity
POST   /api/activities/:id/report       // Report activity
```

### Database Schema

```sql
-- Activities table
CREATE TABLE activities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  type VARCHAR(50) NOT NULL, -- 'achievement:unlocked', 'level_up', 'guild:challenge', etc.
  description TEXT NOT NULL,
  data JSONB, -- Additional context
  visibility VARCHAR(20) DEFAULT 'friends' CHECK (visibility IN ('public', 'friends', 'private')),
  likes_count INTEGER DEFAULT 0,
  comments_count INTEGER DEFAULT 0,
  shares_count INTEGER DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Activity likes
CREATE TABLE activity_likes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  activity_id UUID NOT NULL REFERENCES activities(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  UNIQUE(activity_id, user_id)
);

-- Activity comments
CREATE TABLE activity_comments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  activity_id UUID NOT NULL REFERENCES activities(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  content TEXT NOT NULL CHECK (LENGTH(content) <= 500),
  parent_comment_id UUID REFERENCES activity_comments(id), -- For nested comments (future)
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_activities_user_created ON activities(user_id, created_at DESC);
CREATE INDEX idx_activities_created ON activities(created_at DESC);
CREATE INDEX idx_activities_type ON activities(type);
CREATE INDEX idx_activity_likes_activity ON activity_likes(activity_id);
CREATE INDEX idx_activity_likes_user ON activity_likes(user_id);
CREATE INDEX idx_activity_comments_activity ON activity_comments(activity_id, created_at ASC);
```

---

## Wireframe Mobile - Activity Feed

```
┌─────────────────────────┐
│ Feed de Actividades     │
├─────────────────────────┤
│ [Todos] [Amigos] [+]    │
│                         │
│ ┌─────────────────────┐ │
│ │ 👤 Juan Pérez       │ │
│ │ Hace 15 minutos     │ │
│ │                     │ │
│ │ 🏆 Desbloqueó       │ │
│ │ "Triple Threat"     │ │
│ │ [RARO]              │ │
│ │                     │ │
│ │ ❤️ 12  💬 3          │ │
│ │ [Me gusta] [Comentar]│ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 👤 Ana García       │ │
│ │ Hace 1 hora         │ │
│ │                     │ │
│ │ ☀️ Subió a Nivel 9  │ │
│ │ Ah K'in             │ │
│ │                     │ │
│ │ ❤️ 8   💬 1          │ │
│ │ [Me gusta] [Comentar]│ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 🛡️ Guerreros K'in   │ │
│ │ Hace 2 horas        │ │
│ │                     │ │
│ │ 🎯 Completaron      │ │
│ │ "Meta Semanal"      │ │
│ │ 42 miembros contrib.│ │
│ │                     │ │
│ │ ❤️ 25  💬 7          │ │
│ │ [Me gusta] [Comentar]│ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 👤 Carlos Ruiz      │ │
│ │ Hace 3 horas        │ │
│ │                     │ │
│ │ 📚 Completó Módulo 5│ │
│ │ "Ecosistemas"       │ │
│ │                     │ │
│ │ ❤️ 5   💬 2          │ │
│ │ [❤️ Te gusta] [Comentar]│
│ └─────────────────────┘ │
│                         │
│  [Cargar más...]        │
└─────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Feed principal con scroll infinito implementado
- [ ] Sistema de likes con animaciones
- [ ] Sistema de comentarios con menciones
- [ ] Filtros y ordenamiento funcionales
- [ ] Generación automática de actividades
- [ ] Configuración de privacidad aplicada
- [ ] Social sharing (copiar enlace, re-publicar)
- [ ] Sistema de reportes
- [ ] Responsive design mobile-first

### Backend
- [ ] 5 API endpoints implementados
- [ ] Schema de base de datos (3 tablas) creado
- [ ] Queries optimizadas con índices
- [ ] Caché con Redis (5 min TTL)
- [ ] Validación de privacidad en queries
- [ ] WebSocket events para likes/comentarios en tiempo real

### Testing
- [ ] Tests unitarios: >85% cobertura
- [ ] Tests E2E: Ver feed → dar like → comentar
- [ ] Tests de performance: <300ms carga inicial
- [ ] Tests de privacidad: Validar filtros de visibilidad
- [ ] Load testing: 1000+ usuarios activos en feed

### Documentación
- [ ] API docs (Swagger)
- [ ] Guía de configuración de privacidad
- [ ] Documentación de tipos de actividades

---

## Dependencias

### Depende de
- **US-008-01**: Friends - Actividades de amigos
- **US-008-02**: Guilds - Actividades de gremios
- **US-008-03**: Missions - Actividades de misiones
- **US-008-04**: Notifications - Notificaciones de likes/comentarios
- **EPIC-004**: Achievements - Actividades de logros

---

## Riesgos

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Performance lento con muchas actividades | Alta | Medio | Paginación, caché Redis, índices optimizados |
| Spam de likes/comentarios | Media | Bajo | Rate limiting, moderación, sistema de reportes |
| Privacidad leaks en queries | Baja | Alto | Validación estricta de visibilidad, tests exhaustivos |
| Contenido inapropiado | Media | Medio | Profanity filter, sistema de reportes, moderación activa |

---

## Estimación: 13 SP = 2 días (equipo de 6)

---

## Tags

#activity-feed #social-feed #likes #comments #engagement #epic008 #sprint19 #pending

---

**Creado**: 2025-10-28
**Estado**: Pendiente - Sprint 19
