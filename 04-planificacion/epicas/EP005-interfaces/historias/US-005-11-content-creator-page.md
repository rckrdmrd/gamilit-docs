# US-005-11: ContentCreatorPage - Teacher Content Creation

## Información Básica

- **ID**: US-005-11
- **Título**: ContentCreatorPage - Creador de Contenido Educativo
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 3 - Teacher Suite
- **Sprint**: TBD
- **Estimación**: 3 Story Points
- **Complejidad**: Baja-Media
- **Prioridad**: Media
- **Estado**: Pendiente
- **Rol**: Teacher

---

## Historia de Usuario

**Como** profesor de la plataforma Gamilit
**Quiero** crear y editar contenido educativo personalizado, tareas y evaluaciones adaptadas a mis necesidades
**Para** complementar el contenido existente, personalizar la experiencia de aprendizaje y evaluar competencias específicas

---

## Criterios de Aceptación

### CA-01: Vista Principal de Creación
**Dado** que un profesor accede a /teacher/content/create
**Cuando** la página se carga
**Entonces** debe ver:
- Opciones de creación: [Tarea], [Evaluación], [Actividad Personalizada], [Recurso]
- Mis Contenidos Creados: lista con filtros
- Templates predefinidos para agilizar creación
- [Importar desde...]: archivo, otra plataforma

### CA-02: Creación de Tarea
**Dado** que el profesor crea una tarea
**Cuando** completa el formulario
**Entonces** debe ingresar:
- Título (requerido)
- Descripción detallada (editor rich text)
- Instrucciones para estudiantes
- Tipo: Individual o Grupal
- Formato de entrega: Texto, Archivo, URL, Multimedia
- Fecha límite y hora
- Puntos o calificación (0-100)
- Criterios de evaluación (rúbrica opcional)
- Archivos adjuntos de referencia
- Configuración: permitir entregas tardías, reenvíos

### CA-03: Creación de Evaluación/Examen
**Dado** que el profesor crea una evaluación
**Cuando** diseña el examen
**Entonces** puede:
- Agregar preguntas de múltiples tipos:
  - Opción múltiple
  - Verdadero/Falso
  - Respuesta corta
  - Ensayo (texto largo)
  - Relacionar columnas
  - Ordenar secuencia
- Por pregunta configurar:
  - Puntos asignados
  - Retroalimentación por respuesta
  - Respuesta correcta (para auto-calificación)
- Banco de preguntas: guardar preguntas para reutilizar
- Configuración de evaluación:
  - Tiempo límite
  - Intentos permitidos
  - Mostrar respuestas después de envío
  - Orden aleatorio de preguntas
  - Fecha de disponibilidad

### CA-04: Editor Rich Text
**Dado** que el profesor escribe contenido
**Cuando** usa el editor
**Entonces** debe tener:
- Formato de texto: negrita, cursiva, subrayado, tamaño, color
- Insertar elementos: imágenes, videos, enlaces, tablas
- Ecuaciones matemáticas (LaTeX support)
- Bloques de código con syntax highlighting
- Listas numeradas y con viñetas
- Vista previa en tiempo real
- Auto-guardado cada 30 segundos

### CA-05: Asignación de Contenido Creado
**Dado** que el contenido está creado
**Cuando** el profesor lo asigna
**Entonces** puede:
- Seleccionar clases destinatarias (múltiple selección)
- Fecha de inicio y fin
- Visibilidad: inmediata o programada
- Notificar estudiantes automáticamente
- Duplicar a otras clases con un clic

### CA-06: Templates y Plantillas
**Dado** que existen templates predefinidos
**Cuando** el profesor los usa
**Entonces** debe ver:
- Categorías: Ciencias, Matemáticas, Historia, etc.
- Por template: vista previa, descripción, rating de otros profesores
- Botón [Usar Template] → carga estructura editable
- Opción: Guardar mi contenido como template
- Compartir templates con otros profesores de la institución

### CA-07: Gestión de Contenido Creado
**Dado** que el profesor tiene contenido previo
**Cuando** accede a "Mis Contenidos"
**Entonces** puede:
- Ver lista filtrable: por tipo, por fecha, por clase asignada
- Acciones: [Editar], [Duplicar], [Eliminar], [Compartir]
- Ver estadísticas: veces asignado, completación, puntuación promedio
- Buscar contenido específico
- Exportar contenido como respaldo

