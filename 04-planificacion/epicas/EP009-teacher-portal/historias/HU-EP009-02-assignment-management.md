# HU-EP009-02: Gestión de Assignments

## Información General

| Campo | Valor |
|-------|-------|
| **ID** | HU-EP009-02 |
| **Épica** | EP009 - Teacher Portal |
| **Título** | Gestión de Assignments (Tareas) |
| **Prioridad** | Alta (P1) |
| **Story Points** | 20 SP |
| **Estado** | NOT STARTED |
| **Asignado a** | TBD |
| **Sprint** | Sprint 2 |
| **Duración Estimada** | 6 días |

---

## Historia de Usuario

**Como** profesor autenticado en la plataforma GLIT
**Quiero** crear y administrar assignments (tareas, exámenes, proyectos)
**Para** asignar trabajos a mis estudiantes, evaluar su aprendizaje y dar seguimiento a su progreso académico

---

## Valor de Negocio

**Impacto:** CRÍTICO
**Justificación:** Los assignments son el core del proceso educativo. Sin esta funcionalidad, los profesores no pueden asignar tareas ni evaluar a los estudiantes.

**ROI Estimado:** Muy Alto
- Tiempo de creación de assignment: De 20 min (manual) a 3 min (plataforma)
- Distribución automática a múltiples classrooms: -90% tiempo
- Tracking automático de submissions: -100% tiempo manual
- Satisfacción de profesores: +50%

---

## Endpoints API Implementados

### 1. POST /api/teacher/assignments
**Descripción:** Crear nuevo assignment
**Método:** POST
**Auth:** JWT Required (role: teacher)
**Rate Limit:** 100 req/15min

**Request Body:**
```typescript
{
  title: string;              // Required, 1-255 chars
  description?: string;       // Optional, rich text HTML
  type: 'quiz' | 'homework' | 'project' | 'exam' | 'discussion';
  max_points: number;         // Required, > 0
  deadline?: string;          // Optional, ISO 8601 datetime
  instructions?: string;      // Optional, rich text HTML
  resources?: {               // Optional, attached resources
    url?: string;
    file_id?: string;
  }[];
}
```

**Response (201 Created):**
```typescript
{
  success: true,
  data: {
    id: string,
    teacher_id: string,
    title: string,
    description: string | null,
    type: string,
    max_points: number,
    deadline: string | null,
    instructions: string | null,
    resources: object[] | null,
    is_active: boolean,
    created_at: string,
    updated_at: string
  }
}
```

### 2. GET /api/teacher/assignments
**Descripción:** Listar assignments del profesor con filtros
**Query Params:**
- `page`: number (default: 1)
- `limit`: number (10, 25, 50, 100)
- `status`: 'active' | 'draft' | 'archived'
- `type`: 'quiz' | 'homework' | 'project' | 'exam' | 'discussion'
- `classroom_id`: string (UUID)
- `search`: string (buscar en title/description)

**Response (200 OK):**
```typescript
{
  success: true,
  data: Assignment[],
  meta: {
    total: number,
    page: number,
    limit: number,
    totalPages: number
  }
}
```

### 3. GET /api/teacher/assignments/:id
**Descripción:** Detalles del assignment con estadísticas

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    ...Assignment,
    stats: {
      total_assigned: number,
      submissions_count: number,
      graded_count: number,
      pending_count: number,
      avg_score: number,
      completion_rate: number
    }
  }
}
```

### 4. PUT /api/teacher/assignments/:id
**Descripción:** Actualizar assignment (solo si no tiene submissions)

### 5. DELETE /api/teacher/assignments/:id
**Descripción:** Soft delete (is_active = false)

### 6. POST /api/teacher/assignments/:id/assign
**Descripción:** Asignar assignment a uno o múltiples classrooms

**Request Body:**
```typescript
{
  classroom_ids: string[];  // Array de UUIDs
  due_date?: string;        // Override deadline por classroom
}
```

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    assignment_id: string,
    assigned_to: {
      classroom_id: string,
      students_count: number,
      assigned_at: string
    }[]
  }
}
```

### 7. GET /api/teacher/assignments/:id/submissions
**Descripción:** Ver todas las submissions del assignment

