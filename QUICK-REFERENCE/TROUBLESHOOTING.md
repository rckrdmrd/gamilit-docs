# Troubleshooting Guide - GLIT Platform

**Quick Reference** | **Version 1.0** | **Problemas comunes y soluciones**

---

## Database Issues

### 1. Database connection failed

**Sintomas:**
```
Error: connect ECONNREFUSED 127.0.0.1:5432
FATAL: database "glit_platform" does not exist
```

**Causas:**
- PostgreSQL no esta corriendo
- Database no existe
- Credenciales incorrectas en .env
- Firewall bloqueando puerto 5432

**Soluciones:**

```bash
# Verificar si PostgreSQL esta corriendo
sudo systemctl status postgresql

# Iniciar PostgreSQL
sudo systemctl start postgresql

# Verificar que la DB existe
psql -U postgres -l | grep glit_platform

# Si no existe, crearla
psql -U postgres -c "CREATE DATABASE glit_platform;"

# Verificar .env
cat backend/.env | grep DB_

# Test de conexion manual
psql -U glit_user -d glit_platform -h localhost

# Si firewall bloqueea
sudo ufw allow 5432/tcp
```

---

### 2. Tables do not exist

**Sintomas:**
```
ERROR: relation "auth.users" does not exist
ERROR: relation "social_features.friendships" does not exist
```

**Causas:**
- DDL no ejecutado
- Schema incorrecto
- Migracion faltante

**Soluciones:**

```bash
# Verificar schemas existentes
psql -U glit_user -d glit_platform -c "\dn"

# Ejecutar DDL completo
cd backend/database
./02_execute_ddl.sh

# O manualmente
psql -U glit_user -d glit_platform -f 01_ddl/01_schemas.sql
psql -U glit_user -d glit_platform -f 01_ddl/03_tables.sql

# Verificar tablas creadas
psql -U glit_user -d glit_platform -c "\dt *.*"

# Para social_features faltante (ISSUE-P0-001)
psql -U glit_user -d glit_platform -f patches/001-social-tables.sql
```

---

### 3. RLS policies blocking queries

**Sintomas:**
```
ERROR: new row violates row-level security policy
Query returned 0 rows when data should exist
```

**Causas:**
- RLS enabled pero session vars no seteadas
- Usuario no tiene permiso
- Policy incorrecta

**Soluciones:**

```sql
-- Verificar RLS status en tabla
SELECT tablename, rowsecurity
FROM pg_tables
WHERE schemaname = 'auth' AND tablename = 'users';

-- Deshabilitar RLS temporalmente (SOLO PARA DEBUG)
ALTER TABLE auth.users DISABLE ROW LEVEL SECURITY;

-- Ver policies activas
SELECT * FROM pg_policies WHERE tablename = 'users';

-- Verificar session vars
SHOW app.user_id;
SHOW app.tenant_id;

-- Setear manualmente para testing
SET LOCAL app.user_id = 'uuid-here';
```

**Fix permanente:**
Asegurar que middleware RLS setea variables antes de query:
```typescript
await client.query('SET LOCAL app.user_id = $1', [userId]);
```

---

### 4. Database pool exhausted

**Sintomas:**
```
TimeoutError: ResourceRequest timed out
ERROR: sorry, too many clients already
```

**Causas:**
- Muchas conexiones abiertas
- Conexiones no cerradas (leaks)
- Pool size muy pequeno
- Query lenta bloqueando pool

**Soluciones:**

```bash
# Ver conexiones activas
psql -U postgres -d glit_platform -c "SELECT count(*) FROM pg_stat_activity;"

# Ver queries bloqueantes
psql -U postgres -d glit_platform -c "
SELECT pid, now() - query_start as duration, state, query
FROM pg_stat_activity
WHERE state != 'idle' AND query NOT ILIKE '%pg_stat_activity%'
ORDER BY duration DESC;
"

# Matar conexiones idle viejas
psql -U postgres -d glit_platform -c "
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE state = 'idle' AND state_change < now() - interval '5 minutes';
"
```

