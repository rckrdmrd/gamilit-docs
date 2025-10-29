# US-005-08: TeacherDashboardPage - Teacher Main Dashboard

## Información Básica

- **ID**: US-005-08
- **Título**: TeacherDashboardPage - Dashboard Principal de Profesor
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 3 - Teacher Suite
- **Sprint**: TBD
- **Estimación**: 13 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente
- **Rol**: Teacher

---

## Historia de Usuario

**Como** profesor de la plataforma Gamilit
**Quiero** acceder a un dashboard centralizado que me muestre una visión integral del rendimiento de mis estudiantes, clases activas, analíticas clave y acciones rápidas
**Para** monitorear el progreso educativo, tomar decisiones informadas sobre la enseñanza y gestionar eficientemente mis responsabilidades docentes

---

## Valor de Negocio

### Impacto Pedagógico
- **Visión Holística**: Centraliza toda la información crítica del profesor en un solo lugar
- **Toma de Decisiones Informada**: Analytics en tiempo real para intervenciones pedagógicas oportunas
- **Detección Temprana**: Identificación rápida de estudiantes en riesgo o con bajo rendimiento
- **Eficiencia Docente**: Reduce tiempo de gestión administrativa, maximiza tiempo de enseñanza
- **Comunicación Efectiva**: Facilita seguimiento y contacto con estudiantes y padres
- **Personalización**: Permite adaptar estrategias basándose en datos reales

### Métricas de Éxito
- **Adopción Docente**: >90% de profesores usan el dashboard diariamente
- **Tiempo de Gestión**: Reduce tiempo administrativo en 40%
- **Satisfacción**: Rating >4.6/5 de profesores
- **Engagement**: Promedio de 15+ minutos diarios en dashboard
- **Impacto Educativo**: Intervenciones basadas en dashboard mejoran rendimiento estudiantil en 25%
- **Eficiencia**: <3 clics para acciones comunes

---

## Criterios de Aceptación

### CA-01: Vista Principal y Navegación
**Dado** que un profesor autenticado accede a /teacher/dashboard
**Cuando** la página se carga
**Entonces** debe visualizar:
- Header con información del profesor: nombre, avatar, institución, rol
- Selector de clase/grupo (dropdown con todas las clases asignadas)
- Fecha y hora actual con zona horaria
- Notificaciones pendientes (icono con badge numérico)
- Menú de navegación principal: Dashboard, Clases, Estudiantes, Analytics, Contenido, Calificaciones
- Vista de bienvenida personalizada: "Buenos días, Prof. [Nombre]"
- Layout responsive adaptado a desktop (priority) y tablet

### CA-02: Resumen de Clases Activas
**Dado** que el profesor tiene clases asignadas
**Cuando** visualiza el resumen de clases
**Entonces** debe ver cards con:
- Nombre de la clase (ej: "3° Secundaria A - Ciencias")
- Número de estudiantes activos/total (ej: "28/30 activos")
- Progreso promedio de la clase (barra de progreso + porcentaje)
- Última actividad registrada (timestamp relativo: "Hace 2 horas")
- Indicadores de estado:
  - 🟢 Verde: Clase con buen rendimiento (>80% promedio)
  - 🟡 Amarillo: Requiere atención (60-80% promedio)
  - 🔴 Rojo: Intervención urgente (<60% promedio)
- Acceso rápido: [Ver Detalle] [Asignar Tarea] [Mensajes]
- Límite de 6 clases visibles, resto en "Ver todas las clases"

### CA-03: Estadísticas Clave (KPIs)
**Dado** que el profesor visualiza el dashboard
**Cuando** se cargan las estadísticas
**Entonces** debe ver widgets de KPIs mostrando:

**Estudiantes Activos**
- Número total de estudiantes bajo su supervisión
- Porcentaje de estudiantes activos hoy
- Comparación con semana anterior (↑ +5% / ↓ -2%)
- Gráfico de línea de actividad últimos 7 días

**Rendimiento Promedio**
- Puntuación promedio de todas las clases (0-100)
- Distribución: Excelente (>90), Bueno (70-90), Regular (50-70), Bajo (<50)
- Tendencia: gráfico de barras últimas 4 semanas
- Comparación con promedio institucional

**Actividades Completadas**
- Total de actividades completadas esta semana
- Tasa de completación promedio (%)
- Actividades con mayor dificultad (menor tasa de éxito)
- Tiempo promedio de completación

