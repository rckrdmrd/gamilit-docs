# US-005-02: GamificationPage - Dashboard de Gamificacion Completo

## Informacion Basica

- **ID**: US-005-02
- **Titulo**: Dashboard de Gamificacion Completo
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 1 - Core Student Pages
- **Sprint**: TBD
- **Estimacion**: 21 Story Points
- **Complejidad**: Alta
- **Prioridad**: Alta
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante activo en la plataforma Gamilit
**Quiero** un dashboard centralizado que muestre mi progreso gamificado, estadisticas, quests, rachas, multiplicadores y comparaciones sociales
**Para** mantenerme motivado, visualizar mi evolucion, y participar activamente en el sistema de recompensas y competencia saludable

---

## Valor de Negocio

### Impacto Educativo
- **Motivacion Intrinseca**: Dashboard gamificado que aumenta el engagement y reduce abandono
- **Visibilidad de Progreso**: Transparencia total sobre logros, XP, rangos y recompensas
- **Competencia Saludable**: Comparaciones sociales que fomentan superacion sin presion negativa
- **Retention**: Sistema de quests diarias y rachas que incentiva uso consistente

### Metricas de Exito
- **Daily Active Users**: Incremento >30% en usuarios activos diarios
- **Quest Completion**: >70% de usuarios completan al menos 1 quest diaria
- **Streak Maintenance**: >45% de usuarios mantienen racha >7 dias
- **Session Duration**: +25% de tiempo promedio por sesion
- **Return Rate**: >80% de usuarios regresan dentro de 24 horas

---

## Descripcion de la Pagina

### Proposito
GamificationPage es el hub central de gamificacion donde los estudiantes visualizan y gestionan todos los aspectos relacionados con recompensas, progreso, quests, rachas, multiplicadores, y comparaciones con otros estudiantes. Funciona como el "centro de comando" de su experiencia gamificada.

### Funcionalidades Principales
1. **Dashboard de Rangos y XP**: Visualizacion de rango K'in actual, progreso a siguiente nivel, historial
2. **Sistema de Quests**: Diarias, semanales, especiales con progreso en tiempo real
3. **Contador de Rachas**: Racha diaria, record personal, calendario de actividad
4. **Multiplicadores Activos**: Visualizacion de bonos temporales y permanentes
5. **Balance de Cacao**: Historial de transacciones, graficas de ingresos/gastos
6. **Mini-Leaderboard**: Top 5 global/clase/amigos
7. **Proximos Logros**: Preview de glyphs cerca de desbloquear
8. **Estadisticas Avanzadas**: Tiempo estudiado, ejercicios completados, precision promedio

---

## Componentes a Utilizar

### Componentes de Rango (8 componentes)
- **RankBadge**: Badge de rango K'in actual
- **RankCard**: Tarjeta detallada de rango con info
- **RankProgress**: Barra de progreso a siguiente rango
- **XPProgressBar**: Barra animada de XP
- **NextRankPreview**: Preview de siguiente rango y beneficios
- **RankHistory**: Historial de cambios de rango
- **LevelUpAnimation**: Animacion celebratoria de subida
- **XPGainAnimation**: Efecto de ganancia de XP

### Componentes de Economia (15 componentes)
- **CacaoBalance**: Balance principal destacado
- **BalanceCard**: Tarjeta de balance con grafica
- **BalanceHistory**: Historial de transacciones
- **BalanceWidget**: Widget compacto de saldo
- **BalanceTrend**: Indicador de tendencia
- **TransactionHistory**: Lista completa de transacciones
- **TransactionCard**: Tarjeta individual de transaccion
- **TransactionSummary**: Resumen de ingresos/gastos
- **CacaoIcon**: Icono de moneda
- **CacaoCounter**: Contador animado
- **EarningAnimation**: Efecto de ganancia
- **SpendingAnimation**: Efecto de gasto
- **TransactionFilter**: Filtros de transacciones
- **CurrencyConverter**: Conversor Cacao/XP
- **WalletWidget**: Widget de billetera

