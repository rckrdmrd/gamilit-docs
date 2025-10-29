# US-008-03: Missions System

## Información Básica

- **ID**: US-008-03
- **Título**: Sistema de Misiones Diarias, Semanales y Especiales
- **Epic**: EPIC-008 - Social Features
- **Sprint**: Sprint 17
- **Estimación**: 21 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante de Gamilit
**Quiero** completar misiones diarias, semanales y especiales con objetivos claros y recompensas atractivas
**Para** mantenerme motivado con metas a corto plazo, desarrollar hábitos de estudio consistentes y ganar recompensas adicionales

---

## Valor de Negocio

### Impacto en Engagement
- **Daily Return Rate**: +45% usuarios regresan diariamente para misiones
- **Habit Formation**: Streaks de misiones incrementan retención D7 en +32%
- **Goal Clarity**: Objetivos claros aumentan completación de tareas en +38%
- **Reward Psychology**: Recompensas diarias impulsan engagement en +50%

### Métricas de Éxito
- **Daily Mission Completion**: >60% misiones diarias completadas
- **Weekly Mission Completion**: >45% misiones semanales completadas
- **Streak Maintenance**: >35% usuarios mantienen streak 7+ días
- **Return Rate**: >70% usuarios con misiones activas regresan en 24h
- **Mission Engagement**: >80% usuarios interactúan con ≥1 misión/día

---

## Criterios de Aceptación

### CA-01: Misiones Diarias (3 misiones/día)
**Dado** que un usuario accede a sus misiones diarias
**Cuando** visualiza las 3 misiones del día
**Entonces** debe ver misiones con estas características:

**Tipos de Misiones Diarias**:
1. **Educativas** (60% probabilidad):
   - "Completa 1 lección de cualquier módulo"
   - "Gana 50 XP hoy"
   - "Completa 3 ejercicios"
   - "Lee durante 10 minutos"

2. **Sociales** (25% probabilidad):
   - "Ayuda a 1 compañero (dar like o comentar)"
   - "Envía 1 solicitud de amistad"
   - "Participa en desafío de gremio"

3. **Economía** (15% probabilidad):
   - "Gasta 100 ML Cacao en la tienda"
   - "Gana 200 ML Cacao"

**Recompensas Diarias**:
- Misión 1: +50 XP, +75 ML Cacao
- Misión 2: +75 XP, +100 ML Cacao
- Misión 3: +100 XP, +150 ML Cacao
- **Bonus Completo**: +50 XP, +100 ML Cacao (al completar las 3)

**Renovación**: Diariamente a medianoche (hora local del usuario)

### CA-02: Misiones Semanales (5 misiones/semana)
**Dado** que un usuario accede a sus misiones semanales
**Cuando** visualiza las 5 misiones de la semana
**Entonces** debe ver misiones más desafiantes:

**Tipos de Misiones Semanales**:
1. **Educativas Avanzadas** (50% probabilidad):
   - "Completa 5 lecciones esta semana"
   - "Gana 500 XP esta semana"
   - "Completa 10 ejercicios"
   - "Obtén 90%+ en 3 evaluaciones"

2. **Sociales Grupales** (30% probabilidad):
   - "Completa 1 desafío de gremio"
   - "Agrega 3 nuevos amigos"
   - "Alcanza top 50 en leaderboard"

3. **Logros** (20% probabilidad):
   - "Desbloquea 2 nuevos logros"
   - "Sube 1 nivel K'in"
   - "Completa 1 módulo completo"

**Recompensas Semanales**:
- Misión 1-3: +200 XP, +300 ML Cacao cada una
- Misión 4-5: +300 XP, +500 ML Cacao cada una
- **Bonus Completo**: +500 XP, +1000 ML Cacao, Badge "Semanero"

**Renovación**: Todos los lunes a medianoche

### CA-03: Misiones Especiales/Eventos
**Dado** que ocurre un evento especial en la plataforma
**Cuando** se activa una misión de evento
**Entonces** debe tener estas características:

