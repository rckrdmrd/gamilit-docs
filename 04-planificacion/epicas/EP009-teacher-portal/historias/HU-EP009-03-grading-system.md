# HU-EP009-03: Sistema de Calificación

## Información General

| Campo | Valor |
|-------|-------|
| **ID** | HU-EP009-03 |
| **Épica** | EP009 - Teacher Portal |
| **Título** | Sistema de Calificación y Feedback |
| **Prioridad** | Alta (P1) |
| **Story Points** | 16 SP |
| **Estado** | NOT STARTED |
| **Asignado a** | TBD |
| **Sprint** | Sprint 3 |
| **Duración Estimada** | 5 días |

---

## Historia de Usuario

**Como** profesor autenticado en la plataforma GLIT
**Quiero** calificar submissions de mis estudiantes y proporcionar feedback detallado
**Para** evaluar su desempeño académico, guiar su aprendizaje y mantener un registro de calificaciones

---

## Valor de Negocio

**Impacto:** CRÍTICO
**Justificación:** La calificación es el cierre del ciclo educativo (asignar → enviar → calificar). Sin esta funcionalidad, los profesores no pueden evaluar a sus estudiantes.

**ROI Estimado:** Muy Alto
- Tiempo de calificación por submission: De 10 min (manual + Excel) a 3 min (plataforma)
- Feedback estandarizado y organizado: +80% calidad
- Tracking automático de progreso: -100% tiempo manual
- Notificaciones automáticas: +95% engagement estudiantil
- Satisfacción de profesores: +60%

---

## Endpoints API Implementados

### 1. GET /api/teacher/grading/pending
**Descripción:** Listar submissions pendientes de calificación (grading queue)
**Método:** GET
**Auth:** JWT Required (role: teacher)
**Rate Limit:** 100 req/15min

**Query Params:**
```typescript
{
  page?: number;              // default: 1
  limit?: number;             // 10, 25, 50, 100
  classroom_id?: string;      // Filter por classroom
  assignment_id?: string;     // Filter por assignment
  student_id?: string;        // Filter por student
  sort?: 'oldest' | 'newest' | 'priority';  // default: oldest
}
```

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    id: string,                    // submission_id
    assignment_id: string,
    assignment_title: string,
    student_id: string,
    student_name: string,
    student_email: string,
    classroom_id: string,
    classroom_name: string,
    content: string,               // Student's submission
    submitted_at: string,
    deadline: string,
    late: boolean,
    days_waiting: number           // Days since submission
  }[],
  meta: {
    total: number,
    pending_count: number,
    page: number,
    totalPages: number
  }
}
```

### 2. GET /api/teacher/grading/:submissionId
**Descripción:** Ver detalles completos de una submission para calificar
**Método:** GET
**Auth:** JWT Required (role: teacher)

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    id: string,
    assignment: {
      id: string,
      title: string,
      description: string,
      type: string,
      max_points: number,
      instructions: string
    },
    student: {
      id: string,
      name: string,
      email: string,
      avatar_url: string | null
    },
    classroom: {
      id: string,
      name: string
    },
    content: string,               // Student's work
    attachments: {
      id: string,
      filename: string,
      url: string,
      size: number
    }[],
    submitted_at: string,
    deadline: string,
    late: boolean,
    status: 'pending' | 'graded' | 'pending_review' | 'needs_revision',
    points_earned: number | null,
    feedback: string | null,
    graded_at: string | null,
    graded_by: string | null,
    previous_submissions: {       // History
      id: string,
      submitted_at: string,
      points_earned: number | null
    }[]
  }
}
```

### 3. POST /api/teacher/grading/:submissionId/grade
**Descripción:** Calificar una submission con puntos y feedback
**Método:** POST
**Auth:** JWT Required (role: teacher)

**Request Body:**
```typescript
{
  points_earned: number;         // Required, 0 <= points <= assignment.max_points
  feedback?: string;             // Optional, rich text HTML, max 2000 chars
  status?: 'graded' | 'pending_review' | 'needs_revision';  // default: graded
  notify_student?: boolean;      // default: true
}
```

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    submission_id: string,
    points_earned: number,
    feedback: string | null,
    status: string,
    graded_at: string,
    graded_by: string,
    notification_sent: boolean
  }
}
```

**Error Responses:**
- **400 Bad Request:** Invalid points (< 0 or > max_points)
- **403 Forbidden:** Teacher no tiene acceso a esta submission
- **404 Not Found:** Submission no existe
- **422 Unprocessable:** Submission ya fue calificada (solo permitir re-grading si configurado)

### 4. POST /api/teacher/grading/:submissionId/feedback
**Descripción:** Agregar o actualizar feedback sin cambiar calificación
**Método:** POST
**Auth:** JWT Required (role: teacher)

**Request Body:**
```typescript
{
  feedback: string;              // Required, rich text HTML, max 2000 chars
  notify_student?: boolean;      // default: false
}
```

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    submission_id: string,
    feedback: string,
    updated_at: string,
    notification_sent: boolean
  }
}
```

