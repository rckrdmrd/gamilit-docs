# Componentes UI Cheatsheet - GLIT Platform

**Quick Reference** | **Version 1.0** | **Theme:** Detective/Mystery

---

## Base Components (UI Primitives)

### DetectiveButton

**Path:** `src/shared/components/base/DetectiveButton.tsx`

```typescript
interface DetectiveButtonProps {
  children: React.ReactNode;
  variant?: 'primary' | 'secondary' | 'outline' | 'ghost' | 'danger';
  size?: 'sm' | 'md' | 'lg';
  isLoading?: boolean;
  disabled?: boolean;
  onClick?: () => void;
  icon?: React.ReactNode;
  fullWidth?: boolean;
  className?: string;
}
```

**Ejemplos:**

```tsx
// Primary action
<DetectiveButton variant="primary" size="lg" onClick={handleSubmit}>
  Enviar Respuesta
</DetectiveButton>

// With icon
<DetectiveButton variant="secondary" icon={<Search />}>
  Buscar Pistas
</DetectiveButton>

// Loading state
<DetectiveButton isLoading disabled>
  Procesando...
</DetectiveButton>

// Full width
<DetectiveButton fullWidth variant="primary">
  Continuar
</DetectiveButton>
```

---

### DetectiveCard

**Path:** `src/shared/components/base/DetectiveCard.tsx`

```typescript
interface DetectiveCardProps {
  children: React.ReactNode;
  title?: string;
  subtitle?: string;
  variant?: 'default' | 'highlight' | 'success' | 'warning' | 'danger';
  hoverable?: boolean;
  onClick?: () => void;
  icon?: React.ReactNode;
  badge?: string | number;
  className?: string;
}
```

**Ejemplos:**

```tsx
// Basic card
<DetectiveCard title="Ejercicio 1" subtitle="Crucigrama Cientifico">
  <p>Contenido del ejercicio...</p>
</DetectiveCard>

// Clickable with badge
<DetectiveCard
  title="Modulo 1"
  hoverable
  onClick={() => navigate('/module/1')}
  badge="5/10"
  icon={<BookOpen />}
>
  Comprension Literal
</DetectiveCard>

// Success state
<DetectiveCard variant="success" title="Completado!">
  Has ganado 50 XP y 20 ML Coins
</DetectiveCard>
```

---

### InputDetective

**Path:** `src/shared/components/base/InputDetective.tsx`

```typescript
interface InputDetectiveProps {
  type?: 'text' | 'email' | 'password' | 'number' | 'textarea';
  label?: string;
  placeholder?: string;
  value: string;
  onChange: (value: string) => void;
  error?: string;
  disabled?: boolean;
  required?: boolean;
  icon?: React.ReactNode;
  maxLength?: number;
  rows?: number;                       // For textarea
}
```

**Ejemplos:**

```tsx
// Text input with label
<InputDetective
  label="Nombre completo"
  placeholder="Ingresa tu nombre"
  value={name}
  onChange={setName}
  required
/>

// Password with error
<InputDetective
  type="password"
  label="Contrasena"
  value={password}
  onChange={setPassword}
  error="La contrasena debe tener al menos 8 caracteres"
  icon={<Lock />}
/>

// Textarea
<InputDetective
  type="textarea"
  label="Tu respuesta"
  value={answer}
  onChange={setAnswer}
  rows={4}
  maxLength={500}
/>
```

---

### ProgressBar

**Path:** `src/shared/components/base/ProgressBar.tsx`

```typescript
interface ProgressBarProps {
  value: number;                       // 0-100
  max?: number;                        // Default: 100
  variant?: 'default' | 'success' | 'warning' | 'danger' | 'xp' | 'coins';
  size?: 'sm' | 'md' | 'lg';
  showLabel?: boolean;
  label?: string;
  animated?: boolean;
  className?: string;
}
```

**Ejemplos:**

```tsx
// XP progress
<ProgressBar
  value={75}
  variant="xp"
  size="lg"
  showLabel
  label="750 / 1000 XP"
  animated
/>

// Module completion
<ProgressBar
  value={completedExercises}
  max={totalExercises}
  variant="success"
  label={`${completedExercises}/${totalExercises} ejercicios`}
/>

// Simple
<ProgressBar value={60} />
```