**Tipos de Eventos**:
- **Fin de Mes**: "Completa 20 lecciones este mes"
- **Cumpleaños de la Plataforma**: "Completa 10 ejercicios en 3 días"
- **Temporada Escolar**: "Alcanza nivel K'in 10 antes del fin de semestre"
- **Días Festivos**: "Gana 1000 XP durante el fin de semana largo"

**Recompensas Especiales**:
- XP: 500-2000 XP
- ML Cacao: 1000-5000 Cacao
- Badges únicos de evento (rareza: Épico o Legendario)
- Items exclusivos de tienda

**Duración**: Variable (3-30 días)
**Frecuencia**: 1-2 eventos especiales por mes

### CA-04: Tracking de Progreso en Tiempo Real
**Dado** que un usuario trabaja en una misión
**Cuando** realiza acciones que contribuyen al progreso
**Entonces** el sistema debe:
- Actualizar progreso inmediatamente (tiempo real vía WebSocket)
- Mostrar barra de progreso visual (ej: "2/3 ejercicios completados")
- Calcular progreso automáticamente sin acción manual
- Mostrar notificación toast al alcanzar 100%
- Permitir reclamar recompensa con botón "Reclamar"
- Marcar misión como completada y claimed
- Añadir recompensas al balance del usuario instantáneamente

### CA-05: Sistema de Streaks (Rachas)
**Dado** que un usuario completa misiones consistentemente
**Cuando** mantiene una racha activa
**Entonces** el sistema debe:

**Tracking de Streak**:
- Incrementar streak al completar ≥1 misión diaria
- Mantener streak actual y récord histórico
- Resetear a 0 si no completa misiones en 24h
- Ofrecer "Streak Freeze" (1 día de perdón) cada 7 días de streak

**Bonificadores por Streak**:
- Streak 3 días: +5% bonus XP en misiones
- Streak 7 días: +10% bonus XP, Badge "Consistente"
- Streak 14 días: +15% bonus XP, +500 ML Cacao
- Streak 30 días: +20% bonus XP, Badge Legendario "Maestro del Tiempo"
- Streak 100 días: +25% bonus XP, 5000 ML Cacao, Avatar exclusivo

**Visualización**:
- Contador de streak prominente en UI de misiones
- Icono de llama 🔥 con número de días
- Barra de progreso hacia próximo hito
- Recordatorio push/email si streak en riesgo

### CA-06: Notificaciones y Recordatorios
**Dado** que un usuario tiene misiones activas
**Cuando** ocurren eventos relacionados
**Entonces** debe recibir notificaciones:

**Tipos de Notificaciones**:
- **Misión Completada**: "¡Completaste 'Gana 50 XP'! Reclama tu recompensa"
- **Nuevo Día**: "3 nuevas misiones diarias disponibles" (8:00 AM)
- **Nueva Semana**: "5 nuevas misiones semanales desbloqueadas" (Lunes 8:00 AM)
- **Streak en Riesgo**: "Tu racha de 12 días termina en 3 horas" (9:00 PM si no completó misión)
- **Misión Expirando**: "Misión semanal expira en 24 horas" (Domingo 8:00 AM)
- **Evento Especial**: "Nueva misión especial: Desafío de Fin de Mes"

**Canales**:
- In-app (WebSocket toast)
- Push notification (si habilitado)
- Email (configurable)

### CA-07: Reroll/Skip de Misiones
**Dado** que un usuario no puede o no quiere completar una misión
**Cuando** usa la función de reroll
**Entonces** debe poder:

**Reroll (Cambiar Misión)**:
- Cambiar 1 misión diaria por otra aleatoria
- Costo: 100 ML Cacao por reroll
- Límite: 1 reroll gratis/día, luego con costo
- No disponible para misiones semanales o especiales
- Nuevo objetivo generado al instante

**Skip (Omitir)**:
- No disponible para misiones diarias/semanales
- Solo en casos especiales (ej: misión con bug)

### CA-08: Historial y Estadísticas
**Dado** que un usuario accede a su historial de misiones
**Cuando** visualiza estadísticas
**Entonces** debe ver:

**Estadísticas Globales**:
- Total de misiones completadas (diarias/semanales/especiales)
- Tasa de completación (%)
- Streak actual y récord
- XP ganado por misiones (histórico)
- ML Cacao ganado por misiones
- Badges desbloqueados por misiones