---

## Criterios de Aceptación

### Funcionales

#### AC-01: Listar Pending Submissions
- [ ] **DADO** que soy un profesor con 50 submissions pendientes
- [ ] **CUANDO** solicito GET /api/teacher/grading/pending
- [ ] **ENTONCES** recibo lista de submissions con status='pending'
- [ ] **Y** cada item incluye: assignment_title, student_name, submitted_at, days_waiting
- [ ] **Y** la lista está ordenada por oldest first (más antiguos primero)

#### AC-02: Filtrar por Classroom
- [ ] **DADO** que tengo submissions de 3 classrooms diferentes
- [ ] **CUANDO** solicito GET /api/teacher/grading/pending?classroom_id=math-101
- [ ] **ENTONCES** recibo solo submissions del classroom Math 101
- [ ] **Y** el total count refleja solo ese classroom

#### AC-03: Priorizar Late Submissions
- [ ] **DADO** que tengo submissions late y on-time
- [ ] **CUANDO** solicito GET /api/teacher/grading/pending?sort=priority
- [ ] **ENTONCES** las late submissions aparecen primero
- [ ] **Y** hay un indicador visual de "LATE" en cada submission

#### AC-04: Ver Detalles de Submission
- [ ] **DADO** que selecciono una submission para calificar
- [ ] **CUANDO** solicito GET /api/teacher/grading/:submissionId
- [ ] **ENTONCES** recibo detalles completos: assignment, student, content, attachments
- [ ] **Y** veo el historial de previous_submissions si existen

#### AC-05: Calificar con Puntos Válidos
- [ ] **DADO** que un assignment tiene max_points=100
- [ ] **CUANDO** envío POST /grade con points_earned=85
- [ ] **ENTONCES** la submission se califica con 85 puntos
- [ ] **Y** status cambia a 'graded'
- [ ] **Y** graded_at = NOW()
- [ ] **Y** graded_by = teacher_id

#### AC-06: Validar Rango de Puntos
- [ ] **DADO** que intento calificar con points_earned=110 (max_points=100)
- [ ] **ENTONCES** recibo error 400 Bad Request
- [ ] **Y** el mensaje indica "Points cannot exceed max points (100)"
- [ ] **DADO** que intento calificar con points_earned=-10
- [ ] **ENTONCES** recibo error 400 "Points cannot be negative"

#### AC-07: Agregar Feedback con Rich Text
- [ ] **DADO** que califico una submission
- [ ] **CUANDO** envío feedback con HTML: "<p>Good work! <strong>Improve</strong> calculations.</p>"
- [ ] **ENTONCES** el feedback se sanitiza (XSS prevention)
- [ ] **Y** se almacena correctamente
- [ ] **Y** se renderiza correctamente en frontend

#### AC-08: Re-grading (Update Grade)
- [ ] **DADO** que una submission ya está graded
- [ ] **CUANDO** envío POST /grade con nuevos puntos
- [ ] **ENTONCES** se actualiza la calificación
- [ ] **Y** se crea un audit log del cambio (old_points → new_points)
- [ ] **Y** se notifica al estudiante del cambio

#### AC-09: Status: Needs Revision
- [ ] **DADO** que califico con status='needs_revision'
- [ ] **CUANDO** envío POST /grade
- [ ] **ENTONCES** la submission status = 'needs_revision'
- [ ] **Y** el estudiante puede re-enviar (permitir re-submission)
- [ ] **Y** se notifica al estudiante con el feedback

#### AC-10: Notificación Automática
- [ ] **DADO** que califico con notify_student=true
- [ ] **CUANDO** envío POST /grade
- [ ] **ENTONCES** se envía notificación al estudiante (email + in-app)
- [ ] **Y** la notificación incluye: assignment, puntos, feedback
- [ ] **Y** recibo confirmación notification_sent=true

