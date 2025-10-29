# Quick Start: Backend GAMILIT

⏱️ **Tiempo estimado:** 30 minutos

## Prerequisites (2 minutos)

- Node.js 20+
- PostgreSQL 16+
- Git

Verificar versiones:
```bash
node --version   # >= v20.0.0
psql --version   # >= 16.0
git --version    # >= 2.30
```

---

## Setup en 5 Pasos (15 minutos)

### 1. Clone y Install (3 min)

```bash
# Clone repositorio (ajustar ruta)
git clone git@github.com:org/glit-backend.git ~/projects/glit-backend
cd ~/projects/glit-backend

# Instalar dependencias
npm install
```

**Dependencias clave:**
- Express 4.18.2
- PostgreSQL (pg 8.11.3)
- Socket.IO 4.8.1
- JWT + Bcrypt

### 2. Database Setup (5 min)

```bash
# Crear usuario de DB
psql -U postgres <<EOF
CREATE USER glit_user WITH PASSWORD 'development_password_123';
ALTER USER glit_user CREATEDB;
EOF

# Crear base de datos
psql -U postgres -c "CREATE DATABASE glit_platform OWNER glit_user;"

# Ejecutar DDL (estructura)
cd database
chmod +x 02_execute_ddl.sh
./02_execute_ddl.sh

# O manualmente:
psql -U glit_user -d glit_platform -f 01_ddl/01_schemas.sql
psql -U glit_user -d glit_platform -f 01_ddl/02_enums.sql
psql -U glit_user -d glit_platform -f 01_ddl/03_tables.sql
psql -U glit_user -d glit_platform -f 01_ddl/04_indexes.sql

# Seed datos de prueba
psql -U glit_user -d glit_platform -f seeds/04_test_users.sql

# Verificar (debe mostrar 44 tablas)
psql -U glit_user -d glit_platform -c "\dt *.*"
```

### 3. Environment Variables (2 min)

```bash
cd ~/projects/glit-backend
cp .env.example .env
```

Editar `.env`:
```bash
# Database
DB_HOST=localhost
DB_PORT=5432
DB_NAME=glit_platform
DB_USER=glit_user
DB_PASSWORD=development_password_123
DB_MAX_CONNECTIONS=20

# JWT (generar secreto seguro)
JWT_SECRET=tu-secreto-super-seguro-minimo-32-caracteres-aqui
JWT_EXPIRES_IN=7d
JWT_REFRESH_EXPIRES_IN=30d

# Server
PORT=3006
NODE_ENV=development

# CORS
CORS_ORIGIN=http://localhost:3005
```

**Generar JWT_SECRET:**
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
# Copiar output a JWT_SECRET en .env
```

### 4. Run Development Server (2 min)

```bash
npm run dev
```

Deberías ver:
```
[INFO] Server running on http://localhost:3006
[INFO] Database connected successfully
[INFO] WebSocket server initialized
```

### 5. Test the API (3 min)

**Health Check:**
```bash
curl http://localhost:3006/api/health
# Response: {"success":true,"data":{"status":"healthy","database":"connected"}}
```

**Register User:**
```bash
curl -X POST http://localhost:3006/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "dev@test.com",
    "password": "Test123!",
    "full_name": "Dev Test",
    "role": "student"
  }'
# Response: {"success":true,"data":{"user":{...},"token":"..."}}
```

**Login:**
```bash
curl -X POST http://localhost:3006/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "dev@test.com",
    "password": "Test123!"
  }'
# Guardar el token de la respuesta
```

**Get User Stats:**
```bash
curl http://localhost:3006/api/gamification/stats \
  -H "Authorization: Bearer TU_TOKEN_AQUI"
# Response: {"success":true,"data":{"xp":0,"ml_coins":0,"rank":"nacom",...}}
```

---

## Tu Primer Feature (10 minutos)

**Objetivo:** Agregar endpoint para obtener racha (streak) del usuario

### Paso 1: Crear Service (3 min)

Editar `src/modules/gamification/gamification.service.ts`:

```typescript
// Agregar al final de la clase GamificationService

async getUserStreak(userId: string): Promise<{ currentStreak: number; longestStreak: number }> {
  const query = `
    SELECT
      current_streak,
      longest_streak
    FROM gamification_system.user_stats
    WHERE user_id = $1
  `;

  const result = await pool.query(query, [userId]);

  if (result.rows.length === 0) {
    return { currentStreak: 0, longestStreak: 0 };
  }

  return {
    currentStreak: result.rows[0].current_streak || 0,
    longestStreak: result.rows[0].longest_streak || 0,
  };
}
```

### Paso 2: Crear Controller (3 min)

Editar `src/modules/gamification/gamification.controller.ts`:

```typescript
// Agregar al final de la clase GamificationController

