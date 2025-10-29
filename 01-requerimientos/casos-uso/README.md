# Casos de Uso - GLIT Platform

**Proyecto:** GLIT (GAMILIT)
**Fecha:** 28 de Octubre, 2025
**Versión:** 1.0
**Estado:** En Desarrollo

---

## Descripción General

Esta carpeta contiene la documentación formal de casos de uso para la plataforma GLIT, siguiendo el estándar IEEE 830. Los casos de uso están organizados por rol de usuario y describen en detalle los flujos de interacción con el sistema, incluyendo:

- Flujos principales (escenarios de éxito)
- Flujos alternativos (variaciones del flujo normal)
- Flujos de excepción (manejo de errores)
- Trazabilidad completa a código fuente
- Diagramas de secuencia (Mermaid)
- Requisitos no funcionales
- Reglas de negocio
- Criterios de aceptación

---

## Estructura de Documentos

### STUDENT-USE-CASES.md (103 KB)

Documentación completa de 12 casos de uso para el rol **Student**:

**Casos de Uso Completamente Documentados (IEEE 830 completo):**

1. **UC-STU-001: Registro de nuevo estudiante**
   - Flujo completo de registro con validaciones frontend/backend
   - Inicialización de gamificación (50 ML Coins, rango Nacom)
   - Manejo de errores (email duplicado, contraseña débil, conexión perdida)
   - 6 flujos alternativos, 6 flujos de excepción
   - Diagrama de secuencia completo
   - 20+ criterios de aceptación

2. **UC-STU-002: Onboarding y tutorial inicial**
   - Wizard interactivo de 5 pasos
   - Explicación de rangos Maya, ML Coins, módulos, power-ups
   - Achievement "Primer Paso" (+10 ML Coins)
   - Modo interactivo alternativo (tour guiado)
   - 4 flujos alternativos, 4 flujos de excepción
   - Diagrama de secuencia y flujo del wizard

3. **UC-STU-003: Seleccionar y resolver ejercicio**
   - Flujo completo de resolución de ejercicio (37 pasos)
   - Sistema de scoring con multiplicadores de rango
   - Rewards: ML Coins, XP, bonuses (streak, primer intento, score perfecto)
   - Verificación de rank-up y achievements
   - Actualización de progreso de módulo y misiones
   - 4 flujos alternativos (pause/resume, timeout, score perfecto, completación de módulo)
   - 5 flujos de excepción (validación fallida, DB error, conexión perdida, acceso bloqueado, scoring error)
   - Diagrama de secuencia muy detallado
   - 37 reglas de negocio
   - 40+ criterios de aceptación

**Casos de Uso Restantes (Pendientes de Documentación Completa):**

4. **UC-STU-004: Usar power-up durante ejercicio**
   - Comprar y activar power-ups (Pistas, Visión Lectora, Segunda Oportunidad)
   - Deducción de ML Coins y aplicación de efectos
   - Penalización en score

5. **UC-STU-005: Ver progreso y logros personales**
   - Dashboard de estadísticas personales
   - Visualización de achievements desbloqueados
   - Gráficos de progreso por módulo

6. **UC-STU-006: Ascender de rango Maya**
   - Verificación automática de requisitos
   - Animación de celebración
   - Bonus de ML Coins por ascenso

7. **UC-STU-007: Participar en leaderboard**
   - Visualización de posición global, escuela, classroom
   - Leaderboard semanal
   - Notificaciones de cambio de posición

8. **UC-STU-008: Unirse a aula con código de invitación**
   - Ingreso de código de 6 caracteres
   - Validación de código contra classroom
   - Integración con tenant de escuela

9. **UC-STU-009: Ver assignments asignados por teacher**
   - Lista de tareas pendientes, en progreso, completadas
   - Filtros por fecha de entrega y estado
   - Detalles de cada assignment

10. **UC-STU-010: Enviar submission de tarea**
    - Completar assignment y marcar como entregado
    - Tracking de fecha de entrega (on-time vs. late)
    - Notificación a teacher

11. **UC-STU-011: Comprar power-up con ML Coins**
    - Shop de power-ups
    - Validación de balance suficiente
    - Transacción de ML Coins y actualización de inventario

12. **UC-STU-012: Mantener streak diario**
    - Login diario para mantener racha
    - Bonus incremental por streak (2 ML Coins × días)
    - Notificaciones de recordatorio

---

### TEACHER-USE-CASES.md (Pendiente)

Documentación de 8 casos de uso para el rol **Teacher**:

1. **UC-TEACH-001: Crear aula virtual**
2. **UC-TEACH-002: Invitar estudiantes a aula**
3. **UC-TEACH-003: Asignar tarea a estudiantes**
4. **UC-TEACH-004: Calificar submission manual**
5. **UC-TEACH-005: Ver dashboard de progreso del aula**
6. **UC-TEACH-006: Exportar reporte de notas**
7. **UC-TEACH-007: Configurar assignment**
8. **UC-TEACH-008: Analizar rendimiento por ejercicio**

**Estado:** Documentación pendiente. Se requiere investigación adicional de módulo `teacher` en backend.

