# Quick Start: Frontend GAMILIT

⏱️ **Tiempo estimado:** 30 minutos

## Prerequisites (2 minutos)

- Node.js 20+
- Backend corriendo en http://localhost:3006
- Git

Verificar versiones:
```bash
node --version   # >= v20.0.0
npm --version    # >= 10.0.0
```

---

## Setup en 5 Pasos (15 minutos)

### 1. Clone y Install (3 min)

```bash
# Clone repositorio (ajustar ruta)
git clone git@github.com:org/glit-frontend.git ~/projects/glit-frontend
cd ~/projects/glit-frontend

# Instalar dependencias
npm install
```

**Dependencias clave:**
- React 19.2.0
- Vite 7.1.10
- React Router 7.9.4
- Zustand 5.0.8 (state management)
- Tailwind CSS 4.1.14
- Axios 1.12.2
- Socket.IO Client 4.8.1
- Lucide React (icons)

### 2. Environment Variables (2 min)

```bash
cp .env.example .env
```

Editar `.env`:
```bash
# API Backend
VITE_API_URL=http://localhost:3006/api
VITE_WS_URL=ws://localhost:3006

# App Config
VITE_APP_NAME=GLIT Platform
VITE_APP_ENV=development

# Feature Flags (opcional)
VITE_ENABLE_SOCIAL=true
VITE_ENABLE_ACHIEVEMENTS=true
VITE_ENABLE_ANALYTICS=false
```

### 3. Run Development Server (2 min)

```bash
npm run dev
```

Deberías ver:
```
  VITE v7.1.10  ready in 423 ms

  ➜  Local:   http://localhost:3005/
  ➜  Network: use --host to expose
  ➜  press h + enter to show help
```

### 4. Abrir en Browser (1 min)

Abre http://localhost:3005 en tu browser.

Deberías ver la página de login.

### 5. Test Login (2 min)

**Usar usuario de seed (o registrar nuevo):**
```
Email: student@test.com
Password: Test123!
```

**O registrar nuevo usuario:**
- Click en "Registrarse"
- Email: tudev@test.com
- Password: Test123!
- Nombre completo: Tu Nombre
- Click "Registrar"

Deberías ser redirigido al Dashboard con:
- Stats overview (XP, ML Coins, Rango, Racha)
- Módulos educativos disponibles
- Progreso general

---

## Tu Primer Feature (10 minutos)

**Objetivo:** Crear componente de badge de racha (streak)

### Paso 1: Crear Componente (5 min)

Crear archivo `src/shared/components/ui/StreakBadge/StreakBadge.tsx`:

```typescript
import React from 'react';
import { Flame } from 'lucide-react';

interface StreakBadgeProps {
  currentStreak: number;
  longestStreak: number;
  size?: 'sm' | 'md' | 'lg';
}

export const StreakBadge: React.FC<StreakBadgeProps> = ({
  currentStreak,
  longestStreak,
  size = 'md',
}) => {
  const sizeClasses = {
    sm: 'text-sm p-2',
    md: 'text-base p-3',
    lg: 'text-lg p-4',
  };

  const iconSizes = {
    sm: 16,
    md: 20,
    lg: 24,
  };

  return (
    <div className={`flex items-center gap-2 bg-orange-100 dark:bg-orange-900/30 rounded-lg ${sizeClasses[size]}`}>
      <Flame
        size={iconSizes[size]}
        className={currentStreak > 0 ? 'text-orange-500 animate-pulse' : 'text-gray-400'}
      />
      <div className="flex flex-col">
        <span className="font-bold text-orange-600 dark:text-orange-400">
          {currentStreak} días
        </span>
        <span className="text-xs text-gray-600 dark:text-gray-400">
          Mejor: {longestStreak}
        </span>
      </div>
    </div>
  );
};
```

Crear `src/shared/components/ui/StreakBadge/index.ts`:
```typescript
export { StreakBadge } from './StreakBadge';
```

### Paso 2: Crear API Hook (2 min)

Crear `src/features/gamification/hooks/useStreak.ts`:

