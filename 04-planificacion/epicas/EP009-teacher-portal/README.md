# EP009: Teacher Portal

## Resumen Ejecutivo

**Épica:** EP009 - Teacher Portal
**Prioridad:** Alta (P1)
**Estado:** NOT STARTED
**Owner:** TBD
**Versión:** 1.0
**Fecha Creación:** 2025-10-28

### Métricas Clave

| Métrica | Valor |
|---------|-------|
| **Story Points Totales** | 80 SP |
| **Historias de Usuario** | 5 historias |
| **Endpoints API** | 29 endpoints |
| **Duración Estimada** | 3 semanas (6 sprints) |
| **Equipo Requerido** | 2 Backend + 1 Frontend |
| **Presupuesto** | $12,000 USD |
| **Dependencias** | EP001 (Auth), EP002 (Student), EP003 (Mechanics) |

### Objetivos de la Épica

Implementar el portal completo para profesores que permita:

1. **Gestión de Aulas (Classrooms):** Crear, administrar y monitorear classrooms
2. **Asignación de Tareas:** Crear y gestionar assignments para estudiantes
3. **Calificación:** Evaluar submissions y proporcionar feedback
4. **Seguimiento de Progreso:** Monitorear progreso individual y grupal de estudiantes
5. **Análisis y Reportes:** Generar reportes de desempeño y engagement

### Valor de Negocio

- **Impacto:** CRÍTICO - Sin Teacher Portal, los profesores no pueden gestionar sus clases
- **ROI Estimado:** Alto - Fundamental para adopción de la plataforma
- **Usuarios Afectados:** 100% de profesores (rol crítico)
- **Dependencia de Fase 2:** Esta épica cubre 29 endpoints documentados en Fase 2 que NO tienen épica asignada

---

## Historias de Usuario

### HU-EP009-01: Gestión de Classrooms (16 SP)
**Como** profesor
**Quiero** crear y administrar mis classrooms (aulas)
**Para** organizar a mis estudiantes por clase, grado y materia

**Endpoints:**
- POST /api/teacher/classrooms
- GET /api/teacher/classrooms
- GET /api/teacher/classrooms/:id
- PUT /api/teacher/classrooms/:id
- DELETE /api/teacher/classrooms/:id
- GET /api/teacher/classrooms/:id/students
- POST /api/teacher/classrooms/:id/students
- DELETE /api/teacher/classrooms/:id/students/:studentId

**Criterios de Aceptación:**
- ✓ Profesor puede crear classroom con nombre, descripción, grado, materia
- ✓ Listado de classrooms con paginación (10, 25, 50, 100 items)
- ✓ Detalles completos del classroom incluyendo estadísticas
- ✓ Actualización de información del classroom
- ✓ Soft delete de classroom (is_active = false)
- ✓ Listar estudiantes del classroom con paginación
- ✓ Agregar estudiantes al classroom (individual o batch)
- ✓ Remover estudiantes del classroom
- ✓ Validación: Solo teacher owner puede modificar su classroom
- ✓ Rate limiting: 100 req/15min

**Definición de Hecho:**
- [ ] 8 endpoints implementados y funcionando
- [ ] Tests unitarios >80% coverage
- [ ] Tests E2E para flujo completo de classroom
- [ ] Middleware de ownership implementado
- [ ] Validación Joi/Zod implementada
- [ ] Documentación API actualizada
- [ ] Frontend: Componentes de gestión de classrooms

---

### HU-EP009-02: Gestión de Assignments (20 SP)
**Como** profesor
**Quiero** crear y administrar assignments (tareas)
**Para** asignar trabajos a mis estudiantes y evaluar su aprendizaje

**Endpoints:**
- POST /api/teacher/assignments
- GET /api/teacher/assignments
- GET /api/teacher/assignments/:id
- PUT /api/teacher/assignments/:id
- DELETE /api/teacher/assignments/:id
- POST /api/teacher/assignments/:id/assign
- GET /api/teacher/assignments/:id/submissions
- POST /api/teacher/assignments/:id/grade

