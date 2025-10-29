# HU-EP009-05: Analytics y Reportes

## Información General

| Campo | Valor |
|-------|-------|
| **ID** | HU-EP009-05 |
| **Épica** | EP009 - Teacher Portal |
| **Título** | Analytics y Reportes del Classroom |
| **Prioridad** | Media (P2) |
| **Story Points** | 16 SP |
| **Estado** | NOT STARTED |
| **Asignado a** | TBD |
| **Sprint** | Sprint 5 |
| **Duración Estimada** | 5 días |

---

## Historia de Usuario

**Como** profesor autenticado en la plataforma GLIT
**Quiero** generar reportes de desempeño de mis classrooms y ver analytics agregado
**Para** tomar decisiones informadas sobre mi enseñanza, identificar tendencias y comunicar progreso a administración/padres

---

## Valor de Negocio

**Impacto:** MEDIO-ALTO
**Justificación:** Los reportes permiten toma de decisiones data-driven, identificación de tendencias y comunicación efectiva con stakeholders.

**ROI Estimado:** Alto
- Tiempo de generación de reportes: De 2 horas (manual Excel) a 2 minutos (plataforma)
- Insights data-driven: +85% decisiones informadas
- Comunicación con administración: +70% eficiencia
- Identificación de patrones: +90% vs análisis manual
- Satisfacción de profesores: +50%

---

## Endpoints API Implementados

### 1. GET /api/teacher/analytics/classroom/:id
**Descripción:** Analytics agregado del classroom
**Método:** GET
**Auth:** JWT Required (role: teacher)
**Rate Limit:** 100 req/15min

**Query Params:**
```typescript
{
  start_date?: string;      // ISO 8601, default: inicio del año escolar
  end_date?: string;        // ISO 8601, default: NOW()
}
```

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    classroom: {
      id: string,
      name: string,
      subject: string,
      grade_level: string,
      students_count: number
    },
    overall_performance: {
      total_assignments: number,
      average_completion_rate: number,   // percentage
      average_grade: number,              // 0-100
      total_submissions: number,
      pending_grading: number
    },
    grade_distribution: {
      range: '90-100' | '80-89' | '70-79' | '60-69' | '0-59',
      count: number,
      percentage: number
    }[],
    performance_by_assignment: {
      assignment_id: string,
      assignment_title: string,
      assignment_type: string,
      submissions_count: number,
      average_grade: number,
      completion_rate: number,
      avg_time_to_complete: number      // minutes
    }[],
    top_performers: {
      student_id: string,
      student_name: string,
      average_grade: number,
      completion_rate: number
    }[],  // Top 5
    at_risk_students: {
      student_id: string,
      student_name: string,
      average_grade: number,
      completion_rate: number,
      reason: string[]
    }[],
    trend: {
      week: string,
      average_grade: number,
      submissions_count: number,
      completion_rate: number
    }[]  // Last 12 weeks
  }
}
```

### 2. GET /api/teacher/analytics/student/:id
**Descripción:** Analytics comparativo del estudiante vs classroom
**Método:** GET
**Auth:** JWT Required (role: teacher)

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    student: { id, name, email },
    student_performance: {
      average_grade: number,
      completion_rate: number,
      rank: number,                    // Ranking en el classroom (1 = mejor)
      percentile: number               // 0-100
    },
    classroom_average: {
      average_grade: number,
      completion_rate: number
    },
    comparison: {
      grade_difference: number,        // student - classroom avg
      above_average: boolean
    },
    performance_by_topic: {
      topic: string,
      student_grade: number,
      classroom_avg: number
    }[]
  }
}
```

