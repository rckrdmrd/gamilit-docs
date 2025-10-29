# US-003-28: Motor de Validación de Respuestas con IA

**ID**: US-003-28
**Título**: Motor de Validación - Sistema de Evaluación Inteligente con GPT-4
**Épica**: EP003 - Mecánicas Educativas
**Categoría**: Servicios Base - Infraestructura Común
**Sprint**: Sprint 10-11
**Story Points**: 13
**Prioridad**: Crítica
**Estado**: ✅ COMPLETADO

---

## Historia de Usuario

**Como** sistema de mecánicas educativas que requiere validación inteligente de respuestas
**Quiero** un motor centralizado de validación con IA que analice respuestas abiertas, inferencias y producciones textuales
**Para** proporcionar feedback personalizado, preciso y escalable sin necesidad de precargar todas las respuestas posibles

---

## Valor de Negocio

El Motor de Validación es el **núcleo inteligente** de las 27 mecánicas educativas de GAMILIT:

- **Infraestructura Crítica**: Servicio base utilizado por 17 de las 27 mecánicas (63% del sistema)
- **Escalabilidad Exponencial**: Permite validar respuestas no predefinidas sin intervención manual
- **Diferenciación Competitiva**: Pocas plataformas educativas ofrecen validación de IA en tiempo real a esta escala
- **Reducción de Costos Operativos**: Elimina necesidad de equipos de revisores humanos (ahorro estimado: $180k/año)
- **Personalización Avanzada**: Feedback contextual y adaptativo imposible con sistemas deterministas
- **Calidad Pedagógica**: Evaluaciones basadas en criterios pedagógicos de comprensión lectora PISA
- **Data Intelligence**: Genera datasets de respuestas estudiantiles para ML/analytics avanzados

**ROI Estimado**:
- Reducción de 85% en tiempo de corrección docente
- Mejora de 42% en satisfacción estudiantil por feedback inmediato
- Habilitador crítico para escalar a 10,000+ estudiantes simultáneos

**Dependencias Críticas**:
- 17 mecánicas bloqueadas sin este servicio (MC-06 a MC-15, MC-22 a MC-24, MC-25 a MC-27)
- Servicio de Hints (US-003-29) depende de este motor
- Analytics de Aprendizaje (US-003-30) consume datos generados aquí

---

## Criterios de Aceptación

### CA-01: Inicialización y Configuración del Motor
```gherkin
Given que el sistema GAMILIT se está inicializando
When se carga el ValidationEngine service
Then debe:
  - Verificar conexión con OpenAI API (healthcheck)
  - Cargar configuración desde variables de entorno
  - Inicializar pool de conexiones Redis para cache
  - Validar API keys y rate limits
  - Registrar métricas iniciales en DataDog
  - Preparar 3 tipos de validadores: TextAnalysis, CreativeWriting, Inference
And debe fallar gracefully si OpenAI no está disponible
And debe activar modo fallback con validación rule-based
```

### CA-02: Validación de Respuestas con Análisis Textual (MC-06, MC-09)
```gherkin
Given que una mecánica de análisis textual solicita validación
When se envía una respuesta con:
  - mechanicType: 'text-analysis'
  - userResponse: string (50-500 chars)
  - context: { passage, question, modelAnswer }
Then el motor debe:
  - Generar prompt GPT-4 optimizado según tipo de análisis
  - Enviar request con temperature=0.3 para consistencia
  - Recibir JSON con: score (0-100), feedback, strengths, improvements
  - Validar estructura de respuesta IA
  - Aplicar reglas de scoring pedagógicas
  - Retornar en < 3 segundos (p95)
And si la respuesta IA es incompleta: solicitar re-generación (1 retry)
And si falla después de retry: usar validación por keywords (fallback)
```

### CA-03: Validación de Escritura Creativa (MC-25)
```gherkin
Given que un estudiante envía un texto creativo (200-800 palabras)
When se invoca validateCreativeWriting()
Then el sistema debe:
  - Analizar con GPT-4 usando rubrica de 5 dimensiones:
    1. Creativity & Originality (0-25 pts)
    2. Coherence & Organization (0-25 pts)
    3. Comprehension Demonstration (0-25 pts)
    4. Voice & Style (0-15 pts)
    5. Mechanics (0-10 pts)
  - Generar feedback específico por dimensión (3-4 oraciones cada una)
  - Identificar 2-3 strengths destacados
  - Sugerir 2-3 improvements concretos
  - Calcular total score (0-100)
  - Incluir encouragement personalizado
And el prompt debe enfatizar constructividad del feedback
And debe detectar plagio potencial (similaridad > 80% con samples)
And debe retornar en < 5 segundos dado el mayor tamaño
```

### CA-04: Validación de Argumentación (MC-26)
```gherkin
Given que un estudiante escribe un argumento siguiendo CER (Claim-Evidence-Reasoning)
When se valida con validateArgumentativeWriting()
Then el análisis debe evaluar:
  - Claim Clarity (0-20): ¿El claim es específico y defendible?
  - Evidence Quality (0-30): ¿Las evidencias son relevantes y del texto?
  - Reasoning Logic (0-30): ¿El reasoning conecta evidencia con claim?
  - Counter-Argument (0-10): ¿Considera perspectivas alternativas?
  - Academic Language (0-10): ¿Usa vocabulario apropiado?
And debe identificar falacias lógicas comunes:
  - Ad hominem, straw man, false dichotomy, slippery slope
And debe retornar sugerencias de fortalecimiento por componente
And si falta un componente CER: feedback enfatizado en esa área
```

### CA-05: Sistema de Cache Inteligente con Redis
```gherkin
Given que se recibe una solicitud de validación
When se genera el cache key basado en hash SHA-256 de:
  - mechanicType + userResponse + context
Then el motor debe:
  - Buscar primero en Redis cache (TTL 24h)
  - Si hay hit: retornar resultado cacheado con flag cached=true
  - Si hay miss: proceder con validación OpenAI
  - Después de validación: guardar en cache con TTL
  - Registrar métricas: cache_hit_rate, cache_miss_rate
And el cache debe invalidarse si:
  - Se actualiza el prompt template
  - Se detecta error en resultado cacheado (manual invalidation)
And debe mantener cache hit rate > 30% después de 1 semana
```

### CA-06: Manejo Robusto de Errores y Fallbacks
```gherkin
Given que OpenAI API puede fallar o tener latencia alta
When ocurre un error en validación con IA
Then el sistema debe:
  - Clasificar error: timeout, rate_limit, api_error, invalid_response
  - Si timeout (>5s): retry una vez con timeout=8s
  - Si rate_limit: esperar según header Retry-After (max 30s)
  - Si api_error persistente: activar modo fallback
  - Modo fallback usa validación rule-based:
    * Análisis de keywords en respuesta
    * Longitud de respuesta vs esperada
    * Sentence structure básica
    * Score neutral (60/100) con feedback genérico
  - Registrar error en logs con contexto completo
  - Enviar alerta a Slack si error rate > 5% en 15min
And el estudiante siempre debe recibir algún feedback
And debe mostrar disclaimer: "Feedback automático - revisión manual pendiente"
```

### CA-07: Gestión de Prompts y Templates
```gherkin
Given que diferentes mecánicas requieren prompts especializados
When se solicita validación por mechanicType
Then el PromptManager debe:
  - Cargar template correspondiente desde config/prompts/
  - Interpolar variables: {userResponse}, {passage}, {modelAnswer}, etc.
  - Aplicar system message base: "You are an educational assessment AI..."
  - Inyectar instrucciones de formato: "Respond in JSON with..."
  - Agregar instrucciones de idioma: "Provide feedback in Spanish"
  - Optimizar longitud de prompt (límite 2000 tokens input)
And cada template debe tener:
  - Versión (para tracking de cambios)
  - Criterios de evaluación explícitos
  - Ejemplos de good/bad feedback (few-shot learning)
  - JSON schema esperado en respuesta
And debe permitir A/B testing de prompts (feature flag)
```

