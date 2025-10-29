# US-003-14: Comparación de Perspectivas Múltiples

**ID**: US-003-14
**Título**: Comparación de Perspectivas Múltiples - Análisis Multi-Ángulo de Marie Curie
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 3 - Comprensión Crítica
**Sprint**: Sprint 7
**Story Points**: 16
**Prioridad**: Alta
**Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante desarrollando pensamiento crítico y multi-perspectivo
**Quiero** analizar eventos históricos de Marie Curie desde múltiples perspectivas (científica, feminista, nacionalista, familiar) usando un diagrama de Venn interactivo
**Para** identificar puntos únicos y comunes entre diferentes visiones, sintetizar una comprensión integral del evento, y desarrollar habilidades de análisis crítico que reconozcan la complejidad de los fenómenos históricos

---

## Valor de Negocio

Esta mecánica representa un avance pedagógico significativo en el desarrollo del pensamiento crítico y la comprensión multi-dimensional de eventos históricos:

1. **Pensamiento Multi-Perspectivo**: Enseña a los estudiantes que un mismo evento histórico puede interpretarse de formas radicalmente diferentes según el marco de referencia, desarrollando empatía cognitiva y capacidad de análisis complejo.

2. **Síntesis Crítica**: Más allá de comparar perspectivas, los estudiantes deben sintetizar una visión integral que reconozca tanto las áreas de convergencia como las divergencias legítimas, una habilidad clave en el pensamiento académico avanzado.

3. **Visualización Intuitiva**: El diagrama de Venn interactivo con drag & drop transforma un concepto abstracto (intersecciones conceptuales) en una experiencia visual y kinestésica, facilitando la comprensión de relaciones complejas.

4. **Evaluación por IA**: GPT-4 evalúa la síntesis final en 4 dimensiones (equilibrio, profundidad, evidencia textual, cohesión), proporcionando feedback pedagógico sofisticado que sería impracticable con evaluación manual tradicional.

5. **Alineación con Estándares**: Cumple con competencias de pensamiento crítico en PISA 2025 (dimensión "Reflexionar y evaluar"), Common Core (Integration of Knowledge and Ideas), y taxonomía de Bloom (niveles Analizar, Evaluar, Crear).

6. **Relevancia Contemporánea**: Enseña habilidades esenciales para navegar el mundo actual donde diferentes grupos interpretan eventos desde perspectivas contrastantes (polarización política, análisis de noticias, conflictos interculturales).

**ROI Educativo**: Mejora esperada del 35-45% en capacidad de análisis multi-perspectivo según rubrics de pensamiento crítico (Paul-Elder Framework), y 40% de incremento en sofisticación de argumentación según estudios de escritura académica.

---

## Criterios de Aceptación

### CA-01: Presentación de Evento Histórico con Contexto
**Given** que accedo a la actividad Comparación de Perspectivas
**When** se carga un nuevo evento sobre Marie Curie
**Then** debo ver:
- Título del evento histórico (ej: "Descubrimiento del Radio - 1898")
- Descripción neutral del evento (200-250 palabras) sin sesgo perspectival
- Contexto temporal y geográfico (París, Sorbonne, finales siglo XIX)
- Imágenes históricas relevantes (opcional, dominio público)
- Fecha y protagonistas clave del evento
- 4 botones/tabs para alternar entre perspectivas disponibles

### CA-02: Presentación de 4 Perspectivas Contrastantes
**Given** que leo la descripción neutral del evento
**When** selecciono cada perspectiva
**Then** debo poder leer:
- **Perspectiva Científica**: Enfoque en metodología, rigor experimental, impacto en física/química
- **Perspectiva Feminista**: Enfoque en género, barreras institucionales, logros contra discriminación
- **Perspectiva Nacionalista**: Enfoque en identidad nacional (Polonia vs Francia), orgullo patriótico
- **Perspectiva Familiar/Personal**: Enfoque en costos personales, relaciones, sacrificios privados
- Cada perspectiva con 150-200 palabras, autor/enfoque explícito, lenguaje distintivo

### CA-03: Diagrama de Venn Interactivo de 4 Círculos
**Given** que he leído las 4 perspectivas
**When** accedo a la fase de comparación
**Then** visualizo:
- Diagrama de Venn con 4 círculos superpuestos (layout cuadrado o tetraédrico)
- Cada círculo codificado por color (Azul-Científico, Rosa-Feminista, Verde-Nacionalista, Naranja-Personal)
- Áreas de intersección claramente visibles (2-way, 3-way, 4-way overlaps)
- Etiquetas de perspectiva en cada círculo
- Zona central para conceptos compartidos por las 4 perspectivas
- Diseño escalable y responsive (móvil y desktop)

### CA-04: Banco de Conceptos Arrastables
**Given** que visualizo el diagrama de Venn
**When** inicio la fase de clasificación
**Then** tengo acceso a:
- Banco lateral de 12-16 conceptos/afirmaciones sobre el evento
- Conceptos representados como tarjetas drag & drop
- Mix de conceptos únicos (exclusivos de 1 perspectiva) y compartidos (2-4 perspectivas)
- Diseño visual claro con iconos de arrastre
- Touch-friendly para dispositivos móviles
- Feedback visual durante el drag (cursor, sombra, hover states)

### CA-05: Sistema Drag & Drop con Validación Inteligente
**Given** que tengo conceptos en el banco
**When** arrastro un concepto hacia el diagrama
**Then** el sistema debe:
- Detectar la zona de drop (círculo único, intersección 2-3-4)
- Validar si el concepto pertenece a esa zona
- Mostrar feedback visual de validación correcta/incorrecta
- Bloquear drop en zonas incompatibles (rechazo suave con animación)
- Permitir reposicionar conceptos incorrectos
- Registrar tiempo de decisión por concepto para analytics
- Calcular puntuación incremental (+2 ML por concepto correcto)

### CA-06: Hints Visuales en Zonas Compatibles
**Given** que arrastro un concepto sin soltarlo
**When** paso sobre diferentes zonas del diagrama
**Then** veo:
- Efecto "glow" o pulsación en zonas compatibles con el concepto
- Opacidad reducida en zonas incompatibles
- Indicador de cantidad de conceptos ya colocados en cada zona
- Animación de "encaje" al aproximarse a zona correcta
- Sin revelar respuesta directa (hint sutil, no solución)

### CA-07: Revisión de Colocación con Explicaciones
**Given** que completo la clasificación de los 12-16 conceptos
**When** presiono "Revisar Clasificación"
**Then** el sistema muestra:
- Resumen visual de aciertos/errores por zona
- Explicación pedagógica de cada error (por qué el concepto pertenece a otra zona)
- Puntuación parcial (conceptos correctos / total)
- Opción de ver mapa completo correcto
- Botón para continuar a fase de síntesis

### CA-08: Fase de Síntesis Escrita (150 palabras)
**Given** que he revisado todas las perspectivas y su clasificación
**When** accedo a la fase de síntesis
**Then** debo:
- Escribir un párrafo de síntesis de 150 palabras (±20 palabras)
- Integrar insights de las 4 perspectivas
- Identificar puntos de convergencia y divergencia
- Reflexionar sobre qué revela el evento sobre Marie Curie y su contexto
- Ver contador de palabras en tiempo real
- Recibir prompt guía con preguntas orientadoras
- Poder editar antes de envío final

### CA-09: Evaluación de Síntesis por GPT-4
**Given** que envío mi síntesis escrita
**When** GPT-4 analiza mi texto
**Then** recibo evaluación en 4 dimensiones:
1. **Equilibrio (0-25)**: ¿Incluye insights de las 4 perspectivas equitativamente?
2. **Profundidad (0-25)**: ¿Va más allá de descripción superficial? ¿Analiza implicaciones?
3. **Evidencia Textual (0-25)**: ¿Referencia específica a contenido de las perspectivas?
4. **Cohesión (0-25)**: ¿Presenta una visión integrada coherente?
- **Total**: 0-100 puntos
- Conversión a ML Coins: 15-30 ML (escala proporcional al puntaje)
- Feedback textual específico por dimensión con sugerencias de mejora

### CA-10: Feedback Pedagógico Detallado de IA
**Given** que recibo mi puntaje de síntesis
**When** leo el feedback de GPT-4
**Then** veo:
- Análisis detallado de fortalezas y debilidades por dimensión
- Citas específicas de mi texto que ilustran cada punto
- Sugerencias concretas de mejora (ej: "Incluir perspectiva familiar que solo mencionaste brevemente")
- Ejemplo de síntesis modelo (generada por IA) para comparación
- Opción de reescribir (1 intento adicional con 50% de puntos posibles)

### CA-11: Sistema de Logros Progresivos
**Given** que acumulo experiencia en la mecánica
**When** completo múltiples eventos y mejoro mi desempeño
**Then** desbloqueo:
- **"Perspectivista Novato"**: Completar primer evento con síntesis >60 puntos (50 ML)
- **"Multi-Ángulo Curie"**: Clasificar 90%+ conceptos correctamente en 3 eventos (150 ML)
- **"Master Síntesis"**: Obtener síntesis >85 en 5 eventos diferentes (300 ML)
- **"Analista Equilibrado"**: Lograr 23+ en dimensión Equilibrio (balance perfecto) (100 ML)
- Notificaciones visuales de logro con animación celebratoria
- Badge visible en perfil del estudiante

### CA-12: Visualización de Progreso Histórico
**Given** que completo múltiples eventos
**When** accedo a mi dashboard de progreso
**Then** visualizo:
- Gráfico de línea con puntajes de síntesis por evento (tendencia temporal)
- Radar chart con promedio en las 4 dimensiones evaluadas
- Identificación de dimensión más fuerte y más débil
- Historial de eventos completados con fecha y puntaje
- Comparación con promedio de la clase (opcional, anónimo)
- Recomendaciones de práctica focalizadas

