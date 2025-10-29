# HU-EP009-01: Gestión de Classrooms

## Información General

| Campo | Valor |
|-------|-------|
| **ID** | HU-EP009-01 |
| **Épica** | EP009 - Teacher Portal |
| **Título** | Gestión de Classrooms |
| **Prioridad** | Alta (P1) |
| **Story Points** | 16 SP |
| **Estado** | NOT STARTED |
| **Asignado a** | TBD |
| **Sprint** | Sprint 1 |
| **Duración Estimada** | 5 días |

---

## Historia de Usuario

**Como** profesor autenticado en la plataforma GLIT
**Quiero** crear y administrar mis classrooms (aulas virtuales)
**Para** organizar a mis estudiantes por clase, grado y materia de forma eficiente

---

## Valor de Negocio

**Impacto:** CRÍTICO
**Justificación:** Sin la capacidad de crear y gestionar classrooms, los profesores no pueden organizar a sus estudiantes ni asignar tareas. Es la funcionalidad base del Teacher Portal.

**ROI Estimado:** Alto
- Tiempo de setup de clase: De 30 min (manual) a 5 min (automatizado)
- Reducción de errores en asignación de estudiantes: 95%
- Satisfacción de profesores: +40%

---

## Endpoints API Implementados

### 1. POST /api/teacher/classrooms
**Descripción:** Crear nuevo classroom
**Método:** POST
**Auth:** JWT Required (role: teacher)
**Rate Limit:** 100 req/15min

**Request Body:**
```typescript
{
  name: string;              // Required, 1-255 chars
  description?: string;      // Optional, max 1000 chars
  school_id?: string;        // Optional, UUID
  grade_level?: string;      // Optional, max 50 chars
  subject?: string;          // Optional, max 100 chars
}
```

**Response (201 Created):**
```typescript
{
  success: true,
  data: {
    id: string,
    teacher_id: string,
    name: string,
    description: string | null,
    school_id: string | null,
    grade_level: string | null,
    subject: string | null,
    is_active: boolean,
    created_at: string,
    updated_at: string
  }
}
```

### 2. GET /api/teacher/classrooms
**Descripción:** Listar classrooms del profesor
**Query Params:**
- `page`: number (default: 1)
- `limit`: number (10, 25, 50, 100)
- `is_active`: boolean
- `subject`: string
- `grade_level`: string

### 3. GET /api/teacher/classrooms/:id
**Descripción:** Detalles del classroom con estadísticas

### 4. PUT /api/teacher/classrooms/:id
**Descripción:** Actualizar información del classroom

### 5. DELETE /api/teacher/classrooms/:id
**Descripción:** Soft delete (is_active = false)

### 6. GET /api/teacher/classrooms/:id/students
**Descripción:** Listar estudiantes del classroom con paginación

### 7. POST /api/teacher/classrooms/:id/students
**Descripción:** Agregar estudiantes (individual o batch)

**Request Body:**
```typescript
{
  student_ids: string[];  // Array de UUIDs
}
```

### 8. DELETE /api/teacher/classrooms/:id/students/:studentId
**Descripción:** Remover estudiante del classroom

---

## Criterios de Aceptación

### Funcionales

#### AC-01: Creación de Classroom
- [ ] **DADO** que soy un profesor autenticado
- [ ] **CUANDO** envío POST /api/teacher/classrooms con nombre válido
- [ ] **ENTONCES** se crea el classroom con teacher_id = mi user_id
- [ ] **Y** recibo respuesta 201 Created con los datos del classroom
- [ ] **Y** el classroom aparece en mi lista de classrooms

#### AC-02: Validación de Datos
- [ ] **DADO** que intento crear un classroom
- [ ] **CUANDO** envío nombre vacío o >255 caracteres
- [ ] **ENTONCES** recibo error 400 Bad Request
- [ ] **Y** el mensaje indica "Classroom name is required" o "Name too long"