#### AC-11: Feedback sin Calificación
- [ ] **DADO** que quiero agregar feedback sin calificar aún
- [ ] **CUANDO** envío POST /feedback con texto
- [ ] **ENTONCES** se agrega/actualiza el feedback
- [ ] **Y** la calificación (points_earned) permanece null
- [ ] **Y** status permanece 'pending'

#### AC-12: Access Control
- [ ] **DADO** que soy profesor de Math 101
- [ ] **CUANDO** intento calificar submission de Science 201 (otro profesor)
- [ ] **ENTONCES** recibo error 403 Forbidden
- [ ] **Y** el mensaje indica "You don't have access to this submission"

#### AC-13: Bulk Grading (Opcional)
- [ ] **DADO** que tengo 20 submissions con la misma calificación
- [ ] **CUANDO** envío POST /grading/bulk con submission_ids y points
- [ ] **ENTONCES** se califican todas las submissions en batch
- [ ] **Y** recibo lista de successful y failed operations

### No Funcionales

#### AC-14: Performance
- [ ] Response time p95 < 200ms para GET grading queue
- [ ] Response time p95 < 300ms para POST /grade (incluye notificación)
- [ ] Notificaciones enviadas async (job queue, no bloquear response)

#### AC-15: Security
- [ ] Verificar que teacher tiene acceso a la submission (via classroom)
- [ ] HTML sanitization en feedback
- [ ] Audit log de cambios de calificación (quién, cuándo, old/new values)
- [ ] Rate limiting: 100 req/15min

#### AC-16: Validación
- [ ] Joi/Zod schemas para puntos y feedback
- [ ] Max length feedback: 2000 caracteres
- [ ] Validar que submission.assignment pertenece al teacher

---

## Definición de Hecho (DoD)

### Backend
- [ ] 4 endpoints implementados
- [ ] Controllers con error handling
- [ ] Services con validación de access control
- [ ] Repository pattern
- [ ] HTML sanitization en feedback
- [ ] Sistema de notificaciones (email + in-app)
- [ ] Job queue para notificaciones async (Bull/BullMQ)
- [ ] Audit logging para re-grading
- [ ] Validación Joi/Zod
- [ ] Tests unitarios >80% coverage
- [ ] Tests de integración (4 endpoints)
- [ ] Tests E2E para flujo completo
- [ ] Logs estructurados

### Frontend
- [ ] Componente GradingQueue (lista de pending)
- [ ] Componente GradingInterface (formulario de calificación)
- [ ] Componente SubmissionViewer (ver contenido del estudiante)
- [ ] Rich Text Editor para feedback (TipTap)
- [ ] Validación de puntos (0 <= points <= max_points)
- [ ] Loading states durante POST /grade
- [ ] Success/error notifications
- [ ] Modal de confirmación para re-grading
- [ ] Zustand store para grading
- [ ] React Hook Form + Zod
- [ ] Tests componentes (Vitest + RTL) >70%
- [ ] Responsive design

### Database
- [ ] Tabla submissions con indexes
- [ ] Tabla grading_audit_log (para cambios)
- [ ] Tabla notifications
- [ ] Foreign keys configuradas
- [ ] Triggers para updated_at
- [ ] Migration scripts

### Documentación
- [ ] API documentation actualizada
- [ ] README con ejemplos de uso
- [ ] Diagrama de flujo (pending → grade → notify)
- [ ] Postman collection

### Code Quality
- [ ] Code review aprobado (2 reviewers)
- [ ] ESLint sin warnings
- [ ] TypeScript strict mode
- [ ] Prettier aplicado
- [ ] Conventional commits

---

## Tareas Técnicas

### Backend (10 SP)

#### 1. Setup & Infrastructure (1 SP)
- [ ] Configurar job queue (Bull/BullMQ) para notificaciones
- [ ] HTML sanitizer setup
- [ ] Joi/Zod schemas

#### 2. Database (1 SP)
- [ ] Verificar tabla submissions
- [ ] Crear tabla grading_audit_log
- [ ] Crear indexes: `idx_submissions_status`, `idx_submissions_graded_at`
- [ ] Migration scripts

#### 3. Grading Endpoints (5 SP)
- [ ] GET /api/teacher/grading/pending (con filtros y sort)
- [ ] GET /api/teacher/grading/:submissionId (con detalles completos)
- [ ] POST /api/teacher/grading/:submissionId/grade (con validación y audit)
- [ ] POST /api/teacher/grading/:submissionId/feedback
- [ ] Middleware verifySubmissionAccess
- [ ] Tests unitarios

