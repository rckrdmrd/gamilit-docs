# Índice de Historias de Usuario - EPIC-008: Social Features

## Visión General

**EPIC-008** implementa las características sociales y de colaboración de Gamilit, transformando la plataforma en un ecosistema de gamificación social que potencia el engagement y la retención de usuarios.

- **Total Historias**: 5 user stories
- **Story Points Totales**: 95 SP
- **Sistemas Implementados**: Friends, Guilds/Teams, Missions, Notifications, Activity Feeds
- **Estado General**: 0% - No iniciado
- **Sprint Asignado**: Sprints 15-19
- **Período**: Semanas 29-33 (5 semanas)
- **Presupuesto**: $10,450 USD

---

## 📊 Resumen Ejecutivo

### Objetivos Clave
1. **Sistema de Amigos**: Conexiones sociales, búsqueda, recomendaciones y actividades compartidas
2. **Sistema de Gremios**: Equipos colaborativos con desafíos grupales y leaderboards
3. **Sistema de Misiones**: Objetivos diarios, semanales y especiales con renovación automática
4. **Sistema de Notificaciones**: Alertas en tiempo real vía WebSocket para todas las interacciones sociales
5. **Sistema de Actividades**: Feed social con acciones de amigos, logros y actividades de gremios

### Tecnologías Clave
- **WebSocket**: Socket.IO para comunicación en tiempo real
- **Cron Jobs**: node-cron para renovación automática de misiones
- **Redis**: Caché y gestión de sesiones WebSocket (opcional pero recomendado)
- **PostgreSQL**: Schema social con 7 nuevas tablas
- **React**: 30+ componentes sociales disponibles

### KPIs Objetivo
| KPI | Target | Medición |
|-----|--------|----------|
| Conexiones de Amigos | >40% usuarios activos | Usuarios con ≥1 amigo |
| Participación en Gremios | >30% usuarios activos | Usuarios en ≥1 gremio |
| Tasa de Completación de Misiones Diarias | >60% | Misiones completadas vs disponibles |
| Engagement con Activity Feed | >25% usuarios | Interacciones con el feed |
| Latencia de Notificaciones Real-time | <500ms | Tiempo de entrega WebSocket |
| Tasa de Aceptación de Solicitudes de Amistad | >70% | Aceptadas vs enviadas |

---

## 📚 Módulo de Historias de Usuario

### Sprint 15: Sistema de Amigos (21 SP) ❌ Pendiente

**Objetivo**: Implementar sistema completo de gestión de amigos con búsqueda, solicitudes y recomendaciones.