#### AC-03: Paginación de Lista
- [ ] **DADO** que tengo 50 classrooms creados
- [ ] **CUANDO** solicito GET /api/teacher/classrooms?page=2&limit=25
- [ ] **ENTONCES** recibo 25 classrooms (items 26-50)
- [ ] **Y** recibo metadata con total, page, totalPages

#### AC-04: Filtrado por Materia
- [ ] **DADO** que tengo classrooms de Math, Science, History
- [ ] **CUANDO** solicito GET /api/teacher/classrooms?subject=Math
- [ ] **ENTONCES** recibo solo classrooms con subject="Math"

#### AC-05: Detalles con Estadísticas
- [ ] **DADO** que solicito GET /api/teacher/classrooms/:id
- [ ] **ENTONCES** recibo datos del classroom
- [ ] **Y** recibo estadísticas: total_students, active_assignments, avg_grade

#### AC-06: Actualización de Classroom
- [ ] **DADO** que soy el owner del classroom
- [ ] **CUANDO** envío PUT /api/teacher/classrooms/:id con nuevos datos
- [ ] **ENTONCES** el classroom se actualiza
- [ ] **Y** updated_at se actualiza a NOW()

#### AC-07: Soft Delete
- [ ] **DADO** que soy el owner del classroom
- [ ] **CUANDO** envío DELETE /api/teacher/classrooms/:id
- [ ] **ENTONCES** is_active = false
- [ ] **Y** el classroom no aparece en listados por defecto
- [ ] **Y** los estudiantes NO se eliminan (preservar datos)

#### AC-08: Agregar Estudiantes
- [ ] **DADO** que soy el owner del classroom
- [ ] **CUANDO** envío POST /api/teacher/classrooms/:id/students con student_ids
- [ ] **ENTONCES** se crean registros en classroom_students
- [ ] **Y** enrolled_at = NOW()
- [ ] **Y** recibo confirmación con lista de estudiantes agregados

#### AC-09: Batch Add Estudiantes
- [ ] **DADO** que envío array de 30 student_ids
- [ ] **CUANDO** algunos IDs son inválidos o duplicados
- [ ] **ENTONCES** se agregan solo los válidos
- [ ] **Y** recibo lista de successful y failed operations

#### AC-10: Remover Estudiante
- [ ] **DADO** que soy el owner del classroom
- [ ] **CUANDO** envío DELETE /api/teacher/classrooms/:id/students/:studentId
- [ ] **ENTONCES** se elimina el registro de classroom_students
- [ ] **Y** el progreso del estudiante se preserva (no eliminar submissions)

### No Funcionales

#### AC-11: Performance
- [ ] Response time p95 < 200ms para todos los endpoints
- [ ] Paginación eficiente con LIMIT/OFFSET en SQL
- [ ] Indexes en: teacher_id, is_active, subject, grade_level

#### AC-12: Security
- [ ] Solo el teacher owner puede modificar su classroom
- [ ] Middleware verifyClassroomOwnership implementado
- [ ] Rate limiting: 100 req/15min por IP
- [ ] Input sanitization para prevenir XSS

#### AC-13: Validación
- [ ] Joi/Zod schemas implementados para todos los requests
- [ ] UUIDs validados con regex o validator library
- [ ] Nombres sanitizados (trim, max length)

---

## Definición de Hecho (DoD)

### Backend
- [ ] 8 endpoints implementados y funcionando
- [ ] Controllers con manejo de errores completo
- [ ] Services con business logic separada
- [ ] Repository pattern para acceso a BD
- [ ] Middleware verifyClassroomOwnership implementado
- [ ] Validación Joi/Zod en todos los endpoints
- [ ] Rate limiting configurado
- [ ] Tests unitarios >80% coverage
- [ ] Tests de integración para 8 endpoints
- [ ] Tests E2E para flujo completo
- [ ] Logs estructurados (Winston)
- [ ] Error handling estandarizado