---

## Definition of Done

- [ ] Componente React `PerspectiveComparison.tsx` con UI completa (tabs de perspectivas, diagrama Venn, banco de conceptos)
- [ ] Implementación de diagrama de Venn interactivo con 4 círculos usando React Flow, D3.js o Canvas API
- [ ] Sistema drag & drop con React DnD v16+ incluyendo validación de zonas y feedback visual (glow, animaciones)
- [ ] Backend service `PerspectiveService` con endpoints para eventos, validación de clasificación, y evaluación de síntesis
- [ ] Integración OpenAI GPT-4 Turbo para evaluación multi-dimensional de síntesis (4 dimensiones + feedback pedagógico)
- [ ] Base de datos PostgreSQL con tablas `perspective_events`, `perspective_views`, `perspective_concepts`, `student_classifications`, `student_syntheses`
- [ ] Contenido editorial: 5 eventos históricos de Marie Curie con 4 perspectivas cada uno (20 textos de 150-200 palabras)
- [ ] Banco de conceptos clasificados para cada evento (12-16 conceptos con metadata de validación)
- [ ] Sistema de puntuación: +2 ML por concepto correcto, 15-30 ML por síntesis según calidad
- [ ] Componente de feedback con visualización de puntajes por dimensión (progress bars, radar chart)
- [ ] Tests unitarios para lógica de validación de zonas, drag & drop, y cálculo de puntajes; Tests e2e con Playwright; Cobertura ≥85%
- [ ] Accesibilidad WCAG 2.1 AA con alternativa de teclado para drag & drop (Tab + Enter), ARIA labels, contraste adecuado
- [ ] Diseño responsive con breakpoints para móvil (diagrama simplificado), tablet, desktop
- [ ] Sistema de cache Redis para respuestas GPT-4 (24h TTL) y rate limiting (15 evaluaciones/hora/estudiante)
- [ ] Documentación completa: API (OpenAPI 3.0), componentes (Storybook), guía pedagógica para docentes

---

## Notas Técnicas

### Arquitectura

```
┌──────────────────────────────────────────────────────────────────────┐
│                      FLUJO DE ARQUITECTURA                            │
└──────────────────────────────────────────────────────────────────────┘

Frontend (React)                    Backend (Node.js/Express)
┌──────────────────┐                ┌─────────────────────────┐
│ Perspective      │──── GET ──────▶│ /api/educational/       │
│ Comparison       │                │ perspectives/event/:id  │
│ Component        │                │                         │
│                  │◀──── JSON ────│ PerspectiveService      │
│ - Event Display  │                │ .getEventWithViews()    │
│ - Venn Diagram   │                └────────┬────────────────┘
│ - Drag & Drop    │                         │
│ - Synthesis Form │                         │
└────────┬─────────┘                         ▼
         │                          ┌─────────────────┐
         │ POST /validate           │ Classification  │
         │ {conceptId, zone}        │ Engine          │
         │                          │                 │
         ▼                          │ - Validate Zone │
┌──────────────────┐               │ - Calculate     │
│ DnD Zone         │──────────────▶│   Score         │
│ Validator        │                │ - Generate      │
│                  │◀──────────────│   Hints         │
│ - Detect Drop    │                └────────┬────────┘
│ - Visual Feedback│                         │
└──────────────────┘                         │
         │                                   ▼
         │ POST /synthesize          ┌─────────────────┐
         │ {eventId, text}           │ OpenAI GPT-4    │
         │                           │ Evaluator       │
         ▼                           │                 │
┌──────────────────┐                │ - Equilibrio    │
│ OpenAI API       │───────────────▶│ - Profundidad   │
│ Integration      │                │ - Evidencia     │
│                  │◀───────────────│ - Cohesión      │
│ - Rate Limit     │                └────────┬────────┘
│ - Cache (Redis)  │                         │
│ - Error Handling │                         │
└──────────────────┘                         ▼
         │                          ┌─────────────────┐
         ▼                          │ PostgreSQL      │
┌──────────────────┐               │ gamilit_platform│
│ Feedback Display │◀────Query────│                 │
│                  │                │ Tables:         │
│ - Dimensional    │                │ - perspective_  │
│   Scores         │                │   events        │
│ - Pedagogical    │                │ - perspective_  │
│   Feedback       │                │   views         │
│ - Model Example  │                │ - perspective_  │
└──────────────────┘                │   concepts      │
                                    │ - student_      │
                                    │   syntheses     │
                                    └─────────────────┘
```

### Modelo de Datos

```typescript
// types/perspective-comparison.types.ts

interface PerspectiveEvent {
  id: string;
  title: string; // "Descubrimiento del Radio - 1898"
  neutralDescription: string; // 200-250 palabras sin sesgo
  historicalContext: {
    date: string; // "1898-12-26"
    location: string; // "París, Francia"
    protagonists: string[]; // ["Marie Curie", "Pierre Curie"]
    significance: string; // Breve contexto de importancia
  };
  imageUrl?: string; // URL de imagen de dominio público
  perspectives: PerspectiveView[];
  concepts: PerspectiveConcept[];
  difficulty: 'intermediate' | 'advanced' | 'expert';
  orderIndex: number; // Orden de presentación (1-5)
  createdAt: Date;
  updatedAt: Date;
}

interface PerspectiveView {
  id: string;
  eventId: string;
  perspectiveType: 'scientific' | 'feminist' | 'nationalist' | 'personal';
  perspectiveName: string; // "Perspectiva Científica"
  author: string; // "Narrado desde la historia de la ciencia"
  content: string; // 150-200 palabras
  keyThemes: string[]; // Temas principales de esta perspectiva
  tonality: string; // "Objetivo, técnico, académico"
  color: string; // Color del círculo en Venn (#4A90E2, #E91E63, etc.)
  icon: string; // Icono emoji o nombre de icon
}

type PerspectiveType = 'scientific' | 'feminist' | 'nationalist' | 'personal';

interface PerspectiveConcept {
  id: string;
  eventId: string;
  text: string; // Afirmación o concepto a clasificar (30-50 palabras)
  correctZones: PerspectiveType[]; // Array de perspectivas a las que pertenece
  explanation: string; // Por qué pertenece a esas zonas
  difficulty: 'easy' | 'medium' | 'hard';
  distractorZones?: PerspectiveType[]; // Zonas donde comúnmente se coloca erróneamente
  order: number; // Orden de presentación
}

interface StudentClassification {
  id: string;
  studentId: string;
  eventId: string;
  conceptId: string;
  selectedZones: PerspectiveType[]; // Zona(s) donde el estudiante colocó
  isCorrect: boolean;
  timeSpent: number; // Milisegundos de decisión
  attemptNumber: number; // Si reintentó
  timestamp: Date;
}

interface StudentSynthesis {
  id: string;
  studentId: string;
  eventId: string;
  synthesisText: string;
  wordCount: number;
  evaluation: SynthesisEvaluation;
  aiPrompt: string; // Prompt enviado a GPT-4 para reproducibilidad
  aiResponse: string; // Respuesta completa de GPT-4
  totalScore: number; // 0-100
  mlCoinsEarned: number; // 15-30
  attemptNumber: number; // 1 o 2 (si reescribió)
  timestamp: Date;
  timeSpent: number; // Segundos escribiendo
}

interface SynthesisEvaluation {
  balance: number; // 0-25: Equilibrio entre las 4 perspectivas
  depth: number; // 0-25: Profundidad analítica
  evidence: number; // 0-25: Uso de evidencia textual específica
  cohesion: number; // 0-25: Cohesión y coherencia narrativa
  totalScore: number; // Suma de las 4 dimensiones (0-100)
  feedback: {
    balance: string; // Feedback específico de dimensión
    depth: string;
    evidence: string;
    cohesion: string;
    overallFeedback: string; // Feedback general
    strengths: string[]; // Fortalezas identificadas
    improvements: string[]; // Áreas de mejora
  };
  modelExample?: string; // Síntesis modelo generada por IA (opcional)
}

interface VennZone {
  id: string;
  perspectives: PerspectiveType[]; // Array de perspectivas que se intersectan
  label: string; // Etiqueta de la zona (ej: "Científica + Feminista")
  coordinates: { x: number; y: number; width: number; height: number }; // Para detección de drop
  conceptsPlaced: string[]; // IDs de conceptos colocados por el estudiante
  conceptsCorrect: string[]; // IDs de conceptos que realmente pertenecen
}

interface PerspectiveProgress {
  studentId: string;
  eventsCompleted: number; // 0-5
  totalConceptsCorrect: number;
  totalConceptsAttempted: number;
  classificationAccuracy: number; // 0-100%
  averageSynthesisScore: number; // 0-100
  dimensionAverages: {
    balance: number;
    depth: number;
    evidence: number;
    cohesion: number;
  };
  strongestDimension: 'balance' | 'depth' | 'evidence' | 'cohesion';
  weakestDimension: 'balance' | 'depth' | 'evidence' | 'cohesion';
  totalMLCoinsEarned: number;
  achievementsUnlocked: string[];
  progressTrend: Array<{ eventId: string; date: Date; synthesisScore: number }>;
}
```

### Esquema de Base de Datos