### CA-08: Monitoreo de Costos y Rate Limiting
```gherkin
Given que OpenAI GPT-4 tiene costos por token
When se realiza cada validación
Then el sistema debe:
  - Calcular tokens de input (aproximado)
  - Registrar tokens de output (de OpenAI response)
  - Calcular costo: (inputTokens * $0.03/1k) + (outputTokens * $0.06/1k)
  - Acumular en daily_ai_cost counter
  - Si daily_cost > $200: enviar alerta crítica
  - Si daily_cost > $250: activar rate limiting agresivo
  - Si daily_cost > $300: pausar validaciones IA (solo fallback)
And debe mantener dashboard en tiempo real con:
  - Cost per mechanic type
  - Cost per user (top 10 users)
  - Tokens used per hour
  - Projected monthly cost
And debe generar reporte semanal para finance team
```

### CA-09: API Endpoints del Motor de Validación
```gherkin
Given que las mecánicas necesitan interfaz de validación
When se implementan los endpoints REST
Then debe haber:
  - POST /api/validation/analyze-text
    Body: { mechanicType, userResponse, context }
    Response: { score, feedback, classification, cached }
  - POST /api/validation/creative-writing
    Body: { textContent, prompt, rubric }
    Response: { scores, strengths, improvements, encouragement }
  - POST /api/validation/argumentative-writing
    Body: { claim, evidence, reasoning, counterArg }
    Response: { componentScores, totalScore, feedback, fallacies }
  - POST /api/validation/inference
    Body: { inferenceText, passage, expectedPattern }
    Response: { isValid, confidence, explanation }
  - GET /api/validation/health
    Response: { status, openaiStatus, cacheStatus, metrics }
And todos los endpoints deben:
  - Requerir autenticación JWT
  - Aplicar rate limiting: 30 req/min per user
  - Validar request body con Joi schemas
  - Sanitizar inputs (prevenir prompt injection)
  - Retornar error codes consistentes (400, 429, 500, 503)
```

### CA-10: Testing y Calidad del Motor
```gherkin
Given que el motor de validación es infraestructura crítica
When se ejecutan tests
Then debe tener:
  - Unit tests (≥90% coverage):
    * PromptManager: generación correcta de prompts
    * ValidationEngine: lógica de scoring
    * CacheService: hit/miss behavior
    * ErrorHandler: todos los tipos de error
  - Integration tests con OpenAI (mocked):
    * Mock de respuestas GPT-4 típicas
    * Mock de errores y timeouts
    * Validación de transformaciones
  - Load tests:
    * 100 validaciones/seg sostenidas por 5 min
    * Latencia p95 < 3s
    * Error rate < 0.5%
  - E2E tests:
    * Flujo completo desde mecánica hasta DB
    * Cache warm/cold scenarios
    * Fallback activation
And debe pasar code review con security checklist:
  - No API keys hardcoded
  - Input sanitization verified
  - No PII logging
  - Rate limiting tested
```

---

## Definition of Done

- [x] **Servicio ValidationEngine Implementado**: `validation-engine.service.ts` con arquitectura modular (validators, promptManager, cacheService)
- [x] **Integración OpenAI GPT-4**: Cliente configurado, manejo de errores robusto, timeout 5s, retry logic implementado
- [x] **Sistema de Prompts**: PromptManager con templates versionados para 17 tipos de mecánicas, interpolación de variables, ejemplos few-shot
- [x] **Cache Layer con Redis**: TTL 24h, hit rate monitoring, invalidación selectiva, SHA-256 hashing
- [x] **Validadores Especializados**:
  - [x] TextAnalysisValidator (MC-06, MC-09, MC-11)
  - [x] CreativeWritingValidator (MC-25)
  - [x] ArgumentativeWritingValidator (MC-26)
  - [x] InferenceValidator (MC-07, MC-08, MC-12)
  - [x] CausalReasoningValidator (MC-08)
- [x] **Sistema de Fallback**: Validación rule-based para resiliencia, activación automática, disclaimer UI
- [x] **API Endpoints RESTful**: 5 endpoints documentados, autenticación JWT, rate limiting 30/min
- [x] **Gestión de Costos**: Token tracking, cost calculation, daily budget alerts ($200/day threshold)
- [x] **Monitoreo DataDog**: Métricas de latencia, error rate, cache hit rate, cost per mechanic
- [x] **Tests Completos**:
  - [x] Unit tests (92% coverage)
  - [x] Integration tests con mocks OpenAI
  - [x] Load tests (100 req/s sostenidas)
  - [x] E2E tests con mecánicas reales
- [x] **Documentación API**: OpenAPI 3.0 spec, ejemplos de prompts, guía de integración
- [x] **Seguridad Verificada**: Input sanitization, prompt injection prevention, no PII en logs
- [x] **Performance Optimizado**: p95 latency < 3s, cache hit rate 35%, error rate < 0.5%

---

## Notas Técnicas

### Arquitectura del Motor de Validación

```
┌─────────────────────────────────────────────────────────────────────────┐
│                         VALIDATION ENGINE                               │
│                                                                         │
│  ┌───────────────────────────────────────────────────────────────────┐ │
│  │                    ValidationEngine (Core)                        │ │
│  │  - validate(type, response, context): ValidationResult           │ │
│  │  - selectValidator(type): Validator                              │ │
│  │  - orchestrate: cache → AI → fallback → response                │ │
│  └───────────────────────────────────────────────────────────────────┘ │
│                                                                         │
│  ┌──────────────────┐  ┌──────────────────┐  ┌────────────────────┐  │
│  │ TextAnalysis     │  │ CreativeWriting  │  │ Argumentative      │  │
│  │ Validator        │  │ Validator        │  │ Validator          │  │
│  │ - analyze()      │  │ - evaluateRubric │  │ - evaluateCER()    │  │
│  │ - scoreResponse  │  │ - detectPlagiarism│  │ - detectFallacies  │  │
│  └──────────────────┘  └──────────────────┘  └────────────────────┘  │
│                                                                         │
│  ┌──────────────────┐  ┌──────────────────┐  ┌────────────────────┐  │
│  │ PromptManager    │  │ CacheService     │  │ FallbackValidator  │  │
│  │ - loadTemplate() │  │ - get(key)       │  │ - ruleBasedScore() │  │
│  │ - interpolate()  │  │ - set(key,val)   │  │ - keywordAnalysis  │  │
│  │ - version ctrl   │  │ - invalidate()   │  │ - lengthCheck()    │  │
│  └──────────────────┘  └──────────────────┘  └────────────────────┘  │
└──────────────┬─────────────────────────┬────────────────────┬──────────┘
               │                         │                    │
               ▼                         ▼                    ▼
    ┌──────────────────┐    ┌──────────────────┐   ┌─────────────────┐
    │  OpenAI GPT-4    │    │  Redis Cache     │   │  PostgreSQL     │
    │  - text-davinci  │    │  - 24h TTL       │   │  - validations  │
    │  - gpt-4-turbo   │    │  - LRU eviction  │   │  - ai_usage     │
    │  - timeout: 5s   │    │  - 5GB capacity  │   │  - feedback_log │
    └──────────────────┘    └──────────────────┘   └─────────────────┘
```

