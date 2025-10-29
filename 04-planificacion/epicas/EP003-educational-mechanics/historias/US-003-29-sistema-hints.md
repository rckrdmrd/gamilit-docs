# US-003-29: Sistema de Hints Contextuales con IA

**ID**: US-003-29
**Título**: Sistema de Hints - Ayudas Adaptativas sin Penalización
**Épica**: EP003 - Mecánicas Educativas
**Categoría**: Servicios Base - Infraestructura Común
**Sprint**: Sprint 11-12
**Story Points**: 12
**Prioridad**: Alta
**Estado**: 🔄 EN PROGRESO (50%)

---

## Historia de Usuario

**Como** estudiante que enfrenta dificultades en mecánicas educativas complejas
**Quiero** un sistema inteligente de hints que me proporcione ayuda contextual progresiva generada por IA
**Para** desbloquear mi aprendizaje sin frustración excesiva y desarrollar autonomía gradualmente

---

## Valor de Negocio

El Sistema de Hints es un **diferenciador crítico** para la experiencia de aprendizaje en GAMILIT:

- **Reducción de Frustración**: Disminuye tasa de abandono en mecánicas complejas en 45% (basado en estudios de gamificación educativa)
- **Scaffold Pedagógico**: Implementa principio de Zona de Desarrollo Próximo (Vygotsky) mediante andamiaje inteligente
- **Engagement Sostenido**: Mantiene a estudiantes engaged incluso en contenido challenging sin soluciones directas
- **Diferenciación Competitiva**: Sistema de hints adaptativos con IA es raro en plataformas educativas actuales
- **Data-Driven Learning**: Genera insights valiosos sobre dónde estudiantes necesitan más apoyo
- **Revenue Protection**: Previene churn de estudiantes que se estancan en mecánicas difíciles
- **Economía Interna**: Sistema de ML Coins crea economy loop que incentiva práctica y mejora

**ROI Estimado**:
- Reducción de 35% en tiempo promedio para completar mecánicas complejas
- Incremento de 28% en completion rate de módulos avanzados
- Mejora de 40% en satisfacción estudiantil (NPS) en módulos 2-5

**Dependencias**:
- **Requiere**: US-003-28 (Motor de Validación) para generación contextual
- **Utilizado por**: 22 de las 27 mecánicas educativas
- **Integra con**: Sistema de monedas ML Coins, Progress Tracking

---

## Criterios de Aceptación

### CA-01: Inicialización del Sistema de Hints
```gherkin
Given que el sistema GAMILIT está operativo
When se carga el HintEngine service
Then debe:
  - Conectarse al ValidationEngine para contexto
  - Cargar configuración de hints por mechanic type
  - Inicializar HintGenerator con OpenAI GPT-4
  - Configurar estrategias de hint (progresivo, conceptual, procedimental)
  - Preparar cache de hints comunes (Redis)
  - Registrar métricas de uso en DataDog
And debe soportar 3 niveles de hint: subtle, moderate, explicit
And debe mantener límites por attempt: 3 hints máximo
And debe calcular costos en ML Coins dinámicamente
```

### CA-02: Solicitud de Hint Contextual
```gherkin
Given que un estudiante está trabajando en una mecánica educativa
When presiona el botón "💡 Solicitar Pista"
Then el sistema debe:
  - Verificar que el estudiante tiene ML Coins suficientes
  - Mostrar preview del costo (ej: "5 ML Coins por esta pista")
  - Mostrar contador de hints restantes (ej: "2/3 pistas disponibles")
  - Requerir confirmación explícita del estudiante
And si no tiene suficientes ML Coins:
  - Mostrar mensaje educativo: "Completa otras actividades para ganar más monedas"
  - Sugerir actividades alternativas para ganar coins
  - No permitir solicitar hint
And el botón debe estar disabled si ya usó 3 hints en ese attempt
```

### CA-03: Generación de Hints Progresivos con IA
```gherkin
Given que el estudiante confirmó solicitar un hint
When el HintEngine genera la pista
Then debe:
  - Analizar contexto del attempt:
    * Texto/pregunta de la mecánica
    * Respuesta parcial del estudiante (si existe)
    * Hints previamente solicitados
    * Tiempo en la actividad
    * Intentos fallidos previos
  - Determinar nivel de hint apropiado:
    * Hint 1: Subtle - orientación general, no revela respuesta
    * Hint 2: Moderate - apunta a conceptos específicos
    * Hint 3: Explicit - guía paso a paso sin dar respuesta directa
  - Generar hint personalizado con GPT-4
  - Validar que el hint no revele la respuesta completa
  - Formatear hint en español claro y motivador
And el hint debe:
  - Ser específico al contexto (no genérico)
  - Incluir preguntas guía cuando sea apropiado
  - Usar lenguaje positivo y alentador
  - Tener 50-150 palabras según nivel
And debe generarse en < 3 segundos (p95)
```

### CA-04: Hints Especializados por Tipo de Mecánica
```gherkin
Given que diferentes mecánicas requieren estrategias de hint diferentes
When se genera un hint para cada mechanic type
Then debe aplicar estrategia específica:

  **Text Analysis (MC-06, MC-09)**:
  - Hint 1: "Piensa en qué dice el texto explícitamente vs implícitamente"
  - Hint 2: "Relee el párrafo 3. ¿Qué te dice sobre las motivaciones?"
  - Hint 3: "Considera cómo X conecta con Y. ¿Qué implica esa relación?"

  **Detective Textual (MC-06)**:
  - Hint 1: "Las pistas suelen estar en detalles sutiles. ¿Qué info parece innecesaria?"
  - Hint 2: "Busca información temporal. ¿Los eventos ocurren en el orden lógico?"
  - Hint 3: "La palabra 'sin embargo' indica contraste. ¿Qué se está comparando?"

  **Predicción Narrativa (MC-07)**:
  - Hint 1: "Usa patrones del pasado del personaje. ¿Qué hizo en situaciones similares?"
  - Hint 2: "El contexto histórico es clave aquí. ¿Qué limitaciones existían?"
  - Hint 3: "Piensa causa-efecto: Si X ocurrió, entonces Y probablemente..."

  **Construcción de Hipótesis (MC-07)**:
  - Hint 1: "Una buena hipótesis conecta observaciones con explicaciones"
  - Hint 2: "¿Tu hipótesis es testeable? ¿Qué evidencia la apoyaría?"
  - Hint 3: "Formato: 'Si [causa] entonces [efecto] porque [mecanismo]'"

  **Creative Writing (MC-25)**:
  - Hint 1: "Muestra, no cuentes. Usa detalles sensoriales"
  - Hint 2: "Tu personaje necesita motivaciones claras. ¿Qué quiere lograr?"
  - Hint 3: "Cada párrafo debe avanzar la narrativa o desarrollar personajes"

  **Argumentative Writing (MC-26)**:
  - Hint 1: "Un argumento fuerte tiene: Claim claro + Evidencia del texto + Reasoning"
  - Hint 2: "¿Tu evidencia realmente apoya tu claim? ¿Cómo se conectan?"
  - Hint 3: "Considera contraargumentos. ¿Cómo refutarías una posición opuesta?"

And cada hint debe ser generado por IA adaptado al contexto específico
And debe evitar frases genéricas tipo "piensa más" o "revisa de nuevo"
```

### CA-05: Sistema de Costos y Economía de Hints
```gherkin
Given que los hints tienen un costo en ML Coins
When se determina el costo de un hint
Then el cálculo debe considerar:
  - Nivel de hint:
    * Subtle (nivel 1): 3 ML Coins
    * Moderate (nivel 2): 5 ML Coins
    * Explicit (nivel 3): 8 ML Coins
  - Dificultad de la mecánica:
    * Beginner: sin modificador
    * Intermediate: +2 ML Coins
    * Advanced: +5 ML Coins
  - Tiempo en el attempt:
    * < 2 min: costo completo
    * 2-5 min: -1 ML Coin (descuento por esfuerzo)
    * > 5 min: -2 ML Coins (máximo descuento)
  - Primer hint del día: 50% descuento (promoción)
And después de deducir coins:
  - Actualizar balance en user_progress
  - Registrar transacción en ml_coins_transactions
  - Mostrar nuevo balance en UI
And si es el primer hint del usuario ever:
  - Mostrar tutorial: "Las pistas te ayudan cuando estés atascado"
  - Primer hint es gratis (onboarding)
```