**Fix en codigo:**
```typescript
// backend/src/config/database.ts
export const pool = new Pool({
  max: 20,                 // Aumentar pool size
  idleTimeoutMillis: 30000,
  connectionTimeoutMillis: 5000,
});

// Siempre liberar conexiones
const client = await pool.connect();
try {
  // ... queries
} finally {
  client.release();  // IMPORTANTE!
}
```

---

### 5. Migration failed / inconsistent state

**Sintomas:**
```
ERROR: column "email_verified_at" already exists
ERROR: constraint "fk_user_id" does not exist
```

**Causas:**
- Migracion ejecutada parcialmente
- Migracion ejecutada dos veces
- Rollback incompleto

**Soluciones:**

```bash
# Ver estado de DB actual
psql -U glit_user -d glit_platform -c "\d+ auth.users"

# Crear tabla de tracking de migraciones (si no existe)
psql -U glit_user -d glit_platform <<EOF
CREATE TABLE IF NOT EXISTS public.migrations (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) UNIQUE NOT NULL,
  executed_at TIMESTAMP DEFAULT NOW()
);
EOF

# Verificar migraciones ejecutadas
psql -U glit_user -d glit_platform -c "SELECT * FROM migrations ORDER BY executed_at;"

# Rollback manual si necesario
psql -U glit_user -d glit_platform -f migrations/XXXXXX_migration_rollback.sql

# Re-ejecutar migracion limpia
psql -U glit_user -d glit_platform -f migrations/XXXXXX_migration.sql
```

---

## Backend Issues

### 6. JWT token expired

**Sintomas:**
```
401 Unauthorized: Token expired
Frontend: User logged out unexpectedly
```

**Causas:**
- Token expiro (default: 7 dias)
- Refresh token expiro (default: 30 dias)
- JWT_SECRET cambio
- Servidor reinicio sin persistir sesiones

**Soluciones:**

**Frontend:**
```typescript
// Implementar auto-refresh
const refreshToken = async () => {
  const refreshToken = localStorage.getItem('refreshToken');
  const response = await axios.post('/api/auth/refresh', { refreshToken });
  localStorage.setItem('token', response.data.token);
  return response.data.token;
};

// Axios interceptor
axios.interceptors.response.use(
  (response) => response,
  async (error) => {
    if (error.response?.status === 401) {
      try {
        const newToken = await refreshToken();
        error.config.headers.Authorization = `Bearer ${newToken}`;
        return axios(error.config);
      } catch {
        // Logout user
        window.location.href = '/login';
      }
    }
    return Promise.reject(error);
  }
);
```

**Backend (.env):**
```bash
# Aumentar expiracion si necesario
JWT_EXPIRES_IN=30d          # De 7d a 30d
JWT_REFRESH_EXPIRES_IN=90d  # De 30d a 90d
```

---

### 7. CORS error

**Sintomas:**
```
Access to XMLHttpRequest has been blocked by CORS policy
No 'Access-Control-Allow-Origin' header is present
```

**Causas:**
- Frontend URL no whitelisted
- CORS_ORIGIN incorrecto en .env
- Preflight OPTIONS request fallando

**Soluciones:**

**Backend (.env):**
```bash
# Development
CORS_ORIGIN=http://localhost:3005

# Multiple origins (separados por coma)
CORS_ORIGIN=http://localhost:3005,http://192.168.1.10:3005

# Production
CORS_ORIGIN=https://glit-platform.com
```

**Backend (src/app.ts):**
```typescript
import cors from 'cors';

app.use(cors({
  origin: process.env.CORS_ORIGIN?.split(',') || 'http://localhost:3005',
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'PATCH'],
  allowedHeaders: ['Content-Type', 'Authorization']
}));

// Debe estar ANTES de las rutas
```

---

### 8. WebSocket not connecting

**Sintomas:**
```
WebSocket connection failed
ERR_CONNECTION_REFUSED on ws://localhost:3006
```