#### 4. Notification System (2 SP)
- [ ] Service: NotificationService (email + in-app)
- [ ] Job worker: SendGradeNotificationJob
- [ ] Email template: grade_notification.html
- [ ] In-app notification creation
- [ ] Tests unitarios notificaciones

#### 5. Audit Logging (1 SP)
- [ ] Service: AuditLogService
- [ ] Crear log en re-grading (old_points → new_points)
- [ ] Tests unitarios audit

### Frontend (6 SP)

#### 1. Setup & Store (1 SP)
- [ ] Zustand store: gradingStore
- [ ] API client functions
- [ ] TypeScript types

#### 2. Grading Queue (2 SP)
- [ ] Componente GradingQueue (tabla con paginación)
- [ ] Filtros (classroom, assignment, student, sort)
- [ ] Indicador de late submissions
- [ ] Click en item → abrir GradingInterface

#### 3. Grading Interface (3 SP)
- [ ] Componente GradingInterface
- [ ] SubmissionViewer (mostrar contenido del estudiante)
- [ ] Formulario de calificación (puntos + feedback)
- [ ] Rich Text Editor para feedback (TipTap)
- [ ] Validación Zod (puntos en rango)
- [ ] Modal de confirmación para re-grading
- [ ] Notificación success/error

### Testing (2 SP)

#### 1. Backend Tests (1 SP)
- [ ] Unit tests: Controllers (8 tests)
- [ ] Unit tests: Services (10 tests)
- [ ] Unit tests: NotificationService (5 tests)
- [ ] Integration tests: API endpoints (4 tests)

#### 2. Frontend Tests (0.5 SP)
- [ ] Component tests: GradingQueue
- [ ] Component tests: GradingInterface (validación)
- [ ] Store tests: gradingStore

#### 3. E2E Tests (0.5 SP)
- [ ] Flujo: Login → View pending → Grade submission → Verify notification

---

## Dependencias

### Bloqueantes
- **HU-EP009-02 (Assignment Management):** REQUIRED - Necesita assignments y submissions existentes
- **EP002 (Student Module):** REQUIRED - Necesita submissions de estudiantes
- **Notification Service:** REQUIRED - Email + in-app notifications

### Opcionales
- Job Queue (Bull): Nice to have - Para async notifications, sino enviar sync

---

## Riesgos y Mitigación

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Notificaciones fallan (email down) | Media | Medio | Job queue con retry, fallback a in-app only |
| Performance con 1000+ pending | Media | Alto | Paginación, indexes, considerar cache |
| Re-grading sin audit trail | Baja | Alto | Implementar audit_log desde día 1 |
| XSS en feedback | Alta | Crítico | HTML sanitization estricta |
| Acceso no autorizado | Media | Crítico | Verificar teacher-submission relationship en cada request |

---

## Testing

### Unit Tests (Backend)

```typescript
// grading.service.spec.ts
describe('GradingService', () => {
  describe('gradeSubmission', () => {
    it('should grade submission with valid points', async () => {
      const result = await gradingService.grade('submission-id', {
        teacher_id: 'teacher-123',
        points_earned: 85,
        feedback: '<p>Good work!</p>',
      });
      expect(result.points_earned).toBe(85);
      expect(result.status).toBe('graded');
      expect(result.graded_at).toBeDefined();
    });

    it('should reject points > max_points', async () => {
      await expect(
        gradingService.grade('sub-id', {
          teacher_id: 'teacher-123',
          points_earned: 150, // max_points = 100
        })
      ).rejects.toThrow('Points cannot exceed max points');
    });
  });

  describe('re-grading', () => {
    it('should create audit log on re-grade', async () => {
      // Setup: submission con points=80
      await gradingService.grade('sub-id', {
        teacher_id: 'teacher-123',
        points_earned: 90, // update
      });

      const auditLogs = await auditService.getLogs('sub-id');
      expect(auditLogs).toHaveLength(1);
      expect(auditLogs[0]).toMatchObject({
        old_points: 80,
        new_points: 90,
        changed_by: 'teacher-123',
      });
    });
  });
});

// notification.service.spec.ts
describe('NotificationService', () => {
  it('should send email and in-app notification', async () => {
    await notificationService.sendGradeNotification({
      student_id: 'student-123',
      assignment_title: 'Math Quiz',
      points_earned: 85,
      max_points: 100,
    });

    expect(emailService.send).toHaveBeenCalledWith({
      to: 'student@test.com',
      subject: 'Your Math Quiz has been graded',
      template: 'grade_notification',
    });

    expect(inAppNotificationRepo.create).toHaveBeenCalled();
  });
});
```

