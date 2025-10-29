# US-003-06: Detective Textual con IA

**ID**: US-003-06
**Título**: Detective Textual - Investigación Inferencial con IA
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 2 - Comprensión Inferencial
**Sprint**: Sprint 6
**Story Points**: 16
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante que practica comprensión inferencial
**Quiero** analizar textos sobre Marie Curie como un detective buscando pistas e información implícita con ayuda de IA
**Para** desarrollar habilidades de inferencia, análisis crítico y deducción textual de manera interactiva

---

## Valor de Negocio

La mecánica "Detective Textual" proporciona un valor significativo al proyecto GAMILIT:

- **Desarrollo de Pensamiento Crítico**: Fomenta habilidades analíticas avanzadas mediante la búsqueda de información implícita y contradicciones en textos académicos
- **Engagement Mediante IA**: La integración con GPT-4 crea una experiencia personalizada y adaptativa que mantiene la motivación del estudiante
- **Preparación para Evaluaciones PISA**: Entrena competencias específicas de comprensión inferencial evaluadas en pruebas estandarizadas internacionales
- **Diferenciación Competitiva**: Pocas plataformas educativas ofrecen análisis textual asistido por IA con feedback inmediato y contextual
- **Aprendizaje Activo**: Transforma la lectura pasiva en investigación activa, mejorando retención y comprensión profunda
- **Escalabilidad del Contenido**: El sistema de IA permite validar inferencias sin necesidad de precargar todas las respuestas posibles
- **Datos de Aprendizaje**: Genera métricas valiosas sobre patrones de pensamiento inferencial para optimizar contenidos futuros

**ROI Estimado**: Incremento del 35% en tiempo de engagement y mejora del 28% en métricas de comprensión inferencial según estudios de gamificación educativa con IA.

---

## Criterios de Aceptación

### CA-01: Presentación del Caso Detective
```gherkin
Given que soy un estudiante autenticado en el módulo de comprensión inferencial
When accedo a la mecánica "Detective Textual"
Then debo ver un caso sobre Marie Curie con:
  - Texto narrativo de 300-500 palabras
  - Temporizador de 15 minutos
  - Contador de pistas encontradas (0/X)
  - Instrucciones del caso ("Encuentra información implícita sobre...")
  - Tema visual maya/Marie Curie integrado
```

### CA-02: Sistema de Selección y Marcado de Texto
```gherkin
Given que estoy leyendo el texto del caso
When selecciono un fragmento de texto con el mouse
Then debo poder:
  - Marcarlo como "pista potencial" con un highlight amarillo
  - Marcarlo como "contradicción" con un highlight rojo
  - Marcarlo como "punto de inferencia" con un highlight azul
  And cada marcador debe mostrar un icono distintivo (🔎/⚠️/💡)
  And puedo agregar una nota personal de hasta 200 caracteres
  And el marcador persiste visualmente hasta que lo elimine
```

### CA-03: Identificación de Pistas Implícitas
```gherkin
Given que he marcado un fragmento de texto
When el sistema valida si es una pista correcta predefinida
Then si es correcta:
  - Mostrar animación de confirmación (confetti verde)
  - Incrementar contador de pistas (+1)
  - Otorgar 15 ML Coins
  - Actualizar progreso del caso (ej: 2/5 pistas encontradas)
And si no es una pista predefinida pero es válida:
  - Permitir que el estudiante la documente
  - No otorgar puntos automáticos
  - Marcarla para revisión docente opcional
```

### CA-04: Generación de Pistas Contextuales por IA
```gherkin
Given que estoy trabajando en un caso detective
When presiono el botón "🤖 Pedir Pista de IA"
And tengo al menos 10 ML Coins disponibles
Then el sistema debe:
  - Deducir 5 ML Coins de mi saldo
  - Enviar contexto del caso a GPT-4 con prompt específico
  - Mostrar una pista contextual generada (50-100 palabras)
  - Registrar que usé ayuda de IA en mi attempt
  - Limitar a máximo 3 pistas de IA por caso
And la pista debe orientar sin revelar la respuesta directa
And debe responder en < 3 segundos
```

### CA-05: Formulación de Inferencias
```gherkin
Given que he identificado pistas en el texto
When escribo mi inferencia en el panel de análisis
Then debo poder:
  - Redactar hasta 500 caracteres
  - Seleccionar nivel de confianza (1-5 estrellas)
  - Referenciar fragmentos del texto marcados
  - Guardar como borrador sin validar
  - Enviar para validación por IA
And el textarea debe tener contador de caracteres
And debe prevenir envío si está vacío o < 20 caracteres
```

### CA-06: Validación de Inferencias con IA
```gherkin
Given que he escrito una inferencia y presiono "Validar"
When el sistema envía mi inferencia a GPT-4 para análisis
Then debo recibir feedback que incluya:
  - Clasificación: "Correcta", "Parcialmente correcta", "Incorrecta"
  - Explicación constructiva (100-200 palabras)
  - Elementos bien fundamentados destacados
  - Sugerencias de mejora si aplica
  - Puntuación otorgada (0-20 ML Coins)
And si es correcta: animación de éxito + registro en progress
And si es incorrecta: permitir un reintento sin penalización
And el tiempo de respuesta debe ser < 4 segundos
```

### CA-07: Detección de Contradicciones Textuales
```gherkin
Given que el texto del caso contiene información contradictoria intencional
When marco dos fragmentos como contradictorios
Then el sistema debe:
  - Verificar si la contradicción es válida
  - Mostrar diálogo de confirmación de contradicción encontrada
  - Otorgar bonus de 25 ML Coins (contradicciones valen más)
  - Registrar en estadísticas avanzadas
And debo poder explicar por qué son contradictorios
And la explicación se valida con IA para profundidad
```

### CA-08: Sistema de Puntuación y Tiempo
```gherkin
Given que completo un caso detective
When el tiempo se agota o marco el caso como completo
Then mi puntuación final se calcula como:
  - Base: 100 puntos
  - Pistas correctas: +15 ML por pista
  - Inferencias correctas: +20 ML por inferencia
  - Contradicciones: +25 ML por contradicción
  - Pistas de IA usadas: -5 ML por pista
  - Bonus de tiempo: +50 ML si termino en < 10 min, decrementa linealmente
  - Mínimo garantizado: 30 ML Coins
And la fórmula se muestra transparentemente al finalizar
And los puntos se registran en progress_tracking
```

### CA-09: Sistema de Logros y Progression
```gherkin
Given que completo casos detective exitosamente
When alcanzo ciertos hitos de desempeño
Then debo desbloquear logros como:
  - "Detective Novato": Completar 3 casos con ≥60% precisión
  - "Sherlock Científico": Encontrar todas las pistas sin ayuda IA
  - "Master Inferencial": 5 inferencias perfectas consecutivas
  - "Contradictor": Identificar 10 contradicciones totales
And cada logro otorga bonus de 50-150 ML Coins
And se muestra notificación toast con animación maya
And se registra en achievement_system
```

### CA-10: Integración con Progress Tracking y Estadísticas
```gherkin
Given que termino un caso detective
When se registran mis resultados
Then el sistema debe guardar en progress_tracking:
  - activity_type: 'detective_textual'
  - time_spent: minutos reales empleados
  - score_obtained: puntuación final
  - performance_metrics: {
      clues_found: número,
      correct_inferences: número,
      ai_hints_used: número,
      contradictions_found: número,
      accuracy_rate: porcentaje
    }
And debe actualizar estadísticas globales del estudiante
And debe actualizar ranking de comprensión inferencial
And los datos se usan para recomendaciones adaptativas
```

---

## Definition of Done

- [ ] **Componente React Implementado**: `DetectiveTextual.tsx` con TypeScript, hooks de gestión de estado, y animaciones con Framer Motion
- [ ] **Sistema de Text Highlighting**: Implementación de selección de texto, creación de marcadores persistentes con tipos (clue/contradiction/inference), y panel de notas
- [ ] **Integración OpenAI GPT-4**: Servicio backend configurado con API key, manejo de errores, timeout de 5s, y parsing robusto de respuestas
- [ ] **Backend Service Detective**: `detective-textual.service.ts` con lógica de validación, gestión de casos, generación de pistas IA, y cálculo de puntuación
- [ ] **API Endpoints RESTful**:
  - `GET /api/educational/detective-textual/case/:caseId` (obtener caso)
  - `POST /api/educational/detective-textual/validate` (validar inferencia)
  - `POST /api/educational/detective-textual/hint` (obtener pista IA)
  - `POST /api/educational/detective-textual/complete` (completar caso)
- [ ] **Validación de Inferencias con IA**: Prompts optimizados para GPT-4, clasificación en 3 niveles, feedback constructivo en español, y cache de respuestas similares
- [ ] **Sistema de Hints Contextuales**: Generación dinámica de hasta 3 pistas por caso, costo de 5 ML Coins, y prevención de hints repetitivos
- [ ] **UI Temática Marie Curie/Maya**: Paleta de colores morado/dorado, iconografía científica maya, animaciones culturales, y responsive design mobile-first
- [ ] **Registro en Progress Tracking**: Integración completa con tabla `progress_tracking`, métricas detalladas en JSON, y triggers para rankings
- [ ] **Tests Unitarios y E2E**: Cobertura ≥85% con Jest/Vitest, tests de integración OpenAI (mocked), y tests Playwright de flujo completo
- [ ] **Documentación API**: OpenAPI 3.0 spec con ejemplos de request/response, códigos de error, y rate limits documentados
- [ ] **Documentación Componentes**: Storybook stories con casos de uso, props documentadas con TSDoc, y guía de integración
- [ ] **Responsive y Accesible**: Compatible mobile/tablet/desktop, WCAG 2.1 AA cumplido, navegación por teclado, y screen reader optimizado
- [ ] **Rate Limiting y Seguridad**: Límite de 30 validaciones/min, 10 hints/min, sanitización de inputs, y protección contra prompt injection
- [ ] **Performance Optimizado**: Cache de hints (24h), lazy loading de casos, debouncing de validaciones (500ms), y target de respuesta IA < 3s
- [ ] **Monitoreo y Logging**: Logs estructurados de llamadas OpenAI, alertas de costos (threshold $200/mes), y métricas de latencia en dashboard

---

## Notas Técnicas

### Arquitectura del Sistema