### Componentes de Mecanicas (6 componentes)
- **StreakCounter**: Contador de racha diaria
- **DailyQuestCard**: Tarjeta de quest diario
- **WeeklyQuestCard**: Tarjeta de quest semanal
- **QuestList**: Lista completa de quests
- **BonusMultiplier**: Indicador de multiplicadores
- **ComboCounter**: Contador de combos

### Componentes de Logros (6 componentes)
- **GlyphCard**: Tarjeta de logro individual
- **GlyphGrid**: Grid de logros
- **AchievementNotification**: Notificacion de desbloqueo
- **UnlockAnimation**: Animacion de desbloqueo
- **AchievementShowcase**: Showcase de logros destacados
- **ProgressIndicator**: Progreso hacia logros

### Componentes Sociales (10 componentes)
- **LeaderboardTable**: Tabla mini de leaderboard
- **LeaderboardEntry**: Entrada individual de ranking
- **PodiumDisplay**: Podio top 3
- **RankChangeIndicator**: Indicador de cambio de posicion
- **UserHighlight**: Destacado de usuario actual
- **TimeRangeSelector**: Selector de periodo
- **CategorySelector**: Selector de categoria
- **GroupCard**: Tarjeta de grupo (si aplica)
- **NotificationBell**: Campana de notificaciones
- **NotificationList**: Lista de notificaciones

### Componentes de UI Genericos (12 componentes)
- **Card**: Tarjetas de contenido
- **Badge**: Badges de estado
- **Button**: Botones de accion
- **ProgressBar**: Barras de progreso
- **Tooltip**: Tooltips informativos
- **Modal**: Modales de detalle
- **Tabs**: Tabs de navegacion
- **Accordion**: Acordeones colapsables
- **Skeleton**: Placeholders de carga
- **EmptyState**: Estados vacios
- **ErrorBoundary**: Manejo de errores
- **RefreshButton**: Boton de recarga

**Total de Componentes Utilizados**: 57 componentes

---

## Criterios de Aceptacion

### CA-01: Dashboard de Rangos y XP
**Dado** que un estudiante accede a GamificationPage
**Cuando** la pagina carga
**Entonces** debe:
- Mostrar rango K'in actual con icono y nombre
- Mostrar XP actual y XP requerido para siguiente nivel
- Renderizar barra de progreso animada con porcentaje
- Mostrar beneficios del rango actual
- Preview del siguiente rango con beneficios desbloqueables
- Historial de ultimos 5 cambios de rango
- Tiempo estimado para siguiente nivel (basado en actividad)

### CA-02: Sistema de Quests Diarios y Semanales
**Dado** que existen quests activos para el estudiante
**Cuando** visualiza la seccion de quests
**Entonces** debe:
- Listar todos los quests diarios con estado (completado/en progreso/bloqueado)
- Mostrar progreso en tiempo real (ej: "3/5 ejercicios completados")
- Listar quests semanales con tiempo restante
- Indicar recompensas de cada quest (Cacao, XP, items)
- Permitir reclamar recompensas de quests completados
- Mostrar animacion de celebracion al completar quest
- Indicar cuando se renueva la lista (countdown a medianoche)
- Diferenciar visualmente quests completados vs pendientes

### CA-03: Contador de Rachas y Calendario
**Dado** que el estudiante tiene actividad diaria registrada
**Cuando** visualiza la seccion de rachas
**Entonces** debe:
- Mostrar racha actual con icono de fuego animado
- Mostrar record personal de racha
- Mostrar calendario del mes con dias activos marcados
- Indicar riesgo de perder racha (ej: "¡Completa 1 ejercicio hoy!")
- Mostrar recompensas por milestones de racha (7, 30, 100 dias)
- Permitir ver estadisticas de actividad mensual/anual
- Mostrar hora limite para mantener racha (medianoche)