---

### RankBadge

**Path:** `src/shared/components/base/RankBadge.tsx`

```typescript
interface RankBadgeProps {
  rank: RangoMaya;                     // 'nacom' | 'batab' | 'holcatte' | 'guerrero' | 'mercenario'
  size?: 'sm' | 'md' | 'lg' | 'xl';
  showLabel?: boolean;
  animated?: boolean;
  onClick?: () => void;
}
```

**Ejemplos:**

```tsx
// User rank display
<RankBadge rank="batab" size="lg" showLabel animated />

// Small badge in header
<RankBadge rank={user.rank} size="sm" />

// Clickable to show details
<RankBadge
  rank={user.rank}
  size="md"
  showLabel
  onClick={() => setShowRankModal(true)}
/>
```

---

### StatusBadge

**Path:** `src/shared/components/base/StatusBadge.tsx`

```typescript
interface StatusBadgeProps {
  status: 'active' | 'inactive' | 'pending' | 'completed' | 'failed';
  label?: string;
  variant?: 'solid' | 'outline';
  size?: 'sm' | 'md';
}
```

**Ejemplos:**

```tsx
<StatusBadge status="completed" label="Completado" />
<StatusBadge status="pending" label="En progreso" variant="outline" />
<StatusBadge status="active" size="sm" />
```

---

### Toast

**Path:** `src/shared/components/base/Toast.tsx`

```typescript
interface ToastProps {
  message: string;
  type?: 'success' | 'error' | 'warning' | 'info';
  duration?: number;                   // ms, default: 3000
  onClose?: () => void;
  action?: {
    label: string;
    onClick: () => void;
  };
}

// Usage (with hook)
const { showToast } = useToast();

showToast('Guardado exitosamente!', 'success');
showToast('Error al guardar', 'error');
```

**Ejemplos:**

```tsx
// Success toast
showToast('Has ganado 50 XP!', 'success');

// Error toast
showToast('No tienes suficientes ML Coins', 'error');

// Toast with action
showToast('Nuevo amigo agregado', 'info', {
  action: {
    label: 'Ver perfil',
    onClick: () => navigate(`/profile/${friendId}`)
  }
});
```

---

## Layout Components

### GamifiedHeader

**Path:** `src/shared/components/layout/GamifiedHeader.tsx`

```typescript
interface GamifiedHeaderProps {
  user: User;
  stats: UserStats;
  onProfileClick?: () => void;
  onNotificationsClick?: () => void;
  unreadNotifications?: number;
}
```

**Ejemplos:**

```tsx
<GamifiedHeader
  user={currentUser}
  stats={userStats}
  onProfileClick={() => navigate('/profile')}
  onNotificationsClick={() => setShowNotifications(true)}
  unreadNotifications={5}
/>
```

**Features:**
- User avatar + display name
- Current rank badge
- XP progress bar
- ML Coins balance
- Notifications bell with badge
- Profile dropdown menu

---

### GamilitSidebar

**Path:** `src/shared/components/layout/GamilitSidebar.tsx`

```typescript
interface GamilitSidebarProps {
  currentPath: string;
  isExpanded?: boolean;
  onToggle?: () => void;
}
```

**Ejemplos:**

```tsx
<GamilitSidebar
  currentPath={location.pathname}
  isExpanded={sidebarOpen}
  onToggle={() => setSidebarOpen(!sidebarOpen)}
/>
```

**Navigation Items:**
- Dashboard
- Modulos (1-5)
- Logros
- Social (Amigos, Guilds)
- Perfil
- Configuracion

---

### DetectiveContainer

**Path:** `src/shared/components/layout/DetectiveContainer.tsx`

```typescript
interface DetectiveContainerProps {
  children: React.ReactNode;
  maxWidth?: 'sm' | 'md' | 'lg' | 'xl' | 'full';
  padding?: boolean;
  centered?: boolean;
  className?: string;
}
```

**Ejemplos:**