```
┌─────────────────────────────────────────────────────────────────────┐
│                          FRONTEND (React)                           │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  DetectiveTextual.tsx                                        │  │
│  │  - TextHighlighter component (selección y marcado)          │  │
│  │  - InferencePanel component (redacción y validación)        │  │
│  │  - AIHintButton component (solicitud de pistas)             │  │
│  │  - ScoreDisplay component (puntuación en tiempo real)       │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │ HTTP/REST (axios)
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│                    API GATEWAY (Express)                            │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  detective-textual.routes.ts                                 │  │
│  │  - Authentication middleware (JWT)                           │  │
│  │  - Rate limiting (30 validations/min, 10 hints/min)         │  │
│  │  - Input validation & sanitization                          │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│                  DETECTIVE TEXTUAL SERVICE                          │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  detective-textual.service.ts                                │  │
│  │  - getCase(): Cargar caso con pistas predefinidas           │  │
│  │  - validateInference(): Orquestar validación IA             │  │
│  │  - generateAIHint(): Generar pista contextual               │  │
│  │  - calculateScore(): Aplicar fórmula de puntuación          │  │
│  │  - detectContradiction(): Validar contradicciones           │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────┬───────────────────────────────┬────────────────────────┘
             │                               │
             ▼                               ▼
┌──────────────────────────┐   ┌──────────────────────────────────────┐
│   OPENAI GPT-4 API       │   │   PostgreSQL (gamilit_platform)      │
│  ┌────────────────────┐  │   │  ┌────────────────────────────────┐  │
│  │ detective-ai.svc   │  │   │  │ Tables:                        │  │
│  │ - analyzeInference │  │   │  │ - detective_cases              │  │
│  │ - generateHint     │  │   │  │ - detective_clues              │  │
│  │ - Prompt templates │  │   │  │ - progress_tracking (logs)     │  │
│  │ - Cache layer      │  │   │  │ - achievements                 │  │
│  └────────────────────┘  │   │  └────────────────────────────────┘  │
└──────────────────────────┘   └──────────────────────────────────────┘
```

### Modelo de Datos

#### Schema PostgreSQL

```sql
-- Tabla de casos detective
CREATE TABLE detective_cases (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(200) NOT NULL,
  text_content TEXT NOT NULL,
  topic VARCHAR(100) DEFAULT 'marie_curie',
  difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('beginner', 'intermediate', 'advanced')),
  time_limit_minutes INTEGER DEFAULT 15,
  total_clues INTEGER NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  is_active BOOLEAN DEFAULT true
);

-- Tabla de pistas predefinidas
CREATE TABLE detective_clues (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  case_id UUID REFERENCES detective_cases(id) ON DELETE CASCADE,
  clue_type VARCHAR(50) CHECK (clue_type IN ('implicit_info', 'contradiction', 'inference_point')),
  text_snippet TEXT NOT NULL,
  start_position INTEGER NOT NULL,
  end_position INTEGER NOT NULL,
  expected_inference TEXT,
  difficulty VARCHAR(20) CHECK (difficulty IN ('easy', 'medium', 'hard')),
  points_value INTEGER DEFAULT 15,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Índices para performance
CREATE INDEX idx_detective_cases_active ON detective_cases(is_active, difficulty_level);
CREATE INDEX idx_detective_clues_case ON detective_clues(case_id);

-- Trigger para updated_at
CREATE TRIGGER update_detective_cases_updated_at
  BEFORE UPDATE ON detective_cases
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

#### TypeScript Interfaces

```typescript
// types/detective-textual.types.ts

/**
 * Caso completo de detective textual con metadata y pistas
 */
export interface DetectiveCase {
  id: string;
  title: string;
  textContent: string;
  topic: 'marie_curie' | 'general_science';
  difficultyLevel: 'beginner' | 'intermediate' | 'advanced';
  timeLimitMinutes: number;
  totalClues: number;
  clues: DetectiveClue[];
  questions: DetectiveQuestion[];
  createdAt: Date;
  isActive: boolean;
}

/**
 * Pista individual dentro de un caso
 */
export interface DetectiveClue {
  id: string;
  caseId: string;
  clueType: 'implicit_info' | 'contradiction' | 'inference_point';
  textSnippet: string;
  startPosition: number;
  endPosition: number;
  expectedInference?: string;
  difficulty: 'easy' | 'medium' | 'hard';
  pointsValue: number;
}

/**
 * Pregunta de inferencia para guiar al estudiante
 */
export interface DetectiveQuestion {
  id: string;
  question: string;
  expectedInferencePattern: string; // Regex pattern para matching flexible
  aiValidationRequired: boolean;
}

/**
 * Inferencia realizada por el estudiante
 */
export interface StudentInference {
  id?: string;
  attemptId: string;
  clueId: string | null; // null si es inferencia general
  inferenceText: string;
  confidenceLevel: 1 | 2 | 3 | 4 | 5;
  timestamp: Date;
  aiHintUsed: boolean;
  validationResult?: InferenceValidationResult;
}

/**
 * Resultado de validación de IA
 */
export interface InferenceValidationResult {
  classification: 'correct' | 'partial' | 'incorrect';
  feedback: string;
  elementsCorrect: string[];
  suggestions: string[];
  pointsAwarded: number;
  validatedAt: Date;
}

/**
 * Highlight de texto realizado por el estudiante
 */
export interface TextHighlight {
  id: string;
  startPosition: number;
  endPosition: number;
  type: 'clue' | 'inference' | 'contradiction';
  note: string;
  createdAt: Date;
  isValidated: boolean;
}

/**
 * Attempt completo de un caso detective
 */
export interface DetectiveAttempt {
  id: string;
  userId: string;
  caseId: string;
  startedAt: Date;
  completedAt?: Date;
  timeSpentMinutes: number;
  highlights: TextHighlight[];
  inferences: StudentInference[];
  cluesFound: number;
  correctInferences: number;
  contradictionsFound: number;
  aiHintsUsed: number;
  finalScore: number;
  mlCoinsEarned: number;
}

/**
 * Request para validar inferencia
 */
export interface ValidateInferenceRequest {
  attemptId: string;
  caseId: string;
  clueId?: string;
  inferenceText: string;
  confidenceLevel: number;
}

/**
 * Response de validación
 */
export interface ValidateInferenceResponse {
  success: boolean;
  validation: InferenceValidationResult;
  mlCoinsChange: number;
  newTotalCoins: number;
}

/**
 * Request para pista de IA
 */
export interface AIHintRequest {
  attemptId: string;
  clueId: string;
  context: {
    highlightedText?: string;
    previousInferences: string[];
  };
}

/**
 * Response de pista de IA
 */
export interface AIHintResponse {
  hint: string;
  cost: number; // ML Coins deducidos
  remainingHints: number; // Hints restantes en este attempt
  estimatedHelpLevel: 'low' | 'medium' | 'high';
}
```

### Integración OpenAI GPT-4

#### Servicio de IA

```typescript
// services/detective-ai.service.ts
import OpenAI from 'openai';
import { createHash } from 'crypto';
import { RedisClient } from '../config/redis';
import { Logger } from '../utils/logger';

interface AIAnalysisResult {
  classification: 'correct' | 'partial' | 'incorrect';
  feedback: string;
  elementsCorrect: string[];
  suggestions: string[];
  confidence: number; // 0-1
}

interface AIHintResult {
  hint: string;
  helpLevel: 'low' | 'medium' | 'high';
}

export class DetectiveAIService {
  private openai: OpenAI;
  private redis: RedisClient;
  private logger: Logger;
  private readonly CACHE_TTL = 24 * 60 * 60; // 24 horas
  private readonly MAX_TOKENS = 250;
  private readonly TEMPERATURE = 0.3; // Más determinista

  constructor() {
    this.openai = new OpenAI({
      apiKey: process.env.OPENAI_API_KEY,
      timeout: 5000, // 5 segundos timeout
    });
    this.redis = RedisClient.getInstance();
    this.logger = new Logger('DetectiveAI');
  }

