# US-005-12: GradebookPage - Teacher Gradebook

## Información Básica

- **ID**: US-005-12
- **Título**: GradebookPage - Libro de Calificaciones
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 3 - Teacher Suite
- **Sprint**: TBD
- **Estimación**: 3 Story Points
- **Complejidad**: Baja-Media
- **Prioridad**: Alta
- **Estado**: Pendiente
- **Rol**: Teacher

---

## Historia de Usuario

**Como** profesor de la plataforma Gamilit
**Quiero** acceder a un libro de calificaciones digital donde pueda ver, editar, calcular y exportar todas las notas de mis estudiantes
**Para** gestionar eficientemente las evaluaciones, mantener registros académicos actualizados y generar reportes de calificaciones

---

## Criterios de Aceptación

### CA-01: Vista de Tabla de Calificaciones
**Dado** que un profesor accede a /teacher/gradebook
**Cuando** selecciona una clase
**Entonces** debe ver:
- Tabla matricial: Filas = Estudiantes, Columnas = Actividades/Evaluaciones
- Primera columna: Avatar, Nombre, ID estudiante
- Por celda: Calificación numérica, indicador visual de rendimiento
- Última columna: Promedio final calculado automáticamente
- Filtros: Por módulo, por tipo de actividad, por período
- Códigos de color:
  - Verde: >85% (Excelente)
  - Azul: 70-85% (Bueno)
  - Amarillo: 50-70% (Regular)
  - Rojo: <50% (Insuficiente)
  - Gris: Sin calificar/Pendiente

### CA-02: Edición de Calificaciones
**Dado** que el profesor necesita ajustar una nota
**Cuando** hace clic en una celda
**Entonces** puede:
- Editar calificación directamente inline
- Rango válido: 0-100 o escala personalizada
- Agregar comentario/retroalimentación privada al estudiante
- Marcar como: Ausente, Excusado, Pendiente, Exento
- Guardar automáticamente al cambiar de celda
- Registro de cambios (audit log)
- Notificar estudiante de nueva calificación (opcional)

### CA-03: Cálculo Automático de Promedios
**Dado** que existen múltiples calificaciones
**Cuando** el sistema calcula promedios
**Entonces** debe:
- Calcular promedio ponderado según configuración:
  - Por categoría (tareas 30%, exámenes 50%, participación 20%)
  - Por módulo (cada módulo vale X%)
  - Promedio simple (todas las actividades pesan igual)
- Excluir calificaciones marcadas como "Exento"
- Mostrar promedio parcial si no todas las actividades están calificadas
- Actualizar en tiempo real al cambiar cualquier calificación
- Redondeo configurable: sin decimales, 1 decimal, 2 decimales

### CA-04: Configuración de Escala de Calificación
**Dado** que el profesor configura el gradebook
**Cuando** accede a configuración
**Entonces** puede definir:
- Escala numérica: 0-100, 0-10, 0-20, personalizada
- Escala de letras: A/B/C/D/F con rangos configurables
- Escala descriptiva: Excelente/Bueno/Regular/Insuficiente
- Configurar pesos por categoría de actividad
- Configurar política de redondeo
- Configurar qué mostrar a estudiantes (solo final, detalle completo)

### CA-05: Vista de Estudiante Individual
**Dado** que el profesor selecciona un estudiante
**Cuando** accede a su detalle
**Entonces** debe ver:
- Todas las calificaciones del estudiante en timeline
- Gráfico de evolución de rendimiento
- Resumen por módulo
- Actividades pendientes de calificación
- Comentarios previos del profesor
- Opciones:
  - [Enviar Reporte al Estudiante/Padre]
  - [Programar Tutoría]
  - [Agregar Nota Privada]

### CA-06: Calificación Masiva
**Dado** que hay actividades pendientes de calificar
**Cuando** el profesor usa calificación masiva
**Entonces** puede:
- Seleccionar una actividad específica
- Ver lista de todos los estudiantes y sus respuestas/entregas
- Calificar rápidamente con teclado (Tab para avanzar)
- Aplicar misma calificación a grupo de estudiantes
- Usar rúbricas predefinidas para evaluación rápida
- Ver respuestas lado a lado para comparación
- Marcar varios como "Pendiente de revisión"

### CA-07: Rúbricas de Evaluación
**Dado** que el profesor usa rúbricas
**Cuando** califica con rúbrica
**Entonces** debe:
- Crear rúbricas con criterios y niveles de desempeño
- Ejemplo: Criterio "Argumentación": Excelente (5), Bueno (4), Regular (3), Insuficiente (2)
- Asignar nivel por criterio con un clic
- Cálculo automático de calificación final basado en rúbrica
- Guardar rúbricas para reutilizar
- Compartir rúbricas con otros profesores

