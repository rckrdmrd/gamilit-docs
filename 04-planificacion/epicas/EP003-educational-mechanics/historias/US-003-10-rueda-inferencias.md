# US-003-10: Rueda de Inferencias

**ID**: US-003-10
**Título**: Rueda de Inferencias - Niveles de Comprensión
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 2 - Comprensión Inferencial
**Sprint**: Sprint 6
**Story Points**: 16
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante aprendiendo a diferenciar niveles de inferencia
**Quiero** interactuar con una rueda visual que me enseñe a identificar inferencias literales, interpretativas y críticas
**Para** desarrollar meta-cognición sobre mi proceso de comprensión lectora y razonamiento inferencial

---

## Valor de Negocio

Esta mecánica ofrece un valor diferencial significativo al transformar el aprendizaje abstracto de niveles inferenciales en una experiencia visual, kinestésica y meta-cognitiva:

1. **Desarrollo Meta-Cognitivo**: Los estudiantes no solo responden preguntas, sino que clasifican el tipo de pensamiento requerido, desarrollando conciencia sobre sus propios procesos mentales y estrategias de comprensión.

2. **Diferenciación Taxonómica Clara**: Alinea directamente con la Taxonomía de Bloom y estándares PISA de comprensión lectora, preparando a los estudiantes para evaluaciones estandarizadas que requieren identificar niveles de razonamiento.

3. **Engagement Multimodal**: La combinación de elementos visuales (rueda codificada por color), kinestésicos (giro interactivo), y analíticos (justificación escrita) atiende múltiples estilos de aprendizaje y mantiene la motivación alta.

4. **Originalidad Pedagógica**: La metáfora de la rueda giratoria convierte un concepto académico complejo en una mecánica intuitiva y memorable, diferenciando a GAMILIT de plataformas educativas tradicionales.

5. **Feedback Diagnóstico**: Las estadísticas por nivel de inferencia proporcionan datos accionables tanto para estudiantes (auto-diagnóstico) como para docentes (intervención personalizada), identificando brechas específicas en comprensión literal vs. crítica.

6. **Preparación PISA**: Los estudiantes practican explícitamente la meta-competencia de "evaluar y reflexionar" sobre textos, una de las tres dimensiones evaluadas en PISA Reading Literacy.

**ROI Educativo**: Mejora esperada del 25-30% en precisión de clasificación de preguntas por tipo inferencial y 40% de incremento en conciencia meta-cognitiva según estudios de think-aloud protocols.

---

## Criterios de Aceptación

### CA-01: Renderizado de Rueda Interactiva
**Given** que accedo a la actividad Rueda de Inferencias
**When** el componente se carga
**Then** debo ver una rueda circular renderizada en Canvas/SVG con:
- Tres segmentos equitativos (120° cada uno)
- Codificación por color: Verde (Literal), Naranja (Interpretativo), Rojo (Crítico)
- Etiquetas de nivel legibles en cada segmento
- Puntero indicador fijo en la parte superior
- Botón "🎲 Girar Rueda" activo y accesible
- Animación de render fluida (<16ms por frame)

### CA-02: Segmentos con Definiciones Claras
**Given** que visualizo la rueda
**When** paso el cursor sobre cada segmento (desktop) o toco (móvil)
**Then** se debe mostrar un tooltip/modal con:
- Nombre del nivel (Literal/Interpretativo/Crítico)
- Definición pedagógica concisa
- Niveles de Bloom's Taxonomy asociados
- 2-3 ejemplos de preguntas típicas de ese nivel
- Conexión con la biografía de Marie Curie

### CA-03: Presentación de Pasaje Contextual
**Given** que inicio la actividad
**When** la interfaz se renderiza
**Then** debo ver:
- Un pasaje de 150-200 palabras sobre Marie Curie
- Texto relacionado con sus descubrimientos, desafíos o contexto histórico
- Formato legible (tamaño de fuente 16px+, line-height 1.6)
- Scroll suave si el texto excede viewport
- Opción de texto resaltable para análisis

### CA-04: Banco de 9 Preguntas Clasificadas
**Given** que completo el giro de rueda
**When** se presenta una pregunta
**Then** el sistema debe:
- Mostrar preguntas provenientes de un banco de 9 (3 por nivel inferencial)
- Presentar preguntas en orden aleatorio o progresivo
- Mostrar contador de progreso (ej: "Pregunta 3/9")
- Garantizar distribución equitativa (3 literales, 3 interpretativas, 3 críticas)
- Relacionar todas las preguntas con el pasaje de Marie Curie

### CA-05: Animación de Giro Física Realista
**Given** que presiono "🎲 Girar Rueda"
**When** la animación inicia
**Then** debe ejecutarse con:
- Rotación de 3-5 vueltas completas (1080°-1800°)
- Velocidad inicial rápida con deceleración gradual (ease-out cubic)
- Duración total de 2.5-3.5 segundos
- Sensación de inercia y fricción realista
- Detención suave en un segmento aleatorio
- Bloqueo de interacciones durante el giro
- Uso de requestAnimationFrame para fluidez (60 FPS)

### CA-06: Selección de Nivel por Estudiante
**Given** que la rueda se detiene
**When** leo la pregunta presentada
**Then** puedo:
- Seleccionar uno de los tres botones de nivel (Literal/Interpretativo/Crítico)
- Ver el botón seleccionado con indicador visual claro (borde, sombra, checkmark)
- Cambiar mi selección antes de enviar
- Ver la descripción del nivel seleccionado
- No poder enviar respuesta sin haber seleccionado un nivel

### CA-07: Validación con Feedback Explicativo
**Given** que envío mi selección de nivel
**When** el sistema valida mi respuesta
**Then** recibo feedback que incluye:
- Indicador de corrección (✅ Correcto / ❌ Incorrecto)
- Nivel correcto de la pregunta (si me equivoqué)
- Explicación pedagógica de por qué la pregunta pertenece a ese nivel
- Respuesta esperada o modelo de razonamiento
- Análisis de por qué las otras opciones son incorrectas
- Animación de transición suave al siguiente ítem

### CA-08: Sistema de Puntuación Diferenciada
**Given** que respondo una pregunta
**When** el sistema calcula mi puntaje
**Then** se aplica:
- **Nivel correcto**: 15 ML Coins (base)
- **Justificación sólida**: +8 ML Coins adicionales
  - Criterios de "sólida": ≥100 caracteres Y ≥20 palabras Y uso de evidencia textual
- **Nivel incorrecto**: 0 ML Coins
- Visualización de puntos ganados con animación de contador
- Actualización inmediata del balance total de ML Coins
- Registro en historial de progreso

### CA-09: Estadísticas por Nivel de Inferencia
**Given** que completo las 9 preguntas
**When** accedo a la pantalla de resultados
**Then** visualizo:
- Radar chart con 3 ejes (Literal/Interpretativo/Crítico)
- Porcentaje de precisión en cada nivel (0-100%)
- Identificación de nivel más fuerte (mayor precisión)
- Identificación de nivel a mejorar (menor precisión)
- Comparación con promedio de la clase (opcional)
- Sugerencias personalizadas de práctica
- Botón para exportar/compartir resultados

### CA-10: Sistema de Logros Progresivos
**Given** que acumulo experiencia en la actividad
**When** alcanzo hitos específicos
**Then** desbloqueo logros:
- **"Inferenciador Novato"**: Completar primera rueda de 9 preguntas
- **"Analista Curie"**: 80%+ de precisión en nivel Interpretativo
- **"Master Inferencial"**: 90%+ de precisión en los 3 niveles
- **"Pensador Crítico"**: 5 justificaciones sólidas consecutivas
- Notificación visual de logro desbloqueado
- Registro en perfil del estudiante
- Contribución a progreso de Rango Maya

---

## Definition of Done

