# Componentes Compartidos - Frontend GAMILIT Platform v2

**Proyecto:** GAMILIT Platform v2
**Fecha:** 2025-10-27 (Corregido: 2025-10-28)
**Total de Componentes:** 100+
**Estado:** 6 componentes NO implementados (marcados explícitamente)

---

## 1. Resumen Ejecutivo

El frontend de GAMILIT implementa una biblioteca de **componentes compartidos** organizados en capas siguiendo principios de **Atomic Design**. Los componentes son reutilizables, tipados y temáticos (Detective theme).

**IMPORTANTE:** Varios componentes documentados NO están implementados. Verificar estado antes de usar.

### Organización:

- **Base (UI Primitives):** 12+ componentes (IMPLEMENTADOS)
- **Layout:** 7+ componentes (3 NO IMPLEMENTADOS)
- **Mechanics:** 10+ componentes (2 NO IMPLEMENTADOS)
- **Specialized:** 15+ componentes (IMPLEMENTADOS)
- **Celebrations:** 5+ componentes (IMPLEMENTADOS)

### Componentes NO Implementados:
- GamifiedHeader
- GamilitSidebar
- DetectiveFooter
- Breadcrumbs
- HintPanel
- TimerDisplay

---

## 2. Estructura de Componentes

```
src/shared/components/
├── base/                    # UI Primitives (Atoms)
│   ├── DetectiveButton.tsx
│   ├── DetectiveCard.tsx
│   ├── InputDetective.tsx
│   ├── ProgressBar.tsx
│   ├── RankBadge.tsx
│   ├── StatusBadge.tsx
│   ├── Toast.tsx
│   ├── LoadingOverlay.tsx
│   ├── ColorfulCard.tsx
│   └── EnhancedCard.tsx
│
├── layout/                  # Layout Components
│   ├── GamifiedHeader.tsx          # NO IMPLEMENTADO
│   ├── GamilitSidebar.tsx          # NO IMPLEMENTADO
│   ├── DetectiveContainer.tsx
│   ├── DetectiveFooter.tsx         # NO IMPLEMENTADO
│   └── DetectiveGrid.tsx
│
├── mechanics/               # Exercise Components
│   ├── BaseExercise.tsx
│   ├── ExerciseHeader.tsx
│   ├── ExerciseFooter.tsx
│   ├── FeedbackModal.tsx
│   ├── ScoreDisplay.tsx
│   ├── HintPanel.tsx               # NO IMPLEMENTADO
│   └── TimerDisplay.tsx            # NO IMPLEMENTADO
│
├── specialized/             # Domain-Specific
│   ├── gamification/
│   ├── social/
│   └── educational/
│
├── celebrations/            # Feedback & Rewards
│   ├── Confetti.tsx
│   ├── LevelUpAnimation.tsx
│   └── RewardDisplay.tsx
│
└── common/                  # Utilities
    ├── Modal.tsx
    ├── Dropdown.tsx
    └── Tooltip.tsx
```

---

## 3. UI Primitives (Base)

### 3.1 DetectiveButton

**Props:**
```typescript
interface DetectiveButtonProps {
  children: React.ReactNode;
  variant?: 'primary' | 'secondary' | 'outline' | 'ghost';
  size?: 'sm' | 'md' | 'lg';
  isLoading?: boolean;
  disabled?: boolean;
  onClick?: () => void;
  icon?: React.ReactNode;
  fullWidth?: boolean;
}
```

**Ejemplo:**
```tsx
<DetectiveButton
  variant="primary"
  size="lg"
  icon={<Search />}
  onClick={handleSearch}
>
  Buscar Pistas
</DetectiveButton>
```

### 3.2 DetectiveCard

**Props:**
```typescript
interface DetectiveCardProps {
  children: React.ReactNode;
  title?: string;
  subtitle?: string;
  icon?: React.ReactNode;
  variant?: 'default' | 'gold' | 'orange';
  hoverable?: boolean;
  onClick?: () => void;
  className?: string;
}
```