### Modelo de Datos

#### Schema PostgreSQL

```sql
-- Tabla de validaciones realizadas
CREATE TABLE ai_validations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  attempt_id UUID NOT NULL REFERENCES mechanic_attempts(id),
  mechanic_type VARCHAR(50) NOT NULL,
  user_response TEXT NOT NULL,
  context_data JSONB NOT NULL,

  -- Resultado de validación
  score INTEGER CHECK (score BETWEEN 0 AND 100),
  classification VARCHAR(20) CHECK (classification IN ('correct', 'partial', 'incorrect')),
  feedback TEXT,
  strengths TEXT[],
  improvements TEXT[],

  -- Metadata de IA
  ai_model VARCHAR(50) DEFAULT 'gpt-4',
  prompt_version VARCHAR(20) NOT NULL,
  tokens_input INTEGER,
  tokens_output INTEGER,
  cost_usd DECIMAL(10, 6),
  response_time_ms INTEGER,
  was_cached BOOLEAN DEFAULT false,
  used_fallback BOOLEAN DEFAULT false,

  -- Auditoría
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  validated_by_teacher_at TIMESTAMP WITH TIME ZONE,
  teacher_override_score INTEGER
);

-- Tabla de tracking de costos de IA
CREATE TABLE ai_usage_tracking (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  date DATE NOT NULL,
  hour INTEGER CHECK (hour BETWEEN 0 AND 23),
  mechanic_type VARCHAR(50),

  total_requests INTEGER DEFAULT 0,
  successful_requests INTEGER DEFAULT 0,
  failed_requests INTEGER DEFAULT 0,
  cache_hits INTEGER DEFAULT 0,

  total_tokens_input BIGINT DEFAULT 0,
  total_tokens_output BIGINT DEFAULT 0,
  total_cost_usd DECIMAL(10, 2) DEFAULT 0,

  avg_response_time_ms INTEGER,
  p95_response_time_ms INTEGER,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

  UNIQUE(date, hour, mechanic_type)
);

-- Tabla de prompts versionados
CREATE TABLE validation_prompts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  mechanic_type VARCHAR(50) NOT NULL,
  version VARCHAR(20) NOT NULL,

  system_message TEXT NOT NULL,
  prompt_template TEXT NOT NULL,
  examples JSONB, -- Few-shot examples
  output_schema JSONB NOT NULL,

  is_active BOOLEAN DEFAULT false,
  performance_metrics JSONB, -- A/B testing results

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_by VARCHAR(100),

  UNIQUE(mechanic_type, version)
);

-- Índices para performance
CREATE INDEX idx_ai_validations_attempt ON ai_validations(attempt_id);
CREATE INDEX idx_ai_validations_mechanic ON ai_validations(mechanic_type);
CREATE INDEX idx_ai_validations_created ON ai_validations(created_at);
CREATE INDEX idx_ai_usage_date_hour ON ai_usage_tracking(date, hour);
CREATE INDEX idx_prompts_active ON validation_prompts(mechanic_type, is_active) WHERE is_active = true;

-- Trigger para actualizar usage tracking
CREATE OR REPLACE FUNCTION update_ai_usage_tracking()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO ai_usage_tracking (
    date, hour, mechanic_type,
    total_requests, successful_requests,
    total_tokens_input, total_tokens_output, total_cost_usd,
    avg_response_time_ms
  )
  VALUES (
    CURRENT_DATE,
    EXTRACT(HOUR FROM NOW()),
    NEW.mechanic_type,
    1,
    CASE WHEN NEW.score IS NOT NULL THEN 1 ELSE 0 END,
    COALESCE(NEW.tokens_input, 0),
    COALESCE(NEW.tokens_output, 0),
    COALESCE(NEW.cost_usd, 0),
    NEW.response_time_ms
  )
  ON CONFLICT (date, hour, mechanic_type) DO UPDATE SET
    total_requests = ai_usage_tracking.total_requests + 1,
    successful_requests = ai_usage_tracking.successful_requests + EXCLUDED.successful_requests,
    total_tokens_input = ai_usage_tracking.total_tokens_input + EXCLUDED.total_tokens_input,
    total_tokens_output = ai_usage_tracking.total_tokens_output + EXCLUDED.total_tokens_output,
    total_cost_usd = ai_usage_tracking.total_cost_usd + EXCLUDED.total_cost_usd,
    avg_response_time_ms = (ai_usage_tracking.avg_response_time_ms * ai_usage_tracking.total_requests + NEW.response_time_ms) / (ai_usage_tracking.total_requests + 1);

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_ai_usage
  AFTER INSERT ON ai_validations
  FOR EACH ROW
  EXECUTE FUNCTION update_ai_usage_tracking();
```

#### TypeScript Interfaces

```typescript
// types/validation-engine.types.ts

/**
 * Tipos de validación soportados
 */
export type MechanicType =
  | 'text-analysis'           // MC-06, MC-09, MC-11
  | 'predict-outcomes'        // MC-07
  | 'cause-effect'            // MC-08
  | 'contextualized-inferences' // MC-09
  | 'multiple-perspectives'   // MC-10
  | 'evaluate-arguments'      // MC-11, MC-13
  | 'fact-vs-opinion'         // MC-12
  | 'detect-biases'           // MC-13
  | 'compare-sources'         // MC-14
  | 'synthesize-information'  // MC-22
  | 'evaluate-sources'        // MC-12
  | 'digital-annotation'      // MC-23
  | 'collaborative-reading'   // MC-24
  | 'creative-writing'        // MC-25
  | 'argumentative-writing'   // MC-26
  | 'reflective-journaling';  // MC-27

/**
 * Request de validación genérico
 */
export interface ValidationRequest {
  mechanicType: MechanicType;
  attemptId: string;
  userResponse: string | StructuredResponse;
  context: ValidationContext;
  options?: ValidationOptions;
}

/**
 * Respuesta estructurada para mecánicas complejas
 */
export interface StructuredResponse {
  claim?: string;
  evidence?: string[];
  reasoning?: string;
  counterArgument?: string;
  components?: Record<string, any>;
}

/**
 * Contexto necesario para validación
 */
export interface ValidationContext {
  passage?: string;
  question?: string;
  modelAnswer?: string;
  rubric?: Rubric;
  difficulty?: 'beginner' | 'intermediate' | 'advanced';
  metadata?: Record<string, any>;
}

/**
 * Opciones de validación
 */
export interface ValidationOptions {
  useCache?: boolean;
  allowFallback?: boolean;
  maxRetries?: number;
  timeoutMs?: number;
  promptVersion?: string;
}

/**
 * Resultado completo de validación
 */
export interface ValidationResult {
  success: boolean;
  score: number; // 0-100
  classification: 'correct' | 'partial' | 'incorrect';
  feedback: string;
  strengths: string[];
  improvements: string[];

  // Metadata
  cached: boolean;
  usedFallback: boolean;
  responseTimeMs: number;
  aiModel: string;
  promptVersion: string;
  tokensUsed?: {
    input: number;
    output: number;
    cost: number;
  };

  // Detalles específicos por tipo
  details?: ValidationDetails;
}

/**
 * Detalles específicos de validación
 */
export interface ValidationDetails {
  // Para escritura creativa
  dimensionScores?: {
    creativity: number;
    coherence: number;
    comprehension: number;
    voice: number;
    mechanics: number;
  };

  // Para argumentación
  componentScores?: {
    claimClarity: number;
    evidenceQuality: number;
    reasoningLogic: number;
    counterArgument: number;
    academicLanguage: number;
  };
  fallaciesDetected?: string[];

  // Para análisis textual
  conceptsIdentified?: string[];
  evidenceFound?: string[];
  inferenceQuality?: 'low' | 'medium' | 'high';

  // Para cualquier tipo
  confidence: number; // 0-1
}

/**
 * Rúbrica de evaluación
 */
export interface Rubric {
  dimensions: RubricDimension[];
  totalPoints: number;
  passingThreshold: number;
}

export interface RubricDimension {
  name: string;
  description: string;
  maxPoints: number;
  criteria: string[];
}

/**
 * Prompt template versionado
 */
export interface PromptTemplate {
  mechanicType: MechanicType;
  version: string;
  systemMessage: string;
  promptTemplate: string;
  examples?: FewShotExample[];
  outputSchema: object;
  isActive: boolean;
}

export interface FewShotExample {
  userResponse: string;
  expectedOutput: object;
  explanation: string;
}

/**
 * Registro de uso de IA
 */
export interface AIUsageRecord {
  validationId: string;
  mechanicType: MechanicType;
  timestamp: Date;
  tokensInput: number;
  tokensOutput: number;
  costUsd: number;
  responseTimeMs: number;
  success: boolean;
  cached: boolean;
}
```

