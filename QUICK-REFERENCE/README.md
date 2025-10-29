# QUICK REFERENCE - GLIT Platform

**Documentacion rapida y accesible para desarrolladores**

Version 1.0 | Ultima actualizacion: 27 Oct 2025

---

## Que es esto?

Esta carpeta contiene **9 documentos de quick reference** diseñados para maxima densidad de informacion y minimo texto explicativo. Se dividen en dos categorías:

### Quick Start Guides (3 guías prácticas)
Guías step-by-step para empezar rápidamente:
- Levantar backend y hacer tu primer cambio en 30 min
- Levantar frontend y crear un componente en 30 min
- Implementar un feature fullstack end-to-end en 45 min

### Quick Reference Cards (6 cheatsheets)
Guías de consulta rápida para:
- Recordar comandos frecuentes
- Encontrar endpoints de API rapidamente
- Buscar tipos de TypeScript
- Ver componentes UI disponibles
- Resolver problemas comunes
- Onboarding de nuevos desarrolladores

**Formato:** Markdown con tablas, listas, codigo inline. Optimizado para `Ctrl+F`.

---

## Contenido

---

## QUICK START GUIDES

### 1. QUICKSTART-BACKEND.md

**Para:** Nuevos backend developers
**Tiempo estimado:** 30 minutos
**Objetivo:** Levantar backend y crear tu primer endpoint

**Contiene:**
- ✅ **Prerequisites:** Node.js, PostgreSQL, Git
- ✅ **Setup en 5 pasos:** Clone, DB setup, .env, run server, test API
- ✅ **Tu primer feature:** Crear endpoint de racha (streak) en 10 min
- ✅ **Comandos esenciales:** npm scripts, psql, testing
- ✅ **Estructura rápida:** Directorios y patrones del backend
- ✅ **Troubleshooting:** 3 problemas comunes

**Uso típico:**
```bash
# Primer día como backend dev
cat QUICKSTART-BACKEND.md

# Necesito crear un nuevo endpoint
grep -A 20 "Tu Primer Feature" QUICKSTART-BACKEND.md
```

**Keywords para buscar:** setup, backend, endpoint, service, controller, postgres

---

### 2. QUICKSTART-FRONTEND.md

**Para:** Nuevos frontend developers
**Tiempo estimado:** 30 minutos
**Objetivo:** Levantar frontend y crear tu primer componente

**Contiene:**
- ✅ **Prerequisites:** Node.js, Backend running
- ✅ **Setup en 5 pasos:** Clone, .env, run dev, abrir browser, test login
- ✅ **Tu primer feature:** Componente StreakBadge en 10 min
- ✅ **Comandos esenciales:** Vite scripts, testing, build
- ✅ **Estructura rápida:** Apps, features, shared components
- ✅ **Zustand Store Pattern:** Ejemplo completo de auth store
- ✅ **Tailwind CSS Theme:** Colores Detective theme
- ✅ **Troubleshooting:** CORS, hot reload, build errors

**Uso típico:**
```bash
# Primer día como frontend dev
cat QUICKSTART-FRONTEND.md

# Necesito crear un componente
grep -A 30 "Tu Primer Feature" QUICKSTART-FRONTEND.md

# Como usar Zustand?
grep -A 25 "Zustand Store Pattern" QUICKSTART-FRONTEND.md
```

**Keywords para buscar:** setup, frontend, component, zustand, react, vite, tailwind

---

### 3. QUICKSTART-FULLSTACK.md

**Para:** Developers fullstack o teams pequeños
**Tiempo estimado:** 45 minutos
**Objetivo:** Implementar feature completo end-to-end (favoritos)

**Contiene:**
- ✅ **Goal:** Sistema de favoritos a ejercicios
- ✅ **Database (5 min):** Migration SQL con RLS
- ✅ **Backend (15 min):** Repository, Service, Controller, Routes
- ✅ **Frontend (10 min):** API Client, Zustand Store, React Component
- ✅ **Testing (5 min):** Backend + Frontend tests
- ✅ **Validation Checklist:** 6 puntos de verificación
- ✅ **Manual E2E Test:** Paso a paso en browser
- ✅ **Arquitectura del Feature:** Diagrama de flujo completo
- ✅ **Next Feature Ideas:** 3 features similares para practicar