**Causas:**
- Socket.IO no inicializado
- Puerto incorrecto
- CORS en WebSocket
- Firewall bloqueando WebSocket

**Soluciones:**

**Backend:**
```typescript
// src/server.ts
import { Server } from 'socket.io';

const io = new Server(server, {
  cors: {
    origin: process.env.CORS_ORIGIN,
    credentials: true
  },
  transports: ['websocket', 'polling']  // Fallback a polling
});

io.on('connection', (socket) => {
  console.log('Client connected:', socket.id);
});
```

**Frontend:**
```typescript
import io from 'socket.io-client';

const socket = io(import.meta.env.VITE_WS_URL || 'ws://localhost:3006', {
  transports: ['websocket', 'polling'],  // Fallback
  reconnection: true,
  reconnectionDelay: 1000,
  reconnectionAttempts: 5
});

socket.on('connect', () => {
  console.log('Connected to WebSocket');
});

socket.on('connect_error', (error) => {
  console.error('WebSocket connection error:', error);
});
```

---

### 9. Rate limit exceeded

**Sintomas:**
```
429 Too Many Requests
X-RateLimit-Remaining: 0
```

**Causas:**
- Usuario haciendo muchos requests
- Loop infinito en frontend
- Bot/scraper
- Rate limit muy restrictivo

**Soluciones:**

```bash
# Ver rate limit config
cat backend/.env | grep RATE_LIMIT

# Ajustar en .env si necesario
RATE_LIMIT_WINDOW_MS=60000    # 1 minuto
RATE_LIMIT_MAX_REQUESTS=100   # 100 requests por ventana
```

**Frontend - Implementar debounce:**
```typescript
import { debounce } from 'lodash';

// Debounce search input
const debouncedSearch = debounce((query) => {
  fetchSearchResults(query);
}, 500);  // Espera 500ms despues de ultimo input
```

**Backend - Whitelist IPs si necesario:**
```typescript
// src/middleware/rateLimiter.ts
const rateLimiter = rateLimit({
  skip: (req) => {
    // Skip rate limit for localhost
    return req.ip === '127.0.0.1' || req.ip === '::1';
  }
});
```

---

### 10. SQL Injection vulnerability

**Sintomas:**
- Security scan alerta CRITICAL
- Queries construidas con string interpolation
- `SET LOCAL app.user_id = '${userId}'`

**Causas:**
- No usar parametrized queries
- Concatenar strings para SQL

**Solucion (ISSUE-P0-002):**

**VULNERABLE:**
```typescript
await client.query(`SET LOCAL app.user_id = '${userId}'`);
await client.query(`SELECT * FROM users WHERE email = '${email}'`);
```

**SEGURO:**
```typescript
await client.query('SET LOCAL app.user_id = $1', [userId]);
await client.query('SELECT * FROM users WHERE email = $1', [email]);
```

**Test de vulnerabilidad:**
```typescript
// Si esto NO causa error, tienes SQL injection
const maliciousInput = "'; DROP TABLE users; --";
await query('SELECT * FROM users WHERE email = $1', [maliciousInput]);
// Debe escapar automaticamente
```

---

### 11. IDOR (Insecure Direct Object Reference)

**Sintomas:**
- Usuario A puede ver datos de Usuario B
- Cambiar ID en URL muestra datos de otro usuario
- `/api/users/123/profile` accesible para cualquier usuario

**Causas (ISSUE-P0-003):**
- No verificar ownership
- No validar userId === tokenUserId

**Solucion:**

```typescript
// VULNERABLE
app.get('/api/users/:userId/profile', async (req, res) => {
  const profile = await getProfile(req.params.userId);
  return res.json(profile);
});

// SEGURO
app.get('/api/users/:userId/profile', authenticate, async (req, res) => {
  const requestedUserId = req.params.userId;
  const tokenUserId = req.user.id;

  // Verificar ownership
  if (requestedUserId !== tokenUserId && !req.user.isAdmin) {
    return res.status(403).json({ error: 'Forbidden' });
  }

  const profile = await getProfile(requestedUserId);
  return res.json(profile);
});
```