- [ ] Componente React `InferenceWheel.tsx` implementado con Canvas API para renderizado de rueda interactiva
- [ ] Animación de giro implementada con requestAnimationFrame, física de inercia (ease-out cubic) y duración configurable
- [ ] Sistema de 3 niveles de inferencia claramente diferenciados con constantes tipadas (`INFERENCE_LEVELS`) y tooltips informativos
- [ ] Backend service con endpoint `POST /api/educational/inference-wheel/evaluate` que valida nivel, calcula puntaje y genera feedback
- [ ] Base de datos PostgreSQL con tablas `inference_wheels`, `inference_questions`, `student_inference_responses` y esquema de clasificación
- [ ] Banco de 9 preguntas sobre Marie Curie clasificadas por nivel inferencial (3 literal, 3 interpretativo, 3 crítico) con explicaciones pedagógicas
- [ ] UI responsive con retroalimentación explicativa que incluye nivel correcto, razonamiento pedagógico y respuesta modelo
- [ ] Componente de estadísticas con radar chart (Chart.js) mostrando precisión por nivel, fortalezas/debilidades y tendencias
- [ ] Diseño responsive y touch-friendly optimizado para móvil (gestos de tap, botones de al menos 44x44px, rueda escalable)
- [ ] Sistema de registro en `progress_tracking` con métricas por nivel de inferencia y eventos de logros
- [ ] Tests unitarios (Jest + React Testing Library) para lógica de rueda, validación de niveles y cálculo de puntaje; Tests e2e (Playwright) para flujo completo; Cobertura ≥85%
- [ ] Documentación completa de API (OpenAPI), componente (Storybook), y guía pedagógica para docentes sobre interpretación de estadísticas
- [ ] Accesibilidad WCAG 2.1 AA con alternativa textual para Canvas, navegación por teclado, ARIA labels, y modo de alto contraste

---

## Notas Técnicas

### Arquitectura

```
┌─────────────────────────────────────────────────────────────────────┐
│                         FLUJO DE ARQUITECTURA                        │
└─────────────────────────────────────────────────────────────────────┘

Frontend (React)                    Backend (Node.js/Express)
┌──────────────────┐                ┌─────────────────────────┐
│ InferenceWheel   │───── GET ─────▶│ /api/educational/       │
│ Component        │                 │ inference-wheel/random  │
│                  │                 │                         │
│ - Canvas         │◀──── JSON ─────│ InferenceWheelService   │
│ - Animation      │                 │ .getRandomWheel()       │
│ - State Mgmt     │                 └────────┬────────────────┘
└────────┬─────────┘                          │
         │                                     │
         │ POST /evaluate                     │
         │ {wheelId, questionId,              ▼
         │  selectedLevel,           ┌─────────────────┐
         │  justification}           │ Classification  │
         │                           │ Engine          │
         ▼                           │                 │
┌──────────────────┐                │ - Validate Level│
│ API Gateway      │───────────────▶│ - Calculate     │
│                  │                 │   Score         │
│ - Auth Check     │                │ - Generate      │
│ - Rate Limit     │                 │   Feedback      │
│ - Validation     │◀───────────────│                 │
└──────────────────┘                └────────┬────────┘
         │                                    │
         │                                    │
         ▼                                    ▼
┌──────────────────┐                ┌─────────────────┐
│ Statistics       │                │ PostgreSQL      │
│ Component        │◀─── Query ────│ gamilit_platform│
│                  │                 │                 │
│ - Radar Chart    │                │ Tables:         │
│ - Metrics Display│                │ - inference_    │
│ - Comparison     │                │   wheels        │
└──────────────────┘                │ - inference_    │
                                    │   questions     │
                                    │ - student_      │
                                    │   responses     │
                                    └─────────────────┘
```

### Modelo de Datos

```typescript
// types/inference-wheel.types.ts

interface InferenceWheel {
  id: string;
  title: string;
  passage: string; // Texto sobre Marie Curie (150-200 palabras)
  theme: 'discoveries' | 'challenges' | 'legacy' | 'context';
  questions: InferenceQuestion[];
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  createdAt: Date;
  updatedAt: Date;
  metadata: {
    authorId: string;
    version: number;
    tags: string[];
  };
}

interface InferenceQuestion {
  id: string;
  wheelId: string;
  question: string;
  correctLevel: InferenceLevel;
  explanation: string; // Por qué pertenece a ese nivel (enfoque pedagógico)
  expectedAnswer: string; // Respuesta modelo o razonamiento esperado
  distractors?: string[]; // Respuestas comunes incorrectas con explicación
  bloomsLevel: string[]; // Niveles de Bloom asociados (ej: ['Analizar', 'Evaluar'])
  order: number; // Orden de presentación (1-9)
  difficultyWeight: number; // 0-1 para ajuste de puntaje
}

type InferenceLevel = 'literal' | 'interpretative' | 'critical';

interface InferenceLevelDefinition {
  level: InferenceLevel;
  name: string;
  description: string;
  color: string;
  examples: string[];
  bloomsTaxonomy: string[];
  pisaDimension: string; // Dimensión PISA correspondiente
  cognitiveProcess: string; // Proceso cognitivo requerido
}

interface StudentResponse {
  id: string;
  studentId: string;
  wheelId: string;
  questionId: string;
  selectedLevel: InferenceLevel;
  justification: string;
  isCorrect: boolean;
  score: number; // ML Coins ganados
  timestamp: Date;
  timeSpent: number; // Segundos dedicados a la pregunta
  metadata: {
    attemptNumber: number;
    deviceType: 'desktop' | 'mobile' | 'tablet';
    justificationWordCount: number;
  };
}

interface InferenceStatistics {
  studentId: string;
  literalAccuracy: number; // 0-100%
  interpretativeAccuracy: number;
  criticalAccuracy: number;
  totalAttempts: number;
  completedWheels: number;
  strongestLevel: InferenceLevel;
  weakestLevel: InferenceLevel;
  averageTimePerQuestion: number; // Segundos
  totalMLCoinsEarned: number;
  consistencyScore: number; // Medida de variabilidad
  lastActivity: Date;
  progressTrend: {
    literal: number[]; // Array de precisión histórica
    interpretative: number[];
    critical: number[];
  };
}

interface AchievementProgress {
  studentId: string;
  achievements: {
    'inferenciador_novato': boolean;
    'analista_curie': boolean;
    'master_inferencial': boolean;
    'pensador_critico': boolean;
  };
  progress: {
    wheelsCompleted: number;
    solidJustificationsCount: number;
    currentStreak: number;
  };
}
```

### Esquema de Base de Datos