**Alertas Pendientes**
- Número de estudiantes que requieren atención
- Categorías: Bajo rendimiento, Inactividad, Tareas atrasadas
- Prioridad: Crítica (rojo), Media (amarillo), Baja (azul)
- Acceso directo a lista de alertas

### CA-04: Estudiantes Destacados y En Riesgo
**Dado** que existen estudiantes con rendimiento notable
**Cuando** el profesor visualiza la sección
**Entonces** debe ver dos listas paralelas:

**Top Performers (Destacados)**
- Top 5 estudiantes con mejor rendimiento esta semana
- Avatar, nombre, puntuación, racha de días activos
- Badge de reconocimiento (🏆, ⭐, 🔥)
- Botón [Enviar Felicitación] para reconocimiento directo
- Indicador de mejora reciente (↑ +15 puntos)

**At Risk (En Riesgo)**
- 5 estudiantes con mayor necesidad de intervención
- Avatar, nombre, última conexión, problemas detectados
- Indicadores: "7 días inactivo", "3 tareas atrasadas", "Bajo 40% promedio"
- Botones de acción rápida:
  - [Enviar Mensaje]
  - [Programar Tutoría]
  - [Contactar Tutor/Padre]
  - [Asignar Apoyo]
- Sistema de priorización automática basado en algoritmo

### CA-05: Calendario y Próximas Actividades
**Dado** que el profesor tiene actividades programadas
**Cuando** visualiza el calendario integrado
**Entonces** debe ver:
- Vista mensual compacta con días destacados
- Eventos codificados por color:
  - Azul: Clases programadas
  - Verde: Evaluaciones/exámenes
  - Naranja: Entregas de tareas
  - Morado: Reuniones/juntas
- Lista de "Próximos 7 días" con:
  - Fecha, hora, tipo de actividad
  - Clase asociada
  - Número de estudiantes afectados
  - Botones: [Ver Detalles] [Editar] [Cancelar]
- Integración con Google Calendar / Outlook (opcional)
- Notificaciones 24h antes de eventos importantes

### CA-06: Analíticas Visuales Rápidas
**Dado** que el profesor necesita insights visuales
**Cuando** visualiza la sección de analytics
**Entonces** debe ver gráficos interactivos:

**Distribución de Calificaciones**
- Gráfico de barras con rangos: 0-50, 51-70, 71-85, 86-100
- Por clase seleccionada o todas
- Filtros: Por módulo, por mecánica, por fecha

**Progreso de Contenido**
- Gráfico de embudo mostrando:
  - Estudiantes que iniciaron módulo
  - Estudiantes en progreso
  - Estudiantes que completaron
  - Estudiantes con certificación
- Tasa de abandono por módulo

**Engagement en el Tiempo**
- Gráfico de línea de actividad diaria
- Horas pico de conexión
- Días de mayor/menor actividad
- Comparación semanal

**Mecánicas Más Usadas**
- Gráfico de dona mostrando distribución de uso
- Top 5 mecánicas favoritas de estudiantes
- Tiempo promedio por mecánica
- Tasa de éxito por mecánica

### CA-07: Acciones Rápidas
**Dado** que el profesor necesita realizar tareas comunes
**Cuando** accede al panel de acciones rápidas
**Entonces** debe tener acceso a:
- [📝 Crear Tarea] → Modal de creación rápida de asignación
- [📊 Ver Reportes] → Acceso a reportes completos
- [💬 Enviar Anuncio] → Mensaje grupal a clase seleccionada
- [👥 Gestionar Grupos] → Crear/editar grupos de trabajo
- [📚 Asignar Contenido] → Asignar módulos/actividades
- [🎯 Crear Evaluación] → Diseñar examen o quiz
- [📥 Descargar Datos] → Exportar calificaciones/reportes
- [⚙️ Configuración] → Ajustes de clase y preferencias
Cada acción debe abrirse en modal o redirigir a página específica

### CA-08: Notificaciones y Alertas Inteligentes
**Dado** que ocurren eventos importantes en las clases
**Cuando** el profesor revisa notificaciones
**Entonces** debe ver:
- Centro de notificaciones con categorías:
  - 🔴 Críticas: Estudiante inactivo 7+ días, bajo rendimiento crítico
  - 🟡 Importantes: Tareas sin entregar, consultas de estudiantes
  - 🔵 Informativas: Logros de estudiantes, completación de actividades