---

### ADMIN-USE-CASES.md (Pendiente)

Documentación de 6 casos de uso para el rol **Admin**:

1. **UC-ADMIN-001: Gestionar usuarios (CRUD)**
2. **UC-ADMIN-002: Moderar contenido reportado**
3. **UC-ADMIN-003: Configurar feature flags**
4. **UC-ADMIN-004: Exportar datos de sistema**
5. **UC-ADMIN-005: Gestionar organizations (multi-tenancy)**
6. **UC-ADMIN-006: Monitorear salud del sistema**

**Estado:** Documentación pendiente. Se requiere investigación adicional de módulo `admin` en backend.

---

## Trazabilidad a Código Fuente

### Backend (Node.js + TypeScript)

**Módulos principales:**
- `/projects/gamilit-platform-backend/src/modules/auth/` - Autenticación y registro
- `/projects/gamilit-platform-backend/src/modules/educational/` - Ejercicios y scoring
- `/projects/gamilit-platform-backend/src/modules/gamification/` - Rangos, ML Coins, achievements, power-ups
- `/projects/gamilit-platform-backend/src/modules/progress/` - Tracking de progreso
- `/projects/gamilit-platform-backend/src/modules/teacher/` - Dashboard y assignments de teacher
- `/projects/gamilit-platform-backend/src/modules/admin/` - Panel administrativo

**Endpoints documentados:**
- Ver `/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md` para referencia completa de 470+ endpoints

### Frontend (React 19 + TypeScript)

**Features principales:**
- `/projects/gamilit-platform-web/src/features/auth/` - Registro, login, onboarding
- `/projects/gamilit-platform-web/src/features/mechanics/` - 33 mecánicas educativas
- `/projects/gamilit-platform-web/src/features/gamification/` - Rangos, achievements, leaderboards
- `/projects/gamilit-platform-web/src/features/education/` - Dashboard de módulos y ejercicios

**Stores (Zustand):**
- `authStore.ts` - Estado de autenticación
- `exerciseStore.ts` - Estado de ejercicios
- `economyStore.ts` - ML Coins y transacciones
- `ranksStore.ts` - Rangos y XP
- `progressStore.ts` - Progreso de usuario

### Base de Datos (PostgreSQL)

**Schemas principales:**
- `auth_management` - Usuarios, sesiones, perfiles
- `educational_content` - Ejercicios, módulos, intentos
- `gamification_system` - Rangos, ML Coins, achievements, power-ups, streaks
- `progress_tracking` - Progreso por módulo, analytics
- `social_features` - Classrooms, assignments, submissions (teacher)
- `tenant_management` - Multi-tenancy (organizaciones)

---

## Formato de Casos de Uso (IEEE 830)

Cada caso de uso sigue esta estructura estándar:

1. **Descripción Breve** - Resumen ejecutivo de 1-2 líneas
2. **Actores** - Principal y secundarios
3. **Precondiciones** - Estado requerido antes de ejecutar
4. **Postcondiciones** - Estado después de ejecución exitosa/fallida
5. **Flujo Principal** - Pasos detallados del escenario exitoso (8-40 pasos)
6. **Flujos Alternativos** - Variaciones del flujo normal (2-4 flujos)
7. **Flujos de Excepción** - Manejo de errores (3-6 flujos)
8. **Requisitos No Funcionales** - Performance, usabilidad, seguridad, etc.
9. **Reglas de Negocio** - Reglas específicas del dominio (RN-XXX)
10. **Trazabilidad** - Endpoints, componentes, tablas, tests
11. **Diagramas** - Secuencia (Mermaid), estados, flujos
12. **Mockups/Wireframes** - Diseño de pantallas (ASCII art)
13. **Criterios de Aceptación** - Checklist de validación
14. **Notas Adicionales** - Consideraciones de diseño, deuda técnica, features futuras
15. **Historial de Cambios** - Control de versiones del documento

---

## Métricas de Documentación

**Casos de Uso Documentados:**
- ✅ Student: 3/12 completos (25%)
- ⏳ Teacher: 0/8 (0%)
- ⏳ Admin: 0/6 (0%)

**Total:** 3/26 casos de uso (11.5% completitud)

**Líneas de Código (Documentación):**
- STUDENT-USE-CASES.md: 2,238 líneas (103 KB)
- Promedio: 746 líneas por caso de uso detallado
- Estimación para completitud: ~19,300 líneas totales

**Elementos Documentados (UC-STU-001 a UC-STU-003):**
- 10 flujos alternativos
- 15 flujos de excepción
- 3 diagramas de secuencia completos
- 3 diagramas de estados/flujo
- 37+ reglas de negocio
- 70+ criterios de aceptación
- 150+ endpoints/componentes/tablas trazados

---

## Matriz de Trazabilidad (Resumen)

| Caso de Uso | Endpoints | Componentes | Tablas DB | User Stories | Tests |
|-------------|-----------|-------------|-----------|--------------|-------|
| UC-STU-001 | 3 | 7 | 5 | 2 | 5 |
| UC-STU-002 | 3 | 10 | 4 | 2 | 5 |
| UC-STU-003 | 8 | 15 | 7 | 5 | 7 |
| **Total** | **14** | **32** | **16** | **9** | **17** |