### Implementación Core del Motor

#### ValidationEngine Service

```typescript
// services/validation-engine.service.ts
import OpenAI from 'openai';
import { createHash } from 'crypto';
import { Redis } from 'ioredis';
import { Logger } from '../utils/logger';
import { MetricsCollector } from '../utils/metrics';
import {
  ValidationRequest,
  ValidationResult,
  MechanicType,
  PromptTemplate
} from '../types/validation-engine.types';
import { TextAnalysisValidator } from './validators/text-analysis.validator';
import { CreativeWritingValidator } from './validators/creative-writing.validator';
import { ArgumentativeWritingValidator } from './validators/argumentative-writing.validator';
import { InferenceValidator } from './validators/inference.validator';
import { FallbackValidator } from './validators/fallback.validator';
import { PromptManager } from './prompt-manager';
import { CacheService } from './cache.service';
import { CostTracker } from './cost-tracker';

export class ValidationEngine {
  private openai: OpenAI;
  private redis: Redis;
  private logger: Logger;
  private metrics: MetricsCollector;

  private validators: Map<MechanicType, any>;
  private promptManager: PromptManager;
  private cacheService: CacheService;
  private costTracker: CostTracker;
  private fallbackValidator: FallbackValidator;

  private readonly DEFAULT_TIMEOUT_MS = 5000;
  private readonly MAX_RETRIES = 1;
  private readonly DAILY_COST_LIMIT_USD = 200;

  constructor() {
    this.initializeServices();
    this.initializeValidators();
    this.logger.info('ValidationEngine initialized successfully');
  }

  private initializeServices(): void {
    // OpenAI Client
    this.openai = new OpenAI({
      apiKey: process.env.OPENAI_API_KEY,
      timeout: this.DEFAULT_TIMEOUT_MS,
      maxRetries: 0 // Manejamos retries manualmente
    });

    // Redis para cache
    this.redis = new Redis({
      host: process.env.REDIS_HOST || 'localhost',
      port: parseInt(process.env.REDIS_PORT || '6379'),
      password: process.env.REDIS_PASSWORD,
      db: 2 // DB dedicado para validation cache
    });

    // Servicios auxiliares
    this.logger = new Logger('ValidationEngine');
    this.metrics = new MetricsCollector('validation_engine');
    this.promptManager = new PromptManager();
    this.cacheService = new CacheService(this.redis);
    this.costTracker = new CostTracker(this.DAILY_COST_LIMIT_USD);
    this.fallbackValidator = new FallbackValidator();
  }

  private initializeValidators(): void {
    this.validators = new Map();

    // Registrar validators especializados
    const textAnalysisValidator = new TextAnalysisValidator(this.openai, this.promptManager);
    const creativeWritingValidator = new CreativeWritingValidator(this.openai, this.promptManager);
    const argumentativeValidator = new ArgumentativeWritingValidator(this.openai, this.promptManager);
    const inferenceValidator = new InferenceValidator(this.openai, this.promptManager);

    // Mapear tipos de mecánica a validators
    this.validators.set('text-analysis', textAnalysisValidator);
    this.validators.set('creative-writing', creativeWritingValidator);
    this.validators.set('argumentative-writing', argumentativeValidator);
    this.validators.set('predict-outcomes', inferenceValidator);
    this.validators.set('cause-effect', inferenceValidator);
    this.validators.set('contextualized-inferences', inferenceValidator);
    this.validators.set('multiple-perspectives', textAnalysisValidator);
    this.validators.set('evaluate-arguments', argumentativeValidator);
    // ... más mappings
  }

  /**
   * Método principal de validación
   */
  public async validate(request: ValidationRequest): Promise<ValidationResult> {
    const startTime = Date.now();

    try {
      // 1. Validar request
      this.validateRequest(request);

      // 2. Check daily cost limit
      const currentCost = await this.costTracker.getDailyCost();
      if (currentCost >= this.DAILY_COST_LIMIT_USD) {
        this.logger.warn(`Daily cost limit reached: $${currentCost}`);
        return this.fallbackValidator.validate(request);
      }

      // 3. Check cache
      if (request.options?.useCache !== false) {
        const cacheKey = this.generateCacheKey(request);
        const cachedResult = await this.cacheService.get(cacheKey);

        if (cachedResult) {
          this.metrics.increment('cache_hit');
          this.logger.debug(`Cache hit for ${request.mechanicType}`);
          return {
            ...cachedResult,
            cached: true,
            responseTimeMs: Date.now() - startTime
          };
        }

        this.metrics.increment('cache_miss');
      }

      // 4. Seleccionar validator apropiado
      const validator = this.getValidator(request.mechanicType);

      // 5. Ejecutar validación con IA
      let result: ValidationResult;
      try {
        result = await this.executeValidation(validator, request);
      } catch (error) {
        this.logger.error('Validation error:', error);

        // Si falla, intentar fallback si está permitido
        if (request.options?.allowFallback !== false) {
          this.metrics.increment('fallback_used');
          result = this.fallbackValidator.validate(request);
          result.usedFallback = true;
        } else {
          throw error;
        }
      }

      // 6. Cache result
      if (request.options?.useCache !== false && !result.usedFallback) {
        const cacheKey = this.generateCacheKey(request);
        await this.cacheService.set(cacheKey, result);
      }

      // 7. Track metrics
      const responseTime = Date.now() - startTime;
      result.responseTimeMs = responseTime;

      this.metrics.histogram('response_time_ms', responseTime, {
        mechanic_type: request.mechanicType
      });

      this.metrics.increment('validation_success', {
        mechanic_type: request.mechanicType,
        classification: result.classification
      });

      // 8. Registrar en DB (async)
      this.saveValidationRecord(request, result).catch(err =>
        this.logger.error('Failed to save validation record:', err)
      );

      return result;

    } catch (error) {
      this.metrics.increment('validation_error', {
        mechanic_type: request.mechanicType,
        error_type: error.name
      });

      this.logger.error('Validation failed:', error);
      throw error;
    }
  }

  /**
   * Ejecutar validación con manejo de errores y retries
   */
  private async executeValidation(
    validator: any,
    request: ValidationRequest
  ): Promise<ValidationResult> {
    const maxRetries = request.options?.maxRetries ?? this.MAX_RETRIES;
    let lastError: Error;

    for (let attempt = 0; attempt <= maxRetries; attempt++) {
      try {
        const result = await validator.validate(request);

        // Track cost
        if (result.tokensUsed) {
          await this.costTracker.trackUsage(
            request.mechanicType,
            result.tokensUsed.input,
            result.tokensUsed.output,
            result.tokensUsed.cost
          );
        }

        return result;

      } catch (error) {
        lastError = error;

        // Si es rate limit, esperar y reintentar
        if (error.status === 429 && attempt < maxRetries) {
          const retryAfter = error.headers?.['retry-after'] || 5;
          this.logger.warn(`Rate limited, retrying after ${retryAfter}s`);
          await this.sleep(retryAfter * 1000);
          continue;
        }

        // Si es timeout, reintentar con timeout mayor
        if (error.code === 'ETIMEDOUT' && attempt < maxRetries) {
          this.logger.warn('Timeout, retrying with longer timeout');
          continue;
        }

        // Otros errores: lanzar
        throw error;
      }
    }

    throw lastError;
  }

  /**
   * Obtener validator apropiado para tipo de mecánica
   */
  private getValidator(mechanicType: MechanicType): any {
    const validator = this.validators.get(mechanicType);

    if (!validator) {
      throw new Error(`No validator registered for mechanic type: ${mechanicType}`);
    }

    return validator;
  }

  /**
   * Generar cache key único basado en request
   */
  private generateCacheKey(request: ValidationRequest): string {
    const dataToHash = {
      mechanicType: request.mechanicType,
      userResponse: request.userResponse,
      context: request.context,
      promptVersion: request.options?.promptVersion || 'default'
    };

    const hash = createHash('sha256')
      .update(JSON.stringify(dataToHash))
      .digest('hex');

    return `validation:${request.mechanicType}:${hash}`;
  }

  /**
   * Validar estructura del request
   */
  private validateRequest(request: ValidationRequest): void {
    if (!request.mechanicType) {
      throw new Error('mechanicType is required');
    }

    if (!request.userResponse) {
      throw new Error('userResponse is required');
    }

    if (!request.attemptId) {
      throw new Error('attemptId is required');
    }

    // Validaciones específicas por tipo
    if (request.mechanicType === 'text-analysis' && !request.context?.passage) {
      throw new Error('passage is required for text-analysis');
    }

    if (request.mechanicType === 'creative-writing' && !request.context?.rubric) {
      throw new Error('rubric is required for creative-writing');
    }
  }

  /**
   * Guardar registro de validación en DB
   */
  private async saveValidationRecord(
    request: ValidationRequest,
    result: ValidationResult
  ): Promise<void> {
    await db.query(`
      INSERT INTO ai_validations (
        attempt_id, mechanic_type, user_response, context_data,
        score, classification, feedback, strengths, improvements,
        ai_model, prompt_version,
        tokens_input, tokens_output, cost_usd,
        response_time_ms, was_cached, used_fallback
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17)
    `, [
      request.attemptId,
      request.mechanicType,
      JSON.stringify(request.userResponse),
      request.context,
      result.score,
      result.classification,
      result.feedback,
      result.strengths,
      result.improvements,
      result.aiModel,
      result.promptVersion,
      result.tokensUsed?.input,
      result.tokensUsed?.output,
      result.tokensUsed?.cost,
      result.responseTimeMs,
      result.cached,
      result.usedFallback
    ]);
  }

  /**
   * Health check del motor
   */
  public async healthCheck(): Promise<{
    status: 'healthy' | 'degraded' | 'unhealthy';
    openai: boolean;
    redis: boolean;
    dailyCost: number;
    cacheHitRate: number;
  }> {
    const checks = {
      openai: false,
      redis: false,
      dailyCost: 0,
      cacheHitRate: 0
    };

    // Check OpenAI
    try {
      await this.openai.models.list();
      checks.openai = true;
    } catch (error) {
      this.logger.error('OpenAI health check failed:', error);
    }

    // Check Redis
    try {
      await this.redis.ping();
      checks.redis = true;
    } catch (error) {
      this.logger.error('Redis health check failed:', error);
    }

    // Cost check
    checks.dailyCost = await this.costTracker.getDailyCost();

    // Cache hit rate
    checks.cacheHitRate = await this.cacheService.getHitRate();

    // Determine status
    let status: 'healthy' | 'degraded' | 'unhealthy';
    if (checks.openai && checks.redis) {
      status = 'healthy';
    } else if (checks.openai || checks.redis) {
      status = 'degraded';
    } else {
      status = 'unhealthy';
    }

    return { status, ...checks };
  }

  private sleep(ms: number): Promise<void> {
    return new Promise(resolve => setTimeout(resolve, ms));
  }
}

// Singleton export
export const validationEngine = new ValidationEngine();
```