**Query Params:**
- `status`: 'pending' | 'submitted' | 'graded' | 'late'
- `classroom_id`: string
- `page`, `limit`

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    id: string,
    assignment_id: string,
    student_id: string,
    student_name: string,
    classroom_id: string,
    status: string,
    submitted_at: string | null,
    graded_at: string | null,
    points_earned: number | null,
    late: boolean
  }[],
  meta: PaginationMeta
}
```

### 8. POST /api/teacher/assignments/:id/grade
**Descripción:** Calificar una submission (también en HU-EP009-03)

**Request Body:**
```typescript
{
  submission_id: string,
  points_earned: number,  // 0 <= points <= max_points
  feedback?: string
}
```

---

## Criterios de Aceptación

### Funcionales

#### AC-01: Creación de Assignment
- [ ] **DADO** que soy un profesor autenticado
- [ ] **CUANDO** envío POST /api/teacher/assignments con título y tipo válidos
- [ ] **ENTONCES** se crea el assignment con teacher_id = mi user_id
- [ ] **Y** recibo respuesta 201 Created con los datos del assignment
- [ ] **Y** el assignment aparece en mi lista con status='draft'

#### AC-02: Tipos de Assignment Soportados
- [ ] **DADO** que creo un assignment
- [ ] **CUANDO** selecciono type='quiz'
- [ ] **ENTONCES** el assignment se crea con tipo quiz
- [ ] **Y** se aplican reglas específicas para quizzes (ej: auto-grading)
- [ ] **Y** los tipos soportados son: quiz, homework, project, exam, discussion

#### AC-03: Validación de Puntos
- [ ] **DADO** que intento crear un assignment
- [ ] **CUANDO** envío max_points <= 0 o max_points > 1000
- [ ] **ENTONCES** recibo error 400 Bad Request
- [ ] **Y** el mensaje indica "Points must be between 1 and 1000"

#### AC-04: Deadline Validation
- [ ] **DADO** que creo un assignment con deadline
- [ ] **CUANDO** envío deadline en el pasado
- [ ] **ENTONCES** recibo warning (no error) indicando "Deadline is in the past"
- [ ] **Y** el assignment se crea igual (permitir casos especiales)

#### AC-05: Rich Text en Description
- [ ] **DADO** que creo un assignment con description
- [ ] **CUANDO** envío HTML con formato (bold, lists, links)
- [ ] **ENTONCES** el HTML se sanitiza (XSS prevention)
- [ ] **Y** se almacena correctamente en la BD
- [ ] **Y** se renderiza correctamente en el frontend

#### AC-06: Listado con Filtros
- [ ] **DADO** que tengo 100 assignments de diferentes tipos
- [ ] **CUANDO** solicito GET /api/teacher/assignments?type=quiz&status=active
- [ ] **ENTONCES** recibo solo assignments de tipo quiz activos
- [ ] **Y** la paginación funciona correctamente

#### AC-07: Search Functionality
- [ ] **DADO** que tengo assignments con títulos diversos
- [ ] **CUANDO** solicito GET /api/teacher/assignments?search=Math%20Chapter
- [ ] **ENTONCES** recibo assignments que contienen "Math Chapter" en título o description
- [ ] **Y** la búsqueda es case-insensitive

#### AC-08: Detalles con Estadísticas
- [ ] **DADO** que solicito GET /api/teacher/assignments/:id
- [ ] **ENTONCES** recibo datos del assignment
- [ ] **Y** recibo estadísticas: total_assigned, submissions_count, graded_count, avg_score, completion_rate

#### AC-09: Actualización Condicional
- [ ] **DADO** que un assignment NO tiene submissions
- [ ] **CUANDO** envío PUT /api/teacher/assignments/:id
- [ ] **ENTONCES** el assignment se actualiza correctamente
- [ ] **DADO** que un assignment TIENE submissions
- [ ] **CUANDO** intento actualizarlo
- [ ] **ENTONCES** recibo error 422 "Cannot update assignment with existing submissions"

#### AC-10: Asignación a Classrooms
- [ ] **DADO** que tengo un assignment creado
- [ ] **CUANDO** envío POST /api/teacher/assignments/:id/assign con 3 classroom_ids
- [ ] **ENTONCES** se crean registros en assignment_classrooms para los 3 classrooms
- [ ] **Y** se calculan automáticamente los estudiantes asignados
- [ ] **Y** recibo confirmación con students_count por classroom

#### AC-11: Asignación Batch
- [ ] **DADO** que asigno a 5 classrooms simultáneamente
- [ ] **CUANDO** uno de los classroom_ids es inválido
- [ ] **ENTONCES** se asignan los válidos
- [ ] **Y** recibo lista de successful y failed assignments

#### AC-12: Ver Submissions
- [ ] **DADO** que un assignment tiene 30 submissions
- [ ] **CUANDO** solicito GET /api/teacher/assignments/:id/submissions?status=pending
- [ ] **ENTONCES** recibo solo submissions con status='pending'
- [ ] **Y** cada submission incluye student_name y classroom_id
- [ ] **Y** la paginación funciona

#### AC-13: Marcar Late Submissions
- [ ] **DADO** que un assignment tiene deadline = "2025-10-20T23:59:59Z"
- [ ] **CUANDO** un estudiante envía submission el "2025-10-21T10:00:00Z"
- [ ] **ENTONCES** la submission se marca con late=true
- [ ] **Y** el profesor puede ver indicador visual de "late"

#### AC-14: Soft Delete Validation
- [ ] **DADO** que un assignment tiene submissions
- [ ] **CUANDO** envío DELETE /api/teacher/assignments/:id
- [ ] **ENTONCES** is_active = false
- [ ] **Y** las submissions se preservan (no eliminar)
- [ ] **Y** el assignment no aparece en listados por defecto

### No Funcionales

#### AC-15: Performance
- [ ] Response time p95 < 200ms para CRUD operations
- [ ] Response time p95 < 500ms para GET submissions (puede ser query complejo)
- [ ] Listado con 1000+ assignments renderiza en <2s

#### AC-16: Security
- [ ] Solo el teacher owner puede modificar su assignment
- [ ] Middleware verifyAssignmentOwnership implementado
- [ ] HTML sanitization en description/instructions (prevenir XSS)
- [ ] Rate limiting: 100 req/15min por IP

#### AC-17: Validación
- [ ] Joi/Zod schemas implementados
- [ ] Enum validation para type (solo valores permitidos)
- [ ] Date validation para deadline (ISO 8601 format)
- [ ] Max length: title (255), description (10,000)

---

## Definición de Hecho (DoD)

### Backend
- [ ] 8 endpoints implementados y funcionando
- [ ] Controllers con error handling robusto
- [ ] Services con business logic (validación de update condicional)
- [ ] Repository pattern
- [ ] Middleware verifyAssignmentOwnership
- [ ] HTML sanitization (DOMPurify o similar)
- [ ] Validación Joi/Zod
- [ ] Rate limiting configurado
- [ ] Tests unitarios >80% coverage
- [ ] Tests de integración (8 endpoints)
- [ ] Tests E2E para flujo completo
- [ ] Logs estructurados (Winston)
- [ ] Error codes estandarizados

### Frontend
- [ ] Componente AssignmentList con filtros y search
- [ ] Componente AssignmentCard
- [ ] Formulario CreateAssignmentForm con Rich Text Editor
- [ ] Formulario EditAssignmentForm (con validación condicional)
- [ ] Modal de confirmación para delete
- [ ] Componente AssignmentDetails con stats
- [ ] Componente AssignToClassrooms (multi-select)
- [ ] Componente SubmissionsList (con filtros)
- [ ] Zustand store para assignments
- [ ] React Hook Form + Zod validation
- [ ] Rich Text Editor (TipTap, Quill, o Draft.js)
- [ ] File upload para resources (si aplica)
- [ ] Loading states y skeletons
- [ ] Error states y retry logic
- [ ] Toast notifications
- [ ] Tests componentes (Vitest + RTL) >70%
- [ ] Responsive design

### Database
- [ ] Tabla assignments con indexes
- [ ] Tabla assignment_classrooms con composite PK
- [ ] Foreign keys configuradas
- [ ] Triggers para updated_at
- [ ] Computed column para late (o calcular en query)
- [ ] Migration scripts versionados
- [ ] Rollback scripts

### Documentación
- [ ] API documentation actualizada (Swagger)
- [ ] README con ejemplos de uso
- [ ] Diagrama de flujo (crear → asignar → ver submissions)
- [ ] Schema de BD documentado
- [ ] Postman collection actualizada

### Code Quality
- [ ] Code review aprobado (2 reviewers)
- [ ] ESLint sin warnings
- [ ] TypeScript strict mode
- [ ] Prettier aplicado
- [ ] Conventional commits
- [ ] No console.logs en producción
- [ ] No TODOs críticos pendientes

---

## Tareas Técnicas

### Backend (12 SP)

#### 1. Setup & Infrastructure (1 SP)
- [ ] Estructura de carpetas
- [ ] Configurar HTML sanitizer (DOMPurify backend)
- [ ] Configurar Joi/Zod schemas para assignments

#### 2. Database (1 SP)
- [ ] Verificar schema assignments y assignment_classrooms
- [ ] Crear indexes: `idx_assignments_teacher_id`, `idx_assignments_type`, `idx_assignments_is_active`
- [ ] Crear computed column/function para late detection
- [ ] Migration scripts

#### 3. Middleware (1 SP)
- [ ] Implementar `verifyAssignmentOwnership` middleware
- [ ] Tests unitarios middleware

#### 4. Assignment CRUD (5 SP)
- [ ] POST /api/teacher/assignments (con HTML sanitization)
- [ ] GET /api/teacher/assignments (con filtros: type, status, classroom_id, search)
- [ ] GET /api/teacher/assignments/:id (con stats)
- [ ] PUT /api/teacher/assignments/:id (con validación condicional)
- [ ] DELETE /api/teacher/assignments/:id (soft delete)
- [ ] Tests unitarios CRUD

#### 5. Assignment Assignment & Submissions (4 SP)
- [ ] POST /api/teacher/assignments/:id/assign (batch assign a classrooms)
- [ ] GET /api/teacher/assignments/:id/submissions (con filtros)
- [ ] POST /api/teacher/assignments/:id/grade (mover a HU-03 si prefieres)
- [ ] Lógica de late detection
- [ ] Tests unitarios

### Frontend (8 SP)

#### 1. Setup & Store (1 SP)
- [ ] Zustand store: assignmentStore
- [ ] API client functions
- [ ] TypeScript types/interfaces

#### 2. Assignment List (2 SP)
- [ ] Componente AssignmentList
- [ ] Componente AssignmentCard
- [ ] Filtros (type, status, classroom, search)
- [ ] Paginación
- [ ] Loading skeletons

#### 3. Create/Edit Forms (3 SP)
- [ ] Formulario CreateAssignmentForm
- [ ] Formulario EditAssignmentForm
- [ ] Rich Text Editor integration (TipTap recomendado)
- [ ] Validación Zod schemas
- [ ] React Hook Form
- [ ] File upload (resources)

#### 4. Assignment Details & Assign (2 SP)
- [ ] Componente AssignmentDetails con estadísticas
- [ ] Modal AssignToClassrooms (multi-select)
- [ ] Componente SubmissionsList (básico, detalle en HU-03)
- [ ] Deadline countdown/indicator

### Testing (2 SP)

#### 1. Backend Tests (1 SP)
- [ ] Unit tests: Controllers (12 tests)
- [ ] Unit tests: Services (10 tests)
- [ ] Unit tests: Middleware (3 tests)
- [ ] Integration tests: API endpoints (8 tests)

#### 2. Frontend Tests (0.5 SP)
- [ ] Component tests: AssignmentList, AssignmentCard
- [ ] Component tests: CreateAssignmentForm (validación)
- [ ] Store tests: assignmentStore

#### 3. E2E Tests (0.5 SP)
- [ ] Flujo: Login → Create assignment → Assign to classroom → View submissions

---

## Dependencias

### Bloqueantes
- **HU-EP009-01 (Classroom Management):** REQUIRED - Necesita classrooms existentes para asignar
- **EP001 (Auth System):** REQUIRED - JWT auth
- **EP002 (Student Module):** REQUIRED - Necesita estudiantes para submissions

### Opcionales
- **File Upload Service:** Nice to have - Para resources adjuntos

---

## Riesgos y Mitigación

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Rich Text Editor complejo | Alta | Medio | Usar TipTap (simple, TypeScript-first), limitar features |
| Performance al listar 10K+ assignments | Media | Alto | Paginación obligatoria, indexes en BD, considerar ElasticSearch para search |
| XSS via rich text | Alta | Crítico | HTML sanitization estricta (DOMPurify), CSP headers |
| Actualización de assignment con submissions | Media | Medio | Validar en backend, mostrar warning en frontend |
| Late submissions detection incorrecta | Media | Alto | Tests exhaustivos de timezone handling, usar UTC siempre |

---

## Testing

### Unit Tests (Backend)

```typescript
// assignments.service.spec.ts
describe('AssignmentService', () => {
  describe('createAssignment', () => {
    it('should create assignment with valid data', async () => {
      const result = await assignmentService.create({
        teacher_id: 'uuid-123',
        title: 'Math Quiz 1',
        type: 'quiz',
        max_points: 100,
      });
      expect(result).toHaveProperty('id');
      expect(result.type).toBe('quiz');
    });

    it('should sanitize HTML in description', async () => {
      const result = await assignmentService.create({
        teacher_id: 'uuid',
        title: 'Test',
        type: 'homework',
        max_points: 50,
        description: '<script>alert("xss")</script><p>Clean text</p>',
      });
      expect(result.description).not.toContain('<script>');
      expect(result.description).toContain('<p>Clean text</p>');
    });
  });

  describe('updateAssignment', () => {
    it('should allow update when no submissions exist', async () => {
      // Mock: assignment sin submissions
      const result = await assignmentService.update('assignment-id', {
        title: 'Updated Title',
      });
      expect(result.title).toBe('Updated Title');
    });

    it('should reject update when submissions exist', async () => {
      // Mock: assignment con submissions
      await expect(
        assignmentService.update('assignment-with-subs', { title: 'New' })
      ).rejects.toThrow('Cannot update assignment with existing submissions');
    });
  });

  describe('assignToClassrooms', () => {
    it('should assign to multiple classrooms', async () => {
      const result = await assignmentService.assignToClassrooms('assign-id', [
        'class-1',
        'class-2',
      ]);
      expect(result.assigned_to).toHaveLength(2);
    });
  });
});
```

### Integration Tests (Backend)

```typescript
// assignments.api.spec.ts
describe('POST /api/teacher/assignments', () => {
  it('should create assignment with rich text', async () => {
    const response = await request(app)
      .post('/api/teacher/assignments')
      .set('Authorization', `Bearer ${teacherToken}`)
      .send({
        title: 'Chapter 5 Quiz',
        description: '<p>Complete <strong>all questions</strong></p>',
        type: 'quiz',
        max_points: 100,
      });

    expect(response.status).toBe(201);
    expect(response.body.data.description).toContain('<p>');
  });
});