### 3. GET /api/teacher/analytics/assignment/:id
**Descripción:** Analytics del assignment específico
**Método:** GET
**Auth:** JWT Required (role: teacher)

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    assignment: { id, title, type, max_points },
    statistics: {
      total_assigned: number,
      submissions_count: number,
      completion_rate: number,
      average_grade: number,
      median_grade: number,
      std_deviation: number,
      highest_grade: number,
      lowest_grade: number,
      avg_time_to_complete: number,    // minutes
      late_submissions_count: number,
      late_percentage: number
    },
    grade_distribution: {
      range: string,
      count: number,
      percentage: number
    }[],
    difficulty_assessment: 'too_easy' | 'appropriate' | 'too_hard',
    difficulty_reason: string,
    common_mistakes: string[]          // AI-generated insights (opcional)
  }
}
```

### 4. GET /api/teacher/analytics/engagement
**Descripción:** Métricas de engagement de todos los classrooms
**Método:** GET
**Auth:** JWT Required (role: teacher)

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    overall_engagement: {
      total_students: number,
      active_students: number,         // Logged in last 7 days
      active_rate: number,
      avg_login_frequency: number,     // Logins per week
      avg_time_on_platform: number     // Minutes per week
    },
    by_classroom: {
      classroom_id: string,
      classroom_name: string,
      students_count: number,
      active_students: number,
      engagement_score: number,        // 0-100
      avg_time_per_student: number
    }[],
    activity_timeline: {
      date: string,
      logins: number,
      submissions: number,
      time_on_platform: number
    }[],  // Last 30 days
    engagement_alerts: {
      student_id: string,
      student_name: string,
      classroom_id: string,
      alert_type: 'no_login_7days' | 'no_submission_14days' | 'low_time',
      last_activity: string
    }[]
  }
}
```

### 5. GET /api/teacher/analytics/reports
**Descripción:** Generar reportes predefinidos o personalizados
**Método:** GET
**Auth:** JWT Required (role: teacher)

**Query Params:**
```typescript
{
  report_type: 'weekly' | 'monthly' | 'quarterly' | 'custom',
  classroom_id?: string,
  start_date?: string,
  end_date?: string,
  format?: 'json' | 'csv' | 'pdf',     // default: json
  include_charts?: boolean              // default: true (for PDF)
}
```

**Response (200 OK):**
```typescript
{
  success: true,
  data: {
    report_id: string,
    report_type: string,
    generated_at: string,
    period: {
      start_date: string,
      end_date: string
    },
    summary: {
      total_classrooms: number,
      total_students: number,
      total_assignments: number,
      overall_avg_grade: number,
      overall_completion_rate: number
    },
    classrooms: {
      classroom_id: string,
      classroom_name: string,
      students_count: number,
      assignments_count: number,
      average_grade: number,
      completion_rate: number,
      top_performer: string,
      at_risk_count: number
    }[],
    download_url?: string              // For CSV/PDF
  }
}
```

**Para CSV/PDF:**
- Response: File download con headers `Content-Type: text/csv` o `application/pdf`
- Filename: `report_weekly_2025-10-28.pdf`

---

## Criterios de Aceptación

### Funcionales

#### AC-01: Analytics de Classroom
- [ ] **DADO** que soy profesor de Math 101
- [ ] **CUANDO** solicito GET /api/teacher/analytics/classroom/:id
- [ ] **ENTONCES** recibo overall_performance (avg_grade, completion_rate)
- [ ] **Y** recibo grade_distribution (distribución de calificaciones)
- [ ] **Y** recibo top_performers (top 5 estudiantes)
- [ ] **Y** recibo at_risk_students

#### AC-02: Filtrar por Fecha
- [ ] **DADO** que quiero analytics de Octubre 2025
- [ ] **CUANDO** solicito GET /classroom/:id?start_date=2025-10-01&end_date=2025-10-31
- [ ] **ENTONCES** recibo solo datos del mes de Octubre
- [ ] **Y** los cálculos reflejan solo ese periodo

#### AC-03: Performance by Assignment
- [ ] **DADO** que solicito analytics de classroom
- [ ] **ENTONCES** recibo performance_by_assignment
- [ ] **Y** cada assignment incluye: title, avg_grade, completion_rate, avg_time_to_complete
- [ ] **Y** puedo identificar assignments difíciles (avg_grade < 70%)