```typescript
import { useState, useEffect } from 'react';
import axios from 'axios';

interface StreakData {
  currentStreak: number;
  longestStreak: number;
}

export const useStreak = () => {
  const [streak, setStreak] = useState<StreakData>({ currentStreak: 0, longestStreak: 0 });
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    const fetchStreak = async () => {
      try {
        const token = localStorage.getItem('token');
        const response = await axios.get(
          `${import.meta.env.VITE_API_URL}/gamification/streak`,
          {
            headers: { Authorization: `Bearer ${token}` },
          }
        );
        setStreak(response.data.data);
      } catch (error) {
        console.error('Error fetching streak:', error);
      } finally {
        setIsLoading(false);
      }
    };

    fetchStreak();
  }, []);

  return { streak, isLoading };
};
```

### Paso 3: Usar en Dashboard (3 min)

Editar `src/apps/student/pages/dashboard/DashboardPage.tsx`:

```typescript
// Agregar import
import { StreakBadge } from '@shared/components/ui/StreakBadge';
import { useStreak } from '@features/gamification/hooks/useStreak';

// Dentro del componente
export const DashboardPage: React.FC = () => {
  const { streak, isLoading } = useStreak();

  // ... resto del código

  return (
    <div className="dashboard-container">
      {/* Stats Overview */}
      <div className="stats-grid">
        {/* ... otros stats */}

        {/* Agregar Streak Badge */}
        {!isLoading && (
          <StreakBadge
            currentStreak={streak.currentStreak}
            longestStreak={streak.longestStreak}
            size="md"
          />
        )}
      </div>

      {/* ... resto del dashboard */}
    </div>
  );
};
```

**Resultado:** Deberías ver un badge con un ícono de fuego mostrando tu racha de días consecutivos.

---

## Comandos Esenciales

```bash
# Development
npm run dev              # Vite dev server (puerto 3005, HMR)

# Testing
npm test                 # Vitest
npm run test:ui          # Vitest UI mode
npm run test:run         # Run once
npm run test:coverage    # Coverage report

# Code Quality
npm run lint             # ESLint
npm run format           # Prettier
npm run type-check       # TypeScript validation

# Build
npm run build            # Production build -> dist/
npm run build:check      # Type-check + build
npm run preview          # Preview build (puerto 4173)
```

---

## Estructura Rápida

```
src/
├── apps/                          # 3 aplicaciones
│   ├── student/                   # App estudiantes
│   │   ├── pages/
│   │   │   ├── dashboard/         # Dashboard principal
│   │   │   ├── learning/          # Módulos educativos
│   │   │   ├── achievements/      # Logros
│   │   │   ├── shop/              # Tienda ML Coins
│   │   │   └── social/            # Amigos, Gremios
│   │   ├── components/
│   │   ├── layouts/
│   │   └── routes/
│   ├── teacher/                   # App profesores
│   └── admin/                     # App administradores
│
├── features/                      # Features compartidos
│   ├── auth/                      # Autenticación
│   │   ├── components/
│   │   │   ├── LoginForm.tsx
│   │   │   └── RegisterForm.tsx
│   │   ├── store/
│   │   │   └── authStore.ts       # Zustand store
│   │   ├── hooks/
│   │   │   └── useAuth.ts
│   │   └── api/
│   │       └── authApi.ts
│   ├── gamification/              # Sistema gamificación
│   │   ├── economy/               # ML Coins
│   │   ├── ranks/                 # Rangos Maya
│   │   ├── missions/              # Misiones
│   │   └── social/                # Achievements, Guilds
│   ├── mechanics/                 # 33 mecánicas educativas
│   │   ├── module1/               # Comprensión Literal
│   │   ├── module2/               # Comprensión Inferencial
│   │   ├── module3/               # Comprensión Crítica
│   │   ├── module4/               # Textos Digitales
│   │   └── module5/               # Producción Creativa
│   └── notifications/             # Notificaciones
│
├── shared/                        # Código compartido
│   ├── components/
│   │   ├── ui/                    # UI primitives
│   │   │   ├── Button/
│   │   │   ├── Card/
│   │   │   ├── Modal/
│   │   │   ├── Input/
│   │   │   └── Badge/
│   │   ├── layout/                # Layouts
│   │   │   ├── Header/
│   │   │   ├── Sidebar/
│   │   │   └── Footer/
│   │   └── mechanics/             # Base components
│   ├── hooks/                     # Hooks reutilizables
│   ├── types/                     # TypeScript types
│   ├── utils/                     # Utilidades
│   └── constants/                 # Constantes
│
├── services/                      # Servicios
│   ├── api/
│   │   ├── apiClient.ts           # Axios instance
│   │   ├── apiConfig.ts
│   │   └── interceptors.ts        # Request/response interceptors
│   ├── websocket/                 # Socket.IO client
│   └── analytics/
│
├── App.tsx                        # App principal
├── main.tsx                       # Entry point
└── routes.tsx                     # Routing
```

