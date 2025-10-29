# Análisis Exhaustivo de Endpoints Backend - Módulo Teacher
## GLIT Platform - Backend API

### 1. ENDPOINTS EXISTENTES PARA TEACHER

#### 1.1 CLASSROOM MANAGEMENT (8 endpoints)
**Ruta Base:** `/api/teacher/classrooms`
**Autenticación:** JWT Required + Teacher Role

| Método | Endpoint | Descripción | Parámetros | Respuesta |
|--------|----------|-------------|-----------|----------|
| POST | `/` | Crear nuevo classroom | `name` (required), `description`, `school_id`, `grade_level`, `subject` | 201 - Classroom object |
| GET | `/` | Obtener todos los classrooms del profesor | `page`, `limit`, `sortBy`, `order` | 200 - Array de classrooms con paginación |
| GET | `/:id` | Obtener detalles del classroom | `id` (path) | 200 - Classroom object |
| PUT | `/:id` | Actualizar classroom | `id` (path), body fields | 200 - Updated classroom |
| DELETE | `/:id` | Eliminar classroom | `id` (path) | 200 - Success message |
| GET | `/:id/students` | Obtener estudiantes del classroom | `id` (path) | 200 - Array de students |
| POST | `/:id/students` | Agregar estudiantes en lote | `id` (path), `student_ids` array | 200 - Added count |
| DELETE | `/:classId/students/:studentId` | Eliminar estudiante del classroom | `classId`, `studentId` (path) | 200 - Success message |

#### 1.2 ASSIGNMENT MANAGEMENT (8 endpoints)
**Ruta Base:** `/api/teacher/assignments`
**Autenticación:** JWT Required + Teacher Role

| Método | Endpoint | Descripción | Parámetros | Respuesta |
|--------|----------|-------------|-----------|----------|
| POST | `/` | Crear nueva asignación | `title`, `description`, `assignment_type`, `exercise_ids`, `due_date`, `total_points` | 201 - Assignment object |
| GET | `/` | Obtener todas las asignaciones | `page`, `limit`, `sortBy`, `order` | 200 - Array de assignments |
| GET | `/:id` | Obtener detalles de asignación | `id` (path) | 200 - Assignment with exercises |
| PUT | `/:id` | Actualizar asignación | `id` (path), body fields | 200 - Updated assignment |
| DELETE | `/:id` | Eliminar asignación | `id` (path) | 200 - Success message |
| POST | `/:id/assign` | Asignar a classrooms/estudiantes | `id` (path), `classroom_ids`, `student_ids` | 200 - Assigned count |
| GET | `/:id/submissions` | Obtener submissions de asignación | `id` (path) | 200 - Array de submissions |
| POST | `/:assignmentId/submissions/:submissionId/grade` | Calificar submission | Ids (path), `score`, `feedback` | 200 - Graded submission |

#### 1.3 GRADING MANAGEMENT (4 endpoints)
**Ruta Base:** `/api/teacher/submissions`
**Autenticación:** JWT Required + Teacher Role

| Método | Endpoint | Descripción | Parámetros | Respuesta |
|--------|----------|-------------|-----------|----------|
| GET | `/pending` | Obtener submissions pendientes | `page`, `limit`, `sortBy`, `order` | 200 - Array con paginación |
| GET | `/:id` | Obtener detalles de submission | `id` (path) | 200 - Submission object |
| POST | `/:id/grade` | Enviar calificación | `id` (path), `score`, `feedback` | 200 - Graded submission |
| POST | `/:id/feedback` | Agregar feedback | `id` (path), `feedback` text | 200 - Updated submission |

#### 1.4 STUDENT PROGRESS TRACKING (4 endpoints)
**Ruta Base:** `/api/teacher/students`
**Autenticación:** JWT Required + Teacher Role

| Método | Endpoint | Descripción | Parámetros | Respuesta |
|--------|----------|-------------|-----------|----------|
| GET | `/:id/progress` | Obtener progreso general del estudiante | `id` (path) | 200 - Progress overview |
| GET | `/:id/analytics` | Obtener analytics detallado | `id` (path) | 200 - Student analytics |
| GET | `/:id/notes` | Obtener notas del profesor sobre estudiante | `id` (path) | 200 - Array de notes |
| POST | `/:id/note` | Agregar nota del profesor | `id` (path), `note`, `is_private` | 201 - Created note |

