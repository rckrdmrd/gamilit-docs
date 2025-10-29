# Comandos de Desarrollo - GLIT Platform

**Quick Reference** | **Version 1.0** | **Ultima actualizacion: 27 Oct 2025**

---

## Backend (Node.js + TypeScript)

### NPM Scripts

| Comando | Descripcion | Puerto |
|---------|-------------|--------|
| `npm run dev` | Desarrollo con hot-reload (nodemon) | 3006 |
| `npm run build` | Compilar TypeScript a JS (dist/) | - |
| `npm start` | Produccion (requiere build) | 3006 |
| `npm run lint` | ESLint en src/**/*.ts | - |
| `npm run format` | Prettier format src/**/*.ts | - |
| `npm test` | Jest tests | - |
| `npm run test:watch` | Jest en modo watch | - |
| `npm run test:coverage` | Jest con coverage report | - |

### Iniciar Backend

```bash
cd /path/to/backend
cp .env.example .env         # Primera vez
npm install                   # Instalar dependencias
npm run dev                   # Iniciar servidor
```

**URL:** `http://localhost:3006`
**Health Check:** `GET http://localhost:3006/api/health`

---

## Frontend (React + Vite + TypeScript)

### NPM Scripts

| Comando | Descripcion | Puerto |
|---------|-------------|--------|
| `npm run dev` | Desarrollo con HMR (Vite) | 3005 |
| `npm run build` | Build produccion (dist/) | - |
| `npm run build:check` | Type-check + build | - |
| `npm run preview` | Preview build local | 4173 |
| `npm run lint` | ESLint en src/**/*.{ts,tsx} | - |
| `npm run format` | Prettier en src/**/*.{ts,tsx,css} | - |
| `npm run type-check` | TypeScript validation (no emit) | - |
| `npm test` | Vitest tests | - |
| `npm run test:ui` | Vitest UI mode | - |
| `npm run test:run` | Vitest run once | - |
| `npm run test:coverage` | Vitest coverage report | - |

### Iniciar Frontend

```bash
cd /path/to/frontend
cp .env.example .env         # Primera vez
npm install                   # Instalar dependencias
npm run dev                   # Iniciar servidor Vite
```

**URL:** `http://localhost:3005`
**Build Output:** `dist/`

---

## Database (PostgreSQL 16+)

### psql Comandos Basicos

```bash
# Conectar a BD
psql -U glit_user -d glit_platform -h localhost

# Conectar como superuser
psql -U postgres

# Ejecutar script SQL
psql -U glit_user -d glit_platform -f script.sql

# Crear base de datos
psql -U postgres -c "CREATE DATABASE glit_platform;"

# Listar bases de datos
psql -U postgres -l

# Backup completo
pg_dump -U glit_user -d glit_platform -F c -f backup.dump

# Restore completo
pg_restore -U glit_user -d glit_platform backup.dump
```

### Comandos dentro de psql

| Comando | Descripcion |
|---------|-------------|
| `\l` | Listar databases |
| `\c glit_platform` | Conectar a database |
| `\dt` | Listar tablas del schema actual |
| `\dt *.*` | Listar TODAS las tablas de todos schemas |
| `\d table_name` | Describir estructura de tabla |
| `\dn` | Listar schemas |
| `\du` | Listar roles/usuarios |
| `\df` | Listar funciones |
| `\dv` | Listar vistas |
| `\di` | Listar indices |
| `\dx` | Listar extensiones |
| `\q` | Salir de psql |
| `\timing` | Activar/desactivar tiempo de ejecucion |
| `\x` | Toggle expanded display (mejor para JSONs) |

### Queries Utiles

```sql
-- Ver todos los schemas
SELECT schema_name FROM information_schema.schemata;

-- Ver tablas por schema
SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema NOT IN ('pg_catalog', 'information_schema');

-- Ver tamano de base de datos
SELECT pg_size_pretty(pg_database_size('glit_platform'));

-- Ver conexiones activas
SELECT count(*) FROM pg_stat_activity;

-- Matar conexion especifica
SELECT pg_terminate_backend(pid) FROM pg_stat_activity
WHERE pid = <PID>;

-- Ver queries lentas (>1s)
SELECT query, state, wait_event, query_start
FROM pg_stat_activity
WHERE state = 'active' AND now() - query_start > interval '1 second';

-- Vacuum analyze (optimizar)
VACUUM ANALYZE;

-- Ver estadisticas de tabla
SELECT * FROM pg_stat_user_tables WHERE relname = 'users';
```

