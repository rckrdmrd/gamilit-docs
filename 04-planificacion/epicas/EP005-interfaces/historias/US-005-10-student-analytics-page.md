# US-005-10: StudentAnalyticsPage - Teacher Student Analytics

## Información Básica

- **ID**: US-005-10
- **Título**: StudentAnalyticsPage - Analytics Detallado de Estudiantes
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 3 - Teacher Suite
- **Sprint**: TBD
- **Estimación**: 8 Story Points
- **Complejidad**: Media-Alta
- **Prioridad**: Alta
- **Estado**: Pendiente
- **Rol**: Teacher

---

## Historia de Usuario

**Como** profesor de la plataforma Gamilit
**Quiero** acceder a analíticas detalladas del rendimiento individual y grupal de mis estudiantes con visualizaciones, métricas y reportes
**Para** identificar patrones de aprendizaje, detectar dificultades específicas y tomar decisiones pedagógicas basadas en datos

---

## Criterios de Aceptación

### CA-01: Vista Principal de Analytics
**Dado** que un profesor accede a /teacher/analytics
**Cuando** la página se carga
**Entonces** debe ver:
- Selector de alcance: Clase específica, Estudiante individual, Comparar clases
- Selector de período: Última semana, Último mes, Trimestre, Año escolar completo, Personalizado
- Dashboard con widgets configurables
- Opciones de export: PDF, Excel, CSV
- Botón [Generar Reporte Completo]

### CA-02: Analytics de Clase Completa
**Dado** que el profesor selecciona una clase
**Cuando** visualiza analytics de clase
**Entonces** debe ver gráficos:

**Rendimiento General**
- Gráfico de línea: Evolución de promedio semanal
- Distribución de calificaciones (histograma)
- Comparación con promedio institucional
- Tendencia: mejorando/estable/declinando

**Engagement y Participación**
- Mapa de calor de actividad por día/hora
- Tiempo promedio diario en plataforma
- Tasa de completación de actividades
- Estudiantes más/menos activos

**Mecánicas Educativas**
- Tabla con todas las mecánicas (crucigrama, sopa de letras, etc.)
- Por mecánica: intentos promedio, tasa de éxito, tiempo promedio
- Mecánicas con mayor dificultad (menor tasa de éxito)
- Preferencias de estudiantes (más usadas)

**Progreso de Contenido**
- Embudo de progreso por módulo
- % de estudiantes en cada etapa
- Módulos con mayor/menor completación
- Tiempo promedio por módulo

### CA-03: Analytics de Estudiante Individual
**Dado** que el profesor selecciona un estudiante
**Cuando** accede a analytics individuales
**Entonces** debe ver:

**Perfil de Rendimiento**
- Avatar, nombre, clase, último acceso
- Puntuación general (0-100)
- Ranking en clase
- Racha de días activos
- Nivel K'in actual

**Gráficos de Desempeño**
- Evolución de calificaciones (línea temporal)
- Radar chart de competencias (literal, inferencial, crítico)
- Barras de progreso por módulo
- Comparación con promedio de clase

**Patrones de Aprendizaje**
- Horarios preferidos de estudio
- Días de mayor actividad
- Tiempo promedio por sesión
- Mecánicas favoritas

**Detalle por Actividad**
- Tabla con todas las actividades completadas
- Columnas: Actividad, Fecha, Intentos, Tiempo, Puntuación, Ayudas usadas
- Filtros por módulo, por tipo, por resultado
- Acceso directo a ver respuestas del estudiante

**Alertas y Recomendaciones**
- Indicadores de riesgo (si aplica)
- Fortalezas identificadas
- Áreas de mejora detectadas
- Sugerencias de intervención pedagógica IA

### CA-04: Comparación entre Estudiantes
**Dado** que el profesor selecciona múltiples estudiantes
**Cuando** usa la herramienta de comparación
**Entonces** debe ver:
- Selección de hasta 5 estudiantes
- Gráfico de barras comparativo: puntuaciones, progreso, tiempo
- Tabla comparativa lado a lado
- Identificación visual de outliers
- Sugerencias de agrupamiento para trabajo colaborativo