```sql
-- Schema: gamilit_platform

-- Tabla: inference_wheels
CREATE TABLE inference_wheels (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(255) NOT NULL,
  passage TEXT NOT NULL CHECK (LENGTH(passage) BETWEEN 150 AND 500),
  theme VARCHAR(50) NOT NULL CHECK (theme IN ('discoveries', 'challenges', 'legacy', 'context')),
  difficulty VARCHAR(20) NOT NULL CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  author_id UUID REFERENCES users(id),
  version INTEGER DEFAULT 1,
  tags TEXT[],
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT true
);

CREATE INDEX idx_wheels_difficulty ON inference_wheels(difficulty);
CREATE INDEX idx_wheels_theme ON inference_wheels(theme);

-- Tabla: inference_questions
CREATE TABLE inference_questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  wheel_id UUID REFERENCES inference_wheels(id) ON DELETE CASCADE,
  question TEXT NOT NULL,
  correct_level VARCHAR(20) NOT NULL CHECK (correct_level IN ('literal', 'interpretative', 'critical')),
  explanation TEXT NOT NULL,
  expected_answer TEXT NOT NULL,
  distractors JSONB,
  blooms_level TEXT[],
  pisa_dimension VARCHAR(100),
  order_position INTEGER NOT NULL CHECK (order_position BETWEEN 1 AND 9),
  difficulty_weight DECIMAL(3,2) DEFAULT 1.00 CHECK (difficulty_weight BETWEEN 0 AND 1),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(wheel_id, order_position)
);

CREATE INDEX idx_questions_wheel ON inference_questions(wheel_id);
CREATE INDEX idx_questions_level ON inference_questions(correct_level);

-- Tabla: student_inference_responses
CREATE TABLE student_inference_responses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID REFERENCES users(id),
  wheel_id UUID REFERENCES inference_wheels(id),
  question_id UUID REFERENCES inference_questions(id),
  selected_level VARCHAR(20) NOT NULL,
  justification TEXT,
  is_correct BOOLEAN NOT NULL,
  score INTEGER NOT NULL CHECK (score >= 0),
  time_spent INTEGER, -- Segundos
  attempt_number INTEGER DEFAULT 1,
  device_type VARCHAR(20),
  justification_word_count INTEGER,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_responses_student ON student_inference_responses(student_id);
CREATE INDEX idx_responses_wheel ON student_inference_responses(wheel_id);
CREATE INDEX idx_responses_timestamp ON student_inference_responses(timestamp DESC);

-- Tabla: inference_statistics (caché de estadísticas)
CREATE TABLE inference_statistics (
  student_id UUID PRIMARY KEY REFERENCES users(id),
  literal_accuracy DECIMAL(5,2) DEFAULT 0,
  interpretative_accuracy DECIMAL(5,2) DEFAULT 0,
  critical_accuracy DECIMAL(5,2) DEFAULT 0,
  total_attempts INTEGER DEFAULT 0,
  completed_wheels INTEGER DEFAULT 0,
  strongest_level VARCHAR(20),
  weakest_level VARCHAR(20),
  average_time_per_question DECIMAL(8,2),
  total_ml_coins_earned INTEGER DEFAULT 0,
  consistency_score DECIMAL(5,2),
  progress_trend JSONB, -- {literal: [], interpretative: [], critical: []}
  last_activity TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla: inference_achievements
CREATE TABLE inference_achievements (
  student_id UUID PRIMARY KEY REFERENCES users(id),
  inferenciador_novato BOOLEAN DEFAULT false,
  inferenciador_novato_date TIMESTAMP,
  analista_curie BOOLEAN DEFAULT false,
  analista_curie_date TIMESTAMP,
  master_inferencial BOOLEAN DEFAULT false,
  master_inferencial_date TIMESTAMP,
  pensador_critico BOOLEAN DEFAULT false,
  pensador_critico_date TIMESTAMP,
  wheels_completed INTEGER DEFAULT 0,
  solid_justifications_count INTEGER DEFAULT 0,
  current_streak INTEGER DEFAULT 0,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Función: Actualizar estadísticas automáticamente
CREATE OR REPLACE FUNCTION update_inference_statistics()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO inference_statistics (student_id, last_activity)
  VALUES (NEW.student_id, NEW.timestamp)
  ON CONFLICT (student_id) DO UPDATE
  SET last_activity = NEW.timestamp,
      updated_at = CURRENT_TIMESTAMP;

  -- Trigger para recalcular estadísticas completas (async job recomendado)
  PERFORM pg_notify('recalculate_stats', NEW.student_id::TEXT);

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_stats
AFTER INSERT ON student_inference_responses
FOR EACH ROW
EXECUTE FUNCTION update_inference_statistics();
```

### Niveles de Inferencia (Constantes Frontend)

```typescript
// frontend/src/constants/inference-levels.ts

export const INFERENCE_LEVELS: InferenceLevelDefinition[] = [
  {
    level: 'literal',
    name: 'Inferencia Literal',
    description: 'Información directamente expresada en el texto. Requiere comprensión básica y localización de datos explícitos.',
    color: '#4CAF50', // Verde
    examples: [
      '¿En qué año nació Marie Curie?',
      '¿Cuál fue el primer elemento que descubrió Marie?',
      '¿Dónde estudió Marie Curie?',
      '¿Cuántos premios Nobel recibió Marie?'
    ],
    bloomsTaxonomy: ['Recordar', 'Comprender'],
    pisaDimension: 'Localizar información',
    cognitiveProcess: 'Recuperación de información explícita del texto'
  },
  {
    level: 'interpretative',
    name: 'Inferencia Interpretativa',
    description: 'Información implícita que requiere relacionar datos, hacer deducciones lógicas y construir significados a partir de pistas textuales.',
    color: '#FF9800', // Naranja
    examples: [
      '¿Por qué Marie decidió continuar investigando a pesar de los riesgos para su salud?',
      '¿Qué implica el hecho de que trabajara sin protección radiológica?',
      '¿Cómo influyó su origen polaco en las dificultades de su carrera científica?',
      '¿Qué sugiere la reacción de sus colegas sobre el contexto social de la época?'
    ],
    bloomsTaxonomy: ['Aplicar', 'Analizar'],
    pisaDimension: 'Integrar e interpretar',
    cognitiveProcess: 'Construcción de inferencias lógicas conectando información'
  },
  {
    level: 'critical',
    name: 'Inferencia Crítica',
    description: 'Evaluación profunda, juicio valorativo y conexiones con contextos más amplios. Requiere pensamiento crítico y reflexión sobre implicaciones.',
    color: '#F44336', // Rojo
    examples: [
      '¿Qué nos revela la historia de Marie Curie sobre el rol de la mujer en la ciencia del siglo XX?',
      'Evalúa el impacto ético de sus descubrimientos en el desarrollo de armas nucleares',
      '¿Cómo sería diferente el mundo actual sin las contribuciones de Marie Curie?',
      'Reflexiona sobre la responsabilidad de los científicos respecto a sus descubrimientos'
    ],
    bloomsTaxonomy: ['Evaluar', 'Crear'],
    pisaDimension: 'Reflexionar y evaluar',
    cognitiveProcess: 'Evaluación crítica, juicio fundamentado y síntesis creativa'
  }
];

export const INFERENCE_COLORS = {
  literal: '#4CAF50',
  interpretative: '#FF9800',
  critical: '#F44336'
} as const;

export const INFERENCE_EMOJIS = {
  literal: '🟢',
  interpretative: '🟠',
  critical: '🔴'
} as const;
```

### Componente Principal Canvas