- Por cada notificación:
  - Timestamp relativo ("Hace 2 horas")
  - Descripción contextual
  - Estudiante o clase afectada
  - Acciones sugeridas con botones directos
- Marcar como leída / Archivar / Resolver
- Filtros: Por tipo, por clase, por fecha, por prioridad
- Configuración de preferencias de notificación

### CA-09: Búsqueda Global y Filtros
**Dado** que el profesor busca información específica
**Cuando** usa el buscador global
**Entonces** debe poder:
- Buscar estudiantes por nombre, apellido, ID
- Buscar clases por nombre, código
- Buscar actividades por título, módulo
- Buscar contenido educativo
- Resultados categorizados con iconos distintivos
- Autocompletado inteligente con sugerencias
- Historial de búsquedas recientes
- Resultados ordenados por relevancia
- Acceso directo desde cualquier resultado

### CA-10: Personalización del Dashboard
**Dado** que cada profesor tiene preferencias distintas
**Cuando** configura su dashboard
**Entonces** debe poder:
- Reorganizar widgets mediante drag & drop
- Mostrar/ocultar secciones según necesidad
- Cambiar tamaño de widgets (1x1, 2x1, 2x2)
- Elegir tema visual: Claro, Oscuro, Auto
- Configurar clase por defecto al cargar
- Establecer métricas favoritas en KPIs
- Guardar layouts personalizados con nombre
- Restaurar layout por defecto
- Exportar/importar configuración
- Configuración sincronizada entre dispositivos

---

## Notas Técnicas

### Frontend Components

#### Estructura de Archivos
```
src/pages/teacher/
├── TeacherDashboardPage.tsx       # Main dashboard container
├── components/
│   ├── DashboardHeader.tsx        # Header with profile and nav
│   ├── ClassSummaryCards.tsx      # Active classes overview
│   ├── KPIWidgets.tsx             # Key metrics widgets
│   ├── StudentsSpotlight.tsx      # Top performers & at-risk
│   ├── CalendarWidget.tsx         # Events and schedule
│   ├── AnalyticsCharts.tsx        # Visual analytics
│   ├── QuickActions.tsx           # Fast access buttons
│   ├── NotificationsCenter.tsx    # Alerts and notifications
│   ├── GlobalSearch.tsx           # Search functionality
│   └── DashboardCustomizer.tsx    # Layout personalization
```

