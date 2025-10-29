# Onboarding Checklist - GLIT Platform

**Quick Reference** | **Version 1.0** | **Para Nuevos Desarrolladores**

---

## Pre-requisitos (Antes de empezar)

### Software Requerido

- [ ] **Node.js 20+** - `node --version` debe ser >=20.0.0
- [ ] **npm 10+** - `npm --version` debe ser >=10.0.0
- [ ] **PostgreSQL 16+** - `psql --version` debe ser >=16.0
- [ ] **Git 2.30+** - `git --version` debe ser >=2.30
- [ ] **VSCode** (recomendado) o tu editor preferido
- [ ] **psql CLI** - Cliente de PostgreSQL

### Extensiones VSCode Recomendadas

- [ ] ESLint
- [ ] Prettier
- [ ] TypeScript and JavaScript Language Features
- [ ] Tailwind CSS IntelliSense
- [ ] PostgreSQL (por Chris Kolkman)
- [ ] GitLens
- [ ] Error Lens
- [ ] Auto Rename Tag
- [ ] Path Intellisense

### Herramientas Opcionales pero Utiles

- [ ] **Postman** o **Insomnia** - Testing de API
- [ ] **pgAdmin 4** - GUI para PostgreSQL
- [ ] **GitHub CLI** (`gh`) - PRs desde terminal
- [ ] **Docker** - Para deployments locales
- [ ] **Redis** - Para caching (opcional en desarrollo)

---

## Day 1: Environment Setup

### 1. Acceso a Repositorios

- [ ] Solicitar acceso a GitHub organization
- [ ] Configurar SSH keys en GitHub
- [ ] Clonar repositorios:

```bash
# Backend
git clone git@github.com:org/glit-backend.git ~/projects/glit-backend
cd ~/projects/glit-backend

# Frontend
git clone git@github.com:org/glit-frontend.git ~/projects/glit-frontend
cd ~/projects/glit-frontend

# Database (opcional si separado)
git clone git@github.com:org/glit-database.git ~/projects/glit-database
```

### 2. Database Setup

- [ ] Instalar PostgreSQL 16+ si no esta instalado
- [ ] Iniciar servicio PostgreSQL
- [ ] Crear usuario de database:

```bash
psql -U postgres <<EOF
CREATE USER glit_user WITH PASSWORD 'development_password_123';
ALTER USER glit_user CREATEDB;
EOF
```

- [ ] Crear base de datos:

```bash
psql -U postgres -c "CREATE DATABASE glit_platform OWNER glit_user;"
```

- [ ] Ejecutar DDL (estructura):

```bash
cd ~/projects/glit-backend/database
chmod +x 02_execute_ddl.sh
./02_execute_ddl.sh
```

- [ ] Verificar tablas creadas:

```bash
psql -U glit_user -d glit_platform -c "\dt *.*"
# Debe mostrar 44 tablas en 9 schemas
```

- [ ] Ejecutar seeds (datos de prueba):

```bash
cd ~/projects/glit-backend/database/seeds
psql -U glit_user -d glit_platform -f 01_achievements_seed.sql
psql -U glit_user -d glit_platform -f 02_modules_seed.sql
psql -U glit_user -d glit_platform -f 03_exercises_seed.sql
psql -U glit_user -d glit_platform -f 04_test_users.sql
```

### 3. Backend Setup

- [ ] Navegar a directorio backend:

```bash
cd ~/projects/glit-backend
```

- [ ] Instalar dependencias:

```bash
npm install
```

- [ ] Copiar y configurar .env:

```bash
cp .env.example .env
```

- [ ] Editar .env con tus valores:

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

- [ ] Generar JWT_SECRET seguro:

```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
# Copiar output a JWT_SECRET
```

- [ ] Iniciar servidor de desarrollo:

```bash
npm run dev
```

- [ ] Verificar que servidor esta corriendo:

```bash
curl http://localhost:3006/api/health
# Debe retornar: {"status":"ok","database":"connected"}
```