### CA-04: Multiplicadores y Bonificaciones Activos
**Dado** que el estudiante tiene multiplicadores activos
**Cuando** visualiza la seccion de bonificaciones
**Entonces** debe:
- Listar todos los multiplicadores activos con tiempo restante
- Mostrar multiplicador total acumulado (ej: "x2.5 XP")
- Indicar origen de cada multiplicador (racha, premium, evento)
- Mostrar countdown visual para multiplicadores temporales
- Permitir activar multiplicadores consumibles desde inventario
- Explicar como obtener mas multiplicadores
- Mostrar historial de multiplicadores usados

### CA-05: Balance de Cacao y Transacciones
**Dado** que el estudiante tiene historial de transacciones
**Cuando** visualiza la seccion de economia
**Entonces** debe:
- Mostrar balance actual destacado
- Mostrar grafica de ingresos/gastos (ultimos 7/30 dias)
- Listar ultimas 10 transacciones con detalle
- Permitir filtrar transacciones por tipo (ganancia/gasto)
- Mostrar resumen: total ganado, total gastado, balance neto
- Indicar fuentes principales de ingreso
- Permitir exportar historial completo
- Mostrar tendencia de balance (subiendo/bajando)

### CA-06: Mini-Leaderboard Comparativo
**Dado** que existen rankings actualizados
**Cuando** visualiza la seccion de leaderboard
**Entonces** debe:
- Mostrar top 3 con podio visual
- Mostrar posiciones 4-10
- Destacar posicion del usuario actual
- Mostrar cambio de posicion desde ayer (subio/bajo X)
- Permitir cambiar entre global/clase/amigos
- Permitir cambiar periodo (diario/semanal/mensual)
- Permitir navegar a LeaderboardPage completo
- Mostrar stats clave de cada usuario (XP, Cacao, logros)

### CA-07: Proximos Logros Desbloqueables
**Dado** que existen logros cerca de completarse
**Cuando** visualiza la seccion de logros
**Entonces** debe:
- Mostrar 3-5 logros mas proximos a desbloquear
- Mostrar progreso hacia cada logro (ej: "8/10 ejercicios")
- Indicar recompensas de cada logro
- Permitir ver todos los logros en AchievementsPage
- Mostrar logros recien desbloqueados (ultimos 3)
- Animar desbloqueo en tiempo real si ocurre
- Mostrar porcentaje total de logros desbloqueados

### CA-08: Estadisticas Avanzadas
**Dado** que el estudiante tiene actividad registrada
**Cuando** visualiza la seccion de estadisticas
**Entonces** debe:
- Mostrar tiempo total estudiado (hoy/semana/mes/total)
- Mostrar ejercicios completados con desglose por tipo
- Mostrar precision promedio global y por materia
- Mostrar materias favoritas (mas tiempo dedicado)
- Mostrar dias mas productivos de la semana
- Mostrar graficas de evolucion temporal
- Permitir comparar con periodo anterior

### CA-09: Responsive y Mobile-First
**Dado** que el estudiante accede desde cualquier dispositivo
**Cuando** carga GamificationPage
**Entonces** debe:
- Adaptar layout a pantallas desde 320px hasta 2560px
- Priorizar contenido clave en mobile (rangos, quests, rachas)
- Implementar scroll infinite para listas largas
- Usar cards colapsables para ahorrar espacio en mobile
- Mantener >60 FPS en animaciones
- Tiempo de carga inicial <2 segundos

### CA-10: Accesibilidad WCAG 2.1 AA
**Dado** que un estudiante con necesidades especiales usa la pagina
**Cuando** interactua con GamificationPage
**Entonces** debe:
- Soportar navegacion completa por teclado
- Incluir ARIA labels en todos los widgets
- Mantener contraste >4.5:1
- Ser compatible con lectores de pantalla
- Permitir ajustar tamano de fuente
- Respetar preferencia de movimiento reducido
- Proveer alternativas textuales a graficas

---

## Wireframes y Mockups

