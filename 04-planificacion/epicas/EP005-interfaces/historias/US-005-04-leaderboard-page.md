# US-005-04: LeaderboardPage - Rankings y Competencia

## Informacion Basica

- **ID**: US-005-04
- **Titulo**: Rankings y Competencia Saludable
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 1 - Core Student Pages
- **Sprint**: TBD
- **Estimacion**: 13 Story Points
- **Complejidad**: Media
- **Prioridad**: Alta
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante competitivo de la plataforma Gamilit
**Quiero** visualizar rankings completos y comparar mi rendimiento con otros estudiantes en diferentes categorias y periodos de tiempo
**Para** mantenerme motivado a mejorar, celebrar mis logros, y participar en una competencia saludable con mis compañeros

---

## Valor de Negocio

### Impacto Educativo
- **Competencia Saludable**: Rankings que motivan sin generar presion negativa o ansiedad
- **Motivacion Social**: Comparacion con pares que incentiva mejora continua
- **Reconocimiento Publico**: Visibilidad de logros que genera estatus y orgullo
- **Engagement Aumentado**: Competencias que incrementan uso diario de la plataforma

### Metricas de Exito
- **Leaderboard Engagement**: >65% de usuarios consultan leaderboard semanalmente
- **Competitive Participation**: >50% de usuarios activamente compiten por subir posiciones
- **Positive Impact**: <5% de usuarios reportan ansiedad por rankings
- **Daily Active Users**: +20% incremento en usuarios que regresan diariamente
- **Social Interaction**: +40% interacciones entre estudiantes (mensajes, grupos)

---

## Descripcion de la Pagina

### Proposito
LeaderboardPage muestra rankings completos de estudiantes en diferentes categorias (XP, Cacao, Logros, Precision), scopes (Global, Clase, Amigos), y periodos de tiempo (Diario, Semanal, Mensual, Todo el Tiempo). Fomenta competencia saludable con destacados visuales y celebraciones.

### Funcionalidades Principales
1. **Rankings Multiples**: XP, Cacao ganado, Logros desbloqueados, Precision, Rachas
2. **Scopes de Comparacion**: Global (todos), Clase/Grupo, Amigos
3. **Periodos Temporales**: Diario, Semanal, Mensual, Anual, Todo el Tiempo
4. **Podio Destacado**: Top 3 con visualizacion especial tipo podio
5. **Posicion Usuario**: Destacado de posicion actual con indicador de cambio
6. **Perfiles Rapidos**: Popup con stats basicas al hacer clic en usuario
7. **Historial de Cambios**: Grafica de evolucion de posicion en el tiempo
8. **Competencias Activas**: Eventos especiales y challenges temporales

---

## Componentes a Utilizar

### Componentes Sociales (10 componentes)
- **LeaderboardTable**: Tabla principal de ranking
- **LeaderboardEntry**: Fila individual de ranking
- **PodiumDisplay**: Podio visual de top 3
- **RankChangeIndicator**: Indicador de cambio (subio/bajo)
- **LeaderboardFilter**: Controles de filtrado
- **UserHighlight**: Destacado de usuario actual
- **TimeRangeSelector**: Selector de periodo temporal
- **CategorySelector**: Selector de categoria de ranking
- **GroupCard**: Tarjeta de grupo (para scope "Clase")
- **UserProfilePopup**: Popup con perfil rapido

### Componentes de Rango (4 componentes)
- **RankBadge**: Badge de rango K'in del usuario
- **XPProgressBar**: Barra de XP
- **RankProgress**: Progreso de rango
- **LevelUpAnimation**: Celebracion de subida

### Componentes de Logros (2 componentes)
- **GlyphCard**: Logros destacados del usuario
- **AchievementShowcase**: Showcase de logros

### Componentes de Economia (3 componentes)
- **CacaoBalance**: Balance de usuario en ranking
- **CacaoIcon**: Icono de moneda
- **CacaoCounter**: Contador animado

### Componentes de Mecanicas (2 componentes)
- **StreakCounter**: Contador de racha del usuario
- **ComboCounter**: Combo de victorias

### Componentes de Media (1 componente)
- **Avatar**: Avatar del usuario en rankings

### Componentes de UI Genericos (12 componentes)
- **Table**: Tabla responsiva de datos
- **Card**: Contenedores de contenido
- **Badge**: Badges de estado y posicion
- **Button**: Botones de accion
- **Tabs**: Tabs de navegacion entre categorias
- **Dropdown**: Dropdowns de seleccion
- **Tooltip**: Tooltips informativos
- **Modal**: Modal de perfil detallado
- **EmptyState**: Estado vacio (sin rankings)
- **Skeleton**: Placeholders de carga
- **RefreshButton**: Boton de actualizacion
- **ErrorBoundary**: Manejo de errores