---

## Frontend Issues

### 12. Vite build failing

**Sintomas:**
```
ERROR: Top-level await is not available
Module parse failed
```

**Causas:**
- TypeScript error
- Import path incorrecto
- Missing dependency
- Top-level await sin ESM

**Soluciones:**

```bash
# Limpiar cache y rebuild
rm -rf node_modules package-lock.json dist
npm install
npm run build

# Verificar TypeScript
npm run type-check

# Ver errores detallados
npm run build 2>&1 | tee build.log
```

**vite.config.ts - Asegurar ESM:**
```typescript
export default defineConfig({
  build: {
    target: 'esnext',  // Permite top-level await
    modulePreload: true
  }
});
```

---

### 13. React component not re-rendering

**Sintomas:**
- State cambia pero UI no actualiza
- Props cambian pero componente no re-renderiza
- Zustand store actualizado pero componente igual

**Causas:**
- Mutacion directa de state
- Referencia de objeto no cambia
- Selector en Zustand incorrecto

**Soluciones:**

**INCORRECTO:**
```typescript
// Mutacion directa (NO re-renderiza)
user.name = 'New Name';
setUser(user);

// Array mutation
items.push(newItem);
setItems(items);
```

**CORRECTO:**
```typescript
// Crear nuevo objeto
setUser({ ...user, name: 'New Name' });

// Crear nuevo array
setItems([...items, newItem]);
```

**Zustand:**
```typescript
// INCORRECTO - Devuelve objeto completo
const user = useAuthStore((state) => state.user);

// CORRECTO - Selector especifico
const userName = useAuthStore((state) => state.user?.name);

// O usa shallow compare
import { shallow } from 'zustand/shallow';
const { user, isAuthenticated } = useAuthStore(
  (state) => ({ user: state.user, isAuthenticated: state.isAuthenticated }),
  shallow
);
```

---

### 14. Infinite loop / Too many re-renders

**Sintomas:**
```
Error: Too many re-renders
Browser freezes
Memory usage spikes
```

**Causas:**
- useEffect sin dependencias correctas
- setState en render function
- Objeto/array como dependencia reconstruido cada render

**Soluciones:**

**INCORRECTO:**
```typescript
// Infinite loop - actualiza state en cada render
function Component() {
  const [count, setCount] = useState(0);
  setCount(count + 1);  // NUNCA hacer esto
  return <div>{count}</div>;
}

// Infinite loop - objeto nuevo cada render
useEffect(() => {
  fetchData(config);
}, [config]);  // config es objeto nuevo cada vez
```

**CORRECTO:**
```typescript
// Solo en eventos
function Component() {
  const [count, setCount] = useState(0);
  const handleClick = () => setCount(count + 1);
  return <button onClick={handleClick}>{count}</button>;
}

// Memoize objeto o usa propiedades especificas
const config = useMemo(() => ({ url, params }), [url, params]);
useEffect(() => {
  fetchData(config);
}, [config]);

// O mejor: dependencias especificas
useEffect(() => {
  fetchData({ url, params });
}, [url, params]);
```

---

### 15. Module not found / Import error

**Sintomas:**
```
Module not found: Error: Can't resolve '@/components/Button'
Cannot find module './utils/helpers'
```

**Causas:**
- Path alias no configurado
- Typo en import
- Archivo no exporta lo que intentas importar

**Soluciones:**

**tsconfig.json:**
```json
{
  "compilerOptions": {
    "baseUrl": ".",
    "paths": {
      "@/*": ["src/*"],
      "@components/*": ["src/shared/components/*"],
      "@stores/*": ["src/stores/*"]
    }
  }
}
```

**vite.config.ts:**
```typescript
import { defineConfig } from 'vite';
import path from 'path';

export default defineConfig({
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
      '@components': path.resolve(__dirname, './src/shared/components'),
      '@stores': path.resolve(__dirname, './src/stores')
    }
  }
});
```