### Desktop Layout (1920x1080)
```
┌─────────────────────────────────────────────────────────────────────────────────┐
│ [☰] Gamilit                Dashboard de Gamificacion          [🔔] [👤 Ana L.] │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                   │
│  ┌─────────────────────────────────────────────────────────────────────────────┐│
│  │  RESUMEN RAPIDO                                                             ││
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ││
│  │  │ 🏆 Rango K'in│  │ 💰 Cacao     │  │ ⭐ XP        │  │ 🔥 Racha     │  ││
│  │  │ BALAM        │  │ 1,250        │  │ 750 / 1,000  │  │ 5 dias       │  ││
│  │  │ Nivel 5      │  │ +180 hoy     │  │ 75% ████████░│  │ Record: 12   │  ││
│  │  └──────────────┘  └──────────────┘  └──────────────┘  └──────────────┘  ││
│  └─────────────────────────────────────────────────────────────────────────────┘│
│                                                                                   │
│  ┌────────────────────────────────────┐  ┌──────────────────────────────────┐  │
│  │ 📋 QUESTS DIARIOS                  │  │ 🏅 PROGRESO DE RANGO             │  │
│  │                                    │  │                                  │  │
│  │ ✅ Completa 3 ejercicios          │  │ Rango Actual: BALAM (Jaguar)     │  │
│  │    Recompensa: 💰 50 + ⭐ 30      │  │                                  │  │
│  │    [Reclamar Recompensa]          │  │ ████████████████████░░░░ 75%     │  │
│  │                                    │  │ 750 / 1,000 XP                   │  │
│  │ 🔄 Alcanza 90% precision          │  │                                  │  │
│  │    Progreso: 2/3 ejercicios       │  │ Proximo: IX (Viento)             │  │
│  │    Recompensa: 💰 80 + ⭐ 50      │  │ • +10% bonus XP                  │  │
│  │                                    │  │ • Avatar exclusivo               │  │
│  │ 📚 Estudia 30 minutos             │  │ • Badge "Maestro del Viento"     │  │
│  │    ████████░░░░ 20/30 min         │  │                                  │  │
│  │    Recompensa: 💰 100 + ⭐ 70     │  │ Estimado: 2 dias                 │  │
│  │                                    │  │                                  │  │
│  │ [Ver Todos los Quests]            │  │ [Ver Historial de Rangos]        │  │
│  └────────────────────────────────────┘  └──────────────────────────────────┘  │
│                                                                                   │
│  ┌────────────────────────────────────┐  ┌──────────────────────────────────┐  │
│  │ 🔥 RACHA Y CALENDARIO              │  │ ⚡ MULTIPLICADORES ACTIVOS       │  │
│  │                                    │  │                                  │  │
│  │ Racha Actual: 🔥 5 DIAS           │  │ x2.5 XP Total                    │  │
│  │ Record Personal: 🏆 12 dias        │  │                                  │  │
│  │                                    │  │ ⏰ Racha 5+ dias: x1.5 XP        │  │
│  │ L  M  X  J  V  S  D                │  │    Permanente mientras mantengas │  │
│  │ ✓  ✓  ✓  ✓  ✓  ·  ·                │  │                                  │  │
│  │                                    │  │ 🎁 Evento Halloween: x1.5 Cacao  │  │
│  │ ⚠ ¡Completa 1 ejercicio hoy para  │  │    Expira en: 2d 14h 23m         │  │
│  │   mantener tu racha!               │  │                                  │  │
│  │                                    │  │ 💎 Premium Boost: x1.2 XP        │  │
│  │ Proxima recompensa: 7 dias        │  │    Permanente                    │  │
│  │ 🎁 Badge especial + 💰 200         │  │                                  │  │
│  │                                    │  │ [Activar Multiplicador]          │  │
│  │ [Ver Calendario Completo]          │  │                                  │  │
│  └────────────────────────────────────┘  └──────────────────────────────────┘  │
│                                                                                   │
│  ┌────────────────────────────────────┐  ┌──────────────────────────────────┐  │
│  │ 🏆 LEADERBOARD (TOP 10)            │  │ 🎯 PROXIMOS LOGROS               │  │
│  │                                    │  │                                  │  │
│  │ [Global] [Clase] [Amigos]          │  │ 🌟 Maestra Marie Curie           │  │
│  │                                    │  │    ██████████░░ 10/12 ejercicios │  │
│  │ 🥇 1. Carlos M.  - 2,450 XP        │  │    Recompensa: 💰 500 + Badge    │  │
│  │ 🥈 2. Sofia R.   - 2,120 XP        │  │                                  │  │
│  │ 🥉 3. Diego P.   - 1,890 XP        │  │ 🎨 Coleccionista I               │  │
│  │    4. Laura G.   - 1,650 XP        │  │    ████████░░░░ 8/10 items       │  │
│  │ ▲  5. Ana Lopez  - 1,450 XP  (TU)  │  │    Recompensa: Avatar especial   │  │
│  │    6. Miguel A.  - 1,320 XP        │  │                                  │  │
│  │    7. Emma L.    - 1,280 XP        │  │ 💪 Estudiante Constante          │  │
│  │    8. Juan C.    - 1,150 XP        │  │    ██████░░░░░░ 6/10 dias        │  │
│  │    9. Maria V.   - 1,080 XP        │  │    Recompensa: x1.3 XP permanente│  │
│  │   10. Pedro S.   - 1,020 XP        │  │                                  │  │
│  │                                    │  │ [Ver Todos los Logros]           │  │
│  │ Subiste ▲ 2 posiciones esta semana │  │                                  │  │
│  │ [Ver Ranking Completo]             │  │ 🏅 45/120 Logros Desbloqueados   │  │
│  └────────────────────────────────────┘  └──────────────────────────────────┘  │
│                                                                                   │
└─────────────────────────────────────────────────────────────────────────────────┘
```