**Total de Componentes Utilizados**: 34 componentes

---

## Criterios de Aceptacion

### CA-01: Tabla de Rankings Completa
**Dado** que un estudiante accede a LeaderboardPage
**Cuando** la pagina carga
**Entonces** debe:
- Mostrar tabla de rankings con top 100 usuarios (paginado)
- Columnas: Posicion, Avatar, Nombre, Rango K'in, Puntos, Cambio
- Destacar posicion del usuario actual con background diferente
- Mostrar indicador de cambio (▲ subio X, ▼ bajo X, = igual)
- Permitir scroll infinito o paginacion
- Mostrar skeleton durante carga
- Actualizar datos cada 60 segundos automaticamente
- Mostrar timestamp de ultima actualizacion

### CA-02: Podio Visual de Top 3
**Dado** que existen al menos 3 usuarios en el ranking
**Cuando** se visualiza la parte superior del leaderboard
**Entonces** debe:
- Mostrar podio visual con posiciones 1, 2, 3 en altura diferente
- **Oro** (1er lugar): Mas alto, efecto dorado brillante, corona
- **Plata** (2do lugar): Altura media, efecto plateado
- **Bronce** (3er lugar): Mas bajo, efecto bronceado
- Mostrar avatar grande de cada usuario
- Mostrar nombre, rango K'in, y puntos
- Animar aparicion del podio con efecto suave
- Permitir clic para ver perfil completo
- Mostrar confetti animado si usuario actual esta en top 3

### CA-03: Sistema de Categorias
**Dado** que existen multiples categorias de ranking
**Cuando** el usuario cambia de categoria
**Entonces** debe:
- **XP Total**: Ranking por experiencia acumulada
- **Cacao Ganado**: Ranking por Cacao obtenido (periodo)
- **Logros**: Ranking por numero de logros desbloqueados
- **Precision**: Ranking por precision promedio en ejercicios
- **Racha**: Ranking por racha diaria actual
- **Ejercicios Completados**: Ranking por cantidad de ejercicios
- Mantener filtros de scope y periodo al cambiar categoria
- Actualizar tabla inmediatamente sin recargar pagina
- Mostrar loading suave durante transicion
- Guardar preferencia de categoria del usuario

### CA-04: Scopes de Comparacion
**Dado** que existen diferentes alcances de comparacion
**Cuando** el usuario selecciona un scope
**Entonces** debe:
- **Global**: Todos los usuarios de la plataforma
- **Clase/Grupo**: Solo usuarios del mismo grupo/clase
- **Amigos**: Solo usuarios en lista de amigos
- Indicar numero de usuarios en scope actual (ej: "1,245 usuarios")
- Actualizar podio y tabla segun scope seleccionado
- Mostrar mensaje si no hay suficientes usuarios en scope
- Permitir cambiar scope con dropdown o tabs
- Guardar preferencia de scope

### CA-05: Periodos Temporales
**Dado** que se pueden comparar rankings en diferentes periodos
**Cuando** el usuario selecciona un periodo
**Entonces** debe:
- **Diario**: Ranking de puntos ganados hoy
- **Semanal**: Ranking de puntos ganados esta semana
- **Mensual**: Ranking de puntos ganados este mes
- **Anual**: Ranking de puntos ganados este año
- **Todo el Tiempo**: Ranking historico total
- Mostrar indicador visual del periodo activo
- Indicar cuando se reinicia el periodo (ej: "Reinicia en 6h 23m")
- Mostrar historico de posiciones en periodos anteriores
- Animar cambio de periodo sin brusquedad

### CA-06: Posicion y Cambios del Usuario
**Dado** que el usuario esta en el ranking
**Cuando** visualiza su posicion
**Entonces** debe:
- Destacar su fila con background de color diferente
- Mostrar su posicion actual numericamente
- Indicar cambio desde periodo anterior con flecha y numero
  - ▲ Verde: "Subiste 5 posiciones"
  - ▼ Rojo: "Bajaste 3 posiciones"
  - = Gris: "Sin cambios"
- Scroll automatico a su posicion al cargar pagina (opcional)
- Boton "Ver mi posicion" que scrollea a su fila
- Mostrar distancia con el siguiente usuario (ej: "-45 XP del #49")
- Mostrar lo que necesita para subir al siguiente hito (ej: top 100, top 50, top 10)