#### 1.5 ANALYTICS & REPORTING (5 endpoints)
**Ruta Base:** `/api/teacher/analytics`
**Autenticación:** JWT Required + Teacher Role

| Método | Endpoint | Descripción | Parámetros | Respuesta |
|--------|----------|-------------|-----------|----------|
| GET | `/classroom/:id` | Analytics del classroom | `id` (path) | 200 - Classroom analytics |
| GET | `/student/:id` | Performance del estudiante | `id` (path) | 200 - Student performance |
| GET | `/assignment/:id` | Analytics de asignación | `id` (path) | 200 - Assignment analytics |
| GET | `/engagement` | Métricas de engagement | `startDate`, `endDate` (query) | 200 - Engagement metrics |
| GET | `/reports` | Generar reportes | `report_type`, `resource_id`, `format`, `start_date`, `end_date` | 200 - Report (JSON/CSV) |

#### 1.6 NOTIFICATIONS (7 endpoints)
**Ruta Base:** `/api/notifications`
**Autenticación:** JWT Required (todos los usuarios)

| Método | Endpoint | Descripción | Parámetros | Respuesta |
|--------|----------|-------------|-----------|----------|
| GET | `/` | Obtener notificaciones | `page`, `limit`, `type`, `read`, `sort` | 200 - Notifications array |
| GET | `/unread-count` | Contar no leídas | - | 200 - Count object |
| POST | `/read-all` | Marcar todas como leídas | - | 200 - Success message |
| DELETE | `/clear-all` | Limpiar todas las notificaciones | - | 200 - Success message |
| POST | `/send` | Enviar notificación (Admin only) | `user_id`, `title`, `message` | 201 - Notification(s) |
| PATCH | `/:id/read` | Marcar como leída | `id` (path) | 200 - Notification |
| DELETE | `/:id` | Eliminar notificación | `id` (path) | 200 - Success message |

---

### 2. ESTRUCTURA DEL BACKEND

#### 2.1 Arquitectura de Capas
```
Backend Structure:
├── src/
│   ├── modules/
│   │   ├── teacher/          [Teacher Module]
│   │   │   ├── controllers/  [HTTP Handlers]
│   │   │   ├── services/     [Business Logic]
│   │   │   ├── repositories/ [Data Access]
│   │   │   ├── routes/       [Endpoint Definitions]
│   │   │   ├── middleware/   [Authorization]
│   │   │   ├── validations/  [Input Validation]
│   │   │   ├── types/        [TypeScript Interfaces]
│   │   │   └── migrations/   [Database Schema]
│   │   ├── notifications/    [Notifications Module]
│   │   ├── gamification/     [Gamification]
│   │   ├── auth/             [Authentication]
│   │   └── ...
│   ├── middleware/           [Global Middleware]
│   ├── database/             [DB Connection & Pool]
│   ├── config/               [Configuration]
│   └── server.ts             [Entry Point]
```

#### 2.2 Capas de Procesamiento

**Controllers** (HTTP Handlers)
- Manejan requests/responses HTTP
- Validan entrada de usuario
- Llaman a servicios
- Formatean respuestas

**Services** (Business Logic)
- Lógica de negocio
- Orquestación de operaciones
- Validaciones de negocio
- Integración con otros servicios

**Repositories** (Data Access)
- Queries directo a BD
- Abstracción del acceso a datos
- Manejo de transacciones
- Manipulación de raw data

**Routes** (Endpoint Definitions)
- Definición de rutas Express
- Aplicación de middleware
- Validación de schemas
- Mapeo a controllers

#### 2.3 Stack Tecnológico

```
Backend Stack:
- Runtime: Node.js
- Framework: Express.js 4.18
- Language: TypeScript 5.3
- Database: PostgreSQL 8.11
- ORM/Query: pg (raw SQL)
- Authentication: JWT + bcrypt
- Validation: Joi 17.11
- Logging: Winston 3.11
- Real-time: Socket.IO 4.8
- Scheduling: node-cron 4.2
```