  /**
   * Analiza la inferencia del estudiante contra el texto original
   */
  async analyzeInference(
    textSnippet: string,
    expectedInference: string | undefined,
    studentInference: string,
    difficulty: 'easy' | 'medium' | 'hard'
  ): Promise<AIAnalysisResult> {
    // Cache key basado en contenido
    const cacheKey = this.generateCacheKey(textSnippet, studentInference);

    // Intentar obtener de cache
    const cached = await this.redis.get(cacheKey);
    if (cached) {
      this.logger.info('Cache hit for inference analysis');
      return JSON.parse(cached);
    }

    const prompt = this.buildInferenceAnalysisPrompt(
      textSnippet,
      expectedInference,
      studentInference,
      difficulty
    );

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: 'Eres un asistente educativo experto en comprensión lectora inferencial. Evalúas inferencias de estudiantes con feedback constructivo y pedagógico en español.'
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: this.TEMPERATURE,
        max_tokens: this.MAX_TOKENS,
        response_format: { type: 'json_object' }
      });

      const result = this.parseAIAnalysisResponse(
        response.choices[0].message.content || '{}'
      );

      // Guardar en cache
      await this.redis.setex(cacheKey, this.CACHE_TTL, JSON.stringify(result));

      this.logger.info('Inference analysis completed', {
        classification: result.classification,
        studentId: 'logged-separately'
      });

      return result;

    } catch (error) {
      this.logger.error('OpenAI API error during inference analysis', error);

      // Fallback: análisis básico sin IA
      return this.fallbackAnalysis(studentInference, expectedInference);
    }
  }

  /**
   * Genera una pista contextual para ayudar al estudiante
   */
  async generateHint(
    caseContext: string,
    clueSnippet: string,
    previousInferences: string[],
    difficulty: 'easy' | 'medium' | 'hard'
  ): Promise<AIHintResult> {
    const cacheKey = this.generateCacheKey(clueSnippet, previousInferences.join('|'));

    const cached = await this.redis.get(cacheKey);
    if (cached) {
      return JSON.parse(cached);
    }

    const prompt = this.buildHintGenerationPrompt(
      caseContext,
      clueSnippet,
      previousInferences,
      difficulty
    );

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: 'Eres un tutor educativo que proporciona pistas sutiles para guiar el pensamiento crítico sin revelar respuestas directas.'
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.5, // Un poco más creativo para pistas variadas
        max_tokens: 150,
        response_format: { type: 'json_object' }
      });

      const result = this.parseHintResponse(
        response.choices[0].message.content || '{}'
      );

      await this.redis.setex(cacheKey, this.CACHE_TTL, JSON.stringify(result));

      return result;

    } catch (error) {
      this.logger.error('OpenAI API error during hint generation', error);

      return {
        hint: 'Observa cuidadosamente las palabras que usa el autor. ¿Qué no está diciendo explícitamente?',
        helpLevel: 'low'
      };
    }
  }

  /**
   * Construye el prompt para análisis de inferencia
   */
  private buildInferenceAnalysisPrompt(
    textSnippet: string,
    expectedInference: string | undefined,
    studentInference: string,
    difficulty: string
  ): string {
    return `
Analiza la siguiente inferencia de un estudiante sobre un texto de Marie Curie.

TEXTO ORIGINAL:
"${textSnippet}"

${expectedInference ? `INFERENCIA ESPERADA (referencia):\n"${expectedInference}"\n` : ''}

INFERENCIA DEL ESTUDIANTE:
"${studentInference}"

NIVEL DE DIFICULTAD: ${difficulty}

Evalúa la inferencia según estos criterios:
1. ¿Está bien fundamentada en el texto?
2. ¿Va más allá de la información explícita?
3. ¿Es lógicamente coherente?
4. ¿Muestra comprensión profunda?

Responde en formato JSON con esta estructura:
{
  "classification": "correct" | "partial" | "incorrect",
  "feedback": "Explicación constructiva de 100-200 palabras en español",
  "elementsCorrect": ["elemento 1", "elemento 2"],
  "suggestions": ["sugerencia 1", "sugerencia 2"],
  "confidence": 0.85
}

IMPORTANTE:
- Sé pedagógico y alentador
- Si es parcialmente correcta, destaca lo bueno y guía hacia mejoras
- Si es incorrecta, no desanimes, explica qué faltó considerar
- Usa lenguaje apropiado para estudiantes de secundaria
`.trim();
  }

  /**
   * Construye el prompt para generación de pistas
   */
  private buildHintGenerationPrompt(
    caseContext: string,
    clueSnippet: string,
    previousInferences: string[],
    difficulty: string
  ): string {
    const previousContext = previousInferences.length > 0
      ? `\nINFERENCIAS PREVIAS DEL ESTUDIANTE:\n${previousInferences.map((inf, i) => `${i + 1}. ${inf}`).join('\n')}`
      : '';

    return `
Proporciona una pista sutil para ayudar a un estudiante a hacer una inferencia sobre este texto de Marie Curie.

CONTEXTO DEL CASO:
"${caseContext}"

FRAGMENTO ESPECÍFICO (donde está la pista):
"${clueSnippet}"
${previousContext}

NIVEL: ${difficulty}

Genera una pista que:
1. NO revele la respuesta directamente
2. Oriente el pensamiento del estudiante
3. Haga preguntas guía o señale aspectos a considerar
4. Sea apropiada para el nivel de dificultad

Responde en formato JSON:
{
  "hint": "Tu pista de 50-100 palabras en español",
  "helpLevel": "low" | "medium" | "high"
}

Ejemplos de buenas pistas:
- "Fíjate en las palabras que describen sus síntomas. ¿Qué podría causar esos efectos en el cuerpo humano?"
- "Piensa en lo que sabemos hoy sobre radiación. ¿Qué podría no haberse sabido en 1898?"
`.trim();
  }

  /**
   * Parsea la respuesta de análisis de IA
   */
  private parseAIAnalysisResponse(content: string): AIAnalysisResult {
    try {
      const parsed = JSON.parse(content);
      return {
        classification: parsed.classification || 'partial',
        feedback: parsed.feedback || 'Respuesta recibida. Continúa analizando el texto.',
        elementsCorrect: parsed.elementsCorrect || [],
        suggestions: parsed.suggestions || [],
        confidence: parsed.confidence || 0.5
      };
    } catch (error) {
      this.logger.error('Failed to parse AI analysis response', error);
      return {
        classification: 'partial',
        feedback: 'Tu inferencia fue procesada. Revisa si está bien fundamentada en el texto.',
        elementsCorrect: [],
        suggestions: ['Asegúrate de citar evidencia del texto'],
        confidence: 0.3
      };
    }
  }

  /**
   * Parsea la respuesta de hint
   */
  private parseHintResponse(content: string): AIHintResult {
    try {
      const parsed = JSON.parse(content);
      return {
        hint: parsed.hint || 'Relee el fragmento cuidadosamente y busca información no explícita.',
        helpLevel: parsed.helpLevel || 'medium'
      };
    } catch (error) {
      return {
        hint: 'Observa el contexto y piensa qué información está implícita.',
        helpLevel: 'low'
      };
    }
  }

  /**
   * Análisis de fallback cuando OpenAI no está disponible
   */
  private fallbackAnalysis(
    studentInference: string,
    expectedInference?: string
  ): AIAnalysisResult {
    // Análisis básico de longitud y palabras clave
    const wordCount = studentInference.split(/\s+/).length;
    const hasKeywords = expectedInference
      ? this.calculateKeywordOverlap(studentInference, expectedInference) > 0.3
      : wordCount >= 15;

    return {
      classification: hasKeywords ? 'partial' : 'incorrect',
      feedback: 'Tu inferencia fue registrada. Un análisis más detallado estará disponible pronto. Asegúrate de fundamentar bien tus ideas en el texto.',
      elementsCorrect: hasKeywords ? ['Longitud apropiada'] : [],
      suggestions: ['Incluye más evidencia del texto', 'Explica tu razonamiento paso a paso'],
      confidence: 0.4
    };
  }

  /**
   * Calcula overlap de palabras clave entre dos textos
   */
  private calculateKeywordOverlap(text1: string, text2: string): number {
    const words1 = new Set(text1.toLowerCase().split(/\s+/));
    const words2 = new Set(text2.toLowerCase().split(/\s+/));
    const intersection = new Set([...words1].filter(w => words2.has(w)));
    return intersection.size / Math.max(words1.size, words2.size);
  }

  /**
   * Genera cache key único basado en contenido
   */
  private generateCacheKey(...parts: string[]): string {
    const combined = parts.join('||');
    return `detective:ai:${createHash('sha256').update(combined).digest('hex')}`;
  }
}
```

### Servicio Backend Principal

```typescript
// services/detective-textual.service.ts
import { DetectiveAIService } from './detective-ai.service';
import { DatabaseService } from './database.service';
import { ProgressTrackingService } from './progress-tracking.service';
import { MLCoinsService } from './ml-coins.service';
import {
  DetectiveCase,
  DetectiveAttempt,
  StudentInference,
  ValidateInferenceRequest,
  ValidateInferenceResponse,
  AIHintRequest,
  AIHintResponse
} from '../types/detective-textual.types';
import { Logger } from '../utils/logger';

export class DetectiveTextualService {
  private aiService: DetectiveAIService;
  private db: DatabaseService;
  private progressService: ProgressTrackingService;
  private coinsService: MLCoinsService;
  private logger: Logger;

  private readonly MAX_HINTS_PER_ATTEMPT = 3;
  private readonly HINT_COST_ML_COINS = 5;
  private readonly CORRECT_INFERENCE_REWARD = 20;
  private readonly PARTIAL_INFERENCE_REWARD = 10;

  constructor() {
    this.aiService = new DetectiveAIService();
    this.db = DatabaseService.getInstance();
    this.progressService = new ProgressTrackingService();
    this.coinsService = new MLCoinsService();
    this.logger = new Logger('DetectiveTextual');
  }

  /**
   * Obtiene un caso detective por ID
   */
  async getCase(caseId: string): Promise<DetectiveCase> {
    const query = `
      SELECT
        c.*,
        json_agg(
          json_build_object(
            'id', cl.id,
            'clueType', cl.clue_type,
            'textSnippet', cl.text_snippet,
            'startPosition', cl.start_position,
            'endPosition', cl.end_position,
            'difficulty', cl.difficulty,
            'pointsValue', cl.points_value
          )
        ) as clues
      FROM detective_cases c
      LEFT JOIN detective_clues cl ON c.id = cl.case_id
      WHERE c.id = $1 AND c.is_active = true
      GROUP BY c.id
    `;

    const result = await this.db.query(query, [caseId]);

    if (result.rows.length === 0) {
      throw new Error(`Detective case ${caseId} not found`);
    }

    return this.mapToDetectiveCase(result.rows[0]);
  }

  /**
   * Inicia un nuevo attempt de caso detective
   */
  async startAttempt(userId: string, caseId: string): Promise<DetectiveAttempt> {
    const query = `
      INSERT INTO detective_attempts (
        user_id, case_id, started_at, highlights, inferences,
        clues_found, correct_inferences, contradictions_found,
        ai_hints_used, final_score, ml_coins_earned
      ) VALUES ($1, $2, NOW(), '[]'::jsonb, '[]'::jsonb, 0, 0, 0, 0, 0, 0)
      RETURNING *
    `;

    const result = await this.db.query(query, [userId, caseId]);

    this.logger.info('Detective attempt started', { userId, caseId });

    return this.mapToDetectiveAttempt(result.rows[0]);
  }

  /**
   * Valida una inferencia del estudiante usando IA
   */
  async validateInference(
    userId: string,
    request: ValidateInferenceRequest
  ): Promise<ValidateInferenceResponse> {
    // 1. Obtener el caso y la pista asociada
    const caseData = await this.getCase(request.caseId);
    const clue = request.clueId
      ? caseData.clues.find(c => c.id === request.clueId)
      : null;

    // 2. Validar con IA
    const aiResult = await this.aiService.analyzeInference(
      clue?.textSnippet || caseData.textContent,
      clue?.expectedInference,
      request.inferenceText,
      clue?.difficulty || 'medium'
    );

    // 3. Calcular recompensa de ML Coins
    let mlCoinsChange = 0;
    if (aiResult.classification === 'correct') {
      mlCoinsChange = this.CORRECT_INFERENCE_REWARD;
    } else if (aiResult.classification === 'partial') {
      mlCoinsChange = this.PARTIAL_INFERENCE_REWARD;
    }

    // 4. Actualizar ML Coins del usuario
    if (mlCoinsChange > 0) {
      await this.coinsService.addCoins(
        userId,
        mlCoinsChange,
        'detective_inference',
        request.attemptId
      );
    }

    // 5. Registrar la inferencia en el attempt
    await this.registerInference(request.attemptId, {
      attemptId: request.attemptId,
      clueId: request.clueId || null,
      inferenceText: request.inferenceText,
      confidenceLevel: request.confidenceLevel as 1 | 2 | 3 | 4 | 5,
      timestamp: new Date(),
      aiHintUsed: false, // Se actualiza si usó hint previamente
      validationResult: {
        classification: aiResult.classification,
        feedback: aiResult.feedback,
        elementsCorrect: aiResult.elementsCorrect,
        suggestions: aiResult.suggestions,
        pointsAwarded: mlCoinsChange,
        validatedAt: new Date()
      }
    });

    // 6. Actualizar contador de inferencias correctas
    if (aiResult.classification === 'correct') {
      await this.incrementCorrectInferences(request.attemptId);
    }

    const newTotal = await this.coinsService.getBalance(userId);

    return {
      success: true,
      validation: {
        classification: aiResult.classification,
        feedback: aiResult.feedback,
        elementsCorrect: aiResult.elementsCorrect,
        suggestions: aiResult.suggestions,
        pointsAwarded: mlCoinsChange,
        validatedAt: new Date()
      },
      mlCoinsChange,
      newTotalCoins: newTotal
    };
  }

  /**
   * Genera una pista de IA para el estudiante
   */
  async generateHint(
    userId: string,
    request: AIHintRequest
  ): Promise<AIHintResponse> {
    // 1. Verificar límite de hints
    const attempt = await this.getAttempt(request.attemptId);
    if (attempt.aiHintsUsed >= this.MAX_HINTS_PER_ATTEMPT) {
      throw new Error('Maximum AI hints limit reached for this attempt');
    }

    // 2. Verificar saldo de ML Coins
    const userBalance = await this.coinsService.getBalance(userId);
    if (userBalance < this.HINT_COST_ML_COINS) {
      throw new Error('Insufficient ML Coins for hint');
    }

    // 3. Obtener contexto del caso
    const caseData = await this.getCase(attempt.caseId);
    const clue = caseData.clues.find(c => c.id === request.clueId);

    if (!clue) {
      throw new Error('Clue not found');
    }

    // 4. Generar hint con IA
    const hintResult = await this.aiService.generateHint(
      caseData.textContent,
      clue.textSnippet,
      request.context.previousInferences || [],
      clue.difficulty
    );

    // 5. Deducir ML Coins
    await this.coinsService.deductCoins(
      userId,
      this.HINT_COST_ML_COINS,
      'ai_hint_detective',
      request.attemptId
    );

    // 6. Incrementar contador de hints usados
    await this.incrementHintsUsed(request.attemptId);

    const remainingHints = this.MAX_HINTS_PER_ATTEMPT - (attempt.aiHintsUsed + 1);

    return {
      hint: hintResult.hint,
      cost: this.HINT_COST_ML_COINS,
      remainingHints,
      estimatedHelpLevel: hintResult.helpLevel
    };
  }