#### AC-04: Grade Distribution
- [ ] **DADO** que solicito analytics de classroom
- [ ] **ENTONCES** recibo grade_distribution en rangos: 90-100, 80-89, 70-79, 60-69, 0-59
- [ ] **Y** cada rango incluye count y percentage
- [ ] **Y** puedo graficar un histograma en el frontend

#### AC-05: At-Risk Detection
- [ ] **DADO** que un classroom tiene 3 estudiantes con avg_grade < 70%
- [ ] **CUANDO** solicito GET /analytics/classroom/:id
- [ ] **ENTONCES** recibo at_risk_students array con esos 3 estudiantes
- [ ] **Y** cada estudiante incluye reason array (ej: ["Low average grade", "Low completion rate"])

#### AC-06: Student Analytics (Comparativo)
- [ ] **DADO** que solicito GET /api/teacher/analytics/student/:id
- [ ] **ENTONCES** recibo student_performance y classroom_average
- [ ] **Y** recibo comparison con grade_difference y above_average flag
- [ ] **Y** recibo rank y percentile del estudiante

#### AC-07: Assignment Analytics
- [ ] **DADO** que solicito GET /api/teacher/analytics/assignment/:id
- [ ] **ENTONCES** recibo statistics completo (avg, median, std_deviation, etc.)
- [ ] **Y** recibo difficulty_assessment ('too_easy' si avg > 90%, 'too_hard' si avg < 60%)
- [ ] **Y** puedo usar esto para ajustar dificultad del assignment

#### AC-08: Engagement Metrics
- [ ] **DADO** que solicito GET /api/teacher/analytics/engagement
- [ ] **ENTONCES** recibo overall_engagement (active_students, avg_login_frequency)
- [ ] **Y** recibo by_classroom breakdown
- [ ] **Y** recibo engagement_alerts (estudiantes con no_login_7days, etc.)

#### AC-09: Activity Timeline
- [ ] **DADO** que solicito GET /engagement
- [ ] **ENTONCES** recibo activity_timeline con datos de últimos 30 días
- [ ] **Y** cada día incluye: logins, submissions, time_on_platform
- [ ] **Y** puedo graficar una línea de actividad en el frontend

#### AC-10: Reportes Predefinidos
- [ ] **DADO** que solicito GET /api/teacher/analytics/reports?report_type=weekly
- [ ] **ENTONCES** recibo reporte de la última semana
- [ ] **Y** el reporte incluye summary y classrooms breakdown
- [ ] **Y** puedo descargar en format=json por defecto

#### AC-11: Exportar PDF
- [ ] **DADO** que solicito GET /reports?report_type=monthly&format=pdf
- [ ] **ENTONCES** recibo archivo PDF descargable
- [ ] **Y** el PDF incluye gráficas (si include_charts=true)
- [ ] **Y** el PDF tiene logo, fecha, nombre del profesor

#### AC-12: Exportar CSV
- [ ] **DADO** que solicito GET /reports?format=csv
- [ ] **ENTONCES** recibo archivo CSV descargable
- [ ] **Y** el CSV incluye columnas: classroom, students, assignments, avg_grade, completion_rate
- [ ] **Y** puedo abrir en Excel/Google Sheets

#### AC-13: Cache de Analytics
- [ ] **DADO** que solicito analytics que no cambió en 5 minutos
- [ ] **CUANDO** solicito GET /analytics/classroom/:id
- [ ] **ENTONCES** recibo respuesta del cache (Redis)
- [ ] **Y** el response time es <100ms
- [ ] **Y** el cache se invalida al crear nueva submission/grade

### No Funcionales

#### AC-14: Performance
- [ ] Response time p95 < 500ms para analytics endpoints (sin cache)
- [ ] Response time p95 < 100ms con cache hit
- [ ] Generación de PDF <3 segundos
- [ ] Cache TTL: 5 minutos

