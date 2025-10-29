# US-008-02: Guilds/Teams System

## Información Básica

- **ID**: US-008-02
- **Título**: Sistema de Gremios y Equipos Colaborativos
- **Epic**: EPIC-008 - Social Features
- **Sprint**: Sprint 16
- **Estimación**: 21 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante de Gamilit
**Quiero** crear o unirme a gremios, colaborar en desafíos grupales y competir en leaderboards de equipo
**Para** experimentar aprendizaje colaborativo, desarrollar trabajo en equipo y alcanzar metas compartidas

---

## Valor de Negocio

### Impacto en Engagement
- **Collaborative Learning**: +35% engagement en usuarios de gremios activos
- **Retention**: +40% retención D30 en miembros de gremios
- **Session Frequency**: +50% frecuencia de sesiones al participar en desafíos
- **Social Accountability**: Responsabilidad grupal aumenta completación de tareas en 28%

### Métricas de Éxito
- **Guild Adoption**: >30% usuarios en ≥1 gremio en 3 semanas
- **Active Guilds**: >60% gremios con ≥5 miembros activos (últimos 7 días)
- **Challenge Completion**: >55% desafíos de gremio completados
- **Guild Retention**: >70% miembros permanecen en gremio 30+ días
- **Leadership Engagement**: >80% gremios con líder activo semanalmente

---

## Criterios de Aceptación

### CA-01: Creación de Gremios
**Dado** que un usuario quiere crear un gremio
**Cuando** accede a la función "Crear Gremio"
**Entonces** debe poder:
- Ingresar nombre del gremio (3-50 caracteres, único)
- Escribir descripción (max 500 caracteres)
- Subir icono/emblema del gremio (PNG/JPG, max 2MB)
- Seleccionar tipo: Público (cualquiera puede unirse) o Privado (solo por invitación)
- Establecer máximo de miembros (10-100, default: 50)
- Definir requisitos de entrada: Nivel K'in mínimo, logros requeridos (opcional)
- Crear automáticamente como Owner del gremio
- Costo de creación: 500 ML Cacao (prevenir spam)
- Límite: 1 gremio creado como owner por usuario

### CA-02: Búsqueda y Descubrimiento de Gremios
**Dado** que un usuario busca un gremio
**Cuando** accede al directorio de gremios
**Entonces** debe ver:
- Lista de gremios públicos ordenados por: miembros activos, creación reciente, nivel promedio
- Filtros: Nivel mínimo, espacios disponibles, categoría/interés
- Búsqueda por nombre o descripción
- Información de cada gremio:
  - Nombre, icono, descripción
  - Miembros actuales/máximo
  - Nivel K'in promedio
  - Desafíos completados (últimos 30 días)
  - Requisitos de entrada
- Badge de "Recomendado" en gremios sugeridos (basado en nivel, amigos)
- Opción de "Solicitar Unirse" o "Unirse" (si es público sin requisitos)

### CA-03: Gestión de Membresía
**Dado** que un usuario interactúa con gremios
**Cuando** realiza acciones de membresía
**Entonces** debe poder:
- **Unirse a gremio público**: Si cumple requisitos, unirse instantáneamente
- **Solicitar unirse a gremio privado**: Enviar solicitud con mensaje opcional
- **Abandonar gremio**: Salir en cualquier momento (confirmación requerida)
- **Ser expulsado**: Owner/Admin puede expulsar con razón registrada
- **Límite de gremios**: Máximo 3 gremios simultáneos por usuario
- **Cooldown**: 24 horas para re-unirse a gremio del que salió/fue expulsado

### CA-04: Sistema de Roles y Permisos
**Dado** que un gremio tiene diferentes roles
**Cuando** se asignan permisos
**Entonces** deben existir 3 roles con permisos específicos:

**Owner (Propietario)**:
- Todos los permisos
- Transferir ownership a otro miembro
- Eliminar gremio (requiere confirmación + contraseña)