### Frontend
- [ ] Componente ClassroomList con paginación
- [ ] Componente ClassroomCard (card view)
- [ ] Formulario CreateClassroomForm con validación
- [ ] Formulario EditClassroomForm
- [ ] Modal de confirmación para delete
- [ ] Componente ClassroomDetails
- [ ] Componente StudentList (dentro de classroom)
- [ ] Formulario AddStudentsForm (con multi-select)
- [ ] Zustand store para classrooms
- [ ] React Hook Form + Zod validation
- [ ] Loading states y skeletons
- [ ] Error states y retry logic
- [ ] Toast notifications (success/error)
- [ ] Tests componentes (Vitest + RTL) >70%
- [ ] Responsive design (mobile, tablet, desktop)

### Database
- [ ] Tabla classrooms con indexes
- [ ] Tabla classroom_students con composite PK
- [ ] Foreign keys configuradas
- [ ] Triggers para updated_at automático
- [ ] RLS policies (si aplica PostgreSQL RLS)
- [ ] Migration scripts versionados
- [ ] Rollback scripts preparados

### Documentación
- [ ] API documentation actualizada (Swagger/OpenAPI)
- [ ] README con ejemplos de uso
- [ ] Diagramas de flujo (crear classroom)
- [ ] Schema de base de datos documentado
- [ ] Postman collection actualizada

### Code Quality
- [ ] Code review aprobado (2 reviewers)
- [ ] ESLint sin warnings
- [ ] TypeScript strict mode sin errores
- [ ] Prettier aplicado
- [ ] Commits siguiendo conventional commits
- [ ] No hay console.logs en producción
- [ ] No hay TODOs pendientes críticos

---

## Tareas Técnicas

### Backend (8 SP)

#### 1. Setup & Infrastructure (1 SP)
- [ ] Crear estructura de carpetas (controllers, services, repositories, middleware)
- [ ] Configurar rate limiting
- [ ] Configurar Joi/Zod schemas

#### 2. Database (1 SP)
- [ ] Verificar schema classrooms y classroom_students
- [ ] Crear indexes: `idx_classrooms_teacher_id`, `idx_classrooms_is_active`, `idx_classrooms_subject`
- [ ] Crear migration scripts
- [ ] Seed data para testing

#### 3. Middleware (1 SP)
- [ ] Implementar `verifyClassroomOwnership` middleware
- [ ] Tests unitarios del middleware

#### 4. Classroom CRUD (3 SP)
- [ ] POST /api/teacher/classrooms (controller + service + repo)
- [ ] GET /api/teacher/classrooms (con paginación y filtros)
- [ ] GET /api/teacher/classrooms/:id (con stats)
- [ ] PUT /api/teacher/classrooms/:id
- [ ] DELETE /api/teacher/classrooms/:id (soft delete)
- [ ] Tests unitarios CRUD

#### 5. Student Management (2 SP)
- [ ] GET /api/teacher/classrooms/:id/students
- [ ] POST /api/teacher/classrooms/:id/students (batch add)
- [ ] DELETE /api/teacher/classrooms/:id/students/:studentId
- [ ] Tests unitarios student management

### Frontend (6 SP)

#### 1. Setup & Store (1 SP)
- [ ] Zustand store: classroomStore
- [ ] API client functions (axios/fetch)
- [ ] Types/interfaces TypeScript

#### 2. Classroom List (2 SP)
- [ ] Componente ClassroomList
- [ ] Componente ClassroomCard
- [ ] Paginación component
- [ ] Filtros (subject, grade_level, is_active)
- [ ] Loading skeletons

#### 3. Create/Edit Forms (2 SP)
- [ ] Formulario CreateClassroomForm
- [ ] Formulario EditClassroomForm
- [ ] Validación Zod schemas
- [ ] React Hook Form integration

#### 4. Classroom Details (1 SP)
- [ ] Componente ClassroomDetails
- [ ] StudentList dentro de details
- [ ] AddStudentsForm (multi-select)
- [ ] Remove student functionality

### Testing (2 SP)

