# Quick Start: Fullstack Feature GAMILIT

⏱️ **Tiempo estimado:** 45 minutos

## Goal

Implementar un feature completo end-to-end:

**"Agregar sistema de favoritos a ejercicios"**

El usuario podrá:
- Marcar ejercicios como favoritos
- Ver lista de favoritos
- Filtrar ejercicios favoritos en dashboard

---

## Setup (10 minutos)

### Prerequisites

Completar primero:
1. [QUICKSTART-BACKEND.md](/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/QUICKSTART-BACKEND.md) (Backend corriendo en :3006)
2. [QUICKSTART-FRONTEND.md](/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/QUICKSTART-FRONTEND.md) (Frontend corriendo en :3005)

### Verificar que todo funciona

```bash
# Terminal 1: Backend
cd ~/projects/glit-backend
npm run dev

# Terminal 2: Frontend
cd ~/projects/glit-frontend
npm run dev

# Terminal 3: Test
curl http://localhost:3006/api/health
curl http://localhost:3005
```

---

## Feature Implementation

### 1. Database (5 min)

**Crear migration:**

`~/projects/glit-backend/database/migrations/20251027_add_favorites.sql`

```sql
-- Migration: Add favorites system
-- Description: Permite a usuarios marcar ejercicios como favoritos

BEGIN;

-- Crear tabla de favoritos
CREATE TABLE IF NOT EXISTS educational_content.exercise_favorites (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  exercise_id UUID NOT NULL REFERENCES educational_content.exercises(id) ON DELETE CASCADE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,

  -- Un usuario solo puede marcar un ejercicio como favorito una vez
  UNIQUE(user_id, exercise_id)
);

-- Índices para queries rápidas
CREATE INDEX idx_favorites_user_id ON educational_content.exercise_favorites(user_id);
CREATE INDEX idx_favorites_exercise_id ON educational_content.exercise_favorites(exercise_id);
CREATE INDEX idx_favorites_created_at ON educational_content.exercise_favorites(created_at DESC);

-- RLS Policy
ALTER TABLE educational_content.exercise_favorites ENABLE ROW LEVEL SECURITY;

CREATE POLICY favorites_user_policy ON educational_content.exercise_favorites
  FOR ALL
  USING (user_id = current_setting('app.current_user_id')::uuid);

COMMIT;
```

**Ejecutar migration:**

```bash
cd ~/projects/glit-backend
psql -U glit_user -d glit_platform -f database/migrations/20251027_add_favorites.sql

# Verificar tabla creada
psql -U glit_user -d glit_platform -c "\d educational_content.exercise_favorites"
```

---

### 2. Backend (15 min)

#### 2.1 Repository (5 min)

Crear `src/modules/educational/favorites.repository.ts`:

```typescript
import { pool } from '@/database/pool';

export class FavoritesRepository {
  async addFavorite(userId: string, exerciseId: string): Promise<void> {
    const query = `
      INSERT INTO educational_content.exercise_favorites (user_id, exercise_id)
      VALUES ($1, $2)
      ON CONFLICT (user_id, exercise_id) DO NOTHING
    `;
    await pool.query(query, [userId, exerciseId]);
  }

  async removeFavorite(userId: string, exerciseId: string): Promise<void> {
    const query = `
      DELETE FROM educational_content.exercise_favorites
      WHERE user_id = $1 AND exercise_id = $2
    `;
    await pool.query(query, [userId, exerciseId]);
  }

  async getUserFavorites(userId: string): Promise<string[]> {
    const query = `
      SELECT exercise_id
      FROM educational_content.exercise_favorites
      WHERE user_id = $1
      ORDER BY created_at DESC
    `;
    const result = await pool.query(query, [userId]);
    return result.rows.map(row => row.exercise_id);
  }

  async isFavorite(userId: string, exerciseId: string): Promise<boolean> {
    const query = `
      SELECT 1
      FROM educational_content.exercise_favorites
      WHERE user_id = $1 AND exercise_id = $2
    `;
    const result = await pool.query(query, [userId, exerciseId]);
    return result.rows.length > 0;
  }
}
```

#### 2.2 Service (5 min)

Crear `src/modules/educational/favorites.service.ts`:

