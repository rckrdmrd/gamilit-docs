# SPRINT 5 - FEATURES AVANZADAS
## WebSockets, Achievements Page & Profile Enhancement

**Fecha de inicio**: 2025-01-20
**Duración estimada**: 12 horas
**Estado**: 📋 PLANIFICADO

---

## 🎯 OBJETIVOS DEL SPRINT

Implementar features avanzadas que mejoren la experiencia del usuario con:
1. Notificaciones en tiempo real (WebSockets)
2. Página completa de Achievements
3. Perfil mejorado con historial y estadísticas

---

## 📋 TAREAS DETALLADAS

### Task 1: WebSockets para Notificaciones Real-Time (4 horas)

**Objetivo**: Reemplazar polling por WebSockets para notificaciones instantáneas

#### Backend (2 horas)

**1.1 Instalar dependencias**
```bash
cd /home/isem/workspace/projects/glit/backend
npm install socket.io @types/socket.io
```

**1.2 Crear WebSocket Manager** (`src/websocket/socket-manager.ts`):
```typescript
import { Server as HTTPServer } from 'http';
import { Server as SocketIOServer, Socket } from 'socket.io';
import { log } from '../shared/utils/logger';

interface AuthenticatedSocket extends Socket {
  userId?: string;
}

export class WebSocketManager {
  private io: SocketIOServer;
  private userSockets: Map<string, string> = new Map(); // userId -> socketId

  constructor(httpServer: HTTPServer) {
    this.io = new SocketIOServer(httpServer, {
      cors: {
        origin: process.env.FRONTEND_URL || 'http://localhost:5173',
        methods: ['GET', 'POST'],
        credentials: true
      }
    });

    this.setupMiddleware();
    this.setupConnectionHandlers();
  }

  private setupMiddleware() {
    this.io.use((socket: AuthenticatedSocket, next) => {
      const token = socket.handshake.auth.token;

      if (!token) {
        return next(new Error('Authentication error'));
      }

      // Verify JWT token (simplified - use your actual auth)
      try {
        // const decoded = jwt.verify(token, process.env.JWT_SECRET);
        // socket.userId = decoded.userId;

        // For now, accept token as userId (replace with actual verification)
        socket.userId = token;
        next();
      } catch (error) {
        next(new Error('Authentication error'));
      }
    });
  }

  private setupConnectionHandlers() {
    this.io.on('connection', (socket: AuthenticatedSocket) => {
      const userId = socket.userId!;

      log.info(`WebSocket connected: userId=${userId}, socketId=${socket.id}`);

      // Store user-socket mapping
      this.userSockets.set(userId, socket.id);

      // Send welcome message
      socket.emit('connected', { userId, socketId: socket.id });

      // Handle disconnection
      socket.on('disconnect', () => {
        log.info(`WebSocket disconnected: userId=${userId}`);
        this.userSockets.delete(userId);
      });

      // Handle ping-pong for connection health
      socket.on('ping', () => {
        socket.emit('pong');
      });
    });
  }

  /**
   * Send notification to specific user
   */
  public sendNotificationToUser(userId: string, notification: any) {
    const socketId = this.userSockets.get(userId);

    if (socketId) {
      this.io.to(socketId).emit('notification', notification);
      log.info(`Sent notification to user ${userId} via WebSocket`);
    } else {
      log.warn(`User ${userId} not connected via WebSocket`);
    }
  }

  /**
   * Broadcast notification to all connected users
   */
  public broadcastNotification(notification: any) {
    this.io.emit('notification', notification);
    log.info('Broadcasted notification to all users');
  }

  /**
   * Get instance
   */
  public getIO(): SocketIOServer {
    return this.io;
  }

  /**
   * Check if user is connected
   */
  public isUserConnected(userId: string): boolean {
    return this.userSockets.has(userId);
  }
}

// Singleton instance
let wsManager: WebSocketManager | null = null;

export function initializeWebSocket(httpServer: HTTPServer): WebSocketManager {
  if (!wsManager) {
    wsManager = new WebSocketManager(httpServer);
    log.info('WebSocket server initialized');
  }
  return wsManager;
}

export function getWebSocketManager(): WebSocketManager | null {
  return wsManager;
}
```

**1.3 Integrar en server.ts**:
```typescript
import { createServer } from 'http';
import { initializeWebSocket } from './websocket/socket-manager';

// After app creation
const httpServer = createServer(app);

// Initialize WebSocket
const wsManager = initializeWebSocket(httpServer);

// Change app.listen to httpServer.listen
httpServer.listen(port, () => {
  log.info(`Server running on port ${port} with WebSocket support`);
});
```