**Verificar export:**
```typescript
// Si importas: import { Button } from './Button';
// Archivo debe tener: export const Button = ...

// Si importas: import Button from './Button';
// Archivo debe tener: export default Button;
```

---

### 16. Zustand state not persisting

**Sintomas:**
- State resetea en refresh
- LocalStorage no actualizado
- State perdido al recargar

**Causas:**
- Persist middleware no configurado
- LocalStorage bloqueado (private mode)
- Serialization error

**Soluciones:**

```typescript
import { create } from 'zustand';
import { persist } from 'zustand/middleware';

const useAuthStore = create(
  persist(
    (set) => ({
      user: null,
      token: null,
      login: (user, token) => set({ user, token }),
      logout: () => set({ user: null, token: null })
    }),
    {
      name: 'auth-storage',  // LocalStorage key
      // Opcional: solo persistir ciertos campos
      partialize: (state) => ({ user: state.user, token: state.token })
    }
  )
);
```

**Debug:**
```typescript
// Ver que se guardo en localStorage
console.log(localStorage.getItem('auth-storage'));

// Limpiar storage si corrupto
localStorage.removeItem('auth-storage');
```

---

### 17. CSS not loading / Tailwind not working

**Sintomas:**
- Estilos no aplican
- Tailwind classes no funcionan
- CSS desaparece en production build

**Causas:**
- PostCSS config faltante
- Tailwind no configurado
- CSS no importado en main
- PurgeCSS eliminando clases

**Soluciones:**

**src/main.tsx:**
```typescript
import './index.css';  // IMPORTANTE - debe estar ANTES de React render
```

**index.css:**
```css
@tailwind base;
@tailwind components;
@tailwind utilities;
```

**tailwind.config.js:**
```javascript
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",  // Todos los archivos
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}
```

**Si clases dinamicas no funcionan:**
```typescript
// INCORRECTO - Tailwind no puede detectar clases dinamicas
<div className={`text-${color}-500`}>  // NO FUNCIONA

// CORRECTO - clases completas
const colorClasses = {
  red: 'text-red-500',
  blue: 'text-blue-500'
};
<div className={colorClasses[color]}>  // FUNCIONA
```

---

### 18. API request returns 404 in production

**Sintomas:**
- API funciona en dev (localhost:3005)
- 404 en production
- CORS ok, token ok, pero 404

**Causas:**
- VITE_API_URL incorrecto en production
- Backend no deployed
- Reverse proxy misconfigured
- Base path incorrecto

**Soluciones:**

**Frontend .env.production:**
```bash
VITE_API_URL=https://api.glit-platform.com/api
VITE_WS_URL=wss://api.glit-platform.com
```

**Verificar en runtime:**
```typescript
console.log('API URL:', import.meta.env.VITE_API_URL);
```

**Axios config:**
```typescript
const axiosInstance = axios.create({
  baseURL: import.meta.env.VITE_API_URL || 'http://localhost:3006/api',
  timeout: 10000
});
```

---

## Performance Issues

### 19. Slow API responses

**Sintomas:**
- Requests tardan >2 segundos
- Database queries lentas
- Timeout errors

**Causas:**
- Missing indexes
- N+1 queries
- No pagination
- No caching

**Soluciones:**

**Database - Agregar indices:**
```sql
-- Ver queries lentas
SELECT query, calls, total_time, mean_time
FROM pg_stat_statements
ORDER BY mean_time DESC
LIMIT 10;

-- Agregar indices faltantes
CREATE INDEX idx_users_email ON auth.users(email);
CREATE INDEX idx_attempts_user_exercise ON educational_content.attempts(user_id, exercise_id);
```

**Backend - Implementar caching:**
```typescript
import NodeCache from 'node-cache';
const cache = new NodeCache({ stdTTL: 600 }); // 10 min TTL

export async function getModules() {
  const cacheKey = 'modules:all';
  const cached = cache.get(cacheKey);
  if (cached) return cached;

  const modules = await db.query('SELECT * FROM educational_content.modules');
  cache.set(cacheKey, modules);
  return modules;
}
```