### Mobile Layout (375x667)
```
┌─────────────────────────────────┐
│ [☰] Gamificacion         [🔔]  │
├─────────────────────────────────┤
│                                 │
│  ┌─────────────────────────┐   │
│  │ 🏆 BALAM - Nivel 5      │   │
│  │ ████████████████████░░  │   │
│  │ 750 / 1,000 XP (75%)    │   │
│  └─────────────────────────┘   │
│                                 │
│  💰 1,250  ⭐ 750  🔥 5 dias   │
│                                 │
│  📋 QUESTS DIARIOS              │
│  ┌─────────────────────────┐   │
│  │ ✅ Completa 3 ejercicios│   │
│  │ 💰 50 + ⭐ 30           │   │
│  │ [Reclamar]              │   │
│  └─────────────────────────┘   │
│  ┌─────────────────────────┐   │
│  │ 🔄 90% precision        │   │
│  │ ████░░░░ 2/3            │   │
│  │ 💰 80 + ⭐ 50           │   │
│  └─────────────────────────┘   │
│  [Ver mas quests]               │
│                                 │
│  🔥 RACHA                       │
│  ┌─────────────────────────┐   │
│  │ 🔥 5 DIAS                │   │
│  │ Record: 12 dias          │   │
│  │ L M X J V S D            │   │
│  │ ✓ ✓ ✓ ✓ ✓ · ·            │   │
│  │ ⚠ ¡Completa 1 hoy!       │   │
│  └─────────────────────────┘   │
│                                 │
│  🏆 TOP 5                       │
│  ┌─────────────────────────┐   │
│  │ 🥇 Carlos M. - 2,450 XP │   │
│  │ 🥈 Sofia R. - 2,120 XP  │   │
│  │ 🥉 Diego P. - 1,890 XP  │   │
│  │ 4. Laura G. - 1,650 XP  │   │
│  │ ▲ 5. TU - 1,450 XP      │   │
│  └─────────────────────────┘   │
│  [Ver ranking completo]         │
│                                 │
│  [Mostrar mas...]               │
│                                 │
└─────────────────────────────────┘
```

---

## Especificaciones Tecnicas

### Arquitectura de Componentes