**Historial Reciente**:
- Últimas 30 misiones completadas
- Fecha de completación
- Recompensas obtenidas
- Tiempo tomado para completar

### CA-09: Cron Jobs de Renovación Automática
**Dado** que el sistema debe renovar misiones automáticamente
**Cuando** llega el momento de renovación
**Entonces** debe ejecutarse:

**Renovación Diaria** (Medianoche hora local):
```typescript
// Cron: '0 0 * * *' (diario a medianoche)
async function renewDailyMissions() {
  // 1. Marcar misiones diarias no completadas como "expired"
  // 2. Generar 3 nuevas misiones diarias por usuario activo
  // 3. Reset de rerolls gratuitos
  // 4. Enviar notificación de nuevas misiones (8:00 AM)
  // 5. Verificar streaks (resetear si no completó ayer)
}
```

**Renovación Semanal** (Lunes medianoche):
```typescript
// Cron: '0 0 * * 1' (lunes a medianoche)
async function renewWeeklyMissions() {
  // 1. Marcar misiones semanales no completadas como "expired"
  // 2. Generar 5 nuevas misiones semanales por usuario activo
  // 3. Enviar notificación de nuevas misiones (Lunes 8:00 AM)
  // 4. Calcular estadísticas de la semana anterior
}
```

**Características del Cron**:
- Usar distributed locks (Redis) para prevenir ejecución duplicada
- Lógica idempotente (segura para re-ejecutar)
- Logs detallados de ejecución
- Monitoring y alerting en caso de fallo
- Retry logic con backoff exponencial

### CA-10: Integración con Otros Sistemas
**Dado** que las misiones interactúan con otros features
**Cuando** un usuario completa acciones en la plataforma
**Entonces** debe:

**Integraciones**:
- **Gamification System**: Actualizar XP y ML Cacao al reclamar
- **Achievements System**: Desbloquear badges por streaks y completaciones
- **Friends System**: Misiones sociales (agregar amigos, interactuar)
- **Guilds System**: Misiones de gremio (desafíos colaborativos)
- **Analytics**: Trackear completación de misiones para análisis

**Events Emitidos**:
- `mission:completed` - Al completar misión
- `mission:claimed` - Al reclamar recompensa
- `streak:milestone` - Al alcanzar hito de streak
- `missions:renewed` - Al renovar misiones diarias/semanales

---

## Notas Técnicas

### Frontend Components

```typescript
// components/missions/MissionsList.tsx
interface MissionsListProps {
  userId: string;
  type: 'daily' | 'weekly' | 'special';
}

// components/missions/MissionCard.tsx
interface MissionCardProps {
  mission: Mission;
  onClaim: (missionId: string) => void;
  onReroll?: (missionId: string) => void;
}

// components/missions/StreakDisplay.tsx
interface StreakDisplayProps {
  currentStreak: number;
  longestStreak: number;
  nextMilestone: number;
}
```

### Backend API Endpoints (8 endpoints)

```typescript
// Missions CRUD
GET    /api/missions/daily              // Get user's daily missions
GET    /api/missions/weekly             // Get user's weekly missions
GET    /api/missions/special            // Get active special missions
POST   /api/missions/:id/claim          // Claim mission reward
POST   /api/missions/:id/reroll         // Reroll daily mission

// Streak
GET    /api/missions/streak             // Get user's streak data

// Stats
GET    /api/missions/history            // Get mission history
GET    /api/missions/stats              // Get mission statistics
```

### Database Schema