### 4. Frontend Setup

- [ ] Abrir nueva terminal, navegar a frontend:

```bash
cd ~/projects/glit-frontend
```

- [ ] Instalar dependencias:

```bash
npm install
```

- [ ] Copiar y configurar .env:

```bash
cp .env.example .env
```

- [ ] Editar .env:

```bash
# API
VITE_API_URL=http://localhost:3006/api
VITE_WS_URL=ws://localhost:3006

# App
VITE_APP_NAME=GLIT Platform
VITE_APP_ENV=development
```

- [ ] Iniciar servidor de desarrollo:

```bash
npm run dev
```

- [ ] Abrir browser en `http://localhost:3005`
- [ ] Verificar que la app carga correctamente

### 5. Test Login

- [ ] Registrar nuevo usuario o usar usuario de seed:

```
Email: student@test.com
Password: Test123!
```

- [ ] Verificar login exitoso
- [ ] Verificar dashboard se carga
- [ ] Verificar que puedes navegar entre paginas

---

## Week 1: Reading & Understanding

### Documentacion Esencial (Leer en orden)

#### Dia 1-2: Vision General

- [ ] Leer `README.md` del proyecto
- [ ] Leer `workspace-gamilit/docs/README.md` (Documentacion consolidada)
- [ ] Leer `01-requerimientos/proyecto/VISION-GENERAL.md`
  - Entender objetivos del proyecto
  - Conocer los 5 modulos educativos
  - Comprender sistema de gamificacion Maya
- [ ] Leer `01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md`
  - Rangos Maya (nacom → mercenario)
  - ML Coins economy
  - Achievements system

**Quiz rapido (auto-evaluacion):**
- Cuales son los 5 rangos Maya en orden?
- Cuanto XP se necesita para alcanzar Guerrero?
- Cuantos modulos educativos hay y cuales son?

#### Dia 3: Arquitectura

- [ ] Leer `02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md`
  - Stack tecnologico
  - Patrones de arquitectura
  - Flujo de datos
- [ ] Leer `02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md`
  - 11 modulos funcionales
  - 470+ endpoints
  - Estructura de carpetas
- [ ] Leer `02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md`
  - Feature-sliced design
  - 33 mecanicas educativas
  - Componentes principales

**Quiz rapido:**
- Cuantos modulos tiene el backend?
- Que patron de arquitectura usa el frontend?
- Cual es el flujo de autenticacion?

#### Dia 4-5: Base de Datos

- [ ] Leer `03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md`
  - 9 schemas
  - 44 tablas
  - ERD completo
- [ ] Leer `03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md`
  - 24 ENUMs custom
  - Tipos importantes
- [ ] Explorar base de datos en psql:

```bash
psql -U glit_user -d glit_platform

# Ver schemas
\dn

# Ver tablas de cada schema
\dt auth.*
\dt educational_content.*
\dt gamification_system.*
\dt social_features.*

# Ver estructura de tablas importantes
\d+ auth.users
\d+ educational_content.exercises
\d+ gamification_system.user_stats
```

**Ejercicio practico:**
```sql
-- Encuentra tu usuario de prueba
SELECT * FROM auth.users WHERE email = 'student@test.com';

-- Ve tus stats de gamificacion
SELECT * FROM gamification_system.user_stats WHERE user_id = '<tu-user-id>';

-- Ve modulos disponibles
SELECT * FROM educational_content.modules ORDER BY module_number;
```

---

### Explorar el Codigo

#### Backend

- [ ] Explorar estructura de carpetas en `src/`
- [ ] Ver un modulo completo de ejemplo: `src/modules/auth/`
  - Controller: `auth.controller.ts`
  - Service: `auth.service.ts`
  - Routes: `auth.routes.ts`
  - Types: `auth.types.ts`
- [ ] Entender middleware chain:
  - `src/middleware/authenticate.ts` - Verifica JWT
  - `src/middleware/authorize.ts` - Verifica permisos
  - `src/middleware/validate.ts` - Valida input
  - `src/middleware/rls.ts` - Row-level security