**Uso típico:**
```bash
# Necesito implementar un feature end-to-end
cat QUICKSTART-FULLSTACK.md

# Como crear una migration?
grep -A 25 "Database (5 min)" QUICKSTART-FULLSTACK.md

# Patron completo de repository-service-controller
grep -A 50 "Backend (15 min)" QUICKSTART-FULLSTACK.md
```

**Keywords para buscar:** fullstack, migration, repository, service, controller, zustand, component, e2e

---

## QUICK REFERENCE CARDS

### 4. COMANDOS-DESARROLLO.md

**Para:** Todos los desarrolladores
**Cuando usar:** Dia a dia, cada vez que necesites correr algo

**Contiene:**
- ✅ **Backend:** `npm run dev`, `build`, `test`, `lint`
- ✅ **Frontend:** `npm run dev`, `build`, `test`, scripts de Vite
- ✅ **Database:** psql comandos, queries utiles, setup inicial
- ✅ **Git workflow:** Branching, commits, PRs
- ✅ **Docker:** Build, run, compose
- ✅ **Environment variables:** Backend + Frontend .env
- ✅ **Performance commands:** Profiling, bundle analysis

**Uso tipico:**
```bash
# Olvidaste como iniciar el backend?
grep "npm run" COMANDOS-DESARROLLO.md

# Como crear una migracion?
grep -A 10 "Crear Nueva Migracion" COMANDOS-DESARROLLO.md

# Cual es el comando de psql para ver tablas?
grep "\\dt" COMANDOS-DESARROLLO.md
```

**Keywords para buscar:** npm, psql, git, docker, migration, seed, build, test

---

### 5. API-CHEATSHEET.md

**Para:** Backend devs, Frontend devs, QA testers
**Cuando usar:** Al integrar frontend-backend, testing API, debugging

**Contiene:**
- ✅ **Top 50 endpoints** mas usados con ejemplos
- ✅ **Auth (5):** register, login, refresh, logout, me
- ✅ **Gamification (10):** profile, stats, coins, achievements, leaderboard
- ✅ **Educational (15):** modules, exercises, attempts, progress, recommendations
- ✅ **Social (10):** friends, guilds, teams, feed
- ✅ **Teacher (10):** classrooms, assignments, reports
- ✅ **Admin (10):** users, analytics, content management
- ✅ **Request/Response examples:** 1-2 lineas por endpoint
- ✅ **Error codes:** Comunes con explicacion
- ✅ **Authentication:** JWT flow, refresh tokens
- ✅ **Rate limiting:** Limites por endpoint
- ✅ **Pagination:** Como paginar resultados
- ✅ **WebSocket events:** Cliente ↔ Servidor

**Uso tipico:**
```bash
# Como hacer login?
grep -A 15 "POST /auth/login" API-CHEATSHEET.md

# Endpoints de gamification?
grep "| POST\|GET\|PUT\|DELETE" API-CHEATSHEET.md | grep gamification

# Que error code es "unauthorized"?
grep -i "unauthorized" API-CHEATSHEET.md

# Como funciona pagination?
grep -A 20 "Pagination" API-CHEATSHEET.md
```

**Keywords para buscar:** POST, GET, JWT, endpoint, error code, rate limit, websocket

---

### 6. TYPES-CHEATSHEET.md

**Para:** Backend devs, Frontend devs
**Cuando usar:** Al escribir codigo TypeScript, al definir interfaces

**Contiene:**
- ✅ **User & Auth:** User, Profile, UserStats
- ✅ **Educational:** Module, Exercise, ExerciseContent, Attempt, Hint
- ✅ **Gamification:** Transaction, Achievement, UserAchievement
- ✅ **Social:** Friendship, Guild, GuildMember, Mission, UserMission
- ✅ **Teacher:** Classroom, Assignment, AssignmentSubmission
- ✅ **Notifications:** Notification types y prioridades
- ✅ **Progress:** ModuleProgress, ExerciseProgress
- ✅ **Admin:** AnalyticsSummary, UserActivity
- ✅ **Utility types:** ApiResponse, PaginatedResponse, DateRange
- ✅ **Constants:** RANK_METADATA, DIFFICULTY_MULTIPLIERS
- ✅ **Type guards:** Funciones helper para type checking
- ✅ **Import paths:** Donde importar cada tipo

