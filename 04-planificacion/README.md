# Planificación del Proyecto Gamilit

**Versión:** 1.0
**Última actualización:** 28 de Octubre de 2025
**Estado:** Planificación Activa

---

## Descripción General

Este directorio contiene la planificación completa del **Gamilit Platform**, un sistema de gamificación empresarial inspirado en la cultura Maya. El proyecto está estructurado en 8 épicas principales que abarcan desde la infraestructura básica hasta funcionalidades avanzadas de análisis e integraciones.

### Métricas del Proyecto
- **Total de Story Points:** 372 SP
- **Duración estimada:** 18 semanas (4.5 meses)
- **Presupuesto total:** $148,000 USD
- **Épicas principales:** 8
- **Features principales:** ~40+

---

## Estructura de Documentación

### 📋 Documentos Principales

| Documento | Descripción | Acceso Rápido |
|-----------|-------------|---------------|
| **roadmap.md** | Visión estratégica, fases y línea de tiempo del proyecto | [Ver Roadmap](./roadmap.md) |
| **tablero-epicas.md** | Tablero Kanban de las 8 épicas principales | [Ver Tablero de Épicas](./tablero-epicas.md) |
| **tablero-features.md** | Tablero Kanban de features y tareas principales | [Ver Tablero de Features](./tablero-features.md) |

### 📁 Directorios de Contenido

#### `/epicas/`
Contiene la documentación detallada de cada una de las 8 épicas:

1. **EPIC-001**: Infraestructura Base y Configuración Inicial
2. **EPIC-002**: Sistema de Autenticación y Gestión de Usuarios
3. **EPIC-003**: Motor de Gamificación Core
4. **EPIC-004**: Sistema de Logros y Desafíos
5. **EPIC-005**: Sistema de Ranking y Competencias
6. **EPIC-006**: Sistema de Recompensas y Tienda Virtual
7. **EPIC-007**: Analytics y Reportes
8. **EPIC-008**: Integraciones y APIs

Cada épica contiene:
- Descripción y objetivos
- User stories detalladas
- Criterios de aceptación
- Dependencias técnicas
- Plan de sprints

#### `/features/`
Features independientes o transversales que no están ligadas a una única épica:
- Mejoras de UI/UX
- Optimizaciones de rendimiento
- Documentación técnica
- Pruebas y QA

Documentos actuales:
- [FEATURES-IMPLEMENTADAS.md](features/FEATURES-IMPLEMENTADAS.md) - Features completadas
- [FEATURES-PENDIENTES.md](features/FEATURES-PENDIENTES.md) - Features pendientes

#### `/metricas/`
Métricas, KPIs y reportes de seguimiento:
- Velocity por sprint
- Burn-down charts
- Análisis de tiempo estimado vs real
- Reportes de progreso

#### `/sprints/`
Planificación y seguimiento de sprints:
- [SPRINTS-DETALLADOS.md](sprints/SPRINTS-DETALLADOS.md) - Detalle de sprints y tareas

#### `/roadmap/`
Hoja de ruta del proyecto:
- [ROADMAP-GENERAL.md](roadmap/ROADMAP-GENERAL.md) - Roadmap general del proyecto

#### `/correcciones/`
Seguimiento de issues y correcciones:
- [ISSUES-CRITICOS.md](correcciones/ISSUES-CRITICOS.md) - Issues críticos
- [HISTORIAL-CAMBIOS.md](correcciones/HISTORIAL-CAMBIOS.md) - Historial de cambios y correcciones

---

## Cómo Usar Esta Documentación

### Para Product Owners y Stakeholders
1. Comienza con el **roadmap.md** para entender la visión general
2. Revisa el **tablero-epicas.md** para ver el estado actual
3. Profundiza en épicas específicas en `/epicas/` según prioridad

### Para Desarrolladores
1. Consulta el **tablero-features.md** para ver tareas disponibles
2. Lee la documentación de la épica correspondiente en `/epicas/`
3. Verifica dependencias técnicas antes de iniciar desarrollo
4. Actualiza el estado en los tableros Kanban

### Para Scrum Masters
1. Monitorea progreso en ambos tableros Kanban
2. Actualiza métricas en `/metricas/` al final de cada sprint
3. Ajusta estimaciones basándote en velocity histórico
4. Identifica blockers y dependencias entre épicas