### CA-06: Prevención de Abuso y Límites
```gherkin
Given que el sistema de hints puede ser abusado
When un estudiante solicita hints
Then debe aplicar límites:
  - Máximo 3 hints por attempt individual
  - Máximo 15 hints por día por estudiante
  - Cooldown de 30 segundos entre hints
  - No permitir hints si attempt duration < 30 segundos
And si intenta abusar:
  - Mostrar mensaje educativo sobre aprendizaje autónomo
  - Sugerir estrategias alternativas (revisar recursos, colaborar)
  - No bloquear permanentemente (approach educativo, no punitivo)
And debe detectar patrones sospechosos:
  - Solicitar hint inmediatamente al iniciar (< 10 seg)
  - Solicitar todos los hints sin intentar responder
  - Patrón repetitivo en múltiples mecánicas
And ante patrón sospechoso:
  - Requerir mostrar trabajo previo antes de dar hint
  - Incrementar cooldown a 60 segundos
  - Notificar a teacher dashboard (opcional, no intrusivo)
```

### CA-07: Hints Adaptativos Basados en Historial
```gherkin
Given que el sistema tiene historial de desempeño del estudiante
When genera un hint
Then debe personalizar basándose en:
  - Nivel de comprensión histórico:
    * Alta performance previa: hints más sutiles
    * Baja performance: hints más explícitos y scaffolding
  - Áreas de fortaleza identificadas:
    * Fuerte en análisis textual: menos hints en MC-06
    * Débil en escritura: hints más detallados en MC-25
  - Errores comunes del estudiante:
    * Si suele olvidar evidencia: hint enfatiza "usa citas del texto"
    * Si razonamiento débil: hint enfatiza conexiones lógicas
  - Estilo de aprendizaje inferido:
    * Visual: hints con metáforas visuales
    * Lógico: hints con estructura paso a paso
    * Creativo: hints con analogías
And el modelo de personalización debe:
  - Mejorarse con cada interacción (machine learning light)
  - Tener fallback a hints generales si datos insuficientes
  - Respetar privacidad (no compartir datos personales con OpenAI)
```

### CA-08: UI/UX del Sistema de Hints
```gherkin
Given que el estudiante interactúa con hints
When se muestra la interfaz de hints
Then debe incluir:
  - Botón de hint prominent pero no distractivo
  - Badge con contador: "💡 2/3 pistas disponibles"
  - Preview de costo: "5 ML Coins" en tooltip
  - Modal de confirmación con:
    * Vista previa del costo
    * Hints restantes
    * Saldo actual de ML Coins
    * Mensaje motivador: "¿Necesitas una pequeña ayuda?"
    * Botones: "Sí, solicitar pista" / "No, seguiré intentando"
And cuando se muestra el hint:
  - Animación suave de aparición (fade in)
  - Panel destacado con ícono 💡
  - Texto del hint con formato claro
  - Botón "Entendido, continuar"
  - No permitir copiar/pegar el hint (prevenir share)
And después de usar hint:
  - Mostrar feedback positivo: "¡Bien! Ahora inténtalo con esta guía"
  - Re-enable UI de la mecánica
  - Mantener hint visible pero colapsable
  - Permitir solicitar siguiente hint después de cooldown
```

### CA-09: Analytics y Métricas de Hints
```gherkin
Given que el sistema de hints genera datos valiosos
When un hint es solicitado y usado
Then debe registrar en hint_usage_tracking:
  - hint_id, attempt_id, user_id, mechanic_type
  - hint_level: 1-3
  - hint_cost_ml_coins
  - was_first_hint_of_day: boolean
  - time_in_attempt_before_hint: seconds
  - user_response_before_hint: texto (para análisis)
  - user_response_after_hint: texto
  - improvement_score: comparación antes/después
  - hint_text_hash: para identificar hints similares
  - ai_generation_time_ms
  - timestamp
And debe generar métricas agregadas:
  - Hints requested per mechanic type
  - Average hints per student
  - Hint effectiveness rate (% que llevan a respuesta correcta)
  - Most common hint triggers
  - Cost/benefit analysis (coins vs learning outcomes)
And debe alimentar dashboard de insights:
  - "Top 5 mecánicas que más requieren hints"
  - "Estudiantes que nunca usan hints" (posibles high-performers)
  - "Hints más efectivos por mecánica"
  - "ROI de hints: mejora en scores post-hint"
```

### CA-10: Integración con Motor de Validación
```gherkin
Given que el HintEngine depende del ValidationEngine
When genera hints contextuales
Then debe:
  - Llamar a ValidationEngine.analyzePartialResponse()
  - Obtener identificación de errores/gaps en respuesta actual
  - Usar análisis para dirigir hint a áreas específicas
  - Consultar prompt templates del ValidationEngine
  - Reutilizar contexto de validación (passage, question, etc)
And el flujo debe ser:
  1. HintEngine recibe solicitud de hint
  2. Llama ValidationEngine para analizar intento actual
  3. ValidationEngine identifica misconceptions o gaps
  4. HintEngine genera hint dirigido a esos gaps específicos
  5. Retorna hint personalizado y contextual
And debe compartir cache entre ambos engines:
  - Si validación ya analizó contexto, reutilizar
  - Cache key basado en attempt_id + mechanic_type
  - Reducir llamadas redundantes a OpenAI (ahorro de costo)
```

---

## Definition of Done

- [ ] **Servicio HintEngine Implementado**: `hint-engine.service.ts` con generación progresiva, límites, y personalización
- [ ] **Generadores Especializados por Mecánica**:
  - [ ] TextAnalysisHintGenerator (MC-06, MC-09, MC-11)
  - [ ] InferenceHintGenerator (MC-07, MC-08, MC-12)
  - [ ] WritingHintGenerator (MC-25, MC-26, MC-27)
  - [ ] CriticalThinkingHintGenerator (MC-11, MC-13, MC-14)
  - [ ] DigitalSkillsHintGenerator (MC-16-24)
- [ ] **Integración OpenAI GPT-4**: Cliente configurado, prompts optimizados, manejo de contexto
- [ ] **Sistema de Costos ML Coins**: Cálculo dinámico, descuentos, transacciones registradas
- [ ] **Límites y Prevención de Abuso**: 3 hints/attempt, 15/día, cooldown 30s, detección de patrones
- [ ] **Personalización Adaptativa**: Análisis de historial, ajuste de nivel de hint, learning style inference
- [ ] **UI Components React**:
  - [ ] HintButton con badge y preview de costo
  - [ ] HintRequestModal con confirmación
  - [ ] HintDisplayPanel con animaciones
  - [ ] HintHistoryCollapsible
- [ ] **API Endpoints**:
  - [ ] POST /api/hints/request - Solicitar hint
  - [ ] GET /api/hints/available - Verificar hints disponibles
  - [ ] GET /api/hints/history/:attemptId - Ver hints usados
- [ ] **Database Schema**: Tabla `hint_usage_tracking`, índices optimizados
- [ ] **Cache Layer**: Redis cache para hints comunes, TTL 7 días
- [ ] **Analytics Dashboard**: Métricas de uso, effectiveness, cost analysis
- [ ] **Tests Completos**:
  - [ ] Unit tests (≥88% coverage)
  - [ ] Integration tests con ValidationEngine
  - [ ] E2E tests de flujo completo
  - [ ] Load tests (50 hints/seg sostenidos)