```sql
-- Schema: gamilit_platform

-- Tabla: perspective_events
CREATE TABLE perspective_events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(255) NOT NULL,
  neutral_description TEXT NOT NULL CHECK (LENGTH(neutral_description) BETWEEN 200 AND 500),
  historical_date DATE NOT NULL,
  location VARCHAR(255),
  protagonists TEXT[],
  significance TEXT,
  image_url VARCHAR(500),
  difficulty VARCHAR(20) NOT NULL CHECK (difficulty IN ('intermediate', 'advanced', 'expert')),
  order_index INTEGER NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT true,
  UNIQUE(order_index)
);

CREATE INDEX idx_events_order ON perspective_events(order_index);
CREATE INDEX idx_events_difficulty ON perspective_events(difficulty);

-- Tabla: perspective_views
CREATE TABLE perspective_views (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_id UUID REFERENCES perspective_events(id) ON DELETE CASCADE,
  perspective_type VARCHAR(20) NOT NULL CHECK (perspective_type IN ('scientific', 'feminist', 'nationalist', 'personal')),
  perspective_name VARCHAR(100) NOT NULL,
  author VARCHAR(255),
  content TEXT NOT NULL CHECK (LENGTH(content) BETWEEN 150 AND 300),
  key_themes TEXT[],
  tonality VARCHAR(255),
  color VARCHAR(7) NOT NULL, -- Hex color
  icon VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(event_id, perspective_type)
);

CREATE INDEX idx_views_event ON perspective_views(event_id);
CREATE INDEX idx_views_type ON perspective_views(perspective_type);

-- Tabla: perspective_concepts
CREATE TABLE perspective_concepts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_id UUID REFERENCES perspective_events(id) ON DELETE CASCADE,
  concept_text TEXT NOT NULL,
  correct_zones TEXT[] NOT NULL, -- Array de perspective_types
  explanation TEXT NOT NULL,
  difficulty VARCHAR(20) NOT NULL CHECK (difficulty IN ('easy', 'medium', 'hard')),
  distractor_zones TEXT[],
  order_position INTEGER NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(event_id, order_position)
);

CREATE INDEX idx_concepts_event ON perspective_concepts(event_id);
CREATE INDEX idx_concepts_difficulty ON perspective_concepts(difficulty);

-- Tabla: student_classifications
CREATE TABLE student_classifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID REFERENCES users(id),
  event_id UUID REFERENCES perspective_events(id),
  concept_id UUID REFERENCES perspective_concepts(id),
  selected_zones TEXT[] NOT NULL,
  is_correct BOOLEAN NOT NULL,
  time_spent INTEGER, -- Milisegundos
  attempt_number INTEGER DEFAULT 1,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_classifications_student ON student_classifications(student_id);
CREATE INDEX idx_classifications_event ON student_classifications(event_id);
CREATE INDEX idx_classifications_timestamp ON student_classifications(timestamp DESC);

-- Tabla: student_syntheses
CREATE TABLE student_syntheses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID REFERENCES users(id),
  event_id UUID REFERENCES perspective_events(id),
  synthesis_text TEXT NOT NULL CHECK (LENGTH(synthesis_text) BETWEEN 130 AND 200), -- 150±20 palabras aprox
  word_count INTEGER NOT NULL,

  -- Evaluación por dimensión
  eval_balance INTEGER CHECK (eval_balance BETWEEN 0 AND 25),
  eval_depth INTEGER CHECK (eval_depth BETWEEN 0 AND 25),
  eval_evidence INTEGER CHECK (eval_evidence BETWEEN 0 AND 25),
  eval_cohesion INTEGER CHECK (eval_cohesion BETWEEN 0 AND 25),
  total_score INTEGER CHECK (total_score BETWEEN 0 AND 100),

  -- Feedback
  feedback_balance TEXT,
  feedback_depth TEXT,
  feedback_evidence TEXT,
  feedback_cohesion TEXT,
  feedback_overall TEXT,
  strengths TEXT[],
  improvements TEXT[],
  model_example TEXT,

  -- Metadata
  ai_prompt TEXT,
  ai_response TEXT,
  ml_coins_earned INTEGER,
  attempt_number INTEGER DEFAULT 1,
  time_spent INTEGER, -- Segundos
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_syntheses_student ON student_syntheses(student_id);
CREATE INDEX idx_syntheses_event ON student_syntheses(event_id);
CREATE INDEX idx_syntheses_score ON student_syntheses(total_score DESC);
CREATE INDEX idx_syntheses_timestamp ON student_syntheses(timestamp DESC);

-- Tabla: perspective_progress (caché de progreso)
CREATE TABLE perspective_progress (
  student_id UUID PRIMARY KEY REFERENCES users(id),
  events_completed INTEGER DEFAULT 0,
  total_concepts_correct INTEGER DEFAULT 0,
  total_concepts_attempted INTEGER DEFAULT 0,
  classification_accuracy DECIMAL(5,2) DEFAULT 0,
  average_synthesis_score DECIMAL(5,2) DEFAULT 0,

  -- Promedios por dimensión
  avg_balance DECIMAL(5,2) DEFAULT 0,
  avg_depth DECIMAL(5,2) DEFAULT 0,
  avg_evidence DECIMAL(5,2) DEFAULT 0,
  avg_cohesion DECIMAL(5,2) DEFAULT 0,

  strongest_dimension VARCHAR(20),
  weakest_dimension VARCHAR(20),
  total_ml_coins_earned INTEGER DEFAULT 0,
  achievements_unlocked TEXT[],
  progress_trend JSONB, -- [{eventId, date, synthesisScore}, ...]
  last_activity TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Función: Actualizar progreso automáticamente
CREATE OR REPLACE FUNCTION update_perspective_progress()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO perspective_progress (student_id, last_activity)
  VALUES (NEW.student_id, NEW.timestamp)
  ON CONFLICT (student_id) DO UPDATE
  SET last_activity = NEW.timestamp,
      updated_at = CURRENT_TIMESTAMP;

  -- Trigger para recalcular estadísticas completas (async job recomendado)
  PERFORM pg_notify('recalculate_perspective_progress', NEW.student_id::TEXT);

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_perspective_progress
AFTER INSERT ON student_syntheses
FOR EACH ROW
EXECUTE FUNCTION update_perspective_progress();

-- Tabla: perspective_achievements
CREATE TABLE perspective_achievements (
  student_id UUID PRIMARY KEY REFERENCES users(id),
  perspectivista_novato BOOLEAN DEFAULT false,
  perspectivista_novato_date TIMESTAMP,
  multiangulo_curie BOOLEAN DEFAULT false,
  multiangulo_curie_date TIMESTAMP,
  master_sintesis BOOLEAN DEFAULT false,
  master_sintesis_date TIMESTAMP,
  analista_equilibrado BOOLEAN DEFAULT false,
  analista_equilibrado_date TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Contenido Editorial: Ejemplo de Evento

```typescript
// content/events/discovery-of-radium.ts