```tsx
// Standard container
<DetectiveContainer maxWidth="lg" padding>
  <h1>Titulo</h1>
  <p>Contenido...</p>
</DetectiveContainer>

// Centered content
<DetectiveContainer maxWidth="sm" centered>
  <LoginForm />
</DetectiveContainer>

// Full width
<DetectiveContainer maxWidth="full">
  <DashboardGrid />
</DetectiveContainer>
```

---

## Exercise Components

### BaseExercise

**Path:** `src/shared/components/mechanics/BaseExercise.tsx`

**HOC para wrappear ejercicios especificos**

```typescript
interface BaseExerciseProps {
  exercise: Exercise;
  onSubmit: (answer: any) => Promise<void>;
  onHint?: () => void;
  children: React.ReactNode;
}
```

**Ejemplos:**

```tsx
<BaseExercise
  exercise={currentExercise}
  onSubmit={handleSubmit}
  onHint={handleHintRequest}
>
  {/* Specific exercise component */}
  <CrucigramaContent content={exercise.content} />
</BaseExercise>
```

**Provides:**
- ExerciseHeader (timer, progress, hint button)
- ExerciseFooter (submit button, navigation)
- Loading states
- Error handling
- Auto-save progress

---

### ExerciseHeader

**Path:** `src/shared/components/mechanics/ExerciseHeader.tsx`

```typescript
interface ExerciseHeaderProps {
  title: string;
  difficulty: ExerciseDifficulty;
  timeRemaining?: number;              // Seconds
  hintsAvailable: number;
  onHintRequest?: () => void;
  onExit?: () => void;
}
```

**Ejemplos:**

```tsx
<ExerciseHeader
  title="Crucigrama Cientifico: Marie Curie"
  difficulty="medium"
  timeRemaining={300}
  hintsAvailable={2}
  onHintRequest={handleHintRequest}
  onExit={() => navigate('/dashboard')}
/>
```

---

### FeedbackModal

**Path:** `src/shared/components/mechanics/FeedbackModal.tsx`

```typescript
interface FeedbackModalProps {
  isOpen: boolean;
  onClose: () => void;
  result: {
    isCorrect: boolean;
    score: number;
    xpEarned: number;
    coinsEarned: number;
    feedback?: string;
  };
  onNextExercise?: () => void;
  onRetry?: () => void;
}
```

**Ejemplos:**

```tsx
<FeedbackModal
  isOpen={showFeedback}
  onClose={() => setShowFeedback(false)}
  result={{
    isCorrect: true,
    score: 95,
    xpEarned: 50,
    coinsEarned: 20,
    feedback: 'Excelente trabajo! Demostraste gran comprension del texto.'
  }}
  onNextExercise={() => loadNextExercise()}
  onRetry={() => retryExercise()}
/>
```

**Shows:**
- Correct/Incorrect animation
- Score breakdown
- XP + Coins earned
- Feedback message
- Next exercise / Retry buttons

---

### TimerDisplay

**Path:** `src/shared/components/mechanics/TimerDisplay.tsx`

```typescript
interface TimerDisplayProps {
  timeRemaining: number;               // Seconds
  variant?: 'default' | 'warning' | 'danger';
  onTimeUp?: () => void;
}
```

**Ejemplos:**

```tsx
<TimerDisplay
  timeRemaining={timeLeft}
  variant={timeLeft < 60 ? 'danger' : 'default'}
  onTimeUp={handleTimeUp}
/>
```

**Auto variants:**
- Green/default: > 120s
- Yellow/warning: 60-120s
- Red/danger: < 60s

---

### HintPanel

**Path:** `src/shared/components/mechanics/HintPanel.tsx`

```typescript
interface HintPanelProps {
  hints: Hint[];
  unlockedHints: string[];             // IDs of unlocked hints
  onUnlockHint: (hintId: string) => void;
  userCoins: number;
}
```

**Ejemplos:**

```tsx
<HintPanel
  hints={exercise.hints}
  unlockedHints={unlockedHintIds}
  onUnlockHint={(id) => unlockHint(id)}
  userCoins={userStats.mlCoins}
/>
```

---

## Specialized Components

### Achievement Unlock Animation