---

### 3. MODELOS DE DATOS (Base de Datos)

#### 3.1 Tabla: classrooms
```sql
Campos principales:
- id (UUID): Primary Key
- teacher_id (UUID): FK a auth.users
- name (VARCHAR): Nombre del classroom
- description (TEXT): Descripción
- school_id (UUID): Escuela (opcional)
- grade_level (VARCHAR): Nivel de grado
- subject (VARCHAR): Materia
- is_active (BOOLEAN): Estado
- created_at, updated_at (TIMESTAMP)

Índices:
- idx_classrooms_teacher_id
- idx_classrooms_is_active
```

#### 3.2 Tabla: classroom_students
```sql
Campos principales:
- id (UUID): Primary Key
- classroom_id (UUID): FK a classrooms
- student_id (UUID): FK a auth.users
- joined_at (TIMESTAMP): Fecha de unión

Unique: (classroom_id, student_id)
```

#### 3.3 Tabla: assignments
```sql
Campos principales:
- id (UUID): Primary Key
- teacher_id (UUID): FK a auth.users
- title (VARCHAR): Título
- description (TEXT): Descripción
- assignment_type (VARCHAR): practice|quiz|exam|homework
- due_date (TIMESTAMP): Fecha vencimiento
- total_points (INTEGER): Puntos totales
- is_published (BOOLEAN): Publicada
- created_at, updated_at (TIMESTAMP)

Índices:
- idx_assignments_teacher_id
- idx_assignments_is_published
- idx_assignments_due_date
```

#### 3.4 Tabla: assignment_submissions
```sql
Campos principales:
- id (UUID): Primary Key
- assignment_id (UUID): FK a assignments
- student_id (UUID): FK a auth.users
- submitted_at (TIMESTAMP): Fecha de entrega
- status (VARCHAR): not_started|in_progress|submitted|graded
- score (NUMERIC): Puntuación
- feedback (TEXT): Retroalimentación
- graded_at (TIMESTAMP): Fecha de calificación
- graded_by (UUID): Teacher que calificó
- created_at, updated_at (TIMESTAMP)

Unique: (assignment_id, student_id)
```

#### 3.5 Tabla: teacher_notes
```sql
Campos principales:
- id (UUID): Primary Key
- teacher_id (UUID): FK a auth.users
- student_id (UUID): FK a auth.users
- note (TEXT): Contenido de la nota
- is_private (BOOLEAN): Privada
- created_at (TIMESTAMP): Creación

Índices:
- idx_teacher_notes_teacher_id
- idx_teacher_notes_student_id
- idx_teacher_notes_teacher_student
```

#### 3.6 Tabla: notifications
```sql
Campos principales:
- id (UUID): Primary Key
- user_id (UUID): FK a auth.users
- type (VARCHAR): Tipo de notificación
- title (VARCHAR): Título
- message (TEXT): Mensaje
- data (JSONB): Datos adicionales
- read (BOOLEAN): Leída
- created_at, updated_at (TIMESTAMP)

Índices:
- idx_notifications_user_id
- idx_notifications_read
- idx_notifications_user_id_read
- idx_notifications_data (GIN)
```

---

### 4. TIPOS DE DATOS (TypeScript)

#### 4.1 Classroom Types
```typescript
interface Classroom {
  id: string;
  teacher_id: string;
  name: string;
  description?: string;
  school_id?: string;
  grade_level?: string;
  subject?: string;
  is_active: boolean;
  created_at: Date;
  updated_at: Date;
}

interface CreateClassroomDto {
  name: string;
  description?: string;
  school_id?: string;
  grade_level?: string;
  subject?: string;
}
```

#### 4.2 Assignment Types
```typescript
interface Assignment {
  id: string;
  teacher_id: string;
  title: string;
  description?: string;
  assignment_type: 'practice' | 'quiz' | 'exam' | 'homework';
  due_date?: Date;
  total_points: number;
  is_published: boolean;
  created_at: Date;
  updated_at: Date;
}

interface CreateAssignmentDto {
  title: string;
  description?: string;
  assignment_type: 'practice' | 'quiz' | 'exam' | 'homework';
  exercise_ids: string[];
  due_date?: string;
  total_points?: number;
}
```