**Admin (Administrador)**:
- Aceptar/rechazar solicitudes de membresía
- Expulsar miembros (excepto Owner y otros Admins)
- Crear y gestionar desafíos de gremio
- Editar descripción e icono del gremio
- Promover miembros a Admin

**Member (Miembro)**:
- Ver información del gremio
- Participar en desafíos
- Comentar en feed del gremio
- Invitar amigos (si es público)
- Ver leaderboard del gremio

### CA-05: Desafíos Colaborativos de Gremio
**Dado** que un Admin/Owner crea un desafío de gremio
**Cuando** configura el desafío
**Entonces** debe poder:
- Definir título y descripción del desafío
- Establecer objetivo grupal: XP total, lecciones completadas, logros desbloqueados
- Configurar duración: 1-30 días
- Establecer recompensas por completación:
  - ML Cacao para cada participante activo
  - XP bonus para el gremio
  - Badge especial del desafío
- Ver progreso en tiempo real (barra de progreso)
- Lista de contribuciones por miembro
- Notificaciones de hitos (25%, 50%, 75%, 100%)
- Al completar, distribuir recompensas automáticamente

### CA-06: Leaderboard de Gremios
**Dado** que existen múltiples gremios activos
**Cuando** se visualiza el leaderboard global
**Entonces** debe mostrar:
- Ranking de gremios por:
  - XP total del gremio (últimos 30 días)
  - Desafíos completados
  - Miembros activos
  - Logros colectivos
- Top 100 gremios
- Posición del gremio del usuario (destacada)
- Cambios de posición (↑↓) vs semana anterior
- Filtros por periodo: Semanal, Mensual, Todo el tiempo
- Recompensas para top 10 gremios del mes:
  - 1er lugar: 10,000 ML Cacao + Badge legendario
  - 2do-3er lugar: 5,000 ML Cacao + Badge épico
  - 4to-10mo lugar: 2,000 ML Cacao + Badge raro

### CA-07: Feed de Actividades del Gremio
**Dado** que un usuario accede al gremio
**Cuando** ve el feed interno
**Entonces** debe visualizar:
- Actividades recientes del gremio:
  - Nuevos miembros que se unen
  - Miembros que suben de nivel
  - Logros desbloqueados por miembros
  - Completación de desafíos
  - Mensajes/anuncios de Admins
- Ordenamiento cronológico
- Opción de comentar actividades
- Reacciones (like, celebrar, aplaudir)
- Paginación (20 actividades por página)

### CA-08: Configuración y Personalización del Gremio
**Dado** que un Owner/Admin gestiona el gremio
**Cuando** accede a configuración
**Entonces** debe poder:
- Editar nombre (Owner only)
- Cambiar descripción
- Actualizar icono/emblema
- Modificar tipo (Público ↔ Privado)
- Ajustar máximo de miembros
- Cambiar requisitos de entrada
- Gestionar roles de miembros
- Ver estadísticas del gremio:
  - Miembros activos/inactivos
  - XP generado (histórico)
  - Desafíos completados
  - Tasa de retención de miembros

### CA-09: Notificaciones de Gremio
**Dado** que ocurren eventos en un gremio
**Cuando** el sistema detecta actividad relevante
**Entonces** debe notificar vía WebSocket:
- Solicitud de membresía aceptada
- Nuevo desafío de gremio creado
- Desafío próximo a completarse (90%)
- Desafío completado (recompensas distribuidas)
- Miembro promovido a Admin
- Nuevo miembro se une al gremio
- Gremio sube en leaderboard (top 10)
- Anuncios importantes del Owner/Admin

### CA-10: Moderación y Seguridad
**Dado** que se requiere moderación en gremios
**Cuando** se detecta comportamiento inapropiado
**Entonces** el sistema debe:
- Permitir reportar gremios (nombre ofensivo, descripción inapropiada)
- Permitir reportar miembros por conducta
- Owner/Admin pueden expulsar miembros con razón
- Sistema de advertencias antes de expulsión permanente
- Cooldown de 7 días para re-crear gremio tras eliminación
- Logs de auditoría de acciones de moderación (expulsiones, cambios de roles)