### CA-07: Perfiles Rapidos de Usuarios
**Dado** que el usuario hace clic en otro estudiante del ranking
**Cuando** se abre el perfil rapido
**Entonces** debe:
- Mostrar popup/modal con informacion basica:
  - Avatar grande
  - Nombre completo
  - Rango K'in actual
  - XP total y balance Cacao
  - Logros destacados (showcase)
  - Racha actual
  - Estadisticas clave (precision, ejercicios completados)
- Opciones de interaccion:
  - Agregar como amigo (si no lo es)
  - Enviar mensaje (si habilitado)
  - Ver perfil completo
- Cerrar con X, ESC, o clic fuera del modal
- Animacion suave de apertura/cierre

### CA-08: Historial y Evolucion
**Dado** que el usuario tiene historial de posiciones
**Cuando** visualiza su seccion de historial
**Entonces** debe:
- Mostrar grafica de evolucion de posicion en el tiempo
- Eje X: Tiempo (ultimos 7/30 dias)
- Eje Y: Posicion en ranking
- Indicar hitos importantes (entro a top 10, etc.)
- Permitir comparar con otros usuarios (opcional)
- Mostrar mejor posicion historica alcanzada
- Indicar tendencia general (subiendo, bajando, estable)

### CA-09: Responsive y Mobile-First
**Dado** que el usuario accede desde cualquier dispositivo
**Cuando** carga LeaderboardPage
**Entonces** debe:
- Adaptar tabla a pantallas desde 320px hasta 2560px
- En mobile: Ocultar columnas menos importantes, mantener esenciales
- Podio responsive: stack vertical en mobile, horizontal en desktop
- Touch-friendly: tap para expandir detalles de usuario
- Scroll suave y natural
- Tiempo de carga <2 segundos
- Lazy loading de filas fuera de viewport

### CA-10: Accesibilidad WCAG 2.1 AA
**Dado** que un usuario con necesidades especiales usa la pagina
**Cuando** interactua con LeaderboardPage
**Entonces** debe:
- Navegacion por teclado (Tab, Enter, Arrows)
- ARIA labels en tabla (headers, rows, cells)
- Describir posiciones y cambios para lectores de pantalla
- Contraste de color >4.5:1
- Alternativas textuales para iconos y graficas
- Anunciar cambios dinamicos (filtros, actualizaciones)
- Focus visible en elementos interactivos

---

## Wireframes y Mockups