#### AC-15: Security
- [ ] Verificar ownership de classroom antes de mostrar analytics
- [ ] No exponer datos de otros profesores
- [ ] Rate limiting: 100 req/15min

#### AC-16: Validación
- [ ] Joi/Zod schemas
- [ ] Date validation (ISO 8601)
- [ ] report_type enum validation

---

## Definición de Hecho (DoD)

### Backend
- [ ] 5 endpoints implementados
- [ ] Controllers con error handling
- [ ] Services con complex analytics queries
- [ ] Repository pattern
- [ ] Cache Redis (TTL: 5 min)
- [ ] PDF generation (PDFKit o Puppeteer)
- [ ] CSV generation
- [ ] Validación Joi/Zod
- [ ] Tests unitarios >80% coverage
- [ ] Tests de integración (5 endpoints)
- [ ] Tests E2E

### Frontend
- [ ] Componente AnalyticsDashboard
- [ ] Componente ClassroomAnalytics (con charts)
- [ ] Componente StudentComparison
- [ ] Componente AssignmentAnalytics
- [ ] Componente EngagementMetrics
- [ ] Componente ReportGenerator
- [ ] Charts: Recharts o Chart.js (histograma, líneas, barras)
- [ ] Export buttons (CSV, PDF)
- [ ] Date range picker
- [ ] Zustand store para analytics
- [ ] Tests componentes >70%
- [ ] Responsive design

### Database
- [ ] Indexes para performance (student_id, assignment_id, submitted_at)
- [ ] Considerar materialized views para analytics complejos (opcional)
- [ ] Query optimization (EXPLAIN ANALYZE)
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

### Backend (10 SP)

#### 1. Setup & Infrastructure (2 SP)
- [ ] Configurar Redis cache con TTL
- [ ] Configurar PDF library (PDFKit o Puppeteer)
- [ ] Configurar CSV library (csv-writer)
- [ ] Joi/Zod schemas

#### 2. Database Optimization (1 SP)
- [ ] Crear indexes para analytics queries
- [ ] Considerar materialized views (opcional)
- [ ] Query optimization y profiling
- [ ] Migration scripts

#### 3. Analytics Endpoints (5 SP)
- [ ] GET /api/teacher/analytics/classroom/:id
  - Overall performance
  - Grade distribution
  - Performance by assignment
  - Top performers y at-risk students
  - Trend (12 weeks)
- [ ] GET /api/teacher/analytics/student/:id
  - Student vs classroom comparison
  - Rank y percentile
  - Performance by topic
- [ ] GET /api/teacher/analytics/assignment/:id
  - Statistics (avg, median, std_deviation)
  - Grade distribution
  - Difficulty assessment
- [ ] GET /api/teacher/analytics/engagement
  - Overall engagement
  - By classroom
  - Activity timeline
  - Engagement alerts
- [ ] GET /api/teacher/analytics/reports
  - Report generation (weekly, monthly, quarterly)
  - JSON response
- [ ] Cache implementation (Redis)
- [ ] Cache invalidation strategy
- [ ] Tests unitarios

#### 4. PDF & CSV Export (2 SP)
- [ ] PDF generation service
  - Template design
  - Charts integration
  - Styling (logo, headers)
- [ ] CSV generation service
- [ ] Tests unitarios export

### Frontend (6 SP)

#### 1. Setup & Store (0.5 SP)
- [ ] Zustand store: analyticsStore
- [ ] API client functions
- [ ] TypeScript types

#### 2. Analytics Dashboard (3 SP)
- [ ] Componente AnalyticsDashboard (layout principal)
- [ ] ClassroomAnalytics:
  - Overall performance cards
  - Grade distribution histogram (Recharts)
  - Performance by assignment table
  - Top performers list
  - At-risk students alert
  - Trend line chart (12 weeks)
- [ ] Date range picker

#### 3. Additional Analytics (1.5 SP)
- [ ] StudentComparison (student vs classroom avg)
- [ ] AssignmentAnalytics (assignment stats + difficulty)
- [ ] EngagementMetrics (activity timeline chart)