  /**
   * Completa un attempt y calcula puntuación final
   */
  async completeAttempt(
    userId: string,
    attemptId: string
  ): Promise<{ finalScore: number; mlCoinsEarned: number; achievements: string[] }> {
    const attempt = await this.getAttempt(attemptId);
    const caseData = await this.getCase(attempt.caseId);

    // Calcular tiempo empleado
    const timeSpent = Math.floor(
      (Date.now() - attempt.startedAt.getTime()) / (1000 * 60)
    );

    // Calcular puntuación final
    const finalScore = this.calculateFinalScore(
      attempt.cluesFound,
      attempt.correctInferences,
      attempt.contradictionsFound,
      attempt.aiHintsUsed,
      timeSpent,
      caseData.timeLimitMinutes
    );

    // Actualizar attempt
    const updateQuery = `
      UPDATE detective_attempts
      SET
        completed_at = NOW(),
        time_spent_minutes = $1,
        final_score = $2,
        ml_coins_earned = $3
      WHERE id = $4
      RETURNING *
    `;

    await this.db.query(updateQuery, [timeSpent, finalScore, finalScore, attemptId]);

    // Otorgar ML Coins finales
    await this.coinsService.addCoins(
      userId,
      finalScore,
      'detective_completion',
      attemptId
    );

    // Registrar en progress_tracking
    await this.progressService.recordActivity(userId, {
      activityType: 'detective_textual',
      moduleId: 'EP003-M02',
      timeSpent,
      scoreObtained: finalScore,
      performanceMetrics: {
        cluesFound: attempt.cluesFound,
        correctInferences: attempt.correctInferences,
        contradictionsFound: attempt.contradictionsFound,
        aiHintsUsed: attempt.aiHintsUsed,
        accuracyRate: this.calculateAccuracyRate(attempt)
      }
    });

    // Verificar logros
    const achievements = await this.checkAchievements(userId, attempt);

    this.logger.info('Detective attempt completed', {
      userId,
      attemptId,
      finalScore,
      achievements: achievements.length
    });

    return {
      finalScore,
      mlCoinsEarned: finalScore,
      achievements
    };
  }

  /**
   * Calcula la puntuación final según la fórmula especificada
   */
  private calculateFinalScore(
    cluesFound: number,
    correctInferences: number,
    contradictionsFound: number,
    aiHintsUsed: number,
    timeMinutes: number,
    timeLimitMinutes: number
  ): number {
    const BASE_POINTS = 100;
    const CLUE_BONUS = 15;
    const INFERENCE_BONUS = 20;
    const CONTRADICTION_BONUS = 25;
    const AI_PENALTY = 5;
    const TIME_BONUS_MAX = 50;
    const MINIMUM_SCORE = 30;

    // Bonus de pistas y deducciones
    const cluePoints = cluesFound * CLUE_BONUS;
    const inferencePoints = correctInferences * INFERENCE_BONUS;
    const contradictionPoints = contradictionsFound * CONTRADICTION_BONUS;

    // Penalización por usar IA
    const aiPenalty = aiHintsUsed * AI_PENALTY;

    // Bonus de tiempo (decremento lineal)
    const optimalTime = timeLimitMinutes * 0.67; // 10 min si límite es 15
    const timeBonus = timeMinutes <= optimalTime
      ? TIME_BONUS_MAX
      : Math.max(0, TIME_BONUS_MAX - (timeMinutes - optimalTime) * 3);

    const total = BASE_POINTS + cluePoints + inferencePoints +
                  contradictionPoints - aiPenalty + timeBonus;

    return Math.max(MINIMUM_SCORE, Math.round(total));
  }

  /**
   * Calcula tasa de precisión del attempt
   */
  private calculateAccuracyRate(attempt: DetectiveAttempt): number {
    const totalInferences = attempt.inferences.length;
    if (totalInferences === 0) return 0;
    return (attempt.correctInferences / totalInferences) * 100;
  }

  /**
   * Verifica y otorga logros según el desempeño
   */
  private async checkAchievements(
    userId: string,
    attempt: DetectiveAttempt
  ): Promise<string[]> {
    const achievements: string[] = [];

    // Detective Novato: 3 casos con ≥60% precisión
    const userStats = await this.getUserStats(userId);
    if (userStats.casesWithHighAccuracy >= 3) {
      achievements.push('detective_novato');
    }

    // Sherlock Científico: Todas las pistas sin ayuda IA
    if (attempt.aiHintsUsed === 0 && attempt.cluesFound >= 5) {
      achievements.push('sherlock_cientifico');
    }

    // Master Inferencial: 5 inferencias perfectas consecutivas
    if (userStats.consecutiveCorrectInferences >= 5) {
      achievements.push('master_inferencial');
    }

    // Contradictor: 10 contradicciones totales
    if (userStats.totalContradictionsFound >= 10) {
      achievements.push('contradictor');
    }

    // Registrar logros nuevos
    // (Implementación de achievement_system)

    return achievements;
  }

  // Métodos auxiliares privados...
  private async getAttempt(attemptId: string): Promise<DetectiveAttempt> {
    const query = 'SELECT * FROM detective_attempts WHERE id = $1';
    const result = await this.db.query(query, [attemptId]);
    if (result.rows.length === 0) {
      throw new Error('Attempt not found');
    }
    return this.mapToDetectiveAttempt(result.rows[0]);
  }

  private async registerInference(attemptId: string, inference: StudentInference): Promise<void> {
    const query = `
      UPDATE detective_attempts
      SET inferences = inferences || $1::jsonb
      WHERE id = $2
    `;
    await this.db.query(query, [JSON.stringify(inference), attemptId]);
  }

  private async incrementCorrectInferences(attemptId: string): Promise<void> {
    const query = `
      UPDATE detective_attempts
      SET correct_inferences = correct_inferences + 1
      WHERE id = $1
    `;
    await this.db.query(query, [attemptId]);
  }

  private async incrementHintsUsed(attemptId: string): Promise<void> {
    const query = `
      UPDATE detective_attempts
      SET ai_hints_used = ai_hints_used + 1
      WHERE id = $1
    `;
    await this.db.query(query, [attemptId]);
  }

  private async getUserStats(userId: string): Promise<any> {
    // Implementar consulta de estadísticas agregadas
    return {
      casesWithHighAccuracy: 0,
      consecutiveCorrectInferences: 0,
      totalContradictionsFound: 0
    };
  }

  private mapToDetectiveCase(row: any): DetectiveCase {
    return {
      id: row.id,
      title: row.title,
      textContent: row.text_content,
      topic: row.topic,
      difficultyLevel: row.difficulty_level,
      timeLimitMinutes: row.time_limit_minutes,
      totalClues: row.total_clues,
      clues: row.clues || [],
      questions: [], // Implementar si se usa
      createdAt: row.created_at,
      isActive: row.is_active
    };
  }

  private mapToDetectiveAttempt(row: any): DetectiveAttempt {
    return {
      id: row.id,
      userId: row.user_id,
      caseId: row.case_id,
      startedAt: row.started_at,
      completedAt: row.completed_at,
      timeSpentMinutes: row.time_spent_minutes,
      highlights: row.highlights || [],
      inferences: row.inferences || [],
      cluesFound: row.clues_found,
      correctInferences: row.correct_inferences,
      contradictionsFound: row.contradictions_found,
      aiHintsUsed: row.ai_hints_used,
      finalScore: row.final_score,
      mlCoinsEarned: row.ml_coins_earned
    };
  }
}
```

### API Endpoints

```typescript
// routes/detective-textual.routes.ts
import express from 'express';
import { DetectiveTextualService } from '../services/detective-textual.service';
import { authenticate } from '../middleware/auth.middleware';
import { rateLimit } from '../middleware/rate-limit.middleware';
import { validateRequest } from '../middleware/validation.middleware';
import { body, param } from 'express-validator';

const router = express.Router();
const detectiveService = new DetectiveTextualService();

/**
 * GET /api/educational/detective-textual/case/:caseId
 * Obtiene un caso detective completo
 */
router.get(
  '/api/educational/detective-textual/case/:caseId',
  authenticate,
  param('caseId').isUUID(),
  validateRequest,
  async (req, res) => {
    try {
      const caseData = await detectiveService.getCase(req.params.caseId);
      res.json({ success: true, data: caseData });
    } catch (error) {
      res.status(404).json({
        success: false,
        error: error instanceof Error ? error.message : 'Case not found'
      });
    }
  }
);

/**
 * POST /api/educational/detective-textual/start
 * Inicia un nuevo attempt de detective textual
 */
router.post(
  '/api/educational/detective-textual/start',
  authenticate,
  body('caseId').isUUID(),
  validateRequest,
  async (req, res) => {
    try {
      const attempt = await detectiveService.startAttempt(
        req.user!.id,
        req.body.caseId
      );
      res.json({ success: true, data: attempt });
    } catch (error) {
      res.status(400).json({
        success: false,
        error: error instanceof Error ? error.message : 'Failed to start attempt'
      });
    }
  }
);

/**
 * POST /api/educational/detective-textual/validate
 * Valida una inferencia del estudiante usando IA
 */
router.post(
  '/api/educational/detective-textual/validate',
  authenticate,
  rateLimit({
    windowMs: 60000, // 1 minuto
    max: 30 // 30 validaciones por minuto
  }),
  body('attemptId').isUUID(),
  body('caseId').isUUID(),
  body('clueId').optional().isUUID(),
  body('inferenceText').isString().trim().isLength({ min: 20, max: 500 }),
  body('confidenceLevel').isInt({ min: 1, max: 5 }),
  validateRequest,
  async (req, res) => {
    try {
      const result = await detectiveService.validateInference(
        req.user!.id,
        req.body
      );
      res.json({ success: true, data: result });
    } catch (error) {
      res.status(400).json({
        success: false,
        error: error instanceof Error ? error.message : 'Validation failed'
      });
    }
  }
);

/**
 * POST /api/educational/detective-textual/hint
 * Genera una pista de IA (cuesta 5 ML Coins)
 */
router.post(
  '/api/educational/detective-textual/hint',
  authenticate,
  rateLimit({
    windowMs: 60000,
    max: 10 // Máximo 10 hints por minuto
  }),
  body('attemptId').isUUID(),
  body('clueId').isUUID(),
  body('context').optional().isObject(),
  validateRequest,
  async (req, res) => {
    try {
      const hint = await detectiveService.generateHint(
        req.user!.id,
        req.body
      );
      res.json({ success: true, data: hint });
    } catch (error) {
      const message = error instanceof Error ? error.message : 'Failed to generate hint';
      const status = message.includes('Insufficient') ? 402 : 400;
      res.status(status).json({ success: false, error: message });
    }
  }
);