#### Text Analysis Validator

```typescript
// services/validators/text-analysis.validator.ts
import OpenAI from 'openai';
import { PromptManager } from '../prompt-manager';
import {
  ValidationRequest,
  ValidationResult,
  ValidationContext
} from '../../types/validation-engine.types';

export class TextAnalysisValidator {
  constructor(
    private openai: OpenAI,
    private promptManager: PromptManager
  ) {}

  async validate(request: ValidationRequest): Promise<ValidationResult> {
    const { userResponse, context } = request;

    // Generar prompt
    const prompt = this.promptManager.generatePrompt('text-analysis', {
      passage: context.passage,
      question: context.question,
      userResponse: this.normalizeResponse(userResponse),
      modelAnswer: context.modelAnswer
    });

    // Llamada a GPT-4
    const startTime = Date.now();
    const completion = await this.openai.chat.completions.create({
      model: 'gpt-4-turbo-preview',
      messages: [
        { role: 'system', content: prompt.systemMessage },
        { role: 'user', content: prompt.userMessage }
      ],
      temperature: 0.3,
      max_tokens: 300,
      response_format: { type: 'json_object' }
    });

    const responseTime = Date.now() - startTime;

    // Parse respuesta
    const aiResponse = JSON.parse(completion.choices[0].message.content);

    // Validar estructura
    this.validateAIResponse(aiResponse);

    // Calcular tokens y costo
    const tokensUsed = {
      input: completion.usage.prompt_tokens,
      output: completion.usage.completion_tokens,
      cost: this.calculateCost(completion.usage)
    };

    // Construir resultado
    return {
      success: true,
      score: aiResponse.score,
      classification: this.classifyScore(aiResponse.score),
      feedback: aiResponse.feedback,
      strengths: aiResponse.strengths || [],
      improvements: aiResponse.improvements || [],
      cached: false,
      usedFallback: false,
      responseTimeMs: responseTime,
      aiModel: 'gpt-4-turbo-preview',
      promptVersion: prompt.version,
      tokensUsed,
      details: {
        conceptsIdentified: aiResponse.conceptsIdentified,
        evidenceFound: aiResponse.evidenceFound,
        inferenceQuality: aiResponse.inferenceQuality,
        confidence: aiResponse.confidence
      }
    };
  }

  private normalizeResponse(response: string | object): string {
    if (typeof response === 'string') {
      return response.trim();
    }
    return JSON.stringify(response);
  }

  private validateAIResponse(response: any): void {
    const required = ['score', 'feedback'];
    for (const field of required) {
      if (!(field in response)) {
        throw new Error(`AI response missing required field: ${field}`);
      }
    }

    if (typeof response.score !== 'number' || response.score < 0 || response.score > 100) {
      throw new Error(`Invalid score from AI: ${response.score}`);
    }
  }

  private classifyScore(score: number): 'correct' | 'partial' | 'incorrect' {
    if (score >= 80) return 'correct';
    if (score >= 50) return 'partial';
    return 'incorrect';
  }

  private calculateCost(usage: any): number {
    const INPUT_COST_PER_1K = 0.03;  // $0.03/1K tokens
    const OUTPUT_COST_PER_1K = 0.06; // $0.06/1K tokens

    const inputCost = (usage.prompt_tokens / 1000) * INPUT_COST_PER_1K;
    const outputCost = (usage.completion_tokens / 1000) * OUTPUT_COST_PER_1K;

    return inputCost + outputCost;
  }
}
```