**Path:** `src/shared/components/celebrations/AchievementUnlock.tsx`

```typescript
interface AchievementUnlockProps {
  achievement: Achievement;
  onClose: () => void;
  autoClose?: number;                  // ms, default: 5000
}
```

**Ejemplos:**

```tsx
{showAchievement && (
  <AchievementUnlock
    achievement={unlockedAchievement}
    onClose={() => setShowAchievement(false)}
    autoClose={5000}
  />
)}
```

---

### LevelUpAnimation

**Path:** `src/shared/components/celebrations/LevelUpAnimation.tsx`

```typescript
interface LevelUpAnimationProps {
  oldRank: RangoMaya;
  newRank: RangoMaya;
  reward: {
    xp: number;
    coins: number;
    items?: any[];
  };
  onClose: () => void;
}
```

**Ejemplos:**

```tsx
<LevelUpAnimation
  oldRank="nacom"
  newRank="batab"
  reward={{ xp: 500, coins: 200 }}
  onClose={() => setShowLevelUp(false)}
/>
```

---

### Confetti

**Path:** `src/shared/components/celebrations/Confetti.tsx`

```typescript
interface ConfettiProps {
  active: boolean;
  duration?: number;                   // ms, default: 3000
  colors?: string[];
  particleCount?: number;
}
```

**Ejemplos:**

```tsx
<Confetti
  active={showConfetti}
  duration={3000}
  colors={['#FFD700', '#FF6347', '#4169E1']}
  particleCount={100}
/>
```

---

### LeaderboardTable

**Path:** `src/shared/components/specialized/gamification/LeaderboardTable.tsx`

```typescript
interface LeaderboardTableProps {
  rankings: {
    position: number;
    user: User;
    stats: UserStats;
  }[];
  currentUserId: string;
  onUserClick?: (userId: string) => void;
}
```

**Ejemplos:**

```tsx
<LeaderboardTable
  rankings={leaderboardData}
  currentUserId={user.id}
  onUserClick={(id) => navigate(`/profile/${id}`)}
/>
```

---

### StatsCard

**Path:** `src/shared/components/specialized/gamification/StatsCard.tsx`

```typescript
interface StatsCardProps {
  icon: React.ReactNode;
  label: string;
  value: string | number;
  subtitle?: string;
  trend?: 'up' | 'down' | 'neutral';
  trendValue?: string;
  variant?: 'default' | 'success' | 'warning' | 'primary';
}
```

**Ejemplos:**

```tsx
<StatsCard
  icon={<Trophy />}
  label="Ejercicios Completados"
  value={userStats.exercisesCompleted}
  subtitle="Este mes"
  trend="up"
  trendValue="+15%"
  variant="success"
/>
```

---

### ModuleCard

**Path:** `src/shared/components/specialized/educational/ModuleCard.tsx`

```typescript
interface ModuleCardProps {
  module: Module;
  progress: ModuleProgress;
  onClick: () => void;
  locked?: boolean;
}
```

**Ejemplos:**

```tsx
<ModuleCard
  module={module}
  progress={moduleProgress}
  onClick={() => navigate(`/modules/${module.id}`)}
  locked={!isPreviousModuleCompleted}
/>
```

**Shows:**
- Module icon + color theme
- Module name + number
- Progress percentage
- Stars earned (0-3)
- Lock overlay if locked

---

### FriendCard

**Path:** `src/shared/components/specialized/social/FriendCard.tsx`

```typescript
interface FriendCardProps {
  friend: User;
  stats: UserStats;
  isOnline: boolean;
  onMessage?: () => void;
  onViewProfile?: () => void;
  onRemove?: () => void;
}
```

**Ejemplos:**

```tsx
<FriendCard
  friend={friendUser}
  stats={friendStats}
  isOnline={onlineFriends.includes(friendUser.id)}
  onMessage={() => openChat(friendUser.id)}
  onViewProfile={() => navigate(`/profile/${friendUser.id}`)}
  onRemove={() => removeFriend(friendUser.id)}
/>
```

---

## Common Components

### Modal

**Path:** `src/shared/components/common/Modal.tsx`