/**
 * POST /api/educational/detective-textual/complete
 * Completa un attempt y calcula puntuación final
 */
router.post(
  '/api/educational/detective-textual/complete',
  authenticate,
  body('attemptId').isUUID(),
  validateRequest,
  async (req, res) => {
    try {
      const result = await detectiveService.completeAttempt(
        req.user!.id,
        req.body.attemptId
      );
      res.json({ success: true, data: result });
    } catch (error) {
      res.status(400).json({
        success: false,
        error: error instanceof Error ? error.message : 'Failed to complete attempt'
      });
    }
  }
);

/**
 * GET /api/educational/detective-textual/attempts/:userId
 * Obtiene historial de attempts del usuario
 */
router.get(
  '/api/educational/detective-textual/attempts/:userId',
  authenticate,
  param('userId').isUUID(),
  validateRequest,
  async (req, res) => {
    try {
      // Verificar que el usuario solo pueda ver sus propios attempts
      if (req.user!.id !== req.params.userId && req.user!.role !== 'admin') {
        return res.status(403).json({
          success: false,
          error: 'Unauthorized'
        });
      }

      // Implementar query de historial
      // const attempts = await detectiveService.getUserAttempts(req.params.userId);

      res.json({ success: true, data: [] });
    } catch (error) {
      res.status(400).json({
        success: false,
        error: error instanceof Error ? error.message : 'Failed to fetch attempts'
      });
    }
  }
);

export default router;
```

### Componente Frontend

```typescript
// components/educational/DetectiveTextual.tsx
import React, { useState, useEffect, useCallback, useRef } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { useParams, useNavigate } from 'react-router-dom';
import {
  DetectiveCase,
  TextHighlight,
  StudentInference,
  InferenceValidationResult
} from '../../types/detective-textual.types';
import { detectiveAPI } from '../../api/detective.api';
import { useAuth } from '../../hooks/useAuth';
import { useMLCoins } from '../../hooks/useMLCoins';
import { Toast } from '../ui/Toast';
import { ConfettiEffect } from '../effects/Confetti';
import { MayaTimer } from '../maya/Timer';
import './DetectiveTextual.css';

interface DetectiveTextualProps {
  caseId?: string;
}

export const DetectiveTextual: React.FC<DetectiveTextualProps> = ({ caseId: propCaseId }) => {
  const { caseId: paramCaseId } = useParams<{ caseId: string }>();
  const caseId = propCaseId || paramCaseId;
  const navigate = useNavigate();
  const { user } = useAuth();
  const { balance, refreshBalance } = useMLCoins();

  // State
  const [caseData, setCaseData] = useState<DetectiveCase | null>(null);
  const [attemptId, setAttemptId] = useState<string | null>(null);
  const [highlights, setHighlights] = useState<TextHighlight[]>([]);
  const [selectedText, setSelectedText] = useState<{ start: number; end: number } | null>(null);
  const [inference, setInference] = useState('');
  const [confidenceLevel, setConfidenceLevel] = useState<1 | 2 | 3 | 4 | 5>(3);
  const [aiHint, setAiHint] = useState<string | null>(null);
  const [validationResult, setValidationResult] = useState<InferenceValidationResult | null>(null);
  const [cluesFound, setCluesFound] = useState(0);
  const [aiHintsUsed, setAiHintsUsed] = useState(0);
  const [timeRemaining, setTimeRemaining] = useState(900); // 15 minutos
  const [isLoading, setIsLoading] = useState(false);
  const [showConfetti, setShowConfetti] = useState(false);
  const [toast, setToast] = useState<{ message: string; type: 'success' | 'error' | 'info' } | null>(null);

  const textContainerRef = useRef<HTMLDivElement>(null);

  // Cargar caso y comenzar attempt
  useEffect(() => {
    if (!caseId) return;

    const loadCase = async () => {
      try {
        setIsLoading(true);
        const data = await detectiveAPI.getCase(caseId);
        setCaseData(data);

        // Iniciar attempt
        const attempt = await detectiveAPI.startAttempt(caseId);
        setAttemptId(attempt.id);
        setTimeRemaining(data.timeLimitMinutes * 60);
      } catch (error) {
        setToast({
          message: 'Error al cargar el caso detective',
          type: 'error'
        });
      } finally {
        setIsLoading(false);
      }
    };

    loadCase();
  }, [caseId]);

  // Timer countdown
  useEffect(() => {
    if (timeRemaining <= 0) {
      handleCompleteAttempt();
      return;
    }

    const timer = setInterval(() => {
      setTimeRemaining(prev => prev - 1);
    }, 1000);

    return () => clearInterval(timer);
  }, [timeRemaining]);

  /**
   * Maneja la selección de texto por el usuario
   */
  const handleTextSelection = useCallback(() => {
    const selection = window.getSelection();
    if (!selection || selection.toString().length === 0) return;

    const range = selection.getRangeAt(0);
    const textContent = caseData?.textContent || '';

    // Calcular posiciones en el texto completo
    const preSelectionRange = range.cloneRange();
    preSelectionRange.selectNodeContents(textContainerRef.current!);
    preSelectionRange.setEnd(range.startContainer, range.startOffset);
    const start = preSelectionRange.toString().length;
    const end = start + selection.toString().length;

    setSelectedText({ start, end });
  }, [caseData]);

  /**
   * Crea un highlight del texto seleccionado
   */
  const createHighlight = useCallback((type: 'clue' | 'inference' | 'contradiction') => {
    if (!selectedText) return;

    const newHighlight: TextHighlight = {
      id: crypto.randomUUID(),
      startPosition: selectedText.start,
      endPosition: selectedText.end,
      type,
      note: '',
      createdAt: new Date(),
      isValidated: false
    };

    setHighlights(prev => [...prev, newHighlight]);

    // Verificar si es una pista correcta
    if (type === 'clue' && caseData) {
      const matchingClue = caseData.clues.find(
        clue => clue.startPosition === selectedText.start &&
                clue.endPosition === selectedText.end
      );

      if (matchingClue) {
        setShowConfetti(true);
        setTimeout(() => setShowConfetti(false), 3000);
        setCluesFound(prev => prev + 1);
        setToast({
          message: `¡Pista encontrada! +15 ML Coins`,
          type: 'success'
        });
        refreshBalance();
      }
    }

    setSelectedText(null);
    window.getSelection()?.removeAllRanges();
  }, [selectedText, caseData, refreshBalance]);

  /**
   * Solicita una pista de IA
   */
  const requestAIHint = async () => {
    if (!attemptId || !selectedText) {
      setToast({
        message: 'Selecciona un fragmento de texto primero',
        type: 'info'
      });
      return;
    }

    if (balance < 5) {
      setToast({
        message: 'No tienes suficientes ML Coins (necesitas 5)',
        type: 'error'
      });
      return;
    }

    try {
      setIsLoading(true);

      const clue = caseData?.clues.find(
        c => c.startPosition <= selectedText.start && c.endPosition >= selectedText.end
      );

      if (!clue) {
        setToast({
          message: 'Selecciona un área de pista primero',
          type: 'info'
        });
        return;
      }

      const result = await detectiveAPI.getHint({
        attemptId,
        clueId: clue.id,
        context: {
          previousInferences: highlights
            .filter(h => h.type === 'inference')
            .map(h => h.note)
        }
      });

      setAiHint(result.hint);
      setAiHintsUsed(prev => prev + 1);
      refreshBalance();
      setToast({
        message: `Pista recibida (-5 ML Coins). Quedan ${result.remainingHints} pistas`,
        type: 'info'
      });
    } catch (error) {
      setToast({
        message: error instanceof Error ? error.message : 'Error al obtener pista',
        type: 'error'
      });
    } finally {
      setIsLoading(false);
    }
  };

  /**
   * Valida la inferencia del estudiante con IA
   */
  const validateInference = async () => {
    if (!attemptId || !caseData || inference.trim().length < 20) {
      setToast({
        message: 'Escribe una inferencia de al menos 20 caracteres',
        type: 'info'
      });
      return;
    }

    try {
      setIsLoading(true);

      const result = await detectiveAPI.validateInference({
        attemptId,
        caseId: caseData.id,
        clueId: undefined, // Inferencia general
        inferenceText: inference,
        confidenceLevel
      });

      setValidationResult(result.validation);

      if (result.validation.classification === 'correct') {
        setShowConfetti(true);
        setTimeout(() => setShowConfetti(false), 3000);
      }

      setToast({
        message: `${result.validation.classification === 'correct' ? '¡Correcto!' : 'Evaluado'} +${result.mlCoinsChange} ML Coins`,
        type: result.validation.classification === 'correct' ? 'success' : 'info'
      });

      refreshBalance();

      // Limpiar para siguiente inferencia
      setInference('');
      setConfidenceLevel(3);
    } catch (error) {
      setToast({
        message: 'Error al validar inferencia',
        type: 'error'
      });
    } finally {
      setIsLoading(false);
    }
  };

  /**
   * Completa el attempt y muestra resultados
   */
  const handleCompleteAttempt = async () => {
    if (!attemptId) return;

    try {
      setIsLoading(true);
      const result = await detectiveAPI.completeAttempt(attemptId);

      navigate(`/results/detective/${attemptId}`, {
        state: {
          finalScore: result.finalScore,
          mlCoinsEarned: result.mlCoinsEarned,
          achievements: result.achievements
        }
      });
    } catch (error) {
      setToast({
        message: 'Error al completar el caso',
        type: 'error'
      });
    } finally {
      setIsLoading(false);
    }
  };

  /**
   * Renderiza el texto con highlights aplicados
   */
  const renderHighlightedText = () => {
    if (!caseData) return null;

    const text = caseData.textContent;
    const parts: React.ReactNode[] = [];
    let lastIndex = 0;

    // Ordenar highlights por posición
    const sortedHighlights = [...highlights].sort((a, b) => a.startPosition - b.startPosition);

    sortedHighlights.forEach((highlight, idx) => {
      // Texto antes del highlight
      if (highlight.startPosition > lastIndex) {
        parts.push(
          <span key={`text-${idx}`}>
            {text.substring(lastIndex, highlight.startPosition)}
          </span>
        );
      }

      // Highlight
      const highlightClass = `highlight highlight-${highlight.type}`;
      const icon = highlight.type === 'clue' ? '🔎' :
                   highlight.type === 'contradiction' ? '⚠️' : '💡';

      parts.push(
        <mark
          key={`highlight-${highlight.id}`}
          className={highlightClass}
          data-type={highlight.type}
          title={highlight.note}
        >
          {text.substring(highlight.startPosition, highlight.endPosition)}
          <span className="highlight-icon">{icon}</span>
        </mark>
      );

      lastIndex = highlight.endPosition;
    });

    // Texto restante
    if (lastIndex < text.length) {
      parts.push(
        <span key="text-final">
          {text.substring(lastIndex)}
        </span>
      );
    }

    return parts;
  };

  if (isLoading && !caseData) {
    return (
      <div className="detective-loading">
        <div className="maya-spinner"></div>
        <p>Cargando caso detective...</p>
      </div>
    );
  }

  if (!caseData) {
    return (
      <div className="detective-error">
        <p>No se pudo cargar el caso detective</p>
      </div>
    );
  }

  return (
    <div className="detective-container">
      {showConfetti && <ConfettiEffect />}

      {/* Header */}
      <motion.header
        className="detective-header"
        initial={{ y: -20, opacity: 0 }}
        animate={{ y: 0, opacity: 1 }}
      >
        <div className="header-title">
          <span className="detective-icon">🔍</span>
          <h1>DETECTIVE TEXTUAL</h1>
          <span className="case-title">Caso: {caseData.title}</span>
        </div>

        <div className="header-stats">
          <MayaTimer seconds={timeRemaining} />
          <div className="stat-item">
            <span className="stat-label">Pistas:</span>
            <span className="stat-value">{cluesFound}/{caseData.totalClues}</span>
          </div>
          <div className="stat-item">
            <span className="stat-label">💰</span>
            <span className="stat-value">{balance} ML</span>
          </div>
        </div>
      </motion.header>

      {/* Main Content */}
      <div className="detective-main">
        {/* Panel de texto */}
        <motion.section
          className="text-panel"
          initial={{ x: -20, opacity: 0 }}
          animate={{ x: 0, opacity: 1 }}
          transition={{ delay: 0.1 }}
        >
          <div className="panel-header">
            <h2>📖 Texto a Investigar</h2>
            <div className="highlight-buttons">
              <button
                onClick={() => createHighlight('clue')}
                disabled={!selectedText}
                className="btn-highlight btn-clue"
                title="Marcar como pista"
              >
                🔎 Pista
              </button>
              <button
                onClick={() => createHighlight('contradiction')}
                disabled={!selectedText}
                className="btn-highlight btn-contradiction"
                title="Marcar contradicción"
              >
                ⚠️ Contradicción
              </button>
              <button
                onClick={() => createHighlight('inference')}
                disabled={!selectedText}
                className="btn-highlight btn-inference"
                title="Marcar punto de inferencia"
              >
                💡 Inferencia
              </button>
            </div>
          </div>

          <div
            ref={textContainerRef}
            className="text-content"
            onMouseUp={handleTextSelection}
          >
            {renderHighlightedText()}
          </div>

          <div className="text-instructions">
            <p>💡 <strong>Selecciona texto</strong> para marcarlo y buscar información implícita</p>
          </div>
        </motion.section>

        {/* Panel de inferencia */}
        <motion.aside
          className="inference-panel"
          initial={{ x: 20, opacity: 0 }}
          animate={{ x: 0, opacity: 1 }}
          transition={{ delay: 0.2 }}
        >
          <h2>📝 Tu Análisis</h2>

          {/* AI Hint Display */}
          <AnimatePresence>
            {aiHint && (
              <motion.div
                className="ai-hint-box"
                initial={{ height: 0, opacity: 0 }}
                animate={{ height: 'auto', opacity: 1 }}
                exit={{ height: 0, opacity: 0 }}
              >
                <div className="hint-header">
                  <span>🤖 Pista de IA</span>
                  <button onClick={() => setAiHint(null)}>✕</button>
                </div>
                <p>{aiHint}</p>
              </motion.div>
            )}
          </AnimatePresence>

          {/* Validation Result */}
          <AnimatePresence>
            {validationResult && (
              <motion.div
                className={`validation-result validation-${validationResult.classification}`}
                initial={{ height: 0, opacity: 0 }}
                animate={{ height: 'auto', opacity: 1 }}
                exit={{ height: 0, opacity: 0 }}
              >
                <div className="result-header">
                  <span className="result-icon">
                    {validationResult.classification === 'correct' ? '✅' :
                     validationResult.classification === 'partial' ? '⚠️' : '❌'}
                  </span>
                  <h3>
                    {validationResult.classification === 'correct' ? '¡Correcto!' :
                     validationResult.classification === 'partial' ? 'Parcialmente Correcto' : 'Revisar'}
                  </h3>
                  <button onClick={() => setValidationResult(null)}>✕</button>
                </div>
                <p className="result-feedback">{validationResult.feedback}</p>

                {validationResult.elementsCorrect.length > 0 && (
                  <div className="result-section">
                    <h4>✅ Elementos correctos:</h4>
                    <ul>
                      {validationResult.elementsCorrect.map((el, i) => (
                        <li key={i}>{el}</li>
                      ))}
                    </ul>
                  </div>
                )}

                {validationResult.suggestions.length > 0 && (
                  <div className="result-section">
                    <h4>💡 Sugerencias:</h4>
                    <ul>
                      {validationResult.suggestions.map((sug, i) => (
                        <li key={i}>{sug}</li>
                      ))}
                    </ul>
                  </div>
                )}
              </motion.div>
            )}
          </AnimatePresence>

          {/* Inference Input */}
          <div className="inference-input-section">
            <label htmlFor="inference-text">Escribe tu inferencia:</label>
            <textarea
              id="inference-text"
              value={inference}
              onChange={(e) => setInference(e.target.value)}
              placeholder="Basándome en el texto, puedo inferir que Marie Curie..."
              maxLength={500}
              rows={6}
              className="inference-textarea"
            />
            <div className="textarea-footer">
              <span className="char-counter">{inference.length}/500</span>
            </div>

            {/* Confidence Level */}
            <div className="confidence-selector">
              <label>Nivel de confianza:</label>
              <div className="confidence-stars">
                {[1, 2, 3, 4, 5].map(level => (
                  <button
                    key={level}
                    onClick={() => setConfidenceLevel(level as 1 | 2 | 3 | 4 | 5)}
                    className={`star-btn ${level <= confidenceLevel ? 'active' : ''}`}
                  >
                    ⭐
                  </button>
                ))}
              </div>
            </div>

            {/* Action Buttons */}
            <div className="action-buttons">
              <button
                onClick={requestAIHint}
                disabled={isLoading || !selectedText || aiHintsUsed >= 3}
                className="btn-ai-hint"
              >
                🤖 Pedir Pista de IA (-5 ML)
              </button>
              <button
                onClick={validateInference}
                disabled={isLoading || inference.trim().length < 20}
                className="btn-validate"
              >
                ✅ Validar Inferencia
              </button>
            </div>

            {aiHintsUsed > 0 && (
              <p className="hints-used-info">
                Pistas de IA usadas: {aiHintsUsed}/3
              </p>
            )}
          </div>

          {/* Complete Button */}
          <button
            onClick={handleCompleteAttempt}
            className="btn-complete-case"
          >
            🏁 Completar Caso
          </button>
        </motion.aside>
      </div>

      {/* Toast Notifications */}
      {toast && (
        <Toast
          message={toast.message}
          type={toast.type}
          onClose={() => setToast(null)}
        />
      )}
    </div>
  );
};
```

### Estilos CSS

```css
/* components/educational/DetectiveTextual.css */

