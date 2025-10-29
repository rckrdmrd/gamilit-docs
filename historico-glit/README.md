# GAMILIT Platform - Documentación del Proyecto

![Estado del Proyecto](https://img.shields.io/badge/Estado-En%20Desarrollo-yellow)
![Progreso](https://img.shields.io/badge/Progreso-18%25-orange)
![Mecánicas](https://img.shields.io/badge/Mecánicas-5%2F27-blue)
![Versión](https://img.shields.io/badge/Versión-1.0.0-green)

## 📑 Tabla de Contenido

- [Introducción](#introducción)
- [Estado Actual del Proyecto](#estado-actual-del-proyecto)
- [Estructura de Documentación](#-estructura-de-documentación)
  - [Descripción de Carpetas Principales](#descripción-de-carpetas-principales)
  - [Archivos SQL Organizados](#-archivos-sql-organizados-por-tipo)
- [Arquitectura Backend con Node.js + PostgreSQL](#-arquitectura-backend-con-nodejs--postgresql)
- [Quick Start](#quick-start)
- [Navegación por Secciones](#navegación-por-secciones)
- [Roadmap Resumido](#roadmap-resumido)
- [Stack Tecnológico](#stack-tecnológico)
- [Convenciones de Nombres](#-convenciones-de-nombres)
- [Mantenimiento](#-mantenimiento)
- [Changelog y Recursos](#changelog)
- [Referencias](#referencias)

---

## Introducción

**GAMILIT Platform** es una plataforma educativa innovadora que fusiona **comprensión lectora**, **temática detectivesca**, **cultura maya** y la inspiradora figura de **Marie Curie** como científica detective. Transforma el aprendizaje en una aventura gamificada donde los estudiantes se convierten en "detectives científicos" que resuelven misterios mientras desarrollan habilidades de comprensión lectora.

### Características Principales

- **Sistema de Rangos Maya Progresivos**: NACOM → BATAB → HOLCATTE → GUERRERO → MERCENARIO
- **Economía ML Coins**: Monedas virtuales balanceadas con sistema de recompensas
- **27 Mecánicas de Ejercicios**: Desde crucigramas hasta análisis multimedia
- **Narrativa Científica**: Marie Curie como "Gran Detective Científica"
- **5 Niveles de Comprensión**: Literal → Inferencial → Crítica → Digital → Producción
- **Sistema de Logros**: 20+ achievements temáticos
- **Power-ups Detectivescos**: Herramientas para resolver casos

---

### Quick Overview

- [Project README](./README.md)
- [Project Vision](./00-overview/project-vision.md)
- [Database Executive Summary](./00-overview/database-executive-summary.md)
- [Current Status](./00-overview/current-status.md)
- [Project Roadmap](./00-overview/project-roadmap.md)

---

## Estado Actual del Proyecto

### Resumen Ejecutivo

| Aspecto | Estado | Progreso |
|---------|---------|----------|
| **Mecánicas Educativas** | En desarrollo | **5/27 (18%)** |
| **Sistema de Gamificación** | Base implementada | **70%** |
| **Arquitectura Backend** | Diseñada | **95%** |
| **Componentes UI** | Core funcional | **60%** |
| **Base de Datos** | Esquemas completos | **95%** |
| **Sistema de Rangos Maya** | Esquema definido | **40%** |

### Mecánicas Implementadas (5/27)

- **Crucigrama Científico Marie Curie** - Módulo 1 (Comprensión Literal)
- **Línea de Tiempo Marie Curie** - Auxiliar
- **Sopa de Letras Científica** - Módulo 1 (Comprensión Literal)
- **Mapa Conceptual Marie Curie** - Auxiliar
- **Emparejamiento Marie Curie** - Módulo 1 (Comprensión Literal)

### Mecánicas Pendientes (22/27)

#### Módulo 2 - Comprensión Inferencial (4 mecánicas)
- Detective Textual
- Construcción de Hipótesis
- Predicción Narrativa
- Puzzle de Contexto
- Rueda de Inferencias

#### Módulo 3 - Comprensión Crítica (5 mecánicas)
- Tribunal de Opiniones
- Debate Digital
- Análisis de Fuentes
- Podcast Argumentativo
- Matriz de Perspectivas

#### Módulo 4 - Lectura Digital (5 mecánicas)
- Verificador Fake News
- Infografía Interactiva
- Quiz TikTok
- Navegación Hipertextual
- Análisis de Memes

#### Módulo 5 - Producción Lectora (3 mecánicas)
- Diario Interactivo
- Resumen Visual
- Cápsula del Tiempo

#### Auxiliares (5 mecánicas adicionales)
- Comprensión Auditiva
- Collage Digital
- Texto en Movimiento
- Call to Action

---

## 📁 Estructura de Documentación

```
workspace-gamilit/docs/historico-glit/
├── README.md                          # Este archivo - Índice maestro
├── INDEX.md                           # Índice de documentación técnica
├── CLEANUP_SUMMARY.md                 # Resumen de limpieza y reorganización
│
├── 00-overview/                       # 📋 Visión general del proyecto
│   ├── project-vision.md             # Visión, objetivos y propuesta de valor
│   ├── project-roadmap.md            # Roadmap de 40 semanas
│   ├── current-status.md             # Estado actual detallado
│   ├── database-executive-summary.md # Resumen ejecutivo de base de datos
│   └── migration-implementation-plan.md  # Plan de migración a Node.js + PostgreSQL
│
├── 01-architecture/                   # 🏗️ Arquitectura técnica
│   ├── system-architecture.md        # Arquitectura Single-SPA
│   ├── database-design.md            # Esquemas PostgreSQL
│   ├── frontend-structure.md         # Estructura frontend
│   └── nodejs-backend-architecture.md # Arquitectura Node.js backend
│
├── 02-setup/                          # ⚙️ Configuración y setup
│   ├── local-development.md          # Setup ambiente desarrollo
│   ├── environment-variables.md      # Variables de entorno
│   ├── postgresql-installation.md    # Instalación PostgreSQL standalone
│   └── testing-guide.md              # Guía de testing completa
│
├── 03-frontend/                       # 🎨 Frontend components
│   ├── component-system.md           # Sistema de componentes
│   ├── microfrontends-guide.md       # Guía microfrontends
│   ├── state-management.md           # Manejo de estado
│   ├── design-system/                # Sistema de diseño
│   ├── features/                     # Features por módulo
│   ├── guides/                       # Guías de implementación
│   └── phase-reports/                # Reportes de fases completadas
│
├── 04-gamification/                   # 🎮 Sistema GAMILIT
│   ├── maya-ranking-system.md        # Sistema de rangos maya
│   ├── ml-coins-economy.md           # Economía ML Coins
│   └── achievements-system.md        # Sistema de logros
│
├── 04-user-stories/                   # 📖 User stories
│   └── [User stories por módulo]
│
├── 05-educational-modules/            # 📚 Módulos educativos
│   ├── module-01-marie-life.md       # Módulo 1: Comprensión Literal
│   ├── module-02-radioactivity.md    # Módulo 2: Comprensión Inferencial
│   ├── module-03-scientific-method.md # Módulo 3: Comprensión Crítica
│   ├── module-04-women-science.md    # Módulo 4: Lectura Digital
│   └── module-05-modern-physics.md   # Módulo 5: Producción Lectora
│
├── 05-tasks/                          # ✅ Tareas y tracking
│   └── [Tareas de desarrollo]
│
├── 06-database/                       # 🗄️ Base de datos
│   ├── schema-overview.md            # Vista general de esquemas
│   ├── migrations-guide.md           # Guía de migraciones
│   ├── database-migration.md         # Guía completa de implementación PostgreSQL
│   ├── database-comparison-report.md # Análisis docs vs implementación
│   ├── ddl-extraction-report.md      # Reporte de generación DDL
│   ├── ddl-reference.md              # Referencia completa DDL
│   ├── ddl/                          # 📂 Archivos SQL DDL (9 archivos, 1.3 MB)
│   │   ├── 01-schemas.sql            # Definición de esquemas
│   │   ├── 02-types.sql              # Tipos personalizados (94 KB)
│   │   ├── 03-tables.sql             # 43 tablas (98 KB)
│   │   ├── 04-functions.sql          # 40 funciones (864 KB)
│   │   ├── 05-triggers.sql           # Triggers
│   │   ├── 06-indexes.sql            # 279 índices (64 KB)
│   │   ├── 07-rls-policies.sql       # 60 políticas RLS (105 KB)
│   │   ├── 08-views.sql              # Vistas
│   │   ├── 09-sequences.sql          # Secuencias
│   │   ├── EXECUTION_ORDER.md        # Orden de ejecución DDL
│   │   ├── NOTES.md                  # Notas de implementación
│   │   └── README.md                 # Guía de uso de DDL
│   ├── scripts/                      # 🔧 Scripts de automatización
│   │   ├── create-database.sh        # Crear DB y usuarios
│   │   ├── execute-ddl.sh            # Ejecutar DDL
│   │   ├── seed-data.sh              # Cargar datos iniciales
│   │   ├── validate-migration.sh     # Validar instalación
│   │   └── rollback.sh               # Script de rollback
│   └── seed/                         # 🌱 Datos iniciales
│       └── [Archivos de datos de prueba]
│
├── 06-sprints/                        # 🏃 Sprints de desarrollo
│   └── [Planificación de sprints]
│
├── 07-mechanics/                      # 🎯 Mecánicas de ejercicios
│   ├── implemented-mechanics.md      # Mecánicas implementadas (5/27)
│   └── pending-mechanics.md          # Mecánicas pendientes (22/27)
│
├── 07-tracking/                       # 📊 Seguimiento del proyecto
│   └── [Métricas y progreso]
│
├── 08-technical-docs/                 # 📝 Documentación técnica
│   └── [Documentación técnica detallada]
│
├── 09-analysis/                       # 🔍 Análisis del proyecto
│   └── [Reportes de análisis]
│
├── backend/                           # 🔙 Backend documentation
│   ├── README.md                     # Índice backend
│   ├── implementation-reports/       # Reportes de implementación
│   ├── modules/                      # Documentación por módulo
│   │   ├── admin/                    # Sistema administrativo
│   │   ├── teacher/                  # Panel de profesores
│   │   ├── gamification/             # Sistema de gamificación
│   │   ├── educational/              # Contenido educativo
│   │   └── notifications/            # Sistema de notificaciones
│   └── api-docs/                     # Documentación de APIs
│
├── frontend/                          # 🎨 Frontend documentation
│   ├── README.md                     # Índice frontend
│   ├── phase-reports/                # Reportes de fases
│   ├── features/                     # Docs por feature
│   │   ├── auth/                     # Autenticación
│   │   ├── exercise/                 # Sistema de ejercicios
│   │   ├── gamification/             # Gamificación UI
│   │   ├── admin/                    # Panel admin
│   │   └── leaderboard/              # Sistema de rankings
│   ├── design-system/                # Sistema de diseño
│   └── guides/                       # Guías generales
│
├── database/                          # 💾 Database backup system
│   ├── README.md                     # Guía de backup
│   ├── schema.sql                    # Schema completo (189 KB)
│   ├── data.sql                      # Datos iniciales (88 KB)
│   ├── load_database.sh              # Script de carga
│   └── backup_current.sh             # Script de backup
│
├── implementation-reports/            # 📋 Reportes de implementación
│   └── [Reportes consolidados]
│
└── scripts/                           # 🛠️ Scripts de mantenimiento
    └── verify-structure.sh           # Verificar estructura del proyecto

```

### Descripción de Carpetas Principales

#### 📂 Carpetas Core (00-09)

- **00-overview/**: Visión general, roadmap y planificación estratégica
- **01-architecture/**: Arquitectura del sistema (frontend, backend, base de datos)
- **02-setup/**: Guías de configuración y ambiente de desarrollo
- **03-frontend/**: Documentación de componentes y sistema frontend
- **04-gamification/**: Sistema de gamificación GAMILIT completo
- **05-educational-modules/**: Contenido educativo por módulo
- **06-database/**: Base de datos, DDL, scripts y documentación SQL
- **07-mechanics/**: Mecánicas de ejercicios implementadas y pendientes
- **08-technical-docs/**: Documentación técnica detallada
- **09-analysis/**: Análisis y reportes del proyecto

#### 📂 Carpetas de Implementación

- **backend/**: Documentación completa del backend Node.js
- **frontend/**: Documentación completa del frontend React
- **database/**: Sistema de backup y restauración de base de datos
- **implementation-reports/**: Reportes de features implementadas
- **scripts/**: Scripts de automatización y mantenimiento

#### 📂 Carpetas de Gestión

- **04-user-stories/**: Historias de usuario
- **05-tasks/**: Tareas de desarrollo
- **06-sprints/**: Planificación de sprints
- **07-tracking/**: Seguimiento y métricas

### 📊 Archivos SQL Organizados por Tipo

Los archivos DDL están organizados en orden de ejecución:

1. **01-schemas.sql** (1.3 KB) - Definición de 8 esquemas
2. **02-types.sql** (94 KB) - 25+ tipos personalizados
3. **03-tables.sql** (98 KB) - 43 tablas con constraints
4. **04-functions.sql** (864 KB) - 40 funciones de negocio
5. **05-triggers.sql** (3 KB) - Triggers automáticos
6. **06-indexes.sql** (64 KB) - 279 índices para performance
7. **07-rls-policies.sql** (105 KB) - 60 políticas de seguridad RLS
8. **08-views.sql** - Vistas de base de datos
9. **09-sequences.sql** - Secuencias para IDs

**Total**: ~1.3 MB de DDL puro (sin datos)

---

## 🚀 Arquitectura Backend con Node.js + PostgreSQL

Esta documentación incluye guías completas para la implementación del backend con Node.js, Express y PostgreSQL nativo.

### Documentación de Implementación

#### Archivos DDL Extraídos
Los archivos DDL completos están disponibles en `./06-database/ddl/`:
- **9 Archivos SQL**: Esquemas, tipos, tablas, funciones, triggers, índices, RLS policies
- **Total**: 1.8 MB de DDL puro (sin datos)
- **Cobertura**: 43 tablas, 40 funciones, 279 índices, 60 políticas RLS

#### Guías de Implementación

1. **[Instalación PostgreSQL](./02-setup/postgresql-installation.md)**
   - Instalación PostgreSQL 16+ en Ubuntu/Debian/macOS
   - Configuración de usuarios y permisos
   - Extensiones requeridas (pgcrypto, uuid-ossp)
   - Hardening de seguridad

2. **[Setup de Base de Datos](./06-database/database-migration.md)**
   - Proceso completo de configuración paso a paso
   - Ejecución de DDL en orden correcto
   - Carga de datos iniciales (seed)
   - Validación de instalación
   - Troubleshooting

3. **[Arquitectura Node.js](./01-architecture/nodejs-backend-architecture.md)**
   - Diseño completo de backend Node.js + TypeScript
   - Implementación de autenticación JWT
   - Estructura de proyecto con Express
   - Row Level Security (RLS) con PostgreSQL
   - WebSockets para funcionalidad real-time

4. **[Plan de Implementación](./00-overview/migration-implementation-plan.md)**
   - Roadmap de desarrollo backend
   - Equipo requerido (2-3 desarrolladores)
   - Cronograma detallado
   - Hitos y entregables
   - Métricas de éxito

5. **[Guía de Testing](./02-setup/testing-guide.md)**
   - Estrategia de testing completa
   - Tests unitarios, integración, E2E
   - Testing de backend API
   - Performance testing
   - Criterios de aceptación

#### Análisis y Reportes

- **[Reporte de Comparación](./06-database/database-comparison-report.md)**: Análisis exhaustivo de coherencia entre documentación y base de datos (95% de alineación)
- **[Reporte de Generación DDL](./06-database/ddl-extraction-report.md)**: Resumen ejecutivo de generación DDL
- **[Referencia DDL](./06-database/ddl-reference.md)**: Guía completa de archivos DDL y su uso

### Scripts de Setup Automatizados

**Ubicación**: `/home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/scripts/`

#### Scripts Disponibles

| Script | Descripción | Uso |
|--------|-------------|-----|
| `create-database.sh` | Crea base de datos, usuarios, extensiones | Ejecutar una sola vez |
| `execute-ddl.sh` | Ejecuta todos los DDL en orden correcto | Después de create-database |
| `seed-data.sh` | Carga datos iniciales de prueba | Después de execute-ddl |
| `validate-migration.sh` | Valida instalación completa | Para verificar todo OK |
| `rollback.sh` | Script de rollback en caso de error | Solo si hay problemas |

#### Scripts de Backup

**Ubicación**: `/home/isem/workspace/workspace-gamilit/docs/historico-glit/database/`

| Script | Descripción | Uso |
|--------|-------------|-----|
| `backup_current.sh` | Backup completo de BD (schema + datos) | Ejecutar antes de cambios |
| `load_database.sh` | Restaurar BD desde backup | Para restaurar backup |

### Inicio Rápido del Backend

```bash
# 1. Instalar PostgreSQL (ver postgresql-installation.md)
sudo apt install postgresql-16

# 2. Crear base de datos
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/scripts
./create-database.sh

# 3. Ejecutar DDL (archivos 01-09 en orden)
./execute-ddl.sh

# 4. Cargar datos iniciales
./seed-data.sh

# 5. Validar instalación
./validate-migration.sh

# 6. Verificar estructura del proyecto
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/scripts
./verify-structure.sh

# 7. Setup backend Node.js (pendiente)
cd /home/isem/workspace/projects/glit/backend
npm install
npm run dev
```

### Estado de Implementación Backend

| Componente | Estado | Notas |
|------------|--------|-------|
| **DDL Generation** | ✅ Completo | 9 archivos SQL |
| **Documentación** | ✅ Completo | 5 guías completas |
| **Scripts** | ✅ Completo | 5 scripts automatizados |
| **PostgreSQL Setup** | 📋 Por hacer | Instalación manual |
| **Database Creation** | 📋 Por hacer | Ejecutar scripts |
| **Node.js Backend** | 📋 Por hacer | 8 semanas estimadas |

---

## Quick Start

### Para Nuevos Desarrolladores

1. **Familiarízate con el proyecto**
   - Lee [Visión del Proyecto](./00-overview/project-vision.md)
   - Revisa [Estado Actual](./00-overview/current-status.md)

2. **Comprende la arquitectura**
   - Consulta la arquitectura del sistema en `/home/isem/documents/workspace-glit/docs/consolidated/01-architecture/`
   - Revisa el diseño de base de datos

3. **Explora el código**
   - Ubicación: `/home/isem/documents/workspace-glit/`
   - Componentes: `/src/shared/components/`
   - Ejercicios: `/src/shared/components/exercises/`

4. **Empieza a contribuir**
   - Revisa el [Roadmap](./00-overview/project-roadmap.md)
   - Identifica tareas pendientes
   - Consulta las guías de implementación

### Para Product Owners

1. Lee la [Visión del Proyecto](./00-overview/project-vision.md)
2. Revisa el [Roadmap](./00-overview/project-roadmap.md)
3. Consulta el [Estado Actual](./00-overview/current-status.md)
4. Planifica sprints basándose en prioridades

### Para Diseñadores

1. Revisa el sistema de gamificación en documentación consolidada
2. Explora componentes UI implementados
3. Analiza la temática detective-maya-científica
4. Contribuye con diseños para las 22 mecánicas pendientes

---

## Navegación por Secciones

### Por Rol

#### Desarrolladores Frontend
- [Sistema de Componentes UI](/home/isem/documents/workspace-glit/docs/consolidated/01-architecture/SYSTEM_ARCHITECTURE.md)
- [Mecánicas Implementadas](./00-overview/current-status.md#mecánicas-implementadas)
- Código fuente: `/home/isem/documents/workspace-glit/src/shared/components/`

#### Desarrolladores Backend
- [Diseño de Base de Datos](./01-architecture/database-design.md)
- [Sistema de Gamificación](/home/isem/documents/workspace-glit/docs/consolidated/03-sistema-gamificacion.md)
- [Setup de PostgreSQL](./06-database/database-migration.md)
- [Arquitectura Node.js Backend](./01-architecture/nodejs-backend-architecture.md)
- [Referencia DDL Completa](./06-database/ddl-reference.md)
- Esquemas DDL: `/home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/ddl/`

#### Game Designers
- [Sistema GAMILIT](/home/isem/documents/workspace-glit/docs/consolidated/03-sistema-gamificacion.md)
- [Módulos Educativos](./00-overview/project-vision.md#módulos-educativos)
- [Rangos Maya](./00-overview/project-vision.md#sistema-de-rangos-maya)

#### Project Managers
- [Roadmap Completo](./00-overview/project-roadmap.md)
- [Estado Actual](./00-overview/current-status.md)
- [Métricas de Progreso](./00-overview/current-status.md#métricas-de-progreso)

### Por Tema

#### Sistema Educativo
- [Visión Educativa](./00-overview/project-vision.md#objetivos-educativos)
- [5 Niveles de Comprensión](./00-overview/project-vision.md#niveles-de-comprensión-lectora)
- [27 Mecánicas](./00-overview/current-status.md#mecánicas-pendientes)

#### Gamificación
- [Sistema GAMILIT Completo](/home/isem/documents/workspace-glit/docs/consolidated/03-sistema-gamificacion.md)
- [Rangos Maya](./00-overview/project-vision.md#sistema-de-rangos-maya)
- [Economía ML Coins](./00-overview/project-vision.md#economía-ml-coins)

#### Temática y Narrativa
- [Temática Detective + Maya + Marie Curie](./00-overview/project-vision.md#temática-del-proyecto)
- [Narrativa Científica](./00-overview/project-vision.md#narrativa-científica)
- [Experiencia del Usuario](./00-overview/project-vision.md#experiencia-del-estudiante)

---

## Roadmap Resumido

### Fase 1: Fundamentos (Semanas 1-6) - COMPLETADO
- Sistema técnico base
- Autenticación y multi-tenancy
- Arquitectura Single-SPA

### Fase 2: Sistema Educativo Core (Semanas 7-12) - EN PROGRESO
- **ACTUAL**: 5 mecánicas implementadas
- 5 módulos de comprensión lectora
- Sistema de progreso

### Fase 3: Gamificación Maya (Semanas 13-18) - PENDIENTE
- Sistema ML Coins completo
- Rangos Maya automáticos
- Sistema de achievements

### Fase 4: Mecánicas de Ejercicios (Semanas 19-30) - PENDIENTE
- 22 mecánicas restantes
- Testing y balanceamiento
- Optimización UX

### Fase 5: Sistema Social y Aulas (Semanas 31-36) - PENDIENTE
- Gestión de aulas
- Leaderboards
- Analytics para profesores

### Fase 6: Optimización y Launch (Semanas 37-40) - PENDIENTE
- Performance optimization
- Deploy a producción
- Materiales de marketing

**Progreso Total**: Semana 10 de 40 (25% del tiempo transcurrido)

---

## Stack Tecnológico

### Frontend
- **Framework**: React 19 + TypeScript 5.9
- **Build**: Vite 7.0
- **Architecture**: Single-SPA 6.0 (microfrontends)
- **State**: Zustand 5.0
- **Styling**: Tailwind CSS 4.0
- **Animations**: Framer Motion 10.x

### Backend
- **Runtime**: Node.js 20+ LTS
- **Framework**: Express 4.18+
- **Database**: PostgreSQL 16+
- **Authentication**: JWT + bcrypt
- **Real-time**: Socket.IO 4.6+
- **API Client**: Axios

### Testing & Quality
- **Testing**: Vitest + Testing Library
- **Documentation**: Storybook 9.1
- **Linting**: ESLint + TypeScript ESLint
- **CI/CD**: GitHub Actions

---

## Métricas del Proyecto

### Código
- **Líneas de código**: ~15,000 (estimado)
- **Componentes**: 45+ componentes React
- **Ejercicios implementados**: 5 mecánicas completas
- **Cobertura de tests**: Pendiente implementación

### Base de Datos
- **Esquemas**: 8 esquemas especializados
- **Tablas**: 45+ tablas
- **Tipos personalizados**: 15+ tipos Enum
- **Políticas RLS**: 60+ políticas de seguridad

### Progreso
- **Tiempo transcurrido**: 10 semanas (~25%)
- **Funcionalidades completadas**: ~20%
- **Mecánicas educativas**: 18% (5/27)
- **Sistema de gamificación**: 70% base

---

## Próximos Hitos

### Sprint Inmediato (1-2 semanas)
1. Implementar Achievement Triggers automáticos
2. Sistema de notificaciones y celebraciones
3. Lógica de progresión de Rangos Maya
4. Real-time updates con Socket.IO

### Sprint Corto Plazo (3-4 semanas)
1. Implementar 4 mecánicas de Módulo 2 (Inferencial)
2. Leaderboards globales y por aula
3. Analytics dashboard para profesores
4. Sistema de comodines universal

### Sprint Medio Plazo (2-3 meses)
1. Completar las 27 mecánicas educativas
2. Sistema social y equipos
3. Certificados automáticos
4. Mobile optimization completa

---

## Recursos y Referencias

### Documentación Original
- **Ubicación**: `/home/isem/documents/workspace-glit/docs/`
- **Análisis**: `/home/isem/documents/workspace-glit/docs/analysis/`
- **Consolidada**: `/home/isem/documents/workspace-glit/docs/consolidated/`

### Código Fuente
- **Frontend**: `/home/isem/documents/workspace-glit/src/`
- **Componentes**: `/home/isem/documents/workspace-glit/src/shared/components/`
- **Ejercicios**: `/home/isem/documents/workspace-glit/src/shared/components/exercises/`
- **Stores**: `/home/isem/documents/workspace-glit/src/shared/stores/`

### Base de Datos
- **Esquemas DDL**: `/home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/ddl/`
- **Scripts de Setup**: `/home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/scripts/`
- **Datos de Prueba**: `/home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/seed/`

### Planificación
- **Epics**: `/home/isem/documents/workspace-glit/planning/epics/`
- **Sprints**: `/home/isem/documents/workspace-glit/planning/sprints/`
- **Features**: `/home/isem/documents/workspace-glit/planning/features/`

---

## Contacto y Contribución

### Roles del Equipo
- **Tech Lead**: Responsable de arquitectura y decisiones técnicas
- **Frontend Dev**: Implementación de componentes y ejercicios
- **Backend Dev**: Base de datos y lógica de gamificación
- **Game Designer**: Diseño de mecánicas educativas
- **UI/UX Designer**: Experiencia de usuario y diseño visual

### Proceso de Contribución
1. Revisa la documentación relevante
2. Identifica tarea en el roadmap
3. Crea branch desde develop
4. Implementa con tests
5. Solicita code review
6. Merge a develop tras aprobación

### Convenciones
- **Commits**: Conventional Commits (feat:, fix:, docs:, etc.)
- **Branches**: feature/, bugfix/, hotfix/
- **Code Style**: ESLint + Prettier
- **TypeScript**: Strict mode habilitado

---

## 📛 Convenciones de Nombres

El proyecto sigue convenciones estrictas de nomenclatura para mantener la consistencia y organización:

### Estructura de Carpetas

#### Carpetas Numeradas (00-09)
- **Formato**: `##-nombre-descriptivo/`
- **Propósito**: Carpetas core ordenadas por importancia
- **Ejemplos**:
  - `00-overview/` - Visión general (siempre primero)
  - `01-architecture/` - Arquitectura técnica
  - `06-database/` - Base de datos

#### Carpetas de Implementación
- **Formato**: `nombre-descriptivo/` (sin números)
- **Propósito**: Documentación de implementación específica
- **Ejemplos**: `backend/`, `frontend/`, `database/`, `scripts/`

### Archivos de Documentación

#### Archivos Markdown
- **Formato**: `nombre-descriptivo.md` (kebab-case)
- **Ejemplos**:
  - `project-vision.md` - Documentos conceptuales
  - `database-design.md` - Documentos técnicos
  - `maya-ranking-system.md` - Features específicas

#### Archivos Especiales
- **README.md**: Índice de cada carpeta
- **CHANGELOG.md**: Historial de cambios
- **CLEANUP_SUMMARY.md**: Resumen de limpieza y reorganización

### Archivos SQL

#### Archivos DDL
- **Formato**: `##-nombre-descriptivo.sql`
- **Orden de ejecución**: 01 → 09
- **Ejemplos**:
  - `01-schemas.sql` - Primero en ejecutar
  - `03-tables.sql` - Después de types
  - `07-rls-policies.sql` - Políticas de seguridad

#### Archivos de Datos
- **Formato**: `nombre-descriptivo.sql`
- **Ejemplos**:
  - `schema.sql` - Schema completo
  - `data.sql` - Datos iniciales
  - `seed-data.sql` - Datos de prueba

### Scripts

#### Scripts de Shell
- **Formato**: `nombre-accion.sh` (kebab-case)
- **Permisos**: Ejecutables (chmod +x)
- **Ejemplos**:
  - `verify-structure.sh` - Verificación
  - `create-database.sh` - Creación
  - `backup-current.sh` - Backup

### Reportes y Summaries

#### Archivos de Reporte
- **Formato**: `NOMBRE_REPORTE.md` (UPPER_SNAKE_CASE)
- **Propósito**: Documentos importantes de resumen
- **Ejemplos**:
  - `CLEANUP_SUMMARY.md` - Resumen de limpieza
  - `IMPLEMENTATION_REPORT.md` - Reporte de implementación
  - `EXECUTION_ORDER.md` - Orden de ejecución

### Carpetas de Features

#### Frontend Features
- **Ubicación**: `/frontend/features/nombre-feature/`
- **Ejemplos**:
  - `/frontend/features/auth/`
  - `/frontend/features/exercise/`
  - `/frontend/features/gamification/`

#### Backend Modules
- **Ubicación**: `/backend/modules/nombre-modulo/`
- **Ejemplos**:
  - `/backend/modules/admin/`
  - `/backend/modules/teacher/`
  - `/backend/modules/notifications/`

---

## 🔧 Mantenimiento

### Scripts de Verificación

#### Verificar Estructura del Proyecto
```bash
# Ejecutar script de verificación
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/scripts
./verify-structure.sh

# Verificar que todas las carpetas existen
# Verificar que archivos críticos están presentes
# Validar convenciones de nombres
```

**Ubicación**: `/home/isem/workspace/workspace-gamilit/docs/historico-glit/scripts/verify-structure.sh`

### Sistema de Backup de Base de Datos

#### Backup Automático
```bash
# Backup completo de la base de datos
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/database
./backup_current.sh

# Genera:
# - schema.sql (estructura completa)
# - data.sql (datos)
# - Timestamp para versionado
```

#### Restauración
```bash
# Cargar base de datos desde backup
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/database
./load_database.sh

# Restaura schema y datos automáticamente
```

### Scripts de Base de Datos

#### Crear Base de Datos
```bash
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/scripts
./create-database.sh
```

#### Ejecutar DDL
```bash
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/scripts
./execute-ddl.sh
```

#### Cargar Datos Iniciales
```bash
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/scripts
./seed-data.sh
```

#### Validar Instalación
```bash
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/scripts
./validate-migration.sh
```

### Limpieza y Organización

#### Resumen de Última Limpieza
- **Archivo**: `/home/isem/workspace/workspace-gamilit/docs/historico-glit/CLEANUP_SUMMARY.md`
- **Contenido**:
  - 60 archivos reorganizados
  - ~8 MB de espacio liberado
  - Estructura clara y mantenible
  - Sistema de backup completo

#### Verificar Links Internos
```bash
# Buscar links rotos en documentación
cd /home/isem/workspace/docs/projects/glit
grep -r "\[.*\](.*\.md)" --include="*.md" | grep -v "^Binary"
```

### Mantenimiento Regular

#### Tareas Semanales
- [ ] Verificar estructura con `verify-structure.sh`
- [ ] Backup de base de datos con `backup_current.sh`
- [ ] Revisar logs de scripts de verificación
- [ ] Actualizar métricas de progreso en README

#### Tareas Mensuales
- [ ] Revisar y actualizar convenciones de nombres
- [ ] Consolidar documentación redundante
- [ ] Actualizar INDEX.md con nuevos archivos
- [ ] Verificar que todos los README estén actualizados

#### Tareas Trimestrales
- [ ] Auditoría completa de documentación
- [ ] Limpieza de archivos obsoletos
- [ ] Actualización de roadmap y métricas
- [ ] Revisión de arquitectura y decisiones técnicas

---

## 📚 Referencias

### Documentación Relacionada

- **[INDEX.md](./INDEX.md)** - Índice técnico completo
- **[CLEANUP_SUMMARY.md](./CLEANUP_SUMMARY.md)** - Resumen de limpieza y reorganización
- **[scripts/verify-structure.sh](./scripts/verify-structure.sh)** - Script de verificación

### Guías de Implementación

- **[PostgreSQL Installation](./02-setup/postgresql-installation.md)** - Instalación de PostgreSQL
- **[Database Migration](./06-database/database-migration.md)** - Migración de base de datos
- **[Node.js Backend Architecture](./01-architecture/nodejs-backend-architecture.md)** - Arquitectura backend
- **[Testing Guide](./02-setup/testing-guide.md)** - Guía de testing

### Reportes Técnicos

- **[Database Comparison Report](./06-database/database-comparison-report.md)** - Análisis de coherencia
- **[DDL Extraction Report](./06-database/ddl-extraction-report.md)** - Generación DDL
- **[DDL Reference](./06-database/ddl-reference.md)** - Referencia completa DDL

---

## Changelog

### v1.0.1 - Reorganización y Limpieza (Octubre 2025)
- Reorganización completa de estructura de documentación
- 60 archivos movidos a ubicaciones correctas
- ~8 MB de espacio liberado (logs y archivos temporales)
- Sistema de backup de base de datos implementado
- Scripts de verificación y mantenimiento creados
- Convenciones de nombres establecidas y documentadas
- Referencias actualizadas a CLEANUP_SUMMARY.md

### v1.0.0 - Estado Actual (Octubre 2024)
- 5 mecánicas educativas implementadas
- Sistema base de gamificación funcional
- Componentes UI core
- Base de datos diseñada
- Documentación consolidada

### Próxima versión (v1.1.0)
- Achievement triggers automáticos
- Sistema de notificaciones
- Rangos Maya automáticos
- 4 mecánicas de Módulo 2

---

## Licencia y Uso

Este proyecto es propiedad de GAMILIT Platform. Todos los derechos reservados.

La documentación técnica es de uso interno para el equipo de desarrollo.

---

*"En la ciencia como en la detección, la observación precisa es el primer paso hacia la verdad."*
**- Marie Curie, Gran Detective Científica**

---

## 📌 Recursos Importantes

### Documentos Clave

| Documento | Descripción | Ubicación |
|-----------|-------------|-----------|
| **README.md** | Este archivo - Índice maestro | `/home/isem/workspace/workspace-gamilit/docs/historico-glit/` |
| **INDEX.md** | Índice técnico detallado | `/home/isem/workspace/workspace-gamilit/docs/historico-glit/` |
| **CLEANUP_SUMMARY.md** | Resumen de reorganización | `/home/isem/workspace/workspace-gamilit/docs/historico-glit/` |
| **verify-structure.sh** | Script de verificación | `/home/isem/workspace/workspace-gamilit/docs/historico-glit/scripts/` |

### Enlaces Rápidos

#### Configuración Inicial
- [Instalación PostgreSQL](./02-setup/postgresql-installation.md)
- [Setup Local Development](./02-setup/local-development.md)
- [Variables de Entorno](./02-setup/environment-variables.md)

#### Arquitectura
- [System Architecture](./01-architecture/system-architecture.md)
- [Database Design](./01-architecture/database-design.md)
- [Node.js Backend Architecture](./01-architecture/nodejs-backend-architecture.md)

#### Base de Datos
- [DDL Reference](./06-database/ddl-reference.md)
- [Database Migration Guide](./06-database/database-migration.md)
- [Database Comparison Report](./06-database/database-comparison-report.md)

#### Frontend
- [Component System](./03-frontend/component-system.md)
- [Microfrontends Guide](./03-frontend/microfrontends-guide.md)
- [State Management](./03-frontend/state-management.md)

---

## ✨ Novedades de esta Versión

### Agregado en v1.0.1
- ✅ **Estructura de Documentación completa**: Carpetas organizadas con nomenclatura clara
- ✅ **Archivos SQL DDL**: 9 archivos organizados (1.3 MB total)
- ✅ **Convenciones de Nombres**: Guía completa de nomenclatura
- ✅ **Sección de Mantenimiento**: Scripts y tareas de mantenimiento
- ✅ **Referencias Actualizadas**: Links a CLEANUP_SUMMARY.md y scripts
- ✅ **Tabla de Contenido**: Navegación mejorada del README
- ✅ **Scripts de Verificación**: verify-structure.sh para validar proyecto

### Mejoras en Documentación
- Descripción detallada de cada carpeta principal
- Organización de archivos SQL por tipo y orden de ejecución
- Guía de scripts de base de datos con tablas descriptivas
- Enlaces directos a documentación técnica
- Sección de recursos importantes para acceso rápido

---

**Última actualización**: 21 de Octubre de 2025
**Versión de documentación**: 1.0.1
**Próxima revisión**: Diciembre 2025
**Changelog completo**: Ver sección [Changelog](#changelog)