#### TypeScript Interfaces
```typescript
interface TeacherDashboard {
  teacher: TeacherProfile;
  classes: ClassSummary[];
  kpis: DashboardKPIs;
  students: {
    topPerformers: Student[];
    atRisk: Student[];
  };
  calendar: UpcomingEvent[];
  analytics: AnalyticsData;
  notifications: Notification[];
  preferences: DashboardPreferences;
}

interface TeacherProfile {
  id: string;
  name: string;
  avatar: string;
  institution: string;
  role: 'teacher' | 'coordinator' | 'admin';
  email: string;
  subjects: string[];
  totalClasses: number;
  totalStudents: number;
}

interface ClassSummary {
  id: string;
  name: string;
  subject: string;
  grade: string;
  studentsActive: number;
  studentsTotal: number;
  averageProgress: number;
  averageScore: number;
  status: 'excellent' | 'good' | 'needs_attention' | 'critical';
  lastActivity: Date;
  upcomingTasks: number;
}

interface DashboardKPIs {
  activeStudents: {
    total: number;
    activeToday: number;
    percentageActive: number;
    trend: number;                     // +5% or -2%
    chartData: ChartDataPoint[];
  };

  averagePerformance: {
    overall: number;                   // 0-100
    distribution: {
      excellent: number;               // >90
      good: number;                    // 70-90
      regular: number;                 // 50-70
      low: number;                     // <50
    };
    trend: ChartDataPoint[];
    institutionalAverage?: number;
  };

  activitiesCompleted: {
    thisWeek: number;
    completionRate: number;            // Percentage
    mostDifficult: Activity[];
    averageTime: number;               // Minutes
  };

  pendingAlerts: {
    total: number;
    critical: number;
    medium: number;
    low: number;
    categories: {
      lowPerformance: number;
      inactivity: number;
      lateTasks: number;
    };
  };
}

interface Student {
  id: string;
  name: string;
  avatar: string;
  classId: string;
  className: string;

  // Performance metrics
  score: number;                       // 0-100
  progress: number;                    // 0-100%
  streak: number;                      // Days active
  lastConnection: Date;

  // Risk indicators
  isAtRisk: boolean;
  riskFactors: string[];               // ["7 días inactivo", "3 tareas atrasadas"]
  riskLevel: 'critical' | 'medium' | 'low';

  // Trend
  trend: 'improving' | 'stable' | 'declining';
  trendValue: number;                  // +15 or -10
}

interface UpcomingEvent {
  id: string;
  type: 'class' | 'exam' | 'deadline' | 'meeting';
  title: string;
  description: string;
  date: Date;
  duration: number;                    // Minutes
  classId?: string;
  studentsAffected: number;
  color: string;
  reminders: Date[];
}

interface AnalyticsData {
  gradeDistribution: {
    range: string;                     // "0-50"
    count: number;
    percentage: number;
  }[];

  contentProgress: {
    started: number;
    inProgress: number;
    completed: number;
    certified: number;
    dropoutRate: number;
  };

  engagementOverTime: ChartDataPoint[];

  mostUsedMechanics: {
    mechanic: string;
    usageCount: number;
    averageTime: number;
    successRate: number;
  }[];
}

interface Notification {
  id: string;
  type: 'critical' | 'important' | 'info';
  category: 'performance' | 'activity' | 'task' | 'achievement' | 'system';
  title: string;
  message: string;
  timestamp: Date;
  read: boolean;
  actionable: boolean;
  actions?: NotificationAction[];
  relatedEntity?: {
    type: 'student' | 'class' | 'activity';
    id: string;
    name: string;
  };
}

interface NotificationAction {
  label: string;
  action: () => void;
  type: 'primary' | 'secondary';
}

interface DashboardPreferences {
  layout: WidgetLayout[];
  defaultClass?: string;
  theme: 'light' | 'dark' | 'auto';
  favoriteMetrics: string[];
  notificationSettings: {
    email: boolean;
    push: boolean;
    categories: string[];
  };
}

interface WidgetLayout {
  id: string;
  component: string;
  position: { x: number; y: number };
  size: { w: number; h: number };
  visible: boolean;
}
```

#### State Management (Zustand)
```typescript
interface TeacherDashboardStore {
  // State
  dashboard: TeacherDashboard | null;
  selectedClass: string | null;
  loading: boolean;
  error: string | null;

  // Actions
  fetchDashboard: (teacherId: string) => Promise<void>;
  selectClass: (classId: string) => void;
  refreshKPIs: () => Promise<void>;
  updatePreferences: (prefs: Partial<DashboardPreferences>) => Promise<void>;
  markNotificationRead: (notificationId: string) => Promise<void>;
  dismissAlert: (alertId: string) => Promise<void>;

  // Real-time updates
  subscribeToUpdates: (teacherId: string) => void;
  unsubscribeFromUpdates: () => void;
}
```

### Backend API Endpoints

```typescript
// GET /api/teacher/dashboard/:teacherId
// Main dashboard data
Response: {
  dashboard: TeacherDashboard;
  lastUpdated: Date;
}

// GET /api/teacher/classes/:teacherId
// All classes with summary
Response: {
  classes: ClassSummary[];
  total: number;
}

// GET /api/teacher/kpis/:teacherId
// Key performance indicators
Query: {
  classId?: string;              // Filter by class
  dateRange?: string;            // 'week', 'month', 'semester'
}
Response: {
  kpis: DashboardKPIs;
  comparisonData?: any;
}

// GET /api/teacher/students/spotlight/:teacherId
// Top performers and at-risk students
Query: {
  classId?: string;
  limit?: number;
}
Response: {
  topPerformers: Student[];
  atRisk: Student[];
  algorithm: string;             // Algorithm used for ranking
}

// GET /api/teacher/calendar/:teacherId
// Upcoming events
Query: {
  days?: number;                 // Default 7
  classId?: string;
}
Response: {
  events: UpcomingEvent[];
  conflicts: Event[];            // Overlapping events
}

// GET /api/teacher/analytics/:teacherId
// Visual analytics data
Query: {
  classId?: string;
  metrics: string[];             // Specific metrics to fetch
  granularity: 'day' | 'week' | 'month';
}
Response: {
  analytics: AnalyticsData;
  insights: AIInsight[];         // AI-generated insights
}

// GET /api/teacher/notifications/:teacherId
// Notifications and alerts
Query: {
  unreadOnly?: boolean;
  type?: string;
  limit?: number;
}
Response: {
  notifications: Notification[];
  unreadCount: number;
  criticalCount: number;
}

// PUT /api/teacher/preferences/:teacherId
// Update dashboard preferences
Request: {
  preferences: Partial<DashboardPreferences>;
}
Response: {
  success: boolean;
  preferences: DashboardPreferences;
}

// POST /api/teacher/actions/quick
// Execute quick actions
Request: {
  action: 'send_message' | 'assign_task' | 'create_announcement' | 'schedule_meeting';
  targetId: string;              // Student ID, Class ID, etc.
  payload: any;
}
Response: {
  success: boolean;
  result: any;
}

// WebSocket: /ws/teacher/:teacherId
// Real-time updates
Events: {
  'student.connected': Student;
  'activity.completed': Activity;
  'alert.created': Notification;
  'kpi.updated': DashboardKPIs;
}
```