**Backend - Pagination:**
```typescript
// INCORRECTO - Trae todo
const users = await db.query('SELECT * FROM auth.users');

// CORRECTO - Pagination
const limit = 20;
const offset = (page - 1) * limit;
const users = await db.query(
  'SELECT * FROM auth.users ORDER BY created_at DESC LIMIT $1 OFFSET $2',
  [limit, offset]
);
```

---

### 20. Frontend bundle too large

**Sintomas:**
- Initial load >5MB
- Lighthouse score bajo
- Slow first contentful paint

**Causas:**
- No code splitting
- Importando bibliotecas grandes
- Source maps en production
- No lazy loading

**Soluciones:**

**Lazy load routes:**
```typescript
import { lazy, Suspense } from 'react';

const Dashboard = lazy(() => import('./pages/Dashboard'));
const Profile = lazy(() => import('./pages/Profile'));

function App() {
  return (
    <Suspense fallback={<LoadingOverlay />}>
      <Routes>
        <Route path="/dashboard" element={<Dashboard />} />
        <Route path="/profile" element={<Profile />} />
      </Routes>
    </Suspense>
  );
}
```

**Vite config optimizations:**
```typescript
export default defineConfig({
  build: {
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ['react', 'react-dom', 'react-router-dom'],
          charts: ['recharts', 'chart.js'],
          ui: ['framer-motion', 'lucide-react']
        }
      }
    },
    sourcemap: false,  // No source maps en production
    minify: 'terser',
    terserOptions: {
      compress: {
        drop_console: true  // Remove console.logs
      }
    }
  }
});
```

**Analyze bundle:**
```bash
npm install -D rollup-plugin-visualizer
npm run build
# Genera stats.html
```

---

## Common Error Messages

| Error | Causa | Solucion Rapida |
|-------|-------|-----------------|
| `ECONNREFUSED` | Servidor no corriendo | `npm run dev` en backend/frontend |
| `EADDRINUSE` | Puerto ocupado | `lsof -i :3006` → `kill -9 <PID>` |
| `MODULE_NOT_FOUND` | Dependencia faltante | `npm install` |
| `Permission denied` | Sin permisos de archivo | `chmod +x script.sh` |
| `Cannot read property of undefined` | Null/undefined access | Agregar optional chaining `?.` |
| `Maximum call stack exceeded` | Recursion infinita | Debug con breakpoints |
| `Unexpected token` | Syntax error | Verificar sintaxis, comillas, llaves |
| `Cannot find module` | Import path incorrecto | Verificar path, export |

---

## Emergency Commands

```bash
# NUCLEAR OPTION - Reset completo (USA CON CUIDADO)

# Backend
cd backend
rm -rf node_modules package-lock.json dist
npm install
npm run build

# Frontend
cd frontend
rm -rf node_modules package-lock.json dist .vite
npm install
npm run build

# Database (DESTRUCTIVO - perdera datos)
psql -U postgres -c "DROP DATABASE IF EXISTS glit_platform;"
psql -U postgres -c "CREATE DATABASE glit_platform;"
cd backend/database
./02_execute_ddl.sh

# Git (descartar todos los cambios locales)
git reset --hard HEAD
git clean -fd
```

---

## Debug Checklist

Cuando algo falla, seguir este orden:

1. **Leer el error completo** - No solo la primera linea
2. **Verificar servicios corriendo** - DB, backend, frontend
3. **Ver logs** - Backend logs, browser console, network tab
4. **Verificar .env** - Variables correctas, no typos
5. **Limpiar cache** - Browser cache, node_modules, build output
6. **Reproducir en limpio** - Clonar repo, instalar, verificar
7. **Buscar en Issues** - GitHub issues, Stack Overflow
8. **Aislar el problema** - Comentar codigo hasta encontrar culpable
9. **Pedir ayuda** - Con error completo + contexto + que intentaste

---

**Tip:** Mantener este archivo abierto en tab separado mientras desarrollas. 90% de los problemas estan aqui.