#### 4. Report Generator (1 SP)
- [ ] Componente ReportGenerator
  - Report type selector
  - Date range picker
  - Format selector (JSON, CSV, PDF)
  - Generate button
  - Download handling

### Testing (2 SP)

#### 1. Backend Tests (1 SP)
- [ ] Unit tests: AnalyticsService (cálculos complejos)
- [ ] Unit tests: ReportService
- [ ] Unit tests: PDF/CSV generation
- [ ] Integration tests: 5 endpoints

#### 2. Frontend Tests (0.5 SP)
- [ ] Component tests: ClassroomAnalytics
- [ ] Component tests: Charts render correctly
- [ ] Store tests: analyticsStore

#### 3. E2E Tests (0.5 SP)
- [ ] Flujo: Login → View analytics → Generate report → Download PDF

---

## Dependencias

### Bloqueantes
- **HU-EP009-01, 02, 03:** REQUIRED - Necesita datos de classrooms, assignments, submissions, grades

### Opcionales
- Redis: Nice to have - Para cache, sino usar in-memory cache
- PDF library: PDFKit (simple) vs Puppeteer (complejo pero flexible)

---

## Riesgos y Mitigación

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Performance con analytics complejos | Alta | Alto | Cache Redis, materialized views, indexes, query optimization |
| PDF generation lenta | Media | Medio | Usar job queue para PDF async, mostrar progress bar |
| Cálculos incorrectos | Media | Alto | Tests exhaustivos, validación con datos reales, code review |
| Queries SQL lentos | Alta | Alto | EXPLAIN ANALYZE, indexes, limitar date range a 1 año max |

---

## Testing

### Unit Tests (Backend)

```typescript
// analytics.service.spec.ts
describe('AnalyticsService', () => {
  describe('getClassroomAnalytics', () => {
    it('should calculate grade distribution correctly', async () => {
      // Mock: 100 students con grades [0-100]
      const result = await analyticsService.getClassroomAnalytics('classroom-id');

      expect(result.grade_distribution).toEqual([
        { range: '90-100', count: 20, percentage: 20 },
        { range: '80-89', count: 30, percentage: 30 },
        { range: '70-79', count: 25, percentage: 25 },
        { range: '60-69', count: 15, percentage: 15 },
        { range: '0-59', count: 10, percentage: 10 },
      ]);
    });

    it('should identify at-risk students', async () => {
      // Mock: 3 students con avg < 70%
      const result = await analyticsService.getClassroomAnalytics('classroom-id');

      expect(result.at_risk_students).toHaveLength(3);
      expect(result.at_risk_students[0].reason).toContain('Low average grade');
    });
  });

  describe('getAssignmentAnalytics', () => {
    it('should assess difficulty as too_easy', async () => {
      // Mock: avg_grade = 95%
      const result = await analyticsService.getAssignmentAnalytics('assignment-id');

      expect(result.difficulty_assessment).toBe('too_easy');
      expect(result.difficulty_reason).toContain('Average grade is 95%');
    });

    it('should calculate std_deviation correctly', async () => {
      // Mock: grades [80, 82, 78, 81, 79]
      const result = await analyticsService.getAssignmentAnalytics('assignment-id');

      expect(result.statistics.std_deviation).toBeCloseTo(1.58, 1);
    });
  });
});

// pdf.service.spec.ts
describe('PDFService', () => {
  it('should generate PDF report', async () => {
    const reportData = { /* mock data */ };
    const pdfBuffer = await pdfService.generateReport(reportData, {
      include_charts: true,
    });

    expect(pdfBuffer).toBeInstanceOf(Buffer);
    expect(pdfBuffer.length).toBeGreaterThan(0);
  });
});
```

### E2E Tests (Playwright)