### Database Queries (Optimized)

```sql
-- Dashboard summary query (single complex query for performance)
WITH class_stats AS (
  SELECT
    c.id,
    c.name,
    COUNT(DISTINCT e.user_id) as students_total,
    COUNT(DISTINCT CASE WHEN u.last_activity > NOW() - INTERVAL '1 day' THEN e.user_id END) as students_active,
    AVG(up.progress_percentage) as average_progress,
    AVG(up.score) as average_score,
    MAX(ua.created_at) as last_activity
  FROM classes c
  LEFT JOIN enrollments e ON c.id = e.class_id
  LEFT JOIN users u ON e.user_id = u.id
  LEFT JOIN user_progress up ON e.user_id = up.user_id
  LEFT JOIN user_activities ua ON e.user_id = ua.user_id AND ua.class_id = c.id
  WHERE c.teacher_id = $1
  GROUP BY c.id, c.name
),
at_risk_students AS (
  SELECT
    u.id,
    u.name,
    u.avatar_url,
    e.class_id,
    up.score,
    up.progress_percentage,
    u.last_activity,
    CASE
      WHEN u.last_activity < NOW() - INTERVAL '7 days' THEN 'Inactivo 7+ días'
      WHEN up.score < 40 THEN 'Bajo rendimiento (<40%)'
      WHEN (SELECT COUNT(*) FROM tasks t WHERE t.user_id = u.id AND t.due_date < NOW() AND t.status != 'completed') > 2 THEN 'Tareas atrasadas'
      ELSE 'Requiere atención'
    END as risk_factor
  FROM users u
  JOIN enrollments e ON u.id = e.user_id
  JOIN user_progress up ON u.id = up.user_id
  WHERE e.class_id IN (SELECT id FROM classes WHERE teacher_id = $1)
    AND (
      u.last_activity < NOW() - INTERVAL '7 days'
      OR up.score < 50
      OR (SELECT COUNT(*) FROM tasks t WHERE t.user_id = u.id AND t.due_date < NOW() AND t.status != 'completed') > 0
    )
  ORDER BY
    CASE
      WHEN u.last_activity < NOW() - INTERVAL '7 days' THEN 1
      WHEN up.score < 40 THEN 2
      ELSE 3
    END,
    up.score ASC
  LIMIT 5
),
top_performers AS (
  SELECT
    u.id,
    u.name,
    u.avatar_url,
    e.class_id,
    up.score,
    up.progress_percentage,
    u.streak_days,
    up.score - LAG(up.score) OVER (PARTITION BY u.id ORDER BY up.updated_at) as score_improvement
  FROM users u
  JOIN enrollments e ON u.id = e.user_id
  JOIN user_progress up ON u.id = up.user_id
  WHERE e.class_id IN (SELECT id FROM classes WHERE teacher_id = $1)
  ORDER BY up.score DESC, u.streak_days DESC
  LIMIT 5
)
SELECT
  json_build_object(
    'classes', (SELECT json_agg(row_to_json(cs)) FROM class_stats cs),
    'atRiskStudents', (SELECT json_agg(row_to_json(ars)) FROM at_risk_students ars),
    'topPerformers', (SELECT json_agg(row_to_json(tp)) FROM top_performers tp)
  ) as dashboard_data;
```

### Real-Time Updates (WebSocket)