#### 4.3 Analytics Types
```typescript
interface ClassroomAnalytics {
  classroom_id: string;
  classroom_name: string;
  total_students: number;
  active_students: number;
  average_score: number;
  total_assignments: number;
  completion_rate: number;
  students: StudentPerformance[];
}

interface StudentPerformance {
  student_id: string;
  first_name: string;
  last_name: string;
  email: string;
  total_assignments: number;
  completed_assignments: number;
  average_score: number;
  ml_coins: number;
  rank: string;
  last_activity?: Date;
}

interface StudentAnalytics {
  student_id: string;
  student_name: string;
  overall_stats: {
    total_exercises: number;
    completed_exercises: number;
    average_score: number;
    total_coins: number;
    current_rank: string;
    streak_days: number;
  };
  module_performance: ModulePerformance[];
  recent_activity: RecentActivity[];
}
```

---

### 5. MIDDLEWARE Y SEGURIDAD

#### 5.1 Middleware de Autenticación
- **authenticateJWT**: Valida JWT token
- **requireTeacherRole**: Verifica rol admin_teacher o super_admin
- **verifyClassroomOwnership**: Valida propiedad del classroom
- **verifyAssignmentOwnership**: Valida propiedad de asignación
- **verifyStudentAccess**: Valida que el estudiante esté en classroom del profesor

#### 5.2 Validación de Entrada (Joi Schemas)
- createClassroomSchema
- updateClassroomSchema
- addStudentsSchema
- createAssignmentSchema
- updateAssignmentSchema
- assignToSchema
- gradeSubmissionSchema

#### 5.3 Autorización y Control de Acceso
- Role-based: admin_teacher, super_admin
- Resource ownership validation
- Row Level Security (RLS) en base de datos
- Tenant isolation

---

### 6. ENDPOINTS QUE FALTAN POR IMPLEMENTAR

#### 6.1 MONITORING & ALERTING ENDPOINTS
**Prioridad: ALTA** - No existen endpoints de monitoreo

Endpoints recomendados:
```
GET    /api/teacher/analytics/alerts
       - Obtener alertas automáticas generadas
       - Query: period, severity, type

GET    /api/teacher/analytics/alerts/:id
       - Obtener detalles de una alerta

POST   /api/teacher/analytics/alerts/configure
       - Configurar reglas de alertas
       - Body: trigger_type, threshold, action

GET    /api/teacher/monitoring/students-at-risk
       - Identificar estudiantes con bajo desempeño
       - Query: classroom_id, threshold

GET    /api/teacher/monitoring/engagement-trends
       - Tendencias de engagement
       - Query: period (daily|weekly|monthly)

POST   /api/teacher/alerts/acknowledge/:id
       - Marcar alerta como reconocida

DELETE /api/teacher/alerts/:id
       - Dismissar alerta
```

#### 6.2 ADVANCED PROGRESS TRACKING
**Prioridad: MEDIA**

Endpoints faltantes:
```
GET    /api/teacher/analytics/student/:id/comparison
       - Comparar estudiante con promedio de clase
       - Query: metric, classroom_id

GET    /api/teacher/analytics/student/:id/predictions
       - Predicciones de desempeño futuro
       - Query: model_type

GET    /api/teacher/analytics/student/:id/learning-path
       - Path de aprendizaje recomendado
       - Query: adaptive, difficulty

GET    /api/teacher/analytics/classroom/:id/at-risk-students
       - Estudiantes en riesgo de abandono
       - Query: risk_threshold, period
```

#### 6.3 BULK OPERATIONS
**Prioridad: MEDIA**

Endpoints faltantes:
```
POST   /api/teacher/assignments/bulk-create
       - Crear múltiples asignaciones
       - Body: assignments array

POST   /api/teacher/assignments/:id/bulk-grade
       - Calificar múltiples submissions
       - Body: grades array

PUT    /api/teacher/classrooms/:id/bulk-update-students
       - Actualizar estado de múltiples estudiantes
       - Body: updates array

DELETE /api/teacher/assignments/bulk-delete
       - Eliminar múltiples asignaciones
       - Body: assignment_ids array
```