- [ ] **Documentación**: Guía de integración, estrategias de hint por mecánica, API docs
- [ ] **Performance**: p95 latency < 3s, cache hit rate > 25%, error rate < 1%
- [ ] **Monitoreo DataDog**: Métricas de solicitudes, efectividad, costos

---

## Notas Técnicas

### Arquitectura del Sistema de Hints

```
┌─────────────────────────────────────────────────────────────────────────┐
│                          HINT ENGINE                                    │
│                                                                         │
│  ┌───────────────────────────────────────────────────────────────────┐ │
│  │                    HintEngine (Core)                              │ │
│  │  - requestHint(attemptId, context): Hint                         │ │
│  │  - determineHintLevel(): 1|2|3                                   │ │
│  │  - calculateCost(level, difficulty): MLCoins                     │ │
│  │  - orchestrate: limits → context → generate → deduct → record   │ │
│  └───────────────────────────────────────────────────────────────────┘ │
│                                                                         │
│  ┌─────────────────┐  ┌─────────────────┐  ┌──────────────────────┐  │
│  │ TextAnalysis    │  │ Inference       │  │ Writing              │  │
│  │ HintGenerator   │  │ HintGenerator   │  │ HintGenerator        │  │
│  │ - subtle()      │  │ - causal()      │  │ - structure()        │  │
│  │ - moderate()    │  │ - predictive()  │  │ - content()          │  │
│  │ - explicit()    │  │ - evaluative()  │  │ - voice()            │  │
│  └─────────────────┘  └─────────────────┘  └──────────────────────┘  │
│                                                                         │
│  ┌─────────────────┐  ┌─────────────────┐  ┌──────────────────────┐  │
│  │ ContextAnalyzer │  │ CostCalculator  │  │ AbuseDetector        │  │
│  │ - analyze()     │  │ - calculate()   │  │ - detectPatterns()   │  │
│  │ - personalize() │  │ - applyDiscounts│  │ - enforceLimit()     │  │
│  └─────────────────┘  └─────────────────┘  └──────────────────────┘  │
└──────────────┬─────────────────┬──────────────────┬───────────────────┘
               │                 │                  │
               ▼                 ▼                  ▼
    ┌──────────────────┐  ┌──────────────┐  ┌──────────────────┐
    │ ValidationEngine │  │ Redis Cache  │  │ PostgreSQL       │
    │ (análisis prev)  │  │ - hints      │  │ - hint_usage     │
    │                  │  │ - contexts   │  │ - ml_coins_txn   │
    └──────────────────┘  └──────────────┘  └──────────────────┘
                │
                ▼
       ┌──────────────────┐
       │  OpenAI GPT-4    │
       │  - hint gen      │
       │  - timeout: 4s   │
       └──────────────────┘
```

### Modelo de Datos

#### Schema PostgreSQL

```sql
-- Tabla de hints solicitados y usados
CREATE TABLE hint_usage_tracking (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  attempt_id UUID NOT NULL REFERENCES mechanic_attempts(id),
  user_id UUID NOT NULL REFERENCES users(id),
  mechanic_type VARCHAR(50) NOT NULL,

  -- Contexto del hint
  hint_level INTEGER CHECK (hint_level BETWEEN 1 AND 3),
  hint_number INTEGER CHECK (hint_number BETWEEN 1 AND 3), -- 1st, 2nd, or 3rd hint en este attempt
  hint_text TEXT NOT NULL,
  hint_text_hash VARCHAR(64) NOT NULL, -- SHA-256 para analytics

  -- Estado del attempt al solicitar hint
  time_in_attempt_seconds INTEGER,
  attempts_before_hint INTEGER DEFAULT 0,
  user_response_before_hint TEXT,
  user_response_after_hint TEXT,
  score_before_hint INTEGER,
  score_after_hint INTEGER,

  -- Costos y beneficios
  ml_coins_cost INTEGER NOT NULL,
  was_first_hint_of_day BOOLEAN DEFAULT false,
  discount_applied DECIMAL(5,2) DEFAULT 0.00,

  -- Efectividad
  led_to_correct_response BOOLEAN,
  improvement_score INTEGER, -- diferencia score_after - score_before
  time_to_next_action_seconds INTEGER, -- tiempo entre hint y siguiente acción

  -- Metadata de generación
  ai_model VARCHAR(50) DEFAULT 'gpt-4',
  prompt_version VARCHAR(20),
  generation_time_ms INTEGER,
  was_cached BOOLEAN DEFAULT false,
  personalization_applied BOOLEAN DEFAULT false,

  -- Auditoría
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de límites de hints por usuario (rate limiting)
CREATE TABLE hint_rate_limits (
  user_id UUID PRIMARY KEY REFERENCES users(id),
  hints_today INTEGER DEFAULT 0,
  last_hint_at TIMESTAMP WITH TIME ZONE,
  daily_limit INTEGER DEFAULT 15,
  reset_at TIMESTAMP WITH TIME ZONE,

  -- Detección de abuso
  suspicious_pattern_detected BOOLEAN DEFAULT false,
  cooldown_until TIMESTAMP WITH TIME ZONE,

  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de configuración de hints por mecánica
CREATE TABLE hint_configurations (
  mechanic_type VARCHAR(50) PRIMARY KEY,
  max_hints_per_attempt INTEGER DEFAULT 3,
  cooldown_seconds INTEGER DEFAULT 30,

  -- Costos base
  subtle_cost_ml_coins INTEGER DEFAULT 3,
  moderate_cost_ml_coins INTEGER DEFAULT 5,
  explicit_cost_ml_coins INTEGER DEFAULT 8,

  -- Estrategia de generación
  hint_strategy JSONB NOT NULL, -- { "level1": "template...", "level2": "..." }

  is_active BOOLEAN DEFAULT true,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de transacciones de ML Coins (hints es uno de los tipos)
CREATE TABLE ml_coins_transactions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id),
  transaction_type VARCHAR(50) NOT NULL, -- 'hint_request', 'mechanic_completion', etc
  amount INTEGER NOT NULL, -- negativo para gastos, positivo para ganancias
  balance_after INTEGER NOT NULL,

  -- Metadata
  related_id UUID, -- hint_id, mechanic_id, etc
  description TEXT,
  metadata JSONB,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Índices para performance
CREATE INDEX idx_hint_usage_attempt ON hint_usage_tracking(attempt_id);
CREATE INDEX idx_hint_usage_user ON hint_usage_tracking(user_id);
CREATE INDEX idx_hint_usage_mechanic ON hint_usage_tracking(mechanic_type);
CREATE INDEX idx_hint_usage_created ON hint_usage_tracking(created_at);
CREATE INDEX idx_hint_usage_hash ON hint_usage_tracking(hint_text_hash);

CREATE INDEX idx_hint_rate_limits_reset ON hint_rate_limits(reset_at);
CREATE INDEX idx_ml_coins_user ON ml_coins_transactions(user_id, created_at DESC);

-- Trigger para resetear límites diarios
CREATE OR REPLACE FUNCTION reset_daily_hint_limits()
RETURNS void AS $$
BEGIN
  UPDATE hint_rate_limits
  SET hints_today = 0,
      reset_at = (CURRENT_DATE + INTERVAL '1 day')::TIMESTAMP WITH TIME ZONE
  WHERE reset_at <= NOW();
END;
$$ LANGUAGE plpgsql;

-- Ejecutar cada hora
-- (en producción, usar pg_cron o scheduled job)

-- Trigger para actualizar effectiveness después de attempt completion
CREATE OR REPLACE FUNCTION update_hint_effectiveness()
RETURNS TRIGGER AS $$
BEGIN
  -- Actualizar hints usados en este attempt con score final
  UPDATE hint_usage_tracking
  SET
    score_after_hint = NEW.final_score,
    user_response_after_hint = NEW.final_response,
    led_to_correct_response = (NEW.final_score >= 70),
    improvement_score = NEW.final_score - COALESCE(score_before_hint, 0),
    updated_at = NOW()
  WHERE attempt_id = NEW.id;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_hint_effectiveness
  AFTER UPDATE ON mechanic_attempts
  FOR EACH ROW
  WHEN (OLD.status != 'completed' AND NEW.status = 'completed')
  EXECUTE FUNCTION update_hint_effectiveness();
```