```typescript
// WebSocket connection for real-time updates
class TeacherDashboardWebSocket {
  private ws: WebSocket;
  private reconnectAttempts = 0;

  connect(teacherId: string) {
    this.ws = new WebSocket(`wss://api.gamilit.com/ws/teacher/${teacherId}`);

    this.ws.onmessage = (event) => {
      const message = JSON.parse(event.data);

      switch (message.type) {
        case 'student.connected':
          this.handleStudentConnected(message.data);
          break;
        case 'activity.completed':
          this.handleActivityCompleted(message.data);
          break;
        case 'alert.created':
          this.handleNewAlert(message.data);
          break;
        case 'kpi.updated':
          this.handleKPIUpdate(message.data);
          break;
      }
    };

    this.ws.onclose = () => {
      // Reconnect with exponential backoff
      const delay = Math.min(1000 * Math.pow(2, this.reconnectAttempts), 30000);
      setTimeout(() => this.connect(teacherId), delay);
      this.reconnectAttempts++;
    };
  }

  private handleStudentConnected(student: Student) {
    // Update active students count
    dashboardStore.incrementActiveStudents();

    // Show notification if configured
    if (notificationSettings.studentActivity) {
      showToast(`${student.name} se ha conectado`, 'info');
    }
  }

  private handleActivityCompleted(activity: Activity) {
    // Update completion metrics
    dashboardStore.updateActivityMetrics(activity);

    // Check if student needs recognition
    if (activity.score > 95) {
      showNotification({
        type: 'info',
        title: 'Excelente desempeño',
        message: `${activity.studentName} obtuvo ${activity.score}% en ${activity.name}`,
        actions: [
          { label: 'Felicitar', action: () => sendCongratulations(activity.studentId) }
        ]
      });
    }
  }

  private handleNewAlert(alert: Notification) {
    // Add to notifications center
    dashboardStore.addNotification(alert);

    // Show toast for critical alerts
    if (alert.type === 'critical') {
      showToast(alert.message, 'error', {
        duration: 10000,
        action: { label: 'Ver', onClick: () => openAlert(alert.id) }
      });
    }
  }

  private handleKPIUpdate(kpis: DashboardKPIs) {
    // Update KPI widgets
    dashboardStore.updateKPIs(kpis);
  }
}
```

### Caching Strategy

```typescript
// Multi-layer caching for optimal performance
class DashboardCacheService {
  // Redis cache for expensive queries
  async getCachedDashboard(teacherId: string): Promise<TeacherDashboard | null> {
    const cacheKey = `teacher:dashboard:${teacherId}`;
    const cached = await redis.get(cacheKey);

    if (cached) {
      return JSON.parse(cached);
    }

    // Fetch from DB if not in cache
    const dashboard = await this.fetchDashboardFromDB(teacherId);

    // Cache for 5 minutes
    await redis.setex(cacheKey, 300, JSON.stringify(dashboard));

    return dashboard;
  }

  // Invalidate cache on relevant changes
  async invalidateCache(teacherId: string, scope: 'full' | 'kpis' | 'classes' | 'students') {
    const patterns = {
      full: `teacher:dashboard:${teacherId}*`,
      kpis: `teacher:kpis:${teacherId}`,
      classes: `teacher:classes:${teacherId}`,
      students: `teacher:students:${teacherId}*`
    };

    const keys = await redis.keys(patterns[scope]);
    if (keys.length > 0) {
      await redis.del(...keys);
    }
  }