**Ejercicio:** Traza el flujo de un request:
```
POST /api/auth/login
  ↓
app.ts: CORS, helmet, body-parser
  ↓
auth.routes.ts: POST /login
  ↓
validate.middleware: validateLoginDto
  ↓
auth.controller.ts: login()
  ↓
auth.service.ts: authenticateUser()
  ↓
database query + JWT generation
  ↓
response con token
```

#### Frontend

- [ ] Explorar estructura en `src/`
- [ ] Ver estructura de features: `src/features/auth/`
  - Components: `LoginForm.tsx`
  - Hooks: `useAuth.ts`
  - Services: `authService.ts`
  - Types: `auth.types.ts`
- [ ] Entender Zustand stores:
  - `src/stores/authStore.ts` - Usuario, token, login/logout
  - `src/stores/gamificationStore.ts` - XP, coins, achievements
  - `src/stores/educationStore.ts` - Modulos, ejercicios
- [ ] Ver componentes compartidos:
  - `src/shared/components/base/` - UI primitives
  - `src/shared/components/layout/` - Layout components
  - `src/shared/components/mechanics/` - Exercise components

**Ejercicio:** Traza el flujo de login:
```
User clicks "Iniciar Sesion"
  ↓
LoginForm.tsx: handleSubmit()
  ↓
authService.ts: login(email, password)
  ↓
axios POST /api/auth/login
  ↓
authStore.ts: setUser() + setToken()
  ↓
Navigate to /dashboard
  ↓
DashboardPage.tsx renders con datos del usuario
```

---

### Tu Primera Tarea (Onboarding Task)

#### Tarea Sugerida: Agregar campo "displayName" a perfil

**Objetivo:** Familiarizarse con full-stack flow

**Pasos:**

1. **Database Migration**
   - [ ] Crear archivo `migrations/20251027_add_display_name.sql`
   - [ ] Agregar columna `display_name` a `auth.users`
   - [ ] Ejecutar migracion

2. **Backend**
   - [ ] Actualizar tipo `User` en `src/modules/auth/auth.types.ts`
   - [ ] Modificar `getUserProfile()` para incluir `displayName`
   - [ ] Actualizar tests

3. **Frontend**
   - [ ] Actualizar tipo `User` en `src/shared/types/user.types.ts`
   - [ ] Modificar `ProfilePage` para mostrar display name
   - [ ] Agregar input en `EditProfileForm` para cambiar display name

4. **Testing**
   - [ ] Test backend: GET /api/auth/me incluye displayName
   - [ ] Test frontend: Display name se muestra en header
   - [ ] Test update: Cambiar display name funciona

5. **PR**
   - [ ] Crear branch: `feature/add-display-name`
   - [ ] Commit con conventional commits
   - [ ] Crear PR con template completo
   - [ ] Pedir code review

**Tiempo estimado:** 2-4 horas

**Recursos:**
- Referencia: Como se implemento `avatarUrl` (similar)
- Documentacion: `API-ENDPOINTS.md` para ver estructura de responses
- Ayuda: Preguntar en Slack #glit-dev si bloqueado >30min

---

## Week 2-4: First Real Tasks

### Sprint Participation

- [ ] Unirte a daily standups (9:00 AM)
- [ ] Participar en sprint planning
- [ ] Tomar tareas del sprint backlog

### Good First Issues (Tomar 1-2)

#### Backend Issues (Junior-friendly)

- [ ] **Issue #123:** Agregar endpoint GET `/api/users/:id/stats/summary`
  - Combinar datos de `user_stats` y `module_progress`
  - Retornar resumen de progreso total
  - Complejidad: Media | Tiempo: 4-6h

- [ ] **Issue #145:** Implementar rate limiting en auth endpoints
  - Usar `express-rate-limit`
  - 5 requests / 15 min para register/login
  - Complejidad: Baja | Tiempo: 2-3h

