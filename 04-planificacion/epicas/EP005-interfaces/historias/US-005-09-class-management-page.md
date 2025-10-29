# US-005-09: ClassManagementPage - Teacher Class Management

## Información Básica

- **ID**: US-005-09
- **Título**: ClassManagementPage - Gestión de Clases y Grupos
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 3 - Teacher Suite
- **Sprint**: TBD
- **Estimación**: 8 Story Points
- **Complejidad**: Media
- **Prioridad**: Alta
- **Estado**: Pendiente
- **Rol**: Teacher

---

## Historia de Usuario

**Como** profesor de la plataforma Gamilit
**Quiero** gestionar todas mis clases, crear grupos de trabajo, matricular estudiantes y organizar el contenido educativo
**Para** administrar eficientemente mi carga docente, personalizar la experiencia de aprendizaje por grupos y mantener mi estructura académica organizada

---

## Criterios de Aceptación

### CA-01: Vista de Lista de Clases
**Dado** que un profesor accede a /teacher/classes
**Cuando** la página se carga
**Entonces** debe visualizar:
- Lista de todas sus clases con cards: nombre, grado, materia, # estudiantes, estado (activa/archivada)
- Filtros: por materia, por grado, por estado, por año escolar
- Buscador de clases
- Botón [+ Nueva Clase] prominente
- Ordenamiento: por nombre, por fecha creación, por # estudiantes
- Vista de lista o grid (toggle)

### CA-02: Creación de Nueva Clase
**Dado** que el profesor hace clic en [+ Nueva Clase]
**Cuando** completa el formulario
**Entonces** debe ingresar:
- Nombre de la clase (requerido)
- Materia/asignatura (dropdown)
- Grado escolar (dropdown)
- Sección (A, B, C, etc.)
- Año escolar (2024-2025)
- Descripción (opcional)
- Código de acceso (generado automáticamente, editable)
- Capacidad máxima de estudiantes
- [Guardar] [Cancelar]
Y el sistema debe:
- Validar datos obligatorios
- Generar código único de 6 caracteres
- Crear la clase en BD
- Redirigir a vista detalle de la clase

### CA-03: Vista Detalle de Clase
**Dado** que el profesor selecciona una clase
**Cuando** accede al detalle
**Entonces** debe ver tabs:
- **Información**: Datos generales, editar, archivar, eliminar
- **Estudiantes**: Lista de matriculados con acciones
- **Grupos**: Grupos de trabajo dentro de la clase
- **Contenido**: Módulos y actividades asignadas
- **Calendario**: Eventos y tareas programadas
- **Estadísticas**: Rendimiento general de la clase

### CA-04: Gestión de Estudiantes
**Dado** que el profesor está en tab "Estudiantes"
**Cuando** gestiona matriculación
**Entonces** puede:
- Ver lista completa con: avatar, nombre, último acceso, progreso, calificación
- Filtrar por estado: activo, inactivo, suspendido
- Buscar estudiantes
- [+ Agregar Estudiante]: Por email, por código, desde lista institucional
- [Remover Estudiante]: Con confirmación y opciones (mantener datos, eliminar todo)
- [Transferir a Otra Clase]
- Acciones masivas: seleccionar múltiples, aplicar acción
- Exportar lista como CSV/Excel

### CA-05: Creación de Grupos de Trabajo
**Dado** que el profesor está en tab "Grupos"
**Cuando** crea un grupo
**Entonces** debe:
- Ver lista de grupos existentes
- [+ Crear Grupo]: Nombre, descripción, # máximo de integrantes
- Asignar estudiantes: drag & drop o selección múltiple
- Opción "Crear grupos automáticamente": por nivel, por aleatorio, por compatibilidad
- Editar grupos: cambiar integrantes, renombrar, eliminar
- Asignar tareas específicas a grupos
- Ver estadísticas por grupo

### CA-06: Asignación de Contenido
**Dado** que el profesor está en tab "Contenido"
**Cuando** asigna módulos/actividades
**Entonces** puede:
- Ver contenido ya asignado con fechas y estado
- [+ Asignar Contenido]:
  - Seleccionar módulo o actividad del catálogo
  - Fecha de inicio y fin
  - Configurar disponibilidad (inmediata, programada)
  - Opciones: obligatorio/opcional, con calificación/sin calificación
- Reordenar secuencia de contenido (drag & drop)
- Duplicar asignaciones a otras clases
- Ver progreso de completación por actividad
- [Revocar Asignación] con confirmación

### CA-07: Código de Acceso y Matriculación
**Dado** que la clase está creada
**Cuando** el profesor comparte el código
**Entonces** el sistema debe:
- Mostrar código de 6 caracteres único y visible
- Botón [Copiar Código] con confirmación visual
- Botón [Regenerar Código] (invalida el anterior)
- Opción [Compartir por Email]: envía invitación a lista de emails
- Configuración: permitir auto-matriculación, requiere aprobación
- Límite de usos del código (ilimitado o específico)
- Fecha de expiración del código (opcional)

### CA-08: Archivar y Eliminar Clases
**Dado** que una clase ha finalizado
**Cuando** el profesor archiva o elimina
**Entonces** debe:
- [Archivar Clase]: Oculta de lista activa, mantiene todos los datos, permite restaurar
- [Eliminar Clase]: Modal de confirmación:
  - Advertencia de eliminación permanente
  - Checkbox: "He respaldado los datos necesarios"
  - Opción: "Exportar datos antes de eliminar"
  - Botón [Cancelar] [Eliminar Permanentemente]
- Clases archivadas accesibles en filtro "Archivadas"