---

## Fases del Proyecto

El proyecto Gamilit se desarrolla en 4 fases principales:

### 🏗️ Fase 1: Fundación (Semanas 1-4)
**Objetivo:** Establecer infraestructura y capacidades básicas
**Épicas:** EPIC-001, EPIC-002
**SP:** 80 | **Costo:** $32K

### 🎮 Fase 2: Core Gamificación (Semanas 5-10)
**Objetivo:** Implementar mecánicas centrales de gamificación
**Épicas:** EPIC-003, EPIC-004
**SP:** 126 | **Costo:** $50K

### 🏆 Fase 3: Engagement Avanzado (Semanas 11-15)
**Objetivo:** Sistema de rankings, competencias y recompensas
**Épicas:** EPIC-005, EPIC-006
**SP:** 103 | **Costo:** $41K

### 📊 Fase 4: Analytics e Integraciones (Semanas 16-18)
**Objetivo:** Análisis avanzado y capacidades de integración
**Épicas:** EPIC-007, EPIC-008
**SP:** 63 | **Costo:** $25K

---

## Metodología de Trabajo

### Sistema de Estimación
- **Story Points:** Escala Fibonacci (1, 2, 3, 5, 8, 13, 21)
- **Velocity objetivo:** ~20-22 SP por semana
- **Sprint duration:** 2 semanas (iteraciones)

### Priorización
Usamos el framework **MoSCoW**:
- **Must Have:** Funcionalidad crítica para MVP
- **Should Have:** Importante pero no bloqueante
- **Could Have:** Deseable si hay tiempo
- **Won't Have:** Fuera de scope actual

### Rango Maya
El proyecto utiliza un sistema de ranking inspirado en la jerarquía Maya:
1. **Aj K'in** - Sacerdote (máximo rango)
2. **Nacom** - Guerrero Élite
3. **Ah Kuch Kaboob** - Guerrero
4. **Yalba Uinik** - Ciudadano
5. **P'ek** - Novato

---

## Enlaces Rápidos

### Documentación Técnica
- [Arquitectura del Sistema](../02-arquitectura/)
- [API Reference](../03-api/)
- [Desarrollo](../03-desarrollo/)

### Herramientas de Gestión
- Repositorio: `/workspace-gamilit/`
- Base de datos: `gamilit_platform`
- Timezone: America/Mexico_City

### Guías
- [DEPLOYMENT-GUIDE.md](DEPLOYMENT-GUIDE.md) - Guía de despliegue y deployment

---

## Convenciones y Nomenclatura

### IDs de Épicas
- Formato: `EPIC-XXX` (ej: EPIC-001)
- Rango: 001-008 para épicas principales

### IDs de User Stories
- Formato: `EPIC-XXX-US-YY` (ej: EPIC-001-US-01)
- YY: Número secuencial dentro de la épica

### IDs de Features
- Formato: `FEAT-XXX` (ej: FEAT-001)
- Para features independientes

### Estados en Kanban
1. **Backlog:** No planificado aún
2. **To Do:** Planificado, listo para comenzar
3. **In Progress:** En desarrollo activo
4. **Review:** En revisión/testing
5. **Done:** Completado y desplegado

---

## Control de Versiones

| Versión | Fecha | Cambios | Autor |
|---------|-------|---------|-------|
| 1.0 | 2025-10-28 | Creación inicial de estructura de planificación | Sistema |

---

## Notas Importantes

⚠️ **Este es un documento vivo**: Se espera que la planificación evolucione según:
- Feedback de stakeholders
- Descubrimientos técnicos durante desarrollo
- Cambios en prioridades de negocio
- Velocity real del equipo

📌 **Mantén actualizado**: Todos los miembros del equipo son responsables de actualizar el estado de sus tareas en los tableros Kanban.

🔄 **Revisión periódica**: Los documentos de planificación se revisan y actualizan en:
- Sprint Planning (cada 2 semanas)
- Sprint Review (cada 2 semanas)
- Retrospectivas (cada 2 semanas)

---

## Navegación

- [⬅️ Volver al índice principal](../README.md)
- [⬅️ Desarrollo](../03-desarrollo/README.md)

---

**Última revisión:** 28 de Octubre de 2025
**Próxima revisión:** [Definir fecha de primer Sprint Planning]
