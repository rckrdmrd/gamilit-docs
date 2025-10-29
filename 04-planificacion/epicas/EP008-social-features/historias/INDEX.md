# Índice de Historias de Usuario - EPIC-008: Social Features

## Navegación Rápida

Este directorio contiene las 5 historias de usuario que implementan las características sociales de Gamilit.

---

## Historias de Usuario (95 SP Total)

### Sprint 15: Friends System (21 SP)
- **[US-008-01: Friends System](./US-008-01-friends-system.md)** - Sistema completo de gestión de amigos con búsqueda, solicitudes, recomendaciones y feed de actividades de amigos

### Sprint 16: Guilds/Teams System (21 SP)
- **[US-008-02: Guilds/Teams System](./US-008-02-guilds-teams-system.md)** - Sistema de gremios con gestión de miembros, roles, desafíos colaborativos y leaderboards

### Sprint 17: Missions System (21 SP)
- **[US-008-03: Missions System](./US-008-03-missions-system.md)** - Sistema de misiones diarias, semanales y especiales con renovación automática y streaks

### Sprint 18: Notifications System (19 SP)
- **[US-008-04: Notifications System](./US-008-04-notifications-system.md)** - Sistema de notificaciones en tiempo real vía WebSocket con centro de notificaciones y preferencias

### Sprint 19: Activities and Feed (13 SP)
- **[US-008-05: Activities and Feed](./US-008-05-activities-feed.md)** - Feed social agregado de actividades con likes, comentarios y compartir

---

## Estado General

| Historia | Story Points | Complejidad | Estado | Progreso |
|----------|--------------|-------------|--------|----------|
| US-008-01 | 21 SP | Alta | Pendiente | 0% |
| US-008-02 | 21 SP | Alta | Pendiente | 0% |
| US-008-03 | 21 SP | Alta | Pendiente | 0% |
| US-008-04 | 19 SP | Alta | Pendiente | 0% |
| US-008-05 | 13 SP | Media | Pendiente | 0% |
| **TOTAL** | **95 SP** | - | **0% Complete** | **0/95 SP** |

---

## Dependencias entre Historias

```
US-008-01 (Friends)
    ↓
US-008-02 (Guilds) - Depende de Friends para invitaciones
    ↓
US-008-03 (Missions) - Depende de Friends y Guilds para misiones sociales
    ↓
US-008-04 (Notifications) - Depende de todas las anteriores para notificaciones
    ↓
US-008-05 (Activities Feed) - Depende de todas para generar actividades
```

**Importante**: Las historias deben implementarse secuencialmente en el orden listado.

---

## Recursos Técnicos Compartidos

### Tecnologías Clave
- **WebSocket**: Socket.IO para notificaciones en tiempo real
- **Cron Jobs**: node-cron para renovación automática de misiones
- **Redis**: Caché y distributed locks
- **PostgreSQL**: 7 nuevas tablas del schema social
- **React**: 30+ componentes sociales disponibles

### Schema de Base de Datos

**Tablas Requeridas** (deben crearse antes de Sprint 15):
1. `friends` - Relaciones de amistad
2. `guilds` - Información de gremios
3. `guild_members` - Membresía de gremios
4. `guild_challenges` - Desafíos colaborativos
5. `missions` - Templates de misiones
6. `user_missions` - Instancias de misiones por usuario
7. `user_streaks` - Tracking de rachas
8. `notifications` - Notificaciones persistentes
9. `notification_preferences` - Preferencias de usuario
10. `activities` - Feed de actividades
11. `activity_likes` - Likes en actividades
12. `activity_comments` - Comentarios en actividades

### APIs Totales: 43 Endpoints

- **Friends**: 10 endpoints
- **Guilds**: 14 endpoints
- **Missions**: 8 endpoints
- **Notifications**: 6 endpoints + WebSocket
- **Activities**: 5 endpoints

---

## Checklist Pre-Implementación

Antes de iniciar Sprint 15, asegurar que:

### Infraestructura
- [ ] PostgreSQL con schema social creado (12 tablas)
- [ ] Redis instalado y configurado
- [ ] Socket.IO server setup (puerto 3001)
- [ ] node-cron configurado
- [ ] Monitoring configurado (Sentry, DataDog)

### Dependencias de EPICs Anteriores
- [ ] EPIC-001 (Auth) completo y funcional
- [ ] EPIC-002 (Core API) completo y funcional
- [ ] EPIC-004 (Achievements) completo y funcional

### Preparación de Equipo
- [ ] Sprint planning completado
- [ ] Componentes sociales (30+) revisados
- [ ] Workshop de WebSocket realizado
- [ ] Testing strategy definida

---

## Métricas de Éxito del EPIC

### Adopción
- **Friends**: >40% usuarios con ≥1 amigo
- **Guilds**: >30% usuarios en ≥1 gremio
- **Missions**: >60% completación de misiones diarias
- **Notifications**: >40% CTR en notificaciones
- **Activities**: >25% engagement con feed

### Performance
- **WebSocket Latency**: <500ms
- **API Response Time**: <200ms (p95)
- **Feed Load Time**: <300ms
- **Uptime**: >99.5%

### Engagement
- **DAU Increase**: +20% post-launch
- **Retention D7**: +25%
- **Session Duration**: +15%
- **Social Interactions**: >50% usuarios interactúan semanalmente

---

## Documentación Relacionada

- [EPIC-008 README](../README.md) - Overview completo del epic
- [Kanban Board](../tablero-kanban.md) - Estado de tareas
- [Features List](../features.md) - Lista de features
- [Sistema de Amigos](../documentacion/sistema-amigos.md) - Documentación técnica
- [Gremios y Equipos](../documentacion/gremios-equipos.md) - Documentación técnica
- [Misiones y Notificaciones](../documentacion/misiones-notificaciones.md) - Documentación técnica

---

## Contactos

- **Product Owner**: [TBD]
- **Tech Lead**: [TBD]
- **Backend Lead**: [TBD]
- **Frontend Lead**: [TBD]
- **QA Lead**: [TBD]
- **DevOps Engineer**: [TBD]

---

**Última Actualización**: 2025-10-28
**Responsable**: Equipo de Desarrollo Gamilit
**Estado del EPIC**: Pendiente (0% completo)
**Próximo Sprint**: Sprint 15 - Friends System