#### Componente Principal: `GamificationPage.tsx`
```typescript
interface GamificationPageProps {
  userId: string;
}

interface GamificationPageState {
  userStats: UserGamificationStats;
  quests: Quest[];
  leaderboard: LeaderboardEntry[];
  achievements: Achievement[];
  loading: boolean;
  error: Error | null;
  refreshing: boolean;
}

interface UserGamificationStats {
  // Rango y XP
  rank: KinRank;
  currentXP: number;
  nextRankXP: number;
  xpProgress: number;

  // Economia
  cacaoBalance: number;
  cacaoEarnedToday: number;
  cacaoTrend: 'up' | 'down' | 'stable';
  recentTransactions: Transaction[];

  // Racha
  currentStreak: number;
  longestStreak: number;
  streakCalendar: StreakDay[];
  streakAtRisk: boolean;

  // Multiplicadores
  activeMultipliers: Multiplier[];
  totalMultiplier: number;

  // Estadisticas
  totalTimeStudied: number;
  exercisesCompleted: number;
  averageAccuracy: number;
  favoriteSubjects: string[];
}

interface Quest {
  id: string;
  type: 'daily' | 'weekly' | 'special';
  title: string;
  description: string;
  progress: number;
  target: number;
  rewards: {
    cacao: number;
    xp: number;
    items?: string[];
  };
  completed: boolean;
  claimed: boolean;
  expiresAt: Date;
}

interface Multiplier {
  id: string;
  name: string;
  type: 'xp' | 'cacao';
  value: number; // ej: 1.5 para x1.5
  source: 'streak' | 'premium' | 'event' | 'item';
  permanent: boolean;
  expiresAt?: Date;
  description: string;
}
```

#### Hooks Personalizados

**useGamificationData.ts**
```typescript
function useGamificationData(userId: string) {
  const { data, isLoading, error, refetch } = useQuery(
    ['gamification', userId],
    () => fetchGamificationData(userId),
    {
      staleTime: 30000, // 30 segundos
      refetchOnWindowFocus: true,
    }
  );

  return {
    stats: data?.stats,
    quests: data?.quests,
    leaderboard: data?.leaderboard,
    achievements: data?.achievements,
    loading: isLoading,
    error,
    refresh: refetch,
  };
}
```

**useQuestSystem.ts**
```typescript
function useQuestSystem(quests: Quest[]) {
  const claimQuestReward = async (questId: string) => {
    try {
      const rewards = await api.claimQuestReward(questId);

      // Animar recompensas
      animateCacaoGain(rewards.cacao);
      animateXPGain(rewards.xp);

      // Actualizar quest como reclamado
      updateQuestStatus(questId, 'claimed');

      // Mostrar notificacion
      toast.success('¡Recompensa reclamada!');

      return rewards;
    } catch (error) {
      toast.error('Error al reclamar recompensa');
      throw error;
    }
  };

  const dailyQuests = quests.filter(q => q.type === 'daily');
  const weeklyQuests = quests.filter(q => q.type === 'weekly');
  const specialQuests = quests.filter(q => q.type === 'special');

  return {
    dailyQuests,
    weeklyQuests,
    specialQuests,
    claimQuestReward,
    completedToday: dailyQuests.filter(q => q.completed).length,
    totalToday: dailyQuests.length,
  };
}
```

**useStreakSystem.ts**
```typescript
function useStreakSystem(userId: string) {
  const [streakData, setStreakData] = useState<StreakData | null>(null);

  useEffect(() => {
    fetchStreakData(userId).then(setStreakData);
  }, [userId]);

  const isStreakAtRisk = () => {
    if (!streakData) return false;

    const lastActivity = streakData.lastActivityDate;
    const now = new Date();
    const hoursSinceActivity = differenceInHours(now, lastActivity);

    // Riesgo si no hay actividad hoy y es despues de las 6pm
    return hoursSinceActivity > 12 && now.getHours() >= 18;
  };

  const getStreakMultiplier = (streak: number) => {
    if (streak >= 30) return 2.0;
    if (streak >= 14) return 1.8;
    if (streak >= 7) return 1.5;
    if (streak >= 3) return 1.2;
    return 1.0;
  };

  return {
    currentStreak: streakData?.current || 0,
    longestStreak: streakData?.longest || 0,
    calendar: streakData?.calendar || [],
    atRisk: isStreakAtRisk(),
    multiplier: getStreakMultiplier(streakData?.current || 0),
  };
}
```