```typescript
interface ModalProps {
  isOpen: boolean;
  onClose: () => void;
  title?: string;
  children: React.ReactNode;
  size?: 'sm' | 'md' | 'lg' | 'xl';
  closeOnOverlayClick?: boolean;
  showCloseButton?: boolean;
  footer?: React.ReactNode;
}
```

**Ejemplos:**

```tsx
<Modal
  isOpen={showModal}
  onClose={() => setShowModal(false)}
  title="Confirmar accion"
  size="md"
  closeOnOverlayClick
  footer={
    <>
      <DetectiveButton variant="outline" onClick={() => setShowModal(false)}>
        Cancelar
      </DetectiveButton>
      <DetectiveButton variant="danger" onClick={handleConfirm}>
        Confirmar
      </DetectiveButton>
    </>
  }
>
  <p>Estas seguro de que deseas eliminar este amigo?</p>
</Modal>
```

---

### Dropdown

**Path:** `src/shared/components/common/Dropdown.tsx`

```typescript
interface DropdownProps {
  trigger: React.ReactNode;
  items: {
    label: string;
    icon?: React.ReactNode;
    onClick: () => void;
    variant?: 'default' | 'danger';
    disabled?: boolean;
  }[];
  align?: 'left' | 'right';
  width?: string;
}
```

**Ejemplos:**

```tsx
<Dropdown
  trigger={<DetectiveButton icon={<MoreVertical />} variant="ghost" />}
  items={[
    { label: 'Editar', icon: <Edit />, onClick: handleEdit },
    { label: 'Duplicar', icon: <Copy />, onClick: handleDuplicate },
    { label: 'Eliminar', icon: <Trash />, onClick: handleDelete, variant: 'danger' }
  ]}
  align="right"
/>
```

---

### Tooltip

**Path:** `src/shared/components/common/Tooltip.tsx`

```typescript
interface TooltipProps {
  children: React.ReactNode;
  content: string | React.ReactNode;
  position?: 'top' | 'bottom' | 'left' | 'right';
  delay?: number;                      // ms, default: 200
}
```

**Ejemplos:**

```tsx
<Tooltip content="Cuesta 10 ML Coins" position="top">
  <DetectiveButton onClick={handleHintRequest}>
    Pedir Pista
  </DetectiveButton>
</Tooltip>
```

---

## Hooks Relacionados

### useToast

```typescript
const { showToast } = useToast();
showToast(message: string, type?: 'success' | 'error' | 'warning' | 'info');
```

### useModal

```typescript
const { isOpen, open, close } = useModal();
```

### useConfetti

```typescript
const { trigger } = useConfetti();
trigger();  // Launches confetti
```

### useTimer

```typescript
const { timeLeft, start, pause, reset } = useTimer(initialSeconds: number);
```

---

## Theme Colors (Detective)

```typescript
const DETECTIVE_COLORS = {
  primary: '#1e3a8a',        // Deep blue
  secondary: '#7c3aed',      // Purple
  accent: '#f59e0b',         // Amber
  success: '#10b981',        // Green
  warning: '#f59e0b',        // Amber
  danger: '#ef4444',         // Red
  dark: '#1f2937',           // Dark gray
  light: '#f3f4f6',          // Light gray

  // Rank colors
  nacom: '#8B4513',          // Brown
  batab: '#CD853F',          // Peru
  holcatte: '#FFD700',       // Gold
  guerrero: '#FF6347',       // Tomato
  mercenario: '#8B008B',     // Dark magenta
};
```

---

## Best Practices

1. **Always use DetectiveButton instead of native button** - Consistent styling
2. **Wrap content in DetectiveContainer** - Consistent spacing
3. **Use StatusBadge for status indicators** - User-friendly colors
4. **Show loading states** - `isLoading` prop on buttons
5. **Handle errors gracefully** - Show Toast notifications
6. **Accessibility** - All interactive elements have focus states
7. **Responsive** - All components work on mobile/tablet/desktop
8. **TypeScript** - Always type props properly

---

**Tip:** Busca componentes con Ctrl+P en VSCode: Type "@" followed by component name para ver el archivo.