**Uso tipico:**
```bash
# Como se define User?
grep -A 20 "interface User" TYPES-CHEATSHEET.md

# Que tipos de Exercise existen?
grep "type ExerciseType" TYPES-CHEATSHEET.md

# Como importar tipos en frontend?
grep "import type" TYPES-CHEATSHEET.md

# Que propiedades tiene Achievement?
grep -A 15 "interface Achievement" TYPES-CHEATSHEET.md
```

**Keywords para buscar:** interface, type, enum, User, Exercise, Achievement, import

---

### 7. COMPONENTES-CHEATSHEET.md

**Para:** Frontend devs, UI/UX designers
**Cuando usar:** Al construir UI, buscar componentes existentes

**Contiene:**
- ✅ **Base (12+):** DetectiveButton, DetectiveCard, InputDetective, ProgressBar, RankBadge, StatusBadge, Toast
- ✅ **Layout (7+):** GamifiedHeader, GamilitSidebar, DetectiveContainer, DetectiveFooter
- ✅ **Mechanics (10+):** BaseExercise, ExerciseHeader, FeedbackModal, TimerDisplay, HintPanel
- ✅ **Specialized (15+):** AchievementUnlock, LevelUpAnimation, LeaderboardTable, StatsCard, ModuleCard, FriendCard
- ✅ **Common (5+):** Modal, Dropdown, Tooltip
- ✅ **Props interfaces:** TypeScript props con descripcion
- ✅ **Ejemplos de uso:** Codigo real para cada componente
- ✅ **Hooks relacionados:** useToast, useModal, useConfetti, useTimer
- ✅ **Theme colors:** Paleta Detective theme
- ✅ **Best practices:** Como usar componentes correctamente

**Uso tipico:**
```bash
# Como usar DetectiveButton?
grep -A 20 "DetectiveButton" COMPONENTES-CHEATSHEET.md

# Que props tiene Modal?
grep -A 10 "interface ModalProps" COMPONENTES-CHEATSHEET.md

# Hay un componente para leaderboard?
grep -i "leaderboard" COMPONENTES-CHEATSHEET.md

# Que colores tiene el theme?
grep -A 20 "DETECTIVE_COLORS" COMPONENTES-CHEATSHEET.md
```

**Keywords para buscar:** component, props, interface, Detective, Modal, Button, example

---

### 8. TROUBLESHOOTING.md

**Para:** Todos los desarrolladores
**Cuando usar:** Cuando algo no funciona, debugging

**Contiene:**
- ✅ **Database issues (5):** Connection failed, tables missing, RLS blocking, pool exhausted, migration failed
- ✅ **Backend issues (6):** JWT expired, CORS error, WebSocket not connecting, rate limit, SQL injection, IDOR
- ✅ **Frontend issues (7):** Vite build failing, component not re-rendering, infinite loop, module not found, Zustand state, CSS not loading, API 404
- ✅ **Performance issues (2):** Slow API, bundle too large
- ✅ **20+ problemas comunes** con sintomas, causas, y soluciones
- ✅ **Comandos de debug:** Como investigar problemas
- ✅ **Emergency commands:** Reset completo (nuclear option)
- ✅ **Debug checklist:** Pasos sistematicos para debugging

**Uso tipico:**
```bash
# Database connection refused?
grep -A 10 "connection failed" TROUBLESHOOTING.md

# JWT token expired?
grep -A 20 "JWT token expired" TROUBLESHOOTING.md

# Component not re-rendering?
grep -A 15 "not re-rendering" TROUBLESHOOTING.md

# Vite build failing?
grep -A 20 "Vite build" TROUBLESHOOTING.md
```

**Keywords para buscar:** error, failed, not working, ECONNREFUSED, 401, 404, 500, slow, bug

---

### 9. ONBOARDING-CHECKLIST.md

**Para:** Nuevos desarrolladores, tech leads
**Cuando usar:** Primer dia, primera semana, primer mes

**Contiene:**
- ✅ **Pre-requisitos:** Software requerido, extensiones VSCode, herramientas
- ✅ **Day 1:** Environment setup completo (DB, backend, frontend)
- ✅ **Week 1:** Lectura de documentacion esencial, exploracion de codigo, primera tarea
- ✅ **Week 2-4:** Sprint participation, good first issues, code reviews
- ✅ **Month 1:** Primera feature completa end-to-end
- ✅ **Ongoing learning:** Best practices, resources, contacts
- ✅ **Self-assessment:** Checklist de progreso
- ✅ **Feedback:** Como mejorar el onboarding

