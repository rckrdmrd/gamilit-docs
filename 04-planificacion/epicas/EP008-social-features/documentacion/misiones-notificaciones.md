# Sistema de Misiones y Notificaciones - Documentación Técnica

## Tabla de Contenidos

1. [Visión General](#visión-general)
2. [Sistema de Misiones](#sistema-de-misiones)
   - [Arquitectura](#arquitectura-de-misiones)
   - [Base de Datos](#base-de-datos-de-misiones)
   - [API Endpoints](#api-endpoints-de-misiones)
   - [Cron Jobs](#cron-jobs-para-renovación)
   - [Algoritmo de Generación](#algoritmo-de-generación-de-misiones)
3. [Sistema de Notificaciones](#sistema-de-notificaciones)
   - [Arquitectura WebSocket](#arquitectura-websocket)
   - [Base de Datos](#base-de-datos-de-notificaciones)
   - [API Endpoints](#api-endpoints-de-notificaciones)
   - [Eventos WebSocket](#eventos-websocket)
   - [Tipos de Notificaciones](#tipos-de-notificaciones)
4. [Integración y Flujos](#integración-y-flujos)
5. [Optimización y Rendimiento](#optimización-y-rendimiento)
6. [Seguridad](#seguridad)

---

## Visión General

Este documento cubre dos sistemas críticos para el engagement en Gamilit:

1. **Sistema de Misiones**: Genera y gestiona misiones diarias (3/día), semanales (5/semana) y especiales, con renovación automática vía cron jobs
2. **Sistema de Notificaciones**: Entrega notificaciones en tiempo real (<500ms) mediante WebSocket (Socket.IO) para todos los eventos sociales

### Objetivos

**Misiones**:
- Incrementar engagement diario mediante objetivos claros
- Recompensar participación consistente
- Proveer variedad de desafíos adaptados al usuario

**Notificaciones**:
- Informar eventos importantes en tiempo real
- Mantener usuarios conectados con actividad social
- Soportar múltiples tipos de notificaciones (achievements, friends, guilds, missions)

### Métricas Clave

**Misiones**:
- Mission Completion Rate: >60% para misiones diarias
- Daily Active Users engaging with missions: >50%
- Average time to complete mission: <2 horas

**Notificaciones**:
- Notification Delivery Latency: <500ms
- WebSocket Connection Uptime: >99.5%
- Notification Read Rate: >70%

---

## Sistema de Misiones

### Arquitectura de Misiones

```
┌─────────────────────────────────────────────────────────────┐
│                    Cron Scheduler                            │
│  - Daily Renewal (00:00 UTC)                                │
│  - Weekly Renewal (Monday 00:00 UTC)                        │
└───────────────┬─────────────────────────────────────────────┘
                │
                │ Triggers
                ▼
┌─────────────────────────────────────────────────────────────┐
│               Mission Generation Service                     │
│  - Generate daily missions (3 per user)                     │
│  - Generate weekly missions (5 per user)                    │
│  - Assign based on user level and history                   │
└───────────────┬─────────────────────────────────────────────┘
                │
                │ Creates
                ▼
┌─────────────────────────────────────────────────────────────┐
│                  PostgreSQL Database                         │
│  - missions (mission templates)                             │
│  - user_missions (assigned missions)                        │
└───────────────┬─────────────────────────────────────────────┘
                │
                │ Event Hooks
                ▼
┌─────────────────────────────────────────────────────────────┐
│               Progress Tracking Service                      │
│  - onTaskCompleted() → update progress                      │
│  - onXPEarned() → update progress                           │
│  - onAchievementUnlocked() → update progress                │
└───────────────┬─────────────────────────────────────────────┘
                │
                │ Completion
                ▼
┌─────────────────────────────────────────────────────────────┐
│                Reward Distribution Service                   │
│  - Distribute XP and coins                                  │
│  - Create notification                                       │
│  - Create activity                                           │
└─────────────────────────────────────────────────────────────┘
```

---

### Base de Datos de Misiones

#### Tabla: `missions` (Plantillas de Misiones)

```sql
CREATE TABLE missions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title VARCHAR(200) NOT NULL,
  description TEXT,
  type VARCHAR(20) NOT NULL, -- daily, weekly, special
  category VARCHAR(50) NOT NULL, -- tasks, xp, achievements, social
  difficulty VARCHAR(20) NOT NULL, -- easy, medium, hard
  goal_type VARCHAR(50) NOT NULL, -- tasks_completed, xp_earned, achievements_unlocked, friends_added
  goal_target INTEGER NOT NULL,
  reward_xp INTEGER DEFAULT 0,
  reward_coins INTEGER DEFAULT 0,
  min_user_level INTEGER DEFAULT 1, -- Nivel mínimo del usuario
  max_user_level INTEGER DEFAULT 100, -- Nivel máximo del usuario
  weight INTEGER DEFAULT 1, -- Peso para selección aleatoria
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW(),

  CONSTRAINT valid_mission_type CHECK (type IN ('daily', 'weekly', 'special')),
  CONSTRAINT valid_difficulty CHECK (difficulty IN ('easy', 'medium', 'hard')),
  CONSTRAINT valid_goal_target CHECK (goal_target > 0)
);

-- Índices
CREATE INDEX idx_missions_type ON missions(type);
CREATE INDEX idx_missions_difficulty ON missions(difficulty);
CREATE INDEX idx_missions_category ON missions(category);
CREATE INDEX idx_missions_level_range ON missions(min_user_level, max_user_level);
CREATE INDEX idx_missions_is_active ON missions(is_active);
```

**Ejemplos de Misiones**:

```sql
INSERT INTO missions (title, description, type, category, difficulty, goal_type, goal_target, reward_xp, reward_coins, min_user_level, max_user_level, weight) VALUES
-- Daily Easy
('Complete 3 tasks', 'Complete any 3 tasks today', 'daily', 'tasks', 'easy', 'tasks_completed', 3, 50, 50, 1, 100, 10),
('Earn 100 XP', 'Earn 100 XP from any source', 'daily', 'xp', 'easy', 'xp_earned', 100, 75, 75, 1, 100, 10),
('Login streak', 'Maintain your login streak', 'daily', 'engagement', 'easy', 'login_count', 1, 25, 25, 1, 100, 8),

-- Daily Medium
('Complete 5 tasks', 'Complete 5 tasks today', 'daily', 'tasks', 'medium', 'tasks_completed', 5, 150, 150, 5, 100, 8),
('Earn 300 XP', 'Earn 300 XP from any source', 'daily', 'xp', 'medium', 'xp_earned', 300, 200, 200, 5, 100, 7),
('Add 1 friend', 'Connect with a new friend', 'daily', 'social', 'medium', 'friends_added', 1, 100, 100, 1, 100, 5),

-- Daily Hard
('Complete 10 tasks', 'Complete 10 tasks today', 'daily', 'tasks', 'hard', 'tasks_completed', 10, 400, 300, 10, 100, 5),
('Earn 500 XP', 'Earn 500 XP from any source', 'daily', 'xp', 'hard', 'xp_earned', 500, 500, 400, 10, 100, 4),
('Unlock 1 achievement', 'Unlock any achievement', 'daily', 'achievements', 'hard', 'achievements_unlocked', 1, 300, 250, 5, 100, 3),

-- Weekly Easy
('Complete 20 tasks', 'Complete 20 tasks this week', 'weekly', 'tasks', 'easy', 'tasks_completed', 20, 300, 300, 1, 100, 10),
('Earn 1000 XP', 'Earn 1000 XP this week', 'weekly', 'xp', 'easy', 'xp_earned', 1000, 400, 400, 1, 100, 10),
('Maintain 5-day streak', 'Login 5 days in a row', 'weekly', 'engagement', 'easy', 'login_streak', 5, 500, 400, 1, 100, 8),

-- Weekly Medium
('Complete 40 tasks', 'Complete 40 tasks this week', 'weekly', 'tasks', 'medium', 'tasks_completed', 40, 800, 700, 5, 100, 7),
('Join a guild', 'Join or create a guild', 'weekly', 'social', 'medium', 'guilds_joined', 1, 600, 500, 1, 100, 5),
('Unlock 2 achievements', 'Unlock 2 achievements', 'weekly', 'achievements', 'medium', 'achievements_unlocked', 2, 700, 600, 5, 100, 6),

-- Weekly Hard
('Complete 60 tasks', 'Complete 60 tasks this week', 'weekly', 'tasks', 'hard', 'tasks_completed', 60, 1500, 1200, 10, 100, 4),
('Reach level milestone', 'Increase your level', 'weekly', 'progression', 'hard', 'level_gained', 1, 1000, 1000, 1, 100, 3),
('Complete guild challenge', 'Participate in guild challenge', 'weekly', 'social', 'hard', 'guild_challenges_completed', 1, 1200, 1000, 5, 100, 3);
```

#### Tabla: `user_missions` (Misiones Asignadas)

```sql
CREATE TABLE user_missions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  mission_id UUID NOT NULL REFERENCES missions(id),
  status VARCHAR(20) NOT NULL DEFAULT 'active', -- active, completed, expired
  current_progress INTEGER DEFAULT 0,
  goal_target INTEGER NOT NULL, -- Copiado de mission
  reward_xp INTEGER NOT NULL,
  reward_coins INTEGER NOT NULL,
  started_at TIMESTAMP,
  completed_at TIMESTAMP,
  expires_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW(),

  CONSTRAINT valid_user_mission_status CHECK (status IN ('active', 'completed', 'expired')),
  CONSTRAINT valid_progress CHECK (current_progress >= 0 AND current_progress <= goal_target)
);

-- Índices
CREATE INDEX idx_user_missions_user_id ON user_missions(user_id);
CREATE INDEX idx_user_missions_mission_id ON user_missions(mission_id);
CREATE INDEX idx_user_missions_status ON user_missions(status);
CREATE INDEX idx_user_missions_expires_at ON user_missions(expires_at);
CREATE INDEX idx_user_missions_user_status ON user_missions(user_id, status);
```

---

### API Endpoints de Misiones

#### 1. Obtener Misiones Diarias

**Endpoint**: `GET /api/missions/daily`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "missions": [
    {
      "id": "aa0e8400-e29b-41d4-a716-446655440000",
      "type": "daily",
      "title": "Complete 5 tasks today",
      "description": "Complete any 5 tasks to earn rewards",
      "category": "tasks",
      "difficulty": "medium",
      "progress": 2,
      "target": 5,
      "progressPercentage": 40,
      "reward": {
        "xp": 150,
        "coins": 150
      },
      "status": "active",
      "expiresAt": "2025-10-29T00:00:00Z",
      "timeRemaining": "8 hours"
    },
    {
      "id": "bb0e8400-e29b-41d4-a716-446655440000",
      "type": "daily",
      "title": "Earn 300 XP",
      "description": "Earn 300 XP from any source",
      "category": "xp",
      "difficulty": "medium",
      "progress": 150,
      "target": 300,
      "progressPercentage": 50,
      "reward": {
        "xp": 200,
        "coins": 200
      },
      "status": "active",
      "expiresAt": "2025-10-29T00:00:00Z",
      "timeRemaining": "8 hours"
    },
    {
      "id": "cc0e8400-e29b-41d4-a716-446655440000",
      "type": "daily",
      "title": "Add 1 friend",
      "description": "Connect with a new friend",
      "category": "social",
      "difficulty": "medium",
      "progress": 0,
      "target": 1,
      "progressPercentage": 0,
      "reward": {
        "xp": 100,
        "coins": 100
      },
      "status": "active",
      "expiresAt": "2025-10-29T00:00:00Z",
      "timeRemaining": "8 hours"
    }
  ],
  "nextRenewal": "2025-10-29T00:00:00Z"
}
```

**Implementación**:
```javascript
async function getDailyMissions(userId) {
  const now = new Date();

  const userMissions = await UserMission.findAll({
    where: {
      user_id: userId,
      expires_at: { [Op.gt]: now },
      status: { [Op.in]: ['active', 'completed'] }
    },
    include: [{
      model: Mission,
      where: { type: 'daily' }
    }],
    order: [['created_at', 'ASC']]
  });

  // Calcular tiempo restante
  const missionsWithTime = userMissions.map(um => {
    const expiresAt = new Date(um.expires_at);
    const timeRemaining = formatTimeRemaining(expiresAt - now);

    return {
      id: um.id,
      type: um.mission.type,
      title: um.mission.title,
      description: um.mission.description,
      category: um.mission.category,
      difficulty: um.mission.difficulty,
      progress: um.current_progress,
      target: um.goal_target,
      progressPercentage: Math.round((um.current_progress / um.goal_target) * 100),
      reward: {
        xp: um.reward_xp,
        coins: um.reward_coins
      },
      status: um.status,
      expiresAt: um.expires_at,
      timeRemaining
    };
  });

  // Calcular próxima renovación (mañana a las 00:00)
  const tomorrow = new Date(now);
  tomorrow.setDate(tomorrow.getDate() + 1);
  tomorrow.setHours(0, 0, 0, 0);

  return {
    missions: missionsWithTime,
    nextRenewal: tomorrow.toISOString()
  };
}

function formatTimeRemaining(milliseconds) {
  const hours = Math.floor(milliseconds / (1000 * 60 * 60));
  const minutes = Math.floor((milliseconds % (1000 * 60 * 60)) / (1000 * 60));

  if (hours > 24) {
    const days = Math.floor(hours / 24);
    return `${days} day${days > 1 ? 's' : ''}`;
  }

  if (hours > 0) {
    return `${hours} hour${hours > 1 ? 's' : ''}`;
  }

  return `${minutes} minute${minutes > 1 ? 's' : ''}`;
}
```

---

#### 2. Obtener Misiones Semanales

**Endpoint**: `GET /api/missions/weekly`

**Autenticación**: JWT requerido

**Response**: 200 OK (estructura similar a daily, con 5 misiones)

---

#### 3. Obtener Misiones Especiales

**Endpoint**: `GET /api/missions/special`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "missions": [
    {
      "id": "dd0e8400-e29b-41d4-a716-446655440000",
      "type": "special",
      "title": "Halloween Challenge 2025",
      "description": "Complete 10 spooky tasks during Halloween event",
      "category": "event",
      "difficulty": "hard",
      "progress": 5,
      "target": 10,
      "progressPercentage": 50,
      "reward": {
        "xp": 500,
        "coins": 300,
        "achievement": {
          "id": "ee0e8400-e29b-41d4-a716-446655440000",
          "name": "Halloween Hero",
          "icon": "https://example.com/halloween-badge.png"
        }
      },
      "status": "active",
      "eventName": "Halloween 2025",
      "expiresAt": "2025-10-31T23:59:59Z",
      "timeRemaining": "3 days"
    }
  ]
}
```

---

#### 4. Iniciar Misión

**Endpoint**: `POST /api/missions/:missionId/start`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "mission": {
    "id": "aa0e8400-e29b-41d4-a716-446655440000",
    "status": "active",
    "startedAt": "2025-10-28T10:00:00Z"
  }
}
```

**Implementación**:
```javascript
async function startMission(userId, userMissionId) {
  const userMission = await UserMission.findOne({
    where: {
      id: userMissionId,
      user_id: userId,
      status: 'active'
    }
  });

  if (!userMission) {
    throw new NotFoundError('Mission not found');
  }

  if (userMission.started_at) {
    throw new BadRequestError('Mission already started');
  }

  userMission.started_at = new Date();
  await userMission.save();

  return {
    mission: {
      id: userMission.id,
      status: userMission.status,
      startedAt: userMission.started_at
    }
  };
}
```

---

#### 5. Actualizar Progreso de Misión

**Endpoint**: `PUT /api/missions/:missionId/progress`

**Autenticación**: JWT requerido

**Request Body**:
```json
{
  "progress": 3
}
```

**Response**: 200 OK

**Nota**: Este endpoint generalmente es llamado internamente por event hooks, no directamente por el cliente.

---

#### 6. Completar Misión

**Endpoint**: `POST /api/missions/:missionId/complete`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "mission": {
    "id": "aa0e8400-e29b-41d4-a716-446655440000",
    "status": "completed",
    "completedAt": "2025-10-28T10:00:00Z"
  },
  "rewards": {
    "xp": 150,
    "coins": 150,
    "achievement": null
  },
  "newUserStats": {
    "xp": 5150,
    "level": 15,
    "coins": 2350
  }
}
```

**Implementación**:
```javascript
async function completeMission(userId, userMissionId) {
  const userMission = await UserMission.findOne({
    where: {
      id: userMissionId,
      user_id: userId,
      status: 'active'
    },
    include: [Mission]
  });

  if (!userMission) {
    throw new NotFoundError('Mission not found or already completed');
  }

  // Verificar que el progreso cumple el objetivo
  if (userMission.current_progress < userMission.goal_target) {
    throw new BadRequestError('Mission not yet completed');
  }

  // Marcar como completada
  userMission.status = 'completed';
  userMission.completed_at = new Date();
  await userMission.save();

  // Distribuir recompensas
  const user = await User.findByPk(userId);

  // XP
  if (userMission.reward_xp > 0) {
    await userService.addXP(userId, userMission.reward_xp);
  }

  // Coins
  if (userMission.reward_coins > 0) {
    await userService.addCoins(userId, userMission.reward_coins);
  }

  // Achievement (si hay)
  let achievement = null;
  if (userMission.mission.reward_achievement_id) {
    achievement = await achievementService.unlock(
      userId,
      userMission.mission.reward_achievement_id
    );
  }

  // Crear notificación
  await notificationService.create({
    userId: userId,
    type: 'mission_completed',
    title: 'Mission completed!',
    message: `You completed "${userMission.mission.title}"`,
    data: {
      missionId: userMission.id,
      rewards: {
        xp: userMission.reward_xp,
        coins: userMission.reward_coins
      }
    }
  });

  // Crear actividad
  await activityService.create({
    userId: userId,
    type: 'mission_completed',
    data: {
      missionId: userMission.id,
      missionTitle: userMission.mission.title,
      difficulty: userMission.mission.difficulty,
      reward: {
        xp: userMission.reward_xp,
        coins: userMission.reward_coins
      }
    }
  });

  // Obtener stats actualizados del usuario
  await user.reload();

  return {
    mission: {
      id: userMission.id,
      status: userMission.status,
      completedAt: userMission.completed_at
    },
    rewards: {
      xp: userMission.reward_xp,
      coins: userMission.reward_coins,
      achievement: achievement
    },
    newUserStats: {
      xp: user.xp,
      level: user.level,
      coins: user.coins
    }
  };
}
```

---

#### 7. Obtener Historial de Misiones

**Endpoint**: `GET /api/missions/history?page=1&limit=20&type=daily`

**Autenticación**: JWT requerido

**Query Parameters**:
- `page`: Página (default: 1)
- `limit`: Resultados por página (default: 20)
- `type`: daily, weekly, special, all (default: all)
- `status`: completed, expired (default: completed)

**Response**: 200 OK
```json
{
  "history": [
    {
      "id": "aa0e8400-e29b-41d4-a716-446655440000",
      "title": "Complete 5 tasks today",
      "type": "daily",
      "difficulty": "medium",
      "status": "completed",
      "completedAt": "2025-10-27T15:30:00Z",
      "reward": {
        "xp": 150,
        "coins": 150
      }
    }
  ],
  "stats": {
    "totalCompleted": 45,
    "dailyCompleted": 30,
    "weeklyCompleted": 12,
    "specialCompleted": 3,
    "completionRate": 0.75,
    "totalXPEarned": 6750,
    "totalCoinsEarned": 6200
  },
  "page": 1,
  "totalPages": 3
}
```

---

#### 8. Crear Misión Especial (Admin)

**Endpoint**: `POST /api/admin/missions`

**Autenticación**: JWT requerido
**Autorización**: Admin role

**Request Body**:
```json
{
  "type": "special",
  "title": "New Year Challenge 2026",
  "description": "Complete 20 tasks during New Year event",
  "category": "event",
  "difficulty": "medium",
  "goalType": "tasks_completed",
  "goalTarget": 20,
  "reward": {
    "xp": 1000,
    "coins": 800,
    "achievementId": "ff0e8400-e29b-41d4-a716-446655440000"
  },
  "eventName": "New Year 2026",
  "startDate": "2025-12-31T00:00:00Z",
  "endDate": "2026-01-07T23:59:59Z",
  "assignToAllUsers": true
}
```

**Response**: 201 Created

**Implementación**:
```javascript
async function createSpecialMission(adminId, missionData) {
  // Verificar que el usuario es admin
  const admin = await User.findByPk(adminId);
  if (admin.role !== 'admin') {
    throw new ForbiddenError('Admin access required');
  }

  // Crear plantilla de misión
  const mission = await Mission.create({
    title: missionData.title,
    description: missionData.description,
    type: 'special',
    category: missionData.category,
    difficulty: missionData.difficulty,
    goal_type: missionData.goalType,
    goal_target: missionData.goalTarget,
    reward_xp: missionData.reward.xp,
    reward_coins: missionData.reward.coins,
    is_active: true
  });

  // Si assignToAllUsers es true, asignar a todos los usuarios
  if (missionData.assignToAllUsers) {
    const users = await User.findAll({
      attributes: ['id'],
      where: { is_active: true }
    });

    const userMissions = users.map(user => ({
      user_id: user.id,
      mission_id: mission.id,
      status: 'active',
      current_progress: 0,
      goal_target: missionData.goalTarget,
      reward_xp: missionData.reward.xp,
      reward_coins: missionData.reward.coins,
      expires_at: new Date(missionData.endDate)
    }));

    await UserMission.bulkCreate(userMissions);

    // Notificar a todos los usuarios
    for (const user of users) {
      await notificationService.create({
        userId: user.id,
        type: 'special_mission_available',
        title: 'New special mission!',
        message: `${missionData.title} is now available`,
        data: {
          missionId: mission.id,
          eventName: missionData.eventName
        }
      });
    }
  }

  return mission;
}
```

---

### Cron Jobs para Renovación

#### 1. Renovación Diaria de Misiones

**Schedule**: `0 0 * * *` (Todos los días a medianoche UTC)

**Implementación**:
```javascript
const cron = require('node-cron');
const Redis = require('ioredis');
const redis = new Redis();

// Cron job para renovación diaria
cron.schedule('0 0 * * *', async () => {
  console.log('[CRON] Starting daily mission renewal...');

  // 1. Adquirir lock distribuido (prevenir ejecuciones duplicadas)
  const lockKey = 'cron:daily-mission-renewal';
  const lockTTL = 600; // 10 minutos
  const lockAcquired = await redis.set(lockKey, 'locked', 'EX', lockTTL, 'NX');

  if (!lockAcquired) {
    console.log('[CRON] Daily mission renewal already running, skipping...');
    return;
  }

  try {
    // 2. Obtener todos los usuarios activos
    const users = await User.findAll({
      where: { is_active: true },
      attributes: ['id', 'level']
    });

    console.log(`[CRON] Renewing daily missions for ${users.length} users...`);

    let successCount = 0;
    let errorCount = 0;

    // 3. Para cada usuario, renovar misiones
    for (const user of users) {
      try {
        // Archivar misiones expiradas
        await UserMission.update(
          { status: 'expired' },
          {
            where: {
              user_id: user.id,
              status: 'active',
              expires_at: { [Op.lt]: new Date() }
            }
          }
        );

        // Generar 3 nuevas misiones diarias
        await generateDailyMissions(user.id, user.level);

        // Notificar usuario
        await notificationService.create({
          userId: user.id,
          type: 'daily_missions_renewed',
          title: 'New daily missions available!',
          message: '3 new daily missions are ready for you',
          data: {
            renewalDate: new Date().toISOString()
          }
        });

        successCount++;
      } catch (error) {
        console.error(`[CRON] Error renewing missions for user ${user.id}:`, error);
        errorCount++;
      }
    }

    console.log(`[CRON] Daily mission renewal completed. Success: ${successCount}, Errors: ${errorCount}`);

  } catch (error) {
    console.error('[CRON] Daily mission renewal failed:', error);
  } finally {
    // 4. Liberar lock
    await redis.del(lockKey);
  }
}, {
  timezone: 'UTC'
});

// Función para generar misiones diarias
async function generateDailyMissions(userId, userLevel) {
  // 1. Obtener historial de misiones recientes (últimos 7 días)
  const recentMissions = await UserMission.findAll({
    where: {
      user_id: userId,
      created_at: {
        [Op.gte]: new Date(Date.now() - 7 * 24 * 60 * 60 * 1000)
      }
    },
    attributes: ['mission_id']
  });

  const recentMissionIds = recentMissions.map(um => um.mission_id);

  // 2. Seleccionar pool de misiones según nivel del usuario
  const missionPool = await Mission.findAll({
    where: {
      type: 'daily',
      is_active: true,
      min_user_level: { [Op.lte]: userLevel },
      max_user_level: { [Op.gte]: userLevel },
      id: { [Op.notIn]: recentMissionIds.length > 0 ? recentMissionIds : [null] }
    }
  });

  if (missionPool.length < 3) {
    throw new Error('Not enough missions in pool');
  }

  // 3. Distribución de dificultad: 60% Easy, 30% Medium, 10% Hard
  const easyMissions = missionPool.filter(m => m.difficulty === 'easy');
  const mediumMissions = missionPool.filter(m => m.difficulty === 'medium');
  const hardMissions = missionPool.filter(m => m.difficulty === 'hard');

  const selectedMissions = [];

  // Seleccionar 1 Easy (60% probabilidad) o Medium (30%) o Hard (10%)
  const rand1 = Math.random();
  if (rand1 < 0.6 && easyMissions.length > 0) {
    selectedMissions.push(selectRandom(easyMissions));
  } else if (rand1 < 0.9 && mediumMissions.length > 0) {
    selectedMissions.push(selectRandom(mediumMissions));
  } else if (hardMissions.length > 0) {
    selectedMissions.push(selectRandom(hardMissions));
  } else {
    selectedMissions.push(selectRandom(missionPool));
  }

  // Seleccionar 2 más asegurando variedad
  const remaining = missionPool.filter(m => !selectedMissions.find(sm => sm.id === m.id));
  selectedMissions.push(selectRandom(remaining));

  const remaining2 = remaining.filter(m => !selectedMissions.find(sm => sm.id === m.id));
  selectedMissions.push(selectRandom(remaining2));

  // 4. Crear user_missions
  const expiresAt = new Date();
  expiresAt.setDate(expiresAt.getDate() + 1);
  expiresAt.setHours(0, 0, 0, 0);

  const userMissions = selectedMissions.map(mission => ({
    user_id: userId,
    mission_id: mission.id,
    status: 'active',
    current_progress: 0,
    goal_target: mission.goal_target,
    reward_xp: mission.reward_xp,
    reward_coins: mission.reward_coins,
    expires_at: expiresAt
  }));

  await UserMission.bulkCreate(userMissions);

  return userMissions;
}

function selectRandom(array) {
  return array[Math.floor(Math.random() * array.length)];
}
```

---

#### 2. Renovación Semanal de Misiones

**Schedule**: `0 0 * * 1` (Todos los lunes a medianoche UTC)

**Implementación**: Similar a diaria, pero:
- Genera 5 misiones semanales
- Expira en 7 días (próximo lunes)
- Distribución de dificultad: 40% Easy, 40% Medium, 20% Hard

```javascript
cron.schedule('0 0 * * 1', async () => {
  console.log('[CRON] Starting weekly mission renewal...');

  const lockKey = 'cron:weekly-mission-renewal';
  const lockTTL = 900; // 15 minutos
  const lockAcquired = await redis.set(lockKey, 'locked', 'EX', lockTTL, 'NX');

  if (!lockAcquired) {
    console.log('[CRON] Weekly mission renewal already running, skipping...');
    return;
  }

  try {
    const users = await User.findAll({
      where: { is_active: true },
      attributes: ['id', 'level']
    });

    console.log(`[CRON] Renewing weekly missions for ${users.length} users...`);

    for (const user of users) {
      try {
        // Archivar misiones semanales expiradas
        await UserMission.update(
          { status: 'expired' },
          {
            where: {
              user_id: user.id,
              status: 'active',
              expires_at: { [Op.lt]: new Date() }
            }
          }
        );

        // Generar 5 nuevas misiones semanales
        await generateWeeklyMissions(user.id, user.level);

        // Notificar usuario
        await notificationService.create({
          userId: user.id,
          type: 'weekly_missions_renewed',
          title: 'New weekly missions available!',
          message: '5 new weekly missions are ready for you',
          data: {
            renewalDate: new Date().toISOString()
          }
        });
      } catch (error) {
        console.error(`[CRON] Error renewing weekly missions for user ${user.id}:`, error);
      }
    }

    console.log('[CRON] Weekly mission renewal completed');

  } catch (error) {
    console.error('[CRON] Weekly mission renewal failed:', error);
  } finally {
    await redis.del(lockKey);
  }
}, {
  timezone: 'UTC'
});

async function generateWeeklyMissions(userId, userLevel) {
  // Similar a generateDailyMissions pero:
  // - Tipo: 'weekly'
  // - Cantidad: 5 misiones
  // - Expiración: 7 días (próximo lunes)
  // - Distribución: 40% Easy, 40% Medium, 20% Hard

  const recentMissions = await UserMission.findAll({
    where: {
      user_id: userId,
      created_at: {
        [Op.gte]: new Date(Date.now() - 30 * 24 * 60 * 60 * 1000) // últimos 30 días
      }
    },
    attributes: ['mission_id']
  });

  const recentMissionIds = recentMissions.map(um => um.mission_id);

  const missionPool = await Mission.findAll({
    where: {
      type: 'weekly',
      is_active: true,
      min_user_level: { [Op.lte]: userLevel },
      max_user_level: { [Op.gte]: userLevel },
      id: { [Op.notIn]: recentMissionIds.length > 0 ? recentMissionIds : [null] }
    }
  });

  if (missionPool.length < 5) {
    throw new Error('Not enough weekly missions in pool');
  }

  const easyMissions = missionPool.filter(m => m.difficulty === 'easy');
  const mediumMissions = missionPool.filter(m => m.difficulty === 'medium');
  const hardMissions = missionPool.filter(m => m.difficulty === 'hard');

  const selectedMissions = [];

  // 2 Easy (40%)
  if (easyMissions.length >= 2) {
    selectedMissions.push(selectRandom(easyMissions));
    const remaining = easyMissions.filter(m => !selectedMissions.find(sm => sm.id === m.id));
    selectedMissions.push(selectRandom(remaining));
  }

  // 2 Medium (40%)
  if (mediumMissions.length >= 2) {
    selectedMissions.push(selectRandom(mediumMissions));
    const remaining = mediumMissions.filter(m => !selectedMissions.find(sm => sm.id === m.id));
    selectedMissions.push(selectRandom(remaining));
  }

  // 1 Hard (20%)
  if (hardMissions.length >= 1) {
    selectedMissions.push(selectRandom(hardMissions));
  }

  // Si faltan, completar con lo que haya
  while (selectedMissions.length < 5) {
    const remaining = missionPool.filter(m => !selectedMissions.find(sm => sm.id === m.id));
    if (remaining.length === 0) break;
    selectedMissions.push(selectRandom(remaining));
  }

  // Calcular expiración (próximo lunes a las 00:00)
  const expiresAt = new Date();
  expiresAt.setDate(expiresAt.getDate() + 7);
  expiresAt.setHours(0, 0, 0, 0);

  const userMissions = selectedMissions.map(mission => ({
    user_id: userId,
    mission_id: mission.id,
    status: 'active',
    current_progress: 0,
    goal_target: mission.goal_target,
    reward_xp: mission.reward_xp,
    reward_coins: mission.reward_coins,
    expires_at: expiresAt
  }));

  await UserMission.bulkCreate(userMissions);

  return userMissions;
}
```

---

### Algoritmo de Generación de Misiones

**Criterios de Selección**:

1. **Nivel del Usuario**: Seleccionar misiones apropiadas para el nivel
   - `min_user_level <= userLevel <= max_user_level`

2. **Historial Reciente**: Evitar repetir misiones recientes
   - Excluir misiones completadas/asignadas en los últimos 7 días (diarias)
   - Excluir misiones completadas/asignadas en los últimos 30 días (semanales)

3. **Distribución de Dificultad**:
   - **Diarias**: 60% Easy, 30% Medium, 10% Hard
   - **Semanales**: 40% Easy, 40% Medium, 20% Hard

4. **Variedad de Categorías**: Asegurar diversidad
   - No más de 2 misiones de la misma categoría (tasks, xp, social, etc.)

5. **Peso de Probabilidad**: Usar campo `weight` para favorecer ciertas misiones

**Pseudocódigo**:
```
FUNCTION generateDailyMissions(userId, userLevel):
  1. recentMissions = getMissionsFromLast7Days(userId)
  2. missionPool = getMissionsWhere(
       type = 'daily',
       is_active = true,
       min_user_level <= userLevel,
       max_user_level >= userLevel,
       id NOT IN recentMissions
     )

  3. IF missionPool.length < 3:
       THROW 'Not enough missions'

  4. easyMissions = filter(missionPool, difficulty = 'easy')
  5. mediumMissions = filter(missionPool, difficulty = 'medium')
  6. hardMissions = filter(missionPool, difficulty = 'hard')

  7. selectedMissions = []

  8. # Select 3 missions with distribution
  9. FOR i = 1 TO 3:
       rand = random(0, 1)
       IF rand < 0.6 AND easyMissions not empty:
         mission = selectRandom(easyMissions)
       ELSE IF rand < 0.9 AND mediumMissions not empty:
         mission = selectRandom(mediumMissions)
       ELSE IF hardMissions not empty:
         mission = selectRandom(hardMissions)
       ELSE:
         mission = selectRandom(missionPool)

       selectedMissions.add(mission)
       missionPool.remove(mission)

  10. # Create user_missions
  11. expiresAt = tomorrow at 00:00
  12. FOR EACH mission IN selectedMissions:
        CREATE UserMission(
          user_id = userId,
          mission_id = mission.id,
          status = 'active',
          current_progress = 0,
          goal_target = mission.goal_target,
          reward_xp = mission.reward_xp,
          reward_coins = mission.reward_coins,
          expires_at = expiresAt
        )

  13. RETURN selectedMissions
```

---

## Sistema de Notificaciones

### Arquitectura WebSocket

```
┌─────────────────────────────────────────────────────────────┐
│                  Cliente (Frontend)                          │
│  - Socket.IO Client                                          │
│  - NotificationDropdown Component                            │
└───────────────┬─────────────────────────────────────────────┘
                │
                │ WebSocket Connection
                ▼
┌─────────────────────────────────────────────────────────────┐
│              Socket.IO Server (Backend)                      │
│  - Authentication Middleware                                 │
│  - Event Handlers                                            │
│  - Room Management                                           │
└───────────────┬─────────────────────────────────────────────┘
                │
                ├──► Redis Adapter (for scaling)
                │
                ▼
┌─────────────────────────────────────────────────────────────┐
│           Notification Service (Backend)                     │
│  - Create notification                                       │
│  - Emit WebSocket event                                      │
│  - Store in PostgreSQL                                       │
└───────────────┬─────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────┐
│                  PostgreSQL Database                         │
│  - notifications table                                       │
│  - user_notification_preferences table                       │
└─────────────────────────────────────────────────────────────┘
```

---

### Base de Datos de Notificaciones

#### Tabla: `notifications`

```sql
CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  type VARCHAR(50) NOT NULL, -- achievement, friend_request, guild_invitation, mission_completed, etc.
  title VARCHAR(200) NOT NULL,
  message TEXT NOT NULL,
  data JSONB, -- Datos adicionales específicos del tipo
  status VARCHAR(20) NOT NULL DEFAULT 'unread', -- unread, read
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  read_at TIMESTAMP,

  CONSTRAINT valid_notification_status CHECK (status IN ('unread', 'read'))
);

-- Índices
CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_status ON notifications(status);
CREATE INDEX idx_notifications_type ON notifications(type);
CREATE INDEX idx_notifications_created_at ON notifications(created_at DESC);
CREATE INDEX idx_notifications_user_status ON notifications(user_id, status);
```

#### Tabla: `user_notification_preferences`

```sql
CREATE TABLE user_notification_preferences (
  user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  achievements_in_app BOOLEAN DEFAULT true,
  achievements_email BOOLEAN DEFAULT false,
  achievements_push BOOLEAN DEFAULT false,
  friends_in_app BOOLEAN DEFAULT true,
  friends_email BOOLEAN DEFAULT false,
  friends_push BOOLEAN DEFAULT true,
  guilds_in_app BOOLEAN DEFAULT true,
  guilds_email BOOLEAN DEFAULT true,
  guilds_push BOOLEAN DEFAULT true,
  missions_in_app BOOLEAN DEFAULT true,
  missions_email BOOLEAN DEFAULT false,
  missions_push BOOLEAN DEFAULT false,
  system_in_app BOOLEAN DEFAULT true,
  system_email BOOLEAN DEFAULT true,
  system_push BOOLEAN DEFAULT false,
  quiet_hours_enabled BOOLEAN DEFAULT false,
  quiet_hours_start TIME, -- e.g., '22:00:00'
  quiet_hours_end TIME, -- e.g., '08:00:00'
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);
```

---

### API Endpoints de Notificaciones

#### 1. Obtener Historial de Notificaciones

**Endpoint**: `GET /api/notifications?page=1&limit=20&status=unread&type=friend_request`

**Autenticación**: JWT requerido

**Query Parameters**:
- `page`: Página (default: 1)
- `limit`: Resultados por página (default: 20, max: 100)
- `status`: all, read, unread (default: all)
- `type`: Filtrar por tipo (opcional)

**Response**: 200 OK
```json
{
  "notifications": [
    {
      "id": "aa0e8400-e29b-41d4-a716-446655440000",
      "type": "friend_request",
      "title": "New friend request",
      "message": "John Doe sent you a friend request",
      "data": {
        "userId": "bb0e8400-e29b-41d4-a716-446655440000",
        "username": "johndoe",
        "profilePicture": "https://example.com/avatar.jpg"
      },
      "status": "unread",
      "createdAt": "2025-10-28T10:00:00Z"
    },
    {
      "id": "cc0e8400-e29b-41d4-a716-446655440000",
      "type": "achievement_unlocked",
      "title": "Achievement unlocked!",
      "message": "You unlocked \"First Steps\" achievement",
      "data": {
        "achievementId": "dd0e8400-e29b-41d4-a716-446655440000",
        "achievementName": "First Steps",
        "achievementIcon": "https://example.com/achievement.png"
      },
      "status": "read",
      "createdAt": "2025-10-28T09:30:00Z",
      "readAt": "2025-10-28T09:35:00Z"
    }
  ],
  "total": 45,
  "unreadCount": 8,
  "page": 1,
  "totalPages": 3
}
```

---

#### 2. Marcar Notificación como Leída

**Endpoint**: `PUT /api/notifications/:notificationId/read`

**Autenticación**: JWT requerido

**Response**: 200 OK

**Implementación**:
```javascript
async function markNotificationAsRead(userId, notificationId) {
  const notification = await Notification.findOne({
    where: {
      id: notificationId,
      user_id: userId
    }
  });

  if (!notification) {
    throw new NotFoundError('Notification not found');
  }

  if (notification.status === 'read') {
    return notification; // Ya está leída
  }

  notification.status = 'read';
  notification.read_at = new Date();
  await notification.save();

  // Emitir evento WebSocket para actualizar UI en otros dispositivos
  io.to(`user:${userId}`).emit('notification:read', notificationId);

  return notification;
}
```

---

#### 3. Marcar Todas las Notificaciones como Leídas

**Endpoint**: `PUT /api/notifications/read-all`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "markedAsRead": 8
}
```

---

#### 4. Eliminar Notificación

**Endpoint**: `DELETE /api/notifications/:notificationId`

**Autenticación**: JWT requerido

**Response**: 204 No Content

---

#### 5. Obtener Preferencias de Notificación

**Endpoint**: `GET /api/notifications/preferences`

**Autenticación**: JWT requerido

**Response**: 200 OK
```json
{
  "preferences": {
    "achievements": {
      "inApp": true,
      "email": false,
      "push": false
    },
    "friends": {
      "inApp": true,
      "email": false,
      "push": true
    },
    "guilds": {
      "inApp": true,
      "email": true,
      "push": true
    },
    "missions": {
      "inApp": true,
      "email": false,
      "push": false
    },
    "system": {
      "inApp": true,
      "email": true,
      "push": false
    },
    "quietHours": {
      "enabled": true,
      "start": "22:00",
      "end": "08:00"
    }
  }
}
```

---

#### 6. Actualizar Preferencias de Notificación

**Endpoint**: `PUT /api/notifications/preferences`

**Autenticación**: JWT requerido

**Request Body**:
```json
{
  "achievements": {
    "inApp": true,
    "email": false,
    "push": true
  },
  "quietHours": {
    "enabled": true,
    "start": "22:00",
    "end": "08:00"
  }
}
```

**Response**: 200 OK

---

### Eventos WebSocket

#### Configuración del Servidor Socket.IO

```javascript
const express = require('express');
const http = require('http');
const socketIO = require('socket.io');
const Redis = require('ioredis');
const redisAdapter = require('socket.io-redis');

const app = express();
const server = http.createServer(app);
const io = socketIO(server, {
  cors: {
    origin: process.env.FRONTEND_URL,
    credentials: true
  },
  transports: ['websocket', 'polling'],
  pingTimeout: 60000,
  pingInterval: 25000
});

// Redis Adapter para escalabilidad horizontal
const pubClient = new Redis(process.env.REDIS_URL);
const subClient = pubClient.duplicate();
io.adapter(redisAdapter({ pubClient, subClient }));

// Middleware de autenticación
io.use(async (socket, next) => {
  try {
    const token = socket.handshake.auth.token;

    if (!token) {
      throw new Error('Authentication token required');
    }

    // Verificar JWT
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    const user = await User.findByPk(decoded.userId);

    if (!user) {
      throw new Error('User not found');
    }

    socket.userId = user.id;
    socket.username = user.username;
    next();
  } catch (error) {
    next(new Error('Authentication failed'));
  }
});

// Event Handlers
io.on('connection', (socket) => {
  console.log(`[WS] User ${socket.username} (${socket.userId}) connected`);

  // Unir a sala personal del usuario
  socket.join(`user:${socket.userId}`);

  // Emitir evento de autenticación exitosa
  socket.emit('authenticated', {
    userId: socket.userId,
    username: socket.username
  });

  // Event: Disconnect
  socket.on('disconnect', (reason) => {
    console.log(`[WS] User ${socket.username} disconnected: ${reason}`);
  });

  // Event: Error
  socket.on('error', (error) => {
    console.error(`[WS] Socket error for user ${socket.username}:`, error);
  });
});

// Función helper para emitir notificaciones
async function emitNotificationToUser(userId, notification) {
  io.to(`user:${userId}`).emit('notification:new', notification);
}

// Exportar
module.exports = { io, emitNotificationToUser };

// Iniciar servidor
const PORT = process.env.PORT || 3000;
server.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
  console.log(`WebSocket server ready`);
});
```

---

#### Configuración del Cliente Socket.IO

```javascript
import io from 'socket.io-client';

const SOCKET_URL = process.env.REACT_APP_SOCKET_URL || 'http://localhost:3000';

class SocketService {
  constructor() {
    this.socket = null;
    this.connected = false;
  }

  connect(token) {
    if (this.socket && this.connected) {
      console.log('[Socket] Already connected');
      return;
    }

    this.socket = io(SOCKET_URL, {
      auth: {
        token: token
      },
      reconnection: true,
      reconnectionAttempts: 5,
      reconnectionDelay: 1000,
      reconnectionDelayMax: 5000,
      transports: ['websocket', 'polling']
    });

    // Event: Connect
    this.socket.on('connect', () => {
      console.log('[Socket] Connected');
      this.connected = true;
    });

    // Event: Authenticated
    this.socket.on('authenticated', (data) => {
      console.log('[Socket] Authenticated:', data);
    });

    // Event: Disconnect
    this.socket.on('disconnect', (reason) => {
      console.log('[Socket] Disconnected:', reason);
      this.connected = false;
    });

    // Event: Reconnect
    this.socket.on('reconnect', (attemptNumber) => {
      console.log(`[Socket] Reconnected after ${attemptNumber} attempts`);
      this.connected = true;
    });

    // Event: Error
    this.socket.on('error', (error) => {
      console.error('[Socket] Error:', error);
    });

    // Event: Auth Error
    this.socket.on('auth_error', (error) => {
      console.error('[Socket] Authentication failed:', error);
      this.disconnect();
    });
  }

  disconnect() {
    if (this.socket) {
      this.socket.disconnect();
      this.socket = null;
      this.connected = false;
    }
  }

  // Listen for new notifications
  onNotification(callback) {
    if (!this.socket) return;

    this.socket.on('notification:new', (notification) => {
      console.log('[Socket] New notification:', notification);
      callback(notification);
    });
  }

  // Listen for notification read
  onNotificationRead(callback) {
    if (!this.socket) return;

    this.socket.on('notification:read', (notificationId) => {
      console.log('[Socket] Notification read:', notificationId);
      callback(notificationId);
    });
  }

  // Listen for notification delete
  onNotificationDelete(callback) {
    if (!this.socket) return;

    this.socket.on('notification:delete', (notificationId) => {
      console.log('[Socket] Notification deleted:', notificationId);
      callback(notificationId);
    });
  }

  isConnected() {
    return this.connected;
  }
}

export default new SocketService();
```

---

#### Uso en Componente React

```javascript
import React, { useEffect, useState } from 'react';
import socketService from './services/socketService';
import { useAuth } from './contexts/AuthContext';

function NotificationDropdown() {
  const { token } = useAuth();
  const [notifications, setNotifications] = useState([]);
  const [unreadCount, setUnreadCount] = useState(0);

  useEffect(() => {
    // Conectar WebSocket
    socketService.connect(token);

    // Listen for new notifications
    socketService.onNotification((notification) => {
      // Agregar notificación al estado
      setNotifications(prev => [notification, ...prev]);
      setUnreadCount(prev => prev + 1);

      // Mostrar toast notification
      showToast(notification.title, notification.message);

      // Reproducir sonido (opcional)
      playNotificationSound();
    });

    // Listen for notification read
    socketService.onNotificationRead((notificationId) => {
      setNotifications(prev =>
        prev.map(n =>
          n.id === notificationId ? { ...n, status: 'read' } : n
        )
      );
      setUnreadCount(prev => Math.max(prev - 1, 0));
    });

    // Cleanup on unmount
    return () => {
      socketService.disconnect();
    };
  }, [token]);

  // Fetch initial notifications
  useEffect(() => {
    fetchNotifications();
  }, []);

  async function fetchNotifications() {
    const response = await fetch('/api/notifications?limit=10', {
      headers: {
        'Authorization': `Bearer ${token}`
      }
    });
    const data = await response.json();
    setNotifications(data.notifications);
    setUnreadCount(data.unreadCount);
  }

  async function markAsRead(notificationId) {
    await fetch(`/api/notifications/${notificationId}/read`, {
      method: 'PUT',
      headers: {
        'Authorization': `Bearer ${token}`
      }
    });
  }

  function showToast(title, message) {
    // Implementar toast notification (react-toastify, etc.)
    toast.info(`${title}: ${message}`);
  }

  function playNotificationSound() {
    const audio = new Audio('/sounds/notification.mp3');
    audio.play().catch(err => console.error('Error playing sound:', err));
  }

  return (
    <div className="notification-dropdown">
      <button className="notification-bell">
        <BellIcon />
        {unreadCount > 0 && (
          <span className="badge">{unreadCount}</span>
        )}
      </button>

      <div className="notification-list">
        {notifications.map(notification => (
          <div
            key={notification.id}
            className={`notification-item ${notification.status}`}
            onClick={() => markAsRead(notification.id)}
          >
            <h4>{notification.title}</h4>
            <p>{notification.message}</p>
            <span className="timestamp">
              {formatRelativeTime(notification.createdAt)}
            </span>
          </div>
        ))}
      </div>
    </div>
  );
}

export default NotificationDropdown;
```

---

### Tipos de Notificaciones

| Tipo | Descripción | Data Payload | Ejemplo |
|------|-------------|--------------|---------|
| `achievement_unlocked` | Usuario desbloqueó achievement | `{ achievementId, achievementName, achievementIcon }` | "You unlocked First Steps!" |
| `friend_request` | Solicitud de amistad recibida | `{ userId, username, profilePicture }` | "John sent you a friend request" |
| `friend_accepted` | Solicitud de amistad aceptada | `{ userId, username }` | "Jane accepted your friend request" |
| `guild_invitation` | Invitación a gremio | `{ guildId, guildName, guildLogo, invitedBy }` | "You've been invited to Warriors" |
| `guild_member_joined` | Nuevo miembro en gremio | `{ guildId, userId, username }` | "Mike joined your guild" |
| `guild_challenge_completed` | Desafío de gremio completado | `{ guildId, challengeId, challengeName, rewards }` | "Guild completed 100 tasks challenge" |
| `guild_level_up` | Gremio subió de nivel | `{ guildId, oldLevel, newLevel }` | "Your guild reached level 5!" |
| `mission_completed` | Misión completada | `{ missionId, rewards }` | "Mission Complete 5 tasks completed" |
| `daily_missions_renewed` | Nuevas misiones diarias | `{ renewalDate }` | "3 new daily missions available" |
| `weekly_missions_renewed` | Nuevas misiones semanales | `{ renewalDate }` | "5 new weekly missions available" |
| `special_mission_available` | Misión especial creada | `{ missionId, eventName }` | "Halloween Challenge now available" |
| `system_announcement` | Anuncio del sistema | `{ announcementId, category }` | "Scheduled maintenance tonight" |

---

### Servicio de Creación de Notificaciones

```javascript
const { io, emitNotificationToUser } = require('./socket');

class NotificationService {
  async create(notificationData) {
    const { userId, type, title, message, data } = notificationData;

    // 1. Verificar preferencias del usuario
    const preferences = await UserNotificationPreferences.findByPk(userId);

    if (!preferences) {
      // Crear preferencias por defecto si no existen
      await UserNotificationPreferences.create({
        user_id: userId
      });
    }

    // 2. Verificar si el tipo está habilitado (in-app)
    const category = this.getCategoryFromType(type);
    const inAppEnabled = preferences?.[`${category}_in_app`] !== false;

    if (!inAppEnabled) {
      console.log(`[Notification] In-app notifications disabled for user ${userId}, type ${type}`);
      return null;
    }

    // 3. Verificar quiet hours
    if (preferences?.quiet_hours_enabled) {
      const now = new Date();
      const currentTime = `${now.getHours()}:${now.getMinutes()}:00`;

      if (this.isInQuietHours(currentTime, preferences.quiet_hours_start, preferences.quiet_hours_end)) {
        console.log(`[Notification] Quiet hours active for user ${userId}, deferring notification`);
        // Opción: Guardar para enviar después
        // Por ahora, simplemente no enviar
        return null;
      }
    }

    // 4. Crear notificación en DB
    const notification = await Notification.create({
      user_id: userId,
      type,
      title,
      message,
      data,
      status: 'unread'
    });

    // 5. Emitir via WebSocket (in-app)
    await emitNotificationToUser(userId, {
      id: notification.id,
      type: notification.type,
      title: notification.title,
      message: notification.message,
      data: notification.data,
      status: notification.status,
      createdAt: notification.created_at
    });

    // 6. Enviar email (si está habilitado)
    const emailEnabled = preferences?.[`${category}_email`];
    if (emailEnabled) {
      await this.sendEmailNotification(userId, notification);
    }

    // 7. Enviar push notification (si está habilitado y disponible)
    const pushEnabled = preferences?.[`${category}_push`];
    if (pushEnabled) {
      await this.sendPushNotification(userId, notification);
    }

    return notification;
  }

  getCategoryFromType(type) {
    if (type.startsWith('achievement')) return 'achievements';
    if (type.startsWith('friend')) return 'friends';
    if (type.startsWith('guild')) return 'guilds';
    if (type.startsWith('mission')) return 'missions';
    return 'system';
  }

  isInQuietHours(currentTime, startTime, endTime) {
    // Convertir a minutos desde medianoche
    const current = this.timeToMinutes(currentTime);
    const start = this.timeToMinutes(startTime);
    const end = this.timeToMinutes(endTime);

    // Caso normal: 22:00 - 08:00 (cruza medianoche)
    if (start > end) {
      return current >= start || current <= end;
    }

    // Caso: 10:00 - 18:00 (no cruza medianoche)
    return current >= start && current <= end;
  }

  timeToMinutes(time) {
    const [hours, minutes] = time.split(':').map(Number);
    return hours * 60 + minutes;
  }

  async sendEmailNotification(userId, notification) {
    // Implementar envío de email
    // Ejemplo con nodemailer
    console.log(`[Notification] Sending email to user ${userId}`);
    // await emailService.send(...)
  }

  async sendPushNotification(userId, notification) {
    // Implementar envío de push notification
    // Ejemplo con Firebase Cloud Messaging
    console.log(`[Notification] Sending push notification to user ${userId}`);
    // await fcmService.send(...)
  }
}

module.exports = new NotificationService();
```

---

## Integración y Flujos

### Flujo 1: Usuario Completa Tarea → Actualiza Progreso de Misión

```
┌─────────────┐
│   Usuario   │
└──────┬──────┘
       │
       │ Completa tarea
       ▼
┌──────────────┐
│  TaskService │
└──────┬───────┘
       │
       │ onTaskCompleted(userId, taskId)
       ▼
┌──────────────────┐
│ MissionService   │
└──────┬───────────┘
       │
       │ 1. Buscar misiones activas del usuario
       │    con goal_type = 'tasks_completed'
       │
       │ 2. Incrementar current_progress
       │
       │ 3. Verificar si se completó (progress >= target)
       │
       ▼
┌──────────────────┐
│ IF mission       │
│ completed:       │
│                  │
│ - Marcar status = 'completed'
│ - Distribuir recompensas (XP, coins)
│ - Crear notificación
│ - Crear actividad
│ - Emitir WebSocket event
└──────────────────┘
```

### Flujo 2: Cron Job Renueva Misiones → Notifica Usuarios

```
┌──────────────┐
│  Cron Job    │ (Midnight UTC)
└──────┬───────┘
       │
       │ 1. Adquirir distributed lock (Redis)
       ▼
┌──────────────┐
│ Para cada    │
│ usuario:     │
└──────┬───────┘
       │
       │ 2. Archivar misiones expiradas
       │    (status = 'expired')
       │
       │ 3. Generar 3 nuevas misiones diarias
       │    - Seleccionar del pool
       │    - Asignar a user_missions
       │    - expires_at = tomorrow 00:00
       │
       ▼
┌──────────────┐
│ Notification │
│ Service      │
└──────┬───────┘
       │
       │ 4. Crear notificación
       │    type: 'daily_missions_renewed'
       │    message: "3 new daily missions available"
       │
       ▼
┌──────────────┐
│ WebSocket    │
│ Server       │
└──────┬───────┘
       │
       │ 5. Emitir evento notification:new
       │
       ▼
┌──────────────┐
│   Cliente    │
│   (Frontend) │
└──────────────┘
       │
       │ 6. Mostrar notificación en UI
       │ 7. Actualizar lista de misiones
```

### Flujo 3: Solicitud de Amistad → Notificación en Tiempo Real

```
┌─────────────┐                              ┌─────────────┐
│  Usuario A  │                              │  Usuario B  │
└──────┬──────┘                              └──────┬──────┘
       │                                            │
       │ POST /api/friends/request                 │
       ├───────────────────────────────►           │
       │                                            │
       │                                            │
┌──────▼───────────┐                               │
│ FriendService    │                               │
│ - Create friend  │                               │
│   request        │                               │
└──────┬───────────┘                               │
       │                                            │
       │ Call NotificationService.create()         │
       ▼                                            │
┌──────────────────┐                               │
│ Notification     │                               │
│ Service          │                               │
│ - Create in DB   │                               │
│ - Emit WebSocket │                               │
└──────┬───────────┘                               │
       │                                            │
       │ io.to('user:B').emit('notification:new') │
       ├────────────────────────────────────────►  │
       │                                            │
       │                              ┌─────────────▼────────┐
       │                              │ WebSocket Client    │
       │                              │ - Receive event     │
       │                              │ - Show notification │
       │                              │ - Play sound        │
       │                              └─────────────────────┘
```

---

## Optimización y Rendimiento

### 1. WebSocket Scaling con Redis Adapter

**Problema**: Un solo servidor Socket.IO no puede manejar miles de conexiones.

**Solución**: Usar Redis Adapter para escalar horizontalmente.

```javascript
const redisAdapter = require('socket.io-redis');
const io = socketIO(server);

io.adapter(redisAdapter({
  host: process.env.REDIS_HOST,
  port: process.env.REDIS_PORT
}));
```

**Beneficios**:
- Múltiples instancias de Socket.IO comparten eventos via Redis Pub/Sub
- Load balancer distribuye conexiones entre instancias
- Failover automático si una instancia cae

### 2. Cron Job con Distributed Lock

**Problema**: Múltiples instancias del servidor pueden ejecutar el cron job simultáneamente.

**Solución**: Usar Redis lock para asegurar ejecución única.

```javascript
const lockKey = 'cron:daily-mission-renewal';
const lockTTL = 600; // 10 minutos

const lockAcquired = await redis.set(lockKey, 'locked', 'EX', lockTTL, 'NX');

if (!lockAcquired) {
  console.log('Cron already running, skipping...');
  return;
}

try {
  // Ejecutar lógica del cron
  await renewDailyMissions();
} finally {
  // Liberar lock
  await redis.del(lockKey);
}
```

### 3. Batch Processing para Renovación de Misiones

**Problema**: Procesar millones de usuarios uno por uno es lento.

**Solución**: Procesar en batches.

```javascript
async function renewDailyMissionsForAllUsers() {
  const BATCH_SIZE = 1000;
  let offset = 0;
  let hasMore = true;

  while (hasMore) {
    const users = await User.findAll({
      where: { is_active: true },
      attributes: ['id', 'level'],
      limit: BATCH_SIZE,
      offset: offset
    });

    if (users.length === 0) {
      hasMore = false;
      break;
    }

    // Procesar batch en paralelo
    await Promise.allSettled(
      users.map(user => generateDailyMissions(user.id, user.level))
    );

    offset += BATCH_SIZE;
    console.log(`Processed ${offset} users...`);
  }

  console.log('All users processed');
}
```

### 4. Indexación de Base de Datos

Ya cubierta en secciones de Base de Datos. Asegurar índices en:
- `user_missions(user_id, status)`
- `user_missions(expires_at)`
- `notifications(user_id, status)`
- `notifications(created_at)`

### 5. Caching de Notificaciones Recientes

```javascript
async function getRecentNotifications(userId, limit = 10) {
  const cacheKey = `notifications:recent:${userId}`;

  // Check cache
  const cached = await redis.get(cacheKey);
  if (cached) {
    return JSON.parse(cached);
  }

  // Query DB
  const notifications = await Notification.findAll({
    where: { user_id: userId },
    order: [['created_at', 'DESC']],
    limit: limit
  });

  // Cache por 1 minuto
  await redis.setex(cacheKey, 60, JSON.stringify(notifications));

  return notifications;
}
```

---

## Seguridad

### 1. Autenticación WebSocket

```javascript
io.use(async (socket, next) => {
  try {
    const token = socket.handshake.auth.token;

    if (!token) {
      throw new Error('Authentication token required');
    }

    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    const user = await User.findByPk(decoded.userId);

    if (!user) {
      throw new Error('User not found');
    }

    socket.userId = user.id;
    next();
  } catch (error) {
    next(new Error('Authentication failed'));
  }
});
```

### 2. Rate Limiting para Notificaciones

```javascript
// Prevenir spam de notificaciones
const notificationRateLimiter = new Map();

async function createNotification(userId, notificationData) {
  const key = `${userId}:${notificationData.type}`;
  const now = Date.now();
  const lastNotification = notificationRateLimiter.get(key);

  // No más de 1 notificación del mismo tipo por minuto
  if (lastNotification && (now - lastNotification) < 60000) {
    console.log(`[Notification] Rate limit hit for user ${userId}, type ${notificationData.type}`);
    return null;
  }

  notificationRateLimiter.set(key, now);

  // Crear notificación
  return await notificationService.create({
    userId,
    ...notificationData
  });
}
```

### 3. Sanitización de Data Payload

```javascript
const sanitizeHtml = require('sanitize-html');

async function createNotification(notificationData) {
  // Sanitizar campos de texto
  const sanitized = {
    ...notificationData,
    title: sanitizeHtml(notificationData.title, { allowedTags: [] }),
    message: sanitizeHtml(notificationData.message, { allowedTags: [] })
  };

  return await Notification.create(sanitized);
}
```

### 4. Autorización de Notificaciones

```javascript
// Solo el propietario puede ver/modificar sus notificaciones
async function markNotificationAsRead(userId, notificationId) {
  const notification = await Notification.findOne({
    where: {
      id: notificationId,
      user_id: userId // Asegurar que pertenece al usuario
    }
  });

  if (!notification) {
    throw new ForbiddenError('Notification not found or access denied');
  }

  // Continuar...
}
```

---

## Conclusión

Esta documentación técnica cubre los dos sistemas críticos para engagement en Gamilit:

### Sistema de Misiones
✅ Arquitectura completa con cron jobs
✅ 8 API endpoints implementados
✅ Algoritmo de generación inteligente
✅ Renovación automática diaria/semanal
✅ Tracking de progreso con event hooks
✅ Distribución de recompensas automatizada

### Sistema de Notificaciones
✅ Arquitectura WebSocket con Socket.IO
✅ 6 API endpoints de gestión
✅ Eventos WebSocket en tiempo real
✅ 12 tipos de notificaciones
✅ Preferencias configurables por usuario
✅ Escalabilidad con Redis Adapter
✅ Quiet hours y rate limiting

**Próximos Pasos**:
1. Sprint 17: Implementar sistema de misiones y cron jobs
2. Sprint 18: Implementar sistema de notificaciones WebSocket
3. Testing de carga con 10,000+ usuarios
4. Monitoreo de latencia y uptime
5. Preparar infraestructura para push notifications móviles

---

**Versión**: 1.0
**Fecha**: 2025-10-28
**Mantenido por**: Backend Team + DevOps