### Desktop Layout (1920x1080)
```
┌─────────────────────────────────────────────────────────────────────────────────┐
│ [☰] Gamilit                Rankings                      [🔔] [👤 Ana Lopez]   │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                   │
│  🏆 LEADERBOARDS - COMPETENCIA SALUDABLE                                         │
│                                                                                   │
│  [XP Total] [💰 Cacao] [🏅 Logros] [🎯 Precision] [🔥 Racha]                   │
│                                                                                   │
│  [🌍 Global (1,245)] [🏫 Mi Clase (32)] [👥 Amigos (18)]                       │
│                                                                                   │
│  [📅 Diario] [Semanal] [Mensual] [Anual] [Todo el Tiempo]   [🔄 Actualizar]    │
│                                                                                   │
│  ┌─────────────────────────────────────────────────────────────────────────────┐│
│  │  🏆 TOP 3 - PODIO DE HONOR                                                  ││
│  │                                                                             ││
│  │      ┌─────┐        ┌─────┐        ┌─────┐                                ││
│  │      │ 🥈 │        │ 🥇👑│        │ 🥉 │                                ││
│  │      │[Ava]│        │[Ava]│        │[Ava]│                                ││
│  │      │Sofia│        │Carlos│       │Diego│                                ││
│  │      │ R.  │        │  M.  │       │ P.  │                                ││
│  │      │2,120│        │2,450│        │1,890│                                ││
│  │      │ XP  │        │ XP  │        │ XP  │                                ││
│  │      └─────┘        └─────┘        └─────┘                                ││
│  │    [2do Lugar]   [1er Lugar]    [3er Lugar]                               ││
│  └─────────────────────────────────────────────────────────────────────────────┘│
│                                                                                   │
│  ┌─────────────────────────────────────────────────────────────────────────────┐│
│  │ # │Avatar│ Nombre        │ Rango K'in │ XP    │ Cambio │ Accion            ││
│  ├───┼──────┼───────────────┼────────────┼───────┼────────┼───────────────────┤│
│  │ 1 │ [👤] │ Carlos M.     │ BALAM ⭐   │ 2,450 │ = 0    │ [Ver Perfil]      ││
│  │ 2 │ [👤] │ Sofia R.      │ IX ⭐      │ 2,120 │ ▲ +1   │ [Ver Perfil]      ││
│  │ 3 │ [👤] │ Diego P.      │ IX ⭐      │ 1,890 │ ▼ -1   │ [Ver Perfil]      ││
│  │ 4 │ [👤] │ Laura G.      │ BALAM ⭐   │ 1,650 │ ▲ +3   │ [Ver Perfil]      ││
│  │ 5 │ [👤] │ Ana Lopez (TU)│ BALAM ⭐   │ 1,450 │ ▲ +2   │ [Ver Perfil]      ││
│  │ 6 │ [👤] │ Miguel A.     │ K'AN ⭐    │ 1,320 │ = 0    │ [Ver Perfil]      ││
│  │ 7 │ [👤] │ Emma L.       │ K'AN ⭐    │ 1,280 │ ▼ -2   │ [Ver Perfil]      ││
│  │ 8 │ [👤] │ Juan C.       │ K'AN ⭐    │ 1,150 │ ▲ +5   │ [Ver Perfil]      ││
│  │ 9 │ [👤] │ Maria V.      │ AKBAL ⭐   │ 1,080 │ = 0    │ [Ver Perfil]      ││
│  │10 │ [👤] │ Pedro S.      │ AKBAL ⭐   │ 1,020 │ ▼ -1   │ [Ver Perfil]      ││
│  │...│  ... │ ...           │ ...        │ ...   │ ...    │ ...               ││
│  └─────────────────────────────────────────────────────────────────────────────┘│
│                                                                                   │
│  [Ver mi posicion]  |  [Cargar mas...]                                           │
│                                                                                   │
│  ┌─────────────────────────────────────────────────────────────────────────────┐│
│  │ 📊 TU EVOLUCION                                                             ││
│  │                                                                             ││
│  │  Posicion #5 (▲ Subiste 2 posiciones esta semana)                          ││
│  │  Mejor posicion: #3 (Hace 2 semanas)                                       ││
│  │  Para top 3 necesitas: +440 XP                                             ││
│  │                                                                             ││
│  │  [Grafica de evolucion de posicion en ultimos 30 dias]                     ││
│  └─────────────────────────────────────────────────────────────────────────────┘│
│                                                                                   │
│  Actualizado hace 30 segundos                                                    │
│                                                                                   │
└─────────────────────────────────────────────────────────────────────────────────┘
```

### Mobile Layout (375x667)
```
┌─────────────────────────────────┐
│ [☰] Rankings             [🔔]  │
├─────────────────────────────────┤
│                                 │
│  [XP] [💰] [🏅] [🎯] [🔥]      │
│                                 │
│  [Global ▼]  [Semanal ▼]  [🔄] │
│                                 │
│  🏆 TOP 3                       │
│  ┌─────────────────────────┐   │
│  │     ┌───┐               │   │
│  │     │🥇 │               │   │
│  │     │[A]│               │   │
│  │     │C.M│               │   │
│  │     │2.4k│               │   │
│  │     └───┘               │   │
│  │ ┌───┐       ┌───┐       │   │
│  │ │🥈 │       │🥉 │       │   │
│  │ │[A]│       │[A]│       │   │
│  │ │S.R│       │D.P│       │   │
│  │ │2.1k│       │1.9k│       │   │
│  │ └───┘       └───┘       │   │
│  └─────────────────────────┘   │
│                                 │
│  RANKING                        │
│  ┌─────────────────────────┐   │
│  │ 4. Laura G.   1,650 ▲+3 │   │
│  └─────────────────────────┘   │
│  ┌─────────────────────────┐   │
│  │ 5. TU - Ana L. 1,450 ▲+2│   │
│  └─────────────────────────┘   │
│  ┌─────────────────────────┐   │
│  │ 6. Miguel A.  1,320 = 0 │   │
│  └─────────────────────────┘   │
│  ┌─────────────────────────┐   │
│  │ 7. Emma L.    1,280 ▼-2 │   │
│  └─────────────────────────┘   │
│  ┌─────────────────────────┐   │
│  │ 8. Juan C.    1,150 ▲+5 │   │
│  └─────────────────────────┘   │
│                                 │
│  [Cargar mas...]                │
│                                 │
│  📊 TU POSICION                 │
│  #5 (▲ +2 esta semana)          │
│  Para top 3: +440 XP            │
│                                 │
└─────────────────────────────────┘
```