**Uso tipico:**
```bash
# Como hacer setup inicial?
grep -A 50 "Day 1" ONBOARDING-CHECKLIST.md

# Que leer en la primera semana?
grep -A 30 "Week 1" ONBOARDING-CHECKLIST.md

# Buenas primeras tareas?
grep -A 20 "Good First Issues" ONBOARDING-CHECKLIST.md

# Contactos del equipo?
grep -A 10 "Team Contacts" ONBOARDING-CHECKLIST.md
```

**Keywords para buscar:** setup, install, first task, learning, checklist, week, day

---

## Como Usar Esta Documentacion

### Metodo 1: Busqueda Directa (Recomendado)

```bash
# Desde terminal
cd /path/to/workspace-gamilit/docs/QUICK-REFERENCE

# Buscar comando especifico
grep -r "npm run dev" .

# Buscar endpoint
grep -r "POST /api/auth" .

# Buscar tipo
grep -r "interface User" .

# Buscar error
grep -r "ECONNREFUSED" .
```

### Metodo 2: VSCode Quick Open

1. Presiona `Ctrl+P` (Windows/Linux) o `Cmd+P` (Mac)
2. Escribe nombre del archivo: `COMANDOS-DESARROLLO.md`
3. Presiona `Enter`
4. Usa `Ctrl+F` para buscar dentro del archivo

### Metodo 3: Editor Markdown

1. Abre archivo en VSCode
2. Presiona `Ctrl+Shift+V` para preview
3. Usa navegacion del outline (sidebar)
4. Click en links internos para navegar

### Metodo 4: CLI Tools

```bash
# fzf (fuzzy finder)
cd QUICK-REFERENCE/
cat * | fzf

# bat (cat con syntax highlighting)
bat COMANDOS-DESARROLLO.md

# ripgrep (busqueda rapida)
rg "npm run" .
```

---

## Cuando Usar Cada Documento

| Situacion | Documento | Seccion |
|-----------|-----------|---------|
| Primer dia backend | QUICKSTART-BACKEND.md | Setup completo |
| Primer dia frontend | QUICKSTART-FRONTEND.md | Setup completo |
| Feature end-to-end | QUICKSTART-FULLSTACK.md | Sistema favoritos |
| Olvidaste comando npm | COMANDOS-DESARROLLO.md | NPM Scripts |
| Como hacer login API? | API-CHEATSHEET.md | Auth endpoints |
| Que es el tipo User? | TYPES-CHEATSHEET.md | User & Authentication |
| Necesito un boton | COMPONENTES-CHEATSHEET.md | DetectiveButton |
| Database no conecta | TROUBLESHOOTING.md | Database Issues #1 |
| Soy nuevo developer | ONBOARDING-CHECKLIST.md | Day 1 |
| JWT token expiro | TROUBLESHOOTING.md | Backend Issues #6 |
| Como paginar resultados? | API-CHEATSHEET.md | Pagination |
| Que props tiene Modal? | COMPONENTES-CHEATSHEET.md | Modal |
| Como crear migracion? | COMANDOS-DESARROLLO.md | Migraciones |

---

## Tips de Productividad

### 1. Bookmark en Browser

Si lees estos archivos en GitHub:
- Agrega a favoritos
- Usa search (presiona `/` en GitHub)

### 2. Alias en Terminal

```bash
# Agregar a ~/.bashrc o ~/.zshrc
alias glit-cmd='cat ~/projects/glit/docs/QUICK-REFERENCE/COMANDOS-DESARROLLO.md'
alias glit-api='cat ~/projects/glit/docs/QUICK-REFERENCE/API-CHEATSHEET.md'
alias glit-help='cd ~/projects/glit/docs/QUICK-REFERENCE && ls -la'
```

### 3. VSCode Snippets

Crear snippets para imports comunes:

```json
// .vscode/typescript.json
{
  "Import User Type": {
    "prefix": "imp-user",
    "body": "import type { User } from '@/shared/types/user.types';"
  }
}
```

### 4. Cheat Sheet en Terminal