export const DISCOVERY_OF_RADIUM_EVENT: PerspectiveEvent = {
  id: 'evt-001-radium-discovery',
  title: 'Descubrimiento del Radio - 1898',
  neutralDescription: `
    En diciembre de 1898, Marie y Pierre Curie anunciaron el descubrimiento de un nuevo
    elemento químico al que llamaron "radio" por su intensa radiactividad. El descubrimiento
    fue resultado de años de trabajo meticuloso procesando toneladas de pechblenda
    (mineral de uranio) en condiciones precarias. Marie había observado que ciertos minerales
    emitían radiación más intensa que el uranio puro, sugiriendo la presencia de elementos
    desconocidos. El proceso de aislamiento del radio requirió extraer y procesar más de
    ocho toneladas de residuos de pechblenda, realizando innumerables cristalizaciones
    fraccionadas. El trabajo se realizó en un cobertizo deteriorado sin ventilación adecuada,
    exponiéndolos constantemente a radiación. El descubrimiento del radio revolucionó la
    física, cuestionó el concepto de inmutabilidad atómica, y abrió campos completamente
    nuevos de investigación científica y aplicaciones médicas.
  `,
  historicalContext: {
    date: '1898-12-26',
    location: 'París, Francia - Escuela de Física y Química',
    protagonists: ['Marie Curie', 'Pierre Curie', 'Gustave Bémont'],
    significance: 'Revolucionó física atómica, inició era de radiactividad, base de medicina nuclear'
  },
  imageUrl: 'https://example.com/marie-curie-lab-1898.jpg',
  difficulty: 'advanced',
  orderIndex: 1,
  perspectives: [
    {
      id: 'view-001-scientific',
      eventId: 'evt-001-radium-discovery',
      perspectiveType: 'scientific',
      perspectiveName: 'Perspectiva Científica',
      author: 'Narrado desde la historia de la ciencia',
      content: `
        El descubrimiento del radio representa un hito metodológico en la historia de la química.
        Marie Curie aplicó rigurosamente el método científico: observación sistemática de
        anomalías en radiación de minerales, formulación de hipótesis sobre nuevos elementos,
        diseño experimental meticuloso, y validación cuantitativa mediante mediciones precisas.
        La técnica de cristalización fraccionada repetida demostró paciencia científica
        excepcional. El aislamiento de decagramos de cloruro de radio puro desde toneladas de
        mineral requirió 45 meses de trabajo técnico impecable. Las mediciones de radiactividad
        fueron sistemáticas y reproducibles, estableciendo estándares de rigor experimental.
        Metodológicamente, este trabajo define la transición de la química clásica a la física
        nuclear moderna. El impacto científico fue transformador: cuestionó la inmutabilidad
        atómica propuesta por Dalton, validó hipótesis de Becquerel sobre radiación penetrante,
        y sentó bases para la posterior teoría de desintegración radiactiva de Rutherford y Soddy.
      `,
      keyThemes: ['Método científico', 'Rigor experimental', 'Innovación metodológica', 'Medición cuantitativa'],
      tonality: 'Objetivo, técnico, académico',
      color: '#4A90E2',
      icon: 'microscope'
    },
    {
      id: 'view-001-feminist',
      eventId: 'evt-001-radium-discovery',
      perspectiveType: 'feminist',
      perspectiveName: 'Perspectiva Feminista',
      author: 'Narrado desde estudios de género en ciencia',
      content: `
        El descubrimiento del radio es una narrativa de logro contra barreras estructurales de
        género. Marie Curie enfrentó múltiples obstáculos institucionales: se le negó acceso a
        laboratorios oficiales de la Sorbonne por su género, trabajando en un cobertizo
        inadecuado mientras colegas masculinos disfrutaban instalaciones modernas. A pesar de
        liderar la investigación teórica y realizar personalmente el trabajo más arduo de
        procesamiento, los créditos iniciales frecuentemente privilegiaban a Pierre. La Academia
        Francesa de Ciencias rechazó su nominación al Premio Nobel de 1903, requiriendo
        intervención de Pierre para incluirla. Su género fue constantemente usado para minimizar
        sus contribuciones: periódicos la describían como "asistente de su esposo" ignorando su
        dirección científica. Este logro demuestra cómo mujeres brillantes superan discriminación
        sistémica mediante excelencia indiscutible. El descubrimiento del radio no solo avanzó
        la ciencia, sino que cuestionó narrativas patriarcales sobre capacidad intelectual
        femenina en contextos de alta complejidad.
      `,
      keyThemes: ['Barreras de género', 'Discriminación institucional', 'Logro contra adversidad', 'Invisibilización'],
      tonality: 'Crítico, reivindicativo, analítico',
      color: '#E91E63',
      icon: 'female-symbol'
    },
    {
      id: 'view-001-nationalist',
      eventId: 'evt-001-radium-discovery',
      perspectiveType: 'nationalist',
      perspectiveName: 'Perspectiva Nacionalista (Polonia/Francia)',
      author: 'Narrado desde contexto geopolítico y orgullo nacional',
      content: `
        El descubrimiento del radio tiene profunda resonancia nacionalista tanto para Polonia
        como para Francia. Marie nombró el nuevo elemento "polonio" en honor a su patria ocupada,
        un acto político de resistencia simbólica contra la partición rusa-prusiana-austriaca de
        Polonia. Cada publicación científica firmaba "Marie Sklodowska-Curie" enfatizando su
        identidad polaca, recordando al mundo la existencia cultural de una nación borrada
        políticamente. Para Polonia, Marie representa resiliencia nacional y superación contra
        adversidad histórica. Sin embargo, Francia también reclama el logro: el descubrimiento
        ocurrió en suelo francés, fue financiado por instituciones francesas, y Marie adoptó
        nacionalidad francesa. La prensa francesa destacó el descubrimiento como triunfo de la
        ciencia republicana francesa. Esta dualidad generó tensiones: ¿era Marie una científica
        polaca trabajando en Francia, o francesa de origen polaco? El radio se convirtió en
        símbolo de orgullo nacional disputado, reflejando complejidades de identidad en contextos
        de migración científica y geopolítica europea del cambio de siglo.
      `,
      keyThemes: ['Identidad nacional', 'Orgullo patriótico', 'Resistencia política', 'Migración científica'],
      tonality: 'Emotivo, político, reivindicativo',
      color: '#4CAF50',
      icon: 'flag'
    },
    {
      id: 'view-001-personal',
      eventId: 'evt-001-radium-discovery',
      perspectiveType: 'personal',
      perspectiveName: 'Perspectiva Familiar/Personal',
      author: 'Narrado desde biografía íntima y costos personales',
      content: `
        Detrás del descubrimiento científico existe una narrativa de sacrificio personal
        devastador. Marie trabajó en condiciones físicamente brutales: manipulando cubas de
        ácido hirviente, inhalando vapores tóxicos, expuesta a radiación sin protección durante
        45 meses. Su salud se deterioró progresivamente: quemaduras por radiación en manos,
        fatiga crónica, probable inicio de anemia aplásica. El trabajo obsesivo consumía 12-14
        horas diarias, limitando tiempo con su hija Irène de dos años. La pareja invirtió ahorros
        personales en comprar toneladas de pechblenda, viviendo en estrechez económica. Las cartas
        privadas de Marie revelan soledad, agotamiento físico, y dudas sobre equilibrio entre
        ambición científica y maternidad. Pierre compartió sacrificios: renunció a trabajos mejor
        remunerados para continuar investigación conjunta. El descubrimiento tiene costo oculto:
        la exposición crónica a radiación eventualmente causaría la muerte de ambos. Esta
        perspectiva humaniza el logro científico, revelando que detrás de cada descubrimiento
        transformador existen cuerpos cansados, relaciones tensionadas, y decisiones angustiantes
        sobre prioridades de vida.
      `,
      keyThemes: ['Sacrificio personal', 'Costos de salud', 'Balance vida-trabajo', 'Consecuencias privadas'],
      tonality: 'Íntimo, emotivo, humanizador',
      color: '#FF9800',
      icon: 'heart'
    }
  ],
  concepts: [
    {
      id: 'concept-001',
      eventId: 'evt-001-radium-discovery',
      text: 'El descubrimiento aplicó el método científico con rigor excepcional: observación, hipótesis, experimentación sistemática, y validación cuantitativa.',
      correctZones: ['scientific'],
      explanation: 'Este concepto es exclusivamente científico porque describe metodología de investigación, sin abordar género, nacionalidad o costos personales.',
      difficulty: 'easy',
      order: 1
    },
    {
      id: 'concept-002',
      eventId: 'evt-001-radium-discovery',
      text: 'Marie trabajó en un cobertizo inadecuado mientras colegas masculinos accedían a laboratorios modernos, evidenciando discriminación institucional de género.',
      correctZones: ['feminist'],
      explanation: 'Exclusivamente feminista: destaca desigualdad estructural basada en género en acceso a recursos institucionales.',
      difficulty: 'easy',
      order: 2
    },
    {
      id: 'concept-003',
      eventId: 'evt-001-radium-discovery',
      text: 'Marie nombró un elemento "polonio" como acto de resistencia política contra la ocupación de su patria, afirmando identidad nacional.',
      correctZones: ['nationalist'],
      explanation: 'Exclusivamente nacionalista: enfoca en identidad nacional y resistencia política simbólica.',
      difficulty: 'easy',
      order: 3
    },
    {
      id: 'concept-004',
      eventId: 'evt-001-radium-discovery',
      text: 'Marie sufrió quemaduras por radiación, fatiga crónica, y deterioro de salud progresivo por exposición prolongada sin protección.',
      correctZones: ['personal'],
      explanation: 'Exclusivamente personal: enfoca en costos de salud física e impacto en bienestar individual.',
      difficulty: 'easy',
      order: 4
    },
    {
      id: 'concept-005',
      eventId: 'evt-001-radium-discovery',
      text: 'El descubrimiento validó hipótesis sobre elementos desconocidos mediante mediciones cuantitativas reproducibles, estableciendo nuevos estándares de evidencia científica.',
      correctZones: ['scientific'],
      explanation: 'Científico puro: describe validación experimental y estándares de evidencia metodológica.',
      difficulty: 'easy',
      order: 5
    },
    {
      id: 'concept-006',
      eventId: 'evt-001-radium-discovery',
      text: 'El trabajo obsesivo de 12-14 horas diarias limitó tiempo con su hija Irène, generando tensiones entre ambición científica y roles familiares esperados.',
      correctZones: ['personal', 'feminist'],
      explanation: 'Intersección personal-feminista: costos familiares personales conectados con expectativas de género sobre maternidad.',
      difficulty: 'medium',
      order: 6
    },
    {
      id: 'concept-007',
      eventId: 'evt-001-radium-discovery',
      text: 'El descubrimiento cuestionó el concepto de inmutabilidad atómica de Dalton y sentó bases para la teoría de desintegración radiactiva.',
      correctZones: ['scientific'],
      explanation: 'Científico: impacto en teorías fundamentales de física y química.',
      difficulty: 'easy',
      order: 7
    },
    {
      id: 'concept-008',
      eventId: 'evt-001-radium-discovery',
      text: 'Francia y Polonia disputan el logro: Francia reclama que ocurrió en suelo francés, Polonia que Marie mantuvo identidad cultural polaca activamente.',
      correctZones: ['nationalist'],
      explanation: 'Nacionalista puro: disputa geopolítica sobre atribución nacional del logro.',
      difficulty: 'easy',
      order: 8
    },
    {
      id: 'concept-009',
      eventId: 'evt-001-radium-discovery',
      text: 'La Academia Francesa de Ciencias inicialmente excluyó a Marie del Nobel 1903, requiriendo intervención de Pierre por discriminación de género institucional.',
      correctZones: ['feminist'],
      explanation: 'Feminista: discriminación explícita de género en reconocimiento institucional.',
      difficulty: 'easy',
      order: 9
    },
    {
      id: 'concept-010',
      eventId: 'evt-001-radium-discovery',
      text: 'La exposición crónica a radiación sin protección eventualmente causaría la muerte de ambos, un costo oculto del descubrimiento científico.',
      correctZones: ['personal', 'scientific'],
      explanation: 'Intersección personal-científico: consecuencias personales fatales de limitaciones en conocimiento científico de la época sobre peligros de radiación.',
      difficulty: 'medium',
      order: 10
    },
    {
      id: 'concept-011',
      eventId: 'evt-001-radium-discovery',
      text: 'El logro demuestra cómo mujeres brillantes superan discriminación sistémica mediante excelencia científica indiscutible que silencia críticos.',
      correctZones: ['feminist', 'scientific'],
      explanation: 'Intersección feminista-científica: excelencia metodológica como estrategia de superación de barreras de género.',
      difficulty: 'medium',
      order: 11
    },
    {
      id: 'concept-012',
      eventId: 'evt-001-radium-discovery',
      text: 'El descubrimiento representa resiliencia nacional polaca: lograr excelencia mundial a pesar de vivir como refugiada de una nación ocupada.',
      correctZones: ['nationalist', 'personal'],
      explanation: 'Intersección nacionalista-personal: orgullo nacional conectado con experiencia migratoria personal.',
      difficulty: 'medium',
      order: 12
    },
    {
      id: 'concept-013',
      eventId: 'evt-001-radium-discovery',
      text: 'Periódicos describían a Marie como "asistente de su esposo" ignorando su liderazgo científico, minimizando contribuciones por género.',
      correctZones: ['feminist'],
      explanation: 'Feminista: invisibilización mediática por género.',
      difficulty: 'easy',
      order: 13
    },
    {
      id: 'concept-014',
      eventId: 'evt-001-radium-discovery',
      text: 'La pareja invirtió ahorros personales y vivió en estrechez económica para financiar investigación, priorizando ambición científica sobre seguridad material.',
      correctZones: ['personal'],
      explanation: 'Personal: sacrificios económicos y decisiones de vida privadas.',
      difficulty: 'easy',
      order: 14
    },
    {
      id: 'concept-015',
      eventId: 'evt-001-radium-discovery',
      text: 'La técnica de cristalización fraccionada repetida durante 45 meses demuestra paciencia científica y rigor técnico excepcional.',
      correctZones: ['scientific'],
      explanation: 'Científico: metodología técnica específica.',
      difficulty: 'easy',
      order: 15
    },
    {
      id: 'concept-016',
      eventId: 'evt-001-radium-discovery',
      text: 'Marie firmaba publicaciones como "Sklodowska-Curie" para afirmar identidad polaca, un acto político de resistencia contra invisibilización nacional.',
      correctZones: ['nationalist'],
      explanation: 'Nacionalista: acto político de afirmación identitaria.',
      difficulty: 'easy',
      order: 16
    }
  ],
  createdAt: new Date('2025-10-28'),
  updatedAt: new Date('2025-10-28')
};
```

### Integración OpenAI GPT-4 para Evaluación de Síntesis

```typescript
// services/openai-synthesis-evaluator.service.ts