### Modal de Perfil Rapido
```
┌──────────────────────────────────┐
│  [X]                             │
│                                  │
│      ┌────────────┐              │
│      │  [Avatar]  │              │
│      │   Grande   │              │
│      └────────────┘              │
│                                  │
│  Sofia Rodriguez                 │
│  🏆 Rango: IX (Viento)           │
│  #2 en Ranking Global            │
│                                  │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│                                  │
│  ⭐ 2,120 XP Total               │
│  💰 1,850 Cacao                  │
│  🔥 Racha: 8 dias                │
│  🎯 Precision: 94%               │
│                                  │
│  🏅 LOGROS DESTACADOS            │
│  [🏆] [🏆] [🏆]                  │
│                                  │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│                                  │
│  [➕ Agregar Amigo]              │
│  [💬 Enviar Mensaje]             │
│  [👤 Ver Perfil Completo]        │
│                                  │
└──────────────────────────────────┘
```

---

## Especificaciones Tecnicas

### Arquitectura de Componentes

#### Componente Principal: `LeaderboardPage.tsx`
```typescript
interface LeaderboardPageProps {
  userId: string;
}

interface LeaderboardPageState {
  entries: LeaderboardEntry[];
  podium: LeaderboardEntry[];
  currentUserEntry: LeaderboardEntry | null;
  filters: LeaderboardFilters;
  loading: boolean;
  lastUpdated: Date;
  selectedUser: LeaderboardEntry | null;
}

interface LeaderboardEntry {
  userId: string;
  rank: number;
  previousRank: number;
  rankChange: number; // positivo = subio, negativo = bajo
  avatar: string;
  name: string;
  kinRank: KinRank;
  points: number; // XP, Cacao, etc segun categoria
  isCurrentUser: boolean;
  badges: string[]; // Logros destacados
  streak: number;
  accuracy: number;
}

interface LeaderboardFilters {
  category: LeaderboardCategory;
  scope: 'global' | 'class' | 'friends';
  period: 'daily' | 'weekly' | 'monthly' | 'yearly' | 'alltime';
}

type LeaderboardCategory =
  | 'xp'
  | 'cacao'
  | 'achievements'
  | 'accuracy'
  | 'streak'
  | 'exercises';
```

#### Hooks Personalizados

**useLeaderboard.ts**
```typescript
function useLeaderboard(filters: LeaderboardFilters, userId: string) {
  const { data, isLoading, error, refetch } = useQuery(
    ['leaderboard', filters],
    () => fetchLeaderboard(filters),
    {
      staleTime: 60000, // 1 minuto
      refetchInterval: 60000, // Actualizar cada minuto
    }
  );

  const currentUserEntry = useMemo(() => {
    return data?.entries.find(e => e.userId === userId) || null;
  }, [data, userId]);

  const podium = useMemo(() => {
    return data?.entries.slice(0, 3) || [];
  }, [data]);

  return {
    entries: data?.entries || [],
    podium,
    currentUserEntry,
    totalUsers: data?.totalUsers || 0,
    loading: isLoading,
    error,
    refresh: refetch,
    lastUpdated: data?.lastUpdated,
  };
}
```

**useUserProfile.ts**
```typescript
function useUserProfile(userId: string | null) {
  const [profile, setProfile] = useState<UserProfile | null>(null);
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    if (!userId) {
      setProfile(null);
      return;
    }

    setLoading(true);
    fetchUserProfile(userId)
      .then(setProfile)
      .finally(() => setLoading(false));
  }, [userId]);

  return { profile, loading };
}
```

### API Endpoints

```typescript
// GET /api/leaderboard
// Obtiene leaderboard completo
Query Params: {
  category: 'xp' | 'cacao' | 'achievements' | 'accuracy' | 'streak';
  scope: 'global' | 'class' | 'friends';
  period: 'daily' | 'weekly' | 'monthly' | 'yearly' | 'alltime';
  limit?: number; // default 100
  offset?: number; // para paginacion
}
Response: {
  entries: LeaderboardEntry[];
  totalUsers: number;
  lastUpdated: string;
  periodEndsAt: string; // Cuando se reinicia el periodo
}

// GET /api/leaderboard/user/:userId
// Obtiene posicion especifica de un usuario
Response: {
  entry: LeaderboardEntry;
  nextEntry: LeaderboardEntry | null; // Usuario inmediatamente arriba
  pointsToNext: number; // Puntos necesarios para alcanzar al siguiente
}

// GET /api/leaderboard/history/:userId
// Obtiene historial de posiciones del usuario
Query Params: {
  period: 'week' | 'month';
}
Response: {
  history: Array<{
    date: string;
    rank: number;
    points: number;
  }>;
  bestRank: number;
  bestRankDate: string;
  trend: 'up' | 'down' | 'stable';
}

// GET /api/users/:userId/profile-quick
// Obtiene perfil rapido para popup
Response: {
  userId: string;
  name: string;
  avatar: string;
  rank: KinRank;
  xp: number;
  cacao: number;
  streak: number;
  accuracy: number;
  showcaseAchievements: Achievement[];
  isFriend: boolean;
}
```