#### 1. Backend Tests (1 SP)
- [ ] Unit tests: Controllers (10 tests)
- [ ] Unit tests: Services (8 tests)
- [ ] Unit tests: Middleware (3 tests)
- [ ] Integration tests: API endpoints (8 tests)

#### 2. Frontend Tests (0.5 SP)
- [ ] Component tests: ClassroomList, ClassroomCard
- [ ] Component tests: Forms
- [ ] Store tests: classroomStore

#### 3. E2E Tests (0.5 SP)
- [ ] Flujo completo: Login → Create classroom → Add students → View details

---

## Dependencias

### Bloqueantes
- **EP001 (Auth System):** REQUIRED - Necesita JWT auth y role='teacher'
- **Database Schema:** REQUIRED - Tablas classrooms y classroom_students deben existir
- **EP002 (Student Module):** REQUIRED - Necesita tabla de usuarios con role='student'

### Opcionales
- Ninguna

---

## Riesgos y Mitigación

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Tablas DB no existen | Baja | Alto | Verificar schema en Sprint Planning, crear migrations si es necesario |
| Performance con 1000+ classrooms | Media | Medio | Implementar paginación desde día 1, crear indexes |
| UX confusa para batch add students | Media | Bajo | Prototipo de UI en Figma antes de implementar |
| Conflicto con EP002 (Student module) | Baja | Alto | Coordinar con equipo EP002, usar IDs dummy si es necesario |

---

## Testing

### Unit Tests (Backend)

```typescript
// classrooms.service.spec.ts
describe('ClassroomService', () => {
  describe('createClassroom', () => {
    it('should create classroom with valid data', async () => {
      const result = await classroomService.create({
        teacher_id: 'uuid-123',
        name: 'Math 101',
      });
      expect(result).toHaveProperty('id');
      expect(result.name).toBe('Math 101');
    });

    it('should throw error if name is empty', async () => {
      await expect(
        classroomService.create({ teacher_id: 'uuid', name: '' })
      ).rejects.toThrow('Classroom name is required');
    });
  });

  describe('getClassrooms', () => {
    it('should return paginated classrooms', async () => {
      const result = await classroomService.getAll({
        teacher_id: 'uuid-123',
        page: 1,
        limit: 10,
      });
      expect(result.data).toHaveLength(10);
      expect(result.meta.total).toBeGreaterThan(0);
    });
  });
});
```

### Integration Tests (Backend)

```typescript
// classrooms.api.spec.ts
describe('POST /api/teacher/classrooms', () => {
  it('should create classroom when authenticated', async () => {
    const response = await request(app)
      .post('/api/teacher/classrooms')
      .set('Authorization', `Bearer ${teacherToken}`)
      .send({ name: 'Science 101' });

    expect(response.status).toBe(201);
    expect(response.body.success).toBe(true);
    expect(response.body.data.name).toBe('Science 101');
  });

  it('should return 401 when not authenticated', async () => {
    const response = await request(app)
      .post('/api/teacher/classrooms')
      .send({ name: 'Science 101' });

    expect(response.status).toBe(401);
  });
});
```

### E2E Tests (Playwright)

```typescript
// classroom-management.e2e.spec.ts
test('Teacher can create and manage classroom', async ({ page }) => {
  // Login as teacher
  await page.goto('/login');
  await page.fill('[name=email]', 'teacher@test.com');
  await page.fill('[name=password]', 'password123');
  await page.click('button[type=submit]');

  // Navigate to classrooms
  await page.click('a[href="/classrooms"]');

  // Create new classroom
  await page.click('button:has-text("Create Classroom")');
  await page.fill('[name=name]', 'Math 101');
  await page.fill('[name=description]', 'Advanced math');
  await page.selectOption('[name=grade_level]', '6');
  await page.click('button:has-text("Save")');

  // Verify classroom created
  await expect(page.locator('text=Math 101')).toBeVisible();

  // Add students
  await page.click('a:has-text("Math 101")');
  await page.click('button:has-text("Add Students")');
  await page.selectOption('[name=students]', ['student-1', 'student-2']);
  await page.click('button:has-text("Add")');

  // Verify students added
  await expect(page.locator('text=2 students')).toBeVisible();
});
```