### CA-09: Calendario de Clase
**Dado** que el profesor visualiza el calendario
**Cuando** programa eventos
**Entonces** puede:
- Ver calendario mensual con eventos marcados
- Tipos de eventos: clase, examen, entrega, reunión
- [+ Nuevo Evento]: título, fecha/hora, tipo, descripción, recordatorios
- Vista de agenda (lista cronológica)
- Sincronización con Google Calendar/Outlook
- Notificaciones automáticas a estudiantes

### CA-10: Estadísticas de Clase
**Dado** que el profesor accede a estadísticas
**Cuando** visualiza analytics
**Entonces** debe ver:
- Gráfico de distribución de calificaciones
- Tasa de completación de actividades
- Estudiantes más activos
- Estudiantes en riesgo
- Progreso promedio del grupo
- Comparación con otras clases del mismo nivel
- Exportar reporte como PDF

---

## Notas Técnicas

### Frontend Components
```
src/pages/teacher/classes/
├── ClassManagementPage.tsx
├── ClassListView.tsx
├── ClassDetailPage.tsx
├── CreateClassModal.tsx
├── StudentManagement.tsx
├── GroupManagement.tsx
├── ContentAssignment.tsx
├── ClassCalendar.tsx
└── ClassStatistics.tsx
```

### TypeScript Interfaces
```typescript
interface Class {
  id: string;
  name: string;
  subject: string;
  grade: string;
  section: string;
  schoolYear: string;
  description?: string;
  teacherId: string;
  accessCode: string;
  maxStudents: number;
  currentStudents: number;
  status: 'active' | 'archived';
  createdAt: Date;
  settings: ClassSettings;
}

interface ClassSettings {
  allowSelfEnrollment: boolean;
  requireApproval: boolean;
  codeExpiresAt?: Date;
  codeUsageLimit?: number;
}

interface StudentEnrollment {
  id: string;
  userId: string;
  classId: string;
  enrolledAt: Date;
  status: 'active' | 'inactive' | 'suspended';
  role: 'student' | 'monitor';
}

interface WorkGroup {
  id: string;
  classId: string;
  name: string;
  description: string;
  maxMembers: number;
  members: string[];          // User IDs
  createdBy: string;
  createdAt: Date;
}

interface ContentAssignment {
  id: string;
  classId: string;
  contentId: string;
  contentType: 'module' | 'activity' | 'evaluation';
  startDate: Date;
  endDate?: Date;
  isRequired: boolean;
  hasGrade: boolean;
  order: number;
  completionRate: number;
}
```

### Backend API Endpoints
```typescript
// GET /api/teacher/classes/:teacherId
// POST /api/teacher/classes
// PUT /api/teacher/classes/:classId
// DELETE /api/teacher/classes/:classId
// POST /api/teacher/classes/:classId/archive
// POST /api/teacher/classes/:classId/restore

// GET /api/teacher/classes/:classId/students
// POST /api/teacher/classes/:classId/students
// DELETE /api/teacher/classes/:classId/students/:studentId

// GET /api/teacher/classes/:classId/groups
// POST /api/teacher/classes/:classId/groups
// PUT /api/teacher/classes/:classId/groups/:groupId
// DELETE /api/teacher/classes/:classId/groups/:groupId

// GET /api/teacher/classes/:classId/content
// POST /api/teacher/classes/:classId/content/assign
// DELETE /api/teacher/classes/:classId/content/:assignmentId

// GET /api/teacher/classes/:classId/statistics
// POST /api/teacher/classes/:classId/regenerate-code
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Página de gestión de clases implementada
- [ ] CRUD completo de clases
- [ ] Sistema de códigos de acceso
- [ ] Gestión de estudiantes funcional
- [ ] Creación y gestión de grupos
- [ ] Asignación de contenido
- [ ] Calendario integrado
- [ ] Estadísticas visuales
- [ ] Diseño responsive

### Backend
- [ ] API endpoints completos
- [ ] Schema de BD
- [ ] Validaciones de negocio
- [ ] Sistema de códigos únicos
- [ ] Lógica de matriculación
- [ ] Cálculo de estadísticas

### Testing
- [ ] Tests unitarios (>80%)
- [ ] Tests de integración
- [ ] Tests E2E
- [ ] Tests de seguridad (permisos)

### Documentación
- [ ] API documentation
- [ ] Guía de uso para profesores
- [ ] Manual de creación de clases

---

## Dependencias

### Depende de
- **US-005-08**: TeacherDashboardPage - Navegación
- **US-001-01**: Autenticación - Roles de profesor
- **EPIC-003**: Contenido educativo disponible

### Bloquea a
- **US-005-10**: StudentAnalyticsPage - Datos de clases
- **US-005-11**: ContentCreatorPage - Asignación de contenido
- **US-005-12**: GradebookPage - Calificaciones por clase

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Códigos duplicados | Baja | Alto | Generación con verificación de unicidad |
| Eliminación accidental de clases | Media | Alto | Confirmaciones múltiples, soft delete |
| Complejidad de grupos automáticos | Media | Medio | Algoritmos simples, iteración según feedback |

---

## Estimación Detallada (8 SP = 1.5 días)

| Tarea | Horas |
|-------|-------|
| Diseño UX/UI | 6h |
| Componentes frontend | 10h |
| API endpoints | 8h |
| Sistema de códigos | 4h |
| Gestión de grupos | 6h |
| Testing | 8h |
| Documentación | 4h |
| **TOTAL** | **46h** |

---

## Tags

#teacher-interface #class-management #groups #enrollment #content-assignment #teacher-tools #pending #phase3

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente
**Versión**: 1.0