**1.4 Update NotificationsService** para enviar via WebSocket:
```typescript
import { getWebSocketManager } from '../websocket/socket-manager';

// In createNotification method
const wsManager = getWebSocketManager();
if (wsManager && notificationId) {
  const notification = await this.getNotificationById(notificationId);
  wsManager.sendNotificationToUser(userId, notification);
}
```

#### Frontend (2 horas)

**1.5 Instalar dependencias**:
```bash
cd /home/isem/workspace/glit-platform-v2
npm install socket.io-client
```

**1.6 Crear WebSocket Hook** (`src/hooks/useWebSocket.ts`):
```typescript
import { useEffect, useRef } from 'react';
import { io, Socket } from 'socket.io-client';
import { useNotificationsStore } from '@/features/notifications/store/notificationsStore';

export const useWebSocket = (userId: string | null) => {
  const socketRef = useRef<Socket | null>(null);
  const { addNotification, getUnreadCount } = useNotificationsStore();

  useEffect(() => {
    if (!userId) return;

    // Connect to WebSocket
    const token = localStorage.getItem('authToken');

    const socket = io(import.meta.env.VITE_API_URL.replace('/api', ''), {
      auth: { token }
    });

    socketRef.current = socket;

    // Connection events
    socket.on('connect', () => {
      console.log('WebSocket connected');
    });

    socket.on('connected', (data) => {
      console.log('WebSocket authenticated:', data);
    });

    socket.on('disconnect', () => {
      console.log('WebSocket disconnected');
    });

    // Listen for notifications
    socket.on('notification', (notification) => {
      console.log('New notification received:', notification);
      addNotification(notification);

      // Show browser notification if permitted
      if (Notification.permission === 'granted') {
        new Notification(notification.title, {
          body: notification.message,
          icon: '/logo.png'
        });
      }
    });

    // Cleanup
    return () => {
      socket.disconnect();
    };
  }, [userId, addNotification]);

  return socketRef.current;
};
```

**1.7 Usar en App o Layout**:
```typescript
import { useWebSocket } from '@/hooks/useWebSocket';

function App() {
  const userId = useAuthStore(state => state.user?.id);

  // Initialize WebSocket
  useWebSocket(userId);

  // Request notification permission
  useEffect(() => {
    if (Notification.permission === 'default') {
      Notification.requestPermission();
    }
  }, []);

  return <YourApp />;
}
```

---

### Task 2: Achievements Page Completa (4 horas)

**Objetivo**: Página dedicada para explorar todos los achievements

#### 2.1 Crear AchievementsPage Component (2 horas)

**Archivo**: `src/apps/student/pages/AchievementsPage.tsx`