### Estructura de Archivos

```
src/
  pages/
    LeaderboardPage/
      index.tsx
      LeaderboardPage.tsx
      LeaderboardPage.module.css

      components/
        PodiumDisplay.tsx            # Podio top 3
        LeaderboardTable.tsx         # Tabla de rankings
        LeaderboardRow.tsx           # Fila individual
        FilterBar.tsx                # Controles de filtros
        UserProfileModal.tsx         # Modal de perfil rapido
        CurrentUserHighlight.tsx     # Destacado del usuario actual
        EvolutionChart.tsx           # Grafica de evolucion
        RankChangeIndicator.tsx      # Indicador de cambio

      hooks/
        useLeaderboard.ts            # Hook de leaderboard
        useUserProfile.ts            # Hook de perfil
        useLeaderboardFilters.ts     # Hook de filtros
        useAutoRefresh.ts            # Hook de auto-refresh

      utils/
        rankCalculator.ts            # Calculo de rankings
        changeIndicator.ts           # Indicadores de cambio

      types/
        leaderboard.types.ts         # Tipos TypeScript
```

---

## Definicion de Terminado (DoD)

### Desarrollo
- [ ] Componente `LeaderboardPage` implementado
- [ ] Tabla de rankings con paginacion
- [ ] Podio visual de top 3
- [ ] Sistema de categorias funcional
- [ ] Scopes de comparacion
- [ ] Periodos temporales
- [ ] Destacado de posicion usuario
- [ ] Perfiles rapidos
- [ ] Historial de cambios
- [ ] Auto-refresh cada 60 segundos
- [ ] Responsive design completo

### Accesibilidad
- [ ] Navegacion por teclado
- [ ] ARIA labels en tabla
- [ ] Contraste WCAG 2.1 AA
- [ ] Compatible con lectores de pantalla

### Testing
- [ ] Tests unitarios (>80%)
- [ ] Tests de hooks
- [ ] Tests de integracion
- [ ] Tests E2E
- [ ] Tests de accesibilidad
- [ ] Tests de performance

---

## Dependencias

### Depende de
- **EPIC-002**: Sistema de Rangos (K'in)
- **EPIC-004**: Sistema Social - Leaderboards
- **US-005-02**: GamificationPage - Usa mini-leaderboard

### Bloquea a
- **US-005-05**: SettingsPage - Usa preferencias de privacidad

---

## Riesgos y Mitigaciones

| Riesgo | Prob. | Impacto | Mitigacion |
|--------|-------|---------|------------|
| Rankings causan ansiedad en estudiantes | Media | Alto | Mensajes positivos, opcion de ocultarse, enfasis en progreso personal |
| Performance con miles de usuarios | Alta | Medio | Paginacion, virtualizacion, indexacion DB, caching |
| Actualizaciones en tiempo real causan lag | Media | Medio | Polling cada 60s en vez de websockets, loading suave |

---

## Estimacion Detallada

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseno UI/UX | 4h | UX Designer |
| Implementar tabla de rankings | 8h | Frontend Dev |
| Podio visual | 4h | Frontend Dev |
| Sistema de filtros | 6h | Frontend Dev |
| Perfiles rapidos | 4h | Frontend Dev |
| Historial y graficas | 6h | Frontend Dev |
| API endpoints | 8h | Backend Dev |
| Auto-refresh | 3h | Frontend Dev |
| Responsive design | 6h | Frontend Dev |
| Testing | 10h | QA + Devs |
| Documentacion | 3h | Tech Lead |
| **TOTAL** | **62h** | **~2 dias (equipo de 5)** |

---

## Tags

#epic-005 #phase-1 #leaderboard-page #rankings #competition #social #pending

---

**Creado**: TBD
**Ultima Actualizacion**: TBD
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente de Aprobacion