### CA-05: Analytics de Grupos de Trabajo
**Dado** que existen grupos en la clase
**Cuando** el profesor analiza grupos
**Entonces** debe ver:
- Lista de grupos con métricas por grupo
- Rendimiento promedio del grupo
- Contribución individual de cada miembro
- Dinámicas de colaboración (si hay datos)
- Comparación entre grupos
- Identificar grupos con buen/mal funcionamiento

### CA-06: Reportes de Actividades Específicas
**Dado** que el profesor selecciona una actividad
**Cuando** genera reporte de actividad
**Entonces** debe ver:
- Nombre de actividad, tipo, módulo
- Estadísticas generales:
  - Estudiantes que la completaron
  - Puntuación promedio
  - Tiempo promedio
  - Tasa de éxito
- Distribución de resultados (histograma)
- Estudiantes con dificultades (bajo rendimiento)
- Preguntas/secciones con mayor error
- Exportar respuestas individuales

### CA-07: Identificación de Dificultades
**Dado** que el sistema analiza datos
**Cuando** detecta patrones problemáticos
**Entonces** debe mostrar:
- Sección "Áreas de Atención"
- Por cada área problemática:
  - Descripción del problema (ej: "5 estudiantes con <50% en Módulo 2")
  - Estudiantes afectados
  - Gravedad: alta/media/baja
  - Recomendaciones de acción
  - Botones: [Enviar Mensaje] [Asignar Apoyo] [Crear Grupo Refuerzo]

### CA-08: Predicciones y Tendencias
**Dado** que hay suficiente historial de datos
**Cuando** el profesor accede a predicciones
**Entonces** debe ver:
- Predicción de estudiantes en riesgo de reprobar
- Proyección de completación de módulo (fecha estimada)
- Tendencia de rendimiento: mejorando/estable/declinando
- Alertas tempranas de abandono
- Confianza de predicción (%)
- Explicación del modelo IA

### CA-09: Exportación de Reportes
**Dado** que el profesor necesita documentar
**Cuando** exporta reportes
**Entonces** puede elegir:
- Formato: PDF (visual), Excel (datos), CSV (raw data)
- Alcance: Clase completa, Estudiante, Comparación
- Contenido: Resumen ejecutivo, Detalle completo, Solo gráficos
- Personalización: Seleccionar widgets a incluir
- Plantillas predefinidas: Informe trimestral, Reporte de padres
- Guardar como plantilla personalizada

### CA-10: Configuración de Alertas Automáticas
**Dado** que el profesor quiere monitoreo proactivo
**Cuando** configura alertas
**Entonces** puede definir:
- Disparadores: rendimiento bajo X%, inactividad X días, tareas atrasadas X
- Canales: notificación in-app, email, SMS (si habilitado)
- Frecuencia: inmediato, diario, semanal
- Destinatarios: solo profesor, incluir coordinador, incluir padre
- Condiciones combinadas (AND/OR)
- Activar/desactivar alertas por categoría

---

## Notas Técnicas

### Frontend Components
```
src/pages/teacher/analytics/
├── StudentAnalyticsPage.tsx
├── ClassAnalyticsView.tsx
├── IndividualStudentView.tsx
├── ComparisonView.tsx
├── GroupAnalyticsView.tsx
├── ActivityReportView.tsx
├── PredictiveAnalytics.tsx
└── ReportExporter.tsx
```