```typescript
import React, { useEffect, useState } from 'react';
import { useAchievementsStore } from '@/features/gamification/social/store/achievementsStore';

interface Achievement {
  id: string;
  key: string;
  title: string;
  description: string;
  achievementType: string;
  criteria: any;
  mlCoinsReward: number;
  xpReward: number;
  iconUrl?: string;
  isUnlocked: boolean;
  unlockedAt?: Date;
  progress?: {
    current: number;
    required: number;
    percentage: number;
  };
}

export const AchievementsPage: React.FC = () => {
  const [filter, setFilter] = useState<'all' | 'unlocked' | 'locked'>('all');
  const [category, setCategory] = useState<string>('all');

  const { achievements, fetchAchievements, isLoading } = useAchievementsStore();

  useEffect(() => {
    fetchAchievements();
  }, [fetchAchievements]);

  const getAchievementIcon = (achievement: Achievement) => {
    if (achievement.iconUrl) return achievement.iconUrl;

    // Icon by type
    switch (achievement.achievementType) {
      case 'xp_milestone': return '⭐';
      case 'coins_milestone': return '💰';
      case 'streak': return '🔥';
      case 'exercise_completed': return '📚';
      case 'perfect_score': return '💯';
      default: return '🏆';
    }
  };

  const getRarityColor = (type: string) => {
    if (type.includes('5000') || type.includes('365')) return 'legendary';
    if (type.includes('1000') || type.includes('90')) return 'epic';
    if (type.includes('500') || type.includes('30')) return 'rare';
    return 'common';
  };

  const categories = [
    'all',
    'xp_milestone',
    'coins_milestone',
    'streak',
    'exercise_completed',
    'perfect_score',
    'special'
  ];

  const filteredAchievements = achievements
    .filter(a => {
      if (filter === 'unlocked') return a.isUnlocked;
      if (filter === 'locked') return !a.isUnlocked;
      return true;
    })
    .filter(a => {
      if (category === 'all') return true;
      return a.achievementType === category;
    });

  const stats = {
    total: achievements.length,
    unlocked: achievements.filter(a => a.isUnlocked).length,
    locked: achievements.filter(a => !a.isUnlocked).length,
    totalRewards: achievements
      .filter(a => a.isUnlocked)
      .reduce((sum, a) => sum + (a.mlCoinsReward || 0), 0)
  };

  if (isLoading) {
    return <div className="loading-page">Loading achievements...</div>;
  }

  return (
    <div className="achievements-page">
      {/* Header */}
      <div className="achievements-header">
        <h1>🏆 Achievements</h1>
        <p>Track your progress and unlock rewards</p>
      </div>

      {/* Stats Cards */}
      <div className="achievements-stats">
        <div className="stat-card">
          <div className="stat-value">{stats.unlocked}/{stats.total}</div>
          <div className="stat-label">Unlocked</div>
        </div>
        <div className="stat-card">
          <div className="stat-value">{Math.round((stats.unlocked / stats.total) * 100)}%</div>
          <div className="stat-label">Completion</div>
        </div>
        <div className="stat-card">
          <div className="stat-value">{stats.totalRewards}</div>
          <div className="stat-label">ML Coins Earned</div>
        </div>
      </div>

      {/* Filters */}
      <div className="achievements-filters">
        <div className="filter-group">
          <button
            className={filter === 'all' ? 'active' : ''}
            onClick={() => setFilter('all')}
          >
            All ({achievements.length})
          </button>
          <button
            className={filter === 'unlocked' ? 'active' : ''}
            onClick={() => setFilter('unlocked')}
          >
            Unlocked ({stats.unlocked})
          </button>
          <button
            className={filter === 'locked' ? 'active' : ''}
            onClick={() => setFilter('locked')}
          >
            Locked ({stats.locked})
          </button>
        </div>

        <div className="category-filter">
          <select value={category} onChange={(e) => setCategory(e.target.value)}>
            <option value="all">All Categories</option>
            <option value="xp_milestone">⭐ Experience</option>
            <option value="coins_milestone">💰 ML Coins</option>
            <option value="streak">🔥 Streaks</option>
            <option value="exercise_completed">📚 Exercises</option>
            <option value="perfect_score">💯 Perfect Scores</option>
            <option value="special">✨ Special</option>
          </select>
        </div>
      </div>

      {/* Achievements Grid */}
      <div className="achievements-grid">
        {filteredAchievements.map(achievement => (
          <div
            key={achievement.id}
            className={`achievement-card ${
              achievement.isUnlocked ? 'unlocked' : 'locked'
            } ${getRarityColor(achievement.key)}`}
          >
            <div className="achievement-icon">
              {achievement.isUnlocked ? (
                <span className="icon-unlocked">
                  {getAchievementIcon(achievement)}
                </span>
              ) : (
                <span className="icon-locked">🔒</span>
              )}
            </div>

            <div className="achievement-content">
              <h3>{achievement.title}</h3>
              <p>{achievement.description}</p>

              {/* Progress bar for locked achievements */}
              {!achievement.isUnlocked && achievement.progress && (
                <div className="achievement-progress">
                  <div className="progress-bar">
                    <div
                      className="progress-fill"
                      style={{ width: `${achievement.progress.percentage}%` }}
                    />
                  </div>
                  <div className="progress-text">
                    {achievement.progress.current}/{achievement.progress.required}
                    ({achievement.progress.percentage}%)
                  </div>
                </div>
              )}

              {/* Rewards */}
              <div className="achievement-rewards">
                {achievement.mlCoinsReward > 0 && (
                  <span className="reward-badge">
                    +{achievement.mlCoinsReward} 💰
                  </span>
                )}
                {achievement.xpReward > 0 && (
                  <span className="reward-badge">
                    +{achievement.xpReward} ⭐
                  </span>
                )}
              </div>

              {/* Unlocked date */}
              {achievement.isUnlocked && achievement.unlockedAt && (
                <div className="unlocked-date">
                  Unlocked {new Date(achievement.unlockedAt).toLocaleDateString()}
                </div>
              )}
            </div>
          </div>
        ))}
      </div>

      {/* Empty state */}
      {filteredAchievements.length === 0 && (
        <div className="empty-state">
          <p>No achievements found with the selected filters.</p>
        </div>
      )}
    </div>
  );
};
```

