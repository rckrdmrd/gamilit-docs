# Teacher Application UI - Frontend Documentation

**Proyecto:** GAMILIT Platform v2
**Fecha de Creación:** 2025-10-28
**Versión:** 2.0
**Estado:** Activo - En Desarrollo

---

## Índice

1. [Overview & Objectives](#1-overview--objectives)
2. [Dashboard Components](#2-dashboard-components)
3. [Monitoring Features](#3-monitoring-features)
4. [Content Management](#4-content-management)
5. [Analytics & Reporting](#5-analytics--reporting)
6. [Student Management](#6-student-management)
7. [Communication Tools](#7-communication-tools)
8. [State Management Integration](#8-state-management-integration)
9. [Best Practices](#9-best-practices)

---

## 1. Overview & Objectives

### 1.1 Purpose

La **Teacher Application** es una interfaz completa diseñada para que los docentes gestionen sus aulas virtuales, monitoreen el progreso de estudiantes, creen asignaciones, visualicen analíticas avanzadas y se comuniquen efectivamente con estudiantes y padres.

**Objetivos principales:**
- Proporcionar una vista consolidada del rendimiento del aula
- Facilitar la creación y gestión de asignaciones educativas
- Ofrecer herramientas de monitoreo en tiempo real
- Generar reportes y analíticas accionables
- Mejorar la comunicación entre docentes, estudiantes y padres
- Identificar estudiantes en riesgo de manera proactiva

### 1.2 Target Users

**Usuarios principales:**
- **Docentes de Educación Básica:** Profesores que enseñan a estudiantes de 8-12 años
- **Coordinadores Académicos:** Personal que supervisa múltiples aulas
- **Tutores:** Educadores que dan seguimiento personalizado

**Características del usuario:**
- Familiaridad básica con tecnología educativa
- Necesitan interfaces intuitivas y rápidas
- Requieren información accionable, no solo datos
- Valoran la automatización de tareas repetitivas

### 1.3 Key Features

#### Gestión de Aulas
- Crear y administrar múltiples aulas virtuales
- Asignar estudiantes a aulas específicas
- Configurar perfiles de aula (grado, materia, capacidad)
- Ver estadísticas agregadas por aula

#### Monitoreo en Tiempo Real
- Visualización del estado actual de cada estudiante (activo/inactivo/offline)
- Seguimiento de actividad en vivo durante sesiones
- Alertas automáticas de estudiantes que necesitan intervención
- Histórico de actividad y progreso

#### Creación de Contenido
- Asistente paso a paso para crear asignaciones
- Selección de ejercicios del catálogo GAMILIT
- Configuración de fechas límite y intentos permitidos
- Personalización de puntos y power-ups

#### Analíticas Avanzadas
- Dashboards con métricas clave de rendimiento
- Visualización de tendencias temporales
- Comparativas entre estudiantes y grupos
- Predicciones de riesgo de abandono

#### Comunicación
- Mensajería con estudiantes y padres
- Plantillas de mensajes predefinidas
- Notificaciones automáticas de eventos importantes
- Compartir recursos entre docentes

### 1.4 Technical Stack

```typescript
// Core Technologies
- React 18.x
- TypeScript 5.x
- Vite (Build Tool)
- React Router v6 (Navigation)

// UI Components
- Tailwind CSS (Styling)
- Lucide React (Icons)
- Framer Motion (Animations)

// State Management
- Zustand (Global State)
- React Query / TanStack Query (Server State)
- Context API (Local/Theme State)

// Data Visualization
- Recharts / Chart.js
- Custom D3.js components

// Form Handling
- React Hook Form
- Zod (Validation)

// API Communication
- Axios (HTTP Client)
- Custom API Client wrapper
```

### 1.5 Architecture Overview

```
/src/apps/teacher/
├── components/          # Feature-specific components
│   ├── dashboard/      # Dashboard widgets and cards
│   ├── monitoring/     # Real-time monitoring components
│   ├── assignments/    # Assignment creation and management
│   ├── analytics/      # Charts and analytics displays
│   ├── alerts/         # Alert cards and intervention panels
│   ├── reports/        # Report generation components
│   └── collaboration/  # Communication components
├── pages/              # Page-level components (routes)
├── layouts/            # Layout wrappers
├── hooks/              # Custom React hooks
├── types/              # TypeScript type definitions
├── utils/              # Utility functions
└── index.ts            # Entry point
```

---

## 2. Dashboard Components

### 2.1 TeacherDashboard (Main Page)

El componente principal que actúa como hub central de la aplicación.

**Ubicación:** `/src/apps/teacher/pages/TeacherDashboard.tsx`

**Responsabilidades:**
- Renderizar vista general con estadísticas clave
- Gestionar navegación entre tabs (Overview, Monitoring, Assignments, etc.)
- Coordinar comunicación entre sub-componentes
- Manejar estado de UI (tabs activos, modales)

**Estructura del Componente:**

```typescript
interface TeacherDashboardProps {
  // Props opcionales, usa defaults internos
}

type TabType =
  | 'overview'
  | 'monitoring'
  | 'assignments'
  | 'progress'
  | 'alerts'
  | 'analytics'
  | 'insights'
  | 'reports'
  | 'communication'
  | 'resources';

export default function TeacherDashboard() {
  const [activeTab, setActiveTab] = useState<TabType>('overview');
  const classroomId = 'classroom-1'; // TODO: Get from context/params

  // Mock data - replace with real API calls
  const stats: TeacherDashboardStats = {
    total_students: 25,
    active_students: 18,
    total_assignments: 12,
    pending_alerts: 4,
    average_class_score: 78.5,
    completion_rate: 65.3,
    engagement_rate: 72.0,
  };

  return (
    <div className="min-h-screen bg-gradient-to-br from-detective-bg to-detective-bg-secondary">
      <main className="detective-container py-8">
        {/* Welcome Section */}
        <div className="mb-8">
          <h1 className="text-4xl font-bold text-detective-text mb-2">
            Dashboard del Profesor
          </h1>
          <p className="text-detective-text-secondary">
            Gestiona tu aula, monitorea estudiantes y genera analíticas avanzadas
          </p>
        </div>

        {/* Navigation Tabs */}
        <NavigationTabs activeTab={activeTab} onChange={setActiveTab} />

        {/* Dynamic Content Based on Active Tab */}
        {activeTab === 'overview' && <OverviewTab stats={stats} />}
        {activeTab === 'monitoring' && <StudentMonitoringPanel classroomId={classroomId} />}
        {activeTab === 'assignments' && <AssignmentCreator classroomId={classroomId} />}
        {/* ... other tabs */}
      </main>
    </div>
  );
}
```

**Features Implementadas:**

1. **Stats Grid:** Muestra métricas clave en tarjetas visuales
   - Total de estudiantes (activos/total)
   - Score promedio de la clase
   - Tasa de completitud de ejercicios
   - Alertas pendientes que requieren atención

2. **Quick Actions:** Botones de acceso rápido
   - Ver Estudiantes (navega a tab monitoring)
   - Nueva Asignación (navega a tab assignments)
   - Ver Alertas (navega a tab alerts)
   - Generar Reporte (navega a tab reports)

3. **Recent Activity Preview:** Feed de actividad reciente
   - Ejercicios completados recientemente
   - Nuevas alertas generadas
   - Badges desbloqueados por estudiantes

4. **Upcoming Deadlines:** Próximas fechas límite
   - Asignaciones por vencer
   - Número de estudiantes que han completado
   - Días restantes hasta la fecha límite

### 2.2 ClassroomOverview

**Ubicación:** Integrado en el tab 'overview' de TeacherDashboard

**Purpose:** Proporcionar una vista rápida del estado general del aula.

**Datos Mostrados:**

```typescript
interface TeacherDashboardStats {
  total_students: number;        // Total enrolled students
  active_students: number;       // Currently active/online
  total_assignments: number;     // Assignments created
  pending_alerts: number;        // Alerts requiring attention
  average_class_score: number;   // Overall class performance
  completion_rate: number;       // % exercises completed
  engagement_rate: number;       // % students engaged
}
```

**Ejemplo de Uso:**

```typescript
// Stats Grid Component
<div className="grid grid-cols-1 md:grid-cols-4 gap-6">
  {/* Students Card */}
  <DetectiveCard hoverable={false}>
    <div className="flex items-center justify-between">
      <div>
        <p className="text-sm text-detective-text-secondary mb-1">
          Estudiantes
        </p>
        <p className="text-3xl font-bold text-detective-text">
          {stats.active_students}/{stats.total_students}
        </p>
        <p className="text-xs text-detective-text-secondary mt-1">
          Activos hoy
        </p>
      </div>
      <Users className="w-10 h-10 text-detective-orange" />
    </div>
  </DetectiveCard>

  {/* Average Score Card */}
  <DetectiveCard hoverable={false}>
    <div className="flex items-center justify-between">
      <div>
        <p className="text-sm text-detective-text-secondary mb-1">
          Score Promedio
        </p>
        <p className="text-3xl font-bold text-detective-gold">
          {stats.average_class_score.toFixed(1)}%
        </p>
        <p className="text-xs text-green-500 mt-1">
          +2.3% vs mes anterior
        </p>
      </div>
      <Award className="w-10 h-10 text-detective-gold" />
    </div>
  </DetectiveCard>

  {/* Completion Rate Card */}
  <DetectiveCard hoverable={false}>
    <div className="flex items-center justify-between">
      <div>
        <p className="text-sm text-detective-text-secondary mb-1">
          Tasa de Completitud
        </p>
        <p className="text-3xl font-bold text-detective-text">
          {stats.completion_rate.toFixed(0)}%
        </p>
        <p className="text-xs text-detective-text-secondary mt-1">
          De ejercicios
        </p>
      </div>
      <Target className="w-10 h-10 text-detective-accent" />
    </div>
  </DetectiveCard>

  {/* Alerts Card */}
  <DetectiveCard hoverable={false}>
    <div className="flex items-center justify-between">
      <div>
        <p className="text-sm text-detective-text-secondary mb-1">
          Alertas Pendientes
        </p>
        <p className="text-3xl font-bold text-red-500">
          {stats.pending_alerts}
        </p>
        <p className="text-xs text-detective-text-secondary mt-1">
          Requieren atención
        </p>
      </div>
      <AlertTriangle className="w-10 h-10 text-red-500" />
    </div>
  </DetectiveCard>
</div>
```

### 2.3 ClassroomsGrid

**Ubicación:** `/src/apps/teacher/components/dashboard/ClassroomsGrid.tsx`

**Purpose:** Mostrar tarjetas de todas las aulas que gestiona el docente.

**Props Interface:**

```typescript
interface ClassroomsGridProps {
  classrooms: DashboardClassroom[];
  loading?: boolean;
  onCreateClassroom: () => void;
  onViewClassroom: (id: string) => void;
  onEditClassroom: (id: string) => void;
  onViewAnalytics: (id: string) => void;
  onDeleteClassroom?: (id: string) => void;
}

interface DashboardClassroom {
  id: string;
  name: string;
  grade: string;
  subject: string;
  description: string;
  studentCount: number;
  capacity: number;
  isActive: boolean;
  recentActivity: string;
  averageScore: number;
  createdAt: Date;
  updatedAt: Date;
}
```

**Features:**

1. **Responsive Grid Layout:** 1 columna (mobile), 2 (tablet), 3 (desktop)
2. **Classroom Cards:** Cada tarjeta muestra:
   - Nombre del aula y materia
   - Grado académico
   - Número de estudiantes (actual/capacidad)
   - Score promedio del aula
   - Última actividad
   - Acciones rápidas (View, Edit, Analytics, Delete)

3. **Create Classroom Card:** Tarjeta especial con botón de creación
4. **Empty State:** Mensaje amigable cuando no hay aulas
5. **Loading State:** Skeleton cards durante carga

**Ejemplo de Implementación:**

```typescript
export const ClassroomsGrid: React.FC<ClassroomsGridProps> = ({
  classrooms,
  loading = false,
  onCreateClassroom,
  onViewClassroom,
  onEditClassroom,
  onViewAnalytics,
  onDeleteClassroom,
}) => {
  // Loading state
  if (loading) {
    return (
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        {[1, 2, 3, 4, 5, 6].map((i) => (
          <SkeletonCard key={i} />
        ))}
      </div>
    );
  }

  // Empty state
  if (classrooms.length === 0) {
    return <EmptyState onCreateClassroom={onCreateClassroom} />;
  }

  // Normal state with animations
  return (
    <motion.div
      variants={containerVariants}
      initial="hidden"
      animate="visible"
      className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6"
    >
      {classrooms.map((classroom) => (
        <ClassroomCard
          key={classroom.id}
          classroom={classroom}
          onView={onViewClassroom}
          onEdit={onEditClassroom}
          onViewAnalytics={onViewAnalytics}
          onDelete={onDeleteClassroom}
        />
      ))}
      <CreateClassroomCard onClick={onCreateClassroom} />
    </motion.div>
  );
};
```

### 2.4 RecentAssignmentsList

**Ubicación:** `/src/apps/teacher/components/dashboard/RecentAssignmentsList.tsx`

**Purpose:** Mostrar lista de asignaciones recientes con su estado.

**Data Structure:**

```typescript
interface DashboardAssignment {
  id: string;
  title: string;
  description: string;
  classroomId: string;
  classroomName: string;
  exerciseIds: string[];
  dueDate: Date;
  submissionCount: number;
  totalStudents: number;
  status: 'draft' | 'active' | 'closed';
  createdAt: Date;
}
```

**Features:**
- Lista ordenada por fecha de creación
- Badge de estado (Draft/Active/Closed)
- Progreso visual (submissions/total)
- Fecha límite con indicador de urgencia
- Acciones rápidas (View, Edit, Grade)

### 2.5 PendingSubmissionsList

**Ubicación:** `/src/apps/teacher/components/dashboard/PendingSubmissionsList.tsx`

**Purpose:** Listar entregas de estudiantes pendientes de calificar.

**Data Structure:**

```typescript
interface DashboardSubmission {
  id: string;
  assignmentId: string;
  assignmentTitle: string;
  studentId: string;
  studentName: string;
  studentAvatar?: string;
  answers: SubmissionAnswer[];
  score: number | null;
  maxScore: number;
  grade: string | null;
  feedback: string | null;
  status: 'pending' | 'graded';
  submittedAt: Date;
  gradedAt: Date | null;
  attemptNumber: number;
}

interface SubmissionAnswer {
  exerciseId: string;
  exerciseTitle: string;
  answer: string;
  isCorrect: boolean;
  pointsEarned: number;
  maxPoints: number;
}
```

**Features:**
- Ordenadas por fecha de entrega (más antiguas primero)
- Información del estudiante (nombre, avatar)
- Título de la asignación
- Tiempo desde la entrega
- Botón para calificar

### 2.6 StudentAlerts

**Ubicación:** `/src/apps/teacher/components/dashboard/StudentAlerts.tsx`

**Purpose:** Mostrar alertas de estudiantes que requieren intervención.

**Data Structure:**

```typescript
interface StudentAlert {
  id: string;
  type: 'struggling' | 'inactive' | 'at_risk';
  studentId: string;
  studentName: string;
  studentAvatar?: string;
  message: string;
  details: string;
  severity: 'high' | 'medium' | 'low';
  classroomId: string;
  classroomName: string;
  createdAt: Date;
  dismissed: boolean;
}
```

**Alert Types:**
- **struggling:** Estudiante con bajo rendimiento en ejercicios
- **inactive:** No ha tenido actividad reciente
- **at_risk:** Predicción de riesgo de abandono

**Severity Levels:**
- **high (red):** Requiere intervención inmediata
- **medium (yellow):** Requiere atención pronto
- **low (blue):** Para seguimiento informativo

---

## 3. Monitoring Features

### 3.1 StudentMonitoringPanel

**Ubicación:** `/src/apps/teacher/components/monitoring/StudentMonitoringPanel.tsx`

**Purpose:** Vista en tiempo real del estado de todos los estudiantes del aula.

**Props Interface:**

```typescript
interface StudentMonitoringPanelProps {
  classroomId: string;
}
```

**Features Principales:**

#### 3.1.1 Real-Time Status Tracking

Monitoreo del estado actual de cada estudiante:

```typescript
type StudentStatus = 'active' | 'inactive' | 'offline';

interface StudentMonitoring {
  id: string;
  full_name: string;
  email: string;
  status: StudentStatus;
  current_module: string | null;
  current_exercise: string | null;
  last_activity: string;
  progress_percentage: number;
  score_average: number;
  time_spent_minutes: number;
  exercises_completed: number;
  exercises_total: number;
}
```

**Status Indicators:**
- 🟢 **Active:** Estudiante trabajando actualmente en la plataforma
- 🟡 **Inactive:** Conectado pero sin actividad reciente (>5 min)
- 🔴 **Offline:** No conectado a la plataforma

#### 3.1.2 Stats Overview Panel

Panel superior con estadísticas agregadas:

```typescript
const activeCount = students.filter((s) => s.status === 'active').length;
const inactiveCount = students.filter((s) => s.status === 'inactive').length;
const offlineCount = students.filter((s) => s.status === 'offline').length;

<div className="grid grid-cols-1 md:grid-cols-4 gap-4">
  <StatCard
    label="Total Estudiantes"
    value={students.length}
    icon={Users}
  />
  <StatCard
    label="🟢 Activos"
    value={activeCount}
    color="green"
  />
  <StatCard
    label="🟡 Inactivos"
    value={inactiveCount}
    color="yellow"
  />
  <StatCard
    label="🔴 Offline"
    value={offlineCount}
    color="red"
  />
</div>
```

#### 3.1.3 Search and Filters

Herramientas de filtrado para encontrar estudiantes:

```typescript
interface StudentFilter {
  status?: StudentStatus[];
  module_id?: string;
  score_range?: {
    min: number;
    max: number;
  };
  search?: string;
}

// Search bar
<InputDetective
  type="text"
  placeholder="Buscar estudiante..."
  value={searchTerm}
  onChange={(e) => handleSearch(e.target.value)}
  icon={<Search />}
/>

// Filter buttons
<div className="flex gap-2">
  <FilterButton
    active={filters.status?.includes('active')}
    onClick={() => handleStatusFilter('active')}
  >
    🟢 Activos
  </FilterButton>
  <FilterButton
    active={filters.status?.includes('inactive')}
    onClick={() => handleStatusFilter('inactive')}
  >
    🟡 Inactivos
  </FilterButton>
  <FilterButton
    active={filters.status?.includes('offline')}
    onClick={() => handleStatusFilter('offline')}
  >
    🔴 Offline
  </FilterButton>
</div>
```

#### 3.1.4 Auto-Refresh Toggle

Actualización automática cada 30 segundos (opcional):

```typescript
const { students, loading, error, autoRefresh, setAutoRefresh, refresh } =
  useStudentMonitoring(classroomId, filters);

<label className="flex items-center gap-2">
  <input
    type="checkbox"
    checked={autoRefresh}
    onChange={(e) => setAutoRefresh(e.target.checked)}
  />
  Auto-refresh (30s)
</label>

<DetectiveButton onClick={refresh} disabled={loading}>
  <RefreshCw className={loading ? 'animate-spin' : ''} />
  Actualizar
</DetectiveButton>
```

### 3.2 StudentStatusCard

**Ubicación:** `/src/apps/teacher/components/monitoring/StudentStatusCard.tsx`

**Purpose:** Tarjeta individual mostrando el estado de un estudiante.

**Props Interface:**

```typescript
interface StudentStatusCardProps {
  student: StudentMonitoring;
  onClick: () => void;
}
```

**Visual Elements:**

```typescript
<DetectiveCard hoverable onClick={onClick} className="cursor-pointer">
  {/* Header with status indicator */}
  <div className="flex items-center justify-between mb-4">
    <div className="flex items-center gap-3">
      <Avatar name={student.full_name} />
      <div>
        <h3 className="font-bold text-detective-text">
          {student.full_name}
        </h3>
        <p className="text-xs text-detective-text-secondary">
          {student.email}
        </p>
      </div>
    </div>
    <StatusBadge status={student.status} />
  </div>

  {/* Current Activity */}
  {student.current_exercise && (
    <div className="mb-3 p-2 bg-detective-bg-secondary rounded">
      <p className="text-xs text-detective-text-secondary">Trabajando en:</p>
      <p className="text-sm font-semibold text-detective-text">
        {student.current_exercise}
      </p>
    </div>
  )}

  {/* Progress Bar */}
  <ProgressBar
    value={student.progress_percentage}
    max={100}
    label={`Progreso: ${student.progress_percentage.toFixed(0)}%`}
  />

  {/* Stats Grid */}
  <div className="grid grid-cols-3 gap-2 mt-4">
    <MiniStat
      label="Score"
      value={`${student.score_average.toFixed(0)}%`}
    />
    <MiniStat
      label="Completados"
      value={`${student.exercises_completed}/${student.exercises_total}`}
    />
    <MiniStat
      label="Tiempo"
      value={`${student.time_spent_minutes}m`}
    />
  </div>

  {/* Last Activity Timestamp */}
  <p className="text-xs text-detective-text-secondary mt-3">
    Última actividad: {formatRelativeTime(student.last_activity)}
  </p>
</DetectiveCard>
```

### 3.3 StudentDetailModal

**Ubicación:** `/src/apps/teacher/components/monitoring/StudentDetailModal.tsx`

**Purpose:** Modal con información detallada de un estudiante específico.

**Props Interface:**

```typescript
interface StudentDetailModalProps {
  student: StudentMonitoring;
  onClose: () => void;
}
```

**Sections:**

1. **Header Section**
   - Avatar y nombre del estudiante
   - Status badge
   - Quick actions (Send message, View profile)

2. **Current Activity Tab**
   - Módulo y ejercicio actual
   - Tiempo en la actividad actual
   - Historial de intentos

3. **Progress Overview Tab**
   - Gráfico de progreso temporal
   - Módulos completados vs totales
   - Ejercicios completados por tipo

4. **Performance Metrics Tab**
   - Score promedio general
   - Score promedio por módulo
   - Tasa de éxito en primer intento
   - Tiempo promedio por ejercicio

5. **Activity Timeline Tab**
   - Línea de tiempo con actividades recientes
   - Completado de ejercicios
   - Badges desbloqueados
   - Sesiones de práctica

### 3.4 Custom Hook: useStudentMonitoring

**Ubicación:** `/src/apps/teacher/hooks/useStudentMonitoring.ts`

**Purpose:** Gestionar lógica de fetching y auto-refresh de datos de estudiantes.

```typescript
import { useState, useEffect } from 'react';
import { apiClient } from '@/services/api/apiClient';
import type { StudentMonitoring, StudentFilter } from '../types';

export function useStudentMonitoring(
  classroomId: string,
  filters?: StudentFilter
) {
  const [students, setStudents] = useState<StudentMonitoring[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [autoRefresh, setAutoRefresh] = useState(false);

  // Fetch function
  const fetchStudents = async () => {
    try {
      setLoading(true);
      setError(null);

      const params = new URLSearchParams();
      params.append('classroom_id', classroomId);

      if (filters?.status) {
        filters.status.forEach(s => params.append('status', s));
      }
      if (filters?.search) {
        params.append('search', filters.search);
      }

      const response = await apiClient.get(
        `/teacher/monitoring/students?${params.toString()}`
      );

      setStudents(response.data.data.students || []);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Unknown error');
      console.error('Error fetching students:', err);
    } finally {
      setLoading(false);
    }
  };

  // Initial fetch
  useEffect(() => {
    if (classroomId) {
      fetchStudents();
    }
  }, [classroomId, JSON.stringify(filters)]);

  // Auto-refresh setup
  useEffect(() => {
    if (!autoRefresh || !classroomId) return;

    const interval = setInterval(() => {
      fetchStudents();
    }, 30000); // 30 seconds

    return () => clearInterval(interval);
  }, [autoRefresh, classroomId, JSON.stringify(filters)]);

  const refresh = () => {
    fetchStudents();
  };

  return {
    students,
    loading,
    error,
    autoRefresh,
    setAutoRefresh,
    refresh,
  };
}
```

---

## 4. Content Management

### 4.1 AssignmentCreator

**Ubicación:** `/src/apps/teacher/components/assignments/AssignmentCreator.tsx`

**Purpose:** Interfaz principal para crear y gestionar asignaciones educativas.

**Props Interface:**

```typescript
interface AssignmentCreatorProps {
  classroomId: string;
}
```

**Features:**

#### 4.1.1 Wizard Mode vs List Mode

El componente alterna entre dos vistas:

```typescript
const [showWizard, setShowWizard] = useState(false);
const [assignments, setAssignments] = useState<Assignment[]>([]);

return (
  <div className="space-y-6">
    <Header
      showCreateButton={!showWizard}
      onCreateClick={() => setShowWizard(true)}
    />

    {showWizard ? (
      <AssignmentWizard
        modules={modules}
        students={students}
        onComplete={handleCreateAssignment}
        onCancel={() => setShowWizard(false)}
      />
    ) : (
      <AssignmentList assignments={assignments} />
    )}
  </div>
);
```

### 4.2 AssignmentWizard

**Ubicación:** `/src/apps/teacher/components/assignments/AssignmentWizard.tsx`

**Purpose:** Wizard de múltiples pasos para crear asignaciones.

**Props Interface:**

```typescript
interface AssignmentWizardProps {
  modules: Module[];
  students: Student[];
  onComplete: (data: AssignmentData) => void;
  onCancel: () => void;
}

interface Module {
  id: string;
  title: string;
  exercises: Exercise[];
}

interface Exercise {
  id: string;
  title: string;
  type: string;
  difficulty: 'easy' | 'medium' | 'hard';
}
```

**Wizard Steps:**

#### Step 1: Basic Information

```typescript
<FormSection>
  <InputDetective
    label="Título de la Asignación"
    name="title"
    placeholder="Ej: Práctica Semanal - Marie Curie"
    required
  />

  <TextAreaDetective
    label="Descripción"
    name="description"
    placeholder="Describe el objetivo de esta asignación..."
    rows={3}
  />

  <DateRangePicker
    label="Fecha de inicio y fin"
    startDate={data.start_date}
    endDate={data.end_date}
    onChange={handleDateChange}
  />
</FormSection>
```

#### Step 2: Module & Exercise Selection

```typescript
<FormSection>
  <label className="block text-detective-text font-semibold mb-3">
    Selecciona Módulo
  </label>

  <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
    {modules.map((module) => (
      <ModuleCard
        key={module.id}
        module={module}
        selected={selectedModule?.id === module.id}
        onClick={() => setSelectedModule(module)}
      />
    ))}
  </div>

  {selectedModule && (
    <>
      <label className="block text-detective-text font-semibold mb-3 mt-6">
        Selecciona Ejercicios ({selectedExercises.length} seleccionados)
      </label>

      <div className="space-y-2">
        {selectedModule.exercises.map((exercise) => (
          <ExerciseCheckbox
            key={exercise.id}
            exercise={exercise}
            checked={selectedExercises.includes(exercise.id)}
            onChange={handleExerciseToggle}
          />
        ))}
      </div>
    </>
  )}
</FormSection>
```

#### Step 3: Assignment Settings

```typescript
<FormSection>
  <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
    <InputDetective
      type="number"
      label="Máximo de Intentos"
      name="max_attempts"
      min={1}
      max={10}
      value={data.max_attempts}
      onChange={handleInputChange}
    />

    <InputDetective
      type="number"
      label="Puntos Personalizados (opcional)"
      name="custom_points"
      placeholder="Dejar vacío para usar puntos por defecto"
      value={data.custom_points || ''}
      onChange={handleInputChange}
    />
  </div>

  <div className="flex items-center gap-3">
    <input
      type="checkbox"
      id="allow_powerups"
      checked={data.allow_powerups}
      onChange={(e) => setData({...data, allow_powerups: e.target.checked})}
    />
    <label htmlFor="allow_powerups" className="text-detective-text">
      Permitir uso de Power-ups durante la asignación
    </label>
  </div>
</FormSection>
```

#### Step 4: Student Assignment

```typescript
<FormSection>
  <div className="flex items-center justify-between mb-4">
    <label className="text-detective-text font-semibold">
      Asignar a Estudiantes ({selectedStudents.length} seleccionados)
    </label>
    <div className="flex gap-2">
      <DetectiveButton
        variant="secondary"
        size="sm"
        onClick={selectAllStudents}
      >
        Seleccionar Todos
      </DetectiveButton>
      <DetectiveButton
        variant="secondary"
        size="sm"
        onClick={deselectAllStudents}
      >
        Deseleccionar Todos
      </DetectiveButton>
    </div>
  </div>

  <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
    {students.map((student) => (
      <StudentCheckbox
        key={student.id}
        student={student}
        checked={selectedStudents.includes(student.id)}
        onChange={handleStudentToggle}
      />
    ))}
  </div>
</FormSection>
```

#### Step 5: Review & Confirm

```typescript
<div className="space-y-6">
  <ReviewSection title="Información Básica">
    <ReviewItem label="Título" value={data.title} />
    <ReviewItem label="Descripción" value={data.description} />
    <ReviewItem
      label="Fecha de inicio"
      value={formatDate(data.start_date)}
    />
    <ReviewItem
      label="Fecha límite"
      value={formatDate(data.end_date)}
    />
  </ReviewSection>

  <ReviewSection title="Módulo y Ejercicios">
    <ReviewItem label="Módulo" value={selectedModule.title} />
    <div className="mt-2">
      <p className="text-sm font-semibold text-detective-text mb-1">
        Ejercicios seleccionados:
      </p>
      <ul className="list-disc list-inside space-y-1">
        {selectedExercises.map((id) => {
          const exercise = findExerciseById(id);
          return (
            <li key={id} className="text-sm text-detective-text-secondary">
              {exercise.title}
            </li>
          );
        })}
      </ul>
    </div>
  </ReviewSection>

  <ReviewSection title="Configuración">
    <ReviewItem
      label="Máximo de intentos"
      value={data.max_attempts.toString()}
    />
    <ReviewItem
      label="Power-ups permitidos"
      value={data.allow_powerups ? 'Sí' : 'No'}
    />
    {data.custom_points && (
      <ReviewItem
        label="Puntos personalizados"
        value={data.custom_points.toString()}
      />
    )}
  </ReviewSection>

  <ReviewSection title="Estudiantes Asignados">
    <p className="text-sm text-detective-text">
      {selectedStudents.length} estudiantes seleccionados
    </p>
  </ReviewSection>
</div>
```

### 4.3 AssignmentList

**Ubicación:** `/src/apps/teacher/components/assignments/AssignmentList.tsx`

**Purpose:** Lista de todas las asignaciones creadas con opciones de gestión.

**Props Interface:**

```typescript
interface AssignmentListProps {
  assignments: Assignment[];
}

interface Assignment {
  id: string;
  title: string;
  module_id: string;
  module_name: string;
  exercise_ids: string[];
  start_date: string;
  end_date: string;
  max_attempts: number;
  allow_powerups: boolean;
  custom_points: number | null;
  assigned_to: string[]; // student IDs
  created_at: string;
  status: 'draft' | 'active' | 'completed' | 'expired';
}
```

**Features:**

1. **Status Filtering**
   - Tabs para filtrar por estado (All, Draft, Active, Completed, Expired)

2. **Assignment Cards**
   - Título y descripción
   - Módulo asociado
   - Fechas (inicio, fin, creación)
   - Estado con badge de color
   - Número de estudiantes asignados
   - Progreso de entregas
   - Acciones (View, Edit, Duplicate, Delete)

3. **Quick Actions**
   - Ver detalles de la asignación
   - Editar configuración
   - Duplicar para reutilizar
   - Eliminar (con confirmación)
   - Ver entregas pendientes de calificar

```typescript
<div className="space-y-4">
  {/* Status Tabs */}
  <div className="flex gap-2 overflow-x-auto">
    {['all', 'draft', 'active', 'completed', 'expired'].map((status) => (
      <button
        key={status}
        onClick={() => setStatusFilter(status)}
        className={`px-4 py-2 rounded-lg font-semibold whitespace-nowrap ${
          statusFilter === status
            ? 'bg-detective-orange text-white'
            : 'bg-detective-bg-secondary text-detective-text'
        }`}
      >
        {status.charAt(0).toUpperCase() + status.slice(1)}
        <span className="ml-2">
          ({getCountByStatus(status)})
        </span>
      </button>
    ))}
  </div>

  {/* Assignments Grid */}
  <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
    {filteredAssignments.map((assignment) => (
      <AssignmentCard
        key={assignment.id}
        assignment={assignment}
        onView={handleView}
        onEdit={handleEdit}
        onDuplicate={handleDuplicate}
        onDelete={handleDelete}
      />
    ))}
  </div>
</div>
```

### 4.4 GradingInterface

**Ubicación:** `/src/apps/teacher/components/dashboard/GradeSubmissionModal.tsx`

**Purpose:** Interfaz para calificar entregas de estudiantes.

**Props Interface:**

```typescript
interface GradeSubmissionModalProps {
  submission: DashboardSubmission;
  onClose: () => void;
  onGrade: (data: GradeSubmissionData) => void;
}

interface GradeSubmissionData {
  submissionId: string;
  score: number;
  feedback: string;
  grade: string;
}
```

**Features:**

1. **Submission Review**
   - Información del estudiante
   - Detalles de la asignación
   - Fecha de entrega
   - Número de intento

2. **Answer Review**
   - Lista de ejercicios completados
   - Respuesta del estudiante
   - Correctness indicator
   - Puntos obtenidos por ejercicio

3. **Grading Form**
   - Input numérico para score total
   - Selector de calificación (A, B, C, D, F)
   - Text area para feedback personalizado
   - Botón de envío

```typescript
<Modal isOpen onClose={onClose} size="large">
  <ModalHeader>
    <h2>Calificar Entrega</h2>
    <p className="text-sm text-detective-text-secondary">
      {submission.studentName} - {submission.assignmentTitle}
    </p>
  </ModalHeader>

  <ModalBody>
    {/* Submission Info */}
    <InfoSection>
      <InfoItem label="Estudiante" value={submission.studentName} />
      <InfoItem
        label="Fecha de entrega"
        value={formatDate(submission.submittedAt)}
      />
      <InfoItem
        label="Intento"
        value={`${submission.attemptNumber}`}
      />
    </InfoSection>

    {/* Answers Review */}
    <div className="space-y-3 my-6">
      <h3 className="font-bold text-detective-text">Respuestas:</h3>
      {submission.answers.map((answer, index) => (
        <AnswerCard
          key={index}
          exercise={answer.exerciseTitle}
          answer={answer.answer}
          isCorrect={answer.isCorrect}
          points={answer.pointsEarned}
          maxPoints={answer.maxPoints}
        />
      ))}
    </div>

    {/* Grading Form */}
    <form onSubmit={handleSubmit}>
      <div className="grid grid-cols-2 gap-4">
        <InputDetective
          type="number"
          label="Puntuación Total"
          name="score"
          min={0}
          max={submission.maxScore}
          value={formData.score}
          onChange={handleInputChange}
          required
        />

        <SelectDetective
          label="Calificación"
          name="grade"
          value={formData.grade}
          onChange={handleInputChange}
          required
        >
          <option value="">Seleccionar...</option>
          <option value="A">A (Excelente)</option>
          <option value="B">B (Bueno)</option>
          <option value="C">C (Regular)</option>
          <option value="D">D (Insuficiente)</option>
          <option value="F">F (Reprobado)</option>
        </SelectDetective>
      </div>

      <TextAreaDetective
        label="Retroalimentación"
        name="feedback"
        placeholder="Escribe comentarios para el estudiante..."
        rows={4}
        value={formData.feedback}
        onChange={handleInputChange}
      />
    </form>
  </ModalBody>

  <ModalFooter>
    <DetectiveButton variant="secondary" onClick={onClose}>
      Cancelar
    </DetectiveButton>
    <DetectiveButton onClick={handleSubmit}>
      Guardar Calificación
    </DetectiveButton>
  </ModalFooter>
</Modal>
```

---

## 5. Analytics & Reporting

### 5.1 LearningAnalyticsDashboard

**Ubicación:** `/src/apps/teacher/components/analytics/LearningAnalyticsDashboard.tsx`

**Purpose:** Dashboard principal con analíticas avanzadas de aprendizaje.

**Props Interface:**

```typescript
interface LearningAnalyticsDashboardProps {
  classroomId: string;
}
```

**Data Structure:**

```typescript
interface LearningAnalytics {
  engagement_rate: number;
  completion_rate: number;
  average_time_on_task: number;
  first_attempt_success_rate: number;
  active_users_daily: number;
  active_users_weekly: number;
  session_duration_avg: number;
  most_used_exercises: Array<{
    exercise_id: string;
    exercise_name: string;
    usage_count: number;
  }>;
  activity_heatmap: Array<{
    day: number; // 0-6 (Sunday-Saturday)
    hour: number; // 0-23
    activity_count: number;
  }>;
}
```

**Sections:**

#### 5.1.1 Key Metrics Cards

```typescript
<div className="grid grid-cols-1 md:grid-cols-4 gap-6">
  <MetricCard
    icon={TrendingUp}
    label="Engagement Rate"
    value={`${learningAnalytics.engagement_rate.toFixed(0)}%`}
    color="orange"
  />

  <MetricCard
    icon={Target}
    label="Completion Rate"
    value={`${learningAnalytics.completion_rate.toFixed(0)}%`}
    color="gold"
  />

  <MetricCard
    icon={Clock}
    label="Time on Task"
    value={`${Math.floor(learningAnalytics.average_time_on_task / 60)}m`}
    color="accent"
  />

  <MetricCard
    icon={Target}
    label="Success Rate 1st Try"
    value={`${learningAnalytics.first_attempt_success_rate.toFixed(0)}%`}
    color="green"
  />
</div>
```

#### 5.1.2 Most Used Exercises

```typescript
<DetectiveCard>
  <h3 className="text-lg font-bold text-detective-text mb-4">
    Ejercicios Más Utilizados
  </h3>
  <div className="space-y-3">
    {learningAnalytics.most_used_exercises.map((exercise, index) => {
      const maxUsage = Math.max(
        ...learningAnalytics.most_used_exercises.map(e => e.usage_count),
        1
      );
      const percentage = (exercise.usage_count / maxUsage) * 100;

      return (
        <div key={index}>
          <div className="flex items-center justify-between mb-2">
            <span className="text-sm text-detective-text font-medium">
              {exercise.exercise_name}
            </span>
            <span className="text-sm font-bold text-detective-text">
              {exercise.usage_count} veces
            </span>
          </div>
          <ProgressBar value={percentage} max={100} />
        </div>
      );
    })}
  </div>
</DetectiveCard>
```

#### 5.1.3 Activity Heatmap

Visualización de patrones de actividad por día y hora:

```typescript
<DetectiveCard>
  <h3 className="text-lg font-bold text-detective-text mb-4">
    Mapa de Calor de Actividad
  </h3>
  <div className="overflow-x-auto">
    <div className="inline-block min-w-full">
      {/* Day headers */}
      <div className="grid grid-cols-8 gap-2 mb-2">
        <div />
        {['D', 'L', 'M', 'M', 'J', 'V', 'S'].map((day, i) => (
          <div key={i} className="text-center text-xs font-semibold">
            {day}
          </div>
        ))}
      </div>

      {/* Heatmap grid */}
      {[0, 6, 12, 18].map((hour) => (
        <div key={hour} className="grid grid-cols-8 gap-2 mb-2">
          <div className="text-xs text-right pr-2">
            {hour}:00
          </div>
          {[0, 1, 2, 3, 4, 5, 6].map((day) => {
            const activity = learningAnalytics.activity_heatmap.find(
              (a) => a.day === day && a.hour === hour
            );
            const count = activity?.activity_count || 0;
            const maxCount = Math.max(
              ...learningAnalytics.activity_heatmap.map(a => a.activity_count),
              1
            );
            const intensity = count / maxCount;

            return (
              <HeatmapCell
                key={day}
                intensity={intensity}
                tooltip={`${day} ${hour}:00 - ${count} actividades`}
              />
            );
          })}
        </div>
      ))}
    </div>
  </div>

  {/* Legend */}
  <div className="flex items-center justify-end gap-2 mt-4 text-xs">
    <span>Menos</span>
    <div className="flex gap-1">
      {[0.2, 0.4, 0.6, 0.8, 1].map((opacity, i) => (
        <div
          key={i}
          className="w-4 h-4 rounded"
          style={{
            backgroundColor: '#FF8C42',
            opacity
          }}
        />
      ))}
    </div>
    <span>Más</span>
  </div>
</DetectiveCard>
```

### 5.2 PerformanceInsightsPanel

**Ubicación:** `/src/apps/teacher/components/analytics/PerformanceInsightsPanel.tsx`

**Purpose:** Análisis predictivo y recomendaciones basadas en ML.

**Props Interface:**

```typescript
interface PerformanceInsightsPanelProps {
  classroomId: string;
  students: Student[];
}
```

**Data Structure:**

```typescript
interface StudentPerformanceInsight {
  student_id: string;
  student_name: string;
  overall_score: number;
  modules_completed: number;
  modules_total: number;
  strengths: string[];
  weaknesses: string[];
  risk_level: 'low' | 'medium' | 'high';
  predictions: {
    completion_probability: number;
    dropout_risk: number;
  };
  recommendations: string[];
  historical_progress: Array<{
    date: string;
    score: number;
    exercises_completed: number;
  }>;
  comparison_to_class: {
    score_percentile: number;
    completion_percentile: number;
  };
}
```

**Features:**

1. **Risk Level Indicators**
   - Color-coded badges (green/yellow/red)
   - Filtrado por nivel de riesgo

2. **Student Insight Cards**
   - Overall performance score
   - Strengths and weaknesses
   - Dropout risk prediction
   - Personalized recommendations

3. **Historical Progress Chart**
   - Line chart showing score evolution
   - Comparison with class average
   - Trend indicators

### 5.3 ProgressCharts

**Ubicación:** `/src/apps/teacher/components/progress/ProgressChart.tsx`

**Purpose:** Gráficos visuales de progreso de estudiantes.

**Chart Types:**

#### 5.3.1 Class Progress Over Time

```typescript
import { LineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, Legend } from 'recharts';

const data = [
  { date: '2025-10-01', averageScore: 65, completionRate: 45 },
  { date: '2025-10-08', averageScore: 70, completionRate: 58 },
  { date: '2025-10-15', averageScore: 73, completionRate: 67 },
  { date: '2025-10-22', averageScore: 78, completionRate: 74 },
];

<LineChart width={800} height={400} data={data}>
  <CartesianGrid strokeDasharray="3 3" />
  <XAxis dataKey="date" />
  <YAxis />
  <Tooltip />
  <Legend />
  <Line
    type="monotone"
    dataKey="averageScore"
    stroke="#FF8C42"
    name="Score Promedio"
  />
  <Line
    type="monotone"
    dataKey="completionRate"
    stroke="#FFD700"
    name="Tasa de Completitud"
  />
</LineChart>
```

#### 5.3.2 Module Completion Bar Chart

```typescript
import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip } from 'recharts';

const moduleData = moduleProgress.map(m => ({
  name: m.module_name,
  completion: m.completion_percentage,
  score: m.average_score,
}));

<BarChart width={800} height={400} data={moduleData}>
  <CartesianGrid strokeDasharray="3 3" />
  <XAxis dataKey="name" />
  <YAxis />
  <Tooltip />
  <Bar dataKey="completion" fill="#FF8C42" name="Completitud %" />
  <Bar dataKey="score" fill="#FFD700" name="Score Promedio" />
</BarChart>
```

### 5.4 EngagementMetricsChart

**Ubicación:** `/src/apps/teacher/components/analytics/EngagementMetricsChart.tsx`

**Purpose:** Visualizar métricas de engagement temporal.

**Data Structure:**

```typescript
interface EngagementMetrics {
  period: string;
  dau: number; // Daily Active Users
  wau: number; // Weekly Active Users
  session_duration_avg: number;
  sessions_per_user: number;
  feature_usage: Array<{
    feature_name: string;
    usage_count: number;
    unique_users: number;
  }>;
  comparison_previous_period: {
    dau_change: number;
    wau_change: number;
    engagement_change: number;
  };
}
```

### 5.5 ReportGenerator

**Ubicación:** `/src/apps/teacher/components/reports/ReportGenerator.tsx`

**Purpose:** Generar reportes personalizados en múltiples formatos.

**Props Interface:**

```typescript
interface ReportGeneratorProps {
  classroomId: string;
  students: Student[];
}

interface ReportConfig {
  type: ReportType;
  title: string;
  metrics: string[];
  start_date: string;
  end_date: string;
  student_ids?: string[];
  group_ids?: string[];
  format: ReportFormat;
  template_id?: string;
  schedule?: {
    enabled: boolean;
    frequency: 'daily' | 'weekly' | 'monthly';
    day_of_week?: number;
    day_of_month?: number;
  };
}

type ReportFormat = 'pdf' | 'excel' | 'csv';
type ReportType = 'progress' | 'evaluation' | 'intervention' | 'custom';
```

**Features:**

1. **Report Template Selector**
   - Pre-built templates (Progress, Evaluation, Intervention)
   - Custom report builder

2. **Date Range Picker**
   - Presets (Last week, Last month, Current semester)
   - Custom date selection

3. **Metrics Selection**
   - Checkboxes for available metrics
   - Grouping by category

4. **Student/Group Filter**
   - Select specific students or entire groups
   - "Select All" option

5. **Format Options**
   - PDF (for presentation/printing)
   - Excel (for data analysis)
   - CSV (for raw data export)

6. **Schedule Reports**
   - Enable automatic generation
   - Set frequency (daily/weekly/monthly)
   - Email delivery options

---

## 6. Student Management

### 6.1 Student Roster Management

**Purpose:** Gestionar lista de estudiantes inscritos en el aula.

**Features:**

#### 6.1.1 Add Students
- Individual student addition
- Bulk import via CSV
- Search existing students in platform

#### 6.1.2 Remove Students
- Soft delete (archives student)
- Transfer to another classroom
- Confirmation dialog

#### 6.1.3 Student Groups
- Create study groups within classroom
- Assign group leaders
- Group-based assignments

### 6.2 Individual Student Profiles

**Purpose:** Vista detallada del perfil de un estudiante.

**Sections:**

#### 6.2.1 Basic Information
- Full name and avatar
- Email and contact info
- Enrollment date
- Current grade level

#### 6.2.2 Academic Performance
- Overall GPA/Score
- Performance by module
- Strengths and weaknesses
- Comparison with class average

#### 6.2.3 Learning Progress
- Modules completed
- Exercises completed by type
- Time spent learning
- Badges earned

#### 6.2.4 Activity Timeline
- Recent sessions
- Exercises attempted
- Power-ups used
- Achievements unlocked

#### 6.2.5 Gamification Stats
- Current level and XP
- ML (Motivation Level) points
- Rank in classroom/platform
- Badges collection
- Achievement progress

### 6.3 Bulk Actions

**Purpose:** Realizar acciones en múltiples estudiantes simultáneamente.

**Actions Available:**

1. **Send Messages**
   - Select multiple students
   - Send group message
   - Use message templates

2. **Assign Content**
   - Batch assignment creation
   - Different assignments to different groups

3. **Export Data**
   - Export selected students' data
   - Choose metrics to include
   - Multiple format options

4. **Generate Reports**
   - Individual reports for each selected student
   - Comparative report across selected students

---

## 7. Communication Tools

### 7.1 ParentCommunicationHub

**Ubicación:** `/src/apps/teacher/components/collaboration/ParentCommunicationHub.tsx`

**Purpose:** Hub centralizado para comunicación con padres de familia.

**Props Interface:**

```typescript
interface ParentCommunicationHubProps {
  classroomId: string;
  students: Student[];
}
```

**Features:**

#### 7.1.1 Message Composer

```typescript
interface CommunicationMessage {
  id: string;
  recipient_type: 'parent' | 'student' | 'group';
  recipient_ids: string[];
  subject: string;
  body: string;
  template_id?: string;
  sent_at: string;
  read_by: string[];
  attachments?: Array<{
    name: string;
    url: string;
    type: string;
  }>;
}

<form onSubmit={handleSendMessage}>
  <SelectDetective
    label="Destinatarios"
    name="recipient_type"
    value={formData.recipient_type}
    onChange={handleRecipientTypeChange}
  >
    <option value="parent">Padres de Familia</option>
    <option value="student">Estudiantes</option>
    <option value="group">Grupo Específico</option>
  </SelectDetective>

  {formData.recipient_type === 'parent' && (
    <MultiSelectStudents
      label="Selecciona Estudiantes (se enviará a sus padres)"
      students={students}
      selected={formData.recipient_ids}
      onChange={handleRecipientChange}
    />
  )}

  <InputDetective
    label="Asunto"
    name="subject"
    value={formData.subject}
    onChange={handleInputChange}
    required
  />

  <RichTextEditor
    label="Mensaje"
    name="body"
    value={formData.body}
    onChange={handleBodyChange}
    placeholder="Escribe tu mensaje aquí..."
  />

  <FileUpload
    label="Adjuntar Archivos (opcional)"
    accept=".pdf,.doc,.docx,.jpg,.png"
    multiple
    onChange={handleFileUpload}
  />

  <DetectiveButton type="submit">
    <Send className="w-5 h-5 mr-2" />
    Enviar Mensaje
  </DetectiveButton>
</form>
```

#### 7.1.2 Message Templates

```typescript
const templates = [
  {
    id: 'progress_update',
    name: 'Actualización de Progreso',
    subject: 'Actualización sobre el progreso de {student_name}',
    body: `Estimado/a padre/madre de familia,\n\nMe complace informarle sobre el progreso de {student_name} en el aula...\n\nSaludos cordiales,\n{teacher_name}`,
  },
  {
    id: 'concern_notice',
    name: 'Notificación de Preocupación',
    subject: 'Seguimiento necesario para {student_name}',
    body: `Estimado/a padre/madre de familia,\n\nMe gustaría hablar con usted sobre {student_name}. He notado que...\n\nSaludos cordiales,\n{teacher_name}`,
  },
  {
    id: 'achievement_celebration',
    name: 'Celebración de Logro',
    subject: '¡Gran logro de {student_name}!',
    body: `Estimado/a padre/madre de familia,\n\n¡Felicidades! {student_name} ha logrado...\n\nSaludos cordiales,\n{teacher_name}`,
  },
];

<TemplateSelector
  templates={templates}
  onSelect={handleTemplateSelect}
/>
```

#### 7.1.3 Message History

- List of sent messages
- Read receipts
- Filter by date/recipient
- Thread view for conversations

### 7.2 Notification System

**Purpose:** Envío automático de notificaciones en eventos importantes.

**Notification Types:**

1. **Assignment Notifications**
   - New assignment created
   - Assignment due soon (2 days before)
   - Assignment overdue

2. **Progress Notifications**
   - Student completed module
   - Student earned badge
   - Milestone reached (e.g., 50% completion)

3. **Alert Notifications**
   - Student showing signs of struggle
   - Prolonged inactivity detected
   - Significant score drop

4. **System Notifications**
   - Platform updates
   - New features available
   - Scheduled maintenance

**Configuration:**

```typescript
interface NotificationPreferences {
  email_enabled: boolean;
  in_app_enabled: boolean;
  notification_types: {
    assignments: boolean;
    progress: boolean;
    alerts: boolean;
    system: boolean;
  };
  frequency: 'immediate' | 'daily_digest' | 'weekly_digest';
}
```

### 7.3 Announcements

**Purpose:** Publicar anuncios visibles para toda el aula.

**Features:**

1. **Create Announcement**
   - Title and body
   - Priority level (Normal/Important/Urgent)
   - Expiration date
   - Pin to top option

2. **Announcement Types**
   - General information
   - Deadline reminders
   - Class events
   - Policy updates

3. **Visibility Controls**
   - Publish immediately or schedule
   - Target specific groups
   - Archive old announcements

### 7.4 ResourceSharingPanel

**Ubicación:** `/src/apps/teacher/components/collaboration/ResourceSharingPanel.tsx`

**Purpose:** Compartir recursos educativos entre docentes.

**Data Structure:**

```typescript
interface SharedResource {
  id: string;
  title: string;
  description: string;
  type: 'exercise' | 'strategy' | 'media' | 'evaluation';
  category: string;
  author_id: string;
  author_name: string;
  shared_at: string;
  rating: number;
  ratings_count: number;
  downloads: number;
  comments: Array<{
    id: string;
    author_name: string;
    text: string;
    created_at: string;
  }>;
  content_url?: string;
  tags: string[];
}
```

**Features:**

1. **Browse Resources**
   - Filter by type, category, rating
   - Search by keywords
   - Sort by popularity, date, rating

2. **Upload Resources**
   - Upload files (PDFs, docs, images)
   - Add metadata (title, description, tags)
   - Set permissions (public/private)

3. **Community Features**
   - Rate resources (1-5 stars)
   - Comment and discuss
   - Favorite/bookmark
   - Download for offline use

---

## 8. State Management Integration

### 8.1 Zustand Store Structure

**Global State Management** con Zustand para datos compartidos.

#### 8.1.1 Teacher Store

**Ubicación:** `/src/stores/teacherStore.ts`

```typescript
import { create } from 'zustand';
import { persist } from 'zustand/middleware';

interface TeacherState {
  // Current user data
  currentUser: Teacher | null;

  // Active classroom context
  activeClassroomId: string | null;
  activeClassroom: Classroom | null;

  // UI State
  sidebarOpen: boolean;
  activeTab: string;

  // Cached data
  classrooms: Classroom[];
  assignments: Assignment[];
  students: StudentMonitoring[];

  // Actions
  setCurrentUser: (user: Teacher | null) => void;
  setActiveClassroom: (id: string) => void;
  fetchClassrooms: () => Promise<void>;
  fetchStudents: (classroomId: string) => Promise<void>;
  createAssignment: (data: AssignmentData) => Promise<void>;
  updateAssignment: (id: string, data: Partial<AssignmentData>) => Promise<void>;
  deleteAssignment: (id: string) => Promise<void>;
  toggleSidebar: () => void;
  setActiveTab: (tab: string) => void;
}

export const useTeacherStore = create<TeacherState>()(
  persist(
    (set, get) => ({
      // Initial state
      currentUser: null,
      activeClassroomId: null,
      activeClassroom: null,
      sidebarOpen: true,
      activeTab: 'overview',
      classrooms: [],
      assignments: [],
      students: [],

      // Actions
      setCurrentUser: (user) => set({ currentUser: user }),

      setActiveClassroom: async (id) => {
        set({ activeClassroomId: id });
        const classroom = get().classrooms.find(c => c.id === id);
        set({ activeClassroom: classroom || null });
        // Fetch related data
        await get().fetchStudents(id);
      },

      fetchClassrooms: async () => {
        try {
          const response = await apiClient.get('/teacher/classrooms');
          set({ classrooms: response.data.data.classrooms });
        } catch (error) {
          console.error('Error fetching classrooms:', error);
        }
      },

      fetchStudents: async (classroomId) => {
        try {
          const response = await apiClient.get(
            `/teacher/monitoring/students?classroom_id=${classroomId}`
          );
          set({ students: response.data.data.students });
        } catch (error) {
          console.error('Error fetching students:', error);
        }
      },

      createAssignment: async (data) => {
        try {
          const response = await apiClient.post('/classroom/assignments', data);
          const newAssignment = response.data.data;
          set(state => ({
            assignments: [newAssignment, ...state.assignments]
          }));
        } catch (error) {
          console.error('Error creating assignment:', error);
          throw error;
        }
      },

      updateAssignment: async (id, data) => {
        try {
          const response = await apiClient.put(`/classroom/assignments/${id}`, data);
          const updatedAssignment = response.data.data;
          set(state => ({
            assignments: state.assignments.map(a =>
              a.id === id ? updatedAssignment : a
            )
          }));
        } catch (error) {
          console.error('Error updating assignment:', error);
          throw error;
        }
      },

      deleteAssignment: async (id) => {
        try {
          await apiClient.delete(`/classroom/assignments/${id}`);
          set(state => ({
            assignments: state.assignments.filter(a => a.id !== id)
          }));
        } catch (error) {
          console.error('Error deleting assignment:', error);
          throw error;
        }
      },

      toggleSidebar: () => set(state => ({
        sidebarOpen: !state.sidebarOpen
      })),

      setActiveTab: (tab) => set({ activeTab: tab }),
    }),
    {
      name: 'teacher-storage',
      partialize: (state) => ({
        currentUser: state.currentUser,
        activeClassroomId: state.activeClassroomId,
        sidebarOpen: state.sidebarOpen,
      }),
    }
  )
);
```

#### 8.1.2 Analytics Store

**Ubicación:** `/src/stores/analyticsStore.ts`

```typescript
import { create } from 'zustand';

interface AnalyticsState {
  // Cached analytics data
  learningAnalytics: LearningAnalytics | null;
  engagementMetrics: EngagementMetrics | null;
  performanceInsights: StudentPerformanceInsight[];

  // Loading states
  loading: {
    analytics: boolean;
    engagement: boolean;
    insights: boolean;
  };

  // Filters
  dateRange: {
    start: string;
    end: string;
  };
  selectedModules: string[];

  // Actions
  fetchLearningAnalytics: (classroomId: string) => Promise<void>;
  fetchEngagementMetrics: (classroomId: string) => Promise<void>;
  fetchPerformanceInsights: (classroomId: string) => Promise<void>;
  setDateRange: (start: string, end: string) => void;
  setSelectedModules: (modules: string[]) => void;
}

export const useAnalyticsStore = create<AnalyticsState>((set, get) => ({
  learningAnalytics: null,
  engagementMetrics: null,
  performanceInsights: [],

  loading: {
    analytics: false,
    engagement: false,
    insights: false,
  },

  dateRange: {
    start: '',
    end: '',
  },
  selectedModules: [],

  fetchLearningAnalytics: async (classroomId) => {
    set(state => ({
      loading: { ...state.loading, analytics: true }
    }));

    try {
      const params = new URLSearchParams();
      const { dateRange } = get();
      if (dateRange.start) params.append('start_date', dateRange.start);
      if (dateRange.end) params.append('end_date', dateRange.end);

      const response = await apiClient.get(
        `/analytics/classroom/${classroomId}/learning?${params.toString()}`
      );

      set({ learningAnalytics: response.data.data });
    } catch (error) {
      console.error('Error fetching learning analytics:', error);
    } finally {
      set(state => ({
        loading: { ...state.loading, analytics: false }
      }));
    }
  },

  fetchEngagementMetrics: async (classroomId) => {
    set(state => ({
      loading: { ...state.loading, engagement: true }
    }));

    try {
      const response = await apiClient.get(
        `/analytics/classroom/${classroomId}/engagement`
      );

      set({ engagementMetrics: response.data.data });
    } catch (error) {
      console.error('Error fetching engagement metrics:', error);
    } finally {
      set(state => ({
        loading: { ...state.loading, engagement: false }
      }));
    }
  },

  fetchPerformanceInsights: async (classroomId) => {
    set(state => ({
      loading: { ...state.loading, insights: true }
    }));

    try {
      const response = await apiClient.get(
        `/analytics/classroom/${classroomId}/insights`
      );

      set({ performanceInsights: response.data.data.insights });
    } catch (error) {
      console.error('Error fetching performance insights:', error);
    } finally {
      set(state => ({
        loading: { ...state.loading, insights: false }
      }));
    }
  },

  setDateRange: (start, end) => set({ dateRange: { start, end } }),

  setSelectedModules: (modules) => set({ selectedModules: modules }),
}));
```

### 8.2 Custom Hooks

**Purpose:** Encapsular lógica de negocio y facilitar reutilización.

#### 8.2.1 useClassroomData

Ya documentado anteriormente. Ver sección 3.4.

#### 8.2.2 useAnalytics

**Ubicación:** `/src/apps/teacher/hooks/useAnalytics.ts`

```typescript
import { useState, useEffect } from 'react';
import { apiClient } from '@/services/api/apiClient';
import type { LearningAnalytics, EngagementMetrics } from '../types';

export function useAnalytics(classroomId: string) {
  const [learningAnalytics, setLearningAnalytics] = useState<LearningAnalytics | null>(null);
  const [engagementMetrics, setEngagementMetrics] = useState<EngagementMetrics | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const fetchAnalytics = async () => {
      try {
        setLoading(true);
        setError(null);

        const [analyticsRes, engagementRes] = await Promise.all([
          apiClient.get(`/analytics/classroom/${classroomId}/learning`),
          apiClient.get(`/analytics/classroom/${classroomId}/engagement`),
        ]);

        setLearningAnalytics(analyticsRes.data.data);
        setEngagementMetrics(engagementRes.data.data);
      } catch (err) {
        setError(err instanceof Error ? err.message : 'Unknown error');
      } finally {
        setLoading(false);
      }
    };

    if (classroomId) {
      fetchAnalytics();
    }
  }, [classroomId]);

  const refresh = async () => {
    if (!classroomId) return;

    try {
      setLoading(true);
      const [analyticsRes, engagementRes] = await Promise.all([
        apiClient.get(`/analytics/classroom/${classroomId}/learning`),
        apiClient.get(`/analytics/classroom/${classroomId}/engagement`),
      ]);

      setLearningAnalytics(analyticsRes.data.data);
      setEngagementMetrics(engagementRes.data.data);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Unknown error');
    } finally {
      setLoading(false);
    }
  };

  return {
    learningAnalytics,
    engagementMetrics,
    loading,
    error,
    refresh,
  };
}
```

### 8.3 Data Flow Patterns

**Pattern 1: Page fetches → Store updates → Components consume**

```typescript
// TeacherDashboardPage.tsx
function TeacherDashboardPage() {
  const { fetchClassrooms, classrooms } = useTeacherStore();

  useEffect(() => {
    fetchClassrooms();
  }, []);

  return <TeacherDashboard classrooms={classrooms} />;
}
```

**Pattern 2: Custom hook manages local state → Component renders**

```typescript
// StudentMonitoringPanel.tsx
function StudentMonitoringPanel({ classroomId }: Props) {
  const { students, loading, error, refresh } = useStudentMonitoring(classroomId);

  if (loading) return <LoadingSpinner />;
  if (error) return <ErrorMessage error={error} />;

  return (
    <div>
      {students.map(student => (
        <StudentStatusCard key={student.id} student={student} />
      ))}
    </div>
  );
}
```

**Pattern 3: Optimistic updates with rollback**

```typescript
// In store action
deleteAssignment: async (id) => {
  // Save current state for rollback
  const previousAssignments = get().assignments;

  // Optimistic update
  set(state => ({
    assignments: state.assignments.filter(a => a.id !== id)
  }));

  try {
    await apiClient.delete(`/classroom/assignments/${id}`);
  } catch (error) {
    // Rollback on error
    set({ assignments: previousAssignments });
    console.error('Error deleting assignment:', error);
    throw error;
  }
},
```

---

## 9. Best Practices

### 9.1 Component Development

**9.1.1 Use TypeScript Strictly**

```typescript
// ✅ Good: Fully typed props
interface StudentCardProps {
  student: StudentMonitoring;
  onClick: (id: string) => void;
  className?: string;
}

export const StudentCard: React.FC<StudentCardProps> = ({
  student,
  onClick,
  className
}) => {
  // Implementation
};

// ❌ Bad: Any types
export const StudentCard = ({ student, onClick }: any) => {
  // Implementation
};
```

**9.1.2 Component Composition**

```typescript
// ✅ Good: Small, composable components
function TeacherDashboard() {
  return (
    <div>
      <DashboardHeader />
      <DashboardStats />
      <DashboardContent />
    </div>
  );
}

// ❌ Bad: Monolithic component
function TeacherDashboard() {
  return (
    <div>
      {/* 500 lines of JSX */}
    </div>
  );
}
```

**9.1.3 Extract Complex Logic to Hooks**

```typescript
// ✅ Good: Logic in custom hook
function useAssignmentForm(classroomId: string) {
  const [formData, setFormData] = useState(initialData);
  const [errors, setErrors] = useState({});

  const validate = () => {
    // Validation logic
  };

  const handleSubmit = async () => {
    // Submission logic
  };

  return { formData, errors, validate, handleSubmit };
}

function AssignmentForm() {
  const { formData, errors, validate, handleSubmit } = useAssignmentForm(classroomId);
  // Render UI
}

// ❌ Bad: All logic in component
function AssignmentForm() {
  const [formData, setFormData] = useState(initialData);
  // 100+ lines of logic mixed with JSX
}
```

### 9.2 Performance Optimization

**9.2.1 Memoization**

```typescript
// ✅ Use React.memo for expensive renders
export const StudentCard = React.memo<StudentCardProps>(
  ({ student, onClick }) => {
    // Expensive rendering logic
  },
  (prevProps, nextProps) => {
    // Custom comparison
    return prevProps.student.id === nextProps.student.id &&
           prevProps.student.status === nextProps.student.status;
  }
);

// ✅ Use useMemo for expensive computations
const sortedStudents = useMemo(() => {
  return students.sort((a, b) => b.score_average - a.score_average);
}, [students]);

// ✅ Use useCallback for function props
const handleStudentClick = useCallback((id: string) => {
  navigate(`/teacher/students/${id}`);
}, [navigate]);
```

**9.2.2 Lazy Loading**

```typescript
// ✅ Lazy load heavy components
const AnalyticsDashboard = lazy(() =>
  import('../components/analytics/LearningAnalyticsDashboard')
);

function TeacherDashboard() {
  return (
    <Suspense fallback={<LoadingSpinner />}>
      {activeTab === 'analytics' && (
        <AnalyticsDashboard classroomId={classroomId} />
      )}
    </Suspense>
  );
}
```

**9.2.3 Virtualization for Long Lists**

```typescript
// ✅ Use react-window for large lists
import { FixedSizeList } from 'react-window';

function StudentList({ students }: Props) {
  return (
    <FixedSizeList
      height={600}
      itemCount={students.length}
      itemSize={100}
      width="100%"
    >
      {({ index, style }) => (
        <div style={style}>
          <StudentCard student={students[index]} />
        </div>
      )}
    </FixedSizeList>
  );
}
```

### 9.3 Error Handling

**9.3.1 Error Boundaries**

```typescript
// ErrorBoundary.tsx
class ErrorBoundary extends React.Component<Props, State> {
  state = { hasError: false, error: null };

  static getDerivedStateFromError(error: Error) {
    return { hasError: true, error };
  }

  componentDidCatch(error: Error, errorInfo: ErrorInfo) {
    console.error('Error caught by boundary:', error, errorInfo);
    // Log to error tracking service
  }

  render() {
    if (this.state.hasError) {
      return <ErrorFallback error={this.state.error} />;
    }

    return this.props.children;
  }
}

// Usage
<ErrorBoundary>
  <TeacherDashboard />
</ErrorBoundary>
```

**9.3.2 API Error Handling**

```typescript
// ✅ Consistent error handling pattern
async function fetchStudents(classroomId: string) {
  try {
    const response = await apiClient.get(`/students?classroom_id=${classroomId}`);
    return response.data.data;
  } catch (error) {
    if (axios.isAxiosError(error)) {
      if (error.response?.status === 404) {
        throw new Error('Classroom not found');
      } else if (error.response?.status === 403) {
        throw new Error('Access denied');
      }
    }
    throw new Error('Failed to fetch students');
  }
}
```

### 9.4 Accessibility

**9.4.1 Semantic HTML**

```typescript
// ✅ Good: Semantic elements
<nav aria-label="Teacher navigation">
  <ul>
    <li><a href="/dashboard">Dashboard</a></li>
    <li><a href="/students">Students</a></li>
  </ul>
</nav>

// ❌ Bad: Div soup
<div className="nav">
  <div className="nav-item" onClick={handleClick}>Dashboard</div>
</div>
```

**9.4.2 ARIA Labels**

```typescript
// ✅ Proper ARIA attributes
<button
  aria-label="Close modal"
  aria-pressed={isOpen}
  onClick={handleClose}
>
  <X />
</button>

<input
  type="search"
  aria-label="Search students"
  aria-describedby="search-help"
/>
<p id="search-help">Enter student name or ID</p>
```

**9.4.3 Keyboard Navigation**

```typescript
// ✅ Support keyboard navigation
function StudentCard({ student, onClick }: Props) {
  const handleKeyDown = (e: React.KeyboardEvent) => {
    if (e.key === 'Enter' || e.key === ' ') {
      e.preventDefault();
      onClick(student.id);
    }
  };

  return (
    <div
      role="button"
      tabIndex={0}
      onClick={() => onClick(student.id)}
      onKeyDown={handleKeyDown}
      className="student-card"
    >
      {student.full_name}
    </div>
  );
}
```

### 9.5 Testing

**9.5.1 Component Tests**

```typescript
// StudentCard.test.tsx
import { render, screen, fireEvent } from '@testing-library/react';
import { StudentCard } from './StudentCard';

describe('StudentCard', () => {
  const mockStudent: StudentMonitoring = {
    id: '1',
    full_name: 'Test Student',
    status: 'active',
    score_average: 85,
    // ... other required fields
  };

  it('renders student name', () => {
    render(<StudentCard student={mockStudent} onClick={jest.fn()} />);
    expect(screen.getByText('Test Student')).toBeInTheDocument();
  });

  it('calls onClick when clicked', () => {
    const handleClick = jest.fn();
    render(<StudentCard student={mockStudent} onClick={handleClick} />);

    fireEvent.click(screen.getByRole('button'));
    expect(handleClick).toHaveBeenCalledWith('1');
  });

  it('shows correct status badge', () => {
    render(<StudentCard student={mockStudent} onClick={jest.fn()} />);
    expect(screen.getByText('🟢 Active')).toBeInTheDocument();
  });
});
```

**9.5.2 Hook Tests**

```typescript
// useStudentMonitoring.test.ts
import { renderHook, waitFor } from '@testing-library/react';
import { useStudentMonitoring } from './useStudentMonitoring';
import { apiClient } from '@/services/api/apiClient';

jest.mock('@/services/api/apiClient');

describe('useStudentMonitoring', () => {
  it('fetches students on mount', async () => {
    const mockStudents = [{ id: '1', full_name: 'Test' }];
    (apiClient.get as jest.Mock).mockResolvedValue({
      data: { data: { students: mockStudents } }
    });

    const { result } = renderHook(() => useStudentMonitoring('classroom-1'));

    await waitFor(() => {
      expect(result.current.loading).toBe(false);
    });

    expect(result.current.students).toEqual(mockStudents);
  });
});
```

---

## Conclusión

Esta documentación cubre de manera exhaustiva la **Teacher Application UI** del GAMILIT Platform v2. Incluye:

- Arquitectura y estructura de componentes
- Interfaces de datos y tipos TypeScript
- Implementación de features principales
- Integración con state management (Zustand)
- Patrones de desarrollo y best practices
- Estrategias de optimización y testing

**Próximos Pasos:**

1. Completar implementación de componentes faltantes (ver sección de componentes NO implementados)
2. Integrar con APIs reales del backend
3. Agregar más tests unitarios y de integración
4. Optimizar performance en listas largas
5. Mejorar accesibilidad (WCAG 2.1 AA)
6. Documentar flujos de usuario completos

**Referencias:**

- Repositorio: `/src/apps/teacher/`
- Tipos: `/src/apps/teacher/types/index.ts`
- Hooks: `/src/apps/teacher/hooks/`
- Componentes Compartidos: `/src/shared/components/`
- Documentación de Backend: `/docs/02-arquitectura/API-ENDPOINTS.md`

---

**Última Actualización:** 2025-10-28
**Autor:** Equipo de Desarrollo GAMILIT
**Versión del Documento:** 1.0