  // Prefetch related data
  async prefetchRelatedData(teacherId: string) {
    // Prefetch in background for faster subsequent requests
    const promises = [
      this.getCachedDashboard(teacherId),
      this.getCachedKPIs(teacherId),
      this.getCachedNotifications(teacherId),
      this.getCachedCalendar(teacherId)
    ];

    await Promise.all(promises);
  }
}
```

---

## Mockups y Diseño

### Vista Principal - Desktop (Continued in next message due to length)
```
┌────────────────────────────────────────────────────────────────────────────────────┐
│ [≡] GAMILIT TEACHER                        🔔(3) ⚙️ [Prof. Ana García] [👤▼]      │
├────────────────────────────────────────────────────────────────────────────────────┤
│ [Dashboard] [Clases] [Estudiantes] [Analytics] [Contenido] [Calificaciones]       │
├────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                      │
│ 🌅 Buenos días, Prof. García        [Clase: 3° Sec A - Ciencias ▼]  📅 Lun 28 Oct│
│                                                                                      │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│ 📊 RESUMEN GENERAL                                                                  │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│                                                                                      │
│ ┌─────────────────┐ ┌─────────────────┐ ┌─────────────────┐ ┌─────────────────┐ │
│ │ 👥 ESTUDIANTES  │ │ 📈 RENDIMIENTO  │ │ ✅ ACTIVIDADES  │ │ ⚠️ ALERTAS      │ │
│ │ ACTIVOS         │ │ PROMEDIO        │ │ COMPLETADAS     │ │ PENDIENTES      │ │
│ │                 │ │                 │ │                 │ │                 │ │
│ │    142/160      │ │      82%        │ │      247        │ │       8         │ │
│ │    (89%)        │ │   [▲ +3.5%]    │ │   Esta semana   │ │   [3 críticas]  │ │
│ │                 │ │                 │ │                 │ │                 │ │
│ │ [📊 Gráfico]    │ │ [📊 Distribuc.] │ │ [📊 Por día]    │ │ [Ver Detalles]  │ │
│ └─────────────────┘ └─────────────────┘ └─────────────────┘ └─────────────────┘ │
│                                                                                      │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│ 📚 MIS CLASES (6)                                                   [Ver todas →]  │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│                                                                                      │
│ ┌────────────────────────┐ ┌────────────────────────┐ ┌────────────────────────┐│
│ │ 🟢 3° Sec A - Ciencias │ │ 🟡 2° Sec B - Ciencias │ │ 🟢 1° Sec A - Ciencias ││
│ │ 28/30 activos          │ │ 25/28 activos          │ │ 30/30 activos          ││
│ │ ████████████ 85%       │ │ ████████░░░ 72%        │ │ ████████████ 88%       ││
│ │ Última act: Hace 1h    │ │ Última act: Hace 3h    │ │ Última act: Hace 30min ││
│ │ [Ver][Asignar][Mensaj] │ │ [Ver][Asignar][Mensaj] │ │ [Ver][Asignar][Mensaj] ││
│ └────────────────────────┘ └────────────────────────┘ └────────────────────────┘│
│                                                                                      │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│ 👥 ESTUDIANTES                                                                      │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│                                                                                      │
│ ⭐ TOP PERFORMERS                    │  ⚠️ REQUIEREN ATENCIÓN                     │
│                                      │                                             │
│ 1. 🏆 María González - 96pts 🔥15   │  1. 🔴 Carlos Ruiz - Inactivo 8 días       │
│    [Enviar Felicitación]            │     [Mensaje][Tutoría][Contactar Padre]    │
│                                      │                                             │
│ 2. ⭐ Juan Pérez - 94pts 🔥12       │  2. 🟡 Ana Torres - 3 tareas atrasadas     │
│    [Enviar Felicitación]            │     [Mensaje][Asignar Apoyo]               │
│                                      │                                             │
│ 3. ⭐ Sofía Martínez - 92pts 🔥10   │  3. 🟡 Luis Hernández - Bajo 38%           │
│    [Enviar Felicitación]            │     [Mensaje][Tutoría][Ver Progreso]       │
│                                      │                                             │
│ [Ver todos los destacados]          │  [Ver todos los casos]                     │
│                                                                                      │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│ 📅 CALENDARIO Y PRÓXIMAS ACTIVIDADES                                                │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│                                                                                      │
│ [Mini Calendario]        │  PRÓXIMOS 7 DÍAS:                                       │
│  L  M  M  J  V  S  D     │  • Hoy 10:00 - Clase 3° Sec A (28 estudiantes)         │
│              1  2  3     │  • Mañ 09:00 - Examen Módulo 2 (60 estudiantes)        │
│  4  5  6  7  8  9 10     │  • Mié 14:00 - Entrega Tarea Crucigrama (28)           │
│ 11 12 13 14 15 16 17     │  • Jue 11:00 - Reunión Coordinación                    │
│ 18 19 20 21 22 23 24     │  • Vie 15:00 - Cierre Módulo 1 (85 estudiantes)        │
│ 25 26 27[28]29 30 31     │  [Ver calendario completo]                             │
│                                                                                      │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│ ⚡ ACCIONES RÁPIDAS                                                                 │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│                                                                                      │
│ [📝 Crear Tarea] [📊 Ver Reportes] [💬 Enviar Anuncio] [👥 Gestionar Grupos]     │
│ [📚 Asignar Contenido] [🎯 Crear Evaluación] [📥 Descargar Datos] [⚙️ Config]    │
│                                                                                      │
└────────────────────────────────────────────────────────────────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Componente `TeacherDashboardPage.tsx` implementado
- [ ] Widgets de KPIs con datos en tiempo real
- [ ] Sección de clases activas funcional
- [ ] Spotlight de estudiantes (top/at-risk)
- [ ] Calendario integrado con eventos
- [ ] Analytics visuales con gráficos interactivos
- [ ] Centro de notificaciones completo
- [ ] Panel de acciones rápidas
- [ ] Búsqueda global implementada
- [ ] Sistema de personalización con drag & drop
- [ ] Diseño responsive (desktop priority)
- [ ] WebSocket para updates en tiempo real