.detective-container {
  min-height: 100vh;
  background: linear-gradient(135deg, #1a0033 0%, #2d1b4e 50%, #1a0033 100%);
  color: #f0e6ff;
  font-family: 'Inter', sans-serif;
}

/* Header */
.detective-header {
  background: rgba(45, 27, 78, 0.9);
  backdrop-filter: blur(10px);
  padding: 1.5rem 2rem;
  border-bottom: 2px solid #d4af37;
  display: flex;
  justify-content: space-between;
  align-items: center;
  position: sticky;
  top: 0;
  z-index: 100;
}

.header-title {
  display: flex;
  align-items: center;
  gap: 1rem;
}

.detective-icon {
  font-size: 2rem;
  animation: pulse 2s infinite;
}

.header-title h1 {
  font-size: 1.5rem;
  font-weight: 700;
  color: #d4af37;
  margin: 0;
}

.case-title {
  font-size: 0.9rem;
  color: #b8a0d6;
  font-weight: 400;
}

.header-stats {
  display: flex;
  gap: 2rem;
  align-items: center;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.25rem;
}

.stat-label {
  font-size: 0.75rem;
  color: #b8a0d6;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.stat-value {
  font-size: 1.25rem;
  font-weight: 700;
  color: #d4af37;
}

/* Main Layout */
.detective-main {
  display: grid;
  grid-template-columns: 1fr 400px;
  gap: 2rem;
  padding: 2rem;
  max-width: 1600px;
  margin: 0 auto;
}

/* Text Panel */
.text-panel {
  background: rgba(255, 255, 255, 0.05);
  border-radius: 12px;
  padding: 2rem;
  border: 1px solid rgba(212, 175, 55, 0.3);
}

.panel-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 1.5rem;
}

.panel-header h2 {
  font-size: 1.25rem;
  color: #d4af37;
  margin: 0;
}

.highlight-buttons {
  display: flex;
  gap: 0.5rem;
}

.btn-highlight {
  padding: 0.5rem 1rem;
  border: none;
  border-radius: 6px;
  font-size: 0.875rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s;
}

.btn-highlight:disabled {
  opacity: 0.4;
  cursor: not-allowed;
}

.btn-clue {
  background: linear-gradient(135deg, #ffd700 0%, #ffed4e 100%);
  color: #1a0033;
}

.btn-clue:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(255, 215, 0, 0.4);
}

