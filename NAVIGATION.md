# Guía de Navegación - Documentación GAMILIT

**Versión:** 1.0
**Última actualización:** 27 de Octubre, 2025
**Propósito:** Guía interactiva para navegar la documentación según tu rol y necesidad

---

## Tabla de Contenidos

1. [Vista General de la Estructura](#vista-general-de-la-estructura)
2. [Navegación por Rol](#navegación-por-rol)
3. [Navegación por Necesidad](#navegación-por-necesidad)
4. [Árbol Completo de Documentación](#árbol-completo-de-documentación)
5. [Flujos de Lectura Recomendados](#flujos-de-lectura-recomendados)
6. [Búsqueda Rápida](#búsqueda-rápida)

---

## Vista General de la Estructura

La documentación de GAMILIT está organizada en **6 categorías principales**:

```
/home/isem/workspace/workspace-gamilit/docs/
│
├── 01-requerimientos/              ← QUÉ construir (Funcional)
│   ├── proyecto/                   ← Visión y alcance
│   ├── modulos/                    ← Módulos educativos
│   ├── gamificacion/               ← Sistema de gamificación
│   └── definiciones/               ← Glosario y conceptos
│
├── 02-especificaciones-tecnicas/   ← CÓMO está construido (Técnico)
│   ├── arquitectura/               ← Diseño del sistema
│   ├── apis/                       ← Catálogo de APIs
│   ├── tipos-compartidos/          ← Types TypeScript
│   └── seguridad/                  ← Seguridad y autenticación
│
├── 03-desarrollo/                  ← IMPLEMENTACIÓN (Código)
│   ├── backend/                    ← Node.js + Express
│   ├── frontend/                   ← React + TypeScript
│   ├── base-de-datos/              ← PostgreSQL
│   └── integraciones/              ← Servicios externos
│
├── 04-planificacion/               ← CUÁNDO y QUIÉN (Gestión)
│   ├── roadmap/                    ← Timeline
│   ├── sprints/                    ← Sprints Scrum
│   ├── features/                   ← Backlog
│   └── correcciones/               ← Issues y changelog
│
├── QUICK-REFERENCE/                ← GUÍAS RÁPIDAS (Consulta)
│   ├── Quickstart guides           ← Setup en 30 minutos
│   ├── Cheatsheets                 ← Comandos y referencias
│   └── Troubleshooting             ← Resolución de problemas
│
└── historico-glit/                 ← HISTÓRICO (Archivo)
    └── Documentación legacy preservada (NO usar para desarrollo)
```

---

## Navegación por Rol

### 👨‍💼 Stakeholder / Product Manager

**Tu objetivo:** Entender el negocio, valor y progreso del proyecto

**Ruta recomendada (2 horas):**

1. **Inicio:** [README.md](./README.md) - Visión general (15 min)
2. **Negocio:** [01-requerimientos/proyecto/VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md) - Visión de producto (20 min)
3. **Producto:** [01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md) - Diferenciador clave (30 min)
4. **Pedagogía:** [01-requerimientos/modulos/MODULOS-EDUCATIVOS.md](./01-requerimientos/modulos/MODULOS-EDUCATIVOS.md) - Contenido educativo (25 min)
5. **Plan:** [04-planificacion/roadmap/ROADMAP-GENERAL.md](./04-planificacion/roadmap/ROADMAP-GENERAL.md) - Timeline y presupuesto (20 min)
6. **Estado:** [04-planificacion/features/FEATURES-IMPLEMENTADAS.md](./04-planificacion/features/FEATURES-IMPLEMENTADAS.md) - Qué está hecho (30 min)

**Consultas frecuentes:**
- Issues críticos: [04-planificacion/correcciones/ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md)
- Cambios recientes: [04-planificacion/correcciones/HISTORIAL-CAMBIOS.md](./04-planificacion/correcciones/HISTORIAL-CAMBIOS.md)

---

### 👨‍💻 Backend Developer

**Tu objetivo:** Implementar endpoints, servicios y lógica de negocio

**Ruta de onboarding (6 horas):**

1. **Quick Start:** [QUICK-REFERENCE/QUICKSTART-BACKEND.md](./QUICK-REFERENCE/QUICKSTART-BACKEND.md) - Setup en 30 min
2. **Stack:** [02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) - Tecnologías (25 min)
3. **Arquitectura Backend:** [02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md) - Diseño (40 min)
4. **Base de Datos:** [03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) - Modelo de datos (45 min)
5. **Módulos:** [03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md](./03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md) - Organización del código (35 min)
6. **APIs:** [03-desarrollo/backend/API-ENDPOINTS.md](./03-desarrollo/backend/API-ENDPOINTS.md) - Endpoints existentes (30 min)
7. **Seguridad:** [03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md](./03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md) - Auth y middlewares (40 min)
8. **Servicios:** [03-desarrollo/backend/SERVICIOS-PRINCIPALES.md](./03-desarrollo/backend/SERVICIOS-PRINCIPALES.md) - Lógica de negocio (35 min)

**Referencias diarias:**
- Comandos: [QUICK-REFERENCE/COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md)
- API Cheatsheet: [QUICK-REFERENCE/API-CHEATSHEET.md](./QUICK-REFERENCE/API-CHEATSHEET.md)
- Types: [QUICK-REFERENCE/TYPES-CHEATSHEET.md](./QUICK-REFERENCE/TYPES-CHEATSHEET.md)
- Troubleshooting: [QUICK-REFERENCE/TROUBLESHOOTING.md](./QUICK-REFERENCE/TROUBLESHOOTING.md)

**Profundización:**
- Triggers y funciones: [03-desarrollo/base-de-datos/TRIGGERS-Y-FUNCIONES.md](./03-desarrollo/base-de-datos/TRIGGERS-Y-FUNCIONES.md)
- WebSocket: [03-desarrollo/backend/WEBSOCKET-REALTIME.md](./03-desarrollo/backend/WEBSOCKET-REALTIME.md)
- Cron Jobs: [03-desarrollo/backend/CRON-JOBS.md](./03-desarrollo/backend/CRON-JOBS.md)
- Optimización DB: [03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md](./03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md)

---

### 👨‍🎨 Frontend Developer

**Tu objetivo:** Crear componentes, mecánicas y gestionar estado

**Ruta de onboarding (5 horas):**

1. **Quick Start:** [QUICK-REFERENCE/QUICKSTART-FRONTEND.md](./QUICK-REFERENCE/QUICKSTART-FRONTEND.md) - Setup en 30 min
2. **Stack:** [02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) - Tecnologías (25 min)
3. **Arquitectura Frontend:** [02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md) - Diseño (35 min)
4. **Estructura:** [03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md](./03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md) - Feature-sliced (40 min)
5. **Mecánicas:** [03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) - 33 mecánicas (50 min)
6. **Estado:** [03-desarrollo/frontend/SISTEMA-ESTADOS.md](./03-desarrollo/frontend/SISTEMA-ESTADOS.md) - Zustand stores (35 min)
7. **Componentes:** [03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md](./03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md) - UI library (30 min)
8. **Routing:** [03-desarrollo/frontend/ROUTING-Y-NAVEGACION.md](./03-desarrollo/frontend/ROUTING-Y-NAVEGACION.md) - Rutas (25 min)
9. **Tema:** [03-desarrollo/frontend/TEMA-Y-ESTILOS.md](./03-desarrollo/frontend/TEMA-Y-ESTILOS.md) - Detective theme (20 min)

**Referencias diarias:**
- Comandos: [QUICK-REFERENCE/COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md)
- Componentes: [QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md](./QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md)
- Types: [QUICK-REFERENCE/TYPES-CHEATSHEET.md](./QUICK-REFERENCE/TYPES-CHEATSHEET.md)
- APIs: [QUICK-REFERENCE/API-CHEATSHEET.md](./QUICK-REFERENCE/API-CHEATSHEET.md)
- Troubleshooting: [QUICK-REFERENCE/TROUBLESHOOTING.md](./QUICK-REFERENCE/TROUBLESHOOTING.md)

---

### 🏗️ Tech Lead / Arquitecto

**Tu objetivo:** Comprender decisiones arquitectónicas y liderar el equipo

**Ruta completa (8 horas):**

1. **Visión:** [README.md](./README.md) + [01-requerimientos/proyecto/VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md) (30 min)
2. **Arquitectura General:** [02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) (30 min)
3. **Backend Deep Dive:** [02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md) (40 min)
4. **Frontend Deep Dive:** [02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md) (35 min)
5. **Base de Datos:** [03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) (45 min)
6. **Tipos y ENUMs:** [03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md](./03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md) (30 min)
7. **Optimización:** [03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md](./03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md) (45 min)
8. **Seguridad:** [02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) (45 min)
9. **Trazabilidad:** [02-especificaciones-tecnicas/TRAZABILIDAD-COMPLETA.md](./02-especificaciones-tecnicas/TRAZABILIDAD-COMPLETA.md) (40 min)
10. **Types Mapping:** [02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md) (35 min)
11. **Diagramas:** [02-especificaciones-tecnicas/DIAGRAMAS-ARQUITECTURA.md](./02-especificaciones-tecnicas/DIAGRAMAS-ARQUITECTURA.md) (30 min)
12. **Issues Críticos:** [04-planificacion/correcciones/ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md) (45 min)
13. **Testing:** [03-desarrollo/TESTING-GUIDE.md](./03-desarrollo/TESTING-GUIDE.md) (40 min)
14. **Deployment:** [04-planificacion/DEPLOYMENT-GUIDE.md](./04-planificacion/DEPLOYMENT-GUIDE.md) (50 min)

**Gestión del equipo:**
- Roadmap: [04-planificacion/roadmap/ROADMAP-GENERAL.md](./04-planificacion/roadmap/ROADMAP-GENERAL.md)
- Sprints: [04-planificacion/sprints/SPRINTS-DETALLADOS.md](./04-planificacion/sprints/SPRINTS-DETALLADOS.md)
- Backlog: [04-planificacion/features/FEATURES-PENDIENTES.md](./04-planificacion/features/FEATURES-PENDIENTES.md)

---

### 🧪 QA / Tester

**Tu objetivo:** Validar funcionalidad, encontrar bugs, garantizar calidad

**Ruta de onboarding (4 horas):**

1. **Visión:** [README.md](./README.md) - Qué es GAMILIT (15 min)
2. **Features:** [04-planificacion/features/FEATURES-IMPLEMENTADAS.md](./04-planificacion/features/FEATURES-IMPLEMENTADAS.md) - Qué probar (40 min)
3. **Mecánicas:** [03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) - Casos de prueba UI (45 min)
4. **Gamificación:** [01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md) - Reglas de negocio (35 min)
5. **API Testing:** [QUICK-REFERENCE/API-CHEATSHEET.md](./QUICK-REFERENCE/API-CHEATSHEET.md) - Endpoints (30 min)
6. **Issues Conocidos:** [04-planificacion/correcciones/ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md) - Bugs reportados (40 min)
7. **Testing Guide:** [03-desarrollo/TESTING-GUIDE.md](./03-desarrollo/TESTING-GUIDE.md) - Estrategia de testing (40 min)

**Herramientas:**
- Setup: [QUICK-REFERENCE/ONBOARDING-CHECKLIST.md](./QUICK-REFERENCE/ONBOARDING-CHECKLIST.md)
- Comandos: [QUICK-REFERENCE/COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md)
- Troubleshooting: [QUICK-REFERENCE/TROUBLESHOOTING.md](./QUICK-REFERENCE/TROUBLESHOOTING.md)

---

### 📊 Scrum Master / Project Manager

**Tu objetivo:** Planificar, trackear progreso, remover bloqueadores

**Ruta de onboarding (3 horas):**

1. **Visión:** [README.md](./README.md) - Overview (15 min)
2. **Roadmap:** [04-planificacion/roadmap/ROADMAP-GENERAL.md](./04-planificacion/roadmap/ROADMAP-GENERAL.md) - Timeline general (25 min)
3. **Sprints:** [04-planificacion/sprints/SPRINTS-DETALLADOS.md](./04-planificacion/sprints/SPRINTS-DETALLADOS.md) - Sprint-by-sprint (45 min)
4. **Backlog:** [04-planificacion/features/FEATURES-PENDIENTES.md](./04-planificacion/features/FEATURES-PENDIENTES.md) - Priorización (35 min)
5. **Estado Actual:** [04-planificacion/features/FEATURES-IMPLEMENTADAS.md](./04-planificacion/features/FEATURES-IMPLEMENTADAS.md) - Progreso (40 min)
6. **Bloqueadores:** [04-planificacion/correcciones/ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md) - Issues críticos (40 min)
7. **Changelog:** [04-planificacion/correcciones/HISTORIAL-CAMBIOS.md](./04-planificacion/correcciones/HISTORIAL-CAMBIOS.md) - Historia (20 min)

**Métricas:**
- Métricas del proyecto: Ver sección "Métricas del Proyecto" en [README.md](./README.md)
- ROI: Ver sección "ROI" en [01-requerimientos/proyecto/VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md)

---

### 🚀 DevOps / SRE

**Tu objetivo:** Deployment, monitoring, infraestructura

**Ruta de onboarding (4 horas):**

1. **Quick Start:** [QUICK-REFERENCE/ONBOARDING-CHECKLIST.md](./QUICK-REFERENCE/ONBOARDING-CHECKLIST.md) - Setup (30 min)
2. **Deployment:** [04-planificacion/DEPLOYMENT-GUIDE.md](./04-planificacion/DEPLOYMENT-GUIDE.md) - Guía completa (50 min)
3. **Stack:** [02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) - Tecnologías (30 min)
4. **Base de Datos:** [03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) - Estructura DB (45 min)
5. **Migraciones:** [03-desarrollo/base-de-datos/MIGRACIONES.md](./03-desarrollo/base-de-datos/MIGRACIONES.md) - Cómo aplicar (30 min)
6. **Seguridad:** [02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) - Configuración (45 min)
7. **Comandos:** [QUICK-REFERENCE/COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md) - Scripts (20 min)
8. **Troubleshooting:** [QUICK-REFERENCE/TROUBLESHOOTING.md](./QUICK-REFERENCE/TROUBLESHOOTING.md) - Problemas comunes (30 min)

**Operaciones:**
- Backup DB: [03-desarrollo/base-de-datos/backup-ddl/README.md](./03-desarrollo/base-de-datos/backup-ddl/README.md)
- Cron Jobs: [03-desarrollo/backend/CRON-JOBS.md](./03-desarrollo/backend/CRON-JOBS.md)
- Performance: [03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md](./03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md)

---

### 🎓 Educador / Pedagogo

**Tu objetivo:** Entender el contenido educativo y su aplicación

**Ruta recomendada (2.5 horas):**

1. **Visión:** [README.md](./README.md) - Qué es GAMILIT (15 min)
2. **Visión Educativa:** [01-requerimientos/proyecto/VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md) - Modelo pedagógico (25 min)
3. **Módulos:** [01-requerimientos/modulos/MODULOS-EDUCATIVOS.md](./01-requerimientos/modulos/MODULOS-EDUCATIVOS.md) - 5 dimensiones (45 min)
4. **Mecánicas:** [03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) - 33 mecánicas (50 min)
5. **Gamificación:** [01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md) - Motivación y engagement (35 min)
6. **Glosario:** [01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md](./01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md) - Terminología (15 min)

---

## Navegación por Necesidad

### Necesito configurar mi ambiente de desarrollo

**Backend:**
1. [QUICK-REFERENCE/QUICKSTART-BACKEND.md](./QUICK-REFERENCE/QUICKSTART-BACKEND.md) - Setup en 30 min
2. [QUICK-REFERENCE/ONBOARDING-CHECKLIST.md](./QUICK-REFERENCE/ONBOARDING-CHECKLIST.md) - Checklist completo
3. [QUICK-REFERENCE/COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md) - Comandos esenciales

**Frontend:**
1. [QUICK-REFERENCE/QUICKSTART-FRONTEND.md](./QUICK-REFERENCE/QUICKSTART-FRONTEND.md) - Setup en 30 min
2. [QUICK-REFERENCE/ONBOARDING-CHECKLIST.md](./QUICK-REFERENCE/ONBOARDING-CHECKLIST.md) - Checklist completo

**Fullstack:**
1. [QUICK-REFERENCE/QUICKSTART-FULLSTACK.md](./QUICK-REFERENCE/QUICKSTART-FULLSTACK.md) - Feature end-to-end

---

### Necesito crear un nuevo endpoint

1. [03-desarrollo/backend/API-ENDPOINTS.md](./03-desarrollo/backend/API-ENDPOINTS.md) - Ver endpoints existentes
2. [03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md](./03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md) - Estructura de módulos
3. [02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md) - Patrones arquitectónicos
4. [QUICK-REFERENCE/QUICKSTART-BACKEND.md](./QUICK-REFERENCE/QUICKSTART-BACKEND.md) - Ver sección "Tu Primer Feature"

---

### Necesito crear un componente React

1. [03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md](./03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md) - Componentes existentes
2. [QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md](./QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md) - Quick reference
3. [03-desarrollo/frontend/TEMA-Y-ESTILOS.md](./03-desarrollo/frontend/TEMA-Y-ESTILOS.md) - Detective theme
4. [QUICK-REFERENCE/QUICKSTART-FRONTEND.md](./QUICK-REFERENCE/QUICKSTART-FRONTEND.md) - Ver sección "Tu Primer Feature"

---

### Necesito agregar una nueva tabla en la BD

1. [03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) - Esquema actual
2. [03-desarrollo/base-de-datos/MIGRACIONES.md](./03-desarrollo/base-de-datos/MIGRACIONES.md) - Cómo crear migraciones
3. [03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md](./03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md) - ENUMs disponibles
4. [QUICK-REFERENCE/QUICKSTART-FULLSTACK.md](./QUICK-REFERENCE/QUICKSTART-FULLSTACK.md) - Ver sección "Database (5 min)"

---

### Necesito entender el sistema de gamificación

1. [01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md) - Sistema completo
2. [03-desarrollo/backend/SERVICIOS-PRINCIPALES.md](./03-desarrollo/backend/SERVICIOS-PRINCIPALES.md) - Implementación backend
3. [03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) - Mecánicas en UI

---

### Necesito consultar tipos TypeScript

1. [QUICK-REFERENCE/TYPES-CHEATSHEET.md](./QUICK-REFERENCE/TYPES-CHEATSHEET.md) - Quick reference
2. [02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md) - Mapeo DB-Backend-Frontend
3. [02-especificaciones-tecnicas/tipos-compartidos/SHARED-TYPES-LIBRARY.md](./02-especificaciones-tecnicas/tipos-compartidos/SHARED-TYPES-LIBRARY.md) - Librería completa

---

### Necesito resolver un problema

1. [QUICK-REFERENCE/TROUBLESHOOTING.md](./QUICK-REFERENCE/TROUBLESHOOTING.md) - 20+ problemas comunes
2. [QUICK-REFERENCE/FAQ.md](./QUICK-REFERENCE/FAQ.md) - Preguntas frecuentes
3. [04-planificacion/correcciones/ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md) - Bugs conocidos

---

### Necesito hacer deployment

1. [04-planificacion/DEPLOYMENT-GUIDE.md](./04-planificacion/DEPLOYMENT-GUIDE.md) - Guía completa
2. [QUICK-REFERENCE/COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md) - Scripts de deployment
3. [02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) - Configuración de seguridad

---

## Árbol Completo de Documentación

### 01-requerimientos/ (4 carpetas, 4 docs principales)

```
01-requerimientos/
├── README.md
├── proyecto/
│   ├── README.md
│   └── VISION-GENERAL.md .......................... Visión del producto, alcance, objetivos
├── modulos/
│   ├── README.md
│   └── MODULOS-EDUCATIVOS.md ...................... 5 módulos, 33 mecánicas educativas
├── gamificacion/
│   ├── README.md
│   └── SISTEMA-GAMIFICACION.md .................... Rangos Maya, ML Coins, achievements
└── definiciones/
    ├── README.md
    └── GLOSARIO-CONCEPTOS.md ...................... 150+ términos definidos
```

---

### 02-especificaciones-tecnicas/ (4 carpetas, 10 docs principales)

```
02-especificaciones-tecnicas/
├── README.md
├── DIAGRAMAS-ARQUITECTURA.md ...................... Diagramas técnicos del sistema
├── TRAZABILIDAD-COMPLETA.md ....................... Trazabilidad DB-Backend-Frontend
├── arquitectura/
│   ├── README.md
│   ├── ARQUITECTURA-GENERAL.md .................... Stack, patrones, capas
│   ├── BACKEND-ARCHITECTURE.md .................... 11 módulos, 470+ endpoints
│   └── FRONTEND-ARCHITECTURE.md ................... 33 mecánicas, 592 archivos
├── apis/
│   ├── README.md
│   └── API-REFERENCE.md ........................... Catálogo de 470+ endpoints
├── tipos-compartidos/
│   ├── README.md
│   ├── TYPES-MAPPING.md ........................... Mapeo DB → Backend → Frontend
│   └── SHARED-TYPES-LIBRARY.md .................... Librería de tipos TypeScript
└── seguridad/
    ├── README.md
    └── SISTEMA-SEGURIDAD.md ....................... JWT, RLS, RBAC, multi-tenancy
```

---

### 03-desarrollo/ (4 carpetas, 19 docs principales)

```
03-desarrollo/
├── TESTING-GUIDE.md ............................... Estrategia de testing
├── backend/
│   ├── ESTRUCTURA-Y-MODULOS.md .................... 11 módulos, 177+ endpoints
│   ├── SERVICIOS-PRINCIPALES.md ................... 9 servicios core documentados
│   ├── MIDDLEWARE-Y-SEGURIDAD.md .................. 8 middlewares, validaciones
│   ├── API-ENDPOINTS.md ........................... 177+ endpoints con ejemplos
│   ├── WEBSOCKET-REALTIME.md ...................... Socket.IO, eventos, salas
│   └── CRON-JOBS.md ............................... 6 tareas programadas
├── frontend/
│   ├── ESTRUCTURA-Y-FEATURES.md ................... Feature-sliced, 3 apps
│   ├── MECANICAS-EDUCATIVAS.md .................... 33 mecánicas en 5 módulos
│   ├── SISTEMA-ESTADOS.md ......................... 11 Zustand stores
│   ├── COMPONENTES-COMPARTIDOS.md ................. 100+ componentes
│   ├── ROUTING-Y-NAVEGACION.md .................... 60+ rutas protected
│   └── TEMA-Y-ESTILOS.md .......................... Detective theme, Tailwind
├── base-de-datos/
│   ├── README.md
│   ├── ESQUEMA-COMPLETO.md ........................ 9 schemas, 44 tablas, ERD
│   ├── TIPOS-Y-ENUMS.md ........................... 24 ENUMs personalizados
│   ├── INDICES-Y-OPTIMIZACION.md .................. 150+ índices, vistas materializadas
│   ├── TRIGGERS-Y-FUNCIONES.md .................... 30 triggers, 26 funciones
│   ├── MIGRACIONES.md ............................. 19 migraciones aplicadas
│   ├── DATOS-SEED.md .............................. Seeds y datos de prueba
│   └── backup-ddl/
│       ├── README.md
│       ├── COMPARATIVE-ANALYSIS-REPORT.md
│       ├── CRITICAL-OBJECTS-SUMMARY.md
│       └── VALIDATION-REPORT.md
└── integraciones/
    └── (documentación de integraciones futuras)
```

---

### 04-planificacion/ (4 carpetas, 7 docs principales)

```
04-planificacion/
├── DEPLOYMENT-GUIDE.md ............................ Guía de deployment
├── roadmap/
│   └── ROADMAP-GENERAL.md ......................... 4 fases, 7 semanas a producción
├── sprints/
│   └── SPRINTS-DETALLADOS.md ...................... 7 sprints Scrum, 273 story points
├── features/
│   ├── FEATURES-PENDIENTES.md ..................... 62+ features P0-P3 priorizados
│   └── FEATURES-IMPLEMENTADAS.md .................. 68 features completadas
└── correcciones/
    ├── ISSUES-CRITICOS.md ......................... 66+ issues con soluciones
    └── HISTORIAL-CAMBIOS.md ....................... Changelog v0.1 a v2.0
```

---

### QUICK-REFERENCE/ (11 docs)

```
QUICK-REFERENCE/
├── README.md ...................................... Índice de quick references
├── QUICKSTART-BACKEND.md .......................... Backend en 30 min
├── QUICKSTART-FRONTEND.md ......................... Frontend en 30 min
├── QUICKSTART-FULLSTACK.md ........................ Feature end-to-end en 45 min
├── COMANDOS-DESARROLLO.md ......................... Comandos frecuentes
├── API-CHEATSHEET.md .............................. Top 50 endpoints
├── TYPES-CHEATSHEET.md ............................ TypeScript types
├── COMPONENTES-CHEATSHEET.md ...................... UI components
├── TROUBLESHOOTING.md ............................. 20+ problemas comunes
├── TROUBLESHOOTING-ADVANCED.md .................... Problemas avanzados
├── FAQ.md ......................................... Preguntas frecuentes
└── ONBOARDING-CHECKLIST.md ........................ Guía para nuevos devs
```

---

### Documentos raíz (5 docs)

```
/home/isem/workspace/workspace-gamilit/docs/
├── README.md ...................................... Índice maestro principal
├── NAVIGATION.md .................................. Esta guía de navegación
├── DOCUMENT_INDEX.md .............................. Tabla de contenidos completa
├── CONTRIBUTING.md ................................ Guía de contribución
├── REPORTE-MIGRACION.md ........................... Reporte de migración docs
├── REPORTE-VALIDACION-FINAL.md .................... Validación final
└── VALIDACION-COHERENCIA.md ....................... Validación de coherencia
```

---

### historico-glit/ (Archivo legacy)

```
historico-glit/
├── README.md
├── 06-sprints/ .................................... Sprints históricos
├── 09-analysis/ ................................... Análisis profundos
├── implementation-reports/ ........................ Reportes de implementación
└── (Más documentación legacy preservada)
```

**IMPORTANTE:** La carpeta `historico-glit/` contiene documentación legacy que se mantiene como referencia histórica. **NO usar como base para desarrollo actual.**

---

## Flujos de Lectura Recomendados

### Flujo 1: "Primer Día" (2 horas)

**Objetivo:** Entender el proyecto y configurar ambiente

1. [README.md](./README.md) - Visión general (20 min)
2. [01-requerimientos/proyecto/VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md) - Qué es GAMILIT (15 min)
3. [QUICK-REFERENCE/ONBOARDING-CHECKLIST.md](./QUICK-REFERENCE/ONBOARDING-CHECKLIST.md) - Setup (30 min)
4. [QUICK-REFERENCE/QUICKSTART-BACKEND.md](./QUICK-REFERENCE/QUICKSTART-BACKEND.md) o [QUICK-REFERENCE/QUICKSTART-FRONTEND.md](./QUICK-REFERENCE/QUICKSTART-FRONTEND.md) (30 min)
5. [QUICK-REFERENCE/COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md) - Comandos esenciales (15 min)
6. [01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md](./01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md) - Terminología (10 min)

---

### Flujo 2: "Primera Semana" (10 horas)

**Objetivo:** Profundizar en arquitectura y hacer primera contribución

**Backend Path:**
1. Flujo 1 (2h)
2. [02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md) (40 min)
3. [03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) (45 min)
4. [03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md](./03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md) (35 min)
5. [03-desarrollo/backend/API-ENDPOINTS.md](./03-desarrollo/backend/API-ENDPOINTS.md) (30 min)
6. [03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md](./03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md) (40 min)
7. [02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) (45 min)
8. Implementar primer feature usando [QUICK-REFERENCE/QUICKSTART-FULLSTACK.md](./QUICK-REFERENCE/QUICKSTART-FULLSTACK.md) (3h)

**Frontend Path:**
1. Flujo 1 (2h)
2. [02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md) (35 min)
3. [03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md](./03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md) (40 min)
4. [03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) (50 min)
5. [03-desarrollo/frontend/SISTEMA-ESTADOS.md](./03-desarrollo/frontend/SISTEMA-ESTADOS.md) (35 min)
6. [03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md](./03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md) (30 min)
7. [03-desarrollo/frontend/TEMA-Y-ESTILOS.md](./03-desarrollo/frontend/TEMA-Y-ESTILOS.md) (20 min)
8. Implementar primer componente usando [QUICK-REFERENCE/QUICKSTART-FRONTEND.md](./QUICK-REFERENCE/QUICKSTART-FRONTEND.md) (3h)

---

### Flujo 3: "Primer Mes" (40 horas)

**Objetivo:** Dominio completo del proyecto

Completar todos los documentos en tu área (Backend o Frontend) según las rutas de navegación por rol, más:
- Revisar issues críticos: [04-planificacion/correcciones/ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md)
- Entender roadmap: [04-planificacion/roadmap/ROADMAP-GENERAL.md](./04-planificacion/roadmap/ROADMAP-GENERAL.md)
- Implementar 2-3 features completos
- Participar en code reviews
- Contribuir a documentación

---

## Búsqueda Rápida

### Por Terminal

```bash
# Buscar en toda la documentación
cd /home/isem/workspace/workspace-gamilit/docs
grep -r "término_búsqueda" .

# Buscar solo en documentos principales (excluir histórico)
grep -r "término_búsqueda" . --exclude-dir=historico-glit

# Buscar archivos que contengan "achievement"
find . -name "*.md" -exec grep -l "achievement" {} \;

# Buscar con ripgrep (más rápido)
rg "término_búsqueda"
```

### Por Documento

Use el índice completo: [DOCUMENT_INDEX.md](./DOCUMENT_INDEX.md)

### Por Concepto

Use el glosario: [01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md](./01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md)

---

## Consejos de Navegación

### 1. Comienza por el README principal

[README.md](./README.md) es tu punto de entrada. Contiene:
- Resumen ejecutivo
- Guía rápida de navegación
- Métricas del proyecto
- Estado actual
- Índice general

### 2. Usa QUICK-REFERENCE para consultas rápidas

La carpeta [QUICK-REFERENCE/](./QUICK-REFERENCE/) tiene documentos optimizados para consulta rápida con formato de tabla y listas.

### 3. Lee los README de cada sección

Cada carpeta principal tiene un README.md que explica su contenido:
- [01-requerimientos/README.md](./01-requerimientos/README.md)
- [02-especificaciones-tecnicas/README.md](./02-especificaciones-tecnicas/README.md)
- [03-desarrollo/README.md](./03-desarrollo/base-de-datos/README.md) (ejemplo en base-de-datos)
- [QUICK-REFERENCE/README.md](./QUICK-REFERENCE/README.md)

### 4. Aprovecha los links internos

Todos los documentos tienen links a documentos relacionados. Sigue los links para profundizar.

### 5. Usa Ctrl+F dentro de documentos

Los documentos son largos pero bien estructurados. Usa búsqueda para encontrar secciones específicas.

### 6. Consulta TROUBLESHOOTING cuando tengas problemas

Antes de preguntar en Slack, revisa [QUICK-REFERENCE/TROUBLESHOOTING.md](./QUICK-REFERENCE/TROUBLESHOOTING.md)

### 7. Mantén esta guía a mano

Bookmarkea este archivo: [NAVIGATION.md](./NAVIGATION.md)

---

## Actualizaciones y Mantenimiento

**Esta guía se actualiza:**
- Cuando se agregan nuevos documentos
- Cuando se reorganiza la estructura
- Cuando se identifican nuevas rutas de aprendizaje útiles

**Última actualización:** 27 de Octubre, 2025
**Próxima revisión:** Mensual o según evolución del proyecto

**Responsable:** Tech Lead Team

---

## Feedback

¿Esta guía te resultó útil? ¿Falta algo? ¿Algo es confuso?

**Reporta feedback:**
- Slack: #glit-docs
- GitHub Issue: Label `documentation`
- Direct message: @tech-lead

---

**Happy Reading!**

Si después de leer esta guía aún tienes dudas sobre qué leer, pregunta en Slack #glit-dev

---

**[⬆ Volver arriba](#guía-de-navegación---documentación-gamilit)**