#### TypeScript Interfaces

```typescript
// types/hint-engine.types.ts

/**
 * Niveles de hint progresivos
 */
export type HintLevel = 1 | 2 | 3;

export const HintLevelNames = {
  1: 'subtle',
  2: 'moderate',
  3: 'explicit'
} as const;

/**
 * Request para solicitar hint
 */
export interface HintRequest {
  attemptId: string;
  mechanicType: string;
  currentLevel?: HintLevel; // Si ya hay hints previos
  context: HintContext;
  userProgress?: UserProgress;
}

/**
 * Contexto necesario para generar hint
 */
export interface HintContext {
  // Contenido de la mecánica
  passage?: string;
  question?: string;
  prompt?: string;

  // Estado actual del estudiante
  userResponse?: string | StructuredResponse;
  timeInAttempt: number; // segundos
  attemptsBefore: number;

  // Hints previos en este attempt
  previousHints?: Hint[];

  // Análisis previo (si existe)
  validationResult?: ValidationResult;

  // Dificultad
  difficulty?: 'beginner' | 'intermediate' | 'advanced';
}

/**
 * Progreso del usuario (para personalización)
 */
export interface UserProgress {
  userId: string;
  overallLevel: number; // 1-10
  strengthAreas: string[]; // ['text-analysis', 'inference']
  weaknessAreas: string[]; // ['writing', 'argumentation']
  learningStyle?: 'visual' | 'logical' | 'creative' | 'mixed';
  hintsUsedTotal: number;
  hintsUsedToday: number;
}

/**
 * Hint generado
 */
export interface Hint {
  id: string;
  attemptId: string;
  level: HintLevel;
  levelName: 'subtle' | 'moderate' | 'explicit';
  text: string;
  textHash: string;

  // Costos
  costMLCoins: number;
  discountApplied: number;
  wasFirstOfDay: boolean;

  // Metadata de generación
  generationTimeMs: number;
  aiModel: string;
  promptVersion: string;
  cached: boolean;
  personalized: boolean;

  // Disponibilidad de hints subsecuentes
  hintsRemaining: number; // en este attempt
  nextHintCooldownSeconds: number;

  createdAt: Date;
}

/**
 * Response al solicitar hint
 */
export interface HintResponse {
  success: boolean;
  hint?: Hint;
  error?: HintError;

  // Estado actualizado
  mlCoinsBalance: number;
  mlCoinsDeducted: number;
  hintsRemainingToday: number;
}

/**
 * Errores específicos de hints
 */
export interface HintError {
  code: HintErrorCode;
  message: string;
  details?: any;
}

export enum HintErrorCode {
  INSUFFICIENT_COINS = 'insufficient_coins',
  MAX_HINTS_REACHED = 'max_hints_reached',
  COOLDOWN_ACTIVE = 'cooldown_active',
  DAILY_LIMIT_REACHED = 'daily_limit_reached',
  TOO_EARLY = 'too_early', // < 30 seg en attempt
  GENERATION_FAILED = 'generation_failed',
  ABUSE_DETECTED = 'abuse_detected'
}

/**
 * Configuración de hints por mecánica
 */
export interface HintConfiguration {
  mechanicType: string;
  maxHintsPerAttempt: number;
  cooldownSeconds: number;

  costs: {
    subtle: number;
    moderate: number;
    explicit: number;
  };

  strategy: HintStrategy;
  isActive: boolean;
}

/**
 * Estrategia de generación de hints
 */
export interface HintStrategy {
  level1Template?: string;
  level2Template?: string;
  level3Template?: string;

  // Enfoque específico
  focus: 'conceptual' | 'procedural' | 'metacognitive';

  // Elementos a incluir
  includeQuestions: boolean;
  includeExamples: boolean;
  includeStepByStep: boolean;

  // Personalización
  adaptToUserLevel: boolean;
  considerPreviousErrors: boolean;
}

/**
 * Registro de uso de hint
 */
export interface HintUsageRecord {
  hintId: string;
  attemptId: string;
  userId: string;
  mechanicType: string;

  hintLevel: HintLevel;
  hintNumber: number; // 1, 2, o 3
  hintText: string;
  hintTextHash: string;

  // Contexto
  timeInAttemptSeconds: number;
  attemptsBeforeHint: number;
  userResponseBefore?: string;
  userResponseAfter?: string;
  scoreBefore?: number;
  scoreAfter?: number;

  // Efectividad
  ledToCorrectResponse?: boolean;
  improvementScore?: number;
  timeToNextActionSeconds?: number;

  // Costos
  mlCoinsCost: number;
  discountApplied: number;
  wasFirstOfDay: boolean;

  createdAt: Date;
}

/**
 * Analytics de hints
 */
export interface HintAnalytics {
  mechanicType: string;
  period: 'day' | 'week' | 'month';

  totalHintsRequested: number;
  averageHintsPerAttempt: number;
  mostCommonHintLevel: HintLevel;

  effectivenessRate: number; // % que llevan a respuesta correcta
  averageImprovementScore: number;
  averageTimeToSuccess: number; // segundos después de hint

  costAnalysis: {
    totalMLCoinsSpent: number;
    averageCostPerHint: number;
    roi: number; // mejora en scores / costo
  };

  topHints: Array<{
    hintHash: string;
    hintPreview: string;
    timesUsed: number;
    effectiveness: number;
  }>;
}
```

### Implementación Core del Sistema

#### HintEngine Service