import OpenAI from 'openai';

interface SynthesisEvaluationRequest {
  synthesisText: string;
  eventTitle: string;
  perspectives: string[]; // Textos completos de las 4 perspectivas
}

export class OpenAISynthesisEvaluator {
  private openai: OpenAI;

  constructor(apiKey: string) {
    this.openai = new OpenAI({ apiKey });
  }

  async evaluateSynthesis(request: SynthesisEvaluationRequest): Promise<SynthesisEvaluation> {
    const prompt = this.buildEvaluationPrompt(request);

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4-turbo-preview',
        messages: [
          {
            role: 'system',
            content: `Eres un evaluador pedagógico experto en pensamiento crítico y análisis multi-perspectivo.
            Evalúa síntesis estudiantiles de eventos históricos en 4 dimensiones específicas.
            Responde SIEMPRE en formato JSON estricto sin texto adicional.`
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.3, // Baja temperatura para consistencia evaluativa
        max_tokens: 1500,
        response_format: { type: 'json_object' }
      });

      const evaluation = JSON.parse(response.choices[0].message.content || '{}');
      return this.parseEvaluation(evaluation);

    } catch (error) {
      console.error('Error evaluating synthesis with OpenAI:', error);
      throw new Error('Failed to evaluate synthesis');
    }
  }

  private buildEvaluationPrompt(request: SynthesisEvaluationRequest): string {
    return `
Evalúa la siguiente síntesis estudiantil sobre el evento "${request.eventTitle}".

CONTEXTO - El estudiante leyó 4 perspectivas diferentes del evento:
1. Perspectiva Científica: ${request.perspectives[0].substring(0, 200)}...
2. Perspectiva Feminista: ${request.perspectives[1].substring(0, 200)}...
3. Perspectiva Nacionalista: ${request.perspectives[2].substring(0, 200)}...
4. Perspectiva Personal: ${request.perspectives[3].substring(0, 200)}...

SÍNTESIS DEL ESTUDIANTE:
"${request.synthesisText}"

INSTRUCCIONES DE EVALUACIÓN:
Evalúa en 4 dimensiones (0-25 puntos cada una):

1. EQUILIBRIO (0-25): ¿Incluye insights de las 4 perspectivas de forma equitativa?
   - 25: Integra las 4 perspectivas equilibradamente
   - 20: Incluye las 4 pero con desbalance leve
   - 15: Domina 1-2 perspectivas, menciona brevemente otras
   - 10: Solo 2-3 perspectivas representadas
   - 5: Dominada por 1 perspectiva
   - 0: No integra múltiples perspectivas

2. PROFUNDIDAD (0-25): ¿Va más allá de descripción superficial? ¿Analiza implicaciones?
   - 25: Análisis profundo con implicaciones amplias
   - 20: Análisis sólido con algunas implicaciones
   - 15: Análisis moderado, mayormente descriptivo
   - 10: Superficial, sin análisis real
   - 5: Meramente descriptivo
   - 0: Sin análisis ni profundidad

3. EVIDENCIA TEXTUAL (0-25): ¿Referencia específica al contenido de las perspectivas?
   - 25: Múltiples referencias específicas y precisas
   - 20: Varias referencias específicas
   - 15: Algunas referencias, mayormente generales
   - 10: Pocas referencias vagas
   - 5: Sin referencias específicas
   - 0: Desconectado del contenido original

4. COHESIÓN (0-25): ¿Presenta una visión integrada coherente o solo yuxtapone ideas?
   - 25: Síntesis coherente e integrada elegantemente
   - 20: Bien integrada con transiciones claras
   - 15: Moderadamente cohesiva
   - 10: Algo desarticulada
   - 5: Yuxtaposición sin integración
   - 0: Incoherente

Responde en JSON:
{
  "balance": <0-25>,
  "depth": <0-25>,
  "evidence": <0-25>,
  "cohesion": <0-25>,
  "totalScore": <suma de las 4>,
  "feedback": {
    "balance": "<Explicación específica con cita>",
    "depth": "<Explicación específica con cita>",
    "evidence": "<Explicación específica con cita>",
    "cohesion": "<Explicación específica con cita>",
    "overallFeedback": "<Feedback general constructivo>",
    "strengths": ["<Fortaleza 1>", "<Fortaleza 2>"],
    "improvements": ["<Mejora 1>", "<Mejora 2>"]
  },
  "modelExample": "<Síntesis modelo de 150 palabras que ejemplifica excelencia en las 4 dimensiones>"
}
    `;
  }

  private parseEvaluation(rawEvaluation: any): SynthesisEvaluation {
    return {
      balance: rawEvaluation.balance || 0,
      depth: rawEvaluation.depth || 0,
      evidence: rawEvaluation.evidence || 0,
      cohesion: rawEvaluation.cohesion || 0,
      totalScore: rawEvaluation.totalScore || 0,
      feedback: {
        balance: rawEvaluation.feedback?.balance || '',
        depth: rawEvaluation.feedback?.depth || '',
        evidence: rawEvaluation.feedback?.evidence || '',
        cohesion: rawEvaluation.feedback?.cohesion || '',
        overallFeedback: rawEvaluation.feedback?.overallFeedback || '',
        strengths: rawEvaluation.feedback?.strengths || [],
        improvements: rawEvaluation.feedback?.improvements || []
      },
      modelExample: rawEvaluation.modelExample || undefined
    };
  }

  // Calcular ML Coins basado en puntaje total
  calculateMLCoins(totalScore: number): number {
    // Mapeo lineal: 0-100 → 15-30 ML Coins
    const minCoins = 15;
    const maxCoins = 30;
    const coins = Math.floor(minCoins + (totalScore / 100) * (maxCoins - minCoins));
    return Math.max(minCoins, Math.min(coins, maxCoins));
  }
}
```

### Componente React: Diagrama de Venn Interactivo

```typescript
// components/educational/VennDiagram.tsx

import React, { useState, useCallback } from 'react';
import { useDrop } from 'react-dnd';
import { motion } from 'framer-motion';
import { PerspectiveType, VennZone, PerspectiveConcept } from '@/types/perspective-comparison.types';

interface VennDiagramProps {
  perspectives: Array<{ type: PerspectiveType; color: string; name: string }>;
  onConceptDrop: (conceptId: string, zones: PerspectiveType[]) => void;
  placedConcepts: Map<string, PerspectiveType[]>;
  showHints: boolean;
  hoveredConcept: string | null;
}