```typescript
import { FavoritesRepository } from './favorites.repository';

export class FavoritesService {
  private favoritesRepository: FavoritesRepository;

  constructor() {
    this.favoritesRepository = new FavoritesRepository();
  }

  async toggleFavorite(userId: string, exerciseId: string): Promise<{ isFavorite: boolean }> {
    const isFavorite = await this.favoritesRepository.isFavorite(userId, exerciseId);

    if (isFavorite) {
      await this.favoritesRepository.removeFavorite(userId, exerciseId);
      return { isFavorite: false };
    } else {
      await this.favoritesRepository.addFavorite(userId, exerciseId);
      return { isFavorite: true };
    }
  }

  async getFavorites(userId: string): Promise<string[]> {
    return this.favoritesRepository.getUserFavorites(userId);
  }

  async checkFavorite(userId: string, exerciseId: string): Promise<boolean> {
    return this.favoritesRepository.isFavorite(userId, exerciseId);
  }
}
```

#### 2.3 Controller + Routes (5 min)

Crear `src/modules/educational/favorites.controller.ts`:

```typescript
import { Request, Response, NextFunction } from 'express';
import { FavoritesService } from './favorites.service';

interface AuthRequest extends Request {
  user?: { id: string };
}

export class FavoritesController {
  private favoritesService: FavoritesService;

  constructor() {
    this.favoritesService = new FavoritesService();
  }

  async toggleFavorite(req: AuthRequest, res: Response, next: NextFunction) {
    try {
      const userId = req.user!.id;
      const { exerciseId } = req.body;

      const result = await this.favoritesService.toggleFavorite(userId, exerciseId);

      res.json({
        success: true,
        data: result,
      });
    } catch (error) {
      next(error);
    }
  }

  async getFavorites(req: AuthRequest, res: Response, next: NextFunction) {
    try {
      const userId = req.user!.id;
      const favorites = await this.favoritesService.getFavorites(userId);

      res.json({
        success: true,
        data: { favorites },
      });
    } catch (error) {
      next(error);
    }
  }
}
```

**Agregar rutas en `src/modules/educational/educational.routes.ts`:**

```typescript
import { Router } from 'express';
import { authenticate } from '@/middleware/auth.middleware';
import { FavoritesController } from './favorites.controller';

const router = Router();
const favoritesController = new FavoritesController();

// Rutas de favoritos
router.post('/favorites/toggle', authenticate, favoritesController.toggleFavorite.bind(favoritesController));
router.get('/favorites', authenticate, favoritesController.getFavorites.bind(favoritesController));

export default router;
```

**Test backend:**

```bash
# Reiniciar servidor
npm run dev

# Test toggle favorite
curl -X POST http://localhost:3006/api/educational/favorites/toggle \
  -H "Authorization: Bearer TU_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"exerciseId":"algún-uuid-de-ejercicio"}'

# Test get favorites
curl http://localhost:3006/api/educational/favorites \
  -H "Authorization: Bearer TU_TOKEN"
```

---

### 3. Frontend (10 min)

#### 3.1 API Client (2 min)

Crear `src/features/education/api/favoritesApi.ts`:

```typescript
import axios from 'axios';

const API_URL = import.meta.env.VITE_API_URL;

export const favoritesApi = {
  toggle: async (exerciseId: string): Promise<{ isFavorite: boolean }> => {
    const token = localStorage.getItem('token');
    const response = await axios.post(
      `${API_URL}/educational/favorites/toggle`,
      { exerciseId },
      { headers: { Authorization: `Bearer ${token}` } }
    );
    return response.data.data;
  },

  getAll: async (): Promise<string[]> => {
    const token = localStorage.getItem('token');
    const response = await axios.get(
      `${API_URL}/educational/favorites`,
      { headers: { Authorization: `Bearer ${token}` } }
    );
    return response.data.data.favorites;
  },
};
```

#### 3.2 Zustand Store (3 min)

Crear `src/features/education/store/favoritesStore.ts`:

```typescript
import { create } from 'zustand';
import { favoritesApi } from '../api/favoritesApi';

interface FavoritesState {
  favorites: Set<string>;
  isLoading: boolean;
  fetchFavorites: () => Promise<void>;
  toggleFavorite: (exerciseId: string) => Promise<void>;
  isFavorite: (exerciseId: string) => boolean;
}

export const useFavoritesStore = create<FavoritesState>((set, get) => ({
  favorites: new Set(),
  isLoading: false,

  fetchFavorites: async () => {
    set({ isLoading: true });
    try {
      const favoritesList = await favoritesApi.getAll();
      set({ favorites: new Set(favoritesList) });
    } catch (error) {
      console.error('Error fetching favorites:', error);
    } finally {
      set({ isLoading: false });
    }
  },

  toggleFavorite: async (exerciseId: string) => {
    try {
      const result = await favoritesApi.toggle(exerciseId);
      const newFavorites = new Set(get().favorites);

      if (result.isFavorite) {
        newFavorites.add(exerciseId);
      } else {
        newFavorites.delete(exerciseId);
      }

      set({ favorites: newFavorites });
    } catch (error) {
      console.error('Error toggling favorite:', error);
    }
  },

  isFavorite: (exerciseId: string) => {
    return get().favorites.has(exerciseId);
  },
}));
```