**Criterios de Aceptación:**
- ✓ Crear assignment con título, descripción, tipo, puntos, deadline
- ✓ Soportar tipos: quiz, homework, project, exam, discussion
- ✓ Listar assignments del profesor con filtros (status, type, classroom)
- ✓ Ver detalles del assignment con estadísticas de submissions
- ✓ Actualizar assignment (título, descripción, puntos, deadline)
- ✓ Soft delete assignment
- ✓ Asignar assignment a uno o múltiples classrooms
- ✓ Ver todas las submissions del assignment
- ✓ Calificar submission con puntos y feedback
- ✓ Validación: Solo teacher owner puede modificar su assignment
- ✓ Rate limiting: 100 req/15min

**Definición de Hecho:**
- [ ] 8 endpoints implementados y funcionando
- [ ] Tests unitarios >80% coverage
- [ ] Tests E2E para flujo completo de assignment
- [ ] Middleware de ownership implementado
- [ ] Validación de tipos de assignment
- [ ] Frontend: Componentes de gestión de assignments
- [ ] Frontend: Editor de assignments con rich text

---

### HU-EP009-03: Sistema de Calificación (16 SP)
**Como** profesor
**Quiero** calificar submissions y proporcionar feedback
**Para** evaluar el desempeño de mis estudiantes y guiar su aprendizaje

**Endpoints:**
- GET /api/teacher/grading/pending
- GET /api/teacher/grading/:submissionId
- POST /api/teacher/grading/:submissionId/grade
- POST /api/teacher/grading/:submissionId/feedback

**Criterios de Aceptación:**
- ✓ Listar submissions pendientes de calificación con paginación
- ✓ Filtrar por classroom, assignment, student
- ✓ Ver detalles completos de la submission
- ✓ Calificar submission con puntos (0-max_points del assignment)
- ✓ Proporcionar feedback textual (max 2000 caracteres)
- ✓ Actualizar calificación si es necesario (con audit log)
- ✓ Marcar submission como graded/pending_review/needs_revision
- ✓ Notificar al estudiante cuando se califique
- ✓ Rate limiting: 100 req/15min

**Definición de Hecho:**
- [ ] 4 endpoints implementados y funcionando
- [ ] Tests unitarios >80% coverage
- [ ] Tests E2E para flujo de calificación
- [ ] Validación de rango de puntos (0-max_points)
- [ ] Sistema de notificaciones implementado
- [ ] Frontend: Interfaz de calificación intuitiva
- [ ] Frontend: Editor de feedback con rich text

---

### HU-EP009-04: Seguimiento de Progreso Estudiantil (12 SP)
**Como** profesor
**Quiero** monitorear el progreso de mis estudiantes
**Para** identificar estudiantes que necesiten apoyo adicional

**Endpoints:**
- GET /api/teacher/students/:id/progress
- GET /api/teacher/students/:id/analytics
- GET /api/teacher/students/:id/notes
- POST /api/teacher/students/:id/notes

**Criterios de Aceptación:**
- ✓ Ver progreso del estudiante (assignments completados, promedio, etc.)
- ✓ Ver analytics detallado (tiempo dedicado, performance por tema, etc.)
- ✓ Ver notas privadas del profesor sobre el estudiante
- ✓ Crear notas privadas sobre el estudiante
- ✓ Filtrar progreso por rango de fechas
- ✓ Exportar datos de progreso (CSV/JSON)
- ✓ Validación: Solo teacher de los classrooms del estudiante puede ver datos
- ✓ Rate limiting: 100 req/15min

**Definición de Hecho:**
- [ ] 4 endpoints implementados y funcionando
- [ ] Tests unitarios >80% coverage
- [ ] Tests E2E para flujo de seguimiento
- [ ] Middleware de verificación de relación teacher-student
- [ ] Frontend: Dashboard de progreso estudiantil
- [ ] Frontend: Sistema de notas privadas

---