**Ejemplo:**
```tsx
<DetectiveCard
  title="Módulo 1"
  subtitle="Comprensión Literal"
  icon={<BookOpen />}
  variant="orange"
  hoverable
  onClick={() => navigate('/module/1')}
>
  <ProgressBar progress={75} variant="detective" />
</DetectiveCard>
```

### 3.3 ProgressBar

**Ubicación:** `/shared/components/base/ProgressBar.tsx`

**Props:**
```typescript
export interface ProgressBarProps {
  progress: number;              // 0-100
  variant?: 'detective' | 'xp';  // Estilos visuales
  showLabel?: boolean;           // Mostrar porcentaje
  label?: string;                // Etiqueta personalizada
  className?: string;            // Clases CSS adicionales
  height?: 'sm' | 'md' | 'lg';   // Tamaño de la barra
}
```

**Ejemplo:**
```tsx
<ProgressBar
  progress={75}
  variant="xp"
  height="md"
  showLabel
/>
```

**Variantes disponibles:**
- `detective` - Naranja estilo detective
- `xp` - Azul estilo XP

**Nota:** Las props `max`, `animated` y `variant: 'coins'` NO están implementadas actualmente.

### 3.4 RankBadge

**Props:**
```typescript
interface RankBadgeProps {
  rank: MayaRank;
  showName?: boolean;
  showPrestige?: boolean;
  size?: 'xs' | 'sm' | 'md' | 'lg' | 'xl';
  animated?: boolean;
  onClick?: () => void;
}
```

**Ejemplo:**
```tsx
<RankBadge
  rank="HOLCATTE"
  showName
  showPrestige
  size="lg"
  animated
/>
```

---

## 4. Layout Components

### 4.1 GamifiedHeader - NO IMPLEMENTADO

**Estado:** Este componente está planificado pero NO implementado.

**Alternativas Actuales:**
- Se usa implementación custom en cada layout
- Header integrado en `DashboardLayout`
- No hay componente compartido actualmente

**Interfaz Planificada:**
```typescript
// PENDIENTE DE IMPLEMENTACION
interface GamifiedHeaderProps {
  user: User;
  xp: number;
  mlCoins: number;
  rank: MayaRank;
  notifications?: number;
  onProfileClick?: () => void;
  onNotificationsClick?: () => void;
}
```

**Prioridad:** Media - Componente util pero no bloqueante

**Accion:** NO intentar importar este componente. Usar implementacion custom en cada layout.

### 4.2 GamilitSidebar - NO IMPLEMENTADO

**Estado:** Este componente está planificado pero NO implementado.

**Alternativas Actuales:**
- Navegación integrada en cada layout específico
- No hay componente de sidebar compartido actualmente

**Interfaz Planificada:**
```typescript
// PENDIENTE DE IMPLEMENTACION
interface GamilitSidebarProps {
  userRole: 'student' | 'admin_teacher' | 'super_admin';
  currentPath: string;
  onNavigate?: (path: string) => void;
  collapsed?: boolean;
}
```

**Prioridad:** Media - Componente util pero no bloqueante

**Accion:** NO intentar importar este componente. Usar navegacion custom en cada layout.

### 4.3 DetectiveContainer

**Responsabilidad:** Container responsive con padding

```tsx
export const DetectiveContainer: React.FC<{ children: React.ReactNode }> = ({
  children,
}) => {
  return (
    <div className="detective-container max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      {children}
    </div>
  );
};
```

### 4.4 DetectiveFooter - NO IMPLEMENTADO

**Estado:** Este componente está planificado pero NO implementado.

**Alternativas Actuales:**
- Footer integrado en cada página según necesidades
- No hay componente de footer compartido actualmente

**Interfaz Planificada:**
```typescript
// PENDIENTE DE IMPLEMENTACION
interface DetectiveFooterProps {
  showLinks?: boolean;
  showSocialMedia?: boolean;
  compact?: boolean;
}
```

**Prioridad:** Baja - Componente estético, no bloqueante

**Accion:** NO intentar importar este componente. Implementar footer custom si es necesario.