---

## Database Setup (Primera Vez)

### Paso 1: Crear Base de Datos

```bash
cd /path/to/backend
psql -U postgres -c "CREATE DATABASE glit_platform;"
psql -U postgres -c "CREATE USER glit_user WITH PASSWORD 'your_password';"
psql -U postgres -c "GRANT ALL PRIVILEGES ON DATABASE glit_platform TO glit_user;"
```

### Paso 2: Ejecutar DDL (Estructura)

```bash
cd /path/to/database
chmod +x 02_execute_ddl.sh
./02_execute_ddl.sh
```

**O manualmente:**
```bash
psql -U glit_user -d glit_platform -f 01_ddl/01_schemas.sql
psql -U glit_user -d glit_platform -f 01_ddl/02_enums.sql
psql -U glit_user -d glit_platform -f 01_ddl/03_tables.sql
psql -U glit_user -d glit_platform -f 01_ddl/04_indexes.sql
psql -U glit_user -d glit_platform -f 01_ddl/05_functions.sql
psql -U glit_user -d glit_platform -f 01_ddl/06_triggers.sql
psql -U glit_user -d glit_platform -f 01_ddl/07_rls_policies.sql
```

### Paso 3: Seed Data

```bash
cd /path/to/database
psql -U glit_user -d glit_platform -f seeds/01_achievements_seed.sql
psql -U glit_user -d glit_platform -f seeds/02_modules_seed.sql
psql -U glit_user -d glit_platform -f seeds/03_exercises_seed.sql
psql -U glit_user -d glit_platform -f seeds/04_test_users.sql
```

---

## Migraciones

### Crear Nueva Migracion

```bash
cd /path/to/backend/migrations
touch $(date +%Y%m%d%H%M%S)_descripcion_cambio.sql
```

**Formato:**
```sql
-- Migration: 20251027120000_add_email_verification.sql
-- Description: Agrega columna email_verified_at a users

BEGIN;

ALTER TABLE auth.users
ADD COLUMN email_verified_at TIMESTAMP WITH TIME ZONE;

CREATE INDEX idx_users_email_verified
ON auth.users(email_verified_at);

COMMIT;
```

### Ejecutar Migracion

```bash
psql -U glit_user -d glit_platform -f migrations/20251027120000_add_email_verification.sql
```

### Rollback Migracion

Crear archivo `_rollback.sql`:
```sql
-- Rollback: 20251027120000_add_email_verification_rollback.sql

BEGIN;

DROP INDEX IF EXISTS auth.idx_users_email_verified;
ALTER TABLE auth.users DROP COLUMN IF EXISTS email_verified_at;

COMMIT;
```

---

## Git Workflow

### Branching Strategy

```
main (produccion)
├── develop (integracion)
│   ├── feature/auth-email-verification
│   ├── feature/redis-cache-layer
│   ├── bugfix/sql-injection-rls
│   └── hotfix/social-tables-missing
```

### Comandos Git Frecuentes

```bash
# Iniciar feature
git checkout develop
git pull origin develop
git checkout -b feature/nombre-feature

# Commits (Conventional Commits)
git add .
git commit -m "feat: agregar verificacion de email"
git commit -m "fix: corregir SQL injection en RLS middleware"
git commit -m "docs: actualizar README con setup de Redis"

# Push feature
git push origin feature/nombre-feature

# Crear PR (con gh CLI)
gh pr create --title "Feature: Email Verification" \
  --body "## Summary\n- Agrega email verification\n- Tests incluidos" \
  --base develop

# Merge develop a feature (actualizar)
git checkout feature/nombre-feature
git merge develop

# Delete branch local despues de merge
git branch -d feature/nombre-feature

# Delete branch remoto
git push origin --delete feature/nombre-feature
```

### Conventional Commits Types

| Type | Uso |
|------|-----|
| `feat:` | Nueva feature |
| `fix:` | Bug fix |
| `docs:` | Solo documentacion |
| `style:` | Formato, lint (no afecta codigo) |
| `refactor:` | Refactor (no fix ni feature) |
| `perf:` | Mejora de performance |
| `test:` | Agregar/modificar tests |
| `chore:` | Tareas de mantenimiento |
| `ci:` | Cambios en CI/CD |
| `build:` | Cambios en build system |