#### 2.2 Estilos CSS (1 hora)

**Archivo**: `src/apps/student/pages/AchievementsPage.css`

```css
.achievements-page {
  max-width: 1200px;
  margin: 0 auto;
  padding: 2rem;
}

.achievements-header {
  text-align: center;
  margin-bottom: 2rem;
}

.achievements-header h1 {
  font-size: 2.5rem;
  margin-bottom: 0.5rem;
}

.achievements-stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 1rem;
  margin-bottom: 2rem;
}

.stat-card {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 1.5rem;
  border-radius: 12px;
  text-align: center;
}

.stat-value {
  font-size: 2rem;
  font-weight: bold;
  margin-bottom: 0.5rem;
}

.stat-label {
  font-size: 0.9rem;
  opacity: 0.9;
}

.achievements-filters {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 2rem;
  gap: 1rem;
  flex-wrap: wrap;
}

.filter-group {
  display: flex;
  gap: 0.5rem;
}

.filter-group button {
  padding: 0.75rem 1.5rem;
  border: 2px solid #e5e7eb;
  background: white;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s;
}

.filter-group button.active {
  background: #667eea;
  color: white;
  border-color: #667eea;
}

.category-filter select {
  padding: 0.75rem 1rem;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 1rem;
  cursor: pointer;
}

.achievements-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 1.5rem;
  margin-bottom: 2rem;
}

.achievement-card {
  background: white;
  border-radius: 12px;
  padding: 1.5rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  transition: all 0.3s;
  position: relative;
  overflow: hidden;
}

.achievement-card.locked {
  opacity: 0.6;
  filter: grayscale(0.5);
}

.achievement-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.2);
}

/* Rarity borders */
.achievement-card.common {
  border-left: 4px solid #6b7280;
}

.achievement-card.rare {
  border-left: 4px solid #3b82f6;
}

.achievement-card.epic {
  border-left: 4px solid #8b5cf6;
}

.achievement-card.legendary {
  border-left: 4px solid #f59e0b;
  background: linear-gradient(135deg, #fff9e6 0%, #ffffff 100%);
}

.achievement-icon {
  font-size: 4rem;
  text-align: center;
  margin-bottom: 1rem;
}

.icon-locked {
  opacity: 0.3;
}

.achievement-content h3 {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.achievement-content p {
  color: #6b7280;
  margin-bottom: 1rem;
}

.achievement-progress {
  margin-bottom: 1rem;
}

.progress-bar {
  height: 8px;
  background: #e5e7eb;
  border-radius: 999px;
  overflow: hidden;
  margin-bottom: 0.5rem;
}

.progress-fill {
  height: 100%;
  background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
  transition: width 0.3s;
}

.progress-text {
  font-size: 0.85rem;
  color: #6b7280;
  text-align: center;
}

.achievement-rewards {
  display: flex;
  gap: 0.5rem;
  flex-wrap: wrap;
  margin-bottom: 0.5rem;
}

.reward-badge {
  background: rgba(102, 126, 234, 0.1);
  color: #667eea;
  padding: 0.25rem 0.75rem;
  border-radius: 999px;
  font-size: 0.85rem;
  font-weight: 600;
}

.unlocked-date {
  font-size: 0.75rem;
  color: #9ca3af;
  margin-top: 0.5rem;
}

.empty-state {
  text-align: center;
  padding: 4rem 2rem;
  color: #6b7280;
}
```

#### 2.3 Actualizar Store (1 hora)

Extender `achievementsStore.ts` con método para obtener progreso:

```typescript
fetchAchievementProgress: async () => {
  const token = localStorage.getItem('authToken');
  const response = await fetch(
    `${import.meta.env.VITE_API_URL}/gamification/achievements/progress`,
    { headers: { 'Authorization': `Bearer ${token}` } }
  );

  if (response.ok) {
    const data = await response.json();
    // Merge with existing achievements
    set(state => ({
      achievements: state.achievements.map(a => {
        const progress = data.data.find(p => p.achievementId === a.id);
        return progress ? { ...a, progress } : a;
      })
    }));
  }
}
```

---

### Task 3: Profile Enhancement (4 horas)

**Objetivo**: Mejorar página de perfil con historial y estadísticas