### HU-EP009-05: Analytics y Reportes (16 SP)
**Como** profesor
**Quiero** generar reportes de desempeño de mis classrooms
**Para** tomar decisiones informadas sobre mi enseñanza

**Endpoints:**
- GET /api/teacher/analytics/classroom/:id
- GET /api/teacher/analytics/student/:id
- GET /api/teacher/analytics/assignment/:id
- GET /api/teacher/analytics/engagement
- GET /api/teacher/analytics/reports

**Criterios de Aceptación:**
- ✓ Analytics de classroom (promedio, distribución de calificaciones, etc.)
- ✓ Analytics de estudiante (tendencias, performance por tema, etc.)
- ✓ Analytics de assignment (tiempo promedio, tasa de completitud, etc.)
- ✓ Métricas de engagement (login frequency, time on platform, etc.)
- ✓ Generar reportes predefinidos (semanal, mensual, trimestral)
- ✓ Exportar reportes en PDF/CSV
- ✓ Filtrar por rango de fechas
- ✓ Cache de analytics (TTL: 5 minutos)
- ✓ Rate limiting: 100 req/15min

**Definición de Hecho:**
- [ ] 5 endpoints implementados y funcionando
- [ ] Tests unitarios >80% coverage
- [ ] Tests E2E para generación de reportes
- [ ] Sistema de cache implementado (Redis)
- [ ] Exportación PDF implementada
- [ ] Frontend: Dashboard de analytics
- [ ] Frontend: Generador de reportes personalizado

---

## Arquitectura Técnica

### Stack Backend
- **Framework:** Node.js + TypeScript + Express
- **Database:** PostgreSQL 16
- **ORM:** Prisma (preferido) o TypeORM
- **Validación:** Joi o Zod
- **Authentication:** JWT (reusa EP001)
- **Cache:** Redis (para analytics)

### Stack Frontend
- **Framework:** React + TypeScript
- **State Management:** Zustand
- **UI Library:** Tailwind CSS + shadcn/ui
- **Forms:** React Hook Form + Zod validation
- **Charts:** Recharts o Chart.js (analytics)
- **PDF Export:** jsPDF o react-pdf

### Schemas de Base de Datos