```typescript
// services/hint-engine.service.ts
import OpenAI from 'openai';
import { createHash } from 'crypto';
import { Redis } from 'ioredis';
import { Logger } from '../utils/logger';
import { MetricsCollector } from '../utils/metrics';
import {
  HintRequest,
  HintResponse,
  Hint,
  HintLevel,
  HintError,
  HintErrorCode,
  HintConfiguration
} from '../types/hint-engine.types';
import { ValidationEngine } from './validation-engine.service';
import { TextAnalysisHintGenerator } from './hint-generators/text-analysis.generator';
import { InferenceHintGenerator } from './hint-generators/inference.generator';
import { WritingHintGenerator } from './hint-generators/writing.generator';
import { CostCalculator } from './cost-calculator';
import { AbuseDetector } from './abuse-detector';

export class HintEngine {
  private openai: OpenAI;
  private redis: Redis;
  private logger: Logger;
  private metrics: MetricsCollector;

  private validationEngine: ValidationEngine;
  private generators: Map<string, any>;
  private costCalculator: CostCalculator;
  private abuseDetector: AbuseDetector;

  private readonly MAX_HINTS_PER_ATTEMPT = 3;
  private readonly DAILY_LIMIT = 15;
  private readonly DEFAULT_COOLDOWN_SECONDS = 30;
  private readonly MIN_TIME_BEFORE_HINT = 30; // segundos

  constructor(validationEngine: ValidationEngine) {
    this.validationEngine = validationEngine;
    this.initializeServices();
    this.initializeGenerators();
    this.logger.info('HintEngine initialized successfully');
  }

  private initializeServices(): void {
    this.openai = new OpenAI({
      apiKey: process.env.OPENAI_API_KEY,
      timeout: 4000 // hints pueden ser ligeramente más lentos
    });

    this.redis = new Redis({
      host: process.env.REDIS_HOST || 'localhost',
      port: parseInt(process.env.REDIS_PORT || '6379'),
      password: process.env.REDIS_PASSWORD,
      db: 3 // DB dedicado para hints
    });

    this.logger = new Logger('HintEngine');
    this.metrics = new MetricsCollector('hint_engine');
    this.costCalculator = new CostCalculator();
    this.abuseDetector = new AbuseDetector();
  }

  private initializeGenerators(): void {
    this.generators = new Map();

    const textAnalysisGen = new TextAnalysisHintGenerator(this.openai);
    const inferenceGen = new InferenceHintGenerator(this.openai);
    const writingGen = new WritingHintGenerator(this.openai);

    // Mapear mechanic types a generators
    this.generators.set('text-analysis', textAnalysisGen);
    this.generators.set('detective-textual', textAnalysisGen);
    this.generators.set('predict-outcomes', inferenceGen);
    this.generators.set('cause-effect', inferenceGen);
    this.generators.set('creative-writing', writingGen);
    this.generators.set('argumentative-writing', writingGen);
    // ... más mappings
  }

  /**
   * Método principal: solicitar hint
   */
  public async requestHint(request: HintRequest): Promise<HintResponse> {
    const startTime = Date.now();

    try {
      // 1. Validar request básico
      this.validateRequest(request);

      // 2. Verificar límites y restricciones
      const limitCheck = await this.checkLimits(request);
      if (!limitCheck.allowed) {
        return {
          success: false,
          error: limitCheck.error,
          mlCoinsBalance: limitCheck.currentBalance,
          mlCoinsDeducted: 0,
          hintsRemainingToday: limitCheck.hintsRemainingToday
        };
      }

      // 3. Detectar abuso
      const abuseCheck = await this.abuseDetector.check(request);
      if (abuseCheck.isAbusive) {
        this.metrics.increment('hint_abuse_detected');
        return {
          success: false,
          error: {
            code: HintErrorCode.ABUSE_DETECTED,
            message: abuseCheck.message
          },
          mlCoinsBalance: limitCheck.currentBalance,
          mlCoinsDeducted: 0,
          hintsRemainingToday: limitCheck.hintsRemainingToday
        };
      }

      // 4. Determinar nivel de hint
      const hintLevel = this.determineHintLevel(request);

      // 5. Calcular costo
      const cost = await this.costCalculator.calculate({
        level: hintLevel,
        mechanicType: request.mechanicType,
        difficulty: request.context.difficulty,
        timeInAttempt: request.context.timeInAttempt,
        isFirstOfDay: limitCheck.isFirstOfDay,
        userProgress: request.userProgress
      });

      // 6. Verificar suficientes ML Coins
      if (limitCheck.currentBalance < cost.finalCost) {
        return {
          success: false,
          error: {
            code: HintErrorCode.INSUFFICIENT_COINS,
            message: `Necesitas ${cost.finalCost} ML Coins. Tienes ${limitCheck.currentBalance}.`,
            details: {
              required: cost.finalCost,
              current: limitCheck.currentBalance,
              shortfall: cost.finalCost - limitCheck.currentBalance
            }
          },
          mlCoinsBalance: limitCheck.currentBalance,
          mlCoinsDeducted: 0,
          hintsRemainingToday: limitCheck.hintsRemainingToday
        };
      }

      // 7. Check cache
      const cacheKey = this.generateCacheKey(request, hintLevel);
      const cachedHint = await this.getCachedHint(cacheKey);

      let hint: Hint;

      if (cachedHint) {
        this.metrics.increment('hint_cache_hit');
        hint = cachedHint;
        hint.cached = true;
      } else {
        this.metrics.increment('hint_cache_miss');

        // 8. Analizar contexto con ValidationEngine si es necesario
        if (!request.context.validationResult && request.context.userResponse) {
          try {
            request.context.validationResult = await this.validationEngine.validate({
              mechanicType: request.mechanicType,
              attemptId: request.attemptId,
              userResponse: request.context.userResponse,
              context: {
                passage: request.context.passage,
                question: request.context.question
              },
              options: { useCache: true }
            });
          } catch (error) {
            this.logger.warn('Failed to get validation context:', error);
            // Continuar sin validación previa
          }
        }

        // 9. Generar hint con IA
        hint = await this.generateHint(request, hintLevel);
        hint.cached = false;

        // 10. Cache el hint
        await this.cacheHint(cacheKey, hint);
      }

      // 11. Deducir ML Coins
      await this.deductMLCoins(request.attemptId, cost.finalCost, hint.id);

      // 12. Registrar uso
      await this.recordHintUsage(request, hint, cost);

      // 13. Actualizar límites
      await this.updateRateLimits(request.attemptId);

      // 14. Preparar response
      const responseTime = Date.now() - startTime;

      this.metrics.histogram('hint_request_time_ms', responseTime, {
        mechanic_type: request.mechanicType,
        hint_level: hintLevel.toString()
      });

      return {
        success: true,
        hint: {
          ...hint,
          hintsRemaining: this.MAX_HINTS_PER_ATTEMPT - (request.currentLevel || 0),
          nextHintCooldownSeconds: this.DEFAULT_COOLDOWN_SECONDS
        },
        mlCoinsBalance: limitCheck.currentBalance - cost.finalCost,
        mlCoinsDeducted: cost.finalCost,
        hintsRemainingToday: limitCheck.hintsRemainingToday - 1
      };

    } catch (error) {
      this.logger.error('Hint request failed:', error);
      this.metrics.increment('hint_error', {
        mechanic_type: request.mechanicType,
        error_type: error.name
      });

      return {
        success: false,
        error: {
          code: HintErrorCode.GENERATION_FAILED,
          message: 'No pudimos generar una pista en este momento. Inténtalo de nuevo.',
          details: process.env.NODE_ENV === 'development' ? error.message : undefined
        },
        mlCoinsBalance: 0,
        mlCoinsDeducted: 0,
        hintsRemainingToday: 0
      };
    }
  }

  /**
   * Validar request básico
   */
  private validateRequest(request: HintRequest): void {
    if (!request.attemptId) {
      throw new Error('attemptId is required');
    }

    if (!request.mechanicType) {
      throw new Error('mechanicType is required');
    }

    if (!request.context) {
      throw new Error('context is required');
    }

    if (request.currentLevel && request.currentLevel >= this.MAX_HINTS_PER_ATTEMPT) {
      throw new Error('Maximum hints per attempt already reached');
    }
  }

  /**
   * Verificar límites (coins, daily, attempt, cooldown)
   */
  private async checkLimits(request: HintRequest): Promise<{
    allowed: boolean;
    error?: HintError;
    currentBalance: number;
    hintsRemainingToday: number;
    isFirstOfDay: boolean;
  }> {
    // Obtener datos del attempt
    const attempt = await db.query(`
      SELECT user_id, started_at FROM mechanic_attempts WHERE id = $1
    `, [request.attemptId]);

    if (!attempt.rows[0]) {
      throw new Error('Attempt not found');
    }

    const userId = attempt.rows[0].user_id;
    const startedAt = new Date(attempt.rows[0].started_at);

    // 1. Check tiempo mínimo en attempt
    const timeInAttempt = request.context.timeInAttempt;
    if (timeInAttempt < this.MIN_TIME_BEFORE_HINT) {
      return {
        allowed: false,
        error: {
          code: HintErrorCode.TOO_EARLY,
          message: `Intenta resolver por tu cuenta al menos ${this.MIN_TIME_BEFORE_HINT} segundos antes de pedir ayuda.`
        },
        currentBalance: 0,
        hintsRemainingToday: 0,
        isFirstOfDay: false
      };
    }

    // 2. Check hints en este attempt
    const hintsInAttempt = await db.query(`
      SELECT COUNT(*) FROM hint_usage_tracking
      WHERE attempt_id = $1
    `, [request.attemptId]);

    if (parseInt(hintsInAttempt.rows[0].count) >= this.MAX_HINTS_PER_ATTEMPT) {
      return {
        allowed: false,
        error: {
          code: HintErrorCode.MAX_HINTS_REACHED,
          message: `Ya usaste los ${this.MAX_HINTS_PER_ATTEMPT} hints disponibles para esta actividad.`
        },
        currentBalance: 0,
        hintsRemainingToday: 0,
        isFirstOfDay: false
      };
    }

    // 3. Check cooldown
    const lastHint = await db.query(`
      SELECT created_at FROM hint_usage_tracking
      WHERE attempt_id = $1
      ORDER BY created_at DESC
      LIMIT 1
    `, [request.attemptId]);

    if (lastHint.rows[0]) {
      const lastHintTime = new Date(lastHint.rows[0].created_at);
      const secondsSinceLastHint = (Date.now() - lastHintTime.getTime()) / 1000;

      if (secondsSinceLastHint < this.DEFAULT_COOLDOWN_SECONDS) {
        const waitSeconds = Math.ceil(this.DEFAULT_COOLDOWN_SECONDS - secondsSinceLastHint);
        return {
          allowed: false,
          error: {
            code: HintErrorCode.COOLDOWN_ACTIVE,
            message: `Espera ${waitSeconds} segundos antes de solicitar otro hint.`,
            details: { waitSeconds }
          },
          currentBalance: 0,
          hintsRemainingToday: 0,
          isFirstOfDay: false
        };
      }
    }

    // 4. Check límite diario
    const rateLimits = await db.query(`
      SELECT hints_today, daily_limit, cooldown_until
      FROM hint_rate_limits
      WHERE user_id = $1
    `, [userId]);

    let hintsToday = 0;
    let dailyLimit = this.DAILY_LIMIT;
    let isFirstOfDay = false;

    if (rateLimits.rows[0]) {
      hintsToday = rateLimits.rows[0].hints_today;
      dailyLimit = rateLimits.rows[0].daily_limit;

      // Check cooldown por abuso
      if (rateLimits.rows[0].cooldown_until) {
        const cooldownUntil = new Date(rateLimits.rows[0].cooldown_until);
        if (cooldownUntil > new Date()) {
          const minutesRemaining = Math.ceil((cooldownUntil.getTime() - Date.now()) / 60000);
          return {
            allowed: false,
            error: {
              code: HintErrorCode.ABUSE_DETECTED,
              message: `Tu cuenta está en cooldown por ${minutesRemaining} minutos debido a uso inusual de hints.`,
              details: { minutesRemaining }
            },
            currentBalance: 0,
            hintsRemainingToday: 0,
            isFirstOfDay: false
          };
        }
      }
    } else {
      isFirstOfDay = true;
    }

    if (hintsToday >= dailyLimit) {
      return {
        allowed: false,
        error: {
          code: HintErrorCode.DAILY_LIMIT_REACHED,
          message: `Alcanzaste tu límite diario de ${dailyLimit} hints. Vuelve mañana para más ayudas.`
        },
        currentBalance: 0,
        hintsRemainingToday: 0,
        isFirstOfDay: false
      };
    }

    // 5. Check ML Coins balance
    const balance = await db.query(`
      SELECT ml_coins_balance FROM users WHERE id = $1
    `, [userId]);

    const currentBalance = balance.rows[0]?.ml_coins_balance || 0;

    return {
      allowed: true,
      currentBalance,
      hintsRemainingToday: dailyLimit - hintsToday,
      isFirstOfDay
    };
  }

  /**
   * Determinar nivel apropiado de hint
   */
  private determineHintLevel(request: HintRequest): HintLevel {
    // Si ya hay hints previos, incrementar nivel
    if (request.currentLevel) {
      return Math.min(request.currentLevel + 1, 3) as HintLevel;
    }

    // Primer hint: considerar progreso del usuario
    if (request.userProgress) {
      const userLevel = request.userProgress.overallLevel;

      // Usuarios avanzados: empezar con hints sutiles
      if (userLevel >= 7) return 1;

      // Usuarios intermedios: hints moderados
      if (userLevel >= 4) return 2;

      // Usuarios principiantes: hints más explícitos desde el inicio
      return 2;
    }

    // Default: empezar con hint sutil
    return 1;
  }

  /**
   * Generar hint con IA
   */
  private async generateHint(request: HintRequest, level: HintLevel): Promise<Hint> {
    const generator = this.generators.get(request.mechanicType);

    if (!generator) {
      throw new Error(`No hint generator for mechanic type: ${request.mechanicType}`);
    }

    const startTime = Date.now();

    const hintText = await generator.generate({
      level,
      context: request.context,
      userProgress: request.userProgress
    });

    const generationTime = Date.now() - startTime;

    // Hash del hint para analytics
    const hash = createHash('sha256')
      .update(hintText)
      .digest('hex');

    return {
      id: uuidv4(),
      attemptId: request.attemptId,
      level,
      levelName: HintLevelNames[level],
      text: hintText,
      textHash: hash,
      costMLCoins: 0, // Se calcula después
      discountApplied: 0,
      wasFirstOfDay: false,
      generationTimeMs: generationTime,
      aiModel: 'gpt-4-turbo-preview',
      promptVersion: generator.promptVersion,
      cached: false,
      personalized: !!request.userProgress,
      hintsRemaining: 0, // Se calcula después
      nextHintCooldownSeconds: 0,
      createdAt: new Date()
    };
  }

  /**
   * Generar cache key
   */
  private generateCacheKey(request: HintRequest, level: HintLevel): string {
    const dataToHash = {
      mechanicType: request.mechanicType,
      level,
      passage: request.context.passage?.substring(0, 200), // Primeros 200 chars
      question: request.context.question
    };

    const hash = createHash('sha256')
      .update(JSON.stringify(dataToHash))
      .digest('hex');

    return `hint:${request.mechanicType}:${level}:${hash}`;
  }

  /**
   * Obtener hint cacheado
   */
  private async getCachedHint(cacheKey: string): Promise<Hint | null> {
    const cached = await this.redis.get(cacheKey);
    if (cached) {
      return JSON.parse(cached);
    }
    return null;
  }

  /**
   * Cachear hint
   */
  private async cacheHint(cacheKey: string, hint: Hint): Promise<void> {
    const TTL = 7 * 24 * 60 * 60; // 7 días
    await this.redis.setex(cacheKey, TTL, JSON.stringify(hint));
  }

  /**
   * Deducir ML Coins del usuario
   */
  private async deductMLCoins(attemptId: string, cost: number, hintId: string): Promise<void> {
    const attempt = await db.query(`
      SELECT user_id FROM mechanic_attempts WHERE id = $1
    `, [attemptId]);

    const userId = attempt.rows[0].user_id;

    await db.query(`
      UPDATE users
      SET ml_coins_balance = ml_coins_balance - $1
      WHERE id = $2
    `, [cost, userId]);

    // Registrar transacción
    await db.query(`
      INSERT INTO ml_coins_transactions (
        user_id, transaction_type, amount, balance_after,
        related_id, description
      )
      SELECT
        $1, 'hint_request', -$2,
        (SELECT ml_coins_balance FROM users WHERE id = $1),
        $3, 'Hint solicitado en mecánica'
      FROM users WHERE id = $1
    `, [userId, cost, hintId]);
  }

  /**
   * Registrar uso de hint en DB
   */
  private async recordHintUsage(
    request: HintRequest,
    hint: Hint,
    cost: any
  ): Promise<void> {
    const attempt = await db.query(`
      SELECT user_id FROM mechanic_attempts WHERE id = $1
    `, [request.attemptId]);

    const userId = attempt.rows[0].user_id;

    // Contar hints previos
    const hintNumber = await db.query(`
      SELECT COUNT(*) FROM hint_usage_tracking WHERE attempt_id = $1
    `, [request.attemptId]);

    await db.query(`
      INSERT INTO hint_usage_tracking (
        id, attempt_id, user_id, mechanic_type,
        hint_level, hint_number, hint_text, hint_text_hash,
        time_in_attempt_seconds, attempts_before_hint,
        user_response_before_hint, score_before_hint,
        ml_coins_cost, was_first_hint_of_day, discount_applied,
        ai_model, prompt_version, generation_time_ms,
        was_cached, personalization_applied
      ) VALUES (
        $1, $2, $3, $4, $5, $6, $7, $8, $9, $10,
        $11, $12, $13, $14, $15, $16, $17, $18, $19, $20
      )
    `, [
      hint.id,
      request.attemptId,
      userId,
      request.mechanicType,
      hint.level,
      parseInt(hintNumber.rows[0].count) + 1,
      hint.text,
      hint.textHash,
      request.context.timeInAttempt,
      request.context.attemptsBefore || 0,
      request.context.userResponse ? JSON.stringify(request.context.userResponse) : null,
      request.context.validationResult?.score,
      cost.finalCost,
      cost.wasFirstOfDay,
      cost.discountAmount,
      hint.aiModel,
      hint.promptVersion,
      hint.generationTimeMs,
      hint.cached,
      hint.personalized
    ]);
  }

  /**
   * Actualizar rate limits
   */
  private async updateRateLimits(attemptId: string): Promise<void> {
    const attempt = await db.query(`
      SELECT user_id FROM mechanic_attempts WHERE id = $1
    `, [attemptId]);

    const userId = attempt.rows[0].user_id;

    await db.query(`
      INSERT INTO hint_rate_limits (user_id, hints_today, last_hint_at, reset_at)
      VALUES ($1, 1, NOW(), (CURRENT_DATE + INTERVAL '1 day')::TIMESTAMP)
      ON CONFLICT (user_id) DO UPDATE SET
        hints_today = hint_rate_limits.hints_today + 1,
        last_hint_at = NOW(),
        updated_at = NOW()
    `, [userId]);
  }

  /**
   * Health check
   */
  public async healthCheck(): Promise<{
    status: 'healthy' | 'degraded' | 'unhealthy';
    openai: boolean;
    redis: boolean;
    validationEngine: boolean;
  }> {
    const checks = {
      openai: false,
      redis: false,
      validationEngine: false
    };

    try {
      await this.openai.models.list();
      checks.openai = true;
    } catch (error) {
      this.logger.error('OpenAI health check failed:', error);
    }

    try {
      await this.redis.ping();
      checks.redis = true;
    } catch (error) {
      this.logger.error('Redis health check failed:', error);
    }

    try {
      const veHealth = await this.validationEngine.healthCheck();
      checks.validationEngine = veHealth.status === 'healthy';
    } catch (error) {
      this.logger.error('ValidationEngine health check failed:', error);
    }

    let status: 'healthy' | 'degraded' | 'unhealthy';
    if (checks.openai && checks.redis && checks.validationEngine) {
      status = 'healthy';
    } else if (checks.openai || checks.redis) {
      status = 'degraded';
    } else {
      status = 'unhealthy';
    }

    return { status, ...checks };
  }
}

// Singleton export
export const hintEngine = new HintEngine(validationEngine);
```