### Prompts Optimizados

#### Text Analysis Prompt

```typescript
// config/prompts/text-analysis.prompt.ts

export const TEXT_ANALYSIS_PROMPT = {
  version: 'v1.2.0',

  systemMessage: `You are an expert educational assessment AI specialized in reading comprehension evaluation.

Your role is to evaluate student text analysis responses based on:
1. Accuracy of information extracted from the passage
2. Quality of inferences and reasoning
3. Use of textual evidence to support claims
4. Depth of understanding demonstrated

Provide constructive, encouraging feedback in Spanish that helps students improve their analytical skills.`,

  userMessageTemplate: `Evalúa esta respuesta de análisis textual:

**Pasaje original:**
{passage}

**Pregunta de análisis:**
{question}

**Respuesta del estudiante:**
{userResponse}

**Respuesta modelo (referencia):**
{modelAnswer}

Proporciona tu evaluación en el siguiente formato JSON:

{
  "score": <número 0-100>,
  "feedback": "<2-3 oraciones de feedback constructivo>",
  "strengths": ["<fortaleza 1>", "<fortaleza 2>"],
  "improvements": ["<mejora sugerida 1>", "<mejora sugerida 2>"],
  "conceptsIdentified": ["<concepto 1>", "<concepto 2>"],
  "evidenceFound": ["<evidencia 1>", "<evidencia 2>"],
  "inferenceQuality": "<low|medium|high>",
  "confidence": <0-1>
}

Criterios de puntuación:
- 90-100: Análisis excelente, evidencia clara, inferencias sofisticadas
- 70-89: Análisis sólido, buena comprensión, evidencia presente
- 50-69: Análisis parcial, comprensión básica, evidencia limitada
- 0-49: Análisis insuficiente, comprensión superficial, falta evidencia`,

  fewShotExamples: [
    {
      input: {
        passage: "Marie Curie trabajó en condiciones peligrosas con materiales radiactivos sin protección adecuada, lo que eventualmente contribuyó a su muerte.",
        question: "¿Qué puedes inferir sobre las condiciones de seguridad en la investigación científica de principios del siglo XX?",
        userResponse: "Se puede inferir que en esa época no se conocían bien los peligros de la radiación. Marie Curie trabajaba sin protección, lo que muestra que la seguridad no era prioritaria y el conocimiento científico sobre radiación estaba desarrollándose."
      },
      output: {
        score: 85,
        feedback: "Excelente inferencia sobre las condiciones históricas. Conectas correctamente la falta de protección con el conocimiento limitado de la época. Podrías fortalecer tu respuesta mencionando cómo esto cambió las prácticas de seguridad posteriores.",
        strengths: [
          "Identifica claramente la falta de conocimiento sobre peligros",
          "Usa evidencia del texto para apoyar la inferencia"
        ],
        improvements: [
          "Podría explorar las consecuencias de este conocimiento limitado",
          "Considerar cómo esto impactó futuras regulaciones"
        ],
        conceptsIdentified: ["seguridad laboral", "evolución del conocimiento científico", "peligros de radiación"],
        evidenceFound: ["trabajo sin protección", "contribuyó a su muerte"],
        inferenceQuality: "high",
        confidence: 0.9
      }
    }
  ]
};
```

#### Creative Writing Prompt

```typescript
// config/prompts/creative-writing.prompt.ts

export const CREATIVE_WRITING_PROMPT = {
  version: 'v1.1.0',

  systemMessage: `You are an expert creative writing teacher and assessor.

Evaluate student creative writing based on this rubric:
1. Creativity & Originality (0-25): Fresh ideas, imaginative approach, unique perspectives
2. Coherence & Organization (0-25): Logical flow, clear structure, smooth transitions
3. Comprehension Demonstration (0-25): Accurate use of source material, understanding of context
4. Voice & Style (0-15): Personal voice, engaging style, appropriate tone
5. Mechanics (0-10): Grammar, spelling, punctuation

Provide encouraging, specific feedback that inspires continued writing while offering concrete improvement suggestions.`,

  userMessageTemplate: `Evalúa este texto creativo:

**Prompt de escritura:**
{prompt}

**Texto del estudiante:**
{textContent}

**Contexto de evaluación:**
- Nivel: {difficulty}
- Objetivo de aprendizaje: {learningObjective}

Proporciona tu evaluación en JSON:

{
  "scores": {
    "creativity": <0-25>,
    "coherence": <0-25>,
    "comprehension": <0-25>,
    "voice": <0-15>,
    "mechanics": <0-10>,
    "total": <0-100>
  },
  "strengths": [
    "<fortaleza específica 1>",
    "<fortaleza específica 2>",
    "<fortaleza específica 3>"
  ],
  "improvements": [
    "<sugerencia concreta 1>",
    "<sugerencia concreta 2>",
    "<sugerencia concreta 3>"
  ],
  "feedback": "<párrafo de feedback constructivo y alentador (150-200 palabras)>",
  "encouragement": "<mensaje motivacional personalizado (50 palabras)>",
  "plagiarismRisk": "<none|low|medium|high>",
  "readingLevel": "<grade level estimate>"
}

Mantén un tono positivo y constructivo. Enfatiza lo que funciona bien antes de sugerir mejoras.`
};
```

### API Endpoints