---

## Notas Técnicas

### Frontend Components

```typescript
// components/social/guilds/GuildDirectory.tsx
interface GuildDirectoryProps {
  sortBy?: 'members' | 'level' | 'recent';
  filterBy?: GuildFilter;
}

// components/social/guilds/GuildDetails.tsx
interface GuildDetailsProps {
  guildId: string;
  userId: string;
}

// components/social/guilds/GuildChallenges.tsx
interface GuildChallengesProps {
  guildId: string;
  userRole: 'owner' | 'admin' | 'member';
}

// components/social/guilds/GuildLeaderboard.tsx
interface GuildLeaderboardProps {
  period: 'weekly' | 'monthly' | 'alltime';
  currentGuildId?: string;
}
```

### Backend API Endpoints (14 endpoints)

```typescript
// Guild CRUD
POST   /api/guilds                      // Create guild
GET    /api/guilds/:id                  // Get guild details
PUT    /api/guilds/:id                  // Update guild (Owner/Admin)
DELETE /api/guilds/:id                  // Delete guild (Owner only)
GET    /api/guilds                      // List/search guilds

// Membership Management
POST   /api/guilds/:id/join             // Join/request to join guild
POST   /api/guilds/:id/leave            // Leave guild
POST   /api/guilds/:id/members/:userId/kick    // Kick member
GET    /api/guilds/:id/members          // Get guild members
PUT    /api/guilds/:id/members/:userId/role    // Update member role

// Challenges
POST   /api/guilds/:id/challenges       // Create challenge (Admin/Owner)
GET    /api/guilds/:id/challenges       // Get guild challenges
PUT    /api/guilds/:id/challenges/:challengeId // Update challenge

// Leaderboard
GET    /api/guilds/leaderboard          // Global guild leaderboard
```

### Database Schema

```sql
-- Guilds table
CREATE TABLE guilds (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(50) UNIQUE NOT NULL,
  description TEXT,
  icon_url VARCHAR(255),
  owner_id UUID NOT NULL REFERENCES users(id),
  type VARCHAR(10) CHECK (type IN ('public', 'private')) DEFAULT 'public',
  max_members INTEGER DEFAULT 50 CHECK (max_members BETWEEN 10 AND 100),
  requirements JSONB, -- {minLevel: 5, requiredAchievements: [...]}
  total_xp INTEGER DEFAULT 0,
  challenges_completed INTEGER DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW(),
  deleted_at TIMESTAMP
);

-- Guild members
CREATE TABLE guild_members (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  guild_id UUID NOT NULL REFERENCES guilds(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  role VARCHAR(10) CHECK (role IN ('owner', 'admin', 'member')) DEFAULT 'member',
  status VARCHAR(20) CHECK (status IN ('active', 'pending', 'kicked', 'left')) DEFAULT 'active',
  xp_contributed INTEGER DEFAULT 0,
  joined_at TIMESTAMP NOT NULL DEFAULT NOW(),
  left_at TIMESTAMP,
  UNIQUE(guild_id, user_id, status)
);

-- Guild challenges
CREATE TABLE guild_challenges (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  guild_id UUID NOT NULL REFERENCES guilds(id) ON DELETE CASCADE,
  created_by UUID NOT NULL REFERENCES users(id),
  title VARCHAR(100) NOT NULL,
  description TEXT,
  goal_type VARCHAR(50) NOT NULL, -- 'total_xp', 'lessons_completed', 'achievements'
  goal_value INTEGER NOT NULL,
  current_progress INTEGER DEFAULT 0,
  rewards JSONB NOT NULL, -- {cacao: 1000, xp: 500, badge: 'challenge_master'}
  duration_days INTEGER CHECK (duration_days BETWEEN 1 AND 30),
  starts_at TIMESTAMP NOT NULL DEFAULT NOW(),
  ends_at TIMESTAMP NOT NULL,
  completed_at TIMESTAMP,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Guild challenge contributions
CREATE TABLE guild_challenge_contributions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  challenge_id UUID NOT NULL REFERENCES guild_challenges(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id),
  contribution_value INTEGER NOT NULL,
  contributed_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_guilds_type ON guilds(type) WHERE deleted_at IS NULL;
CREATE INDEX idx_guilds_owner ON guilds(owner_id);
CREATE INDEX idx_guild_members_guild ON guild_members(guild_id) WHERE status = 'active';
CREATE INDEX idx_guild_members_user ON guild_members(user_id) WHERE status = 'active';
CREATE INDEX idx_guild_challenges_guild ON guild_challenges(guild_id);
CREATE INDEX idx_guild_challenges_ends ON guild_challenges(ends_at) WHERE completed_at IS NULL;
```