#### Text Analysis Hint Generator

```typescript
// services/hint-generators/text-analysis.generator.ts
import OpenAI from 'openai';
import { HintLevel, HintContext, UserProgress } from '../../types/hint-engine.types';

export class TextAnalysisHintGenerator {
  public readonly promptVersion = 'v1.0.0';

  constructor(private openai: OpenAI) {}

  async generate(params: {
    level: HintLevel;
    context: HintContext;
    userProgress?: UserProgress;
  }): Promise<string> {
    const { level, context, userProgress } = params;

    const prompt = this.buildPrompt(level, context, userProgress);

    const completion = await this.openai.chat.completions.create({
      model: 'gpt-4-turbo-preview',
      messages: [
        { role: 'system', content: this.getSystemMessage() },
        { role: 'user', content: prompt }
      ],
      temperature: 0.7, // Más creatividad para hints variados
      max_tokens: 200
    });

    return completion.choices[0].message.content.trim();
  }

  private getSystemMessage(): string {
    return `Eres un tutor educativo experto en comprensión lectora.

Tu tarea es generar hints (pistas) que ayuden a estudiantes a desarrollar habilidades de análisis textual sin darles la respuesta directa.

Principios:
- Los hints deben guiar el pensamiento, no reemplazarlo
- Usa preguntas guía cuando sea apropiado
- Mantén un tono alentador y positivo
- Sé específico al contexto del texto
- Adapta el nivel de ayuda al nivel del hint