### Backend
- [ ] API endpoints implementados
- [ ] Queries optimizadas para dashboard
- [ ] Sistema de caching con Redis
- [ ] WebSocket server configurado
- [ ] Algoritmo de detección de estudiantes at-risk
- [ ] Sistema de notificaciones inteligentes
- [ ] Agregación de analytics
- [ ] Gestión de preferencias de usuario

### Testing
- [ ] Tests unitarios (>80% cobertura)
- [ ] Tests de integración API
- [ ] Tests E2E de flujos principales
- [ ] Tests de performance (carga de dashboard <2s)
- [ ] Tests de WebSocket
- [ ] Tests de regresión visual
- [ ] Tests de accesibilidad WCAG 2.1 AA

### Documentación
- [ ] README de Teacher Dashboard
- [ ] API documentation (Swagger)
- [ ] Guía de uso para profesores
- [ ] Documentación de algoritmos de analytics
- [ ] Guía de personalización

### QA
- [ ] Code review aprobado
- [ ] Testing en navegadores
- [ ] Testing en diferentes resoluciones
- [ ] Validación UX con profesores
- [ ] Performance: Lighthouse >90
- [ ] Sin bugs críticos

### Deploy
- [ ] Deploy a staging
- [ ] Testing con datos reales
- [ ] Deploy a producción
- [ ] Monitoreo configurado
- [ ] Alertas de performance

---

## Dependencias

### Depende de (Bloqueantes)
- **US-001-01**: Sistema de Autenticación - Roles de profesor
- **US-005-09**: ClassManagementPage - Datos de clases
- **US-005-10**: StudentAnalyticsPage - Datos de analytics
- **EPIC-003**: Mecánicas Educativas - Datos de actividades

### Bloquea a (Posteriores)
- **US-005-09**: ClassManagementPage - Navegación desde dashboard
- **US-005-10**: StudentAnalyticsPage - Navegación desde dashboard
- **US-005-11**: ContentCreatorPage - Acceso desde acciones rápidas
- **US-005-12**: GradebookPage - Navegación desde dashboard

### Relacionadas
- Todas las páginas del Teacher Suite

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Dashboard lento con muchos datos | Alta | Alto | Caching agresivo, paginación, queries optimizadas, lazy loading |
| Complejidad UI abrumadora | Media | Medio | Personalización, onboarding guiado, tour interactivo |
| Datos desactualizados | Media | Alto | WebSocket para updates en tiempo real, refresh automático |
| Algoritmo at-risk con falsos positivos | Media | Medio | Ajuste de parámetros, feedback de profesores, ML iterativo |
| Performance de queries complejas | Alta | Alto | Índices DB, materialized views, denormalización estratégica |

---

## Estimación Detallada

### Desglose de Tareas (13 SP = 2.5 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseño UX/UI completo | 10h | UX Designer |
| Componentes de widgets | 12h | Frontend Dev |
| Sistema de KPIs | 10h | Frontend + Backend |
| Analytics visuales | 8h | Frontend Dev |
| Algoritmo at-risk students | 10h | Backend Dev + Data Scientist |
| API endpoints | 12h | Backend Dev |
| WebSocket real-time | 10h | Backend Dev |
| Queries optimizadas | 8h | Backend Dev |
| Caching con Redis | 6h | Backend Dev |
| Sistema de notificaciones | 8h | Fullstack |
| Personalización dashboard | 8h | Frontend Dev |
| Testing | 12h | QA + Devs |
| Documentación | 6h | Tech Lead |
| **TOTAL** | **120h** | **~2.5 días (equipo de 8)** |

---

## Tags

#teacher-dashboard #analytics #kpis #teacher-interface #real-time #websocket #notifications #student-monitoring #react #typescript #pending #phase3

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente
**Versión**: 1.0