```bash
# Instalar cheat (https://github.com/cheat/cheat)
brew install cheat

# Copiar archivos
cp COMANDOS-DESARROLLO.md ~/.config/cheat/cheatsheets/personal/glit-cmd
cp API-CHEATSHEET.md ~/.config/cheat/cheatsheets/personal/glit-api

# Usar
cheat glit-cmd
cheat glit-api
```

---

## Mantenimiento

### Cuando Actualizar

Estos documentos deben actualizarse cuando:

- ✅ Se agrega un nuevo comando npm script
- ✅ Se crea un nuevo endpoint de API
- ✅ Se define un nuevo tipo TypeScript importante
- ✅ Se crea un componente UI reutilizable
- ✅ Se encuentra un problema comun nuevo
- ✅ Se mejora el proceso de onboarding

### Como Actualizar

1. Hacer cambios en archivo correspondiente
2. Mantener formato consistente (tablas, listas, codigo)
3. Agregar ejemplos si es relevante
4. Actualizar fecha en header
5. Commit con mensaje: `docs: update QUICK-REFERENCE/[archivo]`

### Responsables

- **COMANDOS-DESARROLLO.md:** DevOps Lead
- **API-CHEATSHEET.md:** Backend Lead
- **TYPES-CHEATSHEET.md:** Backend Lead + Frontend Lead
- **COMPONENTES-CHEATSHEET.md:** Frontend Lead
- **TROUBLESHOOTING.md:** Tech Lead (todos contribuyen)
- **ONBOARDING-CHECKLIST.md:** Tech Lead + HR

---

## Feedback

**Estos documentos son para TI.** Si:
- Falta informacion importante
- Algo es confuso
- Hay errores
- Tienes sugerencias

**Por favor reporta:**
- Slack: #glit-docs
- GitHub Issue: Label `documentation`
- Direct message: @tech-lead

---

## Documentacion Completa

Para informacion mas detallada, consulta:

- **Vision general:** `/workspace-gamilit/docs/README.md`
- **Requerimientos:** `/workspace-gamilit/docs/01-requerimientos/`
- **Especificaciones:** `/workspace-gamilit/docs/02-especificaciones-tecnicas/`
- **Desarrollo:** `/workspace-gamilit/docs/03-desarrollo/`
- **Planificacion:** `/workspace-gamilit/docs/04-planificacion/`

Esta carpeta (QUICK-REFERENCE) es un **subconjunto** de la documentacion completa, optimizado para consulta rapida.

---

## Archivos en esta Carpeta

```
QUICK-REFERENCE/
├── README.md                      # Este archivo (indice)
│
├── QUICK START GUIDES (3 archivos, ~41 KB)
├── QUICKSTART-BACKEND.md          # 8.9 KB - Backend en 30 min
├── QUICKSTART-FRONTEND.md         # 13 KB - Frontend en 30 min
├── QUICKSTART-FULLSTACK.md        # 19 KB - Feature end-to-end en 45 min
│
└── QUICK REFERENCE CARDS (6 archivos, ~64 KB)
    ├── COMANDOS-DESARROLLO.md     # 11 KB - Comandos frecuentes
    ├── API-CHEATSHEET.md          # 13 KB - Top 50 endpoints
    ├── TYPES-CHEATSHEET.md        # 17 KB - TypeScript types
    ├── COMPONENTES-CHEATSHEET.md  # 18 KB - UI components
    ├── TROUBLESHOOTING.md         # 22 KB - Problemas comunes
    └── ONBOARDING-CHECKLIST.md    # 17 KB - Guia para nuevos devs
```

**Total:** 10 archivos, ~118 KB total
- **Quick Start Guides:** 3 archivos, ~41 KB (guías prácticas step-by-step)
- **Quick Reference Cards:** 6 archivos, ~64 KB (cheatsheets de consulta)
- **README:** 1 archivo, ~13 KB (este índice)

---

## Licencia y Uso

Esta documentacion es parte del proyecto GLIT Platform.

- **Uso interno:** Libre
- **Modificacion:** Libre (con PR)
- **Compartir externamente:** Requiere aprobacion

---

**Happy Coding! 🚀**

Si tienes dudas, pregunta en Slack #glit-dev

---

**Version:** 1.0
**Creado:** 27 Oct 2025
**Mantenedor:** Tech Lead Team
**Contacto:** tech-lead@glit-platform.com