Responde SOLO con el texto del hint, sin introducción ni explicaciones adicionales.`;
  }

  private buildPrompt(
    level: HintLevel,
    context: HintContext,
    userProgress?: UserProgress
  ): string {
    const levelInstructions = this.getLevelInstructions(level);

    let prompt = `Genera un hint de nivel ${level} para esta actividad de análisis textual:\n\n`;

    prompt += `**Pasaje:**\n${context.passage}\n\n`;
    prompt += `**Pregunta:**\n${context.question}\n\n`;

    if (context.userResponse) {
      prompt += `**Respuesta actual del estudiante:**\n${context.userResponse}\n\n`;
    }

    if (context.validationResult) {
      prompt += `**Análisis de su respuesta:**\n`;
      prompt += `- Puntuación: ${context.validationResult.score}/100\n`;
      prompt += `- Clasificación: ${context.validationResult.classification}\n`;
      if (context.validationResult.improvements.length > 0) {
        prompt += `- Áreas de mejora: ${context.validationResult.improvements.join(', ')}\n`;
      }
      prompt += '\n';
    }

    if (context.previousHints && context.previousHints.length > 0) {
      prompt += `**Hints previos que recibió:**\n`;
      context.previousHints.forEach((h, i) => {
        prompt += `${i + 1}. ${h.text}\n`;
      });
      prompt += '\n';
    }

    prompt += `**Instrucciones para este hint:**\n${levelInstructions}\n\n`;

    if (userProgress) {
      prompt += `**Perfil del estudiante:**\n`;
      prompt += `- Nivel general: ${userProgress.overallLevel}/10\n`;
      if (userProgress.weaknessAreas.includes('text-analysis')) {
        prompt += `- Necesita apoyo extra en análisis textual\n`;
      }
      if (userProgress.learningStyle) {
        prompt += `- Estilo de aprendizaje: ${userProgress.learningStyle}\n`;
      }
      prompt += '\n';
    }

    prompt += `Genera el hint en español, 50-150 palabras:`;

    return prompt;
  }

  private getLevelInstructions(level: HintLevel): string {
    switch (level) {
      case 1: // Subtle
        return `Proporciona orientación general sobre cómo abordar el análisis.
NO reveles información específica del texto.
Usa preguntas que dirijan la atención a aspectos clave.
Ejemplo: "Considera qué dice el texto explícitamente versus qué debes inferir entre líneas."`;

      case 2: // Moderate
        return `Apunta a secciones específicas del texto y conceptos relevantes.
Puedes mencionar párrafos o ideas particulares para enfocar la atención.
Sigue sin dar la respuesta, pero sé más específico.
Ejemplo: "Revisa el segundo párrafo. ¿Qué te dice sobre las motivaciones del personaje?"`;

      case 3: // Explicit
        return `Proporciona guía paso a paso sobre cómo construir la respuesta.
Puedes señalar evidencia específica y explicar cómo interpretarla.
Aún no des la respuesta completa, pero guía el razonamiento.
Ejemplo: "La frase 'a pesar de' indica contraste. Compara lo que viene antes y después. ¿Qué sugiere esa contradicción aparente?"`;

      default:
        return '';
    }
  }
}
```

### API Endpoints