### Guild Leaderboard Calculation

```typescript
// services/guildLeaderboardService.ts

interface GuildLeaderboardEntry {
  rank: number;
  guildId: string;
  guildName: string;
  iconUrl: string;
  totalXP: number;
  activeMembers: number;
  challengesCompleted: number;
  rankChange: number; // vs previous period
}

async function calculateGuildLeaderboard(period: 'weekly' | 'monthly' | 'alltime'): Promise<GuildLeaderboardEntry[]> {
  const dateFilter = period === 'weekly' ? '7 days' :
                     period === 'monthly' ? '30 days' : null;

  const query = `
    WITH guild_stats AS (
      SELECT
        g.id,
        g.name,
        g.icon_url,
        SUM(gm.xp_contributed) as total_xp,
        COUNT(DISTINCT CASE WHEN u.last_seen > NOW() - INTERVAL '7 days' THEN gm.user_id END) as active_members,
        COUNT(DISTINCT gc.id) FILTER (WHERE gc.completed_at IS NOT NULL) as challenges_completed
      FROM guilds g
      JOIN guild_members gm ON g.id = gm.guild_id AND gm.status = 'active'
      JOIN users u ON gm.user_id = u.id
      LEFT JOIN guild_challenges gc ON g.id = gc.guild_id
        ${dateFilter ? `AND gc.completed_at > NOW() - INTERVAL '${dateFilter}'` : ''}
      WHERE g.deleted_at IS NULL
      GROUP BY g.id, g.name, g.icon_url
    )
    SELECT
      ROW_NUMBER() OVER (ORDER BY total_xp DESC, active_members DESC) as rank,
      *
    FROM guild_stats
    LIMIT 100
  `;

  const results = await db.query(query);

  // Calculate rank changes (compare with previous period)
  const previousRanks = await getPreviousRanks(period);
  return results.rows.map(row => ({
    ...row,
    rankChange: calculateRankChange(row.id, row.rank, previousRanks)
  }));
}
```

---

## Wireframe Desktop - Guild Details