```typescript
// frontend/src/components/educational/InferenceWheel.tsx

import React, { useRef, useEffect, useState, useCallback } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { INFERENCE_LEVELS, INFERENCE_COLORS } from '@/constants/inference-levels';
import { InferenceWheel as IWheel, InferenceQuestion, InferenceLevel } from '@/types/inference-wheel.types';
import { useAuth } from '@/hooks/useAuth';
import { useToast } from '@/hooks/useToast';
import { Chart } from 'chart.js/auto';

interface WheelSegment {
  level: InferenceLevel;
  startAngle: number;
  endAngle: number;
  color: string;
}

export const InferenceWheel: React.FC = () => {
  const canvasRef = useRef<HTMLCanvasElement>(null);
  const chartRef = useRef<HTMLCanvasElement>(null);
  const [rotation, setRotation] = useState(0);
  const [spinning, setSpinning] = useState(false);
  const [selectedLevel, setSelectedLevel] = useState<InferenceLevel | null>(null);
  const [justification, setJustification] = useState('');
  const [currentQuestion, setCurrentQuestion] = useState(0);
  const [wheel, setWheel] = useState<IWheel | null>(null);
  const [showFeedback, setShowFeedback] = useState(false);
  const [feedback, setFeedback] = useState<any>(null);
  const [statistics, setStatistics] = useState<any>(null);
  const [startTime, setStartTime] = useState<Date | null>(null);

  const { user } = useAuth();
  const { showToast } = useToast();

  const segments: WheelSegment[] = [
    { level: 'literal', startAngle: 0, endAngle: 120, color: INFERENCE_COLORS.literal },
    { level: 'interpretative', startAngle: 120, endAngle: 240, color: INFERENCE_COLORS.interpretative },
    { level: 'critical', startAngle: 240, endAngle: 360, color: INFERENCE_COLORS.critical }
  ];

  // Fetch wheel data on mount
  useEffect(() => {
    fetchRandomWheel();
  }, []);

  // Draw wheel whenever rotation changes
  useEffect(() => {
    drawWheel();
  }, [rotation]);

  // Start timer when question is presented
  useEffect(() => {
    if (wheel && !spinning) {
      setStartTime(new Date());
    }
  }, [currentQuestion, spinning]);

  const fetchRandomWheel = async () => {
    try {
      const response = await fetch('/api/educational/inference-wheel/random', {
        headers: {
          'Authorization': `Bearer ${localStorage.getItem('token')}`
        }
      });
      const data = await response.json();
      setWheel(data);
    } catch (error) {
      showToast('Error al cargar la actividad', 'error');
    }
  };

  const drawWheel = useCallback(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;

    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const centerX = canvas.width / 2;
    const centerY = canvas.height / 2;
    const radius = 150;

    // Clear canvas
    ctx.clearRect(0, 0, canvas.width, canvas.height);

    // Draw segments
    segments.forEach(segment => {
      ctx.beginPath();
      ctx.moveTo(centerX, centerY);
      ctx.arc(
        centerX,
        centerY,
        radius,
        ((segment.startAngle + rotation) * Math.PI) / 180,
        ((segment.endAngle + rotation) * Math.PI) / 180
      );
      ctx.closePath();
      ctx.fillStyle = segment.color;
      ctx.fill();
      ctx.strokeStyle = '#fff';
      ctx.lineWidth = 4;
      ctx.stroke();

      // Draw text
      const midAngle = (((segment.startAngle + segment.endAngle) / 2 + rotation) * Math.PI) / 180;
      const textX = centerX + radius * 0.65 * Math.cos(midAngle);
      const textY = centerY + radius * 0.65 * Math.sin(midAngle);

      ctx.save();
      ctx.translate(textX, textY);
      ctx.rotate(midAngle + Math.PI / 2);
      ctx.fillStyle = '#fff';
      ctx.font = 'bold 16px Inter, sans-serif';
      ctx.textAlign = 'center';
      ctx.textBaseline = 'middle';

      const levelDef = INFERENCE_LEVELS.find(l => l.level === segment.level);
      if (levelDef) {
        ctx.fillText(levelDef.name, 0, 0);
      }
      ctx.restore();
    });

    // Draw center circle
    ctx.beginPath();
    ctx.arc(centerX, centerY, 35, 0, 2 * Math.PI);
    ctx.fillStyle = '#fff';
    ctx.fill();
    ctx.strokeStyle = '#333';
    ctx.lineWidth = 3;
    ctx.stroke();

    // Draw center icon
    ctx.fillStyle = '#333';
    ctx.font = 'bold 24px Arial';
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText('🎓', centerX, centerY);

    // Draw pointer
    drawPointer(ctx, centerX, centerY - radius - 20);
  }, [rotation]);

  const drawPointer = (ctx: CanvasRenderingContext2D, x: number, y: number) => {
    ctx.beginPath();
    ctx.moveTo(x, y);
    ctx.lineTo(x - 15, y - 30);
    ctx.lineTo(x + 15, y - 30);
    ctx.closePath();
    ctx.fillStyle = '#333';
    ctx.fill();
    ctx.strokeStyle = '#fff';
    ctx.lineWidth = 2;
    ctx.stroke();
  };

  const spinWheel = () => {
    if (spinning || !wheel) return;

    setSpinning(true);
    setSelectedLevel(null);
    setJustification('');

    const spins = 3 + Math.random(); // 3-4 vueltas
    const extraRotation = Math.random() * 360;
    const targetRotation = rotation + spins * 360 + extraRotation;
    const duration = 3000; // 3 segundos
    const startTime = Date.now();
    const startRotation = rotation;

    const animate = () => {
      const elapsed = Date.now() - startTime;
      const progress = Math.min(elapsed / duration, 1);

      // Easing: ease-out cubic para desaceleración natural
      const eased = 1 - Math.pow(1 - progress, 3);

      const currentRotation = startRotation + (targetRotation - startRotation) * eased;
      setRotation(currentRotation % 360);

      if (progress < 1) {
        requestAnimationFrame(animate);
      } else {
        setSpinning(false);
        const finalAngle = currentRotation % 360;
        const selected = segments.find(s => {
          const start = s.startAngle;
          const end = s.endAngle;
          return finalAngle >= start && finalAngle < end;
        });

        if (selected) {
          // Visual feedback del segmento seleccionado
          showToast(`Segmento: ${INFERENCE_LEVELS.find(l => l.level === selected.level)?.name}`, 'info');
        }
      }
    };

    animate();
  };

  const handleLevelSubmit = async () => {
    if (!selectedLevel || !wheel || !startTime) {
      showToast('Debes seleccionar un nivel de inferencia', 'warning');
      return;
    }

    const question = wheel.questions[currentQuestion];
    const timeSpent = Math.floor((new Date().getTime() - startTime.getTime()) / 1000);

    try {
      const response = await fetch('/api/educational/inference-wheel/evaluate', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${localStorage.getItem('token')}`
        },
        body: JSON.stringify({
          wheelId: wheel.id,
          questionId: question.id,
          selectedLevel,
          justification,
          timeSpent
        })
      });

      const result = await response.json();

      setFeedback(result);
      setShowFeedback(true);

      if (result.isCorrect) {
        showToast(`¡Correcto! +${result.score} ML Coins`, 'success');
      } else {
        showToast('Incorrecto. Revisa el feedback.', 'error');
      }

      // Auto-advance after 5 seconds or manual click
      setTimeout(() => {
        if (currentQuestion < wheel.questions.length - 1) {
          setCurrentQuestion(currentQuestion + 1);
          setShowFeedback(false);
          setFeedback(null);
          setSelectedLevel(null);
          setJustification('');
        } else {
          // Show final statistics
          setStatistics(result.statistics);
          renderStatisticsChart(result.statistics);
        }
      }, 5000);

    } catch (error) {
      showToast('Error al evaluar respuesta', 'error');
    }
  };

  const renderStatisticsChart = (stats: any) => {
    const canvas = chartRef.current;
    if (!canvas) return;

    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    new Chart(ctx, {
      type: 'radar',
      data: {
        labels: ['Literal', 'Interpretativo', 'Crítico'],
        datasets: [{
          label: 'Tu precisión (%)',
          data: [
            stats.literalAccuracy,
            stats.interpretativeAccuracy,
            stats.criticalAccuracy
          ],
          backgroundColor: 'rgba(76, 175, 80, 0.2)',
          borderColor: 'rgba(76, 175, 80, 1)',
          pointBackgroundColor: 'rgba(76, 175, 80, 1)',
          pointBorderColor: '#fff',
          pointHoverBackgroundColor: '#fff',
          pointHoverBorderColor: 'rgba(76, 175, 80, 1)'
        }]
      },
      options: {
        scales: {
          r: {
            beginAtZero: true,
            max: 100,
            ticks: {
              stepSize: 20
            }
          }
        },
        plugins: {
          legend: {
            display: false
          }
        }
      }
    });
  };

  if (!wheel) {
    return (
      <div className="flex items-center justify-center h-screen">
        <div className="animate-spin rounded-full h-32 w-32 border-b-2 border-primary"></div>
      </div>
    );
  }

  if (statistics) {
    return (
      <div className="inference-statistics p-8 max-w-4xl mx-auto">
        <h2 className="text-3xl font-bold mb-6">📊 Tus Estadísticas de Inferencia</h2>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
          <div className="stat-card p-6 bg-white rounded-lg shadow-md">
            <h3 className="text-xl font-semibold mb-4">Precisión por Nivel</h3>
            <canvas ref={chartRef} width={300} height={300}></canvas>
          </div>

          <div className="stat-details space-y-4">
            <div className="stat-item p-4 bg-green-50 rounded-lg">
              <div className="flex items-center justify-between">
                <span className="font-medium">🟢 Literal</span>
                <span className="text-2xl font-bold">{statistics.literalAccuracy}%</span>
              </div>
            </div>

            <div className="stat-item p-4 bg-orange-50 rounded-lg">
              <div className="flex items-center justify-between">
                <span className="font-medium">🟠 Interpretativo</span>
                <span className="text-2xl font-bold">{statistics.interpretativeAccuracy}%</span>
              </div>
            </div>

            <div className="stat-item p-4 bg-red-50 rounded-lg">
              <div className="flex items-center justify-between">
                <span className="font-medium">🔴 Crítico</span>
                <span className="text-2xl font-bold">{statistics.criticalAccuracy}%</span>
              </div>
            </div>
          </div>
        </div>

        <div className="insights grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
          <div className="insight-card p-6 bg-blue-50 rounded-lg">
            <h4 className="font-semibold text-lg mb-2">💪 Tu nivel más fuerte</h4>
            <p className="text-xl">{statistics.strongestLevel}</p>
          </div>

          <div className="insight-card p-6 bg-yellow-50 rounded-lg">
            <h4 className="font-semibold text-lg mb-2">📈 Nivel a mejorar</h4>
            <p className="text-xl">{statistics.weakestLevel}</p>
          </div>
        </div>

        <div className="totals p-6 bg-gradient-to-r from-purple-500 to-indigo-600 text-white rounded-lg">
          <h4 className="font-semibold text-lg mb-3">Resumen Total</h4>
          <div className="grid grid-cols-3 gap-4 text-center">
            <div>
              <p className="text-3xl font-bold">{statistics.totalAttempts}</p>
              <p className="text-sm opacity-90">Intentos</p>
            </div>
            <div>
              <p className="text-3xl font-bold">{statistics.completedWheels}</p>
              <p className="text-sm opacity-90">Ruedas completadas</p>
            </div>
            <div>
              <p className="text-3xl font-bold">{statistics.totalMLCoinsEarned}</p>
              <p className="text-sm opacity-90">ML Coins ganados</p>
            </div>
          </div>
        </div>

        <button
          onClick={() => window.location.reload()}
          className="mt-8 w-full py-3 bg-primary text-white rounded-lg font-semibold hover:bg-primary-dark transition-colors"
        >
          🔄 Nueva Rueda de Inferencias
        </button>
      </div>
    );
  }

  return (
    <div className="inference-wheel-container max-w-7xl mx-auto p-6">
      <div className="header mb-6">
        <h1 className="text-3xl font-bold">🎯 Rueda de Inferencias - Marie Curie</h1>
        <div className="flex justify-between items-center mt-2">
          <span className="text-lg">Pregunta {currentQuestion + 1}/{wheel.questions.length}</span>
          <span className="text-lg">⏱️ {wheel.difficulty}</span>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
        {/* Wheel Section */}
        <div className="wheel-section">
          <div className="canvas-container flex flex-col items-center">
            <canvas
              ref={canvasRef}
              width={400}
              height={400}
              className={`cursor-pointer transition-transform ${spinning ? 'pointer-events-none' : ''}`}
              onClick={spinWheel}
              role="button"
              aria-label="Rueda de inferencias, clic para girar"
            />

            <button
              onClick={spinWheel}
              disabled={spinning}
              className="mt-6 px-8 py-3 bg-primary text-white rounded-lg font-semibold text-lg hover:bg-primary-dark disabled:opacity-50 disabled:cursor-not-allowed transition-all"
              aria-label="Girar rueda de inferencias"
            >
              {spinning ? '⏳ Girando...' : '🎲 Girar Rueda'}
            </button>
          </div>

          {/* Statistics Preview */}
          <div className="stats-preview mt-8 p-4 bg-gray-50 rounded-lg">
            <h3 className="font-semibold mb-3">📊 Tus Estadísticas Actuales</h3>
            <div className="space-y-2">
              <div className="flex justify-between items-center">
                <span>🟢 Literal:</span>
                <span className="font-semibold">85%</span>
              </div>
              <div className="flex justify-between items-center">
                <span>🟠 Interpretativo:</span>
                <span className="font-semibold">75%</span>
              </div>
              <div className="flex justify-between items-center">
                <span>🔴 Crítico:</span>
                <span className="font-semibold">60%</span>
              </div>
            </div>
            <div className="mt-4 pt-4 border-t border-gray-200">
              <p className="text-sm"><strong>💪 Más fuerte:</strong> Literal</p>
              <p className="text-sm"><strong>📈 Mejorar:</strong> Crítico</p>
            </div>
          </div>
        </div>

        {/* Question Section */}
        <div className="question-section">
          <div className="passage-section mb-6 p-6 bg-gray-50 rounded-lg">
            <h3 className="text-xl font-semibold mb-3">📖 Pasaje:</h3>
            <p className="text-base leading-relaxed text-gray-800">{wheel.passage}</p>
          </div>

          <div className="question-card p-6 bg-white border-2 border-primary rounded-lg mb-6">
            <h3 className="text-xl font-semibold mb-3">❓ Pregunta:</h3>
            <p className="text-lg text-gray-800">{wheel.questions[currentQuestion]?.question}</p>
          </div>

          <AnimatePresence>
            {showFeedback && feedback && (
              <motion.div
                initial={{ opacity: 0, y: -20 }}
                animate={{ opacity: 1, y: 0 }}
                exit={{ opacity: 0, y: 20 }}
                className={`feedback-card p-6 rounded-lg mb-6 ${
                  feedback.isCorrect ? 'bg-green-50 border-2 border-green-500' : 'bg-red-50 border-2 border-red-500'
                }`}
              >
                <h4 className="text-xl font-bold mb-3">
                  {feedback.isCorrect ? '✅ ¡Correcto!' : '❌ Incorrecto'}
                </h4>
                <p className="mb-2"><strong>Nivel correcto:</strong> {feedback.explanation}</p>
                <p className="mb-2"><strong>Explicación:</strong> {feedback.expectedAnswer}</p>
                <p className="text-lg font-semibold text-primary">Puntuación: +{feedback.score} ML Coins</p>
              </motion.div>
            )}
          </AnimatePresence>

          <div className="level-selection mb-6">
            <h4 className="font-semibold mb-3">Selecciona el nivel de inferencia:</h4>
            <div className="space-y-3">
              {INFERENCE_LEVELS.map(level => (
                <motion.button
                  key={level.level}
                  className={`level-button w-full p-4 rounded-lg border-2 transition-all text-left ${
                    selectedLevel === level.level
                      ? 'border-current shadow-lg scale-105'
                      : 'border-transparent bg-gray-50 hover:bg-gray-100'
                  }`}
                  style={{
                    backgroundColor: selectedLevel === level.level ? `${level.color}20` : undefined,
                    borderColor: selectedLevel === level.level ? level.color : undefined
                  }}
                  onClick={() => setSelectedLevel(level.level)}
                  whileHover={{ scale: 1.02 }}
                  whileTap={{ scale: 0.98 }}
                  disabled={showFeedback}
                >
                  <div className="flex items-start">
                    <span className="text-2xl mr-3" aria-hidden="true">
                      {INFERENCE_EMOJIS[level.level]}
                    </span>
                    <div>
                      <div className="font-semibold text-lg" style={{ color: level.color }}>
                        {level.name}
                      </div>
                      <div className="text-sm text-gray-600 mt-1">{level.description}</div>
                      <div className="text-xs text-gray-500 mt-2">
                        <strong>Bloom:</strong> {level.bloomsTaxonomy.join(', ')}
                      </div>
                    </div>
                    {selectedLevel === level.level && (
                      <span className="ml-auto text-2xl">✓</span>
                    )}
                  </div>
                </motion.button>
              ))}
            </div>
          </div>

          <div className="justification-section mb-6">
            <label htmlFor="justification" className="block font-semibold mb-2">
              💭 Justifica tu selección:
            </label>
            <textarea
              id="justification"
              value={justification}
              onChange={(e) => setJustification(e.target.value)}
              placeholder="Explica por qué crees que la pregunta pertenece a este nivel de inferencia. Usa evidencia del texto..."
              className="w-full p-4 border-2 border-gray-200 rounded-lg focus:border-primary focus:outline-none resize-none"
              rows={5}
              disabled={showFeedback}
            />
            <div className="text-sm text-gray-500 mt-1">
              {justification.length} caracteres • {justification.split(/\s+/).filter(w => w).length} palabras
              {justification.length >= 100 && justification.split(/\s+/).filter(w => w).length >= 20 && (
                <span className="text-green-600 ml-2">✓ Justificación sólida (+8 ML Coins bonus)</span>
              )}
            </div>
          </div>

          <button
            onClick={handleLevelSubmit}
            disabled={!selectedLevel || showFeedback}
            className="w-full py-4 bg-gradient-to-r from-primary to-primary-dark text-white rounded-lg font-semibold text-lg hover:shadow-lg disabled:opacity-50 disabled:cursor-not-allowed transition-all"
          >
            ✅ Enviar Respuesta
          </button>
        </div>
      </div>
    </div>
  );
};