export const VennDiagram: React.FC<VennDiagramProps> = ({
  perspectives,
  onConceptDrop,
  placedConcepts,
  showHints,
  hoveredConcept
}) => {
  const [hoveredZone, setHoveredZone] = useState<string | null>(null);

  // Define zonas del diagrama de Venn (simplificado: 4 círculos en layout 2x2)
  const vennZones: VennZone[] = [
    // Zonas únicas (4)
    { id: 'scientific-only', perspectives: ['scientific'], label: 'Científica', coordinates: { x: 50, y: 50, width: 150, height: 150 } },
    { id: 'feminist-only', perspectives: ['feminist'], label: 'Feminista', coordinates: { x: 250, y: 50, width: 150, height: 150 } },
    { id: 'nationalist-only', perspectives: ['nationalist'], label: 'Nacionalista', coordinates: { x: 50, y: 250, width: 150, height: 150 } },
    { id: 'personal-only', perspectives: ['personal'], label: 'Personal', coordinates: { x: 250, y: 250, width: 150, height: 150 } },

    // Intersecciones 2-way (6)
    { id: 'sci-fem', perspectives: ['scientific', 'feminist'], label: 'Científica + Feminista', coordinates: { x: 175, y: 100, width: 100, height: 50 } },
    { id: 'sci-nat', perspectives: ['scientific', 'nationalist'], label: 'Científica + Nacionalista', coordinates: { x: 100, y: 175, width: 50, height: 100 } },
    { id: 'sci-per', perspectives: ['scientific', 'personal'], label: 'Científica + Personal', coordinates: { x: 175, y: 175, width: 75, height: 75 } },
    { id: 'fem-nat', perspectives: ['feminist', 'nationalist'], label: 'Feminista + Nacionalista', coordinates: { x: 175, y: 175, width: 75, height: 75 } },
    { id: 'fem-per', perspectives: ['feminist', 'personal'], label: 'Feminista + Personal', coordinates: { x: 275, y: 175, width: 50, height: 100 } },
    { id: 'nat-per', perspectives: ['nationalist', 'personal'], label: 'Nacionalista + Personal', coordinates: { x: 175, y: 275, width: 100, height: 50 } },

    // Intersecciones 3-way (4)
    { id: 'sci-fem-nat', perspectives: ['scientific', 'feminist', 'nationalist'], label: 'Tres perspectivas', coordinates: { x: 150, y: 150, width: 100, height: 100 } },
    { id: 'sci-fem-per', perspectives: ['scientific', 'feminist', 'personal'], label: 'Tres perspectivas', coordinates: { x: 200, y: 150, width: 100, height: 100 } },
    { id: 'sci-nat-per', perspectives: ['scientific', 'nationalist', 'personal'], label: 'Tres perspectivas', coordinates: { x: 150, y: 200, width: 100, height: 100 } },
    { id: 'fem-nat-per', perspectives: ['feminist', 'nationalist', 'personal'], label: 'Tres perspectivas', coordinates: { x: 200, y: 200, width: 100, height: 100 } },

    // Intersección central (1)
    { id: 'all-four', perspectives: ['scientific', 'feminist', 'nationalist', 'personal'], label: 'Las 4 perspectivas', coordinates: { x: 175, y: 175, width: 80, height: 80 } }
  ];

  const getZoneForCoordinates = (x: number, y: number): VennZone | null => {
    // Encuentra la zona más específica (mayor número de perspectivas que contenga el punto)
    const matchingZones = vennZones.filter(zone => {
      const { x: zx, y: zy, width, height } = zone.coordinates;
      return x >= zx && x <= zx + width && y >= zy && y <= zy + height;
    });

    // Priorizar zonas con más perspectivas (más específicas)
    return matchingZones.sort((a, b) => b.perspectives.length - a.perspectives.length)[0] || null;
  };

  const renderCircle = (perspective: { type: PerspectiveType; color: string; name: string }, position: { cx: number; cy: number }) => {
    const [{ isOver, canDrop }, drop] = useDrop({
      accept: 'CONCEPT',
      drop: (item: { id: string; correctZones: PerspectiveType[] }) => {
        const zone = getZoneForCoordinates(position.cx, position.cy);
        if (zone) {
          onConceptDrop(item.id, zone.perspectives);
        }
      },
      collect: (monitor) => ({
        isOver: monitor.isOver(),
        canDrop: monitor.canDrop()
      })
    });

    const shouldGlow = showHints && hoveredConcept && isOver;

    return (
      <motion.circle
        ref={drop}
        cx={position.cx}
        cy={position.cy}
        r={80}
        fill={perspective.color}
        opacity={0.4}
        stroke={perspective.color}
        strokeWidth={3}
        animate={{
          opacity: shouldGlow ? 0.7 : 0.4,
          scale: shouldGlow ? 1.05 : 1
        }}
        transition={{ duration: 0.3 }}
        onMouseEnter={() => setHoveredZone(perspective.type)}
        onMouseLeave={() => setHoveredZone(null)}
      />
    );
  };

  return (
    <div className="venn-diagram-container relative w-full h-[500px] bg-gray-50 rounded-lg p-8">
      <svg width="100%" height="100%" viewBox="0 0 450 450" className="venn-svg">
        {/* Render circles */}
        {renderCircle(perspectives[0], { cx: 125, cy: 125 })} {/* Scientific */}
        {renderCircle(perspectives[1], { cx: 325, cy: 125 })} {/* Feminist */}
        {renderCircle(perspectives[2], { cx: 125, cy: 325 })} {/* Nationalist */}
        {renderCircle(perspectives[3], { cx: 325, cy: 325 })} {/* Personal */}

        {/* Labels */}
        {perspectives.map((p, i) => {
          const positions = [
            { x: 125, y: 50 },
            { x: 325, y: 50 },
            { x: 125, y: 400 },
            { x: 325, y: 400 }
          ];
          return (
            <text
              key={p.type}
              x={positions[i].x}
              y={positions[i].y}
              textAnchor="middle"
              fontSize="14"
              fontWeight="bold"
              fill={p.color}
            >
              {p.name}
            </text>
          );
        })}

        {/* Render placed concepts */}
        {Array.from(placedConcepts.entries()).map(([conceptId, zones]) => {
          // Calculate position based on zones
          const zone = vennZones.find(z =>
            z.perspectives.length === zones.length &&
            z.perspectives.every(p => zones.includes(p))
          );

          if (!zone) return null;

          const { x, y, width, height } = zone.coordinates;
          const centerX = x + width / 2;
          const centerY = y + height / 2;

          return (
            <motion.circle
              key={conceptId}
              cx={centerX}
              cy={centerY}
              r={8}
              fill="#333"
              initial={{ scale: 0 }}
              animate={{ scale: 1 }}
              transition={{ type: 'spring', stiffness: 300 }}
            />
          );
        })}
      </svg>

      {/* Legend */}
      <div className="legend absolute bottom-4 left-4 bg-white p-4 rounded-lg shadow-md">
        <h4 className="font-semibold mb-2 text-sm">Perspectivas:</h4>
        {perspectives.map(p => (
          <div key={p.type} className="flex items-center gap-2 text-xs mb-1">
            <div className="w-4 h-4 rounded-full" style={{ backgroundColor: p.color }} />
            <span>{p.name}</span>
          </div>
        ))}
      </div>
    </div>
  );
};
```

### API Routes

```typescript
// routes/perspective-comparison.routes.ts

import { Router } from 'express';
import { PerspectiveService } from '../services/perspective.service';
import { OpenAISynthesisEvaluator } from '../services/openai-synthesis-evaluator.service';
import { authenticate } from '../middleware/auth.middleware';
import { rateLimit } from 'express-rate-limit';

const synthesisRateLimiter = rateLimit({
  windowMs: 60 * 60 * 1000, // 1 hora
  max: 15, // 15 evaluaciones por hora
  message: 'Demasiadas evaluaciones de síntesis. Intenta más tarde.'
});