**useLeaderboardMini.ts**
```typescript
function useLeaderboardMini(scope: 'global' | 'class' | 'friends') {
  const { data, isLoading } = useQuery(
    ['leaderboard', scope],
    () => fetchLeaderboard(scope, 10), // Top 10
    {
      staleTime: 60000, // 1 minuto
    }
  );

  const currentUserEntry = data?.entries.find(e => e.isCurrentUser);
  const userRank = currentUserEntry?.rank || 0;
  const userRankChange = currentUserEntry?.rankChange || 0;

  return {
    entries: data?.entries || [],
    userRank,
    userRankChange,
    loading: isLoading,
  };
}
```

### API Endpoints

```typescript
// GET /api/gamification/:userId
// Obtiene datos completos de gamificacion
Response: {
  stats: UserGamificationStats;
  quests: Quest[];
  leaderboard: LeaderboardEntry[];
  achievements: Achievement[];
  notifications: Notification[];
}

// GET /api/quests/:userId
// Obtiene quests activos del usuario
Response: {
  daily: Quest[];
  weekly: Quest[];
  special: Quest[];
}

// POST /api/quests/:questId/claim
// Reclama recompensa de quest completado
Request: {
  userId: string;
}
Response: {
  rewards: {
    cacao: number;
    xp: number;
    items: string[];
  };
  newBalance: {
    cacao: number;
    xp: number;
  };
}

// GET /api/streak/:userId
// Obtiene datos de racha del usuario
Response: {
  current: number;
  longest: number;
  calendar: StreakDay[];
  lastActivity: string;
  nextMilestone: number;
}

// GET /api/multipliers/:userId
// Obtiene multiplicadores activos
Response: {
  multipliers: Multiplier[];
  totalXP: number;
  totalCacao: number;
}

// POST /api/multipliers/activate
// Activa multiplicador consumible
Request: {
  userId: string;
  itemId: string;
}
Response: {
  multiplier: Multiplier;
  expiresAt: string;
}
```

### Estructura de Archivos

```
src/
  pages/
    GamificationPage/
      index.tsx
      GamificationPage.tsx
      GamificationPage.module.css

      components/
        RankSection.tsx              # Seccion de rango y XP
        QuestSection.tsx             # Seccion de quests
        StreakSection.tsx            # Seccion de racha
        MultiplierSection.tsx        # Seccion de multiplicadores
        BalanceSection.tsx           # Seccion de economia
        LeaderboardMini.tsx          # Mini leaderboard
        AchievementsPreview.tsx      # Preview de logros
        StatsSection.tsx             # Estadisticas avanzadas
        QuickActions.tsx             # Acciones rapidas

      hooks/
        useGamificationData.ts       # Datos de gamificacion
        useQuestSystem.ts            # Sistema de quests
        useStreakSystem.ts           # Sistema de rachas
        useLeaderboardMini.ts        # Mini leaderboard
        useMultipliers.ts            # Multiplicadores

      utils/
        questHelpers.ts              # Helpers de quests
        streakCalculator.ts          # Calculo de rachas
        multiplierCalculator.ts      # Calculo de multiplicadores

      types/
        gamification.types.ts        # Tipos TypeScript
```

---

## Definicion de Terminado (DoD)

### Desarrollo
- [ ] Componente `GamificationPage` implementado con TypeScript
- [ ] Dashboard de rangos y XP funcional con animaciones
- [ ] Sistema de quests diarios/semanales operativo
- [ ] Contador de rachas con calendario funcional
- [ ] Visualizacion de multiplicadores activos
- [ ] Balance de Cacao con graficas e historial
- [ ] Mini-leaderboard con comparaciones sociales
- [ ] Preview de proximos logros
- [ ] Estadisticas avanzadas con graficas
- [ ] Sistema de reclamacion de recompensas
- [ ] Responsive design 100% funcional (320px-2560px)
- [ ] Refresh automatico de datos cada 30 segundos