- [ ] **Issue #167:** Agregar tests para `gamification.service.ts`
  - Test `earnXP()` function
  - Test `earnCoins()` function
  - Test rank calculation
  - Complejidad: Media | Tiempo: 4-6h

#### Frontend Issues (Junior-friendly)

- [ ] **Issue #234:** Crear componente `StreakDisplay`
  - Mostrar racha de dias consecutivos
  - Fire emoji animation
  - Props: `currentStreak`, `longestStreak`
  - Complejidad: Baja | Tiempo: 2-3h

- [ ] **Issue #256:** Mejorar responsive design en `DashboardPage`
  - Mobile: 1 columna
  - Tablet: 2 columnas
  - Desktop: 3 columnas
  - Complejidad: Media | Tiempo: 3-4h

- [ ] **Issue #278:** Agregar loading skeletons
  - Reemplazar spinners con skeletons
  - Usar framer-motion
  - Complejidad: Baja | Tiempo: 2-3h

### Code Review Practice

- [ ] Hacer code review de 3+ PRs de otros devs
- [ ] Aprender convenciones del equipo
- [ ] Familiarizarse con style guide

### Testing

- [ ] Escribir tests para tu codigo
- [ ] Alcanzar 60%+ coverage en nuevos features
- [ ] Correr tests antes de cada PR

---

## Month 1: First Feature Complete

### Milestone: Ship una feature end-to-end

Objetivo: Implementar una feature completa desde DB hasta UI

#### Feature Sugerida: "Daily Missions System"

**Scope:**
- Backend: CRUD de daily missions
- Frontend: UI para ver y completar missions
- Gamification: XP + Coins rewards
- Testing: Unit + integration tests

**Tareas:**

**Week 1: Backend**
- [ ] Crear tabla `gamification_system.daily_missions`
- [ ] Crear modulo `src/modules/missions/`
- [ ] Implementar endpoints:
  - GET `/api/missions/daily` - Lista missions del dia
  - POST `/api/missions/:id/complete` - Completar mission
  - GET `/api/missions/history` - Historial
- [ ] Tests: 80%+ coverage

**Week 2: Frontend**
- [ ] Crear feature `src/features/missions/`
- [ ] Componentes:
  - `DailyMissionsPanel` - Lista de missions
  - `MissionCard` - Card individual
  - `MissionProgress` - Barra de progreso
- [ ] Integrar con Zustand store
- [ ] Responsive design

**Week 3: Integration + Polish**
- [ ] Conectar backend ↔ frontend
- [ ] Agregar WebSocket para updates en tiempo real
- [ ] Animations con framer-motion
- [ ] Error handling completo
- [ ] Loading states

**Week 4: Testing + Deploy**
- [ ] E2E tests con Vitest
- [ ] QA testing manual
- [ ] Fix bugs encontrados
- [ ] Deploy a staging
- [ ] Demo al equipo

**Deliverables:**
- [ ] PR merged a `develop`
- [ ] Documentacion actualizada
- [ ] Tests passing
- [ ] Feature en staging funcionando

---

## Ongoing Learning

### Documentacion de Referencia (Bookmark)

- [ ] `QUICK-REFERENCE/COMANDOS-DESARROLLO.md` - Comandos frecuentes
- [ ] `QUICK-REFERENCE/API-CHEATSHEET.md` - 50 endpoints top
- [ ] `QUICK-REFERENCE/TYPES-CHEATSHEET.md` - TypeScript types
- [ ] `QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md` - UI components
- [ ] `QUICK-REFERENCE/TROUBLESHOOTING.md` - Problemas comunes

### Best Practices

#### Git Workflow

- [ ] Siempre crear branch desde `develop`
- [ ] Naming: `feature/`, `bugfix/`, `hotfix/`
- [ ] Commits: Conventional Commits (`feat:`, `fix:`, `docs:`)
- [ ] Pull antes de push
- [ ] Squash commits pequeños antes de merge
- [ ] No pushear a `main` directamente

#### Code Quality