describe('PUT /api/teacher/assignments/:id', () => {
  it('should prevent update when submissions exist', async () => {
    // Setup: crear assignment y submission
    const assignment = await createAssignment();
    await createSubmission(assignment.id);

    const response = await request(app)
      .put(`/api/teacher/assignments/${assignment.id}`)
      .set('Authorization', `Bearer ${teacherToken}`)
      .send({ title: 'New Title' });

    expect(response.status).toBe(422);
    expect(response.body.error.code).toBe('ASSIGNMENT_HAS_SUBMISSIONS');
  });
});
```

### E2E Tests (Playwright)

```typescript
// assignment-management.e2e.spec.ts
test('Teacher can create and assign homework', async ({ page }) => {
  await teacherLogin(page);

  // Create assignment
  await page.click('a[href="/assignments"]');
  await page.click('button:has-text("Create Assignment")');
  await page.fill('[name=title]', 'Chapter 5 Homework');
  await page.selectOption('[name=type]', 'homework');
  await page.fill('[name=max_points]', '50');

  // Rich text editor
  await page.click('.tiptap-editor');
  await page.keyboard.type('Complete exercises 1-10');
  await page.click('button[aria-label="Bold"]');
  await page.keyboard.type('Due Friday');

  await page.click('button:has-text("Save")');
  await expect(page.locator('text=Assignment created')).toBeVisible();

  // Assign to classroom
  await page.click('button:has-text("Assign to Classroom")');
  await page.check('[value="classroom-math-101"]');
  await page.check('[value="classroom-math-102"]');
  await page.click('button:has-text("Assign")');

  await expect(page.locator('text=Assigned to 2 classrooms')).toBeVisible();

  // Verify submissions list
  await page.click('a:has-text("View Submissions")');
  await expect(page.locator('text=50 students assigned')).toBeVisible();
});
```

---

## Wireframes y Diseño

### Vista Lista de Assignments
```
┌──────────────────────────────────────────────────────────┐
│ My Assignments                    [+ Create Assignment]  │
├──────────────────────────────────────────────────────────┤
│ [All Types ▼] [All Status ▼] [All Classrooms ▼] [Search]│
├──────────────────────────────────────────────────────────┤
│ ┌────────────────────────────────────────────────────┐   │
│ │ 📝 Chapter 5 Quiz               Type: Quiz         │   │
│ │ 24/30 submitted • 18 graded • Avg: 85%            │   │
│ │ Due: Oct 30, 2025 23:59        100 points  [Edit] │   │
│ └────────────────────────────────────────────────────┘   │
│ ┌────────────────────────────────────────────────────┐   │
│ │ 📚 Research Project             Type: Project      │   │
│ │ 5/28 submitted • 0 graded • Avg: N/A              │   │
│ │ Due: Nov 15, 2025 23:59        200 points  [Edit] │   │
│ └────────────────────────────────────────────────────┘   │
├──────────────────────────────────────────────────────────┤
│                    [1] 2 3 ... 10 Next                   │
└──────────────────────────────────────────────────────────┘
```

### Formulario Crear Assignment
```
┌──────────────────────────────────────────────────┐
│ Create Assignment                           [X]  │
├──────────────────────────────────────────────────┤
│ Title *                                          │
│ [_________________________________________]      │
│                                                  │
│ Type *           Max Points *                    │
│ [Quiz      ▼]    [100__________]                 │
│                                                  │
│ Deadline                                         │
│ [2025-10-30] [23:59]                             │
│                                                  │
│ Description                                      │
│ ┌────────────────────────────────────────────┐  │
│ │ [B] [I] [U] [List] [Link] [Image]          │  │
│ ├────────────────────────────────────────────┤  │
│ │ Complete all questions in Chapter 5.       │  │
│ │ Show your work for full credit.            │  │
│ │                                            │  │
│ └────────────────────────────────────────────┘  │
│                                                  │
│ Resources (optional)                             │
│ [+ Add File] [+ Add Link]                        │
│                                                  │
│         [Cancel]  [Save Draft]  [Create]         │
└──────────────────────────────────────────────────┘
```

---

## Métricas de Éxito

### KPIs Técnicos
- ✓ 8 endpoints funcionando
- ✓ Test coverage >80% backend, >70% frontend
- ✓ Response time p95 <200ms (CRUD), <500ms (submissions)
- ✓ HTML sanitization 100% efectiva (zero XSS)
- ✓ Zero critical bugs en QA

### KPIs de Negocio
- ✓ 100% profesores pueden crear assignments
- ✓ Tiempo promedio de creación <3 minutos
- ✓ >80% de assignments usan rich text editor
- ✓ <5% error rate en asignación a classrooms
- ✓ >90% satisfaction score

---

## Notas de Implementación

### Rich Text Editor

**Recomendación: TipTap**
```typescript
import { useEditor, EditorContent } from '@tiptap/react';
import StarterKit from '@tiptap/starter-kit';

const Editor = () => {
  const editor = useEditor({
    extensions: [StarterKit],
    content: '<p>Start typing...</p>',
  });

  return <EditorContent editor={editor} />;
};
```

### HTML Sanitization (Backend)

```typescript
import DOMPurify from 'isomorphic-dompurify';

const sanitizeHTML = (html: string): string => {
  return DOMPurify.sanitize(html, {
    ALLOWED_TAGS: ['p', 'br', 'strong', 'em', 'u', 'ol', 'ul', 'li', 'a'],
    ALLOWED_ATTR: ['href', 'target'],
  });
};
```

### Late Detection

```typescript
const isLate = (deadline: Date, submittedAt: Date): boolean => {
  return submittedAt > deadline;
};

// En query SQL
SELECT
  *,
  (submitted_at > deadline) AS late
FROM submissions;
```

---

## Referencias

- **API Spec:** `/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md` (líneas 1891-2110)
- **Épica EP009:** `/docs/04-planificacion/epicas/EP009-teacher-portal/README.md`

---

**Última actualización:** 2025-10-28
**Versión:** 1.0
**Estado:** READY FOR DEVELOPMENT