export function createPerspectiveRoutes(
  perspectiveService: PerspectiveService,
  openaiEvaluator: OpenAISynthesisEvaluator
): Router {
  const router = Router();

  // Get random event
  router.get('/api/educational/perspectives/event/random',
    authenticate,
    async (req, res) => {
      try {
        const event = await perspectiveService.getRandomEvent(req.user.id);
        res.json(event);
      } catch (error) {
        res.status(500).json({ error: 'Failed to fetch event' });
      }
    }
  );

  // Get specific event
  router.get('/api/educational/perspectives/event/:eventId',
    authenticate,
    async (req, res) => {
      try {
        const event = await perspectiveService.getEvent(req.params.eventId);
        res.json(event);
      } catch (error) {
        res.status(404).json({ error: 'Event not found' });
      }
    }
  );

  // Validate concept classification
  router.post('/api/educational/perspectives/classify',
    authenticate,
    async (req, res) => {
      try {
        const { eventId, conceptId, selectedZones, timeSpent } = req.body;

        const result = await perspectiveService.validateClassification(
          req.user.id,
          eventId,
          conceptId,
          selectedZones,
          timeSpent
        );

        res.json(result);
      } catch (error) {
        res.status(500).json({ error: 'Failed to validate classification' });
      }
    }
  );

  // Evaluate synthesis with GPT-4
  router.post('/api/educational/perspectives/synthesize',
    authenticate,
    synthesisRateLimiter,
    async (req, res) => {
      try {
        const { eventId, synthesisText } = req.body;

        // Validate word count
        const wordCount = synthesisText.trim().split(/\s+/).filter((w: string) => w).length;
        if (wordCount < 130 || wordCount > 170) {
          return res.status(400).json({
            error: 'Síntesis debe tener 150 palabras (±20). Actual: ' + wordCount
          });
        }

        const event = await perspectiveService.getEvent(eventId);
        const perspectiveTexts = event.perspectives.map(p => p.content);

        // Evaluate with OpenAI
        const evaluation = await openaiEvaluator.evaluateSynthesis({
          synthesisText,
          eventTitle: event.title,
          perspectives: perspectiveTexts
        });

        const mlCoins = openaiEvaluator.calculateMLCoins(evaluation.totalScore);

        // Save synthesis
        await perspectiveService.saveSynthesis(
          req.user.id,
          eventId,
          synthesisText,
          wordCount,
          evaluation,
          mlCoins
        );

        // Update ML Coins
        await perspectiveService.addMLCoins(req.user.id, mlCoins);

        // Check achievements
        await perspectiveService.checkAchievements(req.user.id);

        res.json({
          evaluation,
          mlCoinsEarned: mlCoins,
          wordCount
        });

      } catch (error) {
        console.error('Synthesis evaluation error:', error);
        res.status(500).json({ error: 'Failed to evaluate synthesis' });
      }
    }
  );

  // Get student progress
  router.get('/api/educational/perspectives/progress',
    authenticate,
    async (req, res) => {
      try {
        const progress = await perspectiveService.getProgress(req.user.id);
        res.json(progress);
      } catch (error) {
        res.status(500).json({ error: 'Failed to fetch progress' });
      }
    }
  );

  // Get achievements
  router.get('/api/educational/perspectives/achievements',
    authenticate,
    async (req, res) => {
      try {
        const achievements = await perspectiveService.getAchievements(req.user.id);
        res.json(achievements);
      } catch (error) {
        res.status(500).json({ error: 'Failed to fetch achievements' });
      }
    }
  );

  return router;
}
```

### Wireframe ASCII Completo

```
┌─────────────────────────────────────────────────────────────────────────────────────────┐
│  COMPARACIÓN DE PERSPECTIVAS MÚLTIPLES - Marie Curie                      Evento 1/5    │
├─────────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                           │
│  📖 DESCUBRIMIENTO DEL RADIO - 1898                                                      │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐   │
│  │ En diciembre de 1898, Marie y Pierre Curie anunciaron el descubrimiento de un  │   │
│  │ nuevo elemento químico al que llamaron "radio" por su intensa radiactividad.   │   │
│  │ El descubrimiento fue resultado de años de trabajo meticuloso procesando       │   │
│  │ toneladas de pechblenda en condiciones precarias. Marie había observado que... │   │
│  │                                                                                  │   │
│  │ 📍 París, Francia - 26 dic 1898 | 👥 Marie Curie, Pierre Curie, G. Bémont      │   │
│  └──────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                           │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   │
│  FASE 1: LEE LAS 4 PERSPECTIVAS                                                         │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   │
│                                                                                           │
│  [ 🔬 Científica ] [ 🚺 Feminista ] [ 🏳️ Nacionalista ] [ ❤️ Personal ] ← Tabs           │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐   │
│  │ 🔬 PERSPECTIVA CIENTÍFICA                                                       │   │
│  │ ─────────────────────────────────────────────────────────────────────────────  │   │
│  │ El descubrimiento del radio representa un hito metodológico en la historia de  │   │
│  │ la química. Marie Curie aplicó rigurosamente el método científico: observación │   │
│  │ sistemática de anomalías en radiación de minerales, formulación de hipótesis   │   │
│  │ sobre nuevos elementos, diseño experimental meticuloso, y validación           │   │
│  │ cuantitativa mediante mediciones precisas. La técnica de cristalización        │   │
│  │ fraccionada repetida demostró paciencia científica excepcional...              │   │
│  │                                                                                  │   │
│  │ [Leer Feminista →]                                                              │   │
│  └──────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                           │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   │
│  FASE 2: CLASIFICA CONCEPTOS EN EL DIAGRAMA DE VENN                                     │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   │
│                                                                                           │
│  ┌─────────── BANCO DE CONCEPTOS ──────────┐    ┌─── DIAGRAMA DE VENN ─────────────┐  │
│  │ Arrastra conceptos al diagrama:         │    │                                     │  │
│  │                                          │    │       🔬 CIENTÍFICA                │  │
│  │ 📝 "El descubrimiento aplicó el método  │    │      ╱           ╲                 │  │
│  │    científico con rigor excepcional"    │    │     ╱    ●●      ╲                 │  │
│  │    [Arrastrar]                          │    │    │       ╲╱      │                │  │
│  │                                          │    │    │      ╱  ╲     │  🚺 FEMINISTA │  │
│  │ 📝 "Marie trabajó en cobertizo          │    │     ╲   ╱ ●● ╲   ╱                │  │
│  │    inadecuado por discriminación"       │    │      ╲╱   🎯  ╲╱                   │  │
│  │    [Arrastrar]                          │    │      ╱╲       ╱╲                   │  │
│  │                                          │    │     ╱  ╲  ●  ╱  ╲                  │  │
│  │ 📝 "Nombró 'polonio' como acto de       │    │    │    ╲   ╱    │                 │  │
│  │    resistencia política"                │    │    │     ╲ ╱     │                 │  │
│  │    [Arrastrar]                          │    │     ╲           ╱                  │  │
│  │                                          │    │  🏳️ NACIONALISTA   ❤️ PERSONAL   │  │
│  │ 📝 "Sufrió quemaduras por radiación     │    │                                     │  │
│  │    y deterioro de salud"                │    │  Leyenda:                          │  │
│  │    [Arrastrar]                          │    │  ● Concepto colocado               │  │
│  │                                          │    │  🎯 Centro = 4 perspectivas        │  │
│  │ ... (12 conceptos más)                  │    │                                     │  │
│  │                                          │    │  Progreso: 4/16 colocados          │  │
│  │ [💡 Activar Hints]                      │    │  Correctos: 3 | Incorrectos: 1     │  │
│  └──────────────────────────────────────────┘    └─────────────────────────────────────┘  │
│                                                                                           │
│  Puntuación actual: +6 ML Coins (3 conceptos correctos × 2 ML)                          │
│                                                                                           │
│                                          [✅ Revisar Clasificación]                      │
│                                                                                           │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   │
│  FASE 3: ESCRIBE SÍNTESIS INTEGRADORA                                                   │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   │
│                                                                                           │
│  💭 Integra las 4 perspectivas en un párrafo de 150 palabras (±20):                    │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐   │
│  │ El descubrimiento del radio en 1898 ilustra la complejidad de eventos           │   │
│  │ históricos. Científicamente, representa excelencia metodológica y rigor          │   │
│  │ experimental que revolucionó la física atómica. Desde la perspectiva feminista,  │   │
│  │ revela cómo Marie superó discriminación institucional sistemática, trabajando    │   │
│  │ en condiciones precarias negadas a colegas masculinos. Nacionalmente, el         │   │
│  │ descubrimiento tiene significado dual: Marie afirmó identidad polaca nombrando   │   │
│  │ "polonio" mientras Francia reclamaba el logro como triunfo republicano.          │   │
│  │ Personalmente, el costo fue devastador: exposición a radiación que causaría su   │   │
│  │ muerte, sacrificios económicos, y tensiones entre ambición científica y          │   │
│  │ maternidad. Esta multiplicidad de interpretaciones demuestra que eventos         │   │
│  │ históricos no tienen una sola "verdad" sino capas de significado que dependen... │   │
│  │                                                                                   │   │
│  └─────────────────────────────────────────────────────────────────────────────────┘   │
│  Palabras: 148 | Caracteres: 987 ✓                                                     │
│                                                                                           │
│  Preguntas guía:                                                                         │
│  • ¿Qué tienen en común las 4 perspectivas?                                             │
│  • ¿En qué aspectos fundamentales divergen?                                             │
│  • ¿Qué revela esta multiplicidad sobre Marie Curie y su contexto?                      │
│                                                                                           │
│                                         [📤 Enviar para Evaluación IA]                  │
│                                                                                           │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   │
│  FASE 4: FEEDBACK DE IA (GPT-4)                                                         │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━   │
│                                                                                           │
│  🎯 TU PUNTUACIÓN: 82/100 ⭐⭐⭐⭐ (+26 ML Coins)                                        │
│                                                                                           │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐   │
│  │ Dimensión          Puntaje   █████████████████████                              │   │
│  │ ─────────────────────────────────────────────────────────────────────────────  │   │
│  │ ⚖️ Equilibrio        21/25   ████████████████████████░  Muy bueno              │   │
│  │ 🧠 Profundidad       20/25   ████████████████████████░  Sólido                 │   │
│  │ 📚 Evidencia Textual 22/25   ████████████████████████░  Excelente              │   │
│  │ 🔗 Cohesión          19/25   ███████████████████████░░  Bien integrado         │   │
│  └─────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                           │
│  💪 Fortalezas:                                                                          │
│  • Referencias específicas a las 4 perspectivas con ejemplos concretos                  │
│  • Análisis de "multiplicidad de interpretaciones" demuestra meta-cognición              │
│                                                                                           │
│  📈 Áreas de mejora:                                                                     │
│  • Cohesión: Transiciones entre perspectivas algo abruptas. Usa conectores como         │
│    "Sin embargo" o "Simultáneamente" para fluidez.                                      │
│  • Profundidad: Podrías explorar más las tensiones entre perspectivas (ej: conflicto    │
│    entre rigor científico objetivo y carga emocional personal).                          │
│                                                                                           │
│  ✨ Síntesis modelo (ejemplo):                                                           │
│  "El descubrimiento del radio en 1898 ejemplifica cómo eventos históricos adquieren     │
│   significados múltiples según marcos interpretativos. Desde la ciencia pura..."        │
│                                                                                           │
│  [🔄 Reescribir (1 intento adicional)] [➡️ Siguiente Evento]                           │
│                                                                                           │
│  🏆 Logro desbloqueado: "Multi-Ángulo Curie" (+150 ML Coins)                           │
│  Has clasificado 90%+ conceptos correctamente en 3 eventos diferentes.                   │
│                                                                                           │
└─────────────────────────────────────────────────────────────────────────────────────────┘
```

### Dependencias

**Internas (GAMILIT):**
- US-001-02: Base de datos PostgreSQL gamilit_platform
- US-002-01/02: Autenticación JWT y gestión de sesiones
- US-004-02: Sistema ML Coins para recompensas
- Módulo 1 y 2 (EP003): Sistema base de mecánicas educativas

**Externas:**
- **React DnD v16.0.1**: Sistema drag & drop con HTML5 backend
- **React Flow v11.10+** (alternativa): Librería para diagramas interactivos
- **D3.js v7.8+** (alternativa): Visualización de Venn diagram con SVG
- **Framer Motion v11+**: Animaciones de UI y transiciones
- **OpenAI GPT-4 Turbo API**: Evaluación multi-dimensional de síntesis
- **React Hot Toast v2.4.1**: Notificaciones

**Instalación:**
```bash
# Frontend
npm install react-dnd react-dnd-html5-backend framer-motion
# Alternativas: react-flow-renderer o d3