---

## Wireframes y Diseño

### Vista Lista de Classrooms
```
┌─────────────────────────────────────────────────────┐
│ My Classrooms                    [+ Create Classroom]│
├─────────────────────────────────────────────────────┤
│ Filters: [Subject ▼] [Grade ▼] [Status ▼] [Search] │
├─────────────────────────────────────────────────────┤
│ ┌─────────────────────────────────────────────────┐ │
│ │ Math 101                          📚 Mathematics│ │
│ │ Grade 6 • 24 students • 5 active assignments    │ │
│ │ Created: Oct 15, 2025                    [Edit] │ │
│ └─────────────────────────────────────────────────┘ │
│ ┌─────────────────────────────────────────────────┐ │
│ │ Science 201                             🔬 Science│ │
│ │ Grade 7 • 28 students • 3 active assignments    │ │
│ │ Created: Oct 10, 2025                    [Edit] │ │
│ └─────────────────────────────────────────────────┘ │
├─────────────────────────────────────────────────────┤
│                    [1] 2 3 ... 10 Next              │
└─────────────────────────────────────────────────────┘
```

### Formulario Crear Classroom
```
┌─────────────────────────────────────────┐
│ Create New Classroom               [X]  │
├─────────────────────────────────────────┤
│ Classroom Name *                        │
│ [_________________________________]     │
│                                         │
│ Description                             │
│ [_________________________________]     │
│ [_________________________________]     │
│                                         │
│ Grade Level          Subject            │
│ [Select ▼]           [Select ▼]         │
│                                         │
│         [Cancel]  [Create Classroom]    │
└─────────────────────────────────────────┘
```

---

## Métricas de Éxito

### KPIs Técnicos
- ✓ 8 endpoints funcionando con 100% uptime
- ✓ Test coverage >80% (backend), >70% (frontend)
- ✓ Response time p95 <200ms
- ✓ Zero critical bugs en QA

### KPIs de Negocio
- ✓ 100% de profesores pueden crear classrooms exitosamente
- ✓ Tiempo promedio de creación <2 minutos
- ✓ <5% error rate en agregar estudiantes
- ✓ >85% satisfaction score en user testing

---

## Notas de Implementación

### Best Practices

1. **Security:**
   - Siempre verificar `classroom.teacher_id === req.user.id` antes de modificar
   - No exponer IDs internos en mensajes de error
   - Sanitizar inputs con DOMPurify (frontend) y validator (backend)

2. **Performance:**
   - Usar SELECT COUNT(*) OVER() para pagination sin query adicional
   - Lazy load student list (no cargar en listado principal)
   - Debounce search input (300ms)

3. **UX:**
   - Auto-save drafts cada 30 segundos
   - Confirmación antes de delete classroom
   - Mostrar número de students/assignments antes de permitir delete

4. **Database:**
```sql
-- Indexes recomendados
CREATE INDEX idx_classrooms_teacher_id ON classrooms(teacher_id);
CREATE INDEX idx_classrooms_is_active ON classrooms(is_active);
CREATE INDEX idx_classrooms_subject ON classrooms(subject);
CREATE INDEX idx_classroom_students_classroom ON classroom_students(classroom_id);
CREATE INDEX idx_classroom_students_student ON classroom_students(student_id);
```

---

## Referencias

- **API Spec:** `/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md` (líneas 597-746)
- **Database Schema:** `/docs/03-desarrollo/base-de-datos/schemas/content_management/`
- **Épica EP009:** `/docs/04-planificacion/epicas/EP009-teacher-portal/README.md`

---

**Última actualización:** 2025-10-28
**Versión:** 1.0
**Estado:** READY FOR DEVELOPMENT