### 4.5 Breadcrumbs - NO IMPLEMENTADO

**Estado:** Este componente está planificado pero NO implementado.

**Alternativas Actuales:**
- No hay sistema de breadcrumbs actualmente
- Navegación mediante botones "Volver" o enlaces directos

**Interfaz Planificada:**
```typescript
// PENDIENTE DE IMPLEMENTACION
interface BreadcrumbsProps {
  items: Array<{
    label: string;
    path?: string;
  }>;
  separator?: React.ReactNode;
}
```

**Prioridad:** Media - Útil para navegación pero no crítico

**Accion:** NO intentar importar este componente. Usar navegación manual.

---

## 5. Mechanics Components

### 5.1 BaseExercise

**Responsabilidad:** Wrapper base para todas las mecánicas

```tsx
interface BaseExerciseProps {
  exerciseId: string;
  title: string;
  instructions: string;
  difficulty: 'facil' | 'medio' | 'dificil' | 'experto';
  timeLimit?: number;
  allowHints?: boolean;
  onComplete: (result: ScoreResult) => void;
  children: React.ReactNode;
}
```

### 5.2 FeedbackModal

**Responsabilidad:** Modal de feedback con score

```tsx
interface FeedbackModalProps {
  isOpen: boolean;
  result: ScoreResult;
  onClose: () => void;
  showConfetti?: boolean;
}

export const FeedbackModal: React.FC<FeedbackModalProps> = ({
  isOpen,
  result,
  onClose,
  showConfetti = true,
}) => {
  return (
    <Modal isOpen={isOpen} onClose={onClose}>
      {showConfetti && result.grade === 'A+' && <Confetti />}

      <div className="feedback-content">
        <GradeDisplay grade={result.grade} />

        <ScoreBreakdown
          baseScore={result.baseScore}
          timeBonus={result.timeBonus}
          accuracyBonus={result.accuracyBonus}
          totalScore={result.totalScore}
        />

        <RewardsDisplay
          mlCoins={result.mlCoins}
          xpGained={result.xpGained}
        />

        <button onClick={onClose}>Continuar</button>
      </div>
    </Modal>
  );
};
```

### 5.3 HintPanel - NO IMPLEMENTADO

**Estado:** Este componente está planificado pero NO implementado.

**Alternativas Actuales:**
- Implementar lógica de pistas directamente en cada mecánica educativa
- No hay componente compartido de pistas actualmente

**Interfaz Planificada:**
```typescript
// PENDIENTE DE IMPLEMENTACION
interface HintPanelProps {
  hints: string[];
  maxHints?: number;
  hintsUsed: number;
  onRequestHint: () => void;
  cost?: number; // ML Coins
}
```

**Prioridad:** Media - Componente util pero no bloqueante

**Accion:** NO intentar importar este componente. Implementar lógica de pistas custom en cada ejercicio.

### 5.4 TimerDisplay - NO IMPLEMENTADO

**Estado:** Este componente está planificado pero NO implementado.

**Alternativas Actuales:**
- Implementar temporizador directamente en cada mecánica que lo requiera
- No hay componente compartido de timer actualmente

**Interfaz Planificada:**
```typescript
// PENDIENTE DE IMPLEMENTACION
interface TimerDisplayProps {
  duration: number; // segundos
  onTimeUp: () => void;
  showProgress?: boolean;
  variant?: 'countdown' | 'stopwatch';
  autoStart?: boolean;
}
```

**Prioridad:** Media - Útil para ejercicios con tiempo límite

**Accion:** NO intentar importar este componente. Implementar timer custom en cada ejercicio.

---

## 6. Specialized Components

### 6.1 Gamification Components

**EconomyDisplay:**
```tsx
<EconomyDisplay
  balance={balance}
  transactions={recentTransactions}
  compact
/>
```

**RankProgressCard:**
```tsx
<RankProgressCard
  currentRank={userProgress.currentRank}
  currentLevel={userProgress.currentLevel}
  currentXP={userProgress.currentXP}
  xpToNextLevel={userProgress.xpToNextLevel}
  multiplier={userProgress.multiplier}
/>
```