---

## Dependencias Entre Casos de Uso

```mermaid
graph TD
    UC001[UC-STU-001: Registro] --> UC002[UC-STU-002: Onboarding]
    UC002 --> UC003[UC-STU-003: Resolver Ejercicio]
    UC003 --> UC004[UC-STU-004: Usar Power-up]
    UC003 --> UC005[UC-STU-005: Ver Progreso]
    UC003 --> UC006[UC-STU-006: Ascenso Rango]
    UC003 --> UC007[UC-STU-007: Leaderboard]
    UC008[UC-STU-008: Unirse a Aula] --> UC009[UC-STU-009: Ver Assignments]
    UC009 --> UC010[UC-STU-010: Enviar Submission]
    UC003 -.opcional.-> UC011[UC-STU-011: Comprar Power-up]
    UC003 -.diario.-> UC012[UC-STU-012: Mantener Streak]
```

---

## Próximos Pasos

### Corto Plazo (1-2 semanas)

1. **Completar casos de uso de Student (UC-STU-004 a UC-STU-012)**
   - 9 casos restantes
   - Estimado: 6,000 líneas adicionales
   - Tiempo: ~3-4 días de documentación

2. **Documentar casos de uso de Teacher (UC-TEACH-001 a UC-TEACH-008)**
   - Investigar módulo teacher en backend
   - Documentar flujos de assignments y grading
   - Estimado: 6,000 líneas
   - Tiempo: ~3-4 días

3. **Documentar casos de uso de Admin (UC-ADMIN-001 a UC-ADMIN-006)**
   - Investigar módulo admin en backend
   - Documentar CRUD de usuarios y feature flags
   - Estimado: 4,500 líneas
   - Tiempo: ~2-3 días

### Mediano Plazo (3-4 semanas)

4. **Crear matriz de trazabilidad completa**
   - Spreadsheet con todos los casos de uso
   - Trazabilidad bidireccional: casos ↔ código
   - Cobertura de tests por caso de uso

5. **Generar diagramas consolidados**
   - Diagrama de casos de uso general (UML)
   - Diagrama de contexto del sistema
   - Mapas de flujo end-to-end

6. **Validar con stakeholders**
   - Revisión con Product Owner
   - Validación con equipo de desarrollo
   - Ajustes según feedback

---

## Glosario

**IEEE 830:** Estándar de la IEEE para especificación de requisitos de software.

**Flujo Principal:** Secuencia de pasos del escenario de éxito sin desviaciones.

**Flujo Alternativo:** Variación del flujo principal que sigue siendo exitosa pero con camino diferente.

**Flujo de Excepción:** Manejo de errores o condiciones anormales.

**Postcondición:** Estado del sistema después de ejecutar el caso de uso.

**Precondición:** Estado requerido del sistema antes de ejecutar el caso de uso.

**Actor:** Usuario o sistema externo que interactúa con el caso de uso.

**RN-XXX:** Regla de Negocio numerada secuencialmente.

**ML Coins:** Machine Learning Coins, moneda virtual de la plataforma GLIT.

**Rango Maya:** Sistema de progresión inspirado en jerarquía Maya (Nacom, Batab, Holcatte, Guerrero, Mercenario).

**Streak:** Racha de días consecutivos de actividad en la plataforma.

**Power-up:** Item consumible que otorga ventajas durante ejercicio (Pistas, Visión Lectora, Segunda Oportunidad).

**Achievement:** Logro desbloqueable por completar objetivos específicos.

**Assignment:** Tarea asignada por teacher a estudiantes de un classroom.

**Submission:** Entrega de assignment por parte de estudiante.

**Tenant:** Organización o institución educativa en sistema multi-tenant.

---

## Contacto y Contribución

**Autor Principal:** Claude Code
**Fecha de Creación:** 28 de Octubre, 2025
**Última Actualización:** 28 de Octubre, 2025

**Para contribuir:**
1. Leer casos de uso existentes para familiarizarse con formato IEEE 830
2. Seguir estructura de 15 secciones por caso de uso
3. Incluir diagramas de secuencia en formato Mermaid
4. Validar trazabilidad con código fuente real
5. Documentar flujos alternativos y de excepción detalladamente
6. Crear pull request con cambios propuestos

**Para reportar issues:**
- Inconsistencias en trazabilidad
- Flujos faltantes o incorrectos
- Reglas de negocio conflictivas
- Criterios de aceptación ambiguos

---

## Referencias

- [Documentación de Visión General](/docs/01-requerimientos/proyecto/VISION-GENERAL.md)
- [Sistema de Gamificación](/docs/01-requerimientos/gamificacion/SISTEMA-GAMIFICACION.md)
- [Trazabilidad Completa](/docs/02-especificaciones-tecnicas/TRAZABILIDAD-COMPLETA.md)
- [API Reference](/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md)

---

**Clasificación:** Interno - Confidencial
**Versión:** 1.0
**Estado:** Draft (En Desarrollo)