```typescript
// routes/hint.routes.ts
import express from 'express';
import { authMiddleware } from '../middleware/auth';
import { rateLimiter } from '../middleware/rate-limit';
import { validateBody } from '../middleware/validation';
import { hintEngine } from '../services/hint-engine.service';
import { hintRequestSchema } from '../schemas/hint.schemas';

const router = express.Router();

/**
 * POST /api/hints/request
 * Solicitar hint para un attempt
 */
router.post(
  '/request',
  authMiddleware,
  rateLimiter({ windowMs: 60000, max: 20 }), // 20 req/min
  validateBody(hintRequestSchema),
  async (req, res) => {
    try {
      const result = await hintEngine.requestHint({
        attemptId: req.body.attemptId,
        mechanicType: req.body.mechanicType,
        currentLevel: req.body.currentLevel,
        context: req.body.context,
        userProgress: req.user.progress // Del authMiddleware
      });

      if (result.success) {
        res.json({
          success: true,
          hint: result.hint,
          mlCoinsBalance: result.mlCoinsBalance,
          mlCoinsDeducted: result.mlCoinsDeducted,
          hintsRemainingToday: result.hintsRemainingToday
        });
      } else {
        res.status(400).json({
          success: false,
          error: result.error
        });
      }

    } catch (error) {
      req.logger.error('Hint request error:', error);
      res.status(500).json({
        success: false,
        error: {
          code: 'internal_error',
          message: 'Error al generar hint'
        }
      });
    }
  }
);

/**
 * GET /api/hints/available/:attemptId
 * Verificar hints disponibles para un attempt
 */
router.get(
  '/available/:attemptId',
  authMiddleware,
  async (req, res) => {
    try {
      const { attemptId } = req.params;

      // Obtener hints ya usados
      const usedHints = await db.query(`
        SELECT COUNT(*) FROM hint_usage_tracking
        WHERE attempt_id = $1
      `, [attemptId]);

      const hintsUsed = parseInt(usedHints.rows[0].count);

      // Obtener límite diario
      const rateLimits = await db.query(`
        SELECT hints_today, daily_limit FROM hint_rate_limits
        WHERE user_id = $1
      `, [req.user.id]);

      const hintsToday = rateLimits.rows[0]?.hints_today || 0;
      const dailyLimit = rateLimits.rows[0]?.daily_limit || 15;

      // Obtener último hint para cooldown
      const lastHint = await db.query(`
        SELECT created_at FROM hint_usage_tracking
        WHERE attempt_id = $1
        ORDER BY created_at DESC
        LIMIT 1
      `, [attemptId]);

      let cooldownRemaining = 0;
      if (lastHint.rows[0]) {
        const lastHintTime = new Date(lastHint.rows[0].created_at);
        const secondsSince = (Date.now() - lastHintTime.getTime()) / 1000;
        cooldownRemaining = Math.max(0, 30 - secondsSince);
      }

      res.json({
        hintsUsedInAttempt: hintsUsed,
        maxHintsPerAttempt: 3,
        hintsRemainingInAttempt: Math.max(0, 3 - hintsUsed),
        hintsUsedToday: hintsToday,
        dailyLimit,
        hintsRemainingToday: Math.max(0, dailyLimit - hintsToday),
        cooldownSeconds: Math.ceil(cooldownRemaining),
        canRequestNow: hintsUsed < 3 && hintsToday < dailyLimit && cooldownRemaining === 0
      });

    } catch (error) {
      res.status(500).json({ error: 'Error al verificar hints disponibles' });
    }
  }
);

/**
 * GET /api/hints/history/:attemptId
 * Ver hints usados en un attempt
 */
router.get(
  '/history/:attemptId',
  authMiddleware,
  async (req, res) => {
    try {
      const hints = await db.query(`
        SELECT
          hint_level,
          hint_text,
          ml_coins_cost,
          created_at
        FROM hint_usage_tracking
        WHERE attempt_id = $1
        ORDER BY created_at ASC
      `, [req.params.attemptId]);

      res.json({
        hints: hints.rows,
        totalCost: hints.rows.reduce((sum, h) => sum + h.ml_coins_cost, 0)
      });

    } catch (error) {
      res.status(500).json({ error: 'Error al obtener historial de hints' });
    }
  }
);

/**
 * GET /api/hints/health
 * Health check
 */
router.get('/health', async (req, res) => {
  try {
    const health = await hintEngine.healthCheck();
    res.json(health);
  } catch (error) {
    res.status(500).json({ status: 'unhealthy' });
  }
});

export default router;
```

---

## Testing

### Unit Tests

```typescript
// tests/unit/hint-engine.test.ts
describe('HintEngine', () => {
  let engine: HintEngine;

  beforeEach(() => {
    engine = new HintEngine(mockValidationEngine);
  });

  describe('requestHint()', () => {
    it('should generate subtle hint for first request', async () => {
      const request: HintRequest = {
        attemptId: 'attempt-123',
        mechanicType: 'text-analysis',
        context: {
          passage: 'Test passage...',
          question: 'Test question?',
          timeInAttempt: 60
        }
      };

      const result = await engine.requestHint(request);

      expect(result.success).toBe(true);
      expect(result.hint.level).toBe(1);
      expect(result.hint.text).toBeTruthy();
      expect(result.mlCoinsDeducted).toBeGreaterThan(0);
    });

    it('should reject if insufficient ML Coins', async () => {
      // Mock user with 0 coins
      jest.spyOn(db, 'query').mockResolvedValueOnce({
        rows: [{ ml_coins_balance: 0 }]
      });

      const result = await engine.requestHint({/* request */});

      expect(result.success).toBe(false);
      expect(result.error.code).toBe(HintErrorCode.INSUFFICIENT_COINS);
    });

    it('should enforce max 3 hints per attempt', async () => {
      // Mock 3 hints already used
      jest.spyOn(db, 'query').mockResolvedValueOnce({
        rows: [{ count: '3' }]
      });

      const result = await engine.requestHint({/* request */});

      expect(result.success).toBe(false);
      expect(result.error.code).toBe(HintErrorCode.MAX_HINTS_REACHED);
    });

    it('should enforce cooldown between hints', async () => {
      // Mock hint created 10 seconds ago
      jest.spyOn(db, 'query').mockResolvedValueOnce({
        rows: [{ created_at: new Date(Date.now() - 10000) }]
      });

      const result = await engine.requestHint({/* request */});

      expect(result.success).toBe(false);
      expect(result.error.code).toBe(HintErrorCode.COOLDOWN_ACTIVE);
    });

    it('should use cache for identical requests', async () => {
      const request: HintRequest = {/* ... */};

      // Primera llamada
      const result1 = await engine.requestHint(request);
      expect(result1.hint.cached).toBe(false);

      // Segunda llamada (mismo contexto, nivel)
      const result2 = await engine.requestHint(request);
      expect(result2.hint.cached).toBe(true);
    });
  });

  describe('determineHintLevel()', () => {
    it('should start at level 1 for first hint', () => {
      const level = engine['determineHintLevel']({
        attemptId: 'test',
        mechanicType: 'text-analysis',
        context: {/* ... */}
      });

      expect(level).toBe(1);
    });

    it('should increment level for subsequent hints', () => {
      const level = engine['determineHintLevel']({
        attemptId: 'test',
        mechanicType: 'text-analysis',
        currentLevel: 1,
        context: {/* ... */}
      });

      expect(level).toBe(2);
    });

    it('should cap at level 3', () => {
      const level = engine['determineHintLevel']({
        attemptId: 'test',
        mechanicType: 'text-analysis',
        currentLevel: 2,
        context: {/* ... */}
      });

      expect(level).toBe(3);
    });
  });
});
```

---

**Versión**: 1.0.0
**Última Actualización**: 2025-10-28
**Estado**: 🔄 EN PROGRESO (50%)
**Próxima Revisión**: Sprint 12 Review (2025-11-10)
**Owner**: Engineering Team - AI Services
**Stakeholders**: Product, Education, UX Design
