# GAMILIT - Documentación Consolidada del Proyecto GLIT

> **Gamified Literacy Interactive Training**
> Plataforma educativa gamificada con enfoque en comprensión lectora y cultura Maya

**Versión de Documentación:** 3.0 (Ciclo 3 - Índice Maestro Consolidado)
**Fecha:** 27 de Octubre, 2025
**Estado del Proyecto:** Beta (v0.9.0) - Camino a Producción v1.0.0

---

## 📋 Índice General

1. [Resumen Ejecutivo](#resumen-ejecutivo)
2. [Guía Rápida de Navegación](#-guía-rápida-de-navegación)
3. [Estructura de la Documentación](#estructura-de-la-documentación)
4. [Guías de Uso por Rol](#guías-de-uso-por-rol)
5. [Rutas de Aprendizaje](#-rutas-de-aprendizaje)
6. [Métricas del Proyecto](#métricas-del-proyecto)
7. [Estado Actual](#estado-actual)
8. [Roadmap a Producción](#roadmap-a-producción)
9. [Cómo Contribuir](#cómo-contribuir)

---

## 📊 Resumen Ejecutivo

### ¿Qué es GLIT?

GLIT (Gamified Literacy Interactive Training) es una **plataforma educativa gamificada** que revoluciona el aprendizaje de comprensión lectora mediante:

- **33 mecánicas educativas interactivas** organizadas en 5 módulos pedagógicos
- **Sistema de gamificación cultural Maya** con 5 rangos progresivos
- **Economía de ML Coins** (Maya Learning Coins) con multiplicadores dinámicos
- **Contenido especializado** en Marie Curie y sus descubrimientos
- **Arquitectura moderna** (React 19, Node.js 20, PostgreSQL 16+, TypeScript)

### Estado Actual

```
Versión:        v0.9.0-beta
Completitud:    85% del core funcional
Score Global:   61/100 (Seguridad 42, Performance 62, Features 69)
Ready for:      Staging/Beta Testing
Next Milestone: v1.0.0 Production (11 Diciembre 2025)
```

### Inversión y ROI

| Concepto | Valor |
|----------|-------|
| **Inversión requerida** | $75,176 (7 semanas) |
| **ROI Año 1** | 826% |
| **Payback period** | 0.9 meses |
| **Valor actual del código** | ~$180,000 (1,200 horas) |

---

## 🎯 Guía Rápida de Navegación

**¿Qué documento leer según tu necesidad?** Esta tabla te ayudará a encontrar rápidamente la información que buscas:

| Tu Necesidad | Documento(s) Recomendado | Tiempo Lectura |
|--------------|-------------------------|----------------|
| **Entender el proyecto en 10 minutos** | [VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md) | 10 min |
| **Setup ambiente de desarrollo** | [ONBOARDING-CHECKLIST.md](./QUICK-REFERENCE/ONBOARDING-CHECKLIST.md) + [COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md) | 30 min |
| **Conocer la arquitectura completa** | [ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) | 25 min |
| **Implementar nueva mecánica educativa** | [MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) + [MODULOS-EDUCATIVOS.md](./01-requerimientos/modulos/MODULOS-EDUCATIVOS.md) | 45 min |
| **Crear nuevo endpoint API** | [API-ENDPOINTS.md](./03-desarrollo/backend/API-ENDPOINTS.md) + [BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md) | 40 min |
| **Agregar nueva tabla en DB** | [ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) + [MIGRACIONES.md](./03-desarrollo/base-de-datos/MIGRACIONES.md) | 35 min |
| **Consultar tipos TypeScript compartidos** | [TYPES-CHEATSHEET.md](./QUICK-REFERENCE/TYPES-CHEATSHEET.md) + [TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md) | 20 min |
| **Implementar sistema de gamificación** | [SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md) | 30 min |
| **Configurar seguridad y autenticación** | [SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) + [MIDDLEWARE-Y-SEGURIDAD.md](./03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md) | 50 min |
| **Crear nuevo componente React** | [COMPONENTES-COMPARTIDOS.md](./03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md) + [COMPONENTES-CHEATSHEET.md](./QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md) | 25 min |
| **Gestionar estado global (Zustand)** | [SISTEMA-ESTADOS.md](./03-desarrollo/frontend/SISTEMA-ESTADOS.md) | 30 min |
| **Agregar nuevas rutas** | [ROUTING-Y-NAVEGACION.md](./03-desarrollo/frontend/ROUTING-Y-NAVEGACION.md) | 20 min |
| **Personalizar tema y estilos** | [TEMA-Y-ESTILOS.md](./03-desarrollo/frontend/TEMA-Y-ESTILOS.md) | 20 min |
| **Optimizar queries de BD** | [INDICES-Y-OPTIMIZACION.md](./03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md) | 40 min |
| **Crear triggers o funciones PL/pgSQL** | [TRIGGERS-Y-FUNCIONES.md](./03-desarrollo/base-de-datos/TRIGGERS-Y-FUNCIONES.md) | 35 min |
| **Implementar WebSocket/real-time** | [WEBSOCKET-REALTIME.md](./03-desarrollo/backend/WEBSOCKET-REALTIME.md) | 30 min |
| **Agregar cron job o tarea programada** | [CRON-JOBS.md](./03-desarrollo/backend/CRON-JOBS.md) | 25 min |
| **Consultar catálogo completo de APIs** | [API-REFERENCE.md](./02-especificaciones-tecnicas/apis/API-REFERENCE.md) + [API-CHEATSHEET.md](./QUICK-REFERENCE/API-CHEATSHEET.md) | 30 min |
| **Entender trazabilidad DB-Backend-Frontend** | [TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md) + [TRAZABILIDAD-COMPLETA.md](./02-especificaciones-tecnicas/TRAZABILIDAD-COMPLETA.md) | 45 min |
| **Planificar próximos sprints** | [SPRINTS-DETALLADOS.md](./04-planificacion/sprints/SPRINTS-DETALLADOS.md) + [ROADMAP-GENERAL.md](./04-planificacion/roadmap/ROADMAP-GENERAL.md) | 40 min |
| **Ver features pendientes priorizadas** | [FEATURES-PENDIENTES.md](./04-planificacion/features/FEATURES-PENDIENTES.md) | 25 min |
| **Revisar features ya implementadas** | [FEATURES-IMPLEMENTADAS.md](./04-planificacion/features/FEATURES-IMPLEMENTADAS.md) | 35 min |
| **Resolver issues críticos** | [ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md) | 40 min |
| **Deployment a producción** | [DEPLOYMENT-GUIDE.md](./04-planificacion/DEPLOYMENT-GUIDE.md) | 45 min |
| **Testing y QA** | [TESTING-GUIDE.md](./03-desarrollo/TESTING-GUIDE.md) | 35 min |
| **Troubleshooting común** | [TROUBLESHOOTING.md](./QUICK-REFERENCE/TROUBLESHOOTING.md) | 20 min |
| **Buscar definición de término** | [GLOSARIO-CONCEPTOS.md](./01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md) | 10 min |
| **Ver diagramas de arquitectura** | [DIAGRAMAS-ARQUITECTURA.md](./02-especificaciones-tecnicas/DIAGRAMAS-ARQUITECTURA.md) | 25 min |
| **Validar coherencia entre docs** | [VALIDACION-COHERENCIA.md](./VALIDACION-COHERENCIA.md) | 30 min |
| **Contribuir al proyecto** | [CONTRIBUTING.md](./CONTRIBUTING.md) | 15 min |

**Total de escenarios:** 29 casos de uso cubiertos

---

## 📁 Estructura de la Documentación

Esta documentación consolidada está organizada en **4 categorías principales**:

```
workspace-gamilit/docs/
├── 01-requerimientos/             # Qué construir
├── 02-especificaciones-tecnicas/  # Cómo está construido
├── 03-desarrollo/                 # Implementación detallada
├── 04-planificacion/              # Cuándo y quién
├── QUICK-REFERENCE/               # Guías rápidas y cheatsheets
└── historico-glit/                # Documentación legacy preservada
```

### 01. Requerimientos

**Propósito:** Documentación funcional y de negocio

| Carpeta | Documento | Descripción | Tamaño |
|---------|-----------|-------------|--------|
| **proyecto/** | [VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md) | Visión, objetivos, alcance del proyecto | 13 KB |
| **modulos/** | [MODULOS-EDUCATIVOS.md](./01-requerimientos/modulos/MODULOS-EDUCATIVOS.md) | 5 módulos, 33 mecánicas educativas | 15 KB |
| **gamificacion/** | [SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md) | Rangos Maya, ML Coins, achievements | 12 KB |
| **definiciones/** | [GLOSARIO-CONCEPTOS.md](./01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md) | 150+ términos definidos (A-Z) | 8 KB |

**Total:** 4 documentos, 48 KB, ~25,000 palabras

---

### 02. Especificaciones Técnicas

**Propósito:** Arquitectura, diseño y decisiones técnicas

| Carpeta | Documento | Descripción | Tamaño |
|---------|-----------|-------------|--------|
| **arquitectura/** | [ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) | Stack, patrones, capas | 24 KB |
| **arquitectura/** | [BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md) | 11 módulos, 470+ endpoints | 29 KB |
| **arquitectura/** | [FRONTEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md) | 33 mecánicas, 592 archivos | 17 KB |
| **tipos-compartidos/** | [TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md) | Mapeo DB → Backend → Frontend | 17 KB |
| **apis/** | [API-REFERENCE.md](./02-especificaciones-tecnicas/apis/API-REFERENCE.md) | Catálogo de 470+ endpoints | 13 KB |
| **seguridad/** | [SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) | JWT, RLS, RBAC, multi-tenancy | 20 KB |

**Total:** 6 documentos, 120 KB, ~35,000 palabras

---

### 03. Desarrollo

**Propósito:** Detalles de implementación por capa

#### 📦 Base de Datos (PostgreSQL)

| Documento | Descripción | Tamaño |
|-----------|-------------|--------|
| [ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) | 9 schemas, 44 tablas, ERD | 26 KB |
| [TIPOS-Y-ENUMS.md](./03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md) | 24 ENUMs personalizados | 19 KB |
| [INDICES-Y-OPTIMIZACION.md](./03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md) | 150+ índices, vistas materializadas | 34 KB |
| [TRIGGERS-Y-FUNCIONES.md](./03-desarrollo/base-de-datos/TRIGGERS-Y-FUNCIONES.md) | 30 triggers, 26 funciones | 31 KB |
| [MIGRACIONES.md](./03-desarrollo/base-de-datos/MIGRACIONES.md) | 19 migraciones aplicadas | 19 KB |
| [DATOS-SEED.md](./03-desarrollo/base-de-datos/DATOS-SEED.md) | Seeds y datos de prueba | 24 KB |

**Subtotal BD:** 6 documentos, 153 KB

#### ⚙️ Backend (Node.js + TypeScript)

| Documento | Descripción | Tamaño |
|-----------|-------------|--------|
| [ESTRUCTURA-Y-MODULOS.md](./03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md) | 11 módulos, 177+ endpoints | 22 KB |
| [SERVICIOS-PRINCIPALES.md](./03-desarrollo/backend/SERVICIOS-PRINCIPALES.md) | 9 servicios core documentados | 28 KB |
| [MIDDLEWARE-Y-SEGURIDAD.md](./03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md) | 8 middlewares, validaciones | 30 KB |
| [API-ENDPOINTS.md](./03-desarrollo/backend/API-ENDPOINTS.md) | 177+ endpoints con ejemplos | 21 KB |
| [WEBSOCKET-REALTIME.md](./03-desarrollo/backend/WEBSOCKET-REALTIME.md) | Socket.IO, eventos, salas | 25 KB |
| [CRON-JOBS.md](./03-desarrollo/backend/CRON-JOBS.md) | 6 tareas programadas | 26 KB |

**Subtotal Backend:** 6 documentos, 152 KB

#### 🎨 Frontend (React + TypeScript)

| Documento | Descripción | Tamaño |
|-----------|-------------|--------|
| [ESTRUCTURA-Y-FEATURES.md](./03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md) | Feature-sliced, 3 apps | 28 KB |
| [MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) | 33 mecánicas en 5 módulos | 29 KB |
| [SISTEMA-ESTADOS.md](./03-desarrollo/frontend/SISTEMA-ESTADOS.md) | 11 Zustand stores | 31 KB |
| [COMPONENTES-COMPARTIDOS.md](./03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md) | 100+ componentes | 14 KB |
| [ROUTING-Y-NAVEGACION.md](./03-desarrollo/frontend/ROUTING-Y-NAVEGACION.md) | 60+ rutas protected | 15 KB |
| [TEMA-Y-ESTILOS.md](./03-desarrollo/frontend/TEMA-Y-ESTILOS.md) | Detective theme, Tailwind | 16 KB |

**Subtotal Frontend:** 6 documentos, 133 KB

**Total Desarrollo:** 18 documentos, 438 KB, ~85,000 palabras

---

### 04. Planificación

**Propósito:** Roadmap, sprints, features e issues

| Carpeta | Documento | Descripción | Tamaño |
|---------|-----------|-------------|--------|
| **roadmap/** | [ROADMAP-GENERAL.md](./04-planificacion/roadmap/ROADMAP-GENERAL.md) | 4 fases, 7 semanas a producción | 12 KB |
| **sprints/** | [SPRINTS-DETALLADOS.md](./04-planificacion/sprints/SPRINTS-DETALLADOS.md) | 7 sprints Scrum, 273 story points | 28 KB |
| **features/** | [FEATURES-PENDIENTES.md](./04-planificacion/features/FEATURES-PENDIENTES.md) | 62+ features P0-P3 priorizados | 20 KB |
| **features/** | [FEATURES-IMPLEMENTADAS.md](./04-planificacion/features/FEATURES-IMPLEMENTADAS.md) | 68 features completadas | 32 KB |
| **correcciones/** | [ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md) | 66+ issues con soluciones | 32 KB |
| **correcciones/** | [HISTORIAL-CAMBIOS.md](./04-planificacion/correcciones/HISTORIAL-CAMBIOS.md) | Changelog v0.1 a v2.0 | 20 KB |

**Total:** 6 documentos, 144 KB, ~35,000 palabras

---

## 🎯 Guías de Uso por Rol

### 👨‍💼 Para Stakeholders / Product Managers

**Documentos recomendados:**
1. Este README (visión general)
2. [VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md) - Visión de producto y alcance
3. [SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md) - Sistema de gamificación
4. [ROADMAP-GENERAL.md](./04-planificacion/roadmap/ROADMAP-GENERAL.md) - Timeline y presupuesto
5. [FEATURES-IMPLEMENTADAS.md](./04-planificacion/features/FEATURES-IMPLEMENTADAS.md) - Estado actual

**Tiempo estimado:** 1-2 horas

---

### 👨‍💻 Para Desarrolladores Backend

**Path de onboarding:**
1. [ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) - Stack y patrones
2. [BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md) - Arquitectura backend
3. [ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) - Base de datos
4. [ESTRUCTURA-Y-MODULOS.md](./03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md) - Módulos y endpoints
5. [API-ENDPOINTS.md](./03-desarrollo/backend/API-ENDPOINTS.md) - Referencia de API
6. [MIDDLEWARE-Y-SEGURIDAD.md](./03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md) - Seguridad

**Consultas frecuentes:**
- [SERVICIOS-PRINCIPALES.md](./03-desarrollo/backend/SERVICIOS-PRINCIPALES.md) - Lógica de negocio
- [TRIGGERS-Y-FUNCIONES.md](./03-desarrollo/base-de-datos/TRIGGERS-Y-FUNCIONES.md) - Lógica en BD
- [SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) - JWT, RLS, RBAC

**Tiempo estimado:** 4-6 horas

---

### 👨‍🎨 Para Desarrolladores Frontend

**Path de onboarding:**
1. [ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) - Stack y patrones
2. [FRONTEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md) - Arquitectura frontend
3. [ESTRUCTURA-Y-FEATURES.md](./03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md) - Features y estructura
4. [MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) - 33 mecánicas
5. [SISTEMA-ESTADOS.md](./03-desarrollo/frontend/SISTEMA-ESTADOS.md) - Zustand stores
6. [COMPONENTES-COMPARTIDOS.md](./03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md) - UI components

**Consultas frecuentes:**
- [ROUTING-Y-NAVEGACION.md](./03-desarrollo/frontend/ROUTING-Y-NAVEGACION.md) - Rutas y navegación
- [TEMA-Y-ESTILOS.md](./03-desarrollo/frontend/TEMA-Y-ESTILOS.md) - Detective theme
- [API-REFERENCE.md](./02-especificaciones-tecnicas/apis/API-REFERENCE.md) - Endpoints disponibles
- [TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md) - Types compartidos

**Tiempo estimado:** 4-6 horas

---

### 🏗️ Para Arquitectos / Tech Leads

**Documentos críticos:**
1. [ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md)
2. [BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md)
3. [FRONTEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md)
4. [ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md)
5. [SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md)
6. [TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md)
7. [ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md)

**Tiempo estimado:** 6-8 horas (revisión completa)

---

### 🧪 Para QA / Testers

**Documentos esenciales:**
1. [FEATURES-IMPLEMENTADAS.md](./04-planificacion/features/FEATURES-IMPLEMENTADAS.md) - Qué probar
2. [API-ENDPOINTS.md](./03-desarrollo/backend/API-ENDPOINTS.md) - Endpoints con ejemplos
3. [MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) - Casos de prueba UI
4. [SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md) - Reglas de negocio
5. [ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md) - Bugs conocidos

**Tiempo estimado:** 3-4 horas

---

### 📊 Para Scrum Masters / Project Managers

**Documentos clave:**
1. [ROADMAP-GENERAL.md](./04-planificacion/roadmap/ROADMAP-GENERAL.md) - Timeline general
2. [SPRINTS-DETALLADOS.md](./04-planificacion/sprints/SPRINTS-DETALLADOS.md) - Plan sprint-by-sprint
3. [FEATURES-PENDIENTES.md](./04-planificacion/features/FEATURES-PENDIENTES.md) - Backlog priorizado
4. [ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md) - Bloqueadores
5. [HISTORIAL-CAMBIOS.md](./04-planificacion/correcciones/HISTORIAL-CAMBIOS.md) - Changelog

**Tiempo estimado:** 2-3 horas

---

### 🚀 Para DevOps / SRE

**Documentos esenciales:**
1. [DEPLOYMENT-GUIDE.md](./04-planificacion/DEPLOYMENT-GUIDE.md) - Guía de deployment
2. [ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) - Stack tecnológico
3. [ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) - Estructura de BD
4. [MIGRACIONES.md](./03-desarrollo/base-de-datos/MIGRACIONES.md) - Migraciones aplicadas
5. [SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) - Configuración de seguridad
6. [COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md) - Scripts y comandos
7. [TROUBLESHOOTING.md](./QUICK-REFERENCE/TROUBLESHOOTING.md) - Resolución de problemas

**Tiempo estimado:** 3-4 horas

---

## 🎓 Rutas de Aprendizaje

Caminos progresivos de lectura según tu objetivo y experiencia con el proyecto:

### 🌱 Ruta 1: Onboarding (Día 1-7)
**Objetivo:** Comprender el proyecto y preparar ambiente de desarrollo

**Orden de lectura:**
1. [VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md) - Visión del proyecto (10 min)
2. [ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) - Stack y patrones (25 min)
3. [ONBOARDING-CHECKLIST.md](./QUICK-REFERENCE/ONBOARDING-CHECKLIST.md) - Setup inicial (30 min)
4. [COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md) - Comandos esenciales (15 min)
5. [GLOSARIO-CONCEPTOS.md](./01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md) - Terminología clave (10 min)
6. [SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md) - Mecánica del juego (30 min)
7. [MODULOS-EDUCATIVOS.md](./01-requerimientos/modulos/MODULOS-EDUCATIVOS.md) - Módulos pedagógicos (20 min)

**Tiempo total:** ~2.5 horas
**Resultado esperado:** Ambiente configurado, comprensión del proyecto, listo para desarrollo

---

### 🔨 Ruta 2: Desarrollo (Semana 2-4)
**Objetivo:** Dominar la implementación en tu área (Backend o Frontend)

#### Opción A: Backend Developer

**Orden de lectura:**
1. [BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md) - Arquitectura backend (35 min)
2. [ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) - Modelo de datos (40 min)
3. [ESTRUCTURA-Y-MODULOS.md](./03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md) - Módulos backend (30 min)
4. [API-ENDPOINTS.md](./03-desarrollo/backend/API-ENDPOINTS.md) - Endpoints disponibles (30 min)
5. [MIDDLEWARE-Y-SEGURIDAD.md](./03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md) - Middlewares y seguridad (35 min)
6. [SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) - JWT, RLS, RBAC (40 min)
7. [SERVICIOS-PRINCIPALES.md](./03-desarrollo/backend/SERVICIOS-PRINCIPALES.md) - Lógica de negocio (35 min)
8. [TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md) - Types compartidos (30 min)
9. [TRIGGERS-Y-FUNCIONES.md](./03-desarrollo/base-de-datos/TRIGGERS-Y-FUNCIONES.md) - Lógica en DB (35 min)
10. [WEBSOCKET-REALTIME.md](./03-desarrollo/backend/WEBSOCKET-REALTIME.md) - Real-time features (30 min)
11. [CRON-JOBS.md](./03-desarrollo/backend/CRON-JOBS.md) - Tareas programadas (25 min)
12. [API-CHEATSHEET.md](./QUICK-REFERENCE/API-CHEATSHEET.md) - Referencia rápida (15 min)

**Tiempo total:** ~6 horas
**Resultado esperado:** Capacidad de crear endpoints, servicios y lógica de negocio

#### Opción B: Frontend Developer

**Orden de lectura:**
1. [FRONTEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md) - Arquitectura frontend (30 min)
2. [ESTRUCTURA-Y-FEATURES.md](./03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md) - Feature-sliced design (35 min)
3. [MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md) - 33 mecánicas interactivas (45 min)
4. [SISTEMA-ESTADOS.md](./03-desarrollo/frontend/SISTEMA-ESTADOS.md) - Zustand stores (30 min)
5. [COMPONENTES-COMPARTIDOS.md](./03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md) - UI components (25 min)
6. [ROUTING-Y-NAVEGACION.md](./03-desarrollo/frontend/ROUTING-Y-NAVEGACION.md) - Rutas y navegación (20 min)
7. [TEMA-Y-ESTILOS.md](./03-desarrollo/frontend/TEMA-Y-ESTILOS.md) - Detective theme (20 min)
8. [TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md) - Types compartidos (30 min)
9. [API-REFERENCE.md](./02-especificaciones-tecnicas/apis/API-REFERENCE.md) - APIs disponibles (25 min)
10. [COMPONENTES-CHEATSHEET.md](./QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md) - Componentes quick ref (15 min)
11. [TYPES-CHEATSHEET.md](./QUICK-REFERENCE/TYPES-CHEATSHEET.md) - Types quick ref (10 min)

**Tiempo total:** ~5 horas
**Resultado esperado:** Capacidad de crear componentes, mecánicas y gestionar estado

---

### 🏗️ Ruta 3: Arquitectura Avanzada (Mes 2)
**Objetivo:** Comprender decisiones arquitectónicas y optimización

**Orden de lectura:**
1. [ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md) - Visión general (25 min)
2. [BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md) - Backend profundo (35 min)
3. [FRONTEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md) - Frontend profundo (30 min)
4. [ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md) - Modelo de datos (40 min)
5. [TIPOS-Y-ENUMS.md](./03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md) - Tipos personalizados (25 min)
6. [INDICES-Y-OPTIMIZACION.md](./03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md) - Performance DB (40 min)
7. [SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md) - Security deep dive (40 min)
8. [TRAZABILIDAD-COMPLETA.md](./02-especificaciones-tecnicas/TRAZABILIDAD-COMPLETA.md) - Trazabilidad end-to-end (35 min)
9. [DIAGRAMAS-ARQUITECTURA.md](./02-especificaciones-tecnicas/DIAGRAMAS-ARQUITECTURA.md) - Diagramas técnicos (25 min)
10. [SHARED-TYPES-LIBRARY.md](./02-especificaciones-tecnicas/tipos-compartidos/SHARED-TYPES-LIBRARY.md) - Librería de tipos (30 min)
11. [VALIDACION-COHERENCIA.md](./VALIDACION-COHERENCIA.md) - Validación y coherencia (30 min)
12. [TESTING-GUIDE.md](./03-desarrollo/TESTING-GUIDE.md) - Estrategia de testing (35 min)

**Tiempo total:** ~6.5 horas
**Resultado esperado:** Comprensión profunda de arquitectura, decisiones técnicas y optimización

---

### 🎖️ Ruta 4: Maestría Completa (Experto)
**Objetivo:** Conocimiento completo del proyecto, listo para liderar

**Orden de lectura:**

**Módulo 1: Fundamentos (2h)**
1. [VISION-GENERAL.md](./01-requerimientos/proyecto/VISION-GENERAL.md)
2. [MODULOS-EDUCATIVOS.md](./01-requerimientos/modulos/MODULOS-EDUCATIVOS.md)
3. [SISTEMA-GAMIFICACION.md](./01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md)
4. [GLOSARIO-CONCEPTOS.md](./01-requerimientos/definiciones/GLOSARIO-CONCEPTOS.md)

**Módulo 2: Arquitectura (3.5h)**
5. [ARQUITECTURA-GENERAL.md](./02-especificaciones-tecnicas/arquitectura/ARQUITECTURA-GENERAL.md)
6. [BACKEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/BACKEND-ARCHITECTURE.md)
7. [FRONTEND-ARCHITECTURE.md](./02-especificaciones-tecnicas/arquitectura/FRONTEND-ARCHITECTURE.md)
8. [DIAGRAMAS-ARQUITECTURA.md](./02-especificaciones-tecnicas/DIAGRAMAS-ARQUITECTURA.md)
9. [TYPES-MAPPING.md](./02-especificaciones-tecnicas/tipos-compartidos/TYPES-MAPPING.md)
10. [SHARED-TYPES-LIBRARY.md](./02-especificaciones-tecnicas/tipos-compartidos/SHARED-TYPES-LIBRARY.md)
11. [TRAZABILIDAD-COMPLETA.md](./02-especificaciones-tecnicas/TRAZABILIDAD-COMPLETA.md)

**Módulo 3: Seguridad y APIs (2.5h)**
12. [SISTEMA-SEGURIDAD.md](./02-especificaciones-tecnicas/seguridad/SISTEMA-SEGURIDAD.md)
13. [API-REFERENCE.md](./02-especificaciones-tecnicas/apis/API-REFERENCE.md)
14. [MIDDLEWARE-Y-SEGURIDAD.md](./03-desarrollo/backend/MIDDLEWARE-Y-SEGURIDAD.md)

**Módulo 4: Base de Datos (4h)**
15. [ESQUEMA-COMPLETO.md](./03-desarrollo/base-de-datos/ESQUEMA-COMPLETO.md)
16. [TIPOS-Y-ENUMS.md](./03-desarrollo/base-de-datos/TIPOS-Y-ENUMS.md)
17. [INDICES-Y-OPTIMIZACION.md](./03-desarrollo/base-de-datos/INDICES-Y-OPTIMIZACION.md)
18. [TRIGGERS-Y-FUNCIONES.md](./03-desarrollo/base-de-datos/TRIGGERS-Y-FUNCIONES.md)
19. [MIGRACIONES.md](./03-desarrollo/base-de-datos/MIGRACIONES.md)
20. [DATOS-SEED.md](./03-desarrollo/base-de-datos/DATOS-SEED.md)

**Módulo 5: Backend (4h)**
21. [ESTRUCTURA-Y-MODULOS.md](./03-desarrollo/backend/ESTRUCTURA-Y-MODULOS.md)
22. [SERVICIOS-PRINCIPALES.md](./03-desarrollo/backend/SERVICIOS-PRINCIPALES.md)
23. [API-ENDPOINTS.md](./03-desarrollo/backend/API-ENDPOINTS.md)
24. [WEBSOCKET-REALTIME.md](./03-desarrollo/backend/WEBSOCKET-REALTIME.md)
25. [CRON-JOBS.md](./03-desarrollo/backend/CRON-JOBS.md)

**Módulo 6: Frontend (4h)**
26. [ESTRUCTURA-Y-FEATURES.md](./03-desarrollo/frontend/ESTRUCTURA-Y-FEATURES.md)
27. [MECANICAS-EDUCATIVAS.md](./03-desarrollo/frontend/MECANICAS-EDUCATIVAS.md)
28. [SISTEMA-ESTADOS.md](./03-desarrollo/frontend/SISTEMA-ESTADOS.md)
29. [COMPONENTES-COMPARTIDOS.md](./03-desarrollo/frontend/COMPONENTES-COMPARTIDOS.md)
30. [ROUTING-Y-NAVEGACION.md](./03-desarrollo/frontend/ROUTING-Y-NAVEGACION.md)
31. [TEMA-Y-ESTILOS.md](./03-desarrollo/frontend/TEMA-Y-ESTILOS.md)

**Módulo 7: Planificación y Gestión (4h)**
32. [ROADMAP-GENERAL.md](./04-planificacion/roadmap/ROADMAP-GENERAL.md)
33. [SPRINTS-DETALLADOS.md](./04-planificacion/sprints/SPRINTS-DETALLADOS.md)
34. [FEATURES-PENDIENTES.md](./04-planificacion/features/FEATURES-PENDIENTES.md)
35. [FEATURES-IMPLEMENTADAS.md](./04-planificacion/features/FEATURES-IMPLEMENTADAS.md)
36. [ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md)
37. [HISTORIAL-CAMBIOS.md](./04-planificacion/correcciones/HISTORIAL-CAMBIOS.md)

**Módulo 8: Operaciones (2.5h)**
38. [DEPLOYMENT-GUIDE.md](./04-planificacion/DEPLOYMENT-GUIDE.md)
39. [TESTING-GUIDE.md](./03-desarrollo/TESTING-GUIDE.md)
40. [VALIDACION-COHERENCIA.md](./VALIDACION-COHERENCIA.md)
41. [CONTRIBUTING.md](./CONTRIBUTING.md)

**Módulo 9: Quick Reference (1.5h)**
42. [ONBOARDING-CHECKLIST.md](./QUICK-REFERENCE/ONBOARDING-CHECKLIST.md)
43. [COMANDOS-DESARROLLO.md](./QUICK-REFERENCE/COMANDOS-DESARROLLO.md)
44. [API-CHEATSHEET.md](./QUICK-REFERENCE/API-CHEATSHEET.md)
45. [TYPES-CHEATSHEET.md](./QUICK-REFERENCE/TYPES-CHEATSHEET.md)
46. [COMPONENTES-CHEATSHEET.md](./QUICK-REFERENCE/COMPONENTES-CHEATSHEET.md)
47. [TROUBLESHOOTING.md](./QUICK-REFERENCE/TROUBLESHOOTING.md)

**Tiempo total:** ~28 horas (1 semana de dedicación)
**Resultado esperado:** Dominio completo del proyecto, capacidad de liderar equipos y tomar decisiones arquitectónicas

---

## 📈 Métricas del Proyecto

### Código y Arquitectura

| Categoría | Métrica | Valor |
|-----------|---------|-------|
| **Frontend** | Archivos TypeScript | 592 |
| | Componentes React | 356 |
| | Líneas de código | ~85,000 |
| | Stores Zustand | 11 |
| | Mecánicas educativas | 33 |
| **Backend** | Módulos funcionales | 11 |
| | Endpoints REST | 470+ |
| | Líneas de código | ~45,000 |
| | Servicios | 40+ |
| | Middleware | 8 |
| **Base de Datos** | Schemas | 9 |
| | Tablas | 44 |
| | ENUMs | 24 |
| | Triggers | 30 |
| | Funciones | 26 |
| | Índices | 150+ |
| | Líneas DDL | ~25,000 |
| **Total** | Líneas de código | ~155,000 |

### Documentación Generada (Ciclo 3 - Consolidado Final)

| Categoría | Documentos | Palabras |
|-----------|------------|----------|
| Requerimientos | 4 | ~14,663 |
| Especificaciones Técnicas | 10 | ~32,286 |
| Desarrollo (BD+Backend+Frontend) | 20 | ~48,189 |
| Planificación | 7 | ~27,946 |
| Quick Reference | 11 | ~14,144 |
| Documentos raíz | 4 | ~15,499 |
| **TOTAL** | **56** | **~152,727** |

**Tamaño total:** 1.6 MB
**Última actualización:** 27 de Octubre, 2025

### Esfuerzo y Costos

| Concepto | Horas | Costo USD |
|----------|-------|-----------|
| Código existente (v0.9.0) | 1,200h | ~$180,000 |
| MVP a v1.0.0 (Sprint 0-6) | 438h | $65,370 |
| Contingencia 15% | - | +$9,805 |
| **Total a Producción** | **1,638h** | **~$255,175** |

### ROI Proyectado

```
Inversión adicional:     $75,176  (7 semanas a v1.0.0)
Cost avoidance año 1:    $386,000
Revenue increase año 1:  $216,000
Efficiency gains año 1:  $93,600
────────────────────────────────────
Total return año 1:      $695,600
NET BENEFIT:             $620,424
ROI:                     826%
Payback period:          0.9 meses
```

---

## 🚦 Estado Actual

### Scores por Módulo

| Módulo | Estado | Score | Completitud |
|--------|--------|-------|-------------|
| **Autenticación** | ⚠️ Beta | 68/100 | 90% (~~email verification~~ - CANCELADO, ver ADR-001) |
| **Base de Datos** | ✅ Sólido | 85/100 | 95% |
| **Educación** | ⚠️ Parcial | 92/100 | 70% (Módulos 1 y 4 completos) |
| **Gamificación** | ⚠️ Parcial | 78/100 | 67% (falta auto-detection) |
| **Backend API** | ✅ Sólido | 82/100 | 85% |
| **Frontend UI** | ⚠️ Parcial | 75/100 | 80% |
| **Social** | 🔴 Roto | 0/100 | 25% (tablas faltantes) |
| **Teacher Portal** | ⚠️ Parcial | 70/100 | 60% (backend completo, UI parcial) |
| **Admin Dashboard** | ⚠️ Parcial | 65/100 | 55% |
| **Seguridad** | 🔴 Crítico | 42/100 | 60% (4 vulnerabilidades P0) |
| **Performance** | ⚠️ Mejorable | 62/100 | 65% (no escala >500 usuarios) |

### Score Global

```
┌─────────────────────────────────────┐
│  ESTADO ACTUAL: v0.9.0-beta         │
│  SCORE GLOBAL:  61/100              │
│  VEREDICTO:     NO PRODUCTION-READY │
│  RECOMENDADO:   STAGING/BETA        │
└─────────────────────────────────────┘

DESGLOSE:
  Funcionalidad:  69/100  ━━━━━━━━━━━━━━░░░░░░  (Beta funcional)
  Seguridad:      42/100  ━━━━━━━━░░░░░░░░░░░░  (CRÍTICO)
  Performance:    62/100  ━━━━━━━━━━━━░░░░░░░░  (Mejorable)
  Coherencia:     73/100  ━━━━━━━━━━━━━━░░░░░░  (Gaps menores)
  Estabilidad:    61/100  ━━━━━━━━━━━━░░░░░░░░  (Social roto)

TARGET v1.0.0:  90/100  (Production-Ready)
```

### Issues Críticos (P0)

10 issues bloqueadores identificados:

1. ✅ Tablas social_features faltantes → **Solución: 30 min**
2. 🔴 SQL Injection en RLS (CVSS 8.2) → **2 horas**
3. 🔴 IDOR en 15+ endpoints (CVSS 7.8) → **8 horas**
4. ⚠️ Maya Ranks case mismatch → **4 horas**
5. 🔴 JWT tokens sin hash (CVSS 8.1) → **8 horas**
6. ✅ Email verification ~~(implementar)~~ **CANCELADO** - Ver ADR-001
7. 🔴 XSS en content editor (CVSS 6.9) → **4 horas**
8. ⚠️ Session validation missing → **8 horas**
9. ⚠️ RLS policies incomplete → **6 horas**
10. ⚠️ Error handling exposes stack → **3 horas**

**Total P0:** 39.5 horas, $6,725, Sprint 0 (1 semana)

Ver [ISSUES-CRITICOS.md](./04-planificacion/correcciones/ISSUES-CRITICOS.md) para detalles completos.

---

## 🗓️ Roadmap a Producción

### Timeline (7 semanas)

```
┌─────────────────────────────────────────────────────────────────┐
│                    ROADMAP A PRODUCCIÓN v1.0.0                  │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  Sprint 0:  30 Oct - 6 Nov   ████████░░░░░░░░░░░░░░ (Blockers) │
│  Sprint 1:  7 Nov - 13 Nov   ░░░░░░░░████████░░░░░░ (Security) │
│  Sprint 2:  14 Nov - 20 Nov  ░░░░░░░░░░░░░░████████ (Security) │
│  Sprint 3:  21 Nov - 27 Nov  ████████░░░░░░░░░░░░░░ (Perf)     │
│  Sprint 4:  28 Nov - 4 Dic   ░░░░░░░░████████░░░░░░ (Perf)     │
│  Sprint 5:  5 Dic - 11 Dic   ░░░░░░░░░░░░░░████████ (Features) │
│  Sprint 6:  12 Dic - 18 Dic  ████████░░░░░░░░░░░░░░ (Features) │
│                                                                   │
│  Testing:   19 Dic - 25 Dic  ████████████████████████ (QA)      │
│                                                                   │
│  🚀 LAUNCH: 11 Diciembre 2025                                   │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### Fases

#### **Fase 0: Bloqueadores Críticos** (1 semana, $6,725)
- Sprint 0 (P0 issues)
- Objetivo: ALPHA funcional en staging
- Entregables: Social funcional, vulnerabilidades P0 resueltas

#### **Fase 1: Security Hardening** (2 semanas, $21,000)
- Sprint 1-2 (P1 security)
- Objetivo: Security score 42 → 75
- Entregables: ~~Email verification~~ (CANCELADO - ADR-001), rate limiting, token security

#### **Fase 2: Performance Optimization** (2 semanas, $15,495)
- Sprint 3-4 (P2 performance)
- Objetivo: Performance score 62 → 80
- Entregables: Redis cache, code splitting, DB optimization

#### **Fase 3: Features Completion** (2 semanas, $21,150)
- Sprint 5-6 (P2 features)
- Objetivo: Completitud 85% → 92%
- Entregables: Achievements auto-detection, certificados, validadores

**Total:** 7 semanas, $64,370 (+15% contingencia = $74,026)

Ver [SPRINTS-DETALLADOS.md](./04-planificacion/sprints/SPRINTS-DETALLADOS.md) para el plan completo sprint-by-sprint.

---

## 🤝 Cómo Contribuir

### Setup de Desarrollo

#### 1. Clonar Repositorios

```bash
# Backend
git clone <repo-backend> /path/to/backend
cd /path/to/backend
npm install

# Frontend
git clone <repo-frontend> /path/to/frontend
cd /path/to/frontend
npm install
```

#### 2. Configurar Variables de Entorno

```bash
# Backend (.env)
cp .env.example .env
# Editar: DB_HOST, DB_PASSWORD, JWT_SECRET

# Frontend (.env)
cp .env.example .env
# Editar: VITE_API_URL
```

#### 3. Setup de Base de Datos

```bash
# Crear base de datos
psql -U postgres -c "CREATE DATABASE glit_platform;"

# Ejecutar DDL
cd database/
./02_execute_ddl.sh

# Seeds
psql -U glit_user -d glit_platform -f seeds/01_achievements_seed.sql
```

#### 4. Iniciar Servidores

```bash
# Backend (puerto 3006)
cd backend/
npm run dev

# Frontend (puerto 3005)
cd frontend/
npm run dev
```

### Guías de Contribución

1. **Branch naming:** `feature/`, `bugfix/`, `hotfix/`
2. **Commits:** Conventional Commits (`feat:`, `fix:`, `docs:`)
3. **PR template:** Seguir checklist en `.github/PULL_REQUEST_TEMPLATE.md`
4. **Testing:** Coverage mínimo 60% para features nuevos
5. **Documentación:** Actualizar docs relevantes en cada PR

### Áreas que Necesitan Contribución

Ver [FEATURES-PENDIENTES.md](./04-planificacion/features/FEATURES-PENDIENTES.md) para backlog priorizado.

**High Priority:**
- ~~Email verification system~~ (40h) - **CANCELADO** (Ver ADR-001)
- Redis cache layer (27h)
- Achievements auto-detection (25h)
- Digital certificates (15h)

---

## 📚 Referencias Adicionales

### Documentación Original

- **Análisis preliminar:** `/docs/projects/glit-analisys/ciclo-1-preliminar/`
- **Análisis de validación:** `/docs/projects/glit-analisys/ciclo-2-validacion/`
- **Análisis final:** `/docs/projects/glit-analisys/ciclo-3-final/`

### Documentación Histórica (Legacy GLIT)

Esta documentación incluye una carpeta **historico-glit/** con contenido preservado del proyecto GLIT legacy:

- **Ubicación:** `/home/isem/workspace/workspace-gamilit/docs/historico-glit/`
- **Contenido:**
  - Sprints históricos (06-sprints/)
  - Analysis profundos (09-analysis/)
  - Implementation reports
  - Documentos raíz (README.md, INDEX.md, DEPLOYMENT_GUIDE.md, etc.)
  - Assets multimedia (PDFs, imágenes, diagramas)

Esta documentación legacy se mantiene como referencia histórica pero **NO debe usarse como base para desarrollo actual**. La documentación principal está en las carpetas 01-04 de este workspace.

### Código Fuente

- **Backend:** `/home/isem/workspace/projects/glit/backend/`
- **Frontend:** `/home/isem/workspace/glit-platform-v2/`
- **Database:** `/home/isem/workspace/projects/glit/database/`

### Herramientas y Stack

- **React:** https://react.dev/
- **Node.js:** https://nodejs.org/
- **PostgreSQL:** https://www.postgresql.org/
- **Vite:** https://vitejs.dev/
- **TypeScript:** https://www.typescriptlang.org/
- **Tailwind CSS:** https://tailwindcss.com/
- **Zustand:** https://github.com/pmndrs/zustand
- **Socket.IO:** https://socket.io/

---

## 📞 Contacto y Soporte

**Project Lead:** [Nombre]
**Tech Lead:** [Nombre]
**Email:** [email]
**Slack:** #glit-dev

---

## 📝 Changelog de Documentación

### Versión 3.0 - Ciclo 3 (27 Octubre 2025) ⭐ ACTUAL
- ✅ Índice maestro consolidado mejorado
- ✅ 56 documentos totales (1.6 MB, ~152,727 palabras)
- ✅ Nueva sección: Guía Rápida de Navegación (29 escenarios)
- ✅ Nueva sección: Rutas de Aprendizaje (4 rutas progresivas)
- ✅ Guía DevOps/SRE agregada
- ✅ Métricas actualizadas con números reales
- ✅ Referencias cruzadas mejoradas
- ✅ Categorías finales: Requerimientos (4), Especificaciones (10), Desarrollo (20), Planificación (7), Quick Reference (11), Raíz (4)

### Octubre 2025 - Actualización de Decisiones Arquitectónicas
- ✅ Email verification removido del sistema (ADR-001)
- ✅ Documentación actualizada (33+ archivos)
- ✅ Versiones actualizadas (React 19, Node 20, PostgreSQL 16)
- ✅ Referencias en README marcadas como CANCELADO

### Versión 2.0 - Ciclo 2 (27 Octubre 2025)
- ✅ Validación de coherencia entre documentos
- ✅ Trazabilidad completa BD-Backend-Frontend
- ✅ Shared Types Library consolidada
- ✅ Diagramas de arquitectura agregados
- ✅ Quick Reference cards creadas (7 documentos)
- ✅ Guías de testing y deployment

### Versión 1.0 - Ciclo 1 (27 Octubre 2025)
- ✅ Estructura base de carpetas creada
- ✅ 34 documentos consolidados iniciales
- ✅ Categorías: Requerimientos (4), Especificaciones (6), Desarrollo (18), Planificación (6)
- ✅ Fuentes: Análisis de 3 ciclos + documentación original + código actual

---

## 🏆 Créditos

**Documentación generada por:**
- Análisis automatizado con Claude Code
- Consolidación de 430+ archivos de código
- Síntesis de 3 ciclos de análisis (20,000+ líneas)
- Revisión de documentación original (47,000+ líneas)

**Equipo de Desarrollo GLIT:**
- Backend: [Equipo Backend]
- Frontend: [Equipo Frontend]
- QA: [Equipo QA]
- Product: [Product Owner]

---

**Última actualización:** 27 de Octubre, 2025
**Versión del documento:** 3.0 (Ciclo 3 - Consolidación Final)
**Próxima revisión:** Mantenimiento continuo según evolución del proyecto

---

**[⬆ Volver arriba](#gamilit---documentación-consolidada-del-proyecto-glit)**