### TypeScript Interfaces
```typescript
interface ClassAnalytics {
  classId: string;
  period: DateRange;
  performance: {
    averageScore: number;
    trend: 'improving' | 'stable' | 'declining';
    distribution: { range: string; count: number }[];
  };
  engagement: {
    averageDailyTime: number;
    completionRate: number;
    activityHeatmap: HeatmapData;
  };
  mechanics: MechanicStats[];
  contentProgress: ContentProgress;
}

interface StudentAnalytics {
  studentId: string;
  profile: StudentProfile;
  performance: PerformanceMetrics;
  patterns: LearningPatterns;
  activities: ActivityDetail[];
  alerts: Alert[];
  recommendations: AIRecommendation[];
}

interface MechanicStats {
  mechanicType: string;
  attempts: number;
  averageScore: number;
  successRate: number;
  averageTime: number;
  difficulty: 'easy' | 'medium' | 'hard';
}

interface PredictiveAnalytics {
  atRiskStudents: {
    studentId: string;
    riskScore: number;          // 0-100
    confidence: number;          // 0-1
    factors: string[];
    recommendedActions: string[];
  }[];
  completionPredictions: {
    moduleId: string;
    estimatedCompletionDate: Date;
    confidence: number;
  }[];
}
```

### Backend API Endpoints
```typescript
// GET /api/teacher/analytics/class/:classId
// GET /api/teacher/analytics/student/:studentId
// GET /api/teacher/analytics/compare?students=id1,id2,id3
// GET /api/teacher/analytics/group/:groupId
// GET /api/teacher/analytics/activity/:activityId
// GET /api/teacher/analytics/predictions/:classId
// POST /api/teacher/analytics/export
// POST /api/teacher/analytics/alerts/configure
```

### Database Queries
```sql
-- Aggregated analytics query
SELECT
  c.id as class_id,
  AVG(up.score) as average_score,
  COUNT(DISTINCT CASE WHEN u.last_activity > NOW() - INTERVAL '7 days' THEN u.id END) as active_students,
  AVG(ua.duration) as average_session_time,
  COUNT(DISTINCT ua.activity_id) as completed_activities
FROM classes c
LEFT JOIN enrollments e ON c.id = e.class_id
LEFT JOIN users u ON e.user_id = u.id
LEFT JOIN user_progress up ON u.id = up.user_id
LEFT JOIN user_activities ua ON u.id = ua.user_id AND ua.class_id = c.id
WHERE c.teacher_id = $1
  AND ua.created_at >= $2
GROUP BY c.id;
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Página de analytics implementada
- [ ] Gráficos interactivos (Chart.js/Recharts)
- [ ] Vista de clase completa
- [ ] Vista de estudiante individual
- [ ] Comparación de estudiantes
- [ ] Analytics de grupos
- [ ] Reportes de actividades
- [ ] Sistema de predicciones
- [ ] Exportación de reportes
- [ ] Configuración de alertas
- [ ] Diseño responsive

### Backend
- [ ] API endpoints de analytics
- [ ] Queries optimizadas
- [ ] Agregación de datos
- [ ] Algoritmo de predicción
- [ ] Sistema de alertas
- [ ] Generación de PDFs
- [ ] Caching de analytics

### Testing
- [ ] Tests unitarios (>80%)
- [ ] Tests de integración
- [ ] Tests de performance (queries complejos)
- [ ] Validación de algoritmos

### Documentación
- [ ] API documentation
- [ ] Guía de interpretación de métricas
- [ ] Manual de exportación

---

## Dependencias

### Depende de
- **US-005-08**: TeacherDashboardPage
- **US-005-09**: ClassManagementPage - Datos de clases
- **EPIC-003**: Datos de actividades completadas

### Bloquea a
- **US-005-12**: GradebookPage - Métricas de calificación

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Queries lentos con mucha data | Alta | Alto | Agregación previa, caching, paginación |
| Predicciones inexactas | Media | Medio | Modelo simple inicial, iterar con feedback |
| Overload visual de gráficos | Media | Medio | Personalización, widgets colapsables |

---

## Estimación Detallada (8 SP = 1.5 días)

| Tarea | Horas |
|-------|-------|
| Diseño UX/UI | 6h |
| Componentes de gráficos | 10h |
| API de analytics | 10h |
| Algoritmo de predicción | 8h |
| Sistema de export | 6h |
| Testing | 8h |
| Documentación | 4h |
| **TOTAL** | **52h** |

---

## Tags

#teacher-interface #analytics #data-visualization #predictions #student-monitoring #reports #charts #pending #phase3

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente
**Versión**: 1.0