# Backend
npm install openai
```

### Performance y Optimización

**Frontend:**
- Lazy loading de perspectivas (render solo la tab activa)
- Memoization de componentes Venn diagram (React.memo)
- Debouncing en textarea de síntesis (500ms)
- Optimistic UI updates en drag & drop
- Canvas/SVG rendering optimizado para 60 FPS

**Backend:**
- Cache Redis de respuestas GPT-4 (24h TTL, key: hash del texto)
- Rate limiting estricto: 15 evaluaciones/hora/estudiante
- Prepared statements para queries PostgreSQL
- Índices compuestos en tablas de clasificaciones y síntesis
- Async job para actualización de estadísticas (PostgreSQL notify)

**OpenAI API:**
- Temperatura 0.3 para consistencia evaluativa
- JSON mode para parsing confiable
- Timeout de 30 segundos con retry logic (1 reintento)
- Monitoreo de costos con alertas al 80% del presupuesto
- Fallback a evaluación heurística local si API falla

**Targets:**
- Time to Interactive (TTI): < 3s
- Drag & drop latency: < 50ms
- OpenAI evaluation time: < 5s (p95)
- Cache hit rate: ≥70% (reducción de costos IA)
- Lighthouse Performance Score: ≥88

### Estimación de Costos OpenAI

**Modelo**: GPT-4 Turbo ($0.01/1K input tokens, $0.03/1K output tokens)

**Por evaluación**:
- Input: ~1,200 tokens (4 perspectivas resumidas + síntesis + prompt)
- Output: ~800 tokens (evaluación + feedback detallado)
- Costo: $0.012 input + $0.024 output = **$0.036 por síntesis**

**Proyección mensual** (1,000 estudiantes activos):
- Promedio: 3 eventos completados/estudiante/mes
- Total evaluaciones: 3,000/mes
- Costo sin cache: 3,000 × $0.036 = **$108/mes**
- Costo con cache 70%: $108 × 0.3 = **$32.40/mes**

**Presupuesto recomendado**: $50/mes (incluye buffer)

---

## Progreso Actual

**Estado**: Pendiente
**Implementación**: 0%
**Testing**: 0%

### Próximos Pasos

1. **Fase de Contenido Editorial (Sprint 7 - Semana 1)**
   - Redactar 5 eventos históricos de Marie Curie con descripciones neutrales
   - Escribir 20 textos de perspectivas (5 eventos × 4 perspectivas)
   - Crear banco de 80 conceptos clasificados (16 conceptos × 5 eventos)
   - Validación pedagógica con expertos en pensamiento crítico
   - Revisión editorial de tonalidad diferenciada por perspectiva

2. **Fase de Diseño UX/UI (Sprint 7 - Semana 1)**
   - Diseñar diagrama de Venn interactivo (layout, colores, zonas)
   - Prototipar flujo de drag & drop con feedback visual
   - Diseñar componentes de evaluación y feedback de IA
   - Crear visualizaciones de progreso (gráficos de tendencia)

3. **Fase de Implementación Frontend (Sprint 7 - Semana 2)**
   - Componente `PerspectiveComparison.tsx` con tabs de perspectivas
   - Implementar `VennDiagram.tsx` con React DnD o D3.js
   - Sistema drag & drop con validación y hints visuales
   - Formulario de síntesis con contador de palabras
   - Componente de feedback multi-dimensional con progress bars

4. **Fase de Implementación Backend (Sprint 7 - Semana 3)**
   - Crear esquemas PostgreSQL (7 tablas nuevas)
   - Implementar `PerspectiveService` con lógica de validación
   - Integrar OpenAI GPT-4 para evaluación de síntesis
   - Implementar cache Redis y rate limiting
   - Sistema de logros y actualización de progreso

5. **Fase de Testing (Sprint 7 - Semana 4)**
   - Tests unitarios de lógica de clasificación (Jest)
   - Tests de componentes React (Testing Library)
   - Tests de integración OpenAI con mocks
   - Tests e2e de flujo completo (Playwright)
   - Performance testing de drag & drop
   - Validación de accesibilidad (WCAG 2.1 AA)

6. **Fase de Optimización y Deploy**
   - Optimización de queries y cache strategies
   - Monitoreo de costos OpenAI con alertas
   - Ajustes de UX basados en testing de usabilidad
   - Deploy a staging con beta testers
   - Documentación completa (API, componentes, guía docente)

---

## Anexos

### Prompt de Evaluación GPT-4 (Completo)

Ver sección "Integración OpenAI GPT-4 para Evaluación de Síntesis" más arriba para el prompt completo estructurado con instrucciones detalladas de evaluación en las 4 dimensiones.

### Ejemplo de Evaluación IA

```json
{
  "balance": 21,
  "depth": 20,
  "evidence": 22,
  "cohesion": 19,
  "totalScore": 82,
  "feedback": {
    "balance": "Tu síntesis integra las 4 perspectivas de forma equitativa. Dedicas aproximadamente la misma atención a cada ángulo (científico, feminista, nacionalista, personal), lo cual demuestra comprensión equilibrada del evento. Específicamente: 'Científicamente, representa excelencia metodológica' (científica), 'superó discriminación institucional' (feminista), 'significado dual: Polonia/Francia' (nacionalista), 'costo fue devastador' (personal).",

    "depth": "Tu análisis va más allá de descripción superficial. Destacas no solo qué pasó, sino implicaciones más amplias: 'Esta multiplicidad de interpretaciones demuestra que eventos históricos no tienen una sola verdad sino capas de significado'. Sin embargo, podrías profundizar más en las tensiones entre perspectivas: ¿Cómo el rigor científico objetivo contrasta con la carga emocional personal?",

    "evidence": "Excelente uso de evidencia textual específica. Refieres elementos concretos de las perspectivas: 'trabajando en condiciones precarias negadas a colegas masculinos' (feminista), 'nombrando polonio' (nacionalista), 'exposición a radiación que causaría su muerte' (personal). Esto demuestra lectura atenta y capacidad de sintetizar información específica.",

    "cohesion": "Tu síntesis está bien integrada con una narrativa coherente que fluye de dimensión en dimensión. Sin embargo, las transiciones entre perspectivas son algo abruptas. Considera usar conectores explícitos como 'Simultáneamente', 'Por otro lado', 'A pesar de' para crear flujo más elegante entre ideas.",

    "overallFeedback": "Síntesis sólida que demuestra comprensión multi-perspectiva del evento. Fortaleza principal: integración equilibrada de las 4 visiones con evidencia específica. Área de mejora: profundizar en las tensiones y contradicciones entre perspectivas, y mejorar transiciones para cohesión más elegante. Tu conclusión sobre 'multiplicidad de significados' es particularmente insightful y demuestra meta-cognición sobre el proceso de análisis histórico.",

    "strengths": [
      "Equilibrio excelente entre las 4 perspectivas con atención equitativa",
      "Uso de evidencia textual específica y precisa de cada perspectiva",
      "Conclusión meta-cognitiva sobre multiplicidad de interpretaciones históricas"
    ],

    "improvements": [
      "Añadir conectores de transición ('Simultáneamente', 'Por otro lado') para mejorar fluidez",
      "Explorar tensiones entre perspectivas (ej: rigor científico vs. carga emocional)",
      "Profundizar en contradicciones: ¿Cómo coexisten estos significados diferentes?"
    ]
  },

  "modelExample": "El descubrimiento del radio en 1898 ejemplifica la riqueza interpretativa de eventos históricos. Científicamente, representa un hito metodológico: la cristalización fraccionada sistemática y mediciones cuantitativas establecieron nuevos estándares de rigor que revolucionaron la física atómica. Simultáneamente, desde la perspectiva feminista, el logro adquiere significado como triunfo contra discriminación estructural; Marie superó negación de laboratorios oficiales y minimización constante de sus contribuciones, demostrando cómo la excelencia indiscutible puede desafiar narrativas patriarcales. La dimensión nacionalista añade complejidad: Marie convirtió la ciencia en acto político nombrando 'polonio' por su patria ocupada, mientras Francia reclamaba el descubrimiento como triunfo republicano, ilustrando tensiones identitarias en contextos de migración científica. Por otro lado, la perspectiva personal revela costos devastadores: quemaduras por radiación, deterioro de salud, tensiones entre ambición y maternidad. Estas interpretaciones no se contradicen sino que se complementan, demostrando que la verdad histórica es multidimensional y depende del marco analítico utilizado."
}
```

---

## Referencias

1. [INDEX.md](./INDEX.md) - Índice maestro de EP003
2. [MODULO-02-resumen.md](./MODULO-02-resumen.md) - Resumen Módulo 2
3. Paul, R., & Elder, L. (2006). *Critical Thinking Framework*
4. PISA 2025 Reading Framework - "Reflect and Evaluate" dimension
5. Common Core Standards - Integration of Knowledge and Ideas (CCSS.ELA-LITERACY.RH.9-10.9)

---

**Documento generado**: 2025-10-28
**Versión**: 1.0
**Autor**: Claude Code
**Revisión**: Pendiente