### CA-08: Importación de Contenido
**Dado** que el profesor tiene contenido externo
**Cuando** importa archivos
**Entonces** puede:
- Formatos soportados: Word, PDF, Google Docs, Moodle XML
- Parser inteligente que extrae estructura
- Revisión antes de guardar
- Conversión de formato manteniendo estilos

### CA-09: Recursos Multimedia
**Dado** que el profesor agrega multimedia
**Cuando** sube archivos
**Entonces** debe:
- Soportar: imágenes (JPG, PNG), videos (MP4, YouTube links), audio (MP3), docs (PDF)
- Límites: hasta 50MB por archivo
- Validación de tipos de archivo
- Previsualización antes de guardar
- Organización en biblioteca de medios

### CA-10: Revisión y Preview
**Dado** que el contenido está completo
**Cuando** el profesor hace preview
**Entonces** debe:
- Ver exactamente cómo lo verá el estudiante
- Probar interactividad (si aplica)
- Validar que no falten datos requeridos
- Checklist de calidad: instrucciones claras, criterios definidos, fechas configuradas
- [Guardar Borrador] o [Publicar]

---

## Notas Técnicas

### Frontend Components
```
src/pages/teacher/content/
├── ContentCreatorPage.tsx
├── TaskCreator.tsx
├── EvaluationCreator.tsx
├── QuestionBank.tsx
├── RichTextEditor.tsx
├── TemplateGallery.tsx
└── ContentLibrary.tsx
```

### TypeScript Interfaces
```typescript
interface ContentItem {
  id: string;
  type: 'task' | 'evaluation' | 'activity' | 'resource';
  title: string;
  description: string;
  instructions: string;
  teacherId: string;
  status: 'draft' | 'published';
  createdAt: Date;
  updatedAt: Date;
}

interface Task extends ContentItem {
  type: 'task';
  deliveryFormat: 'text' | 'file' | 'url' | 'multimedia';
  isGroup: boolean;
  dueDate?: Date;
  points: number;
  rubric?: Rubric;
  attachments: File[];
  settings: TaskSettings;
}

interface Evaluation extends ContentItem {
  type: 'evaluation';
  questions: Question[];
  timeLimit?: number;
  maxAttempts: number;
  showAnswersAfter: boolean;
  randomizeQuestions: boolean;
  availableFrom?: Date;
  availableUntil?: Date;
}

interface Question {
  id: string;
  type: 'multiple_choice' | 'true_false' | 'short_answer' | 'essay' | 'matching' | 'ordering';
  text: string;
  points: number;
  options?: string[];
  correctAnswer?: any;
  feedback?: string;
}
```

### Backend API Endpoints
```typescript
// POST /api/teacher/content/task
// POST /api/teacher/content/evaluation
// PUT /api/teacher/content/:id
// DELETE /api/teacher/content/:id
// GET /api/teacher/content/templates
// POST /api/teacher/content/:id/assign
// POST /api/teacher/content/import
// POST /api/teacher/content/media/upload
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Página de creación implementada
- [ ] Creador de tareas funcional
- [ ] Creador de evaluaciones con múltiples tipos de preguntas
- [ ] Editor rich text integrado
- [ ] Sistema de templates
- [ ] Gestión de contenido previo
- [ ] Importación de archivos
- [ ] Upload de multimedia
- [ ] Preview de contenido
- [ ] Auto-guardado

### Backend
- [ ] API endpoints completos
- [ ] Storage de archivos (S3/CloudStorage)
- [ ] Parser de importación
- [ ] Validaciones de contenido

### Testing
- [ ] Tests unitarios
- [ ] Tests de integración
- [ ] Tests de upload de archivos

### Documentación
- [ ] API documentation
- [ ] Guía de creación de contenido
- [ ] Manual de templates

---

## Dependencias

### Depende de
- **US-005-09**: ClassManagementPage - Asignación a clases
- **EPIC-003**: Estructura de actividades educativas

### Bloquea a
- Ninguna (feature independiente)

---

## Estimación Detallada (3 SP = 0.5 días)

| Tarea | Horas |
|-------|-------|
| Diseño UX/UI | 4h |
| Componentes de creación | 8h |
| Editor rich text | 6h |
| API endpoints | 6h |
| Sistema de templates | 4h |
| Testing | 4h |
| **TOTAL** | **32h** |

---

## Tags

#teacher-interface #content-creation #tasks #evaluations #rich-text-editor #templates #pending #phase3

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente
**Versión**: 1.0