async getStreak(req: AuthRequest, res: Response, next: NextFunction) {
  try {
    const userId = req.user!.id;
    const streak = await this.gamificationService.getUserStreak(userId);

    res.json({
      success: true,
      data: streak,
    });
  } catch (error) {
    next(error);
  }
}
```

### Paso 3: Agregar Ruta (2 min)

Editar `src/modules/gamification/gamification.routes.ts`:

```typescript
// Agregar nueva ruta
router.get('/streak', authenticate, gamificationController.getStreak.bind(gamificationController));
```

### Paso 4: Test (2 min)

**Reiniciar servidor:**
```bash
# Ctrl+C para detener
npm run dev
```

**Test con curl:**
```bash
curl http://localhost:3006/api/gamification/streak \
  -H "Authorization: Bearer TU_TOKEN_AQUI"
# Response: {"success":true,"data":{"currentStreak":0,"longestStreak":0}}
```

**Congratulations!** Has creado tu primer endpoint.

---

## Comandos Esenciales

```bash
# Development
npm run dev              # Hot-reload con nodemon (puerto 3006)

# Testing
npm test                 # Run Jest tests
npm run test:watch       # Watch mode
npm run test:coverage    # Coverage report

# Code Quality
npm run lint             # ESLint
npm run format           # Prettier

# Build
npm run build            # Compile TypeScript -> dist/
npm start                # Production (requiere build)

# Database
psql -U glit_user -d glit_platform              # Connect to DB
psql -U glit_user -d glit_platform -f script.sql   # Run SQL script
```

---

## Estructura Rápida

```
src/
├── server.ts                   # Entry point
├── app.ts                      # Express config
├── config/                     # Configuration
│   ├── env.ts                  # Environment variables
│   └── jwt.ts                  # JWT config
├── database/                   # Database
│   └── pool.ts                 # PostgreSQL pool
├── middleware/                 # 8 middlewares
│   ├── auth.middleware.ts      # JWT authentication
│   ├── error.middleware.ts     # Error handling
│   ├── rls.middleware.ts       # Row-level security
│   └── validation.middleware.ts # Input validation
├── modules/                    # 11 functional modules
│   ├── auth/                   # Authentication (13 endpoints)
│   ├── gamification/           # Gamification (25+ endpoints)
│   ├── educational/            # Educational content (40+ endpoints)
│   ├── teacher/                # Teacher tools (35+ endpoints)
│   ├── social/                 # Social features (25+ endpoints)
│   ├── notifications/          # Notifications (10 endpoints)
│   ├── admin/                  # Admin panel (30+ endpoints)
│   ├── progress/               # Progress tracking (8 endpoints)
│   └── health/                 # Health checks (2 endpoints)
├── shared/                     # Shared utilities
│   ├── types/                  # TypeScript types
│   └── utils/
│       └── logger.ts           # Winston logger
└── websocket/                  # Socket.IO
    ├── socket.server.ts
    └── socket.auth.ts
```

**Patrón por módulo:**
```
module/
├── module.types.ts         # Interfaces
├── module.validation.ts    # Joi/Zod validators
├── module.routes.ts        # Express routes
├── module.controller.ts    # Controllers
├── module.service.ts       # Business logic
├── module.repository.ts    # Database access
└── index.ts               # Public exports
```

---

## Next Steps

1. **Explorar módulos:** Lee [ESTRUCTURA-Y-MODULOS.md](/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md)
2. **Revisar API completa:** [API-ENDPOINTS.md](/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/backend/API-ENDPOINTS.md)
3. **Testing:** [TESTING-GUIDE.md](/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/TESTING-GUIDE.md)
4. **WebSocket:** [WEBSOCKET-REALTIME.md](/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/backend/WEBSOCKET-REALTIME.md)

---

## Troubleshooting

### Puerto 3006 ocupado

```bash
# Encontrar proceso
lsof -i :3006

# Matar proceso
kill -9 <PID>
```

### Database connection refused

```bash
# Verificar PostgreSQL está corriendo
sudo systemctl status postgresql

# Iniciar PostgreSQL
sudo systemctl start postgresql

# Verificar usuario y DB existen
psql -U postgres -l | grep glit_platform
psql -U postgres -c "\du" | grep glit_user
```

### Tests fallan

```bash
# Limpiar y reinstalar
rm -rf node_modules package-lock.json
npm install

# Verificar TypeScript compila
npm run build

# Correr tests con verbose
npm test -- --verbose
```

---

**Version:** 1.0
**Last updated:** 27 Oct 2025
**Next:** [QUICKSTART-FRONTEND.md](/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/QUICKSTART-FRONTEND.md)