**MissionCard:**
```tsx
<MissionCard
  mission={mission}
  onClaim={handleClaim}
  showProgress
/>
```

### 6.2 Social Components

**AchievementCard:**
```tsx
<AchievementCard
  achievement={achievement}
  isUnlocked={achievement.isUnlocked}
  showProgress
  onClick={handleClick}
/>
```

**GuildCard:**
```tsx
<GuildCard
  guild={guild}
  isMember={isMember}
  onJoin={handleJoin}
  onLeave={handleLeave}
/>
```

**LeaderboardEntry:**
```tsx
<LeaderboardEntry
  entry={entry}
  position={entry.rank}
  isCurrentUser={entry.isCurrentUser}
/>
```

### 6.3 Educational Components

**ModuleCard:**
```tsx
<ModuleCard
  module={module}
  progress={progress}
  isLocked={module.is_locked}
  onClick={() => navigate(`/module/${module.id}`)}
/>
```

**ExerciseCard:**
```tsx
<ExerciseCard
  exercise={exercise}
  isCompleted={exercise.isCompleted}
  bestScore={exercise.bestScore}
  onClick={handleStart}
/>
```

---

## 7. Celebration Components

### 7.1 Confetti

```tsx
export const Confetti: React.FC = () => {
  useEffect(() => {
    const confetti = require('canvas-confetti');
    confetti({
      particleCount: 100,
      spread: 70,
      origin: { y: 0.6 },
    });
  }, []);

  return null;
};
```

### 7.2 LevelUpAnimation

```tsx
interface LevelUpAnimationProps {
  newLevel: number;
  onComplete: () => void;
}

export const LevelUpAnimation: React.FC<LevelUpAnimationProps> = ({
  newLevel,
  onComplete,
}) => {
  return (
    <motion.div
      initial={{ scale: 0, opacity: 0 }}
      animate={{ scale: 1, opacity: 1 }}
      exit={{ scale: 0, opacity: 0 }}
      className="level-up-animation"
    >
      <div className="level-up-content">
        <Trophy size={64} className="text-gold" />
        <h2>¡Nivel {newLevel}!</h2>
        <p>¡Sigue así, detective!</p>
      </div>
    </motion.div>
  );
};
```

---

## 8. Hooks Compartidos

### 8.1 useModules

```typescript
export const useModules = () => {
  const [modules, setModules] = useState<Module[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<Error | null>(null);

  useEffect(() => {
    const fetchModules = async () => {
      try {
        const data = await modulesAPI.getAll();
        setModules(data);
      } catch (err) {
        setError(err as Error);
      } finally {
        setIsLoading(false);
      }
    };

    fetchModules();
  }, []);

  return { modules, isLoading, error };
};
```

### 8.2 useAppNavigation (antes useNavigation)

**Ubicación:** `/shared/hooks/useNavigation.ts`

**Nombre correcto:** `useAppNavigation` (NO `useNavigation`)

```typescript
export const useAppNavigation = () => {
  const navigate = useNavigate();

  return {
    goToDashboard: () => navigate('/dashboard'),
    goToModule: (id: string) => navigate(`/module/${id}`),
    goToProfile: () => navigate('/profile'),
    goToLogin: () => navigate('/login'),
    goToRegister: () => navigate('/register'),
    goBack: () => navigate(-1)
  };
};
```

**Funciones disponibles:**
- ✅ `goToDashboard()` - Navega al dashboard
- ✅ `goToModule(id)` - Navega a un módulo específico
- ✅ `goToProfile()` - Navega al perfil
- ✅ `goToLogin()` - Navega al login
- ✅ `goToRegister()` - Navega al registro
- ✅ `goBack()` - Vuelve a la página anterior

**Funciones NO implementadas:**
- ❌ `goToExercise(moduleId, exerciseId)` - Pendiente de implementación

**Uso:**
```tsx
import { useAppNavigation } from '@shared/hooks/useNavigation';

const MyComponent = () => {
  const nav = useAppNavigation();

  return <button onClick={() => nav.goToModule('123')}>Ver Módulo</button>;
};
```