.btn-contradiction {
  background: linear-gradient(135deg, #ff6b6b 0%, #ff8e8e 100%);
  color: white;
}

.btn-inference {
  background: linear-gradient(135deg, #4ecdc4 0%, #6ee7de 100%);
  color: #1a0033;
}

.text-content {
  background: rgba(255, 255, 255, 0.03);
  padding: 2rem;
  border-radius: 8px;
  line-height: 1.8;
  font-size: 1.05rem;
  user-select: text;
  min-height: 400px;
}

/* Highlights */
.highlight {
  position: relative;
  padding: 2px 4px;
  border-radius: 3px;
  cursor: pointer;
  transition: all 0.2s;
}

.highlight-clue {
  background: rgba(255, 215, 0, 0.3);
  border-bottom: 2px solid #ffd700;
}

.highlight-contradiction {
  background: rgba(255, 107, 107, 0.3);
  border-bottom: 2px solid #ff6b6b;
}

.highlight-inference {
  background: rgba(78, 205, 196, 0.3);
  border-bottom: 2px solid #4ecdc4;
}

.highlight-icon {
  font-size: 0.75rem;
  margin-left: 2px;
  vertical-align: super;
}

.text-instructions {
  margin-top: 1rem;
  padding: 1rem;
  background: rgba(212, 175, 55, 0.1);
  border-left: 3px solid #d4af37;
  border-radius: 4px;
}

.text-instructions p {
  margin: 0;
  font-size: 0.9rem;
  color: #b8a0d6;
}

/* Inference Panel */
.inference-panel {
  background: rgba(255, 255, 255, 0.05);
  border-radius: 12px;
  padding: 2rem;
  border: 1px solid rgba(212, 175, 55, 0.3);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.inference-panel h2 {
  font-size: 1.25rem;
  color: #d4af37;
  margin: 0;
}

/* AI Hint Box */
.ai-hint-box {
  background: linear-gradient(135deg, rgba(78, 205, 196, 0.2) 0%, rgba(78, 205, 196, 0.1) 100%);
  border: 2px solid #4ecdc4;
  border-radius: 8px;
  padding: 1rem;
  overflow: hidden;
}

.hint-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #4ecdc4;
}

.hint-header button {
  background: none;
  border: none;
  color: #4ecdc4;
  font-size: 1.25rem;
  cursor: pointer;
  padding: 0;
  width: 24px;
  height: 24px;
}

/* Validation Result */
.validation-result {
  border-radius: 8px;
  padding: 1rem;
  overflow: hidden;
}

.validation-correct {
  background: linear-gradient(135deg, rgba(78, 205, 196, 0.2) 0%, rgba(78, 205, 196, 0.1) 100%);
  border: 2px solid #4ecdc4;
}

.validation-partial {
  background: linear-gradient(135deg, rgba(255, 215, 0, 0.2) 0%, rgba(255, 215, 0, 0.1) 100%);
  border: 2px solid #ffd700;
}

.validation-incorrect {
  background: linear-gradient(135deg, rgba(255, 107, 107, 0.2) 0%, rgba(255, 107, 107, 0.1) 100%);
  border: 2px solid #ff6b6b;
}

.result-header {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  margin-bottom: 1rem;
}

.result-icon {
  font-size: 1.5rem;
}

.result-header h3 {
  margin: 0;
  flex-grow: 1;
  font-size: 1.1rem;
}

.result-feedback {
  line-height: 1.6;
  margin-bottom: 1rem;
}

.result-section {
  margin-top: 1rem;
}

.result-section h4 {
  font-size: 0.9rem;
  margin-bottom: 0.5rem;
  color: #d4af37;
}

.result-section ul {
  margin: 0;
  padding-left: 1.5rem;
  font-size: 0.9rem;
}

.result-section li {
  margin-bottom: 0.25rem;
}

/* Inference Input */
.inference-input-section {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.inference-input-section label {
  font-weight: 600;
  color: #b8a0d6;
  font-size: 0.9rem;
}

.inference-textarea {
  width: 100%;
  padding: 1rem;
  background: rgba(255, 255, 255, 0.05);
  border: 2px solid rgba(212, 175, 55, 0.3);
  border-radius: 8px;
  color: #f0e6ff;
  font-size: 0.95rem;
  line-height: 1.6;
  resize: vertical;
  font-family: inherit;
  transition: border-color 0.2s;
}

.inference-textarea:focus {
  outline: none;
  border-color: #d4af37;
}

.inference-textarea::placeholder {
  color: rgba(184, 160, 214, 0.5);
}

.textarea-footer {
  display: flex;
  justify-content: flex-end;
}

.char-counter {
  font-size: 0.75rem;
  color: #b8a0d6;
}

/* Confidence Selector */
.confidence-selector {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.confidence-stars {
  display: flex;
  gap: 0.5rem;
}

.star-btn {
  background: none;
  border: none;
  font-size: 1.5rem;
  cursor: pointer;
  opacity: 0.3;
  transition: all 0.2s;
  padding: 0;
}

.star-btn.active {
  opacity: 1;
  transform: scale(1.1);
}

.star-btn:hover {
  transform: scale(1.2);
}

/* Action Buttons */
.action-buttons {
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
}

.btn-ai-hint,
.btn-validate,
.btn-complete-case {
  padding: 0.875rem 1.5rem;
  border: none;
  border-radius: 8px;
  font-size: 0.95rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s;
  text-align: center;
}

.btn-ai-hint {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.btn-ai-hint:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
}

.btn-ai-hint:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.btn-validate {
  background: linear-gradient(135deg, #4ecdc4 0%, #44a08d 100%);
  color: white;
}

.btn-validate:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(78, 205, 196, 0.4);
}

.btn-validate:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.btn-complete-case {
  background: linear-gradient(135deg, #d4af37 0%, #f7d794 100%);
  color: #1a0033;
  margin-top: 1rem;
}

.btn-complete-case:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(212, 175, 55, 0.4);
}

.hints-used-info {
  font-size: 0.85rem;
  color: #b8a0d6;
  text-align: center;
  margin: 0;
}

/* Loading & Error States */
.detective-loading,
.detective-error {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  min-height: 100vh;
  gap: 1rem;
}

.maya-spinner {
  width: 60px;
  height: 60px;
  border: 4px solid rgba(212, 175, 55, 0.2);
  border-top-color: #d4af37;
  border-radius: 50%;
  animation: spin 1s linear infinite;
}

/* Animations */
@keyframes pulse {
  0%, 100% {
    transform: scale(1);
  }
  50% {
    transform: scale(1.1);
  }
}

@keyframes spin {
  to {
    transform: rotate(360deg);
  }
}

/* Responsive */
@media (max-width: 1200px) {
  .detective-main {
    grid-template-columns: 1fr;
  }

  .inference-panel {
    position: sticky;
    bottom: 0;
    max-height: 500px;
    overflow-y: auto;
  }
}

@media (max-width: 768px) {
  .detective-header {
    flex-direction: column;
    gap: 1rem;
    align-items: flex-start;
  }

  .header-stats {
    width: 100%;
    justify-content: space-between;
  }

  .detective-main {
    padding: 1rem;
    gap: 1rem;
  }

  .text-panel,
  .inference-panel {
    padding: 1rem;
  }

  .highlight-buttons {
    flex-direction: column;
  }
}
```

### Wireframe ASCII

```
┌────────────────────────────────────────────────────────────────────────────┐
│  🔍 DETECTIVE TEXTUAL - Caso: Marie Curie y el Radio            ⏱ 12:45  │
│                                                                             │
│  Pistas: 2/5   💰 485 ML                                                   │
├────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│ ┌────────────────────────────────────┬──────────────────────────────────┐ │
│ │  📖 Texto a Investigar             │  📝 Tu Análisis                 │ │
│ │  [🔎Pista][⚠️Contradicción][💡Inf] │                                  │ │
│ ├────────────────────────────────────┤  ┌────────────────────────────┐ │ │
│ │                                    │  │ 🤖 Pista de IA             │ │ │
│ │  En 1898, Marie Curie presentó su │  │ Observa las palabras que   │ │ │
│ │  tesis doctoral. Aunque no lo      │  │ usa sobre sus síntomas.    │ │ │
│ │  mencionó explícitamente, su       │  │ ¿Qué podría causar eso?    │ │ │
│ │  trabajo implicaba [HIGHLIGHT:     │  │                        [✕] │ │ │
│ │  graves riesgos para su salud] 🔎. │  └────────────────────────────┘ │ │
│ │                                    │                                  │ │
│ │  Los síntomas que describió en     │  ┌────────────────────────────┐ │ │
│ │  sus diarios personales [HIGHLIGHT:│  │ ✅ ¡Correcto!              │ │ │
│ │  coinciden con envenenamiento por  │  │ Tu inferencia está bien    │ │ │
│ │  radiación] 💡. A pesar de esto,   │  │ fundamentada. Marie Curie  │ │ │
│ │  continuó sus experimentos sin     │  │ probablemente conocía los  │ │ │
│ │  protección durante más de 20 años.│  │ riesgos pero priorizó la   │ │ │
│ │                                    │  │ investigación científica.  │ │ │
│ │  Marie recibió dos premios Nobel,  │  │                            │ │ │
│ │  pero [HIGHLIGHT: murió a los 66   │  │ ✅ Elementos correctos:    │ │ │
│ │  años de anemia aplásica] ⚠️, una  │  │ • Conexión síntomas-radio  │ │ │
│ │  condición directamente causada    │  │ • Decisión consciente      │ │ │
│ │  por su exposición prolongada.     │  │                            │ │ │
│ │                                    │  │ 💡 Sugerencias:            │ │ │
│ │                                    │  │ • Profundiza en su         │ │ │
│ │                                    │  │   motivación científica    │ │ │
│ │                                    │  │                        [✕] │ │ │
│ │                                    │  └────────────────────────────┘ │ │
│ │                                    │                                  │ │
│ │                                    │  Escribe tu inferencia:          │ │
│ │                                    │  ┌────────────────────────────┐ │ │
│ │                                    │  │ Marie Curie probablemente  │ │ │
│ │                                    │  │ sabía que el radio era     │ │ │
│ │                                    │  │ peligroso pero decidió     │ │ │
│ │                                    │  │ continuar porque su pasión │ │ │
│ │                                    │  │ por la ciencia era más     │ │ │
│ │ 💡 Selecciona texto para marcarlo  │  │ importante que su seguridad│ │ │
│ │ y buscar información implícita     │  │ personal. Los diarios      │ │ │
│ │                                    │  │ muestran que conocía los   │ │ │
│ │                                    │  │ síntomas.                  │ │ │
│ │                                    │  └────────────────────────────┘ │ │
│ │                                    │                      187/500    │ │
│ │                                    │                                  │ │
│ │                                    │  Nivel de confianza:             │ │
│ │                                    │  ⭐⭐⭐⭐☆                        │ │
│ │                                    │                                  │ │
│ │                                    │  [🤖 Pedir Pista de IA (-5 ML)] │ │
│ │                                    │  [✅ Validar Inferencia]        │ │
│ │                                    │                                  │ │
│ │                                    │  Pistas de IA usadas: 1/3        │ │
│ │                                    │                                  │ │
│ │                                    │  [🏁 Completar Caso]            │ │
│ └────────────────────────────────────┴──────────────────────────────────┘ │
│                                                                             │
│  🏆 Logros: Detective Novato (3/5) ⭐                                      │
└────────────────────────────────────────────────────────────────────────────┘
```

---

## Dependencias

### Técnicas
- **US-001-02**: Base de datos `gamilit_platform` (PostgreSQL 16+)
- **US-002-01**: Sistema de autenticación JWT
- **US-002-02**: Middleware de autorización y roles
- **US-004-02**: Sistema ML Coins para pistas de IA y recompensas
- **EP003-M01**: Sistema de puntuación base de mecánicas educativas
- **Progress Tracking Service**: Registro de actividades y métricas

### Externas
- **OpenAI GPT-4 API**: Análisis de inferencias y generación de pistas contextuales
  - Modelo: `gpt-4`
  - Presupuesto mensual: $200 USD
  - Rate limit: 30 requests/min por usuario
- **Google Cloud Natural Language API** (opcional): Análisis de sentimiento y entidades para enriquecer validaciones
- **Redis**: Cache de respuestas de IA (24 horas TTL)

### Frontend
- **React 19.2.0**: Framework de UI
- **Framer Motion**: Animaciones y transiciones
- **Axios**: Cliente HTTP para API calls
- **React Router v6**: Navegación

### Backend
- **Node.js 20+**: Runtime
- **Express 4.18+**: Framework web
- **OpenAI SDK**: Cliente oficial de OpenAI
- **express-rate-limit**: Protección contra abuso de API
- **express-validator**: Validación de requests

---

## Consideraciones de Seguridad

### Protección de API OpenAI
1. **Rate Limiting Estricto**:
   - Validaciones: 30 requests/min por usuario
   - Hints: 10 requests/min por usuario
   - Timeout de 5 segundos por request

2. **Sanitización de Inputs**:
   - Máximo 500 caracteres en inferencias
   - Escape de caracteres especiales
   - Validación de formato JSON en responses

3. **Prevención de Prompt Injection**:
   - Templates de prompt con placeholders seguros
   - Validación de contenido antes de enviar a OpenAI
   - Logging de todos los prompts enviados

4. **Gestión de API Keys**:
   - Variables de entorno (nunca en código)
   - Rotación mensual de keys
   - Monitoreo de uso y costos en dashboard

5. **Cache Inteligente**:
   - Cache de hints similares (24h)
   - Reducción de costos en ~40%
   - Invalidación ante cambios en casos

### Privacidad de Datos
- No enviar información personal a OpenAI
- Anonimizar datos de estudiantes en logs
- Cumplimiento GDPR y COPPA (menores de 13 años)

---

## Performance y Optimización

### Targets de Performance
- **Carga inicial del caso**: < 1s
- **Validación de inferencia con IA**: < 3s (p95)
- **Generación de hint**: < 2s (p95)
- **Renderizado de highlights**: < 100ms

### Estrategias de Optimización
1. **Frontend**:
   - Lazy loading de casos largos (>2000 palabras)
   - Debouncing de selección de texto (300ms)
   - Virtual scrolling para textos muy largos
   - Memoización de componentes con `React.memo`

2. **Backend**:
   - Cache Redis de respuestas IA (24h TTL)
   - Connection pooling para PostgreSQL
   - Batch processing de múltiples validaciones
   - CDN para assets estáticos

3. **OpenAI API**:
   - Reducción de `max_tokens` a lo esencial (200-250)
   - Temperature baja (0.3) para respuestas más rápidas
   - Cache agresivo de hints comunes

### Monitoreo
- Métricas de latencia en Grafana
- Alertas si p95 > 5s en validaciones
- Dashboard de costos OpenAI en tiempo real
- Tracking de cache hit rate (objetivo: >60%)

---

## Monitoreo de Costos OpenAI

### Presupuesto Mensual: $200 USD

#### Estimaciones de Uso
```typescript
// Costos aproximados GPT-4 (Marzo 2024)
const GPT4_PRICING = {
  inputTokens: 0.03 / 1000,   // $0.03 por 1K tokens
  outputTokens: 0.06 / 1000   // $0.06 por 1K tokens
};

// Estimación por operación
const AVG_VALIDATION = {
  inputTokens: 150,    // Prompt + texto
  outputTokens: 200,   // Feedback
  cost: (150 * 0.03 + 200 * 0.06) / 1000 // ~$0.0165
};

const AVG_HINT = {
  inputTokens: 100,
  outputTokens: 80,
  cost: (100 * 0.03 + 80 * 0.06) / 1000  // ~$0.0078
};

// Con $200/mes:
// ~12,000 validaciones/mes
// ~25,000 hints/mes
// Para 500 estudiantes activos = 24 validaciones + 50 hints por estudiante/mes
```

### Sistema de Alertas
```typescript
// services/openai-cost-monitor.service.ts
export class OpenAICostMonitor {
  private readonly MONTHLY_BUDGET = 200; // USD
  private readonly ALERT_THRESHOLDS = [0.5, 0.75, 0.9]; // 50%, 75%, 90%

  async trackUsage(operation: string, cost: number) {
    const currentMonth = new Date().toISOString().slice(0, 7);
    const key = `openai:costs:${currentMonth}`;

    const totalCost = await redis.incrByFloat(key, cost);
    const percentage = totalCost / this.MONTHLY_BUDGET;

    for (const threshold of this.ALERT_THRESHOLDS) {
      if (percentage >= threshold && percentage < threshold + 0.01) {
        await this.sendAlert(threshold, totalCost);
      }
    }

    if (percentage >= 1.0) {
      await this.disableAIFeatures();
    }
  }
}
```

---

## Testing

### Cobertura Mínima: 85%

#### Tests Unitarios (Jest/Vitest)
```typescript
// __tests__/services/detective-ai.service.test.ts
describe('DetectiveAIService', () => {
  it('should analyze correct inference', async () => {
    const result = await aiService.analyzeInference(
      'Marie continuó trabajando pese a los riesgos',
      'Marie conocía los peligros del radio',
      'Marie sabía que el radio era peligroso',
      'medium'
    );

    expect(result.classification).toBe('correct');
    expect(result.feedback).toContain('bien fundamentada');
  });

  it('should handle OpenAI API errors gracefully', async () => {
    // Mock API error
    jest.spyOn(openai.chat.completions, 'create').mockRejectedValue(
      new Error('API timeout')
    );

    const result = await aiService.analyzeInference(/*...*/);

    expect(result.classification).toBe('partial');
    expect(result.feedback).toBeDefined();
  });

  it('should cache AI responses', async () => {
    const text = 'Test snippet';
    const inference = 'Test inference';

    await aiService.analyzeInference(text, undefined, inference, 'easy');

    const spy = jest.spyOn(openai.chat.completions, 'create');
    await aiService.analyzeInference(text, undefined, inference, 'easy');

    expect(spy).not.toHaveBeenCalled(); // Cache hit
  });
});
```

#### Tests de Integración
```typescript
// __tests__/integration/detective-flow.test.ts
describe('Detective Textual Flow', () => {
  it('should complete full detective case flow', async () => {
    // 1. Start attempt
    const attempt = await request(app)
      .post('/api/educational/detective-textual/start')
      .send({ caseId: testCaseId })
      .expect(200);

    // 2. Validate inference
    const validation = await request(app)
      .post('/api/educational/detective-textual/validate')
      .send({
        attemptId: attempt.body.data.id,
        caseId: testCaseId,
        inferenceText: 'Valid inference text here',
        confidenceLevel: 4
      })
      .expect(200);

    expect(validation.body.data.mlCoinsChange).toBeGreaterThan(0);

    // 3. Complete attempt
    const completion = await request(app)
      .post('/api/educational/detective-textual/complete')
      .send({ attemptId: attempt.body.data.id })
      .expect(200);

    expect(completion.body.data.finalScore).toBeGreaterThan(0);
  });
});
```

#### Tests E2E (Playwright)
```typescript
// e2e/detective-textual.spec.ts
test.describe('Detective Textual', () => {
  test('should allow text selection and highlighting', async ({ page }) => {
    await page.goto('/detective/case/test-case-id');

    // Select text
    const textElement = await page.locator('.text-content').first();
    await textElement.selectText();

    // Create highlight
    await page.click('button:has-text("🔎 Pista")');

    // Verify highlight appears
    await expect(page.locator('.highlight-clue')).toBeVisible();
  });

  test('should request AI hint and deduct coins', async ({ page }) => {
    const initialBalance = await page.locator('.stat-value').last().textContent();

    await page.click('button:has-text("Pedir Pista de IA")');
    await page.waitForSelector('.ai-hint-box');

    const newBalance = await page.locator('.stat-value').last().textContent();
    expect(parseInt(newBalance!) < parseInt(initialBalance!)).toBeTruthy();
  });
});
```

---

## Progreso Actual

**Estado**: ⏳ Pendiente
**Implementación**: 0%
**Testing**: 0%

### Próximos Pasos

1. **Configuración de OpenAI** (Estimado: 1 día)
   - Crear cuenta OpenAI y obtener API key
   - Configurar variables de entorno
   - Implementar sistema de monitoreo de costos
   - Probar conectividad con API

2. **Diseño de Contenido** (Estimado: 2 días)
   - Crear 5 casos detective sobre Marie Curie
   - Definir pistas implícitas en cada texto
   - Escribir inferencias esperadas
   - Validar contenido con expertos pedagógicos

3. **Desarrollo Backend** (Estimado: 4 días)
   - Implementar `detective-ai.service.ts`
   - Desarrollar `detective-textual.service.ts`
   - Crear endpoints RESTful
   - Configurar rate limiting y validaciones
   - Implementar cache Redis

4. **Desarrollo Frontend** (Estimado: 3 días)
   - Componente `DetectiveTextual.tsx`
   - Sistema de text highlighting
   - Panel de inferencias con validación
   - Integración con API
   - Estilos y animaciones

5. **Testing y Ajuste de Prompts** (Estimado: 2 días)
   - Tests unitarios (≥85% cobertura)
   - Tests de integración
   - Tests E2E con Playwright
   - Optimización de prompts GPT-4
   - Ajuste de parámetros (temperature, max_tokens)

6. **Documentación y Deployment** (Estimado: 1 día)
   - Documentación API (OpenAPI)
   - Guía de uso para docentes
   - Deploy a staging
   - Pruebas de carga
   - Release a producción

**Duración Total Estimada**: 13 días (2.6 semanas)

---

## Anexos

### Ejemplo de Caso Detective

```json
{
  "id": "case-001-marie-radium",
  "title": "Marie Curie y el Radio",
  "textContent": "En 1898, Marie Curie presentó su tesis doctoral sobre sustancias radiactivas. Aunque no lo mencionó explícitamente en sus publicaciones científicas, su trabajo implicaba graves riesgos para su salud. Los síntomas que describió en sus diarios personales - fatiga extrema, quemaduras en las manos, y anemia - coinciden perfectamente con los efectos conocidos del envenenamiento por radiación. A pesar de esto, continuó sus experimentos sin ninguna protección durante más de 20 años. Marie recibió dos premios Nobel por su trabajo, pero murió a los 66 años de anemia aplásica, una condición directamente causada por su exposición prolongada a materiales radiactivos.",
  "topic": "marie_curie",
  "difficultyLevel": "intermediate",
  "timeLimitMinutes": 15,
  "totalClues": 5,
  "clues": [
    {
      "id": "clue-001",
      "clueType": "implicit_info",
      "textSnippet": "graves riesgos para su salud",
      "startPosition": 156,
      "endPosition": 187,
      "expectedInference": "Marie Curie era consciente de los peligros de la radiación",
      "difficulty": "medium",
      "pointsValue": 15
    },
    {
      "id": "clue-002",
      "clueType": "inference_point",
      "textSnippet": "coinciden perfectamente con los efectos conocidos del envenenamiento por radiación",
      "startPosition": 298,
      "endPosition": 380,
      "expectedInference": "Los síntomas que experimentaba Marie eran causados por su exposición al radio",
      "difficulty": "easy",
      "pointsValue": 15
    },
    {
      "id": "clue-003",
      "clueType": "contradiction",
      "textSnippet": "continuó sus experimentos sin ninguna protección durante más de 20 años",
      "startPosition": 400,
      "endPosition": 470,
      "expectedInference": "A pesar de conocer los riesgos, Marie priorizó su investigación sobre su seguridad",
      "difficulty": "hard",
      "pointsValue": 25
    }
  ]
}
```

### Prompts GPT-4 Optimizados

Ver sección **Integración OpenAI GPT-4** para templates completos de prompts.

---

**Fecha de Creación**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Equipo GAMILIT
**Revisores**: Pendiente
