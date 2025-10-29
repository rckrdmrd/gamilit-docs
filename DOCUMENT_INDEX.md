# Índice de Documentos - GAMILIT Platform

**Versión:** 1.0
**Última actualización:** 27 de Octubre, 2025
**Total de documentos:** 56 documentos principales
**Tamaño total:** ~1.6 MB (~152,727 palabras)

---

## Tabla de Contenidos

- [Documentos Raíz](#documentos-raíz) (7 docs)
- [01 - Requerimientos](#01---requerimientos) (4 docs)
- [02 - Especificaciones Técnicas](#02---especificaciones-técnicas) (10 docs)
- [03 - Desarrollo](#03---desarrollo) (19 docs)
  - [Backend](#backend-6-docs)
  - [Frontend](#frontend-6-docs)
  - [Base de Datos](#base-de-datos-10-docs)
- [04 - Planificación](#04---planificación) (7 docs)
- [QUICK-REFERENCE](#quick-reference) (11 docs)
- [Histórico](#histórico-legacy)
- [Índice Alfabético](#índice-alfabético)
- [Índice por Palabras Clave](#índice-por-palabras-clave)

---

## Documentos Raíz

### README.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/README.md`
**Tamaño:** ~35 KB
**Tiempo de lectura:** 25 min
**Descripción:** Índice maestro consolidado de toda la documentación. Punto de entrada principal.
**Contiene:**
- Resumen ejecutivo del proyecto
- Guía rápida de navegación (29 escenarios)
- Estructura completa de la documentación
- Guías de uso por rol (7 roles)
- Rutas de aprendizaje (4 rutas progresivas)
- Métricas del proyecto
- Estado actual y roadmap
- Cómo contribuir

**Audiencia:** Todos
**Prioridad:** P0 - Lectura obligatoria

---

### NAVIGATION.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/NAVIGATION.md`
**Tamaño:** ~28 KB
**Tiempo de lectura:** 20 min
**Descripción:** Guía de navegación interactiva por rol y necesidad.
**Contiene:**
- Rutas de lectura por rol (8 roles)
- Navegación por necesidad (10+ casos de uso)
- Árbol completo de documentación
- Flujos de lectura recomendados
- Búsqueda rápida

**Audiencia:** Todos, especialmente nuevos desarrolladores
**Prioridad:** P0 - Complemento del README

---

### DOCUMENT_INDEX.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/DOCUMENT_INDEX.md`
**Tamaño:** ~25 KB
**Tiempo de lectura:** 15 min
**Descripción:** Este documento. Tabla de contenidos completa con descripción de cada documento.
**Contiene:**
- Índice de todos los documentos
- Descripción de contenido
- Audiencia y prioridad
- Índice alfabético
- Índice por palabras clave

**Audiencia:** Todos
**Prioridad:** P1 - Consulta frecuente

---

### CONTRIBUTING.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/CONTRIBUTING.md`
**Tamaño:** ~12 KB
**Tiempo de lectura:** 10 min
**Descripción:** Guía de contribución al proyecto.
**Contiene:**
- Cómo contribuir al código
- Cómo contribuir a la documentación
- Convenciones de código
- Proceso de pull requests
- Código de conducta

**Audiencia:** Desarrolladores, contribuyentes
**Prioridad:** P1 - Leer antes de contribuir

---

### REPORTE-MIGRACION.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/REPORTE-MIGRACION.md`
**Tamaño:** ~18 KB
**Tiempo de lectura:** 15 min
**Descripción:** Reporte del proceso de migración de documentación.
**Contiene:**
- Proceso de consolidación
- Cambios realizados
- Archivos migrados
- Issues encontrados
- Próximos pasos

**Audiencia:** Tech Leads, Project Managers
**Prioridad:** P3 - Referencia histórica

---

### REPORTE-VALIDACION-FINAL.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/REPORTE-VALIDACION-FINAL.md`
**Tamaño:** ~16 KB
**Tiempo de lectura:** 12 min
**Descripción:** Reporte de validación final de la documentación consolidada.
**Contiene:**
- Validaciones realizadas
- Inconsistencias encontradas
- Correcciones aplicadas
- Calidad de documentación

**Audiencia:** Tech Leads, QA
**Prioridad:** P3 - Referencia de calidad

---

### VALIDACION-COHERENCIA.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/VALIDACION-COHERENCIA.md`
**Tamaño:** ~22 KB
**Tiempo de lectura:** 18 min
**Descripción:** Validación de coherencia entre documentos, código y base de datos.
**Contiene:**
- Validación cruzada DB-Backend-Frontend
- Inconsistencias detectadas
- Gaps de documentación
- Recomendaciones de mejora

**Audiencia:** Tech Leads, Arquitectos
**Prioridad:** P2 - Consulta para arquitectura

---

## 01 - Requerimientos

**Carpeta:** `/home/isem/workspace/workspace-gamilit/docs/01-requerimientos/`
**Total:** 4 documentos principales + 4 READMEs
**Tamaño total:** ~48 KB
**Propósito:** Documentación funcional y de negocio (QUÉ construir)

---

### 01-requerimientos/proyecto/VISION-GENERAL.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/01-requerimientos/proyecto/VISION-GENERAL.md`
**Tamaño:** 13 KB
**Tiempo de lectura:** 20 min
**Descripción:** Visión general del proyecto GAMILIT.
**Contiene:**
- Resumen ejecutivo
- Visión del producto
- Alcance del proyecto (7 módulos)
- Arquitectura de la plataforma
- Modelo educativo (5 dimensiones)
- Modelo de gamificación
- Métricas de éxito
- Roadmap y prioridades
- Riesgos y mitigación
- Competencia y diferenciadores

**Audiencia:** Stakeholders, Product Managers, Todo el equipo
**Prioridad:** P0 - Lectura obligatoria

**Conceptos clave:**
- GLIT Platform, Gamified Learning, Marie Curie
- Rangos Maya, ML Coins
- Comprensión lectora, 5 dimensiones
- Multi-tenant, B2B2C

---

### 01-requerimientos/modulos/MODULOS-EDUCATIVOS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/01-requerimientos/modulos/MODULOS-EDUCATIVOS.md`
**Tamaño:** 15 KB
**Tiempo de lectura:** 25 min
**Descripción:** Descripción de los 5 módulos educativos y 33 mecánicas.
**Contiene:**
- Módulo 1: Comprensión Literal (7 mecánicas)
- Módulo 2: Comprensión Inferencial (5 mecánicas)
- Módulo 3: Comprensión Crítica (5 mecánicas)
- Módulo 4: Lectura Digital (9 mecánicas)
- Módulo 5: Producción de Textos (3 mecánicas) - NO implementado
- Matriz de mecánicas por dificultad
- Flujo de progresión del estudiante

**Audiencia:** Product Managers, Educadores, Frontend Devs, QA
**Prioridad:** P0 - Core del producto

**Conceptos clave:**
- Mecánicas educativas, Módulos pedagógicos
- Comprensión literal, inferencial, crítica, digital
- Crucigrama, Timeline, Sopa de letras, Detective textual
- Fake news, TikTok quiz, Debate digital

---

### 01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md`
**Tamaño:** 12 KB
**Tiempo de lectura:** 30 min
**Descripción:** Sistema completo de gamificación con Rangos Maya y ML Coins.
**Contiene:**
- Rangos Maya (5 niveles: nacom → mercenario)
- Economía ML Coins (ganar y gastar)
- Multiplicadores por rango
- Sistema de achievements (4 rarezas)
- Sistema de misiones (daily, weekly, special)
- Power-ups (3 tipos)
- Leaderboards y competencias
- Streaks y bonificaciones

**Audiencia:** Product Managers, Backend Devs, Frontend Devs, QA
**Prioridad:** P0 - Diferenciador clave

**Conceptos clave:**
- Rangos Maya: nacom, batab, holcatte, guerrero, mercenario
- ML Coins, Machine Learning Coins
- Achievements: common, rare, epic, legendary
- Power-ups: Pistas, Visión Lectora, Segunda Oportunidad
- Streak, XP, Leaderboard

---

### 01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md`
**Tamaño:** 8 KB
**Tiempo de lectura:** 10 min
**Descripción:** Glosario de 150+ términos del proyecto organizados A-Z.
**Contiene:**
- Términos técnicos (API, JWT, RLS, etc.)
- Términos educativos (mecánicas, módulos, dimensiones)
- Términos de gamificación (rangos, achievements, ML Coins)
- Términos de negocio (tenant, multi-tenancy, B2B2C)
- Acrónimos y abreviaciones

**Audiencia:** Todos, especialmente nuevos miembros del equipo
**Prioridad:** P1 - Consulta frecuente

**Conceptos clave:**
- Achievement, API, Backend, CORS, Database
- Frontend, Gamificación, JWT, Middleware, ML Coins
- Rango Maya, RLS, Tenant, XP, Zustand

---

## 02 - Especificaciones Técnicas

**Carpeta:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/`
**Total:** 10 documentos principales + 5 READMEs
**Tamaño total:** ~120 KB
**Propósito:** Arquitectura, diseño y decisiones técnicas (CÓMO está construido)

---

### 02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md`
**Tamaño:** 24 KB
**Tiempo de lectura:** 25 min
**Descripción:** Arquitectura general del sistema, stack tecnológico y patrones.
**Contiene:**
- Stack tecnológico completo
- Arquitectura de capas (DB, Backend, Frontend)
- Patrones de diseño
- Flujo de datos
- Decisiones arquitectónicas
- Escalabilidad y performance
- Seguridad
- Deployment

**Audiencia:** Tech Leads, Arquitectos, Todo el equipo
**Prioridad:** P0 - Fundamento técnico

**Conceptos clave:**
- React 19, Node.js, PostgreSQL, TypeScript
- REST API, WebSocket, JWT
- Repository Pattern, Service Layer
- Multi-tenant architecture

---

### 02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md`
**Tamaño:** 29 KB
**Tiempo de lectura:** 35 min
**Descripción:** Arquitectura detallada del backend con 11 módulos y 470+ endpoints.
**Contiene:**
- Estructura de carpetas
- 11 módulos funcionales
- Patrones: Repository, Service, Controller
- Middleware stack (8 middlewares)
- Validaciones con Zod
- Error handling
- Logging y monitoring
- WebSocket implementation
- Cron jobs

**Audiencia:** Backend Devs, Tech Leads, Arquitectos
**Prioridad:** P0 - Core backend

**Conceptos clave:**
- Express.js, TypeScript, Zod validation
- Auth, Gamification, Educational, Social modules
- JWT middleware, CORS, Rate limiting
- Repository Pattern, Service Layer

---

### 02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md`
**Tamaño:** 17 KB
**Tiempo de lectura:** 30 min
**Descripción:** Arquitectura del frontend con 33 mecánicas y 592 archivos.
**Contiene:**
- Feature-sliced design
- 3 aplicaciones (student, teacher, admin)
- Estructura de carpetas
- Zustand stores (11 stores)
- Componentes compartidos (100+)
- Routing con React Router
- Detective theme (Tailwind)
- Animaciones con Framer Motion
- Estado global y local

**Audiencia:** Frontend Devs, Tech Leads, Arquitectos
**Prioridad:** P0 - Core frontend

**Conceptos clave:**
- React 19, Vite, Zustand, Tailwind CSS
- Feature-sliced architecture
- Detective theme, Framer Motion
- Protected routes, Lazy loading

---

### 02-especificaciones-tecnicas/DIAGRAMAS-ARQUITECTURA.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/DIAGRAMAS-ARQUITECTURA.md`
**Tamaño:** 14 KB
**Tiempo de lectura:** 25 min
**Descripción:** Diagramas técnicos del sistema (Mermaid format).
**Contiene:**
- Diagrama de arquitectura general
- Diagrama de flujo de autenticación
- Diagrama de gamificación
- Diagrama de módulos educativos
- Diagrama de base de datos (ERD simplificado)
- Diagrama de deployment

**Audiencia:** Arquitectos, Tech Leads, Desarrolladores
**Prioridad:** P1 - Visualización arquitectónica

**Conceptos clave:**
- Mermaid diagrams, Architecture diagrams
- ERD, Sequence diagrams, Flow charts

---

### 02-especificaciones-tecnicas/TRAZABILIDAD-COMPLETA.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/TRAZABILIDAD-COMPLETA.md`
**Tamaño:** 16 KB
**Tiempo de lectura:** 45 min
**Descripción:** Trazabilidad completa DB → Backend → Frontend para entidades clave.
**Contiene:**
- User: tabla → types → componentes
- Exercise: tabla → service → UI
- Achievement: DB → backend → frontend
- Transaction (ML Coins): flujo completo
- Module progress: tracking end-to-end
- 15+ entidades trazadas

**Audiencia:** Tech Leads, Arquitectos, Desarrolladores fullstack
**Prioridad:** P1 - Comprensión end-to-end

**Conceptos clave:**
- Database → Backend → Frontend flow
- Type mapping, Entity relationships
- Data flow, API integration

---

### 02-especificaciones-tecnicas/apis/API-REFERENCE.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md`
**Tamaño:** 13 KB
**Tiempo de lectura:** 30 min
**Descripción:** Catálogo completo de 470+ endpoints REST API.
**Contiene:**
- Auth endpoints (7)
- Gamification endpoints (25+)
- Educational endpoints (40+)
- Social endpoints (15+)
- Teacher endpoints (20+)
- Admin endpoints (15+)
- Request/Response schemas
- Error codes
- Rate limits
- Pagination

**Audiencia:** Backend Devs, Frontend Devs, QA, Integrators
**Prioridad:** P1 - Referencia diaria

**Conceptos clave:**
- REST API, Endpoints, HTTP methods
- JSON schemas, Authentication, Authorization
- Rate limiting, Pagination

---

### 02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md`
**Tamaño:** 20 KB
**Tiempo de lectura:** 50 min
**Descripción:** Sistema de seguridad completo: JWT, RLS, RBAC, multi-tenancy.
**Contiene:**
- Autenticación con JWT
- Refresh tokens
- Row Level Security (RLS) en PostgreSQL
- RBAC (4 roles: student, teacher, admin, super_admin)
- Multi-tenancy isolation
- Password hashing (bcrypt)
- CORS configuration
- Rate limiting
- SQL injection prevention
- XSS protection
- CSRF protection
- Security headers

**Audiencia:** Backend Devs, DevOps, Security Engineers, Tech Leads
**Prioridad:** P0 - Crítico para producción

**Conceptos clave:**
- JWT, Access token, Refresh token
- RLS, RBAC, Multi-tenancy
- bcrypt, CORS, Rate limiting
- SQL injection, XSS, CSRF

---

### 02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md`
**Tamaño:** 17 KB
**Tiempo de lectura:** 35 min
**Descripción:** Mapeo completo de tipos DB → Backend → Frontend.
**Contiene:**
- Tipos de base de datos (PostgreSQL)
- Tipos de backend (TypeScript)
- Tipos de frontend (TypeScript)
- Mapeo de conversión de tipos
- ENUMs compartidos
- Validación con Zod
- 20+ entidades mapeadas

**Audiencia:** Backend Devs, Frontend Devs, Arquitectos
**Prioridad:** P1 - Sincronización de tipos

**Conceptos clave:**
- TypeScript types, Database types
- Type mapping, ENUMs, Zod validation
- Shared types library

---

### 02-especificaciones-tecnicas/tipos-compartidos/SHARED-TYPES-LIBRARY.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/tipos-compartidos/SHARED-TYPES-LIBRARY.md`
**Tamaño:** 14 KB
**Tiempo de lectura:** 30 min
**Descripción:** Librería completa de tipos TypeScript compartidos entre backend y frontend.
**Contiene:**
- User types
- Auth types
- Educational types (Module, Exercise, Attempt)
- Gamification types (Achievement, Transaction)
- Social types (Friendship, Guild)
- Progress types
- Notification types
- Admin types
- Utility types (ApiResponse, Paginated)
- Type guards

**Audiencia:** Backend Devs, Frontend Devs
**Prioridad:** P1 - Desarrollo diario

**Conceptos clave:**
- TypeScript interfaces, types, enums
- Shared types, Type safety
- Import paths, Type guards

---

## 03 - Desarrollo

**Carpeta:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/`
**Total:** 19 documentos principales + múltiples subcarpetas
**Tamaño total:** ~438 KB
**Propósito:** Detalles de implementación por capa (IMPLEMENTACIÓN)

---

### Backend (6 docs)

#### 03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md`
**Tamaño:** 22 KB
**Tiempo de lectura:** 30 min
**Descripción:** Estructura de carpetas y 11 módulos funcionales del backend.
**Contiene:**
- Estructura de carpetas completa
- 11 módulos: auth, gamification, educational, social, teacher, admin, analytics, content, notifications, progress, websocket
- 177+ endpoints REST
- Patrones de organización
- Convenciones de naming
- Dependencias entre módulos

**Audiencia:** Backend Devs, Tech Leads
**Prioridad:** P0 - Organización del código

**Conceptos clave:**
- Module structure, Express routes
- Controller, Service, Repository
- Dependency injection

---

#### 03-desarrollo/backend/SERVICIOS-PRINCIPALES.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/backend/SERVICIOS-PRINCIPALES.md`
**Tamaño:** 28 KB
**Tiempo de lectura:** 35 min
**Descripción:** Documentación de 9 servicios core con lógica de negocio.
**Contiene:**
- AuthService
- GamificationService (ML Coins, XP, ranks)
- EducationalService (exercises, attempts, progress)
- SocialService (friends, guilds)
- NotificationService
- AnalyticsService
- ProgressTrackingService
- ContentService
- WebSocketService

**Audiencia:** Backend Devs, Tech Leads
**Prioridad:** P1 - Lógica de negocio

**Conceptos clave:**
- Service layer, Business logic
- Transaction management, Data validation

---

#### 03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md`
**Tamaño:** 30 KB
**Tiempo de lectura:** 40 min
**Descripción:** 8 middlewares de seguridad y validación.
**Contiene:**
- authMiddleware (JWT verification)
- tenantMiddleware (multi-tenancy)
- roleMiddleware (RBAC)
- validationMiddleware (Zod)
- rateLimitMiddleware
- corsMiddleware
- errorMiddleware
- loggingMiddleware
- Orden de ejecución
- Best practices

**Audiencia:** Backend Devs, Security Engineers
**Prioridad:** P0 - Seguridad crítica

**Conceptos clave:**
- Middleware, Express.js
- JWT verification, RBAC, Validation
- Rate limiting, CORS, Error handling

---

#### 03-desarrollo/backend/API-ENDPOINTS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/backend/API-ENDPOINTS.md`
**Tamaño:** 21 KB
**Tiempo de lectura:** 30 min
**Descripción:** Referencia de 177+ endpoints REST con ejemplos.
**Contiene:**
- Endpoints por módulo
- Request/Response examples
- Query parameters
- Authentication requirements
- Error responses
- Código de ejemplo con curl

**Audiencia:** Backend Devs, Frontend Devs, QA, Integrators
**Prioridad:** P1 - Desarrollo diario

**Conceptos clave:**
- REST endpoints, HTTP methods
- Request/Response, Query params
- Authentication, Authorization

---

#### 03-desarrollo/backend/WEBSOCKET-REALTIME.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/backend/WEBSOCKET-REALTIME.md`
**Tamaño:** 25 KB
**Tiempo de lectura:** 30 min
**Descripción:** Implementación de Socket.IO para features real-time.
**Contiene:**
- Socket.IO setup
- Eventos cliente → servidor
- Eventos servidor → cliente
- Salas (rooms) por tenant
- Autenticación de sockets
- Notificaciones en tiempo real
- Chat (si implementado)
- Leaderboard updates
- Presencia de usuarios

**Audiencia:** Backend Devs, Frontend Devs
**Prioridad:** P2 - Features avanzados

**Conceptos clave:**
- WebSocket, Socket.IO
- Real-time events, Rooms
- Notifications, Chat

---

#### 03-desarrollo/backend/CRON-JOBS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/backend/CRON-JOBS.md`
**Tamaño:** 26 KB
**Tiempo de lectura:** 25 min
**Descripción:** 6 tareas programadas (cron jobs).
**Contiene:**
- Daily missions refresh (cada 24h)
- Weekly missions refresh (cada 7 días)
- Streak reset check (cada día a medianoche)
- Leaderboard recalculation (cada hora)
- Inactive users cleanup (semanal)
- Analytics aggregation (diario)
- node-cron configuration
- Error handling y logging

**Audiencia:** Backend Devs, DevOps
**Prioridad:** P2 - Mantenimiento

**Conceptos clave:**
- Cron jobs, Scheduled tasks
- node-cron, Task automation

---

### Frontend (6 docs)

#### 03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md`
**Tamaño:** 28 KB
**Tiempo de lectura:** 35 min
**Descripción:** Feature-sliced design con 3 aplicaciones (student, teacher, admin).
**Contiene:**
- Estructura de carpetas
- Feature-sliced architecture
- 3 apps: student, teacher, admin
- Shared components (100+)
- Shared utilities y hooks
- Assets y configuración
- Build configuration (Vite)
- Environment variables

**Audiencia:** Frontend Devs, Tech Leads
**Prioridad:** P0 - Organización del código

**Conceptos clave:**
- Feature-sliced design
- React apps, Vite, Shared components
- Hooks, Utilities

---

#### 03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md`
**Tamaño:** 29 KB
**Tiempo de lectura:** 45 min
**Descripción:** Implementación de las 33 mecánicas educativas en 5 módulos.
**Contiene:**
- Módulo 1: 7 mecánicas (Crucigrama, Timeline, Sopa de letras, Mapa conceptual, Emparejamiento, Verdadero/Falso, Completar espacios)
- Módulo 2: 5 mecánicas (Detective textual, Hipótesis, Predicción, Puzzle contexto, Rueda inferencias)
- Módulo 3: 5 mecánicas (Tribunal opiniones, Debate digital, Análisis fuentes, Podcast, Matriz perspectivas)
- Módulo 4: 9 mecánicas (Verificador fake news, Infografía, TikTok quiz, Navegación hipertextual, Análisis memes, Reseña crítica, Chat literario, Email formal, Ensayo argumentativo)
- Módulo 5: 3 mecánicas (Diario multimedia, Cómic digital, Video carta) - NO implementado
- Componentes por mecánica
- Estado y lógica
- Scoring y feedback

**Audiencia:** Frontend Devs, Product Managers, QA
**Prioridad:** P0 - Core del producto

**Conceptos clave:**
- Educational mechanics, Interactive exercises
- React components, Exercise logic
- Scoring, Feedback

---

#### 03-desarrollo/frontend/SISTEMA-ESTADOS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/frontend/SISTEMA-ESTADOS.md`
**Tamaño:** 31 KB
**Tiempo de lectura:** 30 min
**Descripción:** Gestión de estado con 11 Zustand stores.
**Contiene:**
- 11 stores: auth, gamification, educational, social, teacher, admin, notification, progress, ui, settings, websocket
- State structure
- Actions (setters)
- Selectors
- Persistence (localStorage)
- Best practices
- Ejemplos de uso

**Audiencia:** Frontend Devs
**Prioridad:** P0 - Estado global

**Conceptos clave:**
- Zustand, State management
- Global state, Actions, Selectors
- Persistence, localStorage

---

#### 03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md`
**Tamaño:** 14 KB
**Tiempo de lectura:** 25 min
**Descripción:** Librería de 100+ componentes UI compartidos.
**Contiene:**
- Base components (DetectiveButton, DetectiveCard, InputDetective, ProgressBar, RankBadge, StatusBadge, Toast)
- Layout components (GamifiedHeader, GamilitSidebar, DetectiveContainer, DetectiveFooter)
- Educational components (BaseExercise, ExerciseHeader, FeedbackModal, TimerDisplay, HintPanel)
- Specialized components (AchievementUnlock, LevelUpAnimation, LeaderboardTable, StatsCard, ModuleCard, FriendCard)
- Props interfaces
- Usage examples

**Audiencia:** Frontend Devs, UI/UX Designers
**Prioridad:** P1 - Desarrollo diario

**Conceptos clave:**
- React components, UI library
- Props, TypeScript interfaces
- Detective theme

---

#### 03-desarrollo/frontend/ROUTING-Y-NAVEGACION.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/frontend/ROUTING-Y-NAVEGACION.md`
**Tamaño:** 15 KB
**Tiempo de lectura:** 20 min
**Descripción:** Sistema de rutas con React Router (60+ rutas protected).
**Contiene:**
- React Router configuration
- Protected routes (role-based)
- Public routes
- 3 apps routing (student, teacher, admin)
- Navigation guards
- Route parameters
- Lazy loading
- 404 handling

**Audiencia:** Frontend Devs
**Prioridad:** P1 - Navegación

**Conceptos clave:**
- React Router, Protected routes
- Navigation, Route guards
- Lazy loading, 404

---

#### 03-desarrollo/frontend/TEMA-Y-ESTILOS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/frontend/TEMA-Y-ESTILOS.md`
**Tamaño:** 16 KB
**Tiempo de lectura:** 20 min
**Descripción:** Detective theme con Tailwind CSS y paleta de colores.
**Contiene:**
- Paleta Detective theme
- Tailwind configuration
- Custom colors (detective colors)
- Typography
- Animations (Framer Motion)
- Responsive design
- Dark mode (si implementado)
- CSS utilities
- Best practices

**Audiencia:** Frontend Devs, UI/UX Designers
**Prioridad:** P1 - Estilos

**Conceptos clave:**
- Detective theme, Tailwind CSS
- Color palette, Typography
- Framer Motion, Animations

---

### Base de Datos (10 docs)

#### 03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md`
**Tamaño:** 26 KB
**Tiempo de lectura:** 40 min
**Descripción:** Esquema completo de la base de datos: 9 schemas, 44 tablas.
**Contiene:**
- 9 schemas: auth, gamification, educational_content, progress_tracking, social_features, teacher_features, notifications, analytics, public
- 44 tablas documentadas
- Relaciones entre tablas (ERD conceptual)
- Llaves primarias y foráneas
- Constraints
- Multi-tenancy (tenant_id)

**Audiencia:** Backend Devs, Database Admins, Arquitectos
**Prioridad:** P0 - Fundamento de datos

**Conceptos clave:**
- PostgreSQL, Database schema
- Tables, Relationships, ERD
- Primary keys, Foreign keys, Constraints

---

#### 03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md`
**Tamaño:** 19 KB
**Tiempo de lectura:** 25 min
**Descripción:** 18 ENUMs personalizados en PostgreSQL.
**Contiene:**
- user_role (4 valores)
- maya_rank (5 valores)
- module_type (5 valores)
- exercise_type (15+ valores)
- difficulty_level (3 valores)
- achievement_rarity (4 valores)
- notification_type (10+ valores)
- mission_type (3 valores)
- transaction_type (4 valores)
- Y 9 ENUMs más
- Uso en tablas
- Mapeo a TypeScript

**Audiencia:** Backend Devs, Database Admins
**Prioridad:** P1 - Tipos de datos

**Conceptos clave:**
- PostgreSQL ENUMs, Custom types
- user_role, maya_rank, difficulty_level
- Type mapping

---

#### 03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md`
**Tamaño:** 34 KB
**Tiempo de lectura:** 40 min
**Descripción:** 150+ índices y optimizaciones de performance.
**Contiene:**
- Índices por tabla (150+ índices)
- Índices compuestos
- Índices GIN (full-text search)
- Índices parciales
- Vistas materializadas (3+)
- Query optimization
- Explain analyze examples
- Connection pooling
- Cache strategies

**Audiencia:** Backend Devs, Database Admins, DevOps
**Prioridad:** P2 - Performance

**Conceptos clave:**
- Database indexes, Performance optimization
- B-tree, GIN, Partial indexes
- Materialized views, Query optimization

---

#### 03-desarrollo/base-de-datos/TRIGGERS-Y-FUNCIONES.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/TRIGGERS-Y-FUNCIONES.md`
**Tamaño:** 31 KB
**Tiempo de lectura:** 35 min
**Descripción:** 31 triggers y 11+ funciones PL/pgSQL.
**Contiene:**
- 31 triggers documentados
- Triggers BEFORE/AFTER
- Triggers de auditoría (updated_at)
- Triggers de validación
- Triggers de gamificación (auto-award achievements)
- 11+ funciones PL/pgSQL
- Funciones de cálculo (XP, ML Coins)
- Funciones de utilidad
- Best practices

**Audiencia:** Backend Devs, Database Admins
**Prioridad:** P2 - Lógica en DB

**Conceptos clave:**
- PostgreSQL triggers, PL/pgSQL
- BEFORE/AFTER triggers, Functions
- Auto-calculations, Audit logs

---

#### 03-desarrollo/base-de-datos/MIGRACIONES.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/MIGRACIONES.md`
**Tamaño:** 19 KB
**Tiempo de lectura:** 30 min
**Descripción:** 19 migraciones aplicadas y proceso de migración.
**Contiene:**
- Historial de 19 migraciones
- Formato de migraciones
- Proceso de crear migración
- Proceso de aplicar migración
- Rollback strategy
- Migraciones críticas
- Best practices
- Tools (db-migrate, custom scripts)

**Audiencia:** Backend Devs, Database Admins, DevOps
**Prioridad:** P1 - Evolución de DB

**Conceptos clave:**
- Database migrations, Schema evolution
- Migration scripts, Rollback, Versioning

---

#### 03-desarrollo/base-de-datos/DATOS-SEED.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/DATOS-SEED.md`
**Tamaño:** 24 KB
**Tiempo de lectura:** 25 min
**Descripción:** Seeds y datos de prueba para desarrollo.
**Contiene:**
- Seeds de gamificación (achievements, missions, power-ups)
- Seeds de contenido educativo (Marie Curie)
- Seeds de usuarios de prueba
- Seeds de configuración del sistema
- Scripts SQL para seeds
- Proceso de carga de seeds
- Datos de demo vs. producción

**Audiencia:** Backend Devs, QA, DevOps
**Prioridad:** P2 - Desarrollo y testing

**Conceptos clave:**
- Database seeds, Test data
- Demo data, Sample data, SQL scripts

---

#### 03-desarrollo/base-de-datos/backup-ddl/README.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/backup-ddl/README.md`
**Tamaño:** 8 KB
**Tiempo de lectura:** 10 min
**Descripción:** Documentación del sistema de backups DDL.
**Contiene:**
- Propósito de backups
- Estructura de carpetas backup
- Proceso de extracción DDL
- Scripts de backup
- Frecuencia de backups
- Restauración desde backup
- Best practices

**Audiencia:** Database Admins, DevOps
**Prioridad:** P2 - Operaciones

**Conceptos clave:**
- Database backup, DDL extraction
- Backup scripts, Restore process

---

#### 03-desarrollo/TESTING-GUIDE.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/TESTING-GUIDE.md`
**Tamaño:** 18 KB
**Tiempo de lectura:** 35 min
**Descripción:** Estrategia de testing: unit, integration, E2E.
**Contiene:**
- Testing strategy
- Unit tests (Jest, Vitest)
- Integration tests
- E2E tests (Playwright, Cypress)
- Test coverage goals (>70%)
- Mocking strategies
- Test data
- CI/CD integration
- Best practices

**Audiencia:** Backend Devs, Frontend Devs, QA
**Prioridad:** P1 - Calidad

**Conceptos clave:**
- Unit tests, Integration tests, E2E tests
- Jest, Vitest, Playwright, Cypress
- Test coverage, Mocking, CI/CD

---

## 04 - Planificación

**Carpeta:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/`
**Total:** 7 documentos principales + 4 READMEs
**Tamaño total:** ~144 KB
**Propósito:** Roadmap, sprints, features e issues (CUÁNDO y QUIÉN)

---

### 04-planificacion/DEPLOYMENT-GUIDE.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/DEPLOYMENT-GUIDE.md`
**Tamaño:** 24 KB
**Tiempo de lectura:** 45 min
**Descripción:** Guía completa de deployment a producción.
**Contiene:**
- Ambientes (dev, staging, production)
- Pre-requisitos de deployment
- Backend deployment (Node.js)
- Frontend deployment (Vite build)
- Database deployment (PostgreSQL)
- Environment variables
- SSL/TLS configuration
- Domain setup
- Monitoring setup (logs, metrics)
- Rollback strategy
- Disaster recovery
- Checklist de go-live

**Audiencia:** DevOps, SRE, Tech Leads
**Prioridad:** P0 - Crítico para producción

**Conceptos clave:**
- Deployment, Production, Staging
- Environment variables, SSL, Monitoring
- Rollback, Disaster recovery

---

### 04-planificacion/roadmap/ROADMAP-GENERAL.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/roadmap/ROADMAP-GENERAL.md`
**Tamaño:** 12 KB
**Tiempo de lectura:** 20 min
**Descripción:** Roadmap general: 4 fases, 7 semanas a producción.
**Contiene:**
- Fase 0: Bloqueadores Críticos (1 semana)
- Fase 1: Security Hardening (2 semanas)
- Fase 2: Performance Optimization (2 semanas)
- Fase 3: Features Completion (2 semanas)
- Timeline visual
- Presupuesto ($75,176)
- ROI proyectado (826%)
- Hitos clave
- Dependencias críticas

**Audiencia:** Product Managers, Tech Leads, Stakeholders
**Prioridad:** P0 - Planificación estratégica

**Conceptos clave:**
- Roadmap, Timeline, Phases
- Budget, ROI, Milestones

---

### 04-planificacion/sprints/SPRINTS-DETALLADOS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/sprints/SPRINTS-DETALLADOS.md`
**Tamaño:** 28 KB
**Tiempo de lectura:** 40 min
**Descripción:** Planificación detallada de 7 sprints Scrum (273 story points).
**Contiene:**
- Sprint 0: Bloqueadores (39.5h, $6,725)
- Sprint 1: Security P1 (61h, $10,370)
- Sprint 2: Security P1 (63h, $10,710)
- Sprint 3: Performance P2 (50h, $8,500)
- Sprint 4: Performance P2 (41h, $6,970)
- Sprint 5: Features P2 (66h, $11,220)
- Sprint 6: Features P2 (58h, $9,860)
- User stories por sprint
- Tasks y estimaciones
- Acceptance criteria
- Velocity esperada
- Team capacity

**Audiencia:** Product Managers, Scrum Masters, Tech Leads, Developers
**Prioridad:** P0 - Ejecución

**Conceptos clave:**
- Scrum, Sprints, User stories
- Story points, Velocity, Capacity
- Acceptance criteria

---

### 04-planificacion/features/FEATURES-PENDIENTES.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/features/FEATURES-PENDIENTES.md`
**Tamaño:** 20 KB
**Tiempo de lectura:** 25 min
**Descripción:** Backlog de 62+ features priorizadas (P0-P3).
**Contiene:**
- P0 - Bloqueadores (10 features)
- P1 - High Priority (22 features)
- P2 - Medium Priority (18 features)
- P3 - Low Priority (12 features)
- Estimaciones (horas y costo)
- Dependencias
- Acceptance criteria
- Prioritization matrix

**Audiencia:** Product Managers, Scrum Masters, Developers
**Prioridad:** P1 - Backlog

**Conceptos clave:**
- Backlog, Features, Prioritization
- User stories, Estimations, Dependencies

---

### 04-planificacion/features/FEATURES-IMPLEMENTADAS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/features/FEATURES-IMPLEMENTADAS.md`
**Tamaño:** 32 KB
**Tiempo de lectura:** 35 min
**Descripción:** Inventario de 68 features completadas.
**Contiene:**
- Features por módulo
- Auth features (7)
- Gamification features (15)
- Educational features (22)
- Social features (8)
- Teacher features (9)
- Admin features (7)
- Estado de implementación (100%, 90%, 80%, etc.)
- Fecha de completion
- Links a código y tests

**Audiencia:** Product Managers, Scrum Masters, QA
**Prioridad:** P1 - Estado del proyecto

**Conceptos clave:**
- Completed features, Implementation status
- Feature inventory, Progress tracking

---

### 04-planificacion/correcciones/ISSUES-CRITICOS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/correcciones/ISSUES-CRITICOS.md`
**Tamaño:** 32 KB
**Tiempo de lectura:** 40 min
**Descripción:** 66+ issues críticos con soluciones detalladas.
**Contiene:**
- P0 - Bloqueadores (10 issues)
- P1 - Security vulnerabilities (12 issues)
- P2 - Performance issues (15 issues)
- P2 - Feature gaps (18 issues)
- P3 - Technical debt (11 issues)
- Descripción del problema
- Causa raíz
- Solución propuesta
- Estimación (tiempo y costo)
- CVSS score (para seguridad)

**Audiencia:** Tech Leads, Developers, Security Engineers, QA
**Prioridad:** P0 - Crítico

**Conceptos clave:**
- Issues, Bugs, Security vulnerabilities
- Performance problems, Technical debt
- Root cause, Solutions, CVSS

---

### 04-planificacion/correcciones/HISTORIAL-CAMBIOS.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/correcciones/HISTORIAL-CAMBIOS.md`
**Tamaño:** 20 KB
**Tiempo de lectura:** 20 min
**Descripción:** Changelog completo desde v0.1 a v2.0.
**Contiene:**
- v0.1 - Alpha (Initial release)
- v0.3 - Beta (Core features)
- v0.5 - Beta (Gamification)
- v0.7 - Beta (Social features)
- v0.9 - Beta (Current) - Preparación para producción
- v1.0 - Production (Target)
- v2.0 - Future vision
- Features agregados
- Bugs corregidos
- Breaking changes
- Deprecations

**Audiencia:** Tech Leads, Product Managers, Developers
**Prioridad:** P2 - Historia del proyecto

**Conceptos clave:**
- Changelog, Version history
- Releases, Features, Bugfixes
- Breaking changes

---

## QUICK-REFERENCE

**Carpeta:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/`
**Total:** 11 documentos
**Tamaño total:** ~118 KB
**Propósito:** Guías rápidas y cheatsheets (CONSULTA)

---

### QUICK-REFERENCE/README.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/README.md`
**Tamaño:** 13 KB
**Tiempo de lectura:** 10 min
**Descripción:** Índice de quick references.
**Contiene:**
- Descripción de cada quick reference
- Cuando usar cada documento
- Consejos de búsqueda
- Ejemplos de uso

**Audiencia:** Todos
**Prioridad:** P1 - Guía de referencias

---

### QUICK-REFERENCE/QUICKSTART-BACKEND.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/QUICKSTART-BACKEND.md`
**Tamaño:** 9 KB
**Tiempo de lectura:** 30 min (incluyendo setup)
**Descripción:** Setup backend y primer endpoint en 30 minutos.
**Contiene:**
- Prerequisites
- 5 pasos de setup
- Primer feature (endpoint de streak)
- Comandos esenciales
- Estructura rápida
- Troubleshooting común

**Audiencia:** Backend Devs
**Prioridad:** P0 - Onboarding backend

**Conceptos clave:**
- Backend setup, PostgreSQL
- npm scripts, First endpoint
- Repository, Service, Controller

---

### QUICK-REFERENCE/QUICKSTART-FRONTEND.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/QUICKSTART-FRONTEND.md`
**Tamaño:** 13 KB
**Tiempo de lectura:** 30 min (incluyendo setup)
**Descripción:** Setup frontend y primer componente en 30 minutos.
**Contiene:**
- Prerequisites
- 5 pasos de setup
- Primer feature (componente StreakBadge)
- Comandos esenciales
- Estructura rápida
- Zustand store pattern
- Detective theme colors
- Troubleshooting común

**Audiencia:** Frontend Devs
**Prioridad:** P0 - Onboarding frontend

**Conceptos clave:**
- Frontend setup, Vite
- React component, Zustand
- Tailwind CSS, Detective theme

---

### QUICK-REFERENCE/QUICKSTART-FULLSTACK.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/QUICKSTART-FULLSTACK.md`
**Tamaño:** 19 KB
**Tiempo de lectura:** 45 min (incluyendo implementación)
**Descripción:** Feature completo end-to-end (favoritos) en 45 minutos.
**Contiene:**
- Goal: Sistema de favoritos
- Database (5 min): Migration SQL con RLS
- Backend (15 min): Repository, Service, Controller, Routes
- Frontend (10 min): API Client, Zustand Store, Component
- Testing (5 min): Backend + Frontend tests
- Validation checklist
- Manual E2E test
- Arquitectura del feature
- Next feature ideas

**Audiencia:** Fullstack Devs, todos los desarrolladores
**Prioridad:** P0 - Onboarding fullstack

**Conceptos clave:**
- End-to-end feature, Database migration
- Backend API, Frontend UI
- Testing, Integration

---

### QUICK-REFERENCE/COMANDOS-DESARROLLO.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/COMANDOS-DESARROLLO.md`
**Tamaño:** 11 KB
**Tiempo de lectura:** 10 min
**Descripción:** Comandos frecuentes para desarrollo diario.
**Contiene:**
- Backend: npm scripts
- Frontend: npm scripts
- Database: psql comandos
- Git workflow
- Docker: build, run, compose
- Environment variables
- Performance commands

**Audiencia:** Todos los desarrolladores
**Prioridad:** P0 - Uso diario

**Conceptos clave:**
- npm scripts, psql commands
- git commands, docker commands
- Development commands

---

### QUICK-REFERENCE/API-CHEATSHEET.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/API-CHEATSHEET.md`
**Tamaño:** 13 KB
**Tiempo de lectura:** 15 min
**Descripción:** Top 50 endpoints más usados con ejemplos.
**Contiene:**
- Auth (5 endpoints)
- Gamification (10 endpoints)
- Educational (15 endpoints)
- Social (10 endpoints)
- Teacher (10 endpoints)
- Admin (10 endpoints)
- Request/Response examples
- Error codes
- Authentication flow
- Rate limiting
- Pagination
- WebSocket events

**Audiencia:** Backend Devs, Frontend Devs, QA
**Prioridad:** P0 - Uso diario

**Conceptos clave:**
- REST API endpoints, HTTP methods
- Request/Response, JWT, Pagination

---

### QUICK-REFERENCE/TYPES-CHEATSHEET.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/TYPES-CHEATSHEET.md`
**Tamaño:** 17 KB
**Tiempo de lectura:** 15 min
**Descripción:** TypeScript types y interfaces más usados.
**Contiene:**
- User & Auth types
- Educational types (Module, Exercise, Attempt)
- Gamification types (Achievement, Transaction)
- Social types (Friendship, Guild, Mission)
- Teacher types (Classroom, Assignment)
- Notification types
- Progress types
- Admin types
- Utility types (ApiResponse, Paginated)
- Constants (RANK_METADATA, DIFFICULTY_MULTIPLIERS)
- Type guards
- Import paths

**Audiencia:** Backend Devs, Frontend Devs
**Prioridad:** P0 - Uso diario

**Conceptos clave:**
- TypeScript types, Interfaces
- Enums, Type guards, Import paths

---

### QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md`
**Tamaño:** 18 KB
**Tiempo de lectura:** 15 min
**Descripción:** Componentes UI más usados (100+ componentes).
**Contiene:**
- Base components (12+)
- Layout components (7+)
- Educational components (10+)
- Specialized components (15+)
- Common components (5+)
- Props interfaces
- Usage examples
- Related hooks
- Theme colors
- Best practices

**Audiencia:** Frontend Devs, UI/UX Designers
**Prioridad:** P0 - Uso diario

**Conceptos clave:**
- React components, UI library
- DetectiveButton, DetectiveCard, Modal
- Props, Hooks, Detective theme

---

### QUICK-REFERENCE/TROUBLESHOOTING.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/TROUBLESHOOTING.md`
**Tamaño:** 22 KB
**Tiempo de lectura:** 20 min
**Descripción:** 20+ problemas comunes con soluciones.
**Contiene:**
- Database issues (5)
- Backend issues (6)
- Frontend issues (7)
- Performance issues (2)
- Síntomas, causas, soluciones
- Comandos de debug
- Emergency commands
- Debug checklist

**Audiencia:** Todos los desarrolladores
**Prioridad:** P0 - Uso frecuente

**Conceptos clave:**
- Troubleshooting, Debugging
- Common problems, Solutions
- Error messages, Fixes

---

### QUICK-REFERENCE/TROUBLESHOOTING-ADVANCED.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/TROUBLESHOOTING-ADVANCED.md`
**Tamaño:** ~15 KB (estimado)
**Tiempo de lectura:** 25 min
**Descripción:** Problemas avanzados y debugging profundo.
**Contiene:**
- Performance profiling
- Memory leaks
- Database query optimization
- Network debugging
- Security issues
- Production incidents

**Audiencia:** Tech Leads, Senior Developers, DevOps
**Prioridad:** P2 - Problemas complejos

---

### QUICK-REFERENCE/FAQ.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/FAQ.md`
**Tamaño:** ~12 KB (estimado)
**Tiempo de lectura:** 15 min
**Descripción:** Preguntas frecuentes (FAQ).
**Contiene:**
- General questions (10+)
- Technical questions (15+)
- Process questions (10+)
- Q&A format
- Links a documentación relevante

**Audiencia:** Todos
**Prioridad:** P1 - Consulta

---

### QUICK-REFERENCE/ONBOARDING-CHECKLIST.md
**Path:** `/home/isem/workspace/workspace-gamilit/docs/QUICK-REFERENCE/ONBOARDING-CHECKLIST.md`
**Tamaño:** 17 KB
**Tiempo de lectura:** 20 min
**Descripción:** Checklist completo de onboarding para nuevos desarrolladores.
**Contiene:**
- Pre-requisitos (software, tools)
- Day 1: Environment setup
- Week 1: Documentation reading, code exploration, first task
- Week 2-4: Sprint participation, good first issues, code reviews
- Month 1: Primera feature end-to-end
- Ongoing learning
- Self-assessment
- Feedback

**Audiencia:** Nuevos desarrolladores, Tech Leads, HR
**Prioridad:** P0 - Onboarding

**Conceptos clave:**
- Onboarding, Setup, First tasks
- Learning path, Checklist

---

## Histórico (Legacy)

**Carpeta:** `/home/isem/workspace/workspace-gamilit/docs/historico-glit/`
**Propósito:** Documentación legacy preservada como referencia histórica
**IMPORTANTE:** NO usar como base para desarrollo actual

**Contiene:**
- 06-sprints/: Sprints históricos (SPRINT-1 a SPRINT-5)
- 09-analysis/: Análisis profundos (backend, database, frontend, gamification)
- implementation-reports/: Reportes de implementación
- Documentos raíz históricos (README.md, INDEX.md, DEPLOYMENT_GUIDE.md, etc.)
- Assets multimedia (PDFs, imágenes, diagramas)

**Audiencia:** Referencia histórica
**Prioridad:** P3 - Solo referencia

---

## Índice Alfabético

```
A
- API-CHEATSHEET.md (QUICK-REFERENCE)
- API-ENDPOINTS.md (03-desarrollo/backend)
- API-REFERENCE.md (02-especificaciones-tecnicas/apis)
- ARQUITECTURA-GENERAL.md (02-especificaciones-tecnicas/arquitectura)

B
- BACKEND-ARCHITECTURE.md (02-especificaciones-tecnicas/arquitectura)

C
- COMANDOS-DESARROLLO.md (QUICK-REFERENCE)
- COMPARATIVE-ANALYSIS-REPORT.md (03-desarrollo/base-de-datos/backup-ddl)
- COMPONENTES-CHEATSHEET.md (QUICK-REFERENCE)
- COMPONENTES-COMPARTIDOS.md (03-desarrollo/frontend)
- CONTRIBUTING.md (raíz)
- CRITICAL-OBJECTS-SUMMARY.md (03-desarrollo/base-de-datos/backup-ddl)
- CRON-JOBS.md (03-desarrollo/backend)

D
- DATOS-SEED.md (03-desarrollo/base-de-datos)
- DEPLOYMENT-GUIDE.md (04-planificacion)
- DIAGRAMAS-ARQUITECTURA.md (02-especificaciones-tecnicas)
- DOCUMENT_INDEX.md (raíz)

E
- ESQUEMA-COMPLETO.md (03-desarrollo/base-de-datos)
- ESTRUCTURA-Y-FEATURES.md (03-desarrollo/frontend)
- ESTRUCTURA-Y-MODULOS.md (03-desarrollo/backend)

F
- FAQ.md (QUICK-REFERENCE)
- FEATURES-IMPLEMENTADAS.md (04-planificacion/features)
- FEATURES-PENDIENTES.md (04-planificacion/features)
- FRONTEND-ARCHITECTURE.md (02-especificaciones-tecnicas/arquitectura)

G
- GLOSARIO-CONCEPTOS.md (01-requerimientos/definiciones)

H
- HISTORIAL-CAMBIOS.md (04-planificacion/correcciones)

I
- INDICES-Y-OPTIMIZACION.md (03-desarrollo/base-de-datos)
- ISSUES-CRITICOS.md (04-planificacion/correcciones)

M
- MECANICAS-EDUCATIVAS.md (03-desarrollo/frontend)
- MIDDLEWARE-Y-SEGURIDAD.md (03-desarrollo/backend)
- MIGRACIONES.md (03-desarrollo/base-de-datos)
- MODULOS-EDUCATIVOS.md (01-requerimientos/modulos)

N
- NAVIGATION.md (raíz)

O
- ONBOARDING-CHECKLIST.md (QUICK-REFERENCE)

Q
- QUICKSTART-BACKEND.md (QUICK-REFERENCE)
- QUICKSTART-FRONTEND.md (QUICK-REFERENCE)
- QUICKSTART-FULLSTACK.md (QUICK-REFERENCE)

R
- README.md (raíz)
- REPORTE-MIGRACION.md (raíz)
- REPORTE-VALIDACION-FINAL.md (raíz)
- ROADMAP-GENERAL.md (04-planificacion/roadmap)
- ROUTING-Y-NAVEGACION.md (03-desarrollo/frontend)

S
- SERVICIOS-PRINCIPALES.md (03-desarrollo/backend)
- SHARED-TYPES-LIBRARY.md (02-especificaciones-tecnicas/tipos-compartidos)
- SISTEMA-ESTADOS.md (03-desarrollo/frontend)
- SISTEMA-GAMIFICACION.md (01-requerimientos/gamificacion)
- SISTEMA-SEGURIDAD.md (02-especificaciones-tecnicas/seguridad)
- SPRINTS-DETALLADOS.md (04-planificacion/sprints)

T
- TEMA-Y-ESTILOS.md (03-desarrollo/frontend)
- TESTING-GUIDE.md (03-desarrollo)
- TIPOS-Y-ENUMS.md (03-desarrollo/base-de-datos)
- TRAZABILIDAD-COMPLETA.md (02-especificaciones-tecnicas)
- TRIGGERS-Y-FUNCIONES.md (03-desarrollo/base-de-datos)
- TROUBLESHOOTING.md (QUICK-REFERENCE)
- TROUBLESHOOTING-ADVANCED.md (QUICK-REFERENCE)
- TYPES-CHEATSHEET.md (QUICK-REFERENCE)
- TYPES-MAPPING.md (02-especificaciones-tecnicas/tipos-compartidos)

V
- VALIDACION-COHERENCIA.md (raíz)
- VALIDATION-REPORT.md (03-desarrollo/base-de-datos/backup-ddl)
- VISION-GENERAL.md (01-requerimientos/proyecto)

W
- WEBSOCKET-REALTIME.md (03-desarrollo/backend)
```

---

## Índice por Palabras Clave

**Nota:** Use este índice para búsqueda rápida por concepto

### Arquitectura
- ARQUITECTURA-GENERAL.md
- BACKEND-ARCHITECTURE.md
- FRONTEND-ARCHITECTURE.md
- DIAGRAMAS-ARQUITECTURA.md

### Backend / API
- BACKEND-ARCHITECTURE.md
- ESTRUCTURA-Y-MODULOS.md
- SERVICIOS-PRINCIPALES.md
- API-ENDPOINTS.md
- API-REFERENCE.md
- API-CHEATSHEET.md
- MIDDLEWARE-Y-SEGURIDAD.md
- WEBSOCKET-REALTIME.md
- CRON-JOBS.md
- QUICKSTART-BACKEND.md

### Base de Datos
- ESQUEMA-COMPLETO.md
- TIPOS-Y-ENUMS.md
- INDICES-Y-OPTIMIZACION.md
- TRIGGERS-Y-FUNCIONES.md
- MIGRACIONES.md
- DATOS-SEED.md

### Componentes / UI
- COMPONENTES-COMPARTIDOS.md
- COMPONENTES-CHEATSHEET.md
- TEMA-Y-ESTILOS.md
- MECANICAS-EDUCATIVAS.md

### Deployment / DevOps
- DEPLOYMENT-GUIDE.md
- COMANDOS-DESARROLLO.md
- TROUBLESHOOTING.md
- TROUBLESHOOTING-ADVANCED.md

### Educación / Contenido
- MODULOS-EDUCATIVOS.md
- MECANICAS-EDUCATIVAS.md
- VISION-GENERAL.md

### Frontend / React
- FRONTEND-ARCHITECTURE.md
- ESTRUCTURA-Y-FEATURES.md
- MECANICAS-EDUCATIVAS.md
- SISTEMA-ESTADOS.md
- COMPONENTES-COMPARTIDOS.md
- ROUTING-Y-NAVEGACION.md
- TEMA-Y-ESTILOS.md
- QUICKSTART-FRONTEND.md

### Gamificación
- SISTEMA-GAMIFICACION.md
- VISION-GENERAL.md

### Onboarding / Setup
- ONBOARDING-CHECKLIST.md
- QUICKSTART-BACKEND.md
- QUICKSTART-FRONTEND.md
- QUICKSTART-FULLSTACK.md
- README.md
- NAVIGATION.md

### Performance / Optimización
- INDICES-Y-OPTIMIZACION.md
- ISSUES-CRITICOS.md (sección Performance)
- TROUBLESHOOTING.md

### Planificación / Gestión
- ROADMAP-GENERAL.md
- SPRINTS-DETALLADOS.md
- FEATURES-PENDIENTES.md
- FEATURES-IMPLEMENTADAS.md
- ISSUES-CRITICOS.md
- HISTORIAL-CAMBIOS.md

### Seguridad
- SISTEMA-SEGURIDAD.md
- MIDDLEWARE-Y-SEGURIDAD.md
- ISSUES-CRITICOS.md (sección Security)

### Testing / QA
- TESTING-GUIDE.md
- FEATURES-IMPLEMENTADAS.md (para conocer qué probar)
- ISSUES-CRITICOS.md (bugs conocidos)

### Types / TypeScript
- TYPES-MAPPING.md
- SHARED-TYPES-LIBRARY.md
- TYPES-CHEATSHEET.md
- TIPOS-Y-ENUMS.md

### Troubleshooting / Debug
- TROUBLESHOOTING.md
- TROUBLESHOOTING-ADVANCED.md
- FAQ.md
- ISSUES-CRITICOS.md

---

## Cómo Usar Este Índice

### Método 1: Búsqueda por Nombre
Si sabes el nombre del documento, usa el índice alfabético arriba.

### Método 2: Búsqueda por Concepto
Si buscas información sobre un tema, usa el índice por palabras clave.

### Método 3: Búsqueda por Rol
Consulta [NAVIGATION.md](./NAVIGATION.md) para rutas recomendadas por rol.

### Método 4: Búsqueda en Terminal
```bash
cd /home/isem/workspace/workspace-gamilit/docs
grep -r "concepto_búsqueda" .
```

### Método 5: Búsqueda en VSCode
1. Abre la carpeta docs en VSCode
2. Presiona Ctrl+Shift+F (Windows/Linux) o Cmd+Shift+F (Mac)
3. Escribe tu término de búsqueda
4. Revisa los resultados

---

## Estadísticas de Documentación

**Total de documentos principales:** 56
**Total de READMEs de sección:** 10+
**Tamaño total:** ~1.6 MB
**Palabras totales:** ~152,727 palabras
**Tiempo de lectura total:** ~30-40 horas (lectura completa)

**Distribución por categoría:**
- Raíz: 7 docs (~125 KB)
- 01-requerimientos: 4 docs (~48 KB)
- 02-especificaciones-tecnicas: 10 docs (~120 KB)
- 03-desarrollo: 19 docs (~438 KB)
- 04-planificacion: 7 docs (~144 KB)
- QUICK-REFERENCE: 11 docs (~118 KB)

**Documentos más largos:**
1. INDICES-Y-OPTIMIZACION.md (34 KB)
2. README.md (35 KB)
3. ISSUES-CRITICOS.md (32 KB)
4. FEATURES-IMPLEMENTADAS.md (32 KB)
5. TRIGGERS-Y-FUNCIONES.md (31 KB)

**Documentos más cortos:**
1. GLOSARIO-CONCEPTOS.md (8 KB)
2. QUICKSTART-BACKEND.md (9 KB)
3. ROADMAP-GENERAL.md (12 KB)

---

## Mantenimiento de Este Índice

**Actualizar cuando:**
- Se crea un nuevo documento
- Se renombra un documento
- Se mueve un documento a otra carpeta
- Se actualiza significativamente el contenido

**Responsable:** Tech Lead Team

**Última actualización:** 27 de Octubre, 2025

---

## Feedback

¿Falta algún documento en este índice? ¿Descripción incorrecta?

**Reporta feedback:**
- Slack: #glit-docs
- GitHub Issue: Label `documentation`
- Direct message: @tech-lead

---

**[⬆ Volver arriba](#índice-de-documentos---gamilit-platform)**