#### 6.4 EXPORT & REPORTING ENDPOINTS
**Prioridad: MEDIA**

Endpoints recomendados:
```
GET    /api/teacher/analytics/export
       - Exportar analytics completo
       - Query: format (csv|excel|pdf), period

GET    /api/teacher/classroom/:id/export-roster
       - Exportar lista de estudiantes
       - Query: format, include_grades

POST   /api/teacher/reports/scheduled
       - Crear reportes programados
       - Body: schedule, recipients, format

GET    /api/teacher/reports/scheduled
       - Listar reportes programados
       - Query: filter, sort

DELETE /api/teacher/reports/scheduled/:id
       - Eliminar reporte programado
```

#### 6.5 ASSIGNMENT TEMPLATES & DUPLICATES
**Prioridad: BAJA**

Endpoints faltantes:
```
POST   /api/teacher/assignments/:id/duplicate
       - Duplicar asignación existente
       - Query: for_classroom_id, adjust_dates

GET    /api/teacher/assignment-templates
       - Obtener plantillas de asignaciones
       - Query: category, tag

POST   /api/teacher/assignment-templates
       - Crear plantilla de asignación
       - Body: template data

POST   /api/teacher/assignments/from-template/:templateId
       - Crear asignación desde plantilla
       - Body: customizations
```

#### 6.6 MISSING: REAL-TIME MONITORING
**Prioridad: ALTA** - WebSocket events needed

WebSocket Events:
```
teacher:submission-received
- Cuando estudiante envía submission
- Payload: {assignment_id, student_id, submitted_at}

teacher:student-activity
- Actividad en tiempo real del estudiante
- Payload: {student_id, activity_type, details}

teacher:alert-triggered
- Alerta generada
- Payload: {alert_id, type, severity, data}

teacher:engagement-low
- Baja engagement detectada
- Payload: {student_id, classroom_id, metric}
```

---

### 7. CONVENCIONES DE API DEL PROYECTO

#### 7.1 Estructura de Respuestas

**Success Response (200/201):**
```json
{
  "success": true,
  "data": {...},
  "meta": {
    "page": 1,
    "limit": 20,
    "total": 100,
    "totalPages": 5
  }
}
```

**Error Response (4xx/5xx):**
```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human readable error",
    "details": {...}
  }
}
```

#### 7.2 Patrones de Paginación
```
GET /api/resource?page=1&limit=20&sortBy=created_at&order=desc

Response Meta:
{
  "meta": {
    "page": 1,
    "limit": 20,
    "total": 150,
    "totalPages": 8
  }
}
```

#### 7.3 Patrones de Validación
- Usa schemas Joi
- Middleware: validate(schema, location)
- Validación en tres niveles: Schema -> Service -> Repository

#### 7.4 Patrones de Errores
```typescript
enum ErrorCode {
  VALIDATION_ERROR = 'VALIDATION_ERROR',
  UNAUTHORIZED = 'UNAUTHORIZED',
  FORBIDDEN = 'FORBIDDEN',
  NOT_FOUND = 'NOT_FOUND',
  INTERNAL_ERROR = 'INTERNAL_ERROR',
  CONFLICT = 'CONFLICT'
}
```

#### 7.5 Autenticación
- JWT en header: Authorization: Bearer {token}
- Roles: admin_teacher, super_admin, student
- Headers adicionales: x-tenant-id (para multi-tenancy)

#### 7.6 Timestamps
- Siempre TIMESTAMP WITH TIME ZONE
- Formato ISO 8601 en respuestas JSON
- Timezone: Mexico (via gamilit.now_mexico())

---

### 8. SERVICIOS Y HELPERS

#### 8.1 TeacherNotificationService
Ubicación: `/src/modules/teacher/notifications.helper.ts`