#### Tablas Requeridas (ya existentes en Fase 1)
```sql
-- Schema: content_management
CREATE TABLE classrooms (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  teacher_id UUID NOT NULL REFERENCES auth.users(id),
  name VARCHAR(255) NOT NULL,
  description TEXT,
  school_id UUID,
  grade_level VARCHAR(50),
  subject VARCHAR(100),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE classroom_students (
  classroom_id UUID REFERENCES classrooms(id),
  student_id UUID REFERENCES auth.users(id),
  enrolled_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (classroom_id, student_id)
);

CREATE TABLE assignments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  teacher_id UUID NOT NULL REFERENCES auth.users(id),
  title VARCHAR(255) NOT NULL,
  description TEXT,
  type VARCHAR(50), -- quiz, homework, project, exam, discussion
  max_points INTEGER NOT NULL,
  deadline TIMESTAMP,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE assignment_classrooms (
  assignment_id UUID REFERENCES assignments(id),
  classroom_id UUID REFERENCES classrooms(id),
  assigned_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (assignment_id, classroom_id)
);

CREATE TABLE submissions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  assignment_id UUID REFERENCES assignments(id),
  student_id UUID REFERENCES auth.users(id),
  content TEXT,
  status VARCHAR(50), -- pending, graded, pending_review, needs_revision
  points_earned INTEGER,
  feedback TEXT,
  submitted_at TIMESTAMP DEFAULT NOW(),
  graded_at TIMESTAMP,
  graded_by UUID REFERENCES auth.users(id)
);

CREATE TABLE teacher_student_notes (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  teacher_id UUID REFERENCES auth.users(id),
  student_id UUID REFERENCES auth.users(id),
  note TEXT NOT NULL,
  is_private BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### Middleware Requerido

1. **authenticateJWT** - Verifica JWT token válido (reusa de EP001)
2. **requireTeacherRole** - Verifica que user.role in ['teacher', 'admin_teacher', 'super_admin']
3. **verifyClassroomOwnership** - Verifica que classroom.teacher_id === user.id
4. **verifyAssignmentOwnership** - Verifica que assignment.teacher_id === user.id
5. **verifyStudentAccess** - Verifica que teacher tiene acceso al estudiante (via classroom)
6. **rateLimitMiddleware** - 100 req/15min para endpoints teacher

### Rate Limiting Strategy

```typescript
// Rate limiting configuration
const teacherRateLimit = {
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100, // 100 requests per window
  message: 'Too many requests from this IP, please try again later.',
  standardHeaders: true,
  legacyHeaders: false,
};
```

---

## Testing Strategy

### Tests Unitarios (Target: >80% coverage)

**Backend:**
- Controllers: 29 endpoints × 2 tests (success + error) = 58 tests
- Services: Classroom, Assignment, Grading, Analytics services = 40 tests
- Middleware: Ownership, access verification = 10 tests
- Validations: Joi/Zod schemas = 15 tests
- **Total Backend:** ~123 tests

**Frontend:**
- Components: Classroom, Assignment, Grading, Analytics = 25 tests
- Forms: Validación de formularios = 10 tests
- State management: Zustand stores = 8 tests
- **Total Frontend:** ~43 tests

### Tests de Integración

- API Integration tests: 29 endpoints = 29 tests
- Database integration: CRUD operations = 10 tests
- **Total Integration:** ~39 tests

### Tests E2E (Playwright/Cypress)

1. Flujo completo: Crear classroom → Agregar estudiantes → Crear assignment → Calificar
2. Flujo analytics: Ver reportes → Exportar PDF
3. Flujo progreso: Monitorear estudiante → Crear nota
4. **Total E2E:** ~10 scenarios

**Total Tests:** ~215 tests

---

## Roadmap y Sprints

### Sprint 1 (Semana 1) - Classroom Management (16 SP)
**Duración:** 5 días
**Equipo:** 1 Backend Dev + 1 Frontend Dev

**Tareas Backend:**
- [ ] Implementar POST /api/teacher/classrooms (2 SP)
- [ ] Implementar GET /api/teacher/classrooms con paginación (2 SP)
- [ ] Implementar GET/PUT/DELETE /api/teacher/classrooms/:id (3 SP)
- [ ] Implementar gestión de estudiantes (POST/GET/DELETE students) (4 SP)
- [ ] Middleware verifyClassroomOwnership (1 SP)
- [ ] Tests unitarios classroom service (2 SP)
- [ ] Tests E2E classroom flow (2 SP)

**Tareas Frontend:**
- [ ] Componente ClassroomList con paginación (2 SP)
- [ ] Formulario CreateClassroom (2 SP)
- [ ] Componente ClassroomDetails (2 SP)
- [ ] Gestión de estudiantes en classroom (3 SP)
- [ ] Tests componentes classroom (2 SP)

### Sprint 2 (Semana 1-2) - Assignment Management (20 SP)
**Duración:** 6 días
**Equipo:** 1 Backend Dev + 1 Frontend Dev

**Tareas Backend:**
- [ ] Implementar POST /api/teacher/assignments (3 SP)
- [ ] Implementar GET /api/teacher/assignments con filtros (3 SP)
- [ ] Implementar GET/PUT/DELETE /api/teacher/assignments/:id (4 SP)
- [ ] Implementar POST assign y GET submissions (4 SP)
- [ ] Middleware verifyAssignmentOwnership (1 SP)
- [ ] Tests unitarios assignment service (3 SP)
- [ ] Tests E2E assignment flow (2 SP)

**Tareas Frontend:**
- [ ] Componente AssignmentList con filtros (3 SP)
- [ ] Formulario CreateAssignment con rich text (4 SP)
- [ ] Componente AssignmentDetails (2 SP)
- [ ] Sistema de asignación a classrooms (2 SP)
- [ ] Tests componentes assignment (2 SP)

### Sprint 3 (Semana 2) - Grading System (16 SP)
**Duración:** 5 días
**Equipo:** 1 Backend Dev + 1 Frontend Dev

**Tareas Backend:**
- [ ] Implementar GET /api/teacher/grading/pending (2 SP)
- [ ] Implementar GET grading/:submissionId (2 SP)
- [ ] Implementar POST grade con validación de puntos (4 SP)
- [ ] Implementar POST feedback (2 SP)
- [ ] Sistema de notificaciones (3 SP)
- [ ] Tests unitarios grading service (2 SP)
- [ ] Tests E2E grading flow (1 SP)

**Tareas Frontend:**
- [ ] Componente GradingQueue (3 SP)
- [ ] Interfaz de calificación (4 SP)
- [ ] Editor de feedback con rich text (3 SP)
- [ ] Sistema de notificaciones frontend (2 SP)
- [ ] Tests componentes grading (2 SP)

### Sprint 4 (Semana 2-3) - Student Progress (12 SP)
**Duración:** 4 días
**Equipo:** 1 Backend Dev + 1 Frontend Dev

**Tareas Backend:**
- [ ] Implementar GET students/:id/progress (3 SP)
- [ ] Implementar GET students/:id/analytics (3 SP)
- [ ] Implementar GET/POST students/:id/notes (2 SP)
- [ ] Middleware verifyStudentAccess (1 SP)
- [ ] Tests unitarios progress service (2 SP)
- [ ] Tests E2E progress flow (1 SP)

**Tareas Frontend:**
- [ ] Dashboard de progreso estudiantil (4 SP)
- [ ] Sistema de notas privadas (2 SP)
- [ ] Exportación de datos (CSV) (2 SP)
- [ ] Tests componentes progress (2 SP)

### Sprint 5 (Semana 3) - Analytics & Reports (16 SP)
**Duración:** 5 días
**Equipo:** 1 Backend Dev + 1 Frontend Dev

**Tareas Backend:**
- [ ] Implementar analytics endpoints (classroom, student, assignment) (6 SP)
- [ ] Implementar engagement metrics (2 SP)
- [ ] Implementar generación de reportes (2 SP)
- [ ] Sistema de cache Redis (2 SP)
- [ ] Exportación PDF backend (2 SP)
- [ ] Tests unitarios analytics service (2 SP)

**Tareas Frontend:**
- [ ] Dashboard de analytics con charts (5 SP)
- [ ] Generador de reportes personalizado (3 SP)
- [ ] Exportación PDF frontend (2 SP)
- [ ] Tests componentes analytics (2 SP)

### Sprint 6 (Semana 3) - Integration & Polish (Incluido en 80 SP)
**Duración:** 3 días
**Equipo:** 2 Backend Devs + 1 Frontend Dev

**Tareas:**
- [ ] Integración completa de todos los módulos (4 SP)
- [ ] Tests E2E completos (29 endpoints) (4 SP)
- [ ] Performance testing y optimización (3 SP)
- [ ] Documentación final API (2 SP)
- [ ] Code review y refactoring (3 SP)
- [ ] Bug fixing (4 SP)

---

## Dependencias

### Dependencias Bloqueantes
1. **EP001 (Auth System):** REQUIRED - Necesita JWT authentication y role system
2. **EP002 (Student Module):** REQUIRED - Necesita tablas de usuarios estudiantes
3. **Database Schema:** REQUIRED - Tablas classrooms, assignments, submissions deben existir

### Dependencias Opcionales
1. **EP003 (Educational Mechanics):** Nice to have - Para integrar assignments con mechanics
2. **EP007 (Deployment):** Nice to have - Para Redis cache en producción

### Riesgos y Mitigación

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Tablas DB no existen | Baja | Alto | Verificar schema antes de Sprint 1 |
| EP001 no completo | Media | Alto | Coordinar con equipo EP001, usar mock auth si necesario |
| Performance analytics | Media | Medio | Implementar cache Redis desde Sprint 5 |
| Complejidad grading | Media | Medio | Asignar dev senior a Sprint 3 |
| Exportación PDF lenta | Baja | Bajo | Usar job queue si es necesario |

---

## Métricas de Éxito

### KPIs Técnicos
- ✓ 29 endpoints implementados y funcionando
- ✓ Test coverage >80% (backend y frontend)
- ✓ Response time p95 <200ms
- ✓ Zero critical bugs en producción
- ✓ API documentation 100% completa

### KPIs de Negocio
- ✓ 100% de profesores pueden crear classrooms
- ✓ 100% de profesores pueden asignar tareas
- ✓ 100% de profesores pueden calificar submissions
- ✓ >90% satisfaction rate en encuestas de profesores
- ✓ Tiempo promedio de calificación <5 minutos

### Métricas de Performance
- Response time promedio: <100ms
- Response time p95: <200ms
- Throughput: >1000 req/s
- Error rate: <0.1%
- Uptime: >99.9%

---

## Presupuesto Detallado

### Costos de Desarrollo

**Backend Development:**
- Sprint 1 (Classroom): 16 SP × $75/SP = $1,200
- Sprint 2 (Assignments): 20 SP × $75/SP = $1,500
- Sprint 3 (Grading): 16 SP × $75/SP = $1,200
- Sprint 4 (Progress): 12 SP × $75/SP = $900
- Sprint 5 (Analytics): 16 SP × $75/SP = $1,200
- **Subtotal Backend:** $6,000

**Frontend Development:**
- Sprint 1-5 (UI/UX): 40 SP × $75/SP = $3,000
- **Subtotal Frontend:** $3,000

**Testing & QA:**
- Unit tests: 10 SP × $75/SP = $750
- Integration tests: 8 SP × $75/SP = $600
- E2E tests: 6 SP × $75/SP = $450
- **Subtotal Testing:** $1,800

**DevOps & Infrastructure:**
- Redis setup: 2 SP × $75/SP = $150
- Monitoring setup: 2 SP × $75/SP = $150
- **Subtotal DevOps:** $300

**Project Management:**
- Planning & coordination: 5% = $555
- **Subtotal PM:** $555

**Contingencia (10%):** $1,060

**TOTAL PRESUPUESTO:** $12,715 ≈ **$12,000 USD**

---

## Notas de Implementación

### Mejores Prácticas

1. **Security First:**
   - Siempre verificar ownership antes de modificar recursos
   - Implementar rate limiting en todos los endpoints
   - Sanitizar inputs para prevenir XSS/SQL Injection
   - Usar prepared statements para queries

2. **Performance:**
   - Implementar paginación en todos los listados
   - Usar cache para analytics (TTL: 5 minutos)
   - Implementar database indexes en columnas frecuentes
   - Lazy loading en frontend para listas largas

3. **UX/UI:**
   - Feedback inmediato en todas las acciones
   - Loading states para operaciones asíncronas
   - Error messages claros y accionables
   - Responsive design (mobile-first)

4. **Code Quality:**
   - TypeScript strict mode
   - ESLint + Prettier configurado
   - Code review obligatorio (2 approvals)
   - Conventional commits

### Referencias de Documentación

- **API Spec:** `/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md` (líneas 597-2130)
- **Database Schema:** `/docs/03-desarrollo/base-de-datos/schemas/`
- **Frontend Design:** `/docs/02-especificaciones-tecnicas/ui-ux/`
- **Fase 2 Report:** `/docs/projects/glit-analisys/05-REPORTE-FINAL-FASE-2-DOCUMENTACION.md`

---

## Aprobaciones

| Rol | Nombre | Fecha | Firma |
|-----|--------|-------|-------|
| Product Owner | TBD | - | - |
| Tech Lead | TBD | - | - |
| Backend Lead | TBD | - | - |
| Frontend Lead | TBD | - | - |

---

**Última actualización:** 2025-10-28
**Versión:** 1.0
**Estado:** DRAFT - Pendiente aprobación