#### 3.1 Crear Enhanced Profile Page (2 horas)

**Archivo**: `src/apps/student/pages/EnhancedProfilePage.tsx`

```typescript
import React, { useEffect } from 'react';
import { useProgression } from '@/features/gamification/ranks/hooks/useProgression';
import { useCoins } from '@/features/gamification/economy/hooks/useCoins';
import { StreakIndicator } from '@/features/gamification/components/StreakIndicator';
import { RankHistoryTimeline } from '@/components/RankHistoryTimeline';
import { StatsChart } from '@/components/StatsChart';

export const EnhancedProfilePage: React.FC = () => {
  const { userProgress, fetchUserProgress } = useProgression();
  const { balance, totalEarned, fetchBalance } = useCoins();

  useEffect(() => {
    fetchUserProgress();
    fetchBalance();
  }, []);

  const getRankBadgeImage = (rank: string) => {
    return `/badges/${rank.toLowerCase()}.png`;
  };

  const stats = [
    { label: 'Total XP', value: userProgress?.totalXp || 0, icon: '⭐' },
    { label: 'Current Level', value: userProgress?.currentLevel || 1, icon: '📊' },
    { label: 'ML Coins', value: balance, icon: '💰' },
    { label: 'Total Earned', value: totalEarned, icon: '💸' },
    { label: 'Current Streak', value: userProgress?.currentStreak || 0, icon: '🔥' },
    { label: 'Max Streak', value: userProgress?.maxStreak || 0, icon: '🏆' }
  ];

  return (
    <div className="enhanced-profile-page">
      {/* Header con badge de rango */}
      <div className="profile-header">
        <div className="rank-badge-container">
          <div className="rank-badge-glow">
            <img
              src={getRankBadgeImage(userProgress?.currentRank || 'nacom')}
              alt={userProgress?.currentRank}
              className="rank-badge animated"
            />
          </div>
          <h2 className="rank-title">
            {userProgress?.currentRank?.toUpperCase() || 'NACOM'}
          </h2>
          <p className="multiplier-badge">
            {userProgress?.multiplier}x Multiplier
          </p>
        </div>
      </div>

      {/* Stats Grid */}
      <div className="stats-grid">
        {stats.map(stat => (
          <div key={stat.label} className="stat-card">
            <div className="stat-icon">{stat.icon}</div>
            <div className="stat-content">
              <div className="stat-value">{stat.value.toLocaleString()}</div>
              <div className="stat-label">{stat.label}</div>
            </div>
          </div>
        ))}
      </div>

      {/* Streak Indicator */}
      <div className="profile-section">
        <h3>Your Streak</h3>
        <StreakIndicator variant="full" />
      </div>

      {/* Rank History Timeline */}
      <div className="profile-section">
        <h3>Rank History</h3>
        <RankHistoryTimeline userId={userProgress?.userId} />
      </div>

      {/* Progress Chart */}
      <div className="profile-section">
        <h3>Progress Over Time</h3>
        <StatsChart userId={userProgress?.userId} />
      </div>
    </div>
  );
};
```

#### 3.2 Crear RankHistoryTimeline Component (1 hora)

```typescript
import React, { useEffect, useState } from 'react';

interface RankHistory {
  id: string;
  rank: string;
  previousRank: string;
  promotedAt: Date;
  bonusMLCoins: number;
}

export const RankHistoryTimeline: React.FC<{ userId: string }> = ({ userId }) => {
  const [history, setHistory] = useState<RankHistory[]>([]);

  useEffect(() => {
    fetchRankHistory();
  }, [userId]);

  const fetchRankHistory = async () => {
    const token = localStorage.getItem('authToken');
    const response = await fetch(
      `${import.meta.env.VITE_API_URL}/gamification/ranks/history`,
      { headers: { 'Authorization': `Bearer ${token}` } }
    );

    if (response.ok) {
      const data = await response.json();
      setHistory(data.data);
    }
  };

  return (
    <div className="rank-history-timeline">
      {history.map((entry, index) => (
        <div key={entry.id} className="timeline-entry">
          <div className="timeline-dot" />
          <div className="timeline-content">
            <div className="rank-transition">
              <span className="rank-from">{entry.previousRank}</span>
              <span className="arrow">→</span>
              <span className="rank-to">{entry.rank}</span>
            </div>
            <div className="timeline-date">
              {new Date(entry.promotedAt).toLocaleDateString()}
            </div>
            <div className="timeline-bonus">
              +{entry.bonusMLCoins} ML Coins
            </div>
          </div>
        </div>
      ))}
    </div>
  );
};
```