### CA-08: Exportación de Calificaciones
**Dado** que el profesor necesita reportes
**Cuando** exporta calificaciones
**Entonces** puede elegir:
- Formato: Excel, CSV, PDF
- Alcance: Clase completa, Estudiante individual, Módulo específico
- Contenido: Solo promedios, Detalle completo, Con comentarios
- Layout: Tabla matricial, Lista por estudiante
- Incluir: Gráficos, Estadísticas, Firmas (para oficial)
- Templates predefinidos según institución

### CA-09: Estadísticas de Clase
**Dado** que el profesor visualiza estadísticas
**Cuando** accede a la sección de stats
**Entonces** debe ver:
- Promedio de la clase
- Mediana, moda, desviación estándar
- Distribución de calificaciones (histograma)
- Actividades con menor/mayor rendimiento
- Comparación con otras clases (si tiene múltiples)
- Tendencia temporal (mejorando/estable/declinando)

### CA-10: Notificaciones y Recordatorios
**Dado** que hay eventos importantes
**Cuando** el sistema detecta
**Entonces** debe notificar:
- Entregas pendientes de calificar (más de 3 días)
- Estudiantes con más de 2 actividades sin calificación
- Cambio significativo en rendimiento de estudiante (alerta)
- Plazo próximo de cierre de período
- Recordatorio de envío de boletines

---

## Notas Técnicas

### Frontend Components
```
src/pages/teacher/gradebook/
├── GradebookPage.tsx
├── GradeTable.tsx
├── GradeCell.tsx
├── StudentGradeView.tsx
├── MassGrading.tsx
├── RubricEditor.tsx
├── GradeExporter.tsx
└── GradeStats.tsx
```

### TypeScript Interfaces
```typescript
interface GradebookEntry {
  studentId: string;
  activityId: string;
  grade: number | null;
  status: 'graded' | 'pending' | 'absent' | 'excused' | 'exempt';
  comments?: string;
  gradedBy: string;
  gradedAt?: Date;
  rubricUsed?: string;
}

interface GradeConfiguration {
  classId: string;
  scale: 'numeric' | 'letter' | 'descriptive';
  maxPoints: number;
  minPassing: number;
  weights: {
    category: string;
    weight: number;
  }[];
  roundingPolicy: 'none' | 'up' | 'down' | 'nearest';
  decimals: number;
}

interface Rubric {
  id: string;
  name: string;
  criteria: Criterion[];
  totalPoints: number;
}

interface Criterion {
  name: string;
  description: string;
  levels: {
    level: string;
    description: string;
    points: number;
  }[];
}
```

### Backend API Endpoints
```typescript
// GET /api/teacher/gradebook/:classId
// PUT /api/teacher/gradebook/grade
// PUT /api/teacher/gradebook/grade/bulk
// GET /api/teacher/gradebook/student/:studentId
// POST /api/teacher/gradebook/export
// GET /api/teacher/gradebook/statistics/:classId
// POST /api/teacher/rubric
// GET /api/teacher/rubrics
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Página de gradebook implementada
- [ ] Tabla de calificaciones editable
- [ ] Cálculo automático de promedios
- [ ] Configuración de escalas
- [ ] Vista de estudiante individual
- [ ] Calificación masiva
- [ ] Sistema de rúbricas
- [ ] Exportación de reportes
- [ ] Estadísticas visuales
- [ ] Notificaciones automáticas

### Backend
- [ ] API endpoints completos
- [ ] Cálculo de promedios ponderados
- [ ] Sistema de audit log
- [ ] Generación de PDFs/Excel

### Testing
- [ ] Tests unitarios
- [ ] Tests de cálculos de promedio
- [ ] Tests de exportación

### Documentación
- [ ] API documentation
- [ ] Guía de uso de gradebook
- [ ] Manual de rúbricas

---

## Dependencias

### Depende de
- **US-005-09**: ClassManagementPage - Datos de clases
- **US-005-10**: StudentAnalyticsPage - Métricas de rendimiento
- **EPIC-003**: Actividades completadas

---

## Estimación Detallada (3 SP = 0.5 días)

| Tarea | Horas |
|-------|-------|
| Diseño UX/UI | 4h |
| Tabla de calificaciones | 8h |
| Cálculo de promedios | 4h |
| Sistema de rúbricas | 6h |
| Exportación | 4h |
| Testing | 4h |
| **TOTAL** | **30h** |

---

## Tags

#teacher-interface #gradebook #grading #rubrics #academic-records #reports #pending #phase3

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente
**Versión**: 1.0
