# Sistema de Gremios y Equipos - Documentación Técnica

## Tabla de Contenidos

1. [Visión General](#visión-general)
2. [Arquitectura del Sistema](#arquitectura-del-sistema)
3. [Base de Datos](#base-de-datos)
4. [Sistema de Roles y Permisos](#sistema-de-roles-y-permisos)
5. [API Endpoints](#api-endpoints)
6. [Sistema de Desafíos de Gremio](#sistema-de-desafíos-de-gremio)
7. [Leaderboards de Gremio](#leaderboards-de-gremio)
8. [Logros Colaborativos](#logros-colaborativos)
9. [Optimización y Rendimiento](#optimización-y-rendimiento)
10. [Seguridad](#seguridad)

---

## Visión General

El Sistema de Gremios permite a los usuarios formar equipos colaborativos, crear desafíos grupales, competir en leaderboards internos y desbloquear logros colectivos. Los gremios fomentan la colaboración y la competencia amistosa.

### Objetivos del Sistema

1. **Colaboración**: Facilitar trabajo en equipo hacia objetivos comunes
2. **Engagement**: Aumentar retención mediante pertenencia a comunidades
3. **Competencia**: Proveer leaderboards internos para motivar participación
4. **Logros Colectivos**: Recompensar esfuerzos grupales con achievements especiales

### Métricas Clave

- **Guild Participation Rate**: >30% de usuarios activos en al menos 1 gremio
- **Active Member Rate**: >50% de miembros activos en últimos 7 días
- **Challenge Completion Rate**: >60% de desafíos completados
- **Average Members per Guild**: 10-20 miembros
- **Guild Retention**: >70% de miembros permanecen 30+ días

---

## Arquitectura del Sistema

### Componentes Principales

```
┌─────────────────────────────────────────────────────────────┐
│                     Cliente (Frontend)                      │
│  - GuildCard  - GuildMemberList  - GuildLeaderboard        │
│  - GuildCreationForm  - GuildChallengeCard                 │
└───────────────┬─────────────────────────────────────────────┘
                │
                │ HTTP/REST
                ▼
┌─────────────────────────────────────────────────────────────┐
│                  API Layer (Express)                         │
│  - guildRoutes.js  - guildController.js                     │
└───────────────┬─────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────┐
│                   Service Layer                              │
│  - guildService.js  - memberService.js                      │
│  - challengeService.js  - leaderboardService.js             │
└───────────────┬─────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────┐
│                   Data Layer                                 │
│  - PostgreSQL (guilds, guild_members, guild_challenges)    │
│  - Redis (cache de leaderboards)                           │
└─────────────────────────────────────────────────────────────┘
```

### Flujo de Datos

#### 1. Crear Gremio
```
Usuario → POST /api/guilds → guildService.createGuild()
  → Validar nombre único
  → Crear registro en guilds
  → Crear miembro fundador (role: owner)
  → Crear actividad "guild_created"
  → Retornar guild
```

#### 2. Invitar Miembro
```
Owner/Admin → POST /api/guilds/:id/invite → memberService.inviteMember()
  → Validar permisos (owner o admin)
  → Validar usuario existe
  → Crear notificación de invitación
  → Emitir evento WebSocket
  → Retornar confirmación
```

#### 3. Crear Desafío
```
Owner/Admin → POST /api/guilds/:id/challenges → challengeService.createChallenge()
  → Validar permisos
  → Crear registro en guild_challenges
  → Notificar a todos los miembros
  → Retornar challenge
```

---

## Base de Datos

### Tabla: `guilds`

```sql
CREATE TABLE guilds (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  logo TEXT, -- URL del logo
  privacy VARCHAR(20) NOT NULL DEFAULT 'public', -- public, private
  owner_id UUID NOT NULL REFERENCES users(id),
  level INTEGER DEFAULT 1,
  total_xp BIGINT DEFAULT 0,
  member_count INTEGER DEFAULT 1,
  max_members INTEGER DEFAULT 50,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW(),

  CONSTRAINT valid_privacy CHECK (privacy IN ('public', 'private')),
  CONSTRAINT valid_level CHECK (level >= 1),
  CONSTRAINT valid_member_count CHECK (member_count >= 0 AND member_count <= max_members)
);

-- Índices
CREATE INDEX idx_guilds_name ON guilds(name);
CREATE INDEX idx_guilds_owner_id ON guilds(owner_id);
CREATE INDEX idx_guilds_level ON guilds(level);
CREATE INDEX idx_guilds_created_at ON guilds(created_at);
CREATE INDEX idx_guilds_privacy ON guilds(privacy);
```

### Tabla: `guild_members`

```sql
CREATE TABLE guild_members (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  guild_id UUID NOT NULL REFERENCES guilds(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  role VARCHAR(20) NOT NULL DEFAULT 'member', -- owner, admin, member
  contribution_xp BIGINT DEFAULT 0, -- XP aportado al gremio
  joined_at TIMESTAMP NOT NULL DEFAULT NOW(),
  last_active_at TIMESTAMP NOT NULL DEFAULT NOW(),

  CONSTRAINT unique_guild_member UNIQUE (guild_id, user_id),
  CONSTRAINT valid_role CHECK (role IN ('owner', 'admin', 'member'))
);

-- Índices
CREATE INDEX idx_guild_members_guild_id ON guild_members(guild_id);
CREATE INDEX idx_guild_members_user_id ON guild_members(user_id);
CREATE INDEX idx_guild_members_role ON guild_members(role);
CREATE INDEX idx_guild_members_contribution ON guild_members(contribution_xp DESC);
CREATE INDEX idx_guild_members_joined_at ON guild_members(joined_at);
```

### Tabla: `guild_invitations`

```sql
CREATE TABLE guild_invitations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  guild_id UUID NOT NULL REFERENCES guilds(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  invited_by UUID NOT NULL REFERENCES users(id),
  message TEXT,
  status VARCHAR(20) NOT NULL DEFAULT 'pending', -- pending, accepted, declined
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW(),

  CONSTRAINT unique_pending_invitation UNIQUE (guild_id, user_id, status),
  CONSTRAINT valid_invitation_status CHECK (status IN ('pending', 'accepted', 'declined'))
);

-- Índices
CREATE INDEX idx_guild_invitations_user_id ON guild_invitations(user_id);
CREATE INDEX idx_guild_invitations_guild_id ON guild_invitations(guild_id);
CREATE INDEX idx_guild_invitations_status ON guild_invitations(status);
```

### Tabla: `guild_challenges`

```sql
CREATE TABLE guild_challenges (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  guild_id UUID NOT NULL REFERENCES guilds(id) ON DELETE CASCADE,
  name VARCHAR(200) NOT NULL,
  description TEXT,
  goal_type VARCHAR(50) NOT NULL, -- tasks_completed, xp_earned, achievements_unlocked
  goal_target INTEGER NOT NULL,
  current_progress INTEGER DEFAULT 0,
  reward_xp INTEGER DEFAULT 0,
  reward_coins INTEGER DEFAULT 0,
  reward_achievement_id UUID REFERENCES achievements(id),
  status VARCHAR(20) NOT NULL DEFAULT 'active', -- active, completed, failed
  start_date TIMESTAMP NOT NULL DEFAULT NOW(),
  end_date TIMESTAMP NOT NULL,
  created_by UUID NOT NULL REFERENCES users(id),
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW(),

  CONSTRAINT valid_goal_target CHECK (goal_target > 0),
  CONSTRAINT valid_progress CHECK (current_progress >= 0 AND current_progress <= goal_target),
  CONSTRAINT valid_challenge_status CHECK (status IN ('active', 'completed', 'failed')),
  CONSTRAINT valid_dates CHECK (end_date > start_date)
);

-- Índices
CREATE INDEX idx_guild_challenges_guild_id ON guild_challenges(guild_id);
CREATE INDEX idx_guild_challenges_status ON guild_challenges(status);
CREATE INDEX idx_guild_challenges_end_date ON guild_challenges(end_date);
```

### Tabla: `guild_achievements`

```sql
CREATE TABLE guild_achievements (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  guild_id UUID NOT NULL REFERENCES guilds(id) ON DELETE CASCADE,
  achievement_id UUID NOT NULL REFERENCES achievements(id),
  unlocked_at TIMESTAMP NOT NULL DEFAULT NOW(),

  CONSTRAINT unique_guild_achievement UNIQUE (guild_id, achievement_id)
);

-- Índices
CREATE INDEX idx_guild_achievements_guild_id ON guild_achievements(guild_id);
CREATE INDEX idx_guild_achievements_achievement_id ON guild_achievements(achievement_id);
```

### Relaciones

```
guilds (1) ────────── (N) guild_members
  │                         │
  │                         └─── (1) users
  │
  ├────────── (N) guild_invitations
  │                 │
  │                 └─── (1) users
  │
  ├────────── (N) guild_challenges
  │
  └────────── (N) guild_achievements
                    │
                    └─── (1) achievements
```

---

## Sistema de Roles y Permisos

### Roles Disponibles

| Rol | Descripción | Cantidad por Gremio |
|-----|-------------|---------------------|
| `owner` | Fundador del gremio, máximos permisos | 1 (transferible) |
| `admin` | Administrador, puede gestionar miembros y crear desafíos | Ilimitado |
| `member` | Miembro regular, puede participar en desafíos | Ilimitado |

### Matriz de Permisos

| Acción | Owner | Admin | Member |
|--------|-------|-------|--------|
| **Gestión de Gremio** |
| Ver información del gremio | ✅ | ✅ | ✅ |
| Editar nombre/descripción/logo | ✅ | ✅ | ❌ |
| Eliminar gremio | ✅ | ❌ | ❌ |
| Transferir ownership | ✅ | ❌ | ❌ |
| **Gestión de Miembros** |
| Ver lista de miembros | ✅ | ✅ | ✅ |
| Invitar miembros | ✅ | ✅ | ❌ |
| Expulsar miembros | ✅ | ✅ | ❌ |
| Promover a Admin | ✅ | ❌ | ❌ |
| Degradar Admin a Member | ✅ | ❌ | ❌ |
| Salir del gremio | ❌* | ✅ | ✅ |
| **Desafíos** |
| Ver desafíos | ✅ | ✅ | ✅ |
| Crear desafíos | ✅ | ✅ | ❌ |
| Editar desafíos | ✅ | ✅ | ❌ |
| Cancelar desafíos | ✅ | ✅ | ❌ |
| Participar en desafíos | ✅ | ✅ | ✅ |
| **Leaderboards** |
| Ver leaderboard interno | ✅ | ✅ | ✅ |

*Owner debe transferir ownership antes de salir

### Implementación de Autorización

```javascript
class GuildPermissions {
  constructor(guild, member) {
    this.guild = guild;
    this.member = member;
  }

  canEditGuild() {
    return ['owner', 'admin'].includes(this.member.role);
  }

  canDeleteGuild() {
    return this.member.role === 'owner';
  }

  canInviteMembers() {
    return ['owner', 'admin'].includes(this.member.role);
  }

  canRemoveMembers() {
    return ['owner', 'admin'].includes(this.member.role);
  }

  canPromoteMembers() {
    return this.member.role === 'owner';
  }

  canCreateChallenges() {
    return ['owner', 'admin'].includes(this.member.role);
  }

  canLeaveGuild() {
    return this.member.role !== 'owner';
  }

  canTransferOwnership() {
    return this.member.role === 'owner';
  }
}

// Middleware de autorización
async function authorizeGuildAction(req, res, next) {
  const { guildId } = req.params;
  const userId = req.user.id;

  const member = await GuildMember.findOne({
    where: { guild_id: guildId, user_id: userId }
  });

  if (!member) {
    return res.status(403).json({ error: 'You are not a member of this guild' });
  }

  const guild = await Guild.findByPk(guildId);
  req.guildPermissions = new GuildPermissions(guild, member);

  next();
}
```

---

## API Endpoints

### 1. Crear Gremio

**Endpoint**: `POST /api/guilds`

**Autenticación**: JWT requerido

**Request Body**:
```json
{
  "name": "The Productivity Warriors",
  "description": "A guild for productivity enthusiasts",
  "logo": "https://example.com/logo.png",
  "privacy": "public"
}
```

**Validaciones**:
- `name`: Requerido, único, 3-100 caracteres
- `description`: Opcional, máximo 1000 caracteres
- `logo`: Opcional, URL válida
- `privacy`: public o private (default: public)

**Response**: 201 Created
```json
{
  "guild": {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "name": "The Productivity Warriors",
    "description": "A guild for productivity enthusiasts",
    "logo": "https://example.com/logo.png",
    "privacy": "public",
    "owner": {
      "id": "660e8400-e29b-41d4-a716-446655440000",
      "username": "johndoe"
    },
    "level": 1,
    "totalXP": 0,
    "memberCount": 1,
    "createdAt": "2025-10-28T10:00:00Z"
  }
}
```

**Implementación**:
```javascript
async function createGuild(ownerId, guildData) {
  const { name, description, logo, privacy } = guildData;

  // 1. Validar nombre único
  const existingGuild = await Guild.findOne({ where: { name } });
  if (existingGuild) {
    throw new ConflictError('Guild name already exists');
  }

  // 2. Validar usuario no esté en más de 5 gremios
  const userGuildCount = await GuildMember.count({
    where: { user_id: ownerId }
  });
  if (userGuildCount >= 5) {
    throw new BadRequestError('User cannot join more than 5 guilds');
  }

  // 3. Crear gremio
  const guild = await Guild.create({
    name,
    description,
    logo,
    privacy,
    owner_id: ownerId,
    level: 1,
    total_xp: 0,
    member_count: 1
  });

  // 4. Crear miembro fundador
  await GuildMember.create({
    guild_id: guild.id,
    user_id: ownerId,
    role: 'owner',
    contribution_xp: 0
  });

  // 5. Crear actividad
  await activityService.create({
    userId: ownerId,
    type: 'guild_created',
    data: {
      guildId: guild.id,
      guildName: guild.name,
      guildLogo: guild.logo
    }
  });

  // 6. Desbloquear achievement "First Guild Created"
  await achievementService.unlock(ownerId, 'first-guild-created');

  return guild;
}
```

---

### 2. Obtener Detalles de Gremio

**Endpoint**: `GET /api/guilds/:guildId`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "guild": {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "name": "The Productivity Warriors",
    "description": "A guild for productivity enthusiasts",
    "logo": "https://example.com/logo.png",
    "privacy": "public",
    "owner": {
      "id": "660e8400-e29b-41d4-a716-446655440000",
      "username": "johndoe",
      "profilePicture": "https://example.com/avatar.jpg"
    },
    "level": 5,
    "totalXP": 15000,
    "memberCount": 25,
    "maxMembers": 50,
    "achievements": 12,
    "activeChallenges": 3,
    "createdAt": "2025-10-28T10:00:00Z",
    "userRole": "admin"
  }
}
```

---

### 3. Actualizar Gremio

**Endpoint**: `PUT /api/guilds/:guildId`

**Autenticación**: JWT requerido
**Autorización**: Owner o Admin

**Request Body**:
```json
{
  "name": "The Productivity Legends",
  "description": "Updated description",
  "logo": "https://example.com/new-logo.png",
  "privacy": "private"
}
```

**Response**: 200 OK

---

### 4. Eliminar Gremio

**Endpoint**: `DELETE /api/guilds/:guildId`

**Autenticación**: JWT requerido
**Autorización**: Owner únicamente

**Response**: 204 No Content

**Implementación**:
```javascript
async function deleteGuild(guildId, userId) {
  const guild = await Guild.findByPk(guildId);

  if (!guild) {
    throw new NotFoundError('Guild not found');
  }

  if (guild.owner_id !== userId) {
    throw new ForbiddenError('Only the guild owner can delete the guild');
  }

  // 1. Notificar a todos los miembros
  const members = await GuildMember.findAll({
    where: { guild_id: guildId }
  });

  for (const member of members) {
    if (member.user_id !== userId) {
      await notificationService.create({
        userId: member.user_id,
        type: 'guild_deleted',
        title: 'Guild disbanded',
        message: `${guild.name} has been disbanded by the owner`
      });
    }
  }

  // 2. Eliminar gremio (cascade delete maneja tablas relacionadas)
  await guild.destroy();

  return { success: true };
}
```

---

### 5. Invitar Miembro al Gremio

**Endpoint**: `POST /api/guilds/:guildId/invite`

**Autenticación**: JWT requerido
**Autorización**: Owner o Admin

**Request Body**:
```json
{
  "userId": "770e8400-e29b-41d4-a716-446655440000",
  "message": "Join our awesome guild!"
}
```

**Response**: 201 Created
```json
{
  "invitation": {
    "id": "880e8400-e29b-41d4-a716-446655440000",
    "guildId": "550e8400-e29b-41d4-a716-446655440000",
    "userId": "770e8400-e29b-41d4-a716-446655440000",
    "status": "pending",
    "createdAt": "2025-10-28T10:00:00Z"
  }
}
```

**Implementación**:
```javascript
async function inviteMember(guildId, inviterId, userId, message) {
  // 1. Verificar permisos del invitador
  const inviterMember = await GuildMember.findOne({
    where: { guild_id: guildId, user_id: inviterId }
  });

  if (!inviterMember || !['owner', 'admin'].includes(inviterMember.role)) {
    throw new ForbiddenError('Only owners and admins can invite members');
  }

  // 2. Verificar que el usuario existe
  const user = await User.findByPk(userId);
  if (!user) {
    throw new NotFoundError('User not found');
  }

  // 3. Verificar que no es ya miembro
  const existingMember = await GuildMember.findOne({
    where: { guild_id: guildId, user_id: userId }
  });

  if (existingMember) {
    throw new ConflictError('User is already a member of this guild');
  }

  // 4. Verificar que no hay invitación pendiente
  const existingInvitation = await GuildInvitation.findOne({
    where: {
      guild_id: guildId,
      user_id: userId,
      status: 'pending'
    }
  });

  if (existingInvitation) {
    throw new ConflictError('Invitation already pending');
  }

  // 5. Verificar que el gremio no está lleno
  const guild = await Guild.findByPk(guildId);
  if (guild.member_count >= guild.max_members) {
    throw new BadRequestError('Guild is full');
  }

  // 6. Crear invitación
  const invitation = await GuildInvitation.create({
    guild_id: guildId,
    user_id: userId,
    invited_by: inviterId,
    message,
    status: 'pending'
  });

  // 7. Crear notificación
  await notificationService.create({
    userId: userId,
    type: 'guild_invitation',
    title: 'Guild invitation',
    message: `You've been invited to join ${guild.name}`,
    data: {
      invitationId: invitation.id,
      guildId: guild.id,
      guildName: guild.name,
      guildLogo: guild.logo,
      invitedBy: inviterId
    }
  });

  return invitation;
}
```

---

### 6. Unirse al Gremio (Aceptar Invitación)

**Endpoint**: `POST /api/guilds/:guildId/join`

**Autenticación**: JWT requerido

**Request Body**:
```json
{
  "invitationId": "880e8400-e29b-41d4-a716-446655440000"
}
```

**Response**: 200 OK
```json
{
  "member": {
    "id": "990e8400-e29b-41d4-a716-446655440000",
    "guildId": "550e8400-e29b-41d4-a716-446655440000",
    "userId": "770e8400-e29b-41d4-a716-446655440000",
    "role": "member",
    "joinedAt": "2025-10-28T10:00:00Z"
  }
}
```

**Implementación**:
```javascript
async function joinGuild(userId, guildId, invitationId) {
  // 1. Verificar invitación
  const invitation = await GuildInvitation.findOne({
    where: {
      id: invitationId,
      guild_id: guildId,
      user_id: userId,
      status: 'pending'
    }
  });

  if (!invitation) {
    throw new NotFoundError('Invitation not found or already processed');
  }

  // 2. Verificar que el gremio no está lleno
  const guild = await Guild.findByPk(guildId);
  if (guild.member_count >= guild.max_members) {
    throw new BadRequestError('Guild is full');
  }

  // 3. Crear miembro
  const member = await GuildMember.create({
    guild_id: guildId,
    user_id: userId,
    role: 'member',
    contribution_xp: 0
  });

  // 4. Actualizar invitación
  invitation.status = 'accepted';
  await invitation.save();

  // 5. Incrementar member_count
  guild.member_count += 1;
  await guild.save();

  // 6. Crear actividad
  await activityService.create({
    userId: userId,
    type: 'guild_joined',
    data: {
      guildId: guild.id,
      guildName: guild.name,
      guildLogo: guild.logo
    }
  });

  // 7. Notificar a otros miembros
  const members = await GuildMember.findAll({
    where: { guild_id: guildId }
  });

  for (const m of members) {
    if (m.user_id !== userId) {
      await notificationService.create({
        userId: m.user_id,
        type: 'guild_member_joined',
        title: 'New guild member',
        message: `${user.username} joined ${guild.name}`
      });
    }
  }

  // 8. Desbloquear achievement "First Guild Joined"
  await achievementService.unlock(userId, 'first-guild-joined');

  return member;
}
```

---

### 7. Salir del Gremio

**Endpoint**: `DELETE /api/guilds/:guildId/leave`

**Autenticación**: JWT requerido
**Restricción**: Owner no puede salir sin transferir ownership

**Response**: 204 No Content

---

### 8. Expulsar Miembro del Gremio

**Endpoint**: `DELETE /api/guilds/:guildId/members/:userId`

**Autenticación**: JWT requerido
**Autorización**: Owner o Admin

**Response**: 204 No Content

---

### 9. Actualizar Rol de Miembro

**Endpoint**: `PUT /api/guilds/:guildId/members/:userId/role`

**Autenticación**: JWT requerido
**Autorización**: Owner únicamente

**Request Body**:
```json
{
  "role": "admin"
}
```

**Response**: 200 OK

---

### 10. Obtener Miembros del Gremio

**Endpoint**: `GET /api/guilds/:guildId/members?page=1&limit=20&sort=contribution`

**Autenticación**: JWT requerido

**Query Parameters**:
- `page`: Número de página (default: 1)
- `limit`: Resultados por página (default: 20)
- `sort`: contribution, joined, active (default: contribution)

**Response**: 200 OK
```json
{
  "members": [
    {
      "id": "660e8400-e29b-41d4-a716-446655440000",
      "username": "johndoe",
      "profilePicture": "https://example.com/avatar.jpg",
      "role": "owner",
      "level": 25,
      "contributionXP": 5000,
      "joinedAt": "2025-10-28T10:00:00Z",
      "lastActiveAt": "2025-10-28T15:00:00Z"
    }
  ],
  "total": 25,
  "page": 1,
  "totalPages": 2
}
```

---

### 11. Obtener Leaderboard del Gremio

**Endpoint**: `GET /api/guilds/:guildId/leaderboard?period=week`

**Autenticación**: JWT requerido

**Query Parameters**:
- `period`: week, month, alltime (default: week)

**Response**: 200 OK
```json
{
  "leaderboard": [
    {
      "rank": 1,
      "user": {
        "id": "660e8400-e29b-41d4-a716-446655440000",
        "username": "johndoe",
        "profilePicture": "https://example.com/avatar.jpg",
        "level": 25
      },
      "xp": 5000,
      "tasksCompleted": 150,
      "achievementsUnlocked": 12
    }
  ],
  "period": "week",
  "userRank": 3
}
```

**Implementación**: Ver sección [Leaderboards de Gremio](#leaderboards-de-gremio)

---

### 12. Crear Desafío de Gremio

**Endpoint**: `POST /api/guilds/:guildId/challenges`

**Autenticación**: JWT requerido
**Autorización**: Owner o Admin

**Request Body**:
```json
{
  "name": "Complete 100 tasks together",
  "description": "All guild members work together to complete 100 tasks",
  "goalType": "tasks_completed",
  "goalTarget": 100,
  "reward": {
    "xp": 500,
    "coins": 1000,
    "achievementId": null
  },
  "startDate": "2025-10-28T00:00:00Z",
  "endDate": "2025-11-04T23:59:59Z"
}
```

**Response**: 201 Created

**Implementación**: Ver sección [Sistema de Desafíos](#sistema-de-desafíos-de-gremio)

---

### 13. Obtener Desafíos del Gremio

**Endpoint**: `GET /api/guilds/:guildId/challenges?status=active`

**Autenticación**: JWT requerido

**Query Parameters**:
- `status`: active, completed, failed (default: active)

**Response**: 200 OK
```json
{
  "challenges": [
    {
      "id": "aa0e8400-e29b-41d4-a716-446655440000",
      "name": "Complete 100 tasks together",
      "description": "All guild members work together",
      "goalType": "tasks_completed",
      "goalTarget": 100,
      "currentProgress": 45,
      "progressPercentage": 45,
      "reward": {
        "xp": 500,
        "coins": 1000
      },
      "status": "active",
      "startDate": "2025-10-28T00:00:00Z",
      "endDate": "2025-11-04T23:59:59Z",
      "daysRemaining": 6,
      "createdBy": {
        "id": "660e8400-e29b-41d4-a716-446655440000",
        "username": "johndoe"
      }
    }
  ],
  "total": 1
}
```

---

### 14. Obtener Logros del Gremio

**Endpoint**: `GET /api/guilds/:guildId/achievements`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "achievements": [
    {
      "id": "bb0e8400-e29b-41d4-a716-446655440000",
      "name": "First 10 Members",
      "description": "Reach 10 guild members",
      "icon": "https://example.com/achievement.png",
      "rarity": "common",
      "unlockedAt": "2025-10-28T10:00:00Z"
    }
  ],
  "total": 12,
  "unlockedCount": 12,
  "totalAvailable": 20
}
```

---

## Sistema de Desafíos de Gremio

### Tipos de Desafíos

| Goal Type | Descripción | Ejemplo |
|-----------|-------------|---------|
| `tasks_completed` | Completar N tareas colectivamente | "Complete 100 tasks together" |
| `xp_earned` | Ganar N XP colectivamente | "Earn 10,000 XP as a guild" |
| `achievements_unlocked` | Desbloquear N achievements | "Unlock 50 achievements together" |

### Ciclo de Vida de un Desafío

```
┌──────────────┐
│   CREATED    │
│  (active)    │
└──────┬───────┘
       │
       │ Members contribute
       │ (tasks, XP, achievements)
       │
       ▼
┌──────────────┐        ┌──────────────┐
│  IN PROGRESS │   →    │   COMPLETED  │
│   (active)   │        │              │
└──────┬───────┘        └──────┬───────┘
       │                       │
       │ End date reached      │ Distribute rewards
       │ without completion    │
       │                       ▼
       ▼                ┌──────────────┐
┌──────────────┐       │   REWARDS    │
│    FAILED    │       │  DISTRIBUTED │
│              │       │              │
└──────────────┘       └──────────────┘
```

### Tracking de Progreso

El progreso de los desafíos se actualiza automáticamente mediante event hooks:

```javascript
// Event Hook: Cuando usuario completa una tarea
async function onTaskCompleted(userId, taskId) {
  // 1. Encontrar gremios del usuario
  const userGuilds = await GuildMember.findAll({
    where: { user_id: userId }
  });

  // 2. Para cada gremio, verificar desafíos activos
  for (const membership of userGuilds) {
    const activeChallenges = await GuildChallenge.findAll({
      where: {
        guild_id: membership.guild_id,
        goal_type: 'tasks_completed',
        status: 'active',
        end_date: { [Op.gt]: new Date() }
      }
    });

    // 3. Incrementar progreso
    for (const challenge of activeChallenges) {
      challenge.current_progress += 1;

      // 4. Verificar si se completó
      if (challenge.current_progress >= challenge.goal_target) {
        challenge.status = 'completed';
        await completeChallengeRewards(challenge);
      }

      await challenge.save();
    }
  }

  // 5. Actualizar contribution_xp del miembro
  await updateMemberContribution(userId, membership.guild_id);
}

// Distribuir recompensas
async function completeChallengeRewards(challenge) {
  // 1. Obtener todos los miembros del gremio
  const members = await GuildMember.findAll({
    where: { guild_id: challenge.guild_id }
  });

  // 2. Distribuir recompensas a cada miembro
  for (const member of members) {
    // XP y coins
    if (challenge.reward_xp > 0) {
      await userService.addXP(member.user_id, challenge.reward_xp);
    }

    if (challenge.reward_coins > 0) {
      await userService.addCoins(member.user_id, challenge.reward_coins);
    }

    // Achievement (si hay)
    if (challenge.reward_achievement_id) {
      await achievementService.unlock(member.user_id, challenge.reward_achievement_id);
    }

    // Notificación
    await notificationService.create({
      userId: member.user_id,
      type: 'guild_challenge_completed',
      title: 'Guild challenge completed!',
      message: `Your guild completed "${challenge.name}"`,
      data: {
        challengeId: challenge.id,
        rewards: {
          xp: challenge.reward_xp,
          coins: challenge.reward_coins
        }
      }
    });
  }

  // 3. Desbloquear achievement de gremio
  await unlockGuildAchievement(challenge.guild_id, 'first-challenge-completed');

  // 4. Crear actividad
  await activityService.create({
    userId: challenge.created_by,
    type: 'guild_challenge_completed',
    data: {
      guildId: challenge.guild_id,
      challengeName: challenge.name
    }
  });
}
```

### Cron Job: Verificar Desafíos Expirados

```javascript
// Ejecutar cada hora
cron.schedule('0 * * * *', async () => {
  const expiredChallenges = await GuildChallenge.findAll({
    where: {
      status: 'active',
      end_date: { [Op.lt]: new Date() }
    }
  });

  for (const challenge of expiredChallenges) {
    challenge.status = 'failed';
    await challenge.save();

    // Notificar a miembros
    const members = await GuildMember.findAll({
      where: { guild_id: challenge.guild_id }
    });

    for (const member of members) {
      await notificationService.create({
        userId: member.user_id,
        type: 'guild_challenge_failed',
        title: 'Guild challenge failed',
        message: `Challenge "${challenge.name}" expired without completion`
      });
    }
  }
});
```

---

## Leaderboards de Gremio

### Tipos de Leaderboards

1. **Contribution Leaderboard**: Ranking por XP aportado al gremio
2. **Activity Leaderboard**: Ranking por tareas completadas
3. **Achievement Leaderboard**: Ranking por achievements desbloqueados

### Implementación con Cache

```javascript
async function getGuildLeaderboard(guildId, period = 'week', limit = 50) {
  const cacheKey = `leaderboard:guild:${guildId}:${period}`;

  // 1. Verificar cache (5 minutos TTL)
  const cached = await redis.get(cacheKey);
  if (cached) return JSON.parse(cached);

  // 2. Determinar fecha de inicio según período
  let startDate;
  switch (period) {
    case 'week':
      startDate = new Date(Date.now() - 7 * 24 * 60 * 60 * 1000);
      break;
    case 'month':
      startDate = new Date(Date.now() - 30 * 24 * 60 * 60 * 1000);
      break;
    case 'alltime':
    default:
      startDate = new Date(0); // Desde el principio
  }

  // 3. Query leaderboard
  const leaderboard = await sequelize.query(`
    SELECT
      u.id,
      u.username,
      u.profile_picture,
      u.level,
      COALESCE(SUM(uh.xp_earned), 0) as xp,
      COALESCE(COUNT(DISTINCT th.id), 0) as tasks_completed,
      COALESCE(COUNT(DISTINCT uah.id), 0) as achievements_unlocked,
      ROW_NUMBER() OVER (ORDER BY COALESCE(SUM(uh.xp_earned), 0) DESC) as rank
    FROM guild_members gm
    JOIN users u ON gm.user_id = u.id
    LEFT JOIN user_history uh ON u.id = uh.user_id
      AND uh.action = 'xp_earned'
      AND uh.created_at >= :startDate
    LEFT JOIN task_history th ON u.id = th.user_id
      AND th.status = 'completed'
      AND th.completed_at >= :startDate
    LEFT JOIN user_achievements uah ON u.id = uah.user_id
      AND uah.unlocked_at >= :startDate
    WHERE gm.guild_id = :guildId
    GROUP BY u.id, u.username, u.profile_picture, u.level
    ORDER BY xp DESC
    LIMIT :limit
  `, {
    replacements: { guildId, startDate, limit },
    type: QueryTypes.SELECT
  });

  const result = {
    leaderboard: leaderboard.map(entry => ({
      rank: entry.rank,
      user: {
        id: entry.id,
        username: entry.username,
        profilePicture: entry.profile_picture,
        level: entry.level
      },
      xp: parseInt(entry.xp),
      tasksCompleted: parseInt(entry.tasks_completed),
      achievementsUnlocked: parseInt(entry.achievements_unlocked)
    })),
    period
  };

  // 4. Guardar en cache (5 minutos)
  await redis.setex(cacheKey, 300, JSON.stringify(result));

  return result;
}

// Invalidar cache cuando hay nueva actividad
async function invalidateGuildLeaderboard(guildId) {
  await redis.del(`leaderboard:guild:${guildId}:week`);
  await redis.del(`leaderboard:guild:${guildId}:month`);
  await redis.del(`leaderboard:guild:${guildId}:alltime`);
}
```

---

## Logros Colaborativos

### Guild Achievements

| Achievement | Criterio | Recompensa |
|-------------|----------|------------|
| First Guild Created | Crear un gremio | 100 XP |
| First 10 Members | Alcanzar 10 miembros | 200 XP, badge |
| First 25 Members | Alcanzar 25 miembros | 500 XP, badge |
| First 50 Members | Alcanzar 50 miembros | 1000 XP, badge especial |
| First Challenge Completed | Completar primer desafío | 300 XP |
| 10 Challenges Completed | Completar 10 desafíos | 1000 XP |
| Guild Level 5 | Alcanzar nivel 5 de gremio | 500 XP |
| Guild Level 10 | Alcanzar nivel 10 de gremio | 1500 XP |
| Active Community | 80%+ miembros activos (7 días) | 800 XP |

### Sistema de Niveles de Gremio

```javascript
// Calcular nivel del gremio basado en total_xp
function calculateGuildLevel(totalXP) {
  // Fórmula: level = floor(sqrt(totalXP / 1000))
  return Math.floor(Math.sqrt(totalXP / 1000)) + 1;
}

// Actualizar nivel del gremio
async function updateGuildLevel(guildId) {
  const guild = await Guild.findByPk(guildId);
  const newLevel = calculateGuildLevel(guild.total_xp);

  if (newLevel > guild.level) {
    const oldLevel = guild.level;
    guild.level = newLevel;
    await guild.save();

    // Desbloquear achievements de nivel
    if (newLevel === 5) {
      await unlockGuildAchievement(guildId, 'guild-level-5');
    } else if (newLevel === 10) {
      await unlockGuildAchievement(guildId, 'guild-level-10');
    }

    // Notificar a todos los miembros
    const members = await GuildMember.findAll({
      where: { guild_id: guildId }
    });

    for (const member of members) {
      await notificationService.create({
        userId: member.user_id,
        type: 'guild_level_up',
        title: 'Guild leveled up!',
        message: `${guild.name} reached level ${newLevel}!`,
        data: {
          guildId: guild.id,
          oldLevel,
          newLevel
        }
      });
    }
  }
}

// Event Hook: Actualizar XP del gremio cuando miembro gana XP
async function onMemberEarnedXP(userId, xpAmount) {
  const memberships = await GuildMember.findAll({
    where: { user_id: userId }
  });

  for (const membership of memberships) {
    // Actualizar contribution_xp del miembro
    membership.contribution_xp += xpAmount;
    await membership.save();

    // Actualizar total_xp del gremio
    const guild = await Guild.findByPk(membership.guild_id);
    guild.total_xp += xpAmount;
    await guild.save();

    // Verificar si subió de nivel
    await updateGuildLevel(guild.id);

    // Invalidar cache de leaderboard
    await invalidateGuildLeaderboard(guild.id);
  }
}
```

---

## Optimización y Rendimiento

### 1. Indexación

Ya cubierta en secciones de Base de Datos.

### 2. Caching

```javascript
// Cache keys
const CACHE_KEYS = {
  guildDetails: (id) => `guild:${id}`,
  guildMembers: (id, page) => `guild:${id}:members:page:${page}`,
  guildLeaderboard: (id, period) => `leaderboard:guild:${id}:${period}`,
  guildChallenges: (id, status) => `guild:${id}:challenges:${status}`,
  userGuilds: (userId) => `user:${userId}:guilds`
};

// TTLs
const CACHE_TTL = {
  guildDetails: 600,      // 10 minutos
  guildMembers: 300,      // 5 minutos
  guildLeaderboard: 300,  // 5 minutos
  guildChallenges: 60,    // 1 minuto
  userGuilds: 300         // 5 minutos
};
```

### 3. Paginación

Siempre implementar paginación para listas grandes:
- Miembros: 20 por página
- Desafíos: 10 por página
- Leaderboard: 50 por página

### 4. Denormalización Estratégica

```sql
-- En lugar de COUNT() en cada query:
-- Mantener member_count en guilds table
-- Actualizar con triggers o application code

ALTER TABLE guilds ADD COLUMN member_count INTEGER DEFAULT 1;

-- Trigger para incrementar
CREATE OR REPLACE FUNCTION increment_guild_member_count()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE guilds SET member_count = member_count + 1
  WHERE id = NEW.guild_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER guild_member_added
AFTER INSERT ON guild_members
FOR EACH ROW EXECUTE FUNCTION increment_guild_member_count();

-- Trigger para decrementar
CREATE OR REPLACE FUNCTION decrement_guild_member_count()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE guilds SET member_count = member_count - 1
  WHERE id = OLD.guild_id;
  RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER guild_member_removed
AFTER DELETE ON guild_members
FOR EACH ROW EXECUTE FUNCTION decrement_guild_member_count();
```

---

## Seguridad

### 1. Validación de Roles

```javascript
// Middleware
async function requireGuildRole(requiredRoles) {
  return async (req, res, next) => {
    const { guildId } = req.params;
    const userId = req.user.id;

    const member = await GuildMember.findOne({
      where: { guild_id: guildId, user_id: userId }
    });

    if (!member || !requiredRoles.includes(member.role)) {
      return res.status(403).json({
        error: 'Insufficient permissions'
      });
    }

    req.guildMember = member;
    next();
  };
}

// Uso
app.post('/api/guilds/:guildId/invite',
  authenticate,
  requireGuildRole(['owner', 'admin']),
  inviteMember
);
```

### 2. Rate Limiting

```javascript
// Limitar creación de gremios
const createGuildLimiter = rateLimit({
  windowMs: 24 * 60 * 60 * 1000, // 24 horas
  max: 3, // máximo 3 gremios por día
  message: 'Too many guilds created. Please try again tomorrow.'
});

app.post('/api/guilds', createGuildLimiter, createGuild);
```

### 3. Validación de Input

```javascript
const guildSchema = Joi.object({
  name: Joi.string().min(3).max(100).required(),
  description: Joi.string().max(1000).optional(),
  logo: Joi.string().uri().optional(),
  privacy: Joi.string().valid('public', 'private').default('public')
});
```

---

## Conclusión

El Sistema de Gremios proporciona una capa social colaborativa esencial para Gamilit. Esta documentación cubre:

✅ Arquitectura completa con 3 tablas principales
✅ Sistema de roles y permisos (Owner, Admin, Member)
✅ 14 API endpoints completamente especificados
✅ Sistema de desafíos con tracking automático
✅ Leaderboards con caching optimizado
✅ Logros colaborativos y sistema de niveles
✅ Optimizaciones de rendimiento
✅ Medidas de seguridad robustas

**Próximos Pasos**:
1. Implementar endpoints en Sprint 16
2. Integrar con sistema de achievements (EPIC-004)
3. Configurar cron jobs para desafíos expirados
4. Testing de carga con >100 gremios

---

**Versión**: 1.0
**Fecha**: 2025-10-28
**Mantenido por**: Backend Team
