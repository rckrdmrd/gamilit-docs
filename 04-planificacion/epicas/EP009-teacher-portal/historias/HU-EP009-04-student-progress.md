# HU-EP009-04: Seguimiento de Progreso Estudiantil

## Información General

| Campo | Valor |
|-------|-------|
| **ID** | HU-EP009-04 |
| **Épica** | EP009 - Teacher Portal |
| **Título** | Seguimiento de Progreso Estudiantil |
| **Prioridad** | Media (P2) |
| **Story Points** | 12 SP |
| **Estado** | NOT STARTED |
| **Asignado a** | TBD |
| **Sprint** | Sprint 4 |
| **Duración Estimada** | 4 días |

---

## Historia de Usuario

**Como** profesor autenticado en la plataforma GLIT
**Quiero** monitorear el progreso individual de mis estudiantes y agregar notas privadas
**Para** identificar estudiantes que necesiten apoyo adicional, reconocer alto desempeño y mantener registro de observaciones pedagógicas

---

## Valor de Negocio

**Impacto:** MEDIO-ALTO
**Justificación:** El seguimiento individual permite intervención temprana y personalización del aprendizaje, mejorando outcomes educativos.

**ROI Estimado:** Alto
- Identificación temprana de estudiantes en riesgo: +70% intervención efectiva
- Tiempo de revisión manual de progreso: De 30 min/estudiante a 2 min (plataforma)
- Notas pedagógicas organizadas: +90% vs cuadernos físicos
- Satisfacción de profesores: +45%
- Mejora en outcomes estudiantiles: +25%

---

## Endpoints API Implementados

### 1. GET /api/teacher/students/:id/progress
**Descripción:** Ver progreso general del estudiante
**Método:** GET
**Auth:** JWT Required (role: teacher)
**Rate Limit:** 100 req/15min

**Query Params:**
```typescript
{
  start_date?: string;      // ISO 8601, default: inicio del año escolar
  end_date?: string;        // ISO 8601, default: NOW()
  classroom_id?: string;    // Filter por classroom específico
}
```

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    student: {
      id: string,
      name: string,
      email: string,
      avatar_url: string | null
    },
    overall_progress: {
      total_assignments: number,
      completed_assignments: number,
      pending_assignments: number,
      completion_rate: number,        // percentage
      average_grade: number,          // 0-100
      total_points_earned: number,
      total_points_possible: number
    },
    by_classroom: {
      classroom_id: string,
      classroom_name: string,
      assignments_count: number,
      completed_count: number,
      average_grade: number
    }[],
    recent_submissions: {
      id: string,
      assignment_title: string,
      submitted_at: string,
      points_earned: number,
      max_points: number,
      late: boolean
    }[],  // Last 10
    performance_trend: {
      week: string,              // ISO week
      average_grade: number,
      submissions_count: number
    }[]  // Last 12 weeks
  }
}
```

### 2. GET /api/teacher/students/:id/analytics
**Descripción:** Analytics detallado del estudiante
**Método:** GET
**Auth:** JWT Required (role: teacher)

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    student_id: string,
    time_metrics: {
      total_time_on_platform: number,    // minutes
      avg_time_per_assignment: number,   // minutes
      last_login: string
    },
    performance_by_type: {
      type: 'quiz' | 'homework' | 'project' | 'exam' | 'discussion',
      count: number,
      average_grade: number,
      completion_rate: number
    }[],
    performance_by_subject: {
      subject: string,
      count: number,
      average_grade: number
    }[],
    strengths: string[],           // Topics con >85% avg
    areas_for_improvement: string[], // Topics con <70% avg
    engagement_score: number,      // 0-100
    consistency_score: number,     // 0-100 (regularidad de submissions)
    at_risk: boolean,              // Flag si avg < 70% o completion < 50%
    at_risk_reasons: string[]
  }
}
```

### 3. GET /api/teacher/students/:id/notes
**Descripción:** Ver notas privadas del profesor sobre el estudiante
**Método:** GET
**Auth:** JWT Required (role: teacher)