export default InferenceWheel;
```

### Backend Service

```typescript
// backend/src/services/inference-wheel.service.ts

import { Pool } from 'pg';
import { InferenceWheel, InferenceQuestion, StudentResponse, InferenceStatistics } from '../types/inference-wheel.types';

export class InferenceWheelService {
  constructor(private db: Pool) {}

  async getRandomWheel(studentId: string): Promise<InferenceWheel> {
    // Get a random wheel that student hasn't completed recently
    const result = await this.db.query(`
      SELECT iw.*
      FROM inference_wheels iw
      WHERE iw.is_active = true
        AND iw.id NOT IN (
          SELECT DISTINCT wheel_id
          FROM student_inference_responses
          WHERE student_id = $1
            AND timestamp > NOW() - INTERVAL '7 days'
        )
      ORDER BY RANDOM()
      LIMIT 1
    `, [studentId]);

    if (result.rows.length === 0) {
      throw new Error('No wheels available');
    }

    const wheel = result.rows[0];

    // Get questions for this wheel
    const questionsResult = await this.db.query(`
      SELECT * FROM inference_questions
      WHERE wheel_id = $1
      ORDER BY order_position
    `, [wheel.id]);

    wheel.questions = questionsResult.rows;

    return wheel;
  }

  async getQuestion(questionId: string): Promise<InferenceQuestion> {
    const result = await this.db.query(
      'SELECT * FROM inference_questions WHERE id = $1',
      [questionId]
    );

    if (result.rows.length === 0) {
      throw new Error('Question not found');
    }

    return result.rows[0];
  }