**Duración**: 1 semana | **Estado**: ❌ No Iniciado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-008-01](#us-008-01) | Friends System | 21 SP | Alta | ❌ Pendiente |

**Entregables**:
- 10 API endpoints (friend requests, search, management)
- Componentes de lista de amigos, búsqueda y solicitudes
- Sistema de recomendaciones de amigos
- Feeds de actividades de amigos

**Tecnologías**: PostgreSQL (friends table), React, REST APIs

**Dependencias**: EPIC-001 (Auth), EPIC-002 (Core API), EPIC-004 (Achievements)

---

### Sprint 16: Sistema de Gremios/Teams (21 SP) ❌ Pendiente

**Objetivo**: Crear sistema de gremios con gestión de miembros, roles, desafíos colaborativos y leaderboards.

**Duración**: 1 semana | **Estado**: ❌ No Iniciado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-008-02](#us-008-02) | Guilds/Teams System | 21 SP | Alta | ❌ Pendiente |

**Entregables**:
- 14 API endpoints (guild CRUD, members, challenges, leaderboards)
- Componentes de gestión de gremios y lista de miembros
- Sistema de permisos y roles (Owner, Admin, Member)
- Desafíos colaborativos de gremio
- Leaderboards de gremios

**Tecnologías**: PostgreSQL (guilds, guild_members tables), React, RBAC

**Dependencias**: US-008-01 (Friends System), EPIC-004 (Social Achievements)

---

### Sprint 17: Sistema de Misiones (21 SP) ❌ Pendiente

**Objetivo**: Implementar misiones diarias, semanales y especiales con renovación automática y tracking de progreso.

**Duración**: 1 semana | **Estado**: ❌ No Iniciado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-008-03](#us-008-03) | Missions System | 21 SP | Alta | ❌ Pendiente |

**Entregables**:
- 8 API endpoints (missions CRUD, progress tracking, claim rewards)
- Cron jobs para renovación diaria (medianoche) y semanal (lunes)
- Componentes de lista de misiones y progreso
- Sistema de recompensas por completación
- Tracking de streaks de misiones

**Tecnologías**: node-cron, PostgreSQL (missions, user_missions tables), React, Redis (locks distribuidos)

**Dependencias**: US-008-01 (Friends), US-008-02 (Guilds), EPIC-002 (Gamification)

---

### Sprint 18: Sistema de Notificaciones (19 SP) ❌ Pendiente

**Objetivo**: Establecer infraestructura de notificaciones en tiempo real vía WebSocket y preparar base para push notifications móviles.

**Duración**: 1 semana | **Estado**: ❌ No Iniciado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-008-04](#us-008-04) | Notifications System | 19 SP | Alta | ❌ Pendiente |

**Entregables**:
- 6 API endpoints + WebSocket server (Socket.IO)
- Notificaciones para: achievements, friends, guilds, missions
- Componentes de centro de notificaciones y toasts
- Preferencias de notificaciones del usuario
- Infraestructura preparada para push notifications móviles (futuro)

**Tecnologías**: Socket.IO, Redis (opcional: scaling), PostgreSQL (notifications table), React

**Dependencias**: US-008-01, US-008-02, US-008-03

---

### Sprint 19: Sistema de Actividades y Feed (13 SP) ❌ Pendiente

**Objetivo**: Crear feed social agregado de actividades de amigos, gremios y logros con interacciones (likes, comentarios).

**Duración**: 1 semana | **Estado**: ❌ No Iniciado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-008-05](#us-008-05) | Activities and Feed | 13 SP | Media | ❌ Pendiente |

**Entregables**:
- 5 API endpoints (activity feed, interactions, filters)
- Componentes de activity feed con scroll infinito
- Sistema de likes y comentarios
- Filtros de actividades (amigos, gremios, propias)
- Paginación y caché de actividades

**Tecnologías**: PostgreSQL (activities table), Redis (caché), React, Infinite Scroll

**Dependencias**: US-008-01, US-008-02, US-008-04

---

## 🎯 Estado de Implementación

### Pendiente (100%)
- **US-008-01**: Friends System (21 SP)
- **US-008-02**: Guilds/Teams System (21 SP)
- **US-008-03**: Missions System (21 SP)
- **US-008-04**: Notifications System (19 SP)
- **US-008-05**: Activities and Feed (13 SP)

### Completado (0%)
- Ninguna historia iniciada aún

---

## 🔗 Navegación Rápida

### Historias de Usuario
- [US-008-01: Friends System](./US-008-01-friends-system.md)
- [US-008-02: Guilds/Teams System](./US-008-02-guilds-teams-system.md)
- [US-008-03: Missions System](./US-008-03-missions-system.md)
- [US-008-04: Notifications System](./US-008-04-notifications-system.md)
- [US-008-05: Activities and Feed](./US-008-05-activities-feed.md)

### Documentación Relacionada
- [EPIC-008 README](../README.md)
- [Kanban Board](../tablero-kanban.md)
- [Features List](../features.md)
- [Sistema de Amigos](../documentacion/sistema-amigos.md)
- [Gremios y Equipos](../documentacion/gremios-equipos.md)
- [Misiones y Notificaciones](../documentacion/misiones-notificaciones.md)

---

## 📝 Arquitectura General

### Frontend Stack
- **Framework**: React 18 con TypeScript
- **State Management**: Zustand o Redux para estado social
- **Real-time**: Socket.IO client para notificaciones
- **Components**: 30+ componentes sociales pre-construidos
- **Styling**: Tailwind CSS con Maya Design System

### Backend Stack
- **Runtime**: Node.js + Express
- **Database**: PostgreSQL con schema social
- **WebSocket**: Socket.IO server
- **Cron**: node-cron para tareas programadas
- **Cache**: Redis para optimización y locks distribuidos

### Base de Datos - Schema Social

```sql
-- Tabla de amigos
CREATE TABLE friends (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  friend_id UUID REFERENCES users(id),
  status VARCHAR(20) CHECK (status IN ('pending', 'accepted', 'rejected', 'blocked')),
  requested_at TIMESTAMP DEFAULT NOW(),
  accepted_at TIMESTAMP,
  UNIQUE(user_id, friend_id)
);

-- Tabla de gremios
CREATE TABLE guilds (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(100) NOT NULL,
  description TEXT,
  icon_url VARCHAR(255),
  owner_id UUID REFERENCES users(id),
  max_members INTEGER DEFAULT 50,
  is_public BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de miembros de gremios
CREATE TABLE guild_members (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  guild_id UUID REFERENCES guilds(id),
  user_id UUID REFERENCES users(id),
  role VARCHAR(20) CHECK (role IN ('owner', 'admin', 'member')),
  joined_at TIMESTAMP DEFAULT NOW(),
  UNIQUE(guild_id, user_id)
);

-- Tabla de misiones
CREATE TABLE missions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  type VARCHAR(20) CHECK (type IN ('daily', 'weekly', 'special')),
  title VARCHAR(100) NOT NULL,
  description TEXT,
  requirements JSONB NOT NULL,
  rewards JSONB NOT NULL,
  expires_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de progreso de misiones de usuarios
CREATE TABLE user_missions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  mission_id UUID REFERENCES missions(id),
  progress INTEGER DEFAULT 0,
  required INTEGER NOT NULL,
  completed BOOLEAN DEFAULT FALSE,
  claimed BOOLEAN DEFAULT FALSE,
  started_at TIMESTAMP DEFAULT NOW(),
  completed_at TIMESTAMP,
  UNIQUE(user_id, mission_id)
);

-- Tabla de notificaciones
CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  type VARCHAR(50) NOT NULL,
  title VARCHAR(100) NOT NULL,
  message TEXT,
  data JSONB,
  read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de actividades
CREATE TABLE activities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  type VARCHAR(50) NOT NULL,
  description TEXT,
  data JSONB,
  visibility VARCHAR(20) DEFAULT 'friends',
  likes_count INTEGER DEFAULT 0,
  comments_count INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW()
);
```

---

## ⚠️ Riesgos y Mitigaciones

### Riesgos Críticos (P0)

#### 1. Tablas de Schema Social No Existen
- **Riesgo**: Las tablas necesarias no están creadas en la base de datos
- **Impacto**: BLOQUEANTE - No se puede iniciar desarrollo
- **Probabilidad**: ALTA
- **Mitigación**:
  - Crear migraciones de base de datos ANTES de Sprint 15 kickoff
  - Validar schema en staging/development
  - Ejecutar scripts de migración con backup previo
  - Documentar rollback procedures

#### 2. WebSocket Escalabilidad y Complejidad
- **Riesgo**: Socket.IO puede no escalar bien con miles de conexiones concurrentes
- **Impacto**: ALTO - Afecta notificaciones en tiempo real
- **Probabilidad**: MEDIA
- **Mitigación**:
  - Usar Redis adapter para Socket.IO horizontal scaling
  - Implementar connection pooling y reconnection logic
  - Load testing con 1000+ conexiones concurrentes
  - Fallback a long polling si WebSocket falla
  - Implementar circuit breakers

#### 3. Cron Jobs Reliability
- **Riesgo**: Renovación de misiones puede fallar o ejecutarse múltiples veces
- **Impacto**: MEDIO - Misiones no se renuevan correctamente
- **Probabilidad**: MEDIA
- **Mitigación**:
  - Usar distributed locks (Redis) para prevenir ejecuciones duplicadas
  - Implementar lógica idempotente en renovación
  - Monitoring y alerting para failures de cron jobs
  - Usar librerías probadas (node-cron, agenda) con retry logic
  - Logs detallados de ejecución

### Riesgos Altos (P1)

#### 4. Performance de Activity Feeds
- **Riesgo**: Queries de feed de actividades pueden ser lentos con muchos usuarios
- **Impacto**: MEDIO - Degrada experiencia de usuario
- **Probabilidad**: ALTA
- **Mitigación**:
  - Implementar paginación (20-50 actividades por página)
  - Indexes en user_id, created_at columns
  - Caché en Redis (TTL de 5 minutos)
  - Connection pooling en PostgreSQL
  - Considerar denormalización de datos

#### 5. Guild Permission System Complexity
- **Riesgo**: Sistema de roles/permisos de gremios muy complejo para 1 sprint
- **Impacto**: MEDIO - Puede retrasar Sprint 16
- **Probabilidad**: MEDIA
- **Mitigación**:
  - Comenzar con sistema simple de 3 roles (Owner, Admin, Member)
  - Diferir permisos avanzados a futuras iteraciones
  - Reutilizar patrones RBAC de EPIC-001
  - Documentar extensibilidad futura

---

## 🔄 Dependencias entre Historias

```
EPIC-001 (Auth) + EPIC-002 (Core API) + EPIC-004 (Achievements)
    ↓
US-008-01: Friends System (Sprint 15)
    ↓
US-008-02: Guilds/Teams System (Sprint 16)
    ↓
US-008-03: Missions System (Sprint 17)
    ↓
US-008-04: Notifications System (Sprint 18)
    ↓
US-008-05: Activities and Feed (Sprint 19)
```

**Nota Crítica**: Las historias DEBEN implementarse en orden secuencial debido a dependencias fuertes entre ellas.

---

## 📈 Métricas de Éxito

### Métricas Técnicas
- **API Performance**: <200ms p95 latency en endpoints sociales
- **WebSocket Latency**: <500ms entrega de notificaciones
- **Database Query Performance**: <100ms queries de feeds
- **Uptime**: >99.5% disponibilidad del sistema social
- **Error Rate**: <0.5% en APIs sociales
- **Test Coverage**: >85% cobertura de código

### Métricas de Negocio
- **Friend Adoption**: >40% usuarios con ≥1 amigo (2 semanas post-launch)
- **Guild Adoption**: >30% usuarios en ≥1 gremio (3 semanas post-launch)
- **Mission Completion**: >60% misiones diarias completadas
- **Activity Engagement**: >25% usuarios interactúan con feed
- **Retention Impact**: +10% retención D7 vs pre-social launch
- **Session Duration**: +15% tiempo promedio de sesión

### Métricas de Usuario
- **User Satisfaction**: >4.0/5 rating en features sociales
- **Friend Request Accept Rate**: >70% aceptación
- **Guild Member Activity**: >50% miembros activos (últimos 7 días)
- **Daily Active Users (DAU)**: +20% incremento post-launch
- **Notification Engagement**: >40% click-through rate

---

## 🚀 Consideraciones de Implementación

### Performance Optimization
- **Lazy Loading**: Cargar componentes sociales bajo demanda
- **Pagination**: Implementar en todos los feeds y listas
- **Caching Strategy**: Redis para datos frecuentemente accedidos
- **Database Indexing**: Indexes críticos en foreign keys y timestamps
- **Debouncing**: En búsquedas y validaciones en tiempo real
- **CDN**: Servir assets estáticos (avatars, icons)

### Seguridad y Privacidad
- **GDPR Compliance**: Right to be forgotten, data portability
- **COPPA Compliance**: Protección para menores de 13 años
- **Privacy Controls**: Perfiles públicos/privados, visibilidad de actividades
- **Content Moderation**: Sistema de reportes y moderación
- **Rate Limiting**: Prevenir spam de solicitudes y mensajes
- **Data Encryption**: Datos sensibles encriptados en reposo

### Accesibilidad
- **WCAG 2.1 AA**: Cumplimiento completo
- **Keyboard Navigation**: Acceso completo vía teclado
- **Screen Reader Support**: ARIA labels en todos los componentes
- **High Contrast Mode**: Soporte para modo de alto contraste
- **Focus Management**: Indicadores claros de foco

### Mobile Considerations
- **Responsive Design**: Mobile-first approach
- **Touch Gestures**: Swipe, pull-to-refresh, tap interactions
- **Offline Support**: Queue de acciones offline con sincronización
- **Push Notifications**: Infraestructura preparada (no implementada en v1)
- **Performance**: <3s tiempo de carga en 3G

---

## 📚 Referencias y Recursos

### Documentación Técnica
- [Socket.IO Documentation](https://socket.io/docs/)
- [node-cron Documentation](https://github.com/node-cron/node-cron)
- [PostgreSQL Social Schema Best Practices](https://www.postgresql.org/docs/current/)
- [Redis Caching Strategies](https://redis.io/docs/manual/patterns/)

### Arquitectura
- [Sistema de Arquitectura Gamilit](../../02-arquitectura/README.md)
- [API Guidelines](../../05-desarrollo/api-guidelines.md)
- [Database Schema](../../02-arquitectura/database-schema.md)

### Diseño
- [Maya Design System](../../06-diseno/maya-design-system.md)
- [Social Components Library](../../06-diseno/social-components.md)
- [UX Guidelines](../../06-diseno/ux-guidelines.md)

### Investigación
- [Social Features Research](../../01-investigacion/social-features-research.md)
- [Gamification Best Practices](../../01-investigacion/gamification-best-practices.md)

---

## 💡 Próximos Pasos Inmediatos

### Pre-Sprint 15 (Semana previa)
1. **Crear Schema de Base de Datos**
   - [ ] Ejecutar migraciones en development
   - [ ] Validar schema en staging
   - [ ] Crear backup procedures
   - [ ] Documentar rollback plan

2. **Setup de Infraestructura**
   - [ ] Configurar Socket.IO server
   - [ ] Setup Redis (development/staging)
   - [ ] Configurar node-cron jobs
   - [ ] Preparar monitoring (Sentry, DataDog)

3. **Preparación de Equipo**
   - [ ] Sprint planning para US-008-01
   - [ ] Revisión de componentes sociales disponibles
   - [ ] Workshop de WebSocket y real-time features
   - [ ] Definir testing strategy

4. **Validación de Dependencias**
   - [ ] Verificar EPIC-001, EPIC-002, EPIC-004 completos
   - [ ] Validar APIs de gamificación funcionando
   - [ ] Confirmar sistema de achievements operativo

---

## 📞 Contactos y Responsables

- **Product Owner**: [TBD]
- **Tech Lead**: [TBD]
- **Backend Lead**: [TBD]
- **Frontend Lead**: [TBD]
- **QA Lead**: [TBD]
- **DevOps Engineer**: [TBD]

---

## 🏷️ Tags

#social-features #epic008 #friends #guilds #missions #notifications #activity-feed #websocket #real-time #socket-io #node-cron #redis #postgresql #react #gamification #engagement #retention

---

**Última Actualización**: 2025-10-28
**Responsable**: Equipo de Desarrollo Gamilit
**Revisado por**: Product Owner, Tech Lead
**Estado del EPIC**: No Iniciado (0%)
**Próximo Hito**: Sprint 15 Kickoff - Friends System