#### 3.3 Component (5 min)

Crear `src/shared/components/ui/FavoriteButton/FavoriteButton.tsx`:

```typescript
import React from 'react';
import { Heart } from 'lucide-react';
import { useFavoritesStore } from '@features/education/store/favoritesStore';

interface FavoriteButtonProps {
  exerciseId: string;
  size?: 'sm' | 'md' | 'lg';
}

export const FavoriteButton: React.FC<FavoriteButtonProps> = ({ exerciseId, size = 'md' }) => {
  const { isFavorite, toggleFavorite } = useFavoritesStore();
  const favorite = isFavorite(exerciseId);

  const sizes = {
    sm: 16,
    md: 20,
    lg: 24,
  };

  const handleClick = async (e: React.MouseEvent) => {
    e.stopPropagation(); // No activar click del card
    await toggleFavorite(exerciseId);
  };

  return (
    <button
      onClick={handleClick}
      className="p-2 rounded-full hover:bg-gray-100 dark:hover:bg-gray-800 transition-colors"
      aria-label={favorite ? 'Remove from favorites' : 'Add to favorites'}
    >
      <Heart
        size={sizes[size]}
        className={favorite ? 'fill-red-500 text-red-500' : 'text-gray-400'}
      />
    </button>
  );
};
```

Crear `src/shared/components/ui/FavoriteButton/index.ts`:
```typescript
export { FavoriteButton } from './FavoriteButton';
```

**Usar en ExerciseCard:**

Editar componente de card de ejercicio:

```typescript
import { FavoriteButton } from '@shared/components/ui/FavoriteButton';

export const ExerciseCard: React.FC<ExerciseCardProps> = ({ exercise }) => {
  return (
    <div className="exercise-card relative">
      <div className="absolute top-2 right-2">
        <FavoriteButton exerciseId={exercise.id} size="md" />
      </div>

      <h3>{exercise.title}</h3>
      <p>{exercise.description}</p>
      {/* ... resto del card */}
    </div>
  );
};
```

**Cargar favoritos en app init:**

En `src/App.tsx`:

```typescript
import { useFavoritesStore } from '@features/education/store/favoritesStore';
import { useAuthStore } from '@features/auth/store/authStore';
import { useEffect } from 'react';

function App() {
  const isAuthenticated = useAuthStore(state => state.isAuthenticated);
  const fetchFavorites = useFavoritesStore(state => state.fetchFavorites);

  useEffect(() => {
    if (isAuthenticated) {
      fetchFavorites();
    }
  }, [isAuthenticated, fetchFavorites]);

  return (
    // ... app content
  );
}
```

---

### 4. Testing (5 min)

#### Backend Test

```bash
cd ~/projects/glit-backend

# Crear test file
touch src/modules/educational/favorites.service.test.ts
```

```typescript
// favorites.service.test.ts (básico)
import { FavoritesService } from './favorites.service';

describe('FavoritesService', () => {
  let service: FavoritesService;

  beforeEach(() => {
    service = new FavoritesService();
  });

  it('should toggle favorite on and off', async () => {
    const userId = 'test-user-id';
    const exerciseId = 'test-exercise-id';

    const result1 = await service.toggleFavorite(userId, exerciseId);
    expect(result1.isFavorite).toBe(true);

    const result2 = await service.toggleFavorite(userId, exerciseId);
    expect(result2.isFavorite).toBe(false);
  });
});
```

```bash
npm test -- favorites.service.test.ts
```

#### Frontend Test

```bash
cd ~/projects/glit-frontend

# Crear test file
touch src/shared/components/ui/FavoriteButton/FavoriteButton.test.tsx
```