```typescript
// analytics.e2e.spec.ts
test('Teacher can view analytics and download PDF report', async ({ page }) => {
  await teacherLogin(page);

  // Navigate to analytics
  await page.click('a[href="/analytics"]');
  await expect(page.locator('text=Analytics Dashboard')).toBeVisible();

  // View classroom analytics
  await page.selectOption('[name=classroom]', 'math-101');
  await expect(page.locator('.grade-distribution-chart')).toBeVisible();
  await expect(page.locator('.performance-trend-chart')).toBeVisible();

  // Check at-risk students
  await expect(page.locator('.at-risk-alert')).toBeVisible();
  await expect(page.locator('text=3 students at risk')).toBeVisible();

  // Generate PDF report
  await page.click('button:has-text("Generate Report")');
  await page.selectOption('[name=report_type]', 'monthly');
  await page.selectOption('[name=format]', 'pdf');
  await page.click('button:has-text("Download")');

  // Wait for download
  const [download] = await Promise.all([
    page.waitForEvent('download'),
  ]);

  expect(download.suggestedFilename()).toContain('report_monthly');
  expect(download.suggestedFilename()).toContain('.pdf');
});
```

---

## Wireframes

### Analytics Dashboard
```
┌────────────────────────────────────────────────────────────┐
│ Analytics Dashboard                    [Generate Report ▼] │
├────────────────────────────────────────────────────────────┤
│ [Math 101 ▼]                    Oct 1 - Nov 28, 2025 ▼    │
├────────────────────────────────────────────────────────────┤
│ Overall Performance                                         │
│ ┌──────────────┬──────────────┬──────────────┬───────────┐│
│ │ Avg Grade    │ Completion   │ At Risk      │ Pending   ││
│ │ 82%          │ 85%          │ 3 students   │ 12        ││
│ └──────────────┴──────────────┴──────────────┴───────────┘│
├────────────────────────────────────────────────────────────┤
│ Grade Distribution                                          │
│ ┌────────────────────────────────────────────────────────┐ │
│ │  30 ┤     ████████                                       │ │
│ │  20 ┤     ████████ ██████                               │ │
│ │  10 ┤     ████████ ██████ ████ ████                     │ │
│ │   0 ┼─────────────────────────────────────────────────  │ │
│ │     0-59   60-69  70-79  80-89  90-100                 │ │
│ └────────────────────────────────────────────────────────┘ │
├────────────────────────────────────────────────────────────┤
│ Performance Trend                                           │
│ ┌────────────────────────────────────────────────────────┐ │
│ │ 100% ┤                                  ●─●─●           │ │
│ │  80% ┤                        ●─●─●─●─●                │ │
│ │  60% ┤                  ●─●─●                          │ │
│ │  40% ┤            ●─●─●                                │ │
│ │   0% ┼─────────────────────────────────────────────────│ │
│ │      W1  W3  W5  W7  W9  W11                           │ │
│ └────────────────────────────────────────────────────────┘ │
├────────────────────────────────────────────────────────────┤
│ Top Performers                At Risk Students ⚠️          │
│ 1. John Doe      95%          • Jane Smith   62%          │
│ 2. Alice Brown   92%          • Bob Johnson  58%          │
│ 3. Chris Lee     90%          • Mary Wilson  65%          │
└────────────────────────────────────────────────────────────┘
```

---

## Métricas de Éxito

### KPIs Técnicos
- ✓ 5 endpoints funcionando
- ✓ Test coverage >80%
- ✓ Response time p95 <500ms (sin cache), <100ms (con cache)
- ✓ Cache hit rate >70%
- ✓ PDF generation <3 segundos

### KPIs de Negocio
- ✓ Tiempo de generación de reportes <2 minutos
- ✓ >60% de profesores usan analytics regularmente
- ✓ >40% de profesores exportan reportes mensualmente
- ✓ >85% satisfaction score

---

## Referencias

- **API Spec:** `/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md`
- **Épica EP009:** `/docs/04-planificacion/epicas/EP009-teacher-portal/README.md`

---

**Última actualización:** 2025-10-28
**Versión:** 1.0
**Estado:** READY FOR DEVELOPMENT