### Accesibilidad
- [ ] Navegacion completa por teclado
- [ ] ARIA labels en todos los widgets
- [ ] Contraste WCAG 2.1 AA compliant
- [ ] Compatible con lectores de pantalla
- [ ] Alternativas textuales para graficas
- [ ] Soporte para modo de alto contraste

### Testing
- [ ] Tests unitarios de componentes (>80% cobertura)
- [ ] Tests de hooks personalizados
- [ ] Tests de integracion con API
- [ ] Tests E2E de flujos principales
- [ ] Tests de accesibilidad automatizados
- [ ] Tests de performance (Lighthouse >90)
- [ ] Tests en multiples navegadores
- [ ] Tests en dispositivos moviles

### Documentacion
- [ ] Documentacion de componentes
- [ ] Documentacion de API endpoints
- [ ] Guia de integracion de nuevos quests
- [ ] Storybook stories de componentes principales

---

## Dependencias

### Depende de (Bloqueantes)
- **EPIC-001**: Sistema de Economia (Cacao) - Balance y transacciones
- **EPIC-002**: Sistema de Rangos (K'in) - Rangos y XP
- **EPIC-003**: Sistema de Logros (Glyphs) - Achievements
- **EPIC-004**: Sistema Social - Leaderboards

### Bloquea a (Posteriores)
- **US-005-03**: AchievementsPage - Usa preview de logros
- **US-005-04**: LeaderboardPage - Usa mini-leaderboard

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigacion |
|--------|--------------|---------|------------|
| Dashboard sobrecargado visualmente | Media | Alto | Priorizar contenido clave, usar cards colapsables, implementar tabs |
| Performance con muchos datos | Media | Alto | Implementar paginacion, virtualizacion, caching agresivo |
| Quests no se actualizan en tiempo real | Baja | Medio | WebSockets para updates en tiempo real, fallback polling cada 30s |
| Graficas causan lag en mobile | Media | Medio | Lazy load de graficas, usar canvas en vez de SVG, simplificar en mobile |

---

## Estimacion Detallada

### Desglose de Tareas (21 SP = 3.5 dias)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseno de wireframes y UX flows | 6h | UX Designer |
| Arquitectura de componentes | 4h | Tech Lead |
| Implementar GamificationPage principal | 10h | Frontend Dev |
| Desarrollar seccion de rangos y XP | 6h | Frontend Dev |
| Implementar sistema de quests | 12h | Frontend + Backend |
| Desarrollar contador de rachas | 8h | Frontend Dev |
| Implementar multiplicadores | 6h | Frontend Dev |
| Desarrollar seccion de balance | 8h | Frontend Dev |
| Implementar mini-leaderboard | 6h | Frontend Dev |
| Desarrollar preview de logros | 4h | Frontend Dev |
| Implementar estadisticas avanzadas | 10h | Frontend Dev |
| Integrar graficas y visualizaciones | 8h | Frontend Dev |
| API endpoints backend | 12h | Backend Dev |
| Sistema de reclamacion de recompensas | 8h | Fullstack |
| Responsive design | 10h | Frontend Dev |
| Accesibilidad | 6h | Frontend Dev |
| Testing completo | 16h | QA + Devs |
| Documentacion | 6h | Tech Lead |
| **TOTAL** | **146h** | **~3.5 dias (equipo de 6)** |

---

## Tags

#epic-005 #phase-1 #gamification-page #dashboard #quests #streaks #multipliers #leaderboard #pending

---

## Referencias

- [EP005 README](../README.md)
- [US-005-01: ExercisePage](./US-005-01-exercise-page.md)
- [Sistema de Diseño Maya](../documentacion/sistema-diseno-maya.md)

---

**Creado**: TBD
**Ultima Actualizacion**: TBD
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente de Aprobacion