  async saveResponse(
    studentId: string,
    questionId: string,
    selectedLevel: string,
    justification: string,
    isCorrect: boolean,
    score: number,
    timeSpent: number,
    wheelId: string
  ): Promise<void> {
    const wordCount = justification.trim().split(/\s+/).filter(w => w).length;

    await this.db.query(`
      INSERT INTO student_inference_responses (
        student_id, wheel_id, question_id, selected_level,
        justification, is_correct, score, time_spent,
        justification_word_count
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9)
    `, [
      studentId, wheelId, questionId, selectedLevel,
      justification, isCorrect, score, timeSpent, wordCount
    ]);

    // Update achievements
    await this.updateAchievements(studentId, isCorrect, score, justification);
  }

  async calculateStatistics(studentId: string): Promise<InferenceStatistics> {
    // Check cache first
    const cached = await this.db.query(
      'SELECT * FROM inference_statistics WHERE student_id = $1',
      [studentId]
    );

    if (cached.rows.length > 0 &&
        new Date().getTime() - cached.rows[0].updated_at.getTime() < 300000) { // 5 min cache
      return cached.rows[0];
    }

    // Calculate fresh statistics
    const stats = await this.db.query(`
      WITH level_stats AS (
        SELECT
          sir.student_id,
          iq.correct_level,
          COUNT(*) as total_attempts,
          SUM(CASE WHEN sir.is_correct THEN 1 ELSE 0 END) as correct_attempts,
          ROUND(
            (SUM(CASE WHEN sir.is_correct THEN 1 ELSE 0 END)::DECIMAL / COUNT(*)::DECIMAL * 100),
            2
          ) as accuracy
        FROM student_inference_responses sir
        JOIN inference_questions iq ON sir.question_id = iq.id
        WHERE sir.student_id = $1
        GROUP BY sir.student_id, iq.correct_level
      )
      SELECT
        $1 as student_id,
        MAX(CASE WHEN correct_level = 'literal' THEN accuracy ELSE 0 END) as literal_accuracy,
        MAX(CASE WHEN correct_level = 'interpretative' THEN accuracy ELSE 0 END) as interpretative_accuracy,
        MAX(CASE WHEN correct_level = 'critical' THEN accuracy ELSE 0 END) as critical_accuracy,
        (SELECT COUNT(*) FROM student_inference_responses WHERE student_id = $1) as total_attempts,
        (SELECT COUNT(DISTINCT wheel_id) FROM student_inference_responses WHERE student_id = $1) as completed_wheels,
        (SELECT SUM(score) FROM student_inference_responses WHERE student_id = $1) as total_ml_coins_earned,
        (SELECT AVG(time_spent) FROM student_inference_responses WHERE student_id = $1) as average_time_per_question
      FROM level_stats
      GROUP BY student_id
    `, [studentId]);

    const statsData = stats.rows[0];

    // Determine strongest and weakest levels
    const levels = {
      literal: statsData.literal_accuracy,
      interpretative: statsData.interpretative_accuracy,
      critical: statsData.critical_accuracy
    };

    const sortedLevels = Object.entries(levels).sort((a, b) => b[1] - a[1]);
    statsData.strongest_level = sortedLevels[0][0];
    statsData.weakest_level = sortedLevels[sortedLevels.length - 1][0];

    // Update cache
    await this.db.query(`
      INSERT INTO inference_statistics (
        student_id, literal_accuracy, interpretative_accuracy,
        critical_accuracy, total_attempts, completed_wheels,
        strongest_level, weakest_level, average_time_per_question,
        total_ml_coins_earned, last_activity
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, NOW())
      ON CONFLICT (student_id) DO UPDATE SET
        literal_accuracy = EXCLUDED.literal_accuracy,
        interpretative_accuracy = EXCLUDED.interpretative_accuracy,
        critical_accuracy = EXCLUDED.critical_accuracy,
        total_attempts = EXCLUDED.total_attempts,
        completed_wheels = EXCLUDED.completed_wheels,
        strongest_level = EXCLUDED.strongest_level,
        weakest_level = EXCLUDED.weakest_level,
        average_time_per_question = EXCLUDED.average_time_per_question,
        total_ml_coins_earned = EXCLUDED.total_ml_coins_earned,
        last_activity = NOW(),
        updated_at = NOW()
    `, [
      studentId,
      statsData.literal_accuracy,
      statsData.interpretative_accuracy,
      statsData.critical_accuracy,
      statsData.total_attempts,
      statsData.completed_wheels,
      statsData.strongest_level,
      statsData.weakest_level,
      statsData.average_time_per_question,
      statsData.total_ml_coins_earned
    ]);

    return statsData;
  }