#### 3.3 Crear StatsChart Component (1 hora)

```typescript
import React, { useEffect, useState } from 'react';
import { LineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, Legend, ResponsiveContainer } from 'recharts';

export const StatsChart: React.FC<{ userId: string }> = ({ userId }) => {
  const [chartData, setChartData] = useState([]);

  useEffect(() => {
    fetchStatsHistory();
  }, [userId]);

  const fetchStatsHistory = async () => {
    // Fetch last 30 days of stats
    const token = localStorage.getItem('authToken');
    const response = await fetch(
      `${import.meta.env.VITE_API_URL}/gamification/stats/history?days=30`,
      { headers: { 'Authorization': `Bearer ${token}` } }
    );

    if (response.ok) {
      const data = await response.json();
      setChartData(data.data);
    }
  };

  return (
    <div className="stats-chart">
      <ResponsiveContainer width="100%" height={300}>
        <LineChart data={chartData}>
          <CartesianGrid strokeDasharray="3 3" />
          <XAxis dataKey="date" />
          <YAxis yAxisId="left" />
          <YAxis yAxisId="right" orientation="right" />
          <Tooltip />
          <Legend />
          <Line
            yAxisId="left"
            type="monotone"
            dataKey="xp"
            stroke="#667eea"
            name="XP"
            strokeWidth={2}
          />
          <Line
            yAxisId="right"
            type="monotone"
            dataKey="mlCoins"
            stroke="#f59e0b"
            name="ML Coins"
            strokeWidth={2}
          />
        </LineChart>
      </ResponsiveContainer>
    </div>
  );
};
```

---

## 📦 DEPENDENCIAS A INSTALAR

### Backend
```bash
npm install socket.io @types/socket.io
```

### Frontend
```bash
npm install socket.io-client recharts
```

---

## ✅ CHECKLIST DE COMPLETADO

### WebSockets
- [ ] socket.io instalado en backend
- [ ] WebSocketManager creado
- [ ] Integrado en server.ts
- [ ] NotificationsService actualizado
- [ ] socket.io-client instalado en frontend
- [ ] useWebSocket hook creado
- [ ] Integrado en App
- [ ] Browser notifications funcionando

### Achievements Page
- [ ] AchievementsPage component creado
- [ ] CSS completo
- [ ] Filtros funcionando (all/unlocked/locked)
- [ ] Categorías funcionando
- [ ] Progress bars mostrando correctamente
- [ ] Stats cards mostrando datos reales
- [ ] Rarity colors aplicados
- [ ] Responsive design verificado

### Profile Enhancement
- [ ] EnhancedProfilePage creado
- [ ] RankHistoryTimeline component creado
- [ ] StatsChart component creado
- [ ] recharts instalado
- [ ] API endpoints para history funcionando
- [ ] Rank badge animado
- [ ] Stats grid mostrando datos reales
- [ ] StreakIndicator integrado

---

## 🧪 TESTING

### WebSockets
```bash
# Terminal 1: Backend
cd backend && npm run dev

# Terminal 2: Frontend
cd frontend && npm run dev

# Test:
1. Abrir navegador
2. Completar ejercicio
3. Verificar notificación instantánea (sin refresh)
4. Verificar browser notification
```

### Achievements Page
```bash
# Abrir /achievements
# Verificar:
- Stats cards correctas
- Filtros funcionando
- Progress bars actualizándose
- Grid responsive
```

### Profile Enhancement
```bash
# Abrir /profile
# Verificar:
- Rank badge animado
- Stats grid actualizado
- Timeline de ranks
- Chart de progreso
```

---

## 📊 MÉTRICAS DE ÉXITO

- ✅ Notificaciones llegan en <1 segundo
- ✅ Achievements page carga en <2 segundos
- ✅ Profile page carga en <2 segundos
- ✅ Charts se renderizan correctamente
- ✅ WebSocket reconecta automáticamente
- ✅ Browser notifications funcionan
- ✅ Responsive en mobile, tablet, desktop

---

## 🚀 DEPLOYMENT

1. Build backend con WebSocket
2. Build frontend con nuevas páginas
3. Configurar CORS para WebSocket
4. Habilitar browser notifications en producción
5. Monitorear conexiones WebSocket

---

**Estimación total**: 12 horas
**Prioridad**: Alta
**Complejidad**: Media-Alta

---

FIN DEL PLAN SPRINT 5