---

## Docker (Opcional)

### Backend Dockerfile

```bash
# Build image
docker build -t glit-backend:latest .

# Run container
docker run -p 3006:3006 \
  --env-file .env \
  --name glit-backend \
  glit-backend:latest

# Logs
docker logs -f glit-backend

# Stop
docker stop glit-backend
docker rm glit-backend
```

### Frontend Dockerfile

```bash
# Build image
docker build -t glit-frontend:latest .

# Run container
docker run -p 3005:80 \
  --name glit-frontend \
  glit-frontend:latest

# Logs
docker logs -f glit-frontend
```

### Docker Compose (Full Stack)

```bash
# Start todos los servicios
docker-compose up -d

# Ver logs
docker-compose logs -f

# Rebuild
docker-compose up -d --build

# Stop
docker-compose down

# Stop + eliminar volumenes
docker-compose down -v
```

---

## Environment Variables

### Backend (.env)

```bash
# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=glit_platform
DB_USER=glit_user
DB_PASSWORD=your_password
DB_MAX_CONNECTIONS=20

# JWT
JWT_SECRET=your-super-secret-key-min-32-chars
JWT_EXPIRES_IN=7d
JWT_REFRESH_EXPIRES_IN=30d

# Server
PORT=3006
NODE_ENV=development

# CORS
CORS_ORIGIN=http://localhost:3005

# Redis (opcional)
REDIS_HOST=localhost
REDIS_PORT=6379
REDIS_PASSWORD=
```

### Frontend (.env)

```bash
# API
VITE_API_URL=http://localhost:3006/api
VITE_WS_URL=ws://localhost:3006

# App
VITE_APP_NAME=GLIT Platform
VITE_APP_ENV=development

# Features flags (opcional)
VITE_ENABLE_SOCIAL=true
VITE_ENABLE_ACHIEVEMENTS=true
VITE_ENABLE_ANALYTICS=false
```

---

## Troubleshooting Commands

```bash
# Backend no inicia - Ver logs
cd /path/to/backend
npm run dev 2>&1 | tee error.log

# Frontend error de compilacion - Limpiar cache
rm -rf node_modules package-lock.json
npm install

# Database connection refused - Verificar servicio
sudo systemctl status postgresql
sudo systemctl start postgresql

# Puerto ocupado - Encontrar proceso
lsof -i :3006          # Backend
lsof -i :3005          # Frontend
kill -9 <PID>          # Matar proceso

# Git conflicts - Ver estado
git status
git diff

# Tests fallan - Limpiar coverage
rm -rf coverage/
npm run test:coverage
```

---

## Comandos de Performance

### Backend

```bash
# Profile con Node.js
node --inspect dist/server.js

# Ver uso de memoria
node --max-old-space-size=4096 dist/server.js

# Analizar bundle size
npm run build
ls -lh dist/
```

### Frontend

```bash
# Analizar bundle size
npm run build
du -sh dist/
du -sh dist/assets/*

# Lighthouse audit
npx lighthouse http://localhost:3005 --view

# Webpack bundle analyzer (si usas webpack)
npm install -D webpack-bundle-analyzer
```

### Database

```sql
-- Query performance
EXPLAIN ANALYZE SELECT * FROM auth.users WHERE email = 'test@example.com';

-- Index usage
SELECT schemaname, tablename, indexname, idx_scan
FROM pg_stat_user_indexes
ORDER BY idx_scan;

-- Cache hit ratio (>99% es bueno)
SELECT
  sum(heap_blks_read) as heap_read,
  sum(heap_blks_hit) as heap_hit,
  sum(heap_blks_hit) / (sum(heap_blks_hit) + sum(heap_blks_read)) as ratio
FROM pg_statio_user_tables;
```

---

## Links Rapidos

- **Backend Local:** http://localhost:3006
- **Frontend Local:** http://localhost:3005
- **API Docs:** http://localhost:3006/api/docs (si implementado)
- **Health Check:** http://localhost:3006/api/health
- **pgAdmin:** http://localhost:5050 (si Docker)

---

**Tip:** Guarda este archivo en favoritos y usa `Ctrl+F` para buscar comandos rapidamente.