Métodos disponibles:
- `notifyNewAssignment(studentIds, assignmentData)`
- `notifyAssignmentGraded(studentId, gradeData)`
- `notifyFeedbackAdded(studentId, feedbackData)`
- `notifyDueDateApproaching(studentIds, assignmentTitle, dueDate, hoursRemaining)`
- `getClassroomStudentIds(classroomId)`
- `getAssignmentStudentIds(assignmentId)`

#### 8.2 Analytics Service
Ubicación: `/src/modules/teacher/analytics.service.ts`

Métodos:
- `getClassroomAnalytics(classroomId)`
- `getStudentAnalytics(studentId)`
- `getAssignmentAnalytics(assignmentId)`
- `getEngagementMetrics(teacherId, startDate, endDate)`
- `generateReport(reportData)`

#### 8.3 Grading Service
Ubicación: `/src/modules/teacher/grading.service.ts`

Métodos:
- `getSubmissionDetails(submissionId, teacherId)`
- `gradeSubmission(submissionId, gradeData, teacherId)`
- `addFeedback(submissionId, feedback, teacherId)`
- `getPendingSubmissions(teacherId, pagination)`

---

### 9. VISTAS DE BASE DE DATOS

#### 9.1 classroom_overview
```sql
SELECT c.*, 
       COUNT(cs.student_id) as student_count,
       COUNT(DISTINCT ac.assignment_id) as assignment_count
```

#### 9.2 assignment_submission_stats
```sql
SELECT a.id, a.title, a.teacher_id,
       COUNT(asub.id) as total_submissions,
       COUNT(asub.id) FILTER (WHERE asub.status = 'submitted') as submitted_count,
       COUNT(asub.id) FILTER (WHERE asub.status = 'graded') as graded_count,
       AVG(asub.score) as average_score
```

---

### 10. INTEGRACIONES EXISTENTES

#### 10.1 Con Módulo de Notificaciones
- Notificaciones push en tiempo real
- WebSocket integration
- Batch notifications para assignments

#### 10.2 Con Módulo de Gamification
- Tracking de XP y ML Coins en assignments
- Achievements automáticos
- Rank progression

#### 10.3 Con Módulo de Educacional
- Ejercicios vinculados a assignments
- Progress tracking
- Module completion

---

### 11. RECOMENDACIONES DE IMPLEMENTACIÓN

#### 11.1 Prioridad 1: Alertas y Monitoreo
```
- GET /api/teacher/analytics/alerts
- GET /api/teacher/monitoring/students-at-risk
- WebSocket: teacher:alert-triggered
- Reglas: Low engagement, Low scores, No activity
```

#### 11.2 Prioridad 2: Reportes Avanzados
```
- GET /api/teacher/analytics/export
- POST /api/teacher/reports/scheduled
- Formatos: CSV, Excel, PDF
```

#### 11.3 Prioridad 3: Operaciones en Lote
```
- POST /api/teacher/assignments/bulk-create
- POST /api/teacher/assignments/:id/bulk-grade
- PUT /api/teacher/classrooms/:id/bulk-update-students
```

#### 11.4 Prioridad 4: Predicciones
```
- GET /api/teacher/analytics/student/:id/predictions
- Machine Learning integration
- Risk scoring algorithms
```

---

### 12. ESTADÍSTICAS DEL BACKEND

**Total de Endpoints Implementados:** 28
- Classroom Management: 8
- Assignment Management: 8
- Grading: 4
- Student Progress: 4
- Analytics: 5
- Notifications: 7 (compartido con otros módulos)

**Total de Tablas de BD:** 9
- Teacher Module: 6 (classrooms, classroom_students, assignments, assignment_exercises, assignment_classrooms, assignment_students, assignment_submissions, teacher_notes)
- Shared: Notifications (1), Auth tables (2)

**Cobertura de Funcionalidades:**
- ✅ Gestión de classrooms: 100%
- ✅ Gestión de assignments: 100%
- ✅ Calificación: 100%
- ✅ Progreso de estudiantes: 100%
- ✅ Analytics básico: 100%
- ❌ Alertas automáticas: 0%
- ❌ Monitoreo en tiempo real: 20% (solo vía WebSocket)
- ❌ Predicciones: 0%
- ⚠️ Reportes: Básico (solo JSON/CSV)