```
┌─────────────────────────────────────────────────────────────────────┐
│  [← Gremios]  Los Guerreros K'in                        [⚙️]  [👤]  │
├─────────────────────────────────────────────────────────────────────┤
│                                                                       │
│  ┌────────────────────────────────────────────────────────────────┐ │
│  │  🛡️ LOS GUERREROS K'IN                   Miembros: 42/50      │ │
│  │  Tipo: Público | Nivel: 7.8 promedio | Fundado: Hace 2 meses  │ │
│  │                                                                 │ │
│  │  "Gremio dedicado a dominar las ciencias naturales y alcanzar │ │
│  │   los niveles más altos del sistema K'in. ¡Unidos somos más!" │ │
│  │                                                                 │ │
│  │  🏆 Ranking Global: #15 (+3)  |  XP Total: 125,000            │ │
│  │  📋 Desafíos Completados: 28  |  ⭐ Logros: 156                │ │
│  │                                                                 │ │
│  │  [🚀 Abandonar Gremio] [📢 Invitar Amigos] [⚙️ Configurar]    │ │
│  └────────────────────────────────────────────────────────────────┘ │
│                                                                       │
│  ┌─────────────────┐  ┌─────────────────────────────────────────┐  │
│  │ NAVEGACIÓN      │  │ DESAFÍO ACTIVO                          │  │
│  │                 │  │                                         │  │
│  │ 📊 Dashboard    │  │ 🎯 Meta Semanal: 10,000 XP             │  │
│  │ 🎯 Desafíos     │  │ Progreso: ████████████░░ 82%           │  │
│  │ 👥 Miembros     │  │ 8,200 / 10,000 XP                      │  │
│  │ 📰 Actividades  │  │                                         │  │
│  │ 🏆 Logros       │  │ Termina en: 2 días 5 horas              │  │
│  │ 📈 Estadísticas │  │                                         │  │
│  └─────────────────┘  │ 🏅 Recompensa:                          │  │
│                       │ • 1,000 ML Cacao c/u                    │  │
│                       │ • Badge "Guerrero Semanal"              │  │
│                       │                                         │  │
│                       │ TOP CONTRIBUIDORES:                     │  │
│                       │ 1. Juan Pérez - 850 XP                  │  │
│                       │ 2. Ana García - 720 XP                  │  │
│                       │ 3. Carlos Ruiz - 690 XP                 │  │
│                       └─────────────────────────────────────────┘  │
│                                                                      │
│  MIEMBROS ACTIVOS (42)                              [Buscar...]     │
│                                                                      │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │ 👑 Juan Pérez (Owner)    ☀️ Nivel 10 | XP: 12,500  [Perfil]  │  │
│  │ 🔰 Ana García (Admin)    ☀️ Nivel 9  | XP: 11,200  [Perfil]  │  │
│  │ 👤 Carlos Ruiz           ☀️ Nivel 8  | XP: 9,800   [Perfil]  │  │
│  │ 👤 María López           ☀️ Nivel 8  | XP: 9,450   [Perfil]  │  │
│  │ 👤 Diego Ramírez         ☀️ Nivel 7  | XP: 7,600   [Perfil]  │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  [Cargar más miembros...]                                           │
└──────────────────────────────────────────────────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] 14 API endpoints implementados y documentados
- [ ] Componentes React para guild management completos
- [ ] Sistema de roles y permisos funcional
- [ ] Desafíos colaborativos operativos
- [ ] Leaderboard de gremios con ranking real-time
- [ ] Notificaciones WebSocket configuradas
- [ ] Feed de actividades del gremio
- [ ] Responsive design mobile-first

### Backend
- [ ] Schema de base de datos (4 tablas) creado
- [ ] Validaciones de business logic (límites, permisos)
- [ ] Algoritmo de leaderboard optimizado
- [ ] Cron job para auto-completar desafíos expirados
- [ ] Caching de leaderboards (Redis, 5 min TTL)

### Testing
- [ ] Tests unitarios: >85% cobertura
- [ ] Tests E2E: Flujo crear → unirse → desafío → completar
- [ ] Tests de permisos: Validar RBAC
- [ ] Tests de performance: <200ms queries de leaderboard
- [ ] Load testing: 100+ gremios concurrentes

### Documentación
- [ ] API docs (Swagger)
- [ ] Guía de roles y permisos
- [ ] Documentación de desafíos colaborativos

---

## Dependencias

### Depende de
- **US-008-01**: Friends System - Invitaciones a amigos
- **EPIC-004**: Achievements - Logros de gremio

### Bloquea a
- **US-008-03**: Missions System - Misiones de gremio
- **US-008-04**: Notifications - Notificaciones de gremio

---

## Riesgos

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Complejidad del sistema de permisos | Media | Alto | Comenzar con 3 roles simples, diferir permisos granulares |
| Performance de leaderboards con muchos gremios | Media | Medio | Caché de 5 min, pre-calcular rankings con cron |
| Spam de creación de gremios | Alta | Bajo | Costo de 500 ML Cacao, límite 1 gremio/usuario |

---

## Estimación: 21 SP = 3-4 días (equipo de 6)

---

## Tags

#guilds #teams #collaborative #challenges #leaderboard #epic008 #sprint16 #pending

---

**Creado**: 2025-10-28
**Estado**: Pendiente - Sprint 16