```sql
-- Missions template (admin-created)
CREATE TABLE missions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  type VARCHAR(20) CHECK (type IN ('daily', 'weekly', 'special')) NOT NULL,
  title VARCHAR(100) NOT NULL,
  description TEXT,
  requirements JSONB NOT NULL, -- {type: 'complete_lessons', value: 3}
  rewards JSONB NOT NULL, -- {xp: 50, cacao: 75}
  difficulty VARCHAR(20) DEFAULT 'medium',
  weight INTEGER DEFAULT 1, -- Probability weight for random selection
  active BOOLEAN DEFAULT true,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- User missions (instances)
CREATE TABLE user_missions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  mission_id UUID NOT NULL REFERENCES missions(id),
  type VARCHAR(20) NOT NULL,
  progress INTEGER DEFAULT 0,
  required INTEGER NOT NULL,
  completed BOOLEAN DEFAULT false,
  claimed BOOLEAN DEFAULT false,
  expires_at TIMESTAMP NOT NULL,
  started_at TIMESTAMP NOT NULL DEFAULT NOW(),
  completed_at TIMESTAMP,
  claimed_at TIMESTAMP,
  UNIQUE(user_id, mission_id, started_at)
);

-- Streak tracking
CREATE TABLE user_streaks (
  user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  current_streak INTEGER DEFAULT 0,
  longest_streak INTEGER DEFAULT 0,
  last_completed_date DATE,
  streak_freezes_available INTEGER DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMP NOT NULL DEFAULT NOW()
);

-- Indexes
CREATE INDEX idx_user_missions_user ON user_missions(user_id) WHERE completed = false;
CREATE INDEX idx_user_missions_expires ON user_missions(expires_at) WHERE completed = false;
CREATE INDEX idx_missions_type ON missions(type) WHERE active = true;
```

### Mission Generation Algorithm

```typescript
// services/missionGenerationService.ts

async function generateDailyMissions(userId: string): Promise<UserMission[]> {
  // 1. Get user profile (level, interests, history)
  const userProfile = await getUserProfile(userId);

  // 2. Get mission templates for daily type
  const templates = await getMissionTemplates('daily', { active: true });

  // 3. Filter suitable missions (based on level, not recently completed)
  const suitable = templates.filter(t =>
    t.difficulty <= userProfile.level &&
    !userProfile.recentMissions.includes(t.id)
  );

  // 4. Weighted random selection (3 missions)
  const selected = weightedRandomSelection(suitable, 3, {
    educational: 0.6,
    social: 0.25,
    economy: 0.15
  });

  // 5. Create user_missions records
  const userMissions = selected.map(mission => ({
    userId,
    missionId: mission.id,
    type: 'daily',
    required: mission.requirements.value,
    expiresAt: endOfDay(new Date())
  }));

  await db.insertMany('user_missions', userMissions);

  return userMissions;
}
```

### Cron Job Implementation

```typescript
// jobs/renewMissionsJob.ts
import cron from 'node-cron';
import Redis from 'ioredis';

const redis = new Redis();

// Daily missions renewal (midnight)
cron.schedule('0 0 * * *', async () => {
  const lockKey = 'lock:renew:daily-missions';
  const lock = await redis.set(lockKey, '1', 'EX', 300, 'NX'); // 5 min lock

  if (!lock) {
    logger.warn('Daily missions renewal already running');
    return;
  }

  try {
    logger.info('Starting daily missions renewal');

    // 1. Expire old missions
    await db.query(`
      UPDATE user_missions
      SET completed = false, expires_at = NOW()
      WHERE type = 'daily' AND expires_at < NOW() AND completed = false
    `);

    // 2. Get active users (logged in last 7 days)
    const activeUsers = await db.query(`
      SELECT id FROM users WHERE last_seen > NOW() - INTERVAL '7 days'
    `);

    // 3. Generate new missions for each user
    for (const user of activeUsers) {
      await generateDailyMissions(user.id);
    }

    // 4. Update streaks
    await updateStreaks();

    logger.info(`Daily missions renewed for ${activeUsers.length} users`);
  } catch (error) {
    logger.error('Error renewing daily missions', error);
    // Send alert to monitoring system
  } finally {
    await redis.del(lockKey);
  }
});

// Weekly missions renewal (Monday midnight)
cron.schedule('0 0 * * 1', async () => {
  // Similar logic for weekly missions
  await renewWeeklyMissions();
});
```

---

## Wireframe Mobile - Missions Dashboard