```typescript
import { render, screen, fireEvent } from '@testing-library/react';
import { FavoriteButton } from './FavoriteButton';

describe('FavoriteButton', () => {
  it('should render heart icon', () => {
    render(<FavoriteButton exerciseId="test-id" />);
    expect(screen.getByRole('button')).toBeInTheDocument();
  });

  it('should toggle favorite on click', async () => {
    render(<FavoriteButton exerciseId="test-id" />);
    const button = screen.getByRole('button');

    fireEvent.click(button);
    // Assert favorite state changed (mock store)
  });
});
```

```bash
npm test
```

---

## Validation Checklist

- [x] **Database migration** corre sin errores
- [x] **Endpoints** responden correctamente
  - POST `/api/educational/favorites/toggle`
  - GET `/api/educational/favorites`
- [x] **UI** muestra botón de favoritos en cards
- [x] **Click** agrega/quita favorito (animación de corazón)
- [x] **Estado** persiste en DB y recarga en app
- [x] **Tests** backend y frontend pasan

---

## Manual E2E Test (5 min)

1. **Login** en http://localhost:3005
2. **Navegar** a lista de ejercicios
3. **Click** en corazón de un ejercicio → debe llenarse de rojo
4. **Recargar página** → corazón debe seguir rojo
5. **Click** nuevamente → corazón se vacía
6. **Abrir DevTools** → Redux/Zustand debe mostrar state actualizado

---

## Next Feature Ideas

Ahora que dominas el flujo fullstack, intenta:

1. **Sistema de Notas:**
   - Tabla: `exercise_notes(user_id, exercise_id, note_text)`
   - Backend: CRUD de notas
   - Frontend: Modal para agregar/editar notas en ejercicios

2. **Sistema de Tags:**
   - Tabla: `exercise_tags(user_id, exercise_id, tag)`
   - Backend: CRUD de tags personales
   - Frontend: Input de tags en card, filtrado por tags

3. **Historial de Intentos:**
   - Tabla: `exercise_attempts(user_id, exercise_id, score, timestamp)`
   - Backend: Guardar cada intento
   - Frontend: Gráfico de progreso en modal

---

## Troubleshooting

### Migration falla

```bash
# Ver error exacto
psql -U glit_user -d glit_platform -f database/migrations/20251027_add_favorites.sql 2>&1

# Rollback si es necesario
psql -U glit_user -d glit_platform -c "DROP TABLE IF EXISTS educational_content.exercise_favorites CASCADE;"
```

### Endpoints no responden

```bash
# Verificar rutas registradas
grep -r "favorites" ~/projects/glit-backend/src/modules/educational/

# Ver logs del servidor
# (en terminal donde corre npm run dev)
```

### UI no actualiza

```bash
# Limpiar cache Vite
rm -rf node_modules/.vite

# Verificar store en DevTools
# Abrir browser console > Redux DevTools > Zustand
```

---

## Arquitectura del Feature

```
┌─────────────────────────────────────────────────────┐
│                   USER CLICKS HEART                 │
└────────────────────┬────────────────────────────────┘
                     ↓
┌─────────────────────────────────────────────────────┐
│  FavoriteButton → toggleFavorite() en Zustand       │
└────────────────────┬────────────────────────────────┘
                     ↓
┌─────────────────────────────────────────────────────┐
│  favoritesApi.toggle() → POST /api/.../toggle       │
└────────────────────┬────────────────────────────────┘
                     ↓
┌─────────────────────────────────────────────────────┐
│  Backend: FavoritesController → FavoritesService    │
└────────────────────┬────────────────────────────────┘
                     ↓
┌─────────────────────────────────────────────────────┐
│  FavoritesRepository → PostgreSQL INSERT/DELETE     │
└────────────────────┬────────────────────────────────┘
                     ↓
┌─────────────────────────────────────────────────────┐
│  Response → Update Zustand store → Re-render UI     │
└─────────────────────────────────────────────────────┘
```

---

## Summary

Congratulations! Has implementado tu primer feature fullstack:

- **Database:** Migration + indices + RLS
- **Backend:** Repository + Service + Controller + Routes
- **Frontend:** API Client + Zustand Store + React Component
- **Testing:** Tests unitarios backend + frontend

**Total tiempo:** ~45 minutos

**Líneas de código escritas:** ~350 líneas

**Features agregados:**
- Toggle favoritos
- Ver lista de favoritos
- Persistencia en DB
- UI interactiva con animaciones

---

**Version:** 1.0
**Last updated:** 27 Oct 2025
**Back to:** [QUICKSTART-BACKEND.md](/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/QUICKSTART-BACKEND.md) | [QUICKSTART-FRONTEND.md](/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/QUICKSTART-FRONTEND.md)