---

## Zustand Store Pattern

**Auth Store Example:**

```typescript
// features/auth/store/authStore.ts
import { create } from 'zustand';
import { persist } from 'zustand/middleware';

interface User {
  id: string;
  email: string;
  fullName: string;
  role: string;
}

interface AuthState {
  user: User | null;
  token: string | null;
  isAuthenticated: boolean;
  login: (email: string, password: string) => Promise<void>;
  logout: () => void;
}

export const useAuthStore = create<AuthState>()(
  persist(
    (set) => ({
      user: null,
      token: null,
      isAuthenticated: false,

      login: async (email, password) => {
        const response = await fetch(`${import.meta.env.VITE_API_URL}/auth/login`, {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ email, password }),
        });
        const data = await response.json();

        set({
          user: data.data.user,
          token: data.data.token,
          isAuthenticated: true,
        });

        localStorage.setItem('token', data.data.token);
      },

      logout: () => {
        set({ user: null, token: null, isAuthenticated: false });
        localStorage.removeItem('token');
      },
    }),
    {
      name: 'auth-storage',
      partialize: (state) => ({ user: state.user, token: state.token }),
    }
  )
);
```

**Usar en componente:**

```typescript
import { useAuthStore } from '@features/auth/store/authStore';

const MyComponent = () => {
  const { user, isAuthenticated, logout } = useAuthStore();

  return (
    <div>
      {isAuthenticated ? (
        <p>Welcome, {user?.fullName}!</p>
      ) : (
        <p>Please login</p>
      )}
    </div>
  );
};
```

---

## Tailwind CSS Theme

**Colores principales (Detective Theme):**

```css
/* tailwind.config.js ya incluye: */
colors: {
  primary: '#8B4513',      /* Detective Brown */
  secondary: '#D4AF37',    /* Golden */
  accent: '#FF6B35',       /* Orange */
  detective: {
    dark: '#4A2511',
    DEFAULT: '#8B4513',
    light: '#D2691E',
  }
}
```

**Usar en componentes:**

```tsx
<div className="bg-detective-dark text-white">...</div>
<button className="bg-primary hover:bg-detective-light">...</button>
<span className="text-secondary">...</span>
```

---

## Hot Reload & DevTools

**Vite HMR:**
- Cambios en archivos `.tsx` se reflejan instantáneamente
- Preserva estado de componentes
- Full page reload solo cuando es necesario

**React DevTools:**
```bash
# Instalar extensión de browser
# Chrome: https://chrome.google.com/webstore (React Developer Tools)
# Firefox: https://addons.mozilla.org (React Developer Tools)
```

**Zustand DevTools:**
```typescript
// Ya habilitado en dev mode
// Abre Redux DevTools en browser para ver state changes
```

---

## Next Steps

1. **Explorar features:** Lee [ESTRUCTURA-Y-FEATURES.md](/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md)
2. **Componentes UI:** [COMPONENTES-CHEATSHEET.md](/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md)
3. **Types:** [TYPES-CHEATSHEET.md](/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/TYPES-CHEATSHEET.md)
4. **Testing:** [TESTING-GUIDE.md](/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/TESTING-GUIDE.md)

---

## Troubleshooting

### Puerto 3005 ocupado

```bash
# Encontrar proceso
lsof -i :3005

# Matar proceso
kill -9 <PID>

# O cambiar puerto en vite.config.ts
```

### API calls fallan con CORS

```bash
# Verificar backend está corriendo
curl http://localhost:3006/api/health

# Verificar CORS_ORIGIN en backend .env
CORS_ORIGIN=http://localhost:3005
```

### Hot reload no funciona

```bash
# Limpiar cache de Vite
rm -rf node_modules/.vite

# Reiniciar dev server
npm run dev
```

### Build falla

```bash
# Type-check primero
npm run type-check

# Ver errores específicos
npm run build 2>&1 | tee build-errors.log
```

---

**Version:** 1.0
**Last updated:** 27 Oct 2025
**Next:** [QUICKSTART-FULLSTACK.md](/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/QUICKSTART-FULLSTACK.md)