```
┌─────────────────────────┐
│ Misiones           [⚙️]  │
├─────────────────────────┤
│                         │
│  🔥 RACHA: 12 días      │
│  Récord: 15 días        │
│  ████████████░░ 12/14   │
│  +10% Bonus XP activo   │
│                         │
│  📅 DIARIAS (2/3) 🔄    │
│  Renuevan en: 8h 23m    │
│                         │
│  ✅ Gana 50 XP          │
│  50/50 XP               │
│  [✓ Reclamar] +50 XP    │
│  ─────────────────      │
│  ⏳ Completa 3 ejerc.   │
│  2/3 ejercicios         │
│  ████████░░░░ 66%       │
│  🎁 +75 XP, +100 Cacao  │
│  ─────────────────      │
│  📚 Lee 10 minutos      │
│  0/10 minutos           │
│  ░░░░░░░░░░░░ 0%        │
│  🎁 +100 XP, +150 Cacao │
│  [🔄 Cambiar] 1 gratis  │
│                         │
│  💎 BONUS: Completa 3   │
│  +50 XP, +100 Cacao     │
│                         │
│  📅 SEMANALES (3/5) 🔄  │
│  Renuevan en: 3d 8h     │
│                         │
│  ✅ Completa 5 lecciones│
│  [✓ Reclamar] +200 XP   │
│  ─────────────────      │
│  ⏳ Gana 500 XP         │
│  320/500 XP             │
│  ████████░░░░ 64%       │
│  🎁 +200 XP, +300 Cacao │
│  ─────────────────      │
│  ⏳ Agrega 3 amigos     │
│  1/3 amigos             │
│  ████░░░░░░░░ 33%       │
│  🎁 +200 XP, +300 Cacao │
│                         │
│  🎉 ESPECIAL: Fin Mes   │
│  Termina en: 5 días     │
│                         │
│  ⏳ Completa 20 lecciones│
│  12/20 lecciones        │
│  ████████░░░░ 60%       │
│  🎁 +1000 XP, +2000 Cacao│
│  🏆 Badge "Finisher"    │
│                         │
│  [Ver Historial]        │
└─────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] 8 API endpoints implementados
- [ ] Componentes React para misiones diarias/semanales/especiales
- [ ] Sistema de streaks con bonificadores
- [ ] Función de reroll de misiones
- [ ] Tracking de progreso en tiempo real (WebSocket)
- [ ] Notificaciones de misiones configuradas
- [ ] Responsive design completo

### Backend
- [ ] Schema de base de datos (3 tablas) creado
- [ ] Algoritmo de generación de misiones implementado
- [ ] Cron jobs configurados (daily, weekly)
- [ ] Distributed locks (Redis) para crons
- [ ] Integración con gamification (XP, Cacao)
- [ ] Logs y monitoring de cron jobs

### Testing
- [ ] Tests unitarios: >85% cobertura
- [ ] Tests E2E: Completar misión → reclamar → streak
- [ ] Tests de cron jobs (mocking de tiempo)
- [ ] Tests de concurrencia (locks distribuidos)
- [ ] Load testing: Renovación para 10K+ usuarios

### Documentación
- [ ] API docs (Swagger)
- [ ] Documentación de algoritmo de generación
- [ ] Guía de configuración de cron jobs
- [ ] Troubleshooting de misiones

---

## Dependencias

### Depende de
- **US-008-01**: Friends System - Misiones sociales
- **US-008-02**: Guilds System - Misiones de gremio
- **EPIC-002**: Gamification - XP y Cacao

### Bloquea a
- **US-008-04**: Notifications - Notificaciones de misiones
- **US-008-05**: Activity Feed - Actividades de misiones completadas

---

## Riesgos

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Cron job falla y no renueva misiones | Media | Alto | Distributed locks, idempotencia, monitoring, alertas |
| Performance al generar misiones para millones de usuarios | Alta | Alto | Generación en batches, queue system, async processing |
| Streak reset injusto (timezone issues) | Media | Medio | Usar hora local del usuario, grace period de 1 hora |
| Abuse de reroll para encontrar misiones fáciles | Baja | Bajo | Costo de 100 Cacao, límite 1 gratis/día |

---

## Estimación: 21 SP = 3-4 días (equipo de 6)

---

## Tags

#missions #daily #weekly #special #streaks #cron #gamification #epic008 #sprint17 #pending

---

**Creado**: 2025-10-28
**Estado**: Pendiente - Sprint 17