- [ ] Lint antes de commit: `npm run lint`
- [ ] Format con Prettier: `npm run format`
- [ ] Type-check: `npm run type-check`
- [ ] Tests pass: `npm test`
- [ ] No warnings en build
- [ ] No `console.log()` en codigo final (usar logger)

#### Security

- [ ] Nunca commitear secrets (.env, keys)
- [ ] Siempre usar parametrized queries
- [ ] Validar input de usuario
- [ ] Verificar authorization en endpoints
- [ ] Hash passwords con bcrypt
- [ ] Usar HTTPS en production

#### Communication

- [ ] Daily standup: Que hice, que hare, blockers
- [ ] Actualizar Jira/Linear tickets
- [ ] Si bloqueado >2h, pedir ayuda
- [ ] Documentar decisiones importantes
- [ ] Code review dentro de 24h

---

## Resources & Contacts

### Slack Channels

- `#glit-dev` - General development
- `#glit-backend` - Backend questions
- `#glit-frontend` - Frontend questions
- `#glit-database` - Database questions
- `#glit-devops` - Deployment, CI/CD
- `#glit-bugs` - Bug reports

### Team Contacts

- **Tech Lead:** [Nombre] - @techlead en Slack
- **Backend Lead:** [Nombre] - @backend-lead
- **Frontend Lead:** [Nombre] - @frontend-lead
- **QA Lead:** [Nombre] - @qa-lead
- **Product Manager:** [Nombre] - @pm

### External Resources

- **Stack Overflow:** Tag `glit-platform` para preguntas internas
- **Confluence:** Documentacion de procesos
- **Figma:** Disenos UI/UX
- **Linear/Jira:** Task tracking
- **GitHub:** Code, PRs, Issues

### Learning Resources

#### Backend

- [Node.js Best Practices](https://github.com/goldbergyoni/nodebestpractices)
- [TypeScript Deep Dive](https://basarat.gitbook.io/typescript/)
- [PostgreSQL Tutorial](https://www.postgresqltutorial.com/)

#### Frontend

- [React Docs (Beta)](https://react.dev/)
- [Zustand Docs](https://github.com/pmndrs/zustand)
- [Tailwind CSS Docs](https://tailwindcss.com/docs)

#### General

- [Conventional Commits](https://www.conventionalcommits.org/)
- [Semantic Versioning](https://semver.org/)
- [12 Factor App](https://12factor.net/)

---

## Self-Assessment Checklist

### After Day 1
- [ ] Puedo correr backend + frontend localmente
- [ ] Puedo crear un usuario y hacer login
- [ ] Entiendo la estructura basica del proyecto

### After Week 1
- [ ] Puedo explicar la arquitectura general
- [ ] Se donde encontrar informacion en la documentacion
- [ ] Complete mi primera tarea onboarding

### After Week 2
- [ ] Hice mi primer PR y fue merged
- [ ] Participe en code reviews
- [ ] Entiendo el flujo de trabajo del equipo

### After Month 1
- [ ] Envie una feature completa a staging
- [ ] Puedo trabajar independientemente en tareas
- [ ] Colaboro efectivamente con el equipo
- [ ] Entiendo los objetivos del producto

---

## Feedback & Improvements

**Para el onboarding process:**
- [ ] Que fue mas dificil?
- [ ] Que documentacion falto?
- [ ] Que podria mejorarse?
- [ ] Sugerencias para futuros onboardings?

**Enviar feedback a:** [tech-lead@email.com] o en Slack #glit-feedback

---

## Congratulations!

Si completaste este checklist, estas listo para contribuir al proyecto GLIT!

**Next steps:**
- Tomar ownership de un area (ej: "Auth system", "Gamification", "Module 3")
- Mentorear nuevos devs que lleguen
- Proponer mejoras arquitectonicas
- Contribuir a documentacion

**Welcome to the team! 🎉**

---

**Version:** 1.0
**Last updated:** 27 Oct 2025
**Maintainer:** Tech Lead Team