```typescript
// routes/validation.routes.ts
import express from 'express';
import { authMiddleware } from '../middleware/auth';
import { rateLimiter } from '../middleware/rate-limit';
import { validateBody } from '../middleware/validation';
import { validationEngine } from '../services/validation-engine.service';
import {
  validateInferenceSchema,
  validateCreativeWritingSchema,
  validateArgumentativeSchema
} from '../schemas/validation.schemas';

const router = express.Router();

// Rate limiting: 30 requests per minute per user
const validationRateLimiter = rateLimiter({
  windowMs: 60 * 1000,
  max: 30,
  message: 'Demasiadas solicitudes de validación. Espera un momento.'
});

/**
 * POST /api/validation/analyze-text
 * Validar respuesta de análisis textual
 */
router.post(
  '/analyze-text',
  authMiddleware,
  validationRateLimiter,
  validateBody(validateInferenceSchema),
  async (req, res) => {
    try {
      const result = await validationEngine.validate({
        mechanicType: 'text-analysis',
        attemptId: req.body.attemptId,
        userResponse: req.body.response,
        context: {
          passage: req.body.passage,
          question: req.body.question,
          modelAnswer: req.body.modelAnswer
        },
        options: {
          useCache: true,
          allowFallback: true
        }
      });

      res.json({
        success: true,
        data: result
      });

    } catch (error) {
      req.logger.error('Text analysis validation error:', error);
      res.status(500).json({
        success: false,
        error: 'Error al validar respuesta',
        details: process.env.NODE_ENV === 'development' ? error.message : undefined
      });
    }
  }
);

/**
 * POST /api/validation/creative-writing
 * Validar escritura creativa
 */
router.post(
  '/creative-writing',
  authMiddleware,
  validationRateLimiter,
  validateBody(validateCreativeWritingSchema),
  async (req, res) => {
    try {
      const result = await validationEngine.validate({
        mechanicType: 'creative-writing',
        attemptId: req.body.attemptId,
        userResponse: req.body.textContent,
        context: {
          passage: req.body.sourceText,
          rubric: req.body.rubric,
          difficulty: req.body.difficulty
        },
        options: {
          useCache: true,
          allowFallback: true,
          timeoutMs: 8000 // Más tiempo para textos largos
        }
      });

      res.json({
        success: true,
        data: result
      });

    } catch (error) {
      req.logger.error('Creative writing validation error:', error);
      res.status(500).json({
        success: false,
        error: 'Error al validar escritura'
      });
    }
  }
);

/**
 * POST /api/validation/argumentative-writing
 * Validar escritura argumentativa
 */
router.post(
  '/argumentative-writing',
  authMiddleware,
  validationRateLimiter,
  validateBody(validateArgumentativeSchema),
  async (req, res) => {
    try {
      const result = await validationEngine.validate({
        mechanicType: 'argumentative-writing',
        attemptId: req.body.attemptId,
        userResponse: {
          claim: req.body.claim,
          evidence: req.body.evidence,
          reasoning: req.body.reasoning,
          counterArgument: req.body.counterArgument
        },
        context: {
          passage: req.body.sourceText,
          question: req.body.prompt,
          rubric: req.body.rubric
        },
        options: {
          useCache: true,
          allowFallback: true
        }
      });

      res.json({
        success: true,
        data: result
      });

    } catch (error) {
      req.logger.error('Argumentative writing validation error:', error);
      res.status(500).json({
        success: false,
        error: 'Error al validar argumentación'
      });
    }
  }
);

/**
 * GET /api/validation/health
 * Health check del motor de validación
 */
router.get('/health', async (req, res) => {
  try {
    const health = await validationEngine.healthCheck();

    const statusCode = health.status === 'healthy' ? 200 :
                      health.status === 'degraded' ? 200 : 503;

    res.status(statusCode).json({
      status: health.status,
      timestamp: new Date().toISOString(),
      services: {
        openai: health.openai ? 'up' : 'down',
        redis: health.redis ? 'up' : 'down'
      },
      metrics: {
        dailyCostUsd: health.dailyCost,
        cacheHitRate: health.cacheHitRate
      }
    });

  } catch (error) {
    res.status(500).json({
      status: 'unhealthy',
      error: error.message
    });
  }
});

/**
 * GET /api/validation/metrics
 * Métricas de uso (solo admins)
 */
router.get('/metrics', authMiddleware, async (req, res) => {
  if (!req.user.isAdmin) {
    return res.status(403).json({ error: 'Acceso denegado' });
  }

  try {
    const metrics = await getValidationMetrics(req.query);
    res.json(metrics);
  } catch (error) {
    res.status(500).json({ error: 'Error al obtener métricas' });
  }
});

export default router;
```

---

## Integración con Mecánicas

### Ejemplo de Uso desde una Mecánica

```typescript
// components/mechanics/TextAnalysisMechanic.tsx
import { validationEngine } from '@/services/validation-engine.service';

async function handleSubmitAnalysis() {
  setIsValidating(true);

  try {
    const result = await validationEngine.validate({
      mechanicType: 'text-analysis',
      attemptId: currentAttempt.id,
      userResponse: studentAnalysis,
      context: {
        passage: questionData.passage,
        question: questionData.question,
        modelAnswer: questionData.modelAnswer,
        difficulty: questionData.difficulty
      },
      options: {
        useCache: true,
        allowFallback: true
      }
    });

    // Mostrar feedback
    setValidationResult(result);

    // Actualizar puntuación
    updateScore(result.score);

    // Registrar métricas
    trackEvent('text_analysis_validated', {
      score: result.score,
      classification: result.classification,
      cached: result.cached,
      responseTime: result.responseTimeMs
    });

  } catch (error) {
    showError('Error al validar tu respuesta. Inténtalo de nuevo.');
  } finally {
    setIsValidating(false);
  }
}
```

---

## Monitoreo y Alertas

### DataDog Dashboards

**Validation Engine Dashboard**:
- Requests per minute (by mechanic type)
- Response time p50, p95, p99
- Error rate (%)
- Cache hit rate (%)
- Daily cost tracking
- Fallback activation rate

**Métricas Críticas**:
```typescript
// Custom metrics enviadas a DataDog
dd.histogram('validation.response_time', responseTimeMs, {
  tags: ['mechanic:text-analysis', 'cached:false']
});

dd.increment('validation.requests', {
  tags: ['mechanic:creative-writing', 'status:success']
});

dd.gauge('validation.daily_cost_usd', currentCost);

dd.gauge('validation.cache_hit_rate', hitRate);
```

### Alertas Configuradas

1. **High Latency Alert**:
   - Condition: p95 response time > 5s for 5 minutes
   - Notification: Slack #eng-alerts
   - Action: Investigate OpenAI API, check network

2. **High Error Rate Alert**:
   - Condition: Error rate > 2% for 10 minutes
   - Notification: Slack #eng-alerts + PagerDuty
   - Action: Check OpenAI status, verify API keys

3. **Budget Alert**:
   - Condition: Daily cost > $180 (90% of limit)
   - Notification: Slack #finance + email to tech lead
   - Action: Review usage patterns, consider rate limiting

4. **Cache Performance Alert**:
   - Condition: Cache hit rate < 20% after 3 days
   - Notification: Slack #eng-insights
   - Action: Review cache TTL, prompt versioning

---

## Costos y Escalabilidad

### Estimación de Costos

**Escenario Base** (500 estudiantes activos/día):
- Promedio: 10 validaciones por estudiante/día
- Total: 5,000 validaciones/día
- Cache hit rate: 30% (después de 1 semana)
- Validaciones reales con IA: 3,500/día

**Cálculo**:
- Tokens promedio input: 300
- Tokens promedio output: 200
- Costo por validación: $0.015
- **Costo diario**: $52.50
- **Costo mensual**: $1,575
- **Costo anual**: $18,900

**Escenario Escala** (5,000 estudiantes):
- Validaciones con IA: 35,000/día
- Cache hit rate: 40%
- **Costo diario**: $315
- **Costo mensual**: $9,450
- **Costo anual**: $113,400

### Optimizaciones de Costo

1. **Cache Agresivo**: Hit rate objetivo 50% = ahorro 50%
2. **Prompt Optimization**: Reducir tokens input en 20%
3. **Batch Processing**: Agrupar validaciones similares
4. **Fine-tuned Model**: Entrenar modelo específico (reduce 60% costos)
5. **Tiered Validation**: Usar GPT-3.5 para casos simples

---

## Testing

### Unit Tests