### 8.3 useExerciseSubmission

```typescript
export const useExerciseSubmission = (exerciseId: string) => {
  const [isSubmitting, setIsSubmitting] = useState(false);
  const { addCoins } = useEconomyStore();
  const { addXP } = useRanksStore();

  const submit = async (data: ExerciseSubmissionData) => {
    setIsSubmitting(true);

    try {
      const result = await mechanicsAPI.submit({
        mechanicId: exerciseId,
        ...data,
      });

      // Update stores
      addCoins(result.mlCoinsEarned, 'exercise_completion');
      addXP(result.xpEarned, 'exercise_completion');

      return result;
    } finally {
      setIsSubmitting(false);
    }
  };

  return { submit, isSubmitting };
};
```

---

## 9. Utilities y Helpers

### 9.1 Formatters

```typescript
// shared/utils/formatters.ts
export const formatMLCoins = (amount: number): string => {
  return `${amount.toLocaleString()} ML`;
};

export const formatXP = (xp: number): string => {
  return `${xp.toLocaleString()} XP`;
};

export const formatDate = (date: Date | string): string => {
  return format(new Date(date), 'dd/MM/yyyy');
};

export const formatTimeAgo = (date: Date | string): string => {
  return formatDistanceToNow(new Date(date), {
    addSuffix: true,
    locale: es,
  });
};
```

### 9.2 Validators

```typescript
// shared/utils/validators.ts
export const validateEmail = (email: string): boolean => {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
};

export const validatePassword = (password: string): {
  isValid: boolean;
  errors: string[];
} => {
  const errors: string[] = [];

  if (password.length < 8) {
    errors.push('Mínimo 8 caracteres');
  }
  if (!/[A-Z]/.test(password)) {
    errors.push('Debe incluir mayúscula');
  }
  if (!/[0-9]/.test(password)) {
    errors.push('Debe incluir número');
  }

  return {
    isValid: errors.length === 0,
    errors,
  };
};
```

---

## 10. Constantes

```typescript
// shared/constants/index.ts
export const APP_NAME = 'GAMILIT Platform';
export const APP_VERSION = '2.0.0';

export const ROUTES = {
  HOME: '/',
  LOGIN: '/login',
  REGISTER: '/register',
  DASHBOARD: '/dashboard',
  LEARNING: '/learning',
  ACHIEVEMENTS: '/achievements',
  SHOP: '/shop',
  SOCIAL: '/social',
} as const;

export const MAYA_RANKS = {
  NACOM: 'Detective Novato',
  BATAB: 'Sargento',
  HOLCATTE: 'Teniente',
  GUERRERO: 'Capitán',
  MERCENARIO: 'Comisario',
} as const;

export const COLORS = {
  DETECTIVE_ORANGE: '#f97316',
  DETECTIVE_BLUE: '#1e3a8a',
  DETECTIVE_GOLD: '#f59e0b',
} as const;
```

---

## 11. Mejores Prácticas

### 11.1 Props

- Tipar todas las props explícitamente
- Usar valores por defecto cuando sea apropiado
- Documentar props complejas con JSDoc

### 11.2 Composición

- Preferir composición sobre herencia
- Usar children para flexibilidad
- Separar lógica de presentación

### 11.3 Performance

- Memorizar componentes costosos con `React.memo`
- Usar `useMemo` y `useCallback` apropiadamente
- Lazy loading de componentes pesados

---

## Resumen de Estado

**Componentes Documentados:** 100+
**Componentes Implementados:** 94+
**Componentes NO Implementados:** 6
- GamifiedHeader
- GamilitSidebar
- DetectiveFooter
- Breadcrumbs
- HintPanel
- TimerDisplay

**Nota:** Verificar siempre el estado de un componente antes de intentar importarlo.

---

**Documento generado:** 2025-10-27
**Última corrección:** 2025-10-28
**Versión:** 1.1 (Corregido)
**Estado:** Sincronizado con implementación real