**Query Params:**
```typescript
{
  page?: number;
  limit?: number;
}
```

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    id: string,
    student_id: string,
    teacher_id: string,
    note: string,               // Rich text HTML
    is_private: boolean,        // Always true for this endpoint
    created_at: string,
    updated_at: string
  }[],
  meta: PaginationMeta
}
```

### 4. POST /api/teacher/students/:id/notes
**Descripción:** Crear nota privada sobre el estudiante
**Método:** POST
**Auth:** JWT Required (role: teacher)

**Request Body:**
```typescript
{
  note: string;              // Required, rich text HTML, max 2000 chars
  is_private?: boolean;      // default: true
}
```

**Response (201 Created):**
```typescript
{
  success: true,
  data: {
    id: string,
    student_id: string,
    teacher_id: string,
    note: string,
    is_private: boolean,
    created_at: string
  }
}
```

---

## Criterios de Aceptación

### Funcionales

#### AC-01: Ver Progreso General
- [ ] **DADO** que soy profesor de un estudiante
- [ ] **CUANDO** solicito GET /api/teacher/students/:id/progress
- [ ] **ENTONCES** recibo overall_progress con: total_assignments, completed, pending, completion_rate, average_grade
- [ ] **Y** recibo breakdown by_classroom
- [ ] **Y** recibo recent_submissions (últimas 10)

#### AC-02: Filtrar por Fecha
- [ ] **DADO** que quiero ver progreso de Oct-Nov 2025
- [ ] **CUANDO** solicito GET /progress?start_date=2025-10-01&end_date=2025-11-30
- [ ] **ENTONCES** recibo solo datos del rango especificado
- [ ] **Y** los cálculos (avg_grade, completion_rate) reflejan solo ese periodo

#### AC-03: Performance Trend
- [ ] **DADO** que solicito GET /progress
- [ ] **ENTONCES** recibo performance_trend con datos de últimas 12 semanas
- [ ] **Y** cada week incluye: average_grade, submissions_count
- [ ] **Y** puedo graficar una línea de tendencia en el frontend

#### AC-04: Access Control
- [ ] **DADO** que soy profesor de Math 101
- [ ] **CUANDO** intento ver progreso de estudiante que NO está en mis classrooms
- [ ] **ENTONCES** recibo error 403 Forbidden
- [ ] **Y** el mensaje indica "You don't have access to this student"

#### AC-05: Analytics Detallado
- [ ] **DADO** que solicito GET /api/teacher/students/:id/analytics
- [ ] **ENTONCES** recibo time_metrics (total_time, avg_time, last_login)
- [ ] **Y** recibo performance_by_type (quiz, homework, project, etc.)
- [ ] **Y** recibo performance_by_subject
- [ ] **Y** recibo strengths y areas_for_improvement

#### AC-06: At-Risk Detection
- [ ] **DADO** que un estudiante tiene average_grade < 70%
- [ ] **CUANDO** solicito GET /analytics
- [ ] **ENTONCES** recibo at_risk=true
- [ ] **Y** recibo at_risk_reasons: ["Low average grade (65%)", "Completion rate below 50%"]
- [ ] **Y** puedo usar esto para intervención temprana

#### AC-07: Ver Notas Privadas
- [ ] **DADO** que he creado 15 notas sobre un estudiante
- [ ] **CUANDO** solicito GET /api/teacher/students/:id/notes
- [ ] **ENTONCES** recibo lista de mis notas sobre ese estudiante
- [ ] **Y** solo veo mis propias notas (teacher_id = mi user_id)
- [ ] **Y** las notas están ordenadas por created_at DESC

#### AC-08: Crear Nota Privada
- [ ] **DADO** que quiero registrar una observación
- [ ] **CUANDO** envío POST /notes con texto "Student showed improvement in fractions"
- [ ] **ENTONCES** la nota se crea con is_private=true
- [ ] **Y** solo yo puedo verla (no otros profesores ni el estudiante)

#### AC-09: Rich Text en Notas
- [ ] **DADO** que creo una nota con formato HTML
- [ ] **CUANDO** envío "<p><strong>Strength:</strong> Problem solving</p>"
- [ ] **ENTONCES** el HTML se sanitiza (XSS prevention)
- [ ] **Y** se almacena y renderiza correctamente

#### AC-10: Exportar Progreso
- [ ] **DADO** que quiero exportar datos de progreso
- [ ] **CUANDO** solicito GET /progress?format=csv
- [ ] **ENTONCES** recibo archivo CSV con datos del estudiante
- [ ] **Y** incluye: assignments, submissions, grades, dates

### No Funcionales

#### AC-11: Performance
- [ ] Response time p95 < 300ms para /progress
- [ ] Response time p95 < 500ms para /analytics (puede ser query complejo)
- [ ] Cache de analytics (TTL: 5 minutos) con Redis

#### AC-12: Security
- [ ] Verificar relación teacher-student via classrooms
- [ ] Middleware verifyStudentAccess
- [ ] HTML sanitization en notas
- [ ] Notas privadas solo visibles para el teacher owner

#### AC-13: Validación
- [ ] Joi/Zod schemas
- [ ] Date validation (ISO 8601)
- [ ] Max length nota: 2000 caracteres
- [ ] Student ID debe ser UUID válido

---

## Definición de Hecho (DoD)

### Backend
- [ ] 4 endpoints implementados
- [ ] Controllers con error handling
- [ ] Services con business logic de analytics
- [ ] Middleware verifyStudentAccess
- [ ] HTML sanitization en notas
- [ ] Cache Redis para analytics (TTL: 5 min)
- [ ] Export CSV functionality
- [ ] Validación Joi/Zod
- [ ] Tests unitarios >80% coverage
- [ ] Tests de integración (4 endpoints)
- [ ] Tests E2E

### Frontend
- [ ] Componente StudentProgress (dashboard)
- [ ] Componente ProgressChart (línea de tendencia)
- [ ] Componente PerformanceBreakdown (by type, by subject)
- [ ] Componente AtRiskAlert (si at_risk=true)
- [ ] Componente StudentNotes (lista + create form)
- [ ] Rich Text Editor para notas (TipTap)
- [ ] Export CSV button
- [ ] Zustand store para student progress
- [ ] Tests componentes >70%
- [ ] Responsive design

### Database
- [ ] Tablas existentes: submissions, assignments
- [ ] Tabla teacher_student_notes con indexes
- [ ] Views o materialized views para analytics (opcional)
- [ ] Indexes: `idx_submissions_student_id`, `idx_notes_student_teacher`
- [ ] Migration scripts

### Documentación
- [ ] API documentation
- [ ] README con ejemplos
- [ ] Diagrama de flujo
- [ ] Postman collection

### Code Quality
- [ ] Code review aprobado
- [ ] ESLint sin warnings
- [ ] TypeScript strict mode
- [ ] Prettier aplicado

---

## Tareas Técnicas

### Backend (7 SP)

#### 1. Setup & Infrastructure (1 SP)
- [ ] Configurar Redis cache
- [ ] HTML sanitizer setup
- [ ] Joi/Zod schemas

#### 2. Database (1 SP)
- [ ] Verificar tabla teacher_student_notes
- [ ] Crear indexes para performance
- [ ] Considerar materialized view para analytics (opcional)
- [ ] Migration scripts

#### 3. Progress & Analytics Endpoints (4 SP)
- [ ] GET /api/teacher/students/:id/progress
  - Query submissions del estudiante
  - Calcular overall_progress
  - Calcular by_classroom breakdown
  - Calcular performance_trend (últimas 12 semanas)
- [ ] GET /api/teacher/students/:id/analytics
  - Calcular time_metrics
  - Calcular performance_by_type
  - Calcular performance_by_subject
  - Detectar strengths y areas_for_improvement
  - Calcular at_risk flag
- [ ] Cache implementation (Redis)
- [ ] Middleware verifyStudentAccess
- [ ] Tests unitarios

#### 4. Notes Endpoints (1 SP)
- [ ] GET /api/teacher/students/:id/notes
- [ ] POST /api/teacher/students/:id/notes
- [ ] HTML sanitization
- [ ] Tests unitarios

### Frontend (5 SP)

#### 1. Setup & Store (0.5 SP)
- [ ] Zustand store: studentProgressStore
- [ ] API client functions
- [ ] TypeScript types

#### 2. Progress Dashboard (2.5 SP)
- [ ] Componente StudentProgress (layout principal)
- [ ] ProgressChart (usando Recharts o Chart.js)
- [ ] PerformanceBreakdown (cards con stats)
- [ ] RecentSubmissions (tabla)
- [ ] Date range picker (filtrar por fechas)

#### 3. Analytics View (1 SP)
- [ ] Componente StudentAnalytics
- [ ] AtRiskAlert (si at_risk=true)
- [ ] Charts: performance by type, by subject
- [ ] Export CSV button

#### 4. Notes (1 SP)
- [ ] Componente StudentNotes (lista + form)
- [ ] Rich Text Editor para notas
- [ ] Paginación de notas

### Testing (2 SP)

#### 1. Backend Tests (1 SP)
- [ ] Unit tests: ProgressService (cálculos)
- [ ] Unit tests: AnalyticsService (at-risk detection)
- [ ] Unit tests: NotesService
- [ ] Integration tests: 4 endpoints

#### 2. Frontend Tests (0.5 SP)
- [ ] Component tests: StudentProgress
- [ ] Component tests: ProgressChart
- [ ] Store tests: studentProgressStore

#### 3. E2E Tests (0.5 SP)
- [ ] Flujo: Login → Select student → View progress → Add note

---

## Dependencias

### Bloqueantes
- **HU-EP009-01 (Classroom Management):** REQUIRED - Para verificar relación teacher-student
- **HU-EP009-02 (Assignment Management):** REQUIRED - Para datos de progreso
- **HU-EP009-03 (Grading System):** REQUIRED - Para grades y submissions

### Opcionales
- Redis: Nice to have - Para cache, sino usar in-memory cache

---

## Riesgos y Mitigación

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Performance con 1000+ submissions | Alta | Alto | Cache Redis (TTL 5 min), indexes en BD, considerar materialized views |
| Cálculos de analytics incorrectos | Media | Alto | Tests exhaustivos de edge cases, validar con datos reales |
| Acceso no autorizado a datos estudiantiles | Media | Crítico | Middleware verifyStudentAccess estricto |
| Privacy leak (notas visibles a otros) | Baja | Crítico | Tests de access control, code review |

---

## Testing

### Unit Tests (Backend)

```typescript
// progress.service.spec.ts
describe('ProgressService', () => {
  describe('getStudentProgress', () => {
    it('should calculate overall progress correctly', async () => {
      // Mock: 10 assignments, 7 completed
      const result = await progressService.getProgress('student-id');

      expect(result.overall_progress).toMatchObject({
        total_assignments: 10,
        completed_assignments: 7,
        pending_assignments: 3,
        completion_rate: 70,
      });
    });

    it('should filter by date range', async () => {
      const result = await progressService.getProgress('student-id', {
        start_date: '2025-10-01',
        end_date: '2025-10-31',
      });

      // Verify only Oct data is included
      expect(result.recent_submissions.every(
        s => s.submitted_at >= '2025-10-01' && s.submitted_at <= '2025-10-31'
      )).toBe(true);
    });
  });

  describe('getStudentAnalytics', () => {
    it('should detect at-risk student', async () => {
      // Mock: avg_grade = 65%, completion = 45%
      const result = await analyticsService.getAnalytics('student-id');

      expect(result.at_risk).toBe(true);
      expect(result.at_risk_reasons).toContain('Low average grade (65%)');
      expect(result.at_risk_reasons).toContain('Completion rate below 50%');
    });

    it('should identify strengths and weaknesses', async () => {
      // Mock: Math 90%, Science 85%, History 65%
      const result = await analyticsService.getAnalytics('student-id');

      expect(result.strengths).toContain('Math');
      expect(result.strengths).toContain('Science');
      expect(result.areas_for_improvement).toContain('History');
    });
  });
});
```

### E2E Tests (Playwright)

```typescript
// student-progress.e2e.spec.ts
test('Teacher can view student progress and add note', async ({ page }) => {
  await teacherLogin(page);

  // Navigate to classroom
  await page.click('a[href="/classrooms"]');
  await page.click('a:has-text("Math 101")');

  // Click on student
  await page.click('a:has-text("John Doe")');

  // View progress dashboard
  await expect(page.locator('text=Overall Progress')).toBeVisible();
  await expect(page.locator('text=Completion Rate')).toBeVisible();
  await expect(page.locator('.progress-chart')).toBeVisible();

  // Check at-risk alert
  if (await page.locator('.at-risk-alert').isVisible()) {
    await expect(page.locator('text=At Risk')).toBeVisible();
  }

  // Add private note
  await page.click('button:has-text("Add Note")');
  await page.click('.tiptap-editor');
  await page.keyboard.type('Student needs extra help with fractions');
  await page.click('button:has-text("Save Note")');

  await expect(page.locator('text=Note added successfully')).toBeVisible();
  await expect(page.locator('text=Student needs extra help')).toBeVisible();
});
```

---

## Wireframes

### Student Progress Dashboard
```
┌────────────────────────────────────────────────────────────┐
│ ← Back to Math 101         John Doe's Progress             │
├────────────────────────────────────────────────────────────┤
│ Overall Progress                    Oct 1 - Nov 28, 2025 ▼│
│ ┌──────────────┬──────────────┬──────────────┬───────────┐│
│ │ Assignments  │ Completion   │ Average      │ At Risk   ││
│ │ 12 / 15      │ 80%          │ 85%          │ No        ││
│ └──────────────┴──────────────┴──────────────┴───────────┘│
├────────────────────────────────────────────────────────────┤
│ Performance Trend (Last 12 Weeks)                          │
│ ┌────────────────────────────────────────────────────────┐ │
│ │ 100% ┤                                    ●─●           │ │
│ │  80% ┤                          ●─●─●─●─●              │ │
│ │  60% ┤                    ●─●─●                        │ │
│ │  40% ┤              ●─●─●                              │ │
│ │  20% ┤        ●─●─●                                    │ │
│ │   0% ┼─────────────────────────────────────────────────│ │
│ │      W1  W3  W5  W7  W9  W11                           │ │
│ └────────────────────────────────────────────────────────┘ │
├────────────────────────────────────────────────────────────┤
│ By Classroom                                               │
│ Math 101: 8/10 completed, Avg: 87%                         │
│ Math 201: 4/5 completed, Avg: 82%                          │
├────────────────────────────────────────────────────────────┤
│ Recent Submissions                                         │
│ Chapter 5 Quiz       Oct 26    85/100    On time          │
│ Homework 10          Oct 24    45/50     On time          │
│ Project              Oct 20    90/100    2 days late      │
├────────────────────────────────────────────────────────────┤
│ Private Notes                              [+ Add Note]    │
│ Oct 28: Student needs extra help with fractions            │
│ Oct 15: Excellent participation in class discussions       │
└────────────────────────────────────────────────────────────┘
```

---

## Métricas de Éxito

### KPIs Técnicos
- ✓ 4 endpoints funcionando
- ✓ Test coverage >80%
- ✓ Response time p95 <500ms (con cache)
- ✓ Cache hit rate >70%
- ✓ Zero privacy leaks

### KPIs de Negocio
- ✓ >70% de profesores usan student progress regularmente
- ✓ Tiempo de revisión <2 min/estudiante
- ✓ >50% de at-risk students reciben intervención temprana
- ✓ >80% satisfaction score

---

## Referencias

- **API Spec:** `/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md`
- **Épica EP009:** `/docs/04-planificacion/epicas/EP009-teacher-portal/README.md`

---

**Última actualización:** 2025-10-28
**Versión:** 1.0
**Estado:** READY FOR DEVELOPMENT