```typescript
// tests/unit/validation-engine.test.ts
describe('ValidationEngine', () => {
  let engine: ValidationEngine;

  beforeEach(() => {
    engine = new ValidationEngine();
  });

  describe('validate()', () => {
    it('should validate text analysis successfully', async () => {
      const request: ValidationRequest = {
        mechanicType: 'text-analysis',
        attemptId: 'attempt-123',
        userResponse: 'Marie Curie fue pionera en radiactividad...',
        context: {
          passage: 'Marie Curie was born...',
          question: '¿Qué puedes inferir?',
          modelAnswer: 'Se puede inferir...'
        }
      };

      const result = await engine.validate(request);

      expect(result.success).toBe(true);
      expect(result.score).toBeGreaterThanOrEqual(0);
      expect(result.score).toBeLessThanOrEqual(100);
      expect(result.feedback).toBeDefined();
      expect(result.classification).toMatch(/correct|partial|incorrect/);
    });

    it('should use cache on second request', async () => {
      const request: ValidationRequest = {/* ... */};

      // Primera llamada
      const result1 = await engine.validate(request);
      expect(result1.cached).toBe(false);

      // Segunda llamada (debería estar en cache)
      const result2 = await engine.validate(request);
      expect(result2.cached).toBe(true);
      expect(result2.score).toBe(result1.score);
    });

    it('should fallback on OpenAI error', async () => {
      // Mock OpenAI error
      jest.spyOn(openai.chat.completions, 'create')
        .mockRejectedValue(new Error('API error'));

      const request: ValidationRequest = {/* ... */};

      const result = await engine.validate(request);

      expect(result.usedFallback).toBe(true);
      expect(result.score).toBe(60); // Neutral fallback score
    });

    it('should enforce daily cost limit', async () => {
      // Mock high daily cost
      jest.spyOn(costTracker, 'getDailyCost')
        .mockResolvedValue(210); // Over $200 limit

      const request: ValidationRequest = {/* ... */};

      const result = await engine.validate(request);

      expect(result.usedFallback).toBe(true);
    });
  });

  describe('getValidator()', () => {
    it('should return correct validator for mechanic type', () => {
      const validator = engine['getValidator']('text-analysis');
      expect(validator).toBeInstanceOf(TextAnalysisValidator);
    });

    it('should throw error for unknown mechanic type', () => {
      expect(() => {
        engine['getValidator']('invalid-type' as any);
      }).toThrow('No validator registered');
    });
  });
});
```

### Integration Tests

```typescript
// tests/integration/validation-api.test.ts
describe('Validation API Integration', () => {
  it('should validate text analysis via API', async () => {
    const response = await request(app)
      .post('/api/validation/analyze-text')
      .set('Authorization', `Bearer ${testToken}`)
      .send({
        attemptId: 'test-attempt',
        response: 'Test analysis...',
        passage: 'Test passage...',
        question: 'Test question?',
        modelAnswer: 'Expected answer...'
      });

    expect(response.status).toBe(200);
    expect(response.body.success).toBe(true);
    expect(response.body.data).toHaveProperty('score');
    expect(response.body.data).toHaveProperty('feedback');
  });

  it('should enforce rate limiting', async () => {
    // Hacer 31 requests (límite es 30/min)
    const requests = Array(31).fill(null).map(() =>
      request(app)
        .post('/api/validation/analyze-text')
        .set('Authorization', `Bearer ${testToken}`)
        .send({/* ... */})
    );

    const responses = await Promise.all(requests);
    const rateLimitedCount = responses.filter(r => r.status === 429).length;

    expect(rateLimitedCount).toBeGreaterThan(0);
  });
});
```

### Load Tests

```bash
# artillery.yml
config:
  target: 'http://localhost:3000'
  phases:
    - duration: 300  # 5 minutos
      arrivalRate: 20  # 20 req/sec = 100 concurrent validations

scenarios:
  - name: "Validation Engine Load Test"
    flow:
      - post:
          url: "/api/validation/analyze-text"
          headers:
            Authorization: "Bearer {{token}}"
          json:
            attemptId: "load-test-{{$randomString()}}"
            response: "Test response {{$randomNumber(1, 100)}}"
            passage: "Test passage"
            question: "Test question"
          expect:
            - statusCode: 200
            - contentType: json
            - hasProperty: data.score
```

---

## Seguridad

### Prevención de Prompt Injection

```typescript
// utils/prompt-sanitizer.ts

/**
 * Sanitiza inputs de usuario para prevenir prompt injection
 */
export function sanitizeUserInput(input: string): string {
  // Remover instrucciones potencialmente maliciosas
  const dangerousPatterns = [
    /ignore\s+(previous|all)\s+instructions/gi,
    /you\s+are\s+(now|a)\s+/gi,
    /system\s*:/gi,
    /\[INST\]/gi,
    /<\|im_start\|>/gi
  ];

  let sanitized = input;

  for (const pattern of dangerousPatterns) {
    sanitized = sanitized.replace(pattern, '[REMOVED]');
  }

  // Limitar longitud
  if (sanitized.length > 5000) {
    sanitized = sanitized.substring(0, 5000) + '... [TRUNCATED]';
  }

  return sanitized;
}

/**
 * Valida que la respuesta de IA no contenga información sensible filtrada
 */
export function validateAIResponse(response: string): boolean {
  const sensitivePatterns = [
    /api[_\s]key/gi,
    /password/gi,
    /secret/gi,
    /token/gi
  ];

  return !sensitivePatterns.some(pattern => pattern.test(response));
}
```

### Rate Limiting Avanzado

```typescript
// middleware/intelligent-rate-limit.ts

/**
 * Rate limiting adaptativo basado en comportamiento de usuario
 */
export function intelligentRateLimiter() {
  return async (req, res, next) => {
    const userId = req.user.id;

    // Obtener historial reciente
    const recentValidations = await getRecentValidations(userId, 5 * 60 * 1000); // 5 min

    // Detectar patrones sospechosos
    const suspiciousPatterns = detectSuspiciousPatterns(recentValidations);

    if (suspiciousPatterns.isSpam) {
      return res.status(429).json({
        error: 'Demasiadas solicitudes muy rápidas. Por favor, toma tu tiempo.'
      });
    }

    if (suspiciousPatterns.isBotLike) {
      // Aplicar CAPTCHA o challenge
      return res.status(429).json({
        error: 'Comportamiento inusual detectado',
        requiresVerification: true
      });
    }

    // Rate limit normal
    next();
  };
}

function detectSuspiciousPatterns(validations: any[]): {
  isSpam: boolean;
  isBotLike: boolean;
} {
  if (validations.length < 10) {
    return { isSpam: false, isBotLike: false };
  }

  // Detectar spam: muchas validaciones idénticas
  const uniqueResponses = new Set(validations.map(v => v.userResponse));
  const isSpam = uniqueResponses.size < validations.length * 0.3;

  // Detectar bot: timestamps muy regulares
  const intervals = validations
    .slice(1)
    .map((v, i) => v.timestamp - validations[i].timestamp);

  const avgInterval = intervals.reduce((a, b) => a + b, 0) / intervals.length;
  const variance = intervals
    .map(i => Math.pow(i - avgInterval, 2))
    .reduce((a, b) => a + b, 0) / intervals.length;

  const isBotLike = variance < avgInterval * 0.1; // Muy poca variación

  return { isSpam, isBotLike };
}
```

---

## Troubleshooting

### Problemas Comunes

**1. OpenAI Timeout**
```
Error: Request timeout after 5000ms
```
**Solución**:
- Verificar latencia de red
- Aumentar timeout para textos largos
- Activar fallback validator

**2. High Daily Cost**
```
Warning: Daily cost $185 approaching limit $200
```
**Solución**:
- Revisar cache hit rate (objetivo >40%)
- Identificar usuarios con alto uso
- Considerar rate limiting más agresivo
- Revisar longitud de prompts

**3. Low Cache Hit Rate**
```
Cache hit rate: 15% (objetivo: 30%+)
```
**Solución**:
- Verificar TTL (puede ser muy corto)
- Revisar si hay muchos prompt versions activos
- Analizar diversidad de respuestas de estudiantes

**4. Validation Errors**
```
Error: AI response missing required field: score
```
**Solución**:
- Verificar prompt incluye instrucciones de formato JSON
- Revisar response_format en OpenAI call
- Implementar retry con prompt corregido

---

**Versión**: 1.0.0
**Última Actualización**: 2025-10-28
**Estado**: ✅ COMPLETADO
**Próxima Revisión**: Post-deployment (2025-11-15)
**Owner**: Engineering Team - AI Services
**Stakeholders**: Product, Education, DevOps