### E2E Tests (Playwright)

```typescript
// grading.e2e.spec.ts
test('Teacher can grade submission', async ({ page }) => {
  await teacherLogin(page);

  // Navigate to grading queue
  await page.click('a[href="/grading"]');
  await expect(page.locator('text=Grading Queue')).toBeVisible();

  // Filter by classroom
  await page.selectOption('[name=classroom]', 'math-101');
  await expect(page.locator('.submission-row')).toHaveCount(5);

  // Click on first submission
  await page.click('.submission-row:first-child');

  // View submission details
  await expect(page.locator('text=Student:')).toBeVisible();
  await expect(page.locator('.student-content')).toBeVisible();

  // Grade submission
  await page.fill('[name=points_earned]', '85');
  await page.click('.tiptap-editor');
  await page.keyboard.type('Excellent work! Keep it up.');

  await page.click('button:has-text("Submit Grade")');

  // Verify success
  await expect(page.locator('text=Grade submitted successfully')).toBeVisible();
  await expect(page.locator('text=Notification sent')).toBeVisible();

  // Verify removed from queue
  await page.click('a[href="/grading"]');
  await expect(page.locator('.submission-row')).toHaveCount(4); // one less
});
```

---

## Wireframes

### Grading Queue
```
┌─────────────────────────────────────────────────────────────┐
│ Grading Queue                              24 pending       │
├─────────────────────────────────────────────────────────────┤
│ [Math 101 ▼] [All Assignments ▼] [Sort: Oldest ▼]          │
├─────────────────────────────────────────────────────────────┤
│ Assignment            Student      Submitted      Status    │
│ ───────────────────────────────────────────────────────────│
│ Chapter 5 Quiz        John Doe     2 days ago    🔴 LATE   │
│ Research Project      Jane Smith   1 day ago     ⏳ Pending│
│ Homework 10           Bob Johnson  5 hours ago   ⏳ Pending│
├─────────────────────────────────────────────────────────────┤
│                    [1] 2 3 ... 5 Next                       │
└─────────────────────────────────────────────────────────────┘
```

### Grading Interface
```
┌──────────────────────────────────────────────────────────┐
│ Grade Submission                                    [X]  │
├──────────────────────────────────────────────────────────┤
│ Assignment: Chapter 5 Quiz (100 points)                 │
│ Student: John Doe (john.doe@school.edu)                 │
│ Submitted: Oct 26, 2025 10:30 AM (2 days late)          │
├──────────────────────────────────────────────────────────┤
│ Student's Submission:                                    │
│ ┌────────────────────────────────────────────────────┐  │
│ │ 1. Answer to question 1...                         │  │
│ │ 2. Answer to question 2...                         │  │
│ │ [attachment.pdf] [view]                            │  │
│ └────────────────────────────────────────────────────┘  │
├──────────────────────────────────────────────────────────┤
│ Points Earned *                                          │
│ [85___] / 100                                            │
│                                                          │
│ Feedback                                                 │
│ ┌────────────────────────────────────────────────────┐  │
│ │ [B] [I] [U] [List]                                 │  │
│ ├────────────────────────────────────────────────────┤  │
│ │ Good work overall! Watch calculations on #3.       │  │
│ └────────────────────────────────────────────────────┘  │
│                                                          │
│ Status: [Graded ▼] ☑ Notify student                     │
│                                                          │
│         [Cancel]          [Submit Grade]                 │
└──────────────────────────────────────────────────────────┘
```

---

## Métricas de Éxito

### KPIs Técnicos
- ✓ 4 endpoints funcionando
- ✓ Test coverage >80%
- ✓ Response time p95 <300ms
- ✓ 100% notificaciones enviadas (email + in-app)
- ✓ Zero XSS vulnerabilities

### KPIs de Negocio
- ✓ Tiempo promedio de calificación <5 minutos
- ✓ 100% de calificaciones con notificación enviada
- ✓ <2% error rate en calificación
- ✓ >90% de profesores usan feedback con rich text
- ✓ >85% satisfaction score

---

## Referencias

- **API Spec:** `/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md`
- **Épica EP009:** `/docs/04-planificacion/epicas/EP009-teacher-portal/README.md`

---

**Última actualización:** 2025-10-28
**Versión:** 1.0
**Estado:** READY FOR DEVELOPMENT