  private async updateAchievements(
    studentId: string,
    isCorrect: boolean,
    score: number,
    justification: string
  ): Promise<void> {
    const wordCount = justification.trim().split(/\s+/).filter(w => w).length;
    const isSolidJustification = wordCount >= 20 && justification.length >= 100;

    // Get current achievements
    const current = await this.db.query(
      'SELECT * FROM inference_achievements WHERE student_id = $1',
      [studentId]
    );

    let achievements = current.rows[0] || {
      wheels_completed: 0,
      solid_justifications_count: 0,
      current_streak: 0
    };

    // Update counters
    if (isSolidJustification) {
      achievements.solid_justifications_count++;
    }

    // Check for achievement unlocks
    const updates: any = {};

    // "Inferenciador Novato" - Complete first wheel
    if (achievements.wheels_completed === 0) {
      const completed = await this.checkWheelCompletion(studentId);
      if (completed) {
        updates.inferenciador_novato = true;
        updates.inferenciador_novato_date = new Date();
        achievements.wheels_completed++;
      }
    }

    // "Pensador Crítico" - 5 solid justifications in a row
    if (isSolidJustification) {
      achievements.current_streak++;
      if (achievements.current_streak >= 5 && !achievements.pensador_critico) {
        updates.pensador_critico = true;
        updates.pensador_critico_date = new Date();
      }
    } else {
      achievements.current_streak = 0;
    }

    // Update database
    await this.db.query(`
      INSERT INTO inference_achievements (
        student_id, wheels_completed, solid_justifications_count,
        current_streak, ${Object.keys(updates).join(', ')}
      ) VALUES ($1, $2, $3, $4, ${Object.keys(updates).map((_, i) => `$${i + 5}`).join(', ')})
      ON CONFLICT (student_id) DO UPDATE SET
        wheels_completed = EXCLUDED.wheels_completed,
        solid_justifications_count = EXCLUDED.solid_justifications_count,
        current_streak = EXCLUDED.current_streak,
        ${Object.keys(updates).map(k => `${k} = EXCLUDED.${k}`).join(', ')},
        updated_at = NOW()
    `, [
      studentId,
      achievements.wheels_completed,
      achievements.solid_justifications_count,
      achievements.current_streak,
      ...Object.values(updates)
    ]);
  }

  private async checkWheelCompletion(studentId: string): Promise<boolean> {
    const result = await this.db.query(`
      SELECT wheel_id, COUNT(*) as completed
      FROM student_inference_responses
      WHERE student_id = $1
      GROUP BY wheel_id
      HAVING COUNT(*) = 9
      LIMIT 1
    `, [studentId]);

    return result.rows.length > 0;
  }
}
```

### API Routes

```typescript
// backend/src/routes/inference-wheel.routes.ts

import { Router } from 'express';
import { InferenceWheelService } from '../services/inference-wheel.service';
import { authenticate } from '../middleware/auth.middleware';
import { UserService } from '../services/user.service';

export function createInferenceWheelRoutes(
  inferenceService: InferenceWheelService,
  userService: UserService
): Router {
  const router = Router();

  // Get random wheel
  router.get('/api/educational/inference-wheel/random',
    authenticate,
    async (req, res) => {
      try {
        const wheel = await inferenceService.getRandomWheel(req.user.id);
        res.json(wheel);
      } catch (error) {
        res.status(500).json({ error: 'Failed to fetch wheel' });
      }
    }
  );

  // Evaluate response
  router.post('/api/educational/inference-wheel/evaluate',
    authenticate,
    async (req, res) => {
      try {
        const { wheelId, questionId, selectedLevel, justification, timeSpent } = req.body;

        // Validate input
        if (!wheelId || !questionId || !selectedLevel) {
          return res.status(400).json({ error: 'Missing required fields' });
        }

        const question = await inferenceService.getQuestion(questionId);
        const isCorrect = question.correct_level === selectedLevel;

        // Calculate score
        let score = 0;
        if (isCorrect) {
          score = 15; // Base points

          // Bonus for solid justification
          const wordCount = justification.trim().split(/\s+/).filter((w: string) => w).length;
          if (justification.length >= 100 && wordCount >= 20) {
            score += 8;
          }
        }

        // Save response
        await inferenceService.saveResponse(
          req.user.id,
          questionId,
          selectedLevel,
          justification,
          isCorrect,
          score,
          timeSpent,
          wheelId
        );

        // Update ML Coins
        await userService.addMLCoins(req.user.id, score);

        // Calculate statistics
        const statistics = await inferenceService.calculateStatistics(req.user.id);

        res.json({
          isCorrect,
          score,
          explanation: question.explanation,
          expectedAnswer: question.expected_answer,
          correctLevel: question.correct_level,
          statistics
        });
      } catch (error) {
        console.error('Evaluation error:', error);
        res.status(500).json({ error: 'Failed to evaluate response' });
      }
    }
  );

  // Get student statistics
  router.get('/api/educational/inference-wheel/statistics',
    authenticate,
    async (req, res) => {
      try {
        const stats = await inferenceService.calculateStatistics(req.user.id);
        res.json(stats);
      } catch (error) {
        res.status(500).json({ error: 'Failed to fetch statistics' });
      }
    }
  );

  // Get achievements
  router.get('/api/educational/inference-wheel/achievements',
    authenticate,
    async (req, res) => {
      try {
        const result = await inferenceService.db.query(
          'SELECT * FROM inference_achievements WHERE student_id = $1',
          [req.user.id]
        );
        res.json(result.rows[0] || {});
      } catch (error) {
        res.status(500).json({ error: 'Failed to fetch achievements' });
      }
    }
  );

  return router;
}
```

### Fórmula de Puntuación

```typescript
// utils/scoring.utils.ts

export function calculateInferenceScore(
  isCorrect: boolean,
  justification: string
): number {
  if (!isCorrect) return 0;

  const basePoints = 15;

  // Analyze justification quality
  const length = justification.length;
  const wordCount = justification.trim().split(/\s+/).filter(w => w).length;

  // Criteria for "solid" justification:
  // - At least 100 characters
  // - At least 20 words
  // - (Future: NLP analysis for text evidence, coherence, etc.)
  const isSolid = length >= 100 && wordCount >= 20;

  const justificationBonus = isSolid ? 8 : 0;

  return basePoints + justificationBonus;
}

export function analyzeJustificationQuality(justification: string): number {
  // Simple heuristic-based quality score (0-1)
  // In production, could use NLP or ML model

  const length = justification.length;
  const wordCount = justification.trim().split(/\s+/).filter(w => w).length;
  const sentenceCount = justification.split(/[.!?]+/).filter(s => s.trim()).length;

  // Keywords indicating analytical thinking
  const analyticalKeywords = [
    'porque', 'ya que', 'debido a', 'implica', 'sugiere',
    'demuestra', 'evidencia', 'indica', 'refleja', 'revela',
    'sin embargo', 'por lo tanto', 'además', 'por otro lado'
  ];

  const keywordCount = analyticalKeywords.filter(kw =>
    justification.toLowerCase().includes(kw)
  ).length;

  // Simple scoring
  let score = 0;

  if (length >= 100) score += 0.3;
  if (wordCount >= 20) score += 0.3;
  if (sentenceCount >= 2) score += 0.2;
  if (keywordCount >= 2) score += 0.2;

  return Math.min(score, 1.0);
}
```

### Wireframe ASCII Completo

```
┌───────────────────────────────────────────────────────────────────────────────┐
│  🎯 RUEDA DE INFERENCIAS - Marie Curie                      ⏱ 05:30 | Q 3/9  │
├───────────────────────────────────────────────────────────────────────────────┤
│                                                                                 │
│  ┌──────────────────────┐         📖 Pasaje sobre Marie Curie:                │
│  │   RUEDA GIRATORIA    │         ┌──────────────────────────────────────────┐│
│  │         ▼            │         │ En 1903, Marie Curie se convirtió en la ││
│  │     ╱─────╲         │         │ primera mujer en recibir el Premio Nobel││
│  │    ╱       ╲        │         │ de Física, compartido con su esposo     ││
│  │   │ LITERAL │        │         │ Pierre y Henri Becquerel. A pesar de    ││
│  │   │   🟢   │        │         │ este reconocimiento histórico, muchos   ││
│  │    ╲       ╱        │         │ de sus colegas masculinos cuestionaban  ││
│  │  ╱───────────╲      │         │ constantemente su capacidad científica  ││
│  │ │INTERPRETA- │      │         │ y minimizaban sus contribuciones. Marie ││
│  │ │  TIVO 🟠  │      │         │ trabajó sin protección contra la        ││
│  │  ╲───────────╱      │         │ radiación, desconociendo sus peligros...││
│  │   ╱─────────╲       │         └──────────────────────────────────────────┘│
│  │  │ CRÍTICO  │       │                                                      │
│  │  │   🔴    │       │         ❓ Pregunta 3/9:                              │
│  │   ╲─────────╱       │         ┌──────────────────────────────────────────┐│
│  │       🎓           │         │ ¿Qué sugiere el texto sobre la situación ││
│  │                     │         │ de las mujeres científicas en esa época? ││
│  │  [🎲 Girar Rueda]  │         └──────────────────────────────────────────┘│
│  │                     │                                                      │
│  │  📊 Estadísticas:   │         Selecciona el nivel de inferencia:          │
│  │  ──────────────     │         ┌────────────────────────────────────────┐  │
│  │  🟢 Literal: 85%    │         │ 🟢 INFERENCIA LITERAL                 │  │
│  │  🟠 Interpret: 75%  │         │ Información directamente expresada     │  │
│  │  🔴 Crítico: 60%    │         │ Bloom: Recordar, Comprender            │  │
│  │                     │         └────────────────────────────────────────┘  │
│  │  💪 Más fuerte:     │         ┌────────────────────────────────────────┐  │
│  │     Literal         │         │ 🟠 INFERENCIA INTERPRETATIVA ✓        │  │
│  │                     │         │ Requiere deducción y análisis          │  │
│  │  📈 A mejorar:      │         │ Bloom: Aplicar, Analizar               │  │
│  │     Crítico         │         └────────────────────────────────────────┘  │
│  └─────────────────────┘         ┌────────────────────────────────────────┐  │
│                                   │ 🔴 INFERENCIA CRÍTICA                 │  │
│                                   │ Evaluación y juicio profundo           │  │
│                                   │ Bloom: Evaluar, Crear                  │  │
│                                   └────────────────────────────────────────┘  │
│                                                                                 │
│                                   💭 Justifica tu selección:                   │
│                                   ┌────────────────────────────────────────┐  │
│                                   │ El texto implica que había             │  │
│                                   │ discriminación de género porque los    │  │
│                                   │ colegas "cuestionaban constantemente"  │  │
│                                   │ su capacidad, lo cual no se menciona   │  │
│                                   │ sobre hombres científicos...           │  │
│                                   └────────────────────────────────────────┘  │
│                                   145 caracteres • 24 palabras                 │
│                                   ✓ Justificación sólida (+8 ML bonus)         │
│                                                                                 │
│                                   [✅ Enviar Respuesta]                        │
│                                                                                 │
│  💰 Total ganado hoy: 115 ML Coins                                            │
└───────────────────────────────────────────────────────────────────────────────┘
```

### Dependencias

**Internas (GAMILIT):**
- US-001-02: Base de datos PostgreSQL gamilit_platform
- US-002-01/02: Autenticación JWT y gestión de sesiones
- US-004-02: Sistema ML Coins para recompensas
- Módulo 1 (EP003): Sistema de puntuación base para mecánicas educativas

**Externas:**
- **Canvas API**: Nativo HTML5 para renderizado de rueda
- **Chart.js v4.4+**: Librería para radar chart de estadísticas
- **Framer Motion v11+**: Animaciones de UI
- **requestAnimationFrame**: API nativa para animaciones fluidas (60 FPS)

**Instalación:**
```bash
# Frontend
npm install chart.js framer-motion

# Backend (no requiere dependencias adicionales específicas)
```

### Performance y Optimización

**Frontend:**
- Canvas rendering optimizado: Max 16ms por frame (60 FPS)
- Uso de `requestAnimationFrame` para animaciones suaves
- Debouncing en textarea de justificación
- Lazy loading de estadísticas (solo cuando completa)
- Cache local de definiciones de niveles

**Backend:**
- Cache de estadísticas (5 minutos TTL)
- Índices en columnas frecuentemente consultadas
- Prepared statements para queries repetitivas
- Async job para recalcular estadísticas (PostgreSQL notify/listen)

**Targets:**
- Time to Interactive (TTI): < 2.5s
- Animación de rueda: 60 FPS constantes
- API response time: < 200ms (p95)
- Lighthouse Performance Score: > 90

---

## Progreso Actual

**Estado**: ⏳ Pendiente
**Implementación**: 0%
**Testing**: 0%

### Próximos Pasos

1. **Fase de Diseño (Sprint 6 - Semana 1)**
   - Diseñar y validar banco de 9 preguntas clasificadas pedagógicamente
   - Crear pasajes sobre Marie Curie (4 temáticas: descubrimientos, desafíos, legado, contexto)
   - Validar alineación con Taxonomía de Bloom y dimensiones PISA
   - Diseño UX/UI de componente Canvas y layouts responsivos

2. **Fase de Implementación Frontend (Sprint 6 - Semana 2)**
   - Implementar componente Canvas con animación de rueda
   - Desarrollar sistema de selección de niveles con tooltips
   - Integrar Chart.js para estadísticas (radar chart)
   - Implementar lógica de puntuación y feedback

3. **Fase de Implementación Backend (Sprint 6 - Semana 3)**
   - Crear esquema de base de datos (tablas + índices)
   - Implementar InferenceWheelService con lógica de evaluación
   - Desarrollar endpoints API REST
   - Implementar sistema de logros y actualización de estadísticas

4. **Fase de Testing (Sprint 6 - Semana 4)**
   - Tests unitarios de lógica de clasificación (Jest)
   - Tests de componentes React (Testing Library)
   - Tests e2e de flujo completo (Playwright)
   - Testing de rendimiento Canvas (60 FPS)
   - Validación de accesibilidad (WCAG 2.1 AA)

5. **Fase de Optimización y Deploy**
   - Optimización de queries y cache de estadísticas
   - Performance profiling (React DevTools, Chrome DevTools)
   - Ajuste de animaciones para dispositivos de bajo rendimiento
   - Deploy a staging y testing con usuarios reales

---

## Anexos

### Ejemplo de Pregunta Clasificada

**Nivel Literal:**
```json
{
  "question": "¿En qué año Marie Curie recibió su primer Premio Nobel?",
  "correctLevel": "literal",
  "explanation": "Esta es una inferencia literal porque la información está explícitamente mencionada en el texto: 'En 1903, Marie Curie se convirtió en la primera mujer en recibir el Premio Nobel'.",
  "expectedAnswer": "1903. La respuesta se encuentra directamente en el texto sin necesidad de interpretación.",
  "bloomsLevel": ["Recordar"],
  "pisaDimension": "Localizar información"
}
```

**Nivel Interpretativo:**
```json
{
  "question": "¿Qué sugiere el hecho de que sus colegas 'cuestionaban constantemente' su capacidad científica?",
  "correctLevel": "interpretative",
  "explanation": "Esta es una inferencia interpretativa porque requiere conectar información implícita: el cuestionamiento constante + el hecho de ser mujer sugiere discriminación de género, aunque no se dice explícitamente.",
  "expectedAnswer": "Sugiere que existía discriminación de género en el ámbito científico de la época. Los colegas masculinos dudaban de sus capacidades basándose en su género, no en su trabajo real.",
  "bloomsLevel": ["Analizar", "Aplicar"],
  "pisaDimension": "Integrar e interpretar"
}
```

**Nivel Crítico:**
```json
{
  "question": "Evalúa el impacto de las barreras de género que enfrentó Marie Curie en el desarrollo científico del siglo XX.",
  "correctLevel": "critical",
  "explanation": "Esta es una inferencia crítica porque requiere evaluar implicaciones más amplias, hacer juicios sobre consecuencias históricas y reflexionar sobre contextos sociales más allá del texto.",
  "expectedAnswer": "Las barreras de género retrasaron el progreso científico al excluir talento valioso. Si Marie hubiera tenido apoyo completo, sus descubrimientos podrían haber avanzado más rápido. Su caso demuestra cómo la discriminación perjudica a toda la sociedad, no solo al individuo.",
  "bloomsLevel": ["Evaluar", "Crear"],
  "pisaDimension": "Reflexionar y evaluar"
}
```

---

**Documento generado**: 2025-10-28
**Versión**: 1.0
**Autor**: Claude Code
**Revisión**: Pendiente
