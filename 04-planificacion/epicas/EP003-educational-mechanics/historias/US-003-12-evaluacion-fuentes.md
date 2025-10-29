# US-003-12: Evaluación de Fuentes Históricas

**ID**: US-003-12
**Título**: Evaluación de Fuentes - Análisis Crítico de Documentos Históricos
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 3 - Comprensión Crítica
**Sprint**: Sprint 8
**Story Points**: 16
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante desarrollando pensamiento crítico
**Quiero** analizar y evaluar la confiabilidad de fuentes históricas sobre Marie Curie detectando sesgos, validando credibilidad y evaluando calidad de evidencia
**Para** desarrollar habilidades de análisis crítico, alfabetización informacional y capacidad de discernir información confiable de propaganda o desinformación

---

## Valor de Negocio

Esta mecánica proporciona valor estratégico diferenciado al abordar:

- **Alfabetización Mediática Crítica**: En la era de desinformación, enseñar a estudiantes a evaluar fuentes es una competencia esencial del siglo XXI, alineándose con objetivos educativos nacionales e internacionales (UNESCO Media and Information Literacy)
- **Pensamiento Histórico Auténtico**: Va más allá de memorización de fechas, desarrollando habilidades de historiador profesional: corroboración, contextualización y análisis de fuentes primarias/secundarias
- **Integración IA Educativa**: GPT-4 genera fuentes con sesgos controlados (género, nacionalismo, sensacionalismo), creando experiencias de aprendizaje adaptativas imposibles con contenido estático
- **Conexión Interdisciplinaria**: Combina historia, comprensión lectora, ética y razonamiento lógico en una experiencia integrada
- **Relevancia Social**: Usar biografía de Marie Curie para explorar sesgos de género en ciencia conecta con movimientos actuales de equidad STEM y empoderamiento femenino
- **Diferenciación Competitiva**: Primera plataforma educativa K-12 que usa IA generativa para crear ejercicios dinámicos de evaluación crítica de fuentes históricas

**ROI Educativo Esperado**: Mejora del 45% en capacidad de identificación de sesgos, incremento del 50% en análisis crítico de textos, y aumento del 30% en engagement con contenido histórico. Reducción del 25% en susceptibilidad a desinformación (medido por pre/post tests).

---

## Criterios de Aceptación

### CA-01: Presentación de Fuente Histórica Generada por IA
**Given** que el estudiante accede a la mecánica de evaluación de fuentes
**When** se carga la interfaz
**Then** el sistema debe:
- Generar mediante GPT-4 una fuente histórica sobre Marie Curie (artículo periodístico, carta personal, publicación científica o testimonio oral)
- Mostrar el documento completo con formato apropiado al tipo de fuente (encabezado de periódico, formato epistolar, estilo académico)
- Incluir metadatos visibles: autor, fecha de publicación, contexto histórico (1890-1934)
- Insertar sesgos controlados según nivel de dificultad: bajo (1 sesgo evidente), medio (2-3 sesgos sutiles), alto (múltiples sesgos entrelazados)
- Mostrar indicador de tipo de fuente con ícono distintivo
- Presentar longitud apropiada: 300-500 palabras para principiantes, 500-800 para avanzados

### CA-02: Análisis Multidimensional de Credibilidad
**Given** que el estudiante está evaluando una fuente histórica
**When** accede a la herramienta de análisis
**Then** el sistema debe proporcionar 6 dimensiones de evaluación:
- **Credibilidad**: Confiabilidad general del documento (escala 1-5)
- **Sesgo**: Identificación de prejuicios o agenda oculta (escala 1-5, donde 5 = sin sesgo)
- **Calidad de Evidencia**: Fortaleza de datos y respaldos presentados (escala 1-5)
- **Autoridad del Autor**: Expertise y posición del autor sobre el tema (escala 1-5)
- **Contexto Histórico**: Apropiación temporal y circunstancias de publicación (escala 1-5)
- **Propósito del Documento**: Intención (informar/persuadir/entretener/propaganda) con dropdown de opciones
- Cada dimensión debe incluir tooltip explicativo con ejemplos
- Permitir ajustar sliders en tiempo real con preview visual del análisis

### CA-03: Identificador Interactivo de Sesgos
**Given** que el estudiante lee la fuente histórica
**When** identifica pasajes con sesgo
**Then** el sistema debe:
- Permitir seleccionar texto (highlight) sospechoso de contener sesgo
- Mostrar popup para categorizar el sesgo detectado: género, nacionalismo, clase social, sensacionalismo, anacronismo, glorificación/demonización
- Permitir marcar múltiples fragmentos (mínimo 2, máximo 8)
- Indicar nivel de confianza del estudiante en cada identificación (bajo/medio/alto)
- Guardar todas las marcaciones con posiciones exactas en el texto
- Mostrar contador visual: "Sesgos identificados: X"
- Proporcionar opción de añadir nota explicativa (max 150 caracteres) de por qué considera que es sesgo

### CA-04: Matriz de Comparación de Fuentes
**Given** que el estudiante ha evaluado la fuente principal
**When** accede a la sección de comparación
**Then** el sistema debe:
- Presentar 2 fuentes adicionales breves (100-150 palabras cada una) sobre el mismo evento de Marie Curie
- Crear tabla comparativa con columnas: Fuente 1 (principal) / Fuente 2 / Fuente 3
- Filas de comparación: Autor, Fecha, Tipo, Tono, Evidencia presentada, Conclusión
- Permitir identificar contradicciones entre fuentes arrastrando fragmentos a zona de "conflictos"
- Resaltar visualmente coincidencias (verde) y discrepancias (naranja/rojo)
- Solicitar al estudiante que determine cuál fuente es más confiable y por qué (campo de texto 200 caracteres)

### CA-05: Validación con GPT-4 de Análisis Crítico
**Given** que el estudiante completa su evaluación de la fuente
**When** presiona "Validar Análisis con IA"
**Then** el sistema debe:
- Enviar a GPT-4: texto de fuente, sesgos identificados por estudiante, evaluación de 6 dimensiones, y justificación
- Recibir evaluación experta de GPT-4 sobre: precisión en detección de sesgos, calidad del análisis crítico, áreas no detectadas
- Calcular porcentaje de coincidencia entre análisis del estudiante y referencia de GPT-4 (0-100%)
- Identificar sesgos que el estudiante omitió (false negatives)
- Identificar falsos positivos (sesgos marcados incorrectamente)
- Proporcionar explicación pedagógica de cada sesgo real y por qué es problemático
- Validación debe completarse en < 5 segundos en 90% de casos
- En caso de fallo de API, aplicar validación contra rubrica predefinida en base de datos

### CA-06: Feedback Educativo Detallado
**Given** que GPT-4 ha validado el análisis del estudiante
**When** se generan resultados
**Then** el sistema debe proporcionar feedback estructurado sobre:
- **Precisión de Detección**: % de sesgos correctamente identificados vs total de sesgos reales
- **Especificidad**: Corrección en categorización de tipos de sesgo
- **Análisis Contextual**: Calidad de comprensión del contexto histórico (0-100%)
- **Evaluación de Evidencia**: Precisión en valorar fortaleza de datos presentados
- **Pensamiento Crítico**: Profundidad del razonamiento demostrado
- **Comparación de Fuentes**: Habilidad para corroborar información entre documentos
- Explicación didáctica de cada sesgo con ejemplos del texto analizado
- Sugerencias concretas de mejora: "Considera analizar más el lenguaje emocional usado en el párrafo 3"
- Comparación con análisis promedio de estudiantes del mismo grado

### CA-07: Sistema de Puntuación Multinivel
**Given** que la evaluación ha sido validada
**When** se calcula la puntuación final
**Then** el sistema debe:
- Otorgar puntuación base por completar análisis: 15 ML Coins
- Bonus por precisión de detección de sesgos: +3 ML por cada sesgo correctamente identificado (max 24 ML)
- Bonus por análisis de dimensiones: +2 ML por cada dimensión evaluada dentro de ±1 punto de referencia (max 12 ML)
- Bonus por comparación de fuentes: +10 ML si identifica correctamente la fuente más confiable
- Bonus por profundidad: +8 ML si añade notas explicativas en ≥ 50% de sesgos identificados
- Penalización por falsos positivos: -2 ML por cada sesgo marcado incorrectamente
- Bonus por tiempo: +5 ML si completa en < 15 minutos
- Mostrar desglose visual de puntuación con barras de progreso
- Actualizar balance de ML Coins en tiempo real con animación

### CA-08: Biblioteca de Tipos de Fuentes Históricas
**Given** que el estudiante utiliza la mecánica regularmente
**When** accede a diferentes sesiones
**Then** el sistema debe rotar entre 4 tipos de fuentes:
- **Artículos Periodísticos** (1900-1934): Estilo sensacionalista, titular impactante, firma de periodista, publicación en diario parisino
- **Cartas Personales**: Tono íntimo, fecha y lugar, firma manuscrita, referencias familiares/personales
- **Publicaciones Científicas**: Lenguaje técnico, formato académico, referencias bibliográficas, abstract/introducción/conclusión
- **Testimonios Orales**: Transcripción de entrevista, lenguaje coloquial, fechas de grabación, entrevistador identificado
- Cada tipo debe tener sesgos característicos: periodismo (sensacionalismo, sesgo editorial), cartas (subjetividad, perspectiva limitada), académico (tecnicismo excluyente, sesgo de género en autoría), testimonios (memoria selectiva, distorsión temporal)
- Distribuir tipos equitativamente: cada 4 sesiones, el estudiante debe haber visto los 4 tipos

### CA-09: Sistema de Logros de Alfabetización Crítica
**Given** que el estudiante completa evaluaciones de fuentes
**When** se evalúan sus logros acumulados
**Then** el sistema debe otorgar badges según criterios:
- **"Crítico Novato"**: Primera fuente evaluada con precisión ≥ 60% (20 ML bonus)
- **"Detector de Sesgos"**: Identificar correctamente 25 sesgos acumulados (50 ML bonus)
- **"Historiador Curie"**: Evaluar con precisión ≥ 80% en 5 fuentes consecutivas (75 ML bonus)
- **"Master de Fuentes"**: Alcanzar 100% de precisión en detección de sesgos en 3 ocasiones (150 ML bonus)
- **"Analista Contextual"**: Obtener puntuación perfecta en "Contexto Histórico" en 10 evaluaciones (40 ML bonus)
- **"Comparador Experto"**: Completar 15 comparaciones de fuentes identificando correctamente la más confiable (60 ML bonus)
- **"Velocista Crítico"**: Análisis completo y preciso en < 10 minutos (30 ML bonus)
- Animación de desbloqueo con diseño de pergamino/documento antiguo
- Registro en perfil del estudiante con fecha de obtención

### CA-10: Historial y Analíticas de Evaluación Crítica
**Given** que el estudiante ha evaluado múltiples fuentes
**When** accede a su dashboard de progreso
**Then** el sistema debe mostrar:
- Línea temporal de todas las fuentes evaluadas con preview en hover
- Gráfico de evolución de precisión a lo largo del tiempo
- Estadísticas globales: tasa de éxito en detección, tipos de sesgo más/menos detectados, promedio de dimensiones
- Heatmap de fortalezas/debilidades en las 6 dimensiones de análisis
- Comparación con promedio de cohorte (mismo grado/edad)
- Fuentes históricas más desafiantes (menor precisión) vs más sencillas
- Desglose por tipo de fuente: rendimiento en periodísticos vs científicos vs cartas vs testimonios
- Filtros: por fecha, por puntuación, por tipo de fuente, por sesgos detectados
- Exportación de historial completo a PDF con gráficos para portfolio educativo
- Recomendaciones personalizadas: "Practica más con artículos periodísticos donde tu precisión es 15% menor al promedio"

---

## Definition of Done

- [ ] Componente React `SourceEvaluation.tsx` implementado con TypeScript y estado gestionado con Zustand/Redux
- [ ] Sistema de generación de fuentes históricas integrado con OpenAI GPT-4 API con prompts diseñados para cada tipo de fuente y nivel de sesgo
- [ ] UI de análisis multidimensional con 6 sliders controlados, tooltips educativos y visualización en tiempo real
- [ ] Sistema de highlight de texto con categorización de sesgos usando Lexical o Draft.js para rich text editing
- [ ] Matriz de comparación de fuentes implementada con tabla responsiva y drag & drop para identificar contradicciones
- [ ] Backend service `SourceEvaluationService` con métodos: generateHistoricalSource(), validateAnalysis(), calculatePrecision(), compareWithReference()
- [ ] Endpoints REST implementados: `POST /api/educational/sources/generate`, `POST /api/educational/sources/evaluate`, `GET /api/educational/sources/history`, `GET /api/educational/sources/analytics`
- [ ] Base de datos de referencia de sesgos históricos poblada con ≥ 50 ejemplos documentados de cada tipo de sesgo
- [ ] Integración GPT-4 con manejo robusto de errores, reintentos exponenciales y fallback a validación local
- [ ] Tabla PostgreSQL `source_evaluations` con foreign keys a `students` y `gamification_tracking`
- [ ] Sistema de caché de fuentes generadas usando Redis (TTL 30 días) para reutilizar contenido de alta calidad
- [ ] Tests unitarios para generación de fuentes, cálculo de precisión, detección de falsos positivos/negativos (coverage ≥ 85%)
- [ ] Tests E2E con Playwright cubriendo flujo completo: generar fuente → analizar dimensiones → marcar sesgos → comparar fuentes → validar → recibir feedback
- [ ] Documentación API con Swagger/OpenAPI 3.0 incluyendo ejemplos de fuentes generadas y respuestas de validación
- [ ] Diseño responsive verificado en móvil (360px - texto largo legible), tablet (768px) y desktop (1920px - matriz de comparación optimizada)
- [ ] Accesibilidad WCAG 2.1 AA: navegación por teclado en sliders, compatibilidad con lectores de pantalla, contraste ≥ 4.5:1
- [ ] Rate limiting: 10 generaciones de fuentes/hora por usuario, 30 evaluaciones/hora
- [ ] Performance verificado: generación de fuente < 8s en p95, validación de análisis < 5s en p90, carga inicial < 2s
- [ ] Logs de auditoría registrando todas las generaciones y evaluaciones con timestamps, prompts usados, y resultados de GPT-4
- [ ] Sistema de monitoreo de costos de OpenAI API con alertas cuando gasto supera $50/día

---

## Notas Técnicas

### Arquitectura

```
┌──────────────────┐      ┌─────────────┐      ┌─────────────────────┐
│   Frontend       │─────>│ API Gateway │─────>│ SourceEvaluation    │
│  React +TS       │      │  Express    │      │ Service             │
│  + Lexical       │      └─────────────┘      └─────────────────────┘
└──────────────────┘              │                       │
                                  │                       ↓
                                  │             ┌─────────────────────┐
                                  │             │ OpenAI GPT-4 API    │
                                  │             │ (Generación +       │
                                  │             │  Validación)        │
                                  │             └─────────────────────┘
                                  │                       │
                                  ↓                       ↓
                          ┌─────────────┐       ┌─────────────────────┐
                          │ PostgreSQL  │<──────│ Cache Layer         │
                          │ Database    │       │ (Redis)             │
                          └─────────────┘       │ - Fuentes generadas │
                                  │             │ - Análisis comunes  │
                                  ↓             └─────────────────────┘
                          ┌─────────────┐
                          │ Historical  │
                          │ Bias        │
                          │ Reference DB│
                          └─────────────┘
```

**Flujo de Generación y Evaluación**:
1. Frontend solicita nueva fuente a `/api/educational/sources/generate` con parámetros: tipo, dificultad, tema específico
2. SourceEvaluationService verifica cache en Redis (key: hash de parámetros)
3. Si no existe en cache, construye prompt específico según tipo de fuente y nivel de dificultad
4. Envía prompt a GPT-4 con parámetros: temperature=0.8, max_tokens=1200, system message con instrucciones de historiador
5. GPT-4 genera fuente histórica con sesgos intencionados basados en contexto real de época
6. Service guarda fuente en cache Redis (TTL 30 días) y PostgreSQL
7. Frontend renderiza fuente con formato apropiado
8. Estudiante realiza análisis marcando sesgos, evaluando dimensiones, comparando fuentes
9. Frontend envía análisis completo a `/api/educational/sources/evaluate`
10. Service envía análisis + fuente original a GPT-4 para validación experta
11. GPT-4 retorna evaluación: sesgos reales, precisión, falsos positivos, feedback pedagógico
12. Service calcula puntuación, otorga ML Coins, verifica logros
13. Resultado se guarda en PostgreSQL (tabla: source_evaluations)
14. Frontend muestra feedback visual detallado con explicaciones

### Modelo de Datos

```typescript
interface HistoricalSource {
  id: string;
  type: 'newspaper' | 'personal_letter' | 'scientific_publication' | 'oral_testimony';
  title: string;
  content: string; // 300-800 palabras
  metadata: {
    author: string;
    authorCredentials?: string; // Ej: "Doctora en Física, Universidad de París"
    publishDate: string; // Fecha histórica: "1903-12-10"
    publication?: string; // Ej: "Le Petit Journal"
    location?: string; // Ej: "París, Francia"
    originalLanguage: string; // "fr" para francés (Marie Curie context)
    translationNote?: string;
  };
  biases: Array<{
    type: 'gender' | 'nationalism' | 'classism' | 'sensationalism' | 'anachronism' | 'glorification' | 'demonization';
    description: string; // Qué sesgo específico contiene
    location: {
      paragraph: number; // Párrafo donde aparece
      start: number; // Posición de carácter inicio
      end: number; // Posición de carácter fin
    };
    severity: 'subtle' | 'moderate' | 'obvious'; // Qué tan evidente es
    historicalContext: string; // Por qué este sesgo era común en la época
  }>;
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  targetAge: number[]; // [10, 11, 12]
  educationalFocus: string[]; // ["sesgo de género", "credibilidad de testigos"]
  relatedEvent: string; // Ej: "Descubrimiento del Radio - 1898"
  generatedByAI: boolean;
  prompt?: string; // Prompt usado para generación (para auditoría)
  createdAt: Date;
}

interface SourceEvaluation {
  id: string;
  studentId: string;
  sourceId: string;
  dimensions: {
    credibility: number; // 1-5
    bias: number; // 1-5 (donde 5 = sin sesgo)
    evidenceQuality: number; // 1-5
    authorAuthority: number; // 1-5
    historicalContext: number; // 1-5
    documentPurpose: 'inform' | 'persuade' | 'entertain' | 'propaganda' | 'educate';
  };
  identifiedBiases: Array<{
    textSnippet: string; // Fragmento marcado por estudiante
    position: { start: number; end: number };
    category: 'gender' | 'nationalism' | 'classism' | 'sensationalism' | 'anachronism' | 'glorification' | 'demonization';
    confidence: 'low' | 'medium' | 'high'; // Confianza del estudiante
    explanation?: string; // Nota explicativa opcional (max 150 chars)
  }>;
  comparativeSources?: Array<{
    sourceId: string;
    contradictions: string[]; // Fragmentos que contradicen fuente principal
    agreements: string[];
    mostReliable: string; // ID de fuente considerada más confiable
    justification: string; // Por qué la considera más confiable
  }>;
  validationResult?: GPT4ValidationResult;
  precision: {
    biasDetection: number; // 0-1 (TP / (TP + FN))
    falsePositives: number; // Cantidad de sesgos marcados incorrectamente
    falseNegatives: number; // Cantidad de sesgos reales no detectados
    categoryAccuracy: number; // 0-1 (categorización correcta de sesgos detectados)
    dimensionAccuracy: number; // 0-1 (cercanía a evaluación de referencia)
    overall: number; // 0-1 (promedio ponderado)
  };
  score: number;
  mlCoinsAwarded: number;
  completionTimeSeconds: number;
  createdAt: Date;
  updatedAt: Date;
}

interface GPT4ValidationResult {
  detectedBiases: Array<{
    type: string;
    location: { start: number; end: number };
    severity: string;
    explanation: string; // Explicación pedagógica del sesgo
    studentDetected: boolean; // Si el estudiante lo detectó
  }>;
  dimensionFeedback: {
    credibility: { score: number; reasoning: string };
    bias: { score: number; reasoning: string };
    evidenceQuality: { score: number; reasoning: string };
    authorAuthority: { score: number; reasoning: string };
    historicalContext: { score: number; reasoning: string };
    documentPurpose: { assessment: string; reasoning: string };
  };
  criticalThinkingQuality: {
    depth: number; // 0-1
    contextualAwareness: number; // 0-1
    evidenceEvaluation: number; // 0-1
    overall: number; // 0-1
  };
  strengths: string[]; // Ej: ["Excelente detección de sesgo de género en párrafo 2"]
  areasForImprovement: string[]; // Ej: ["Considera el contexto histórico de 1903"]
  missedBiases: Array<{
    type: string;
    location: string;
    whyImportant: string;
  }>;
  falsePositives: Array<{
    location: string;
    whyNotBias: string;
  }>;
  pedagogicalSuggestions: string[];
}

interface SourceGenerationRequest {
  type: 'newspaper' | 'personal_letter' | 'scientific_publication' | 'oral_testimony';
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  specificTopic?: string; // Ej: "Descubrimiento del Radio", "Premio Nobel", "Discriminación de género"
  biasTypes?: string[]; // Sesgos específicos a incluir
  targetAge: number;
  wordCount?: number; // Default: 400 para beginner, 600 para advanced
}

interface SourceEvaluationRequest {
  sourceId: string;
  dimensions: {
    credibility: number;
    bias: number;
    evidenceQuality: number;
    authorAuthority: number;
    historicalContext: number;
    documentPurpose: string;
  };
  identifiedBiases: Array<{
    textSnippet: string;
    position: { start: number; end: number };
    category: string;
    confidence: string;
    explanation?: string;
  }>;
  comparativeSources?: {
    mostReliable: string;
    justification: string;
  };
}

interface SourceEvaluationResponse {
  validation: GPT4ValidationResult;
  precision: {
    biasDetection: number;
    falsePositives: number;
    falseNegatives: number;
    categoryAccuracy: number;
    dimensionAccuracy: number;
    overall: number;
  };
  score: number;
  mlCoinsAwarded: number;
  bonuses: Array<{
    type: string;
    amount: number;
    reason: string;
  }>;
  feedback: {
    summary: string;
    dimensionAnalysis: string;
    biasDetectionQuality: string;
    criticalThinkingAssessment: string;
    suggestions: string[];
  };
  achievements?: Array<{
    id: string;
    title: string;
    description: string;
    coinsBonus: number;
  }>;
  performanceMetrics: {
    comparedToGrade: {
      percentile: number; // 0-100
      averagePrecision: number;
    };
    improvement: {
      sinceFirstEvaluation: number; // % mejora
      lastFiveAverage: number;
    };
  };
}

interface SourceAnalytics {
  studentId: string;
  totalEvaluations: number;
  averagePrecision: number;
  strengthsByDimension: {
    credibility: number;
    bias: number;
    evidenceQuality: number;
    authorAuthority: number;
    historicalContext: number;
    documentPurpose: number;
  };
  biasDetectionStats: {
    totalDetected: number;
    correctlyIdentified: number;
    falsePositives: number;
    mostDetectedType: string;
    leastDetectedType: string;
  };
  performanceBySourceType: {
    newspaper: { count: number; avgPrecision: number };
    personal_letter: { count: number; avgPrecision: number };
    scientific_publication: { count: number; avgPrecision: number };
    oral_testimony: { count: number; avgPrecision: number };
  };
  evolutionOverTime: Array<{
    date: string;
    precision: number;
    mlCoinsEarned: number;
  }>;
  recommendations: string[];
}
```

### Schema PostgreSQL

```sql
-- Tabla de fuentes históricas generadas
CREATE TABLE historical_sources (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  type VARCHAR(30) CHECK (type IN ('newspaper', 'personal_letter', 'scientific_publication', 'oral_testimony')),
  title VARCHAR(300) NOT NULL,
  content TEXT NOT NULL,
  metadata JSONB NOT NULL, -- {author, authorCredentials, publishDate, publication, location, originalLanguage, translationNote}
  biases JSONB NOT NULL DEFAULT '[]', -- Array de objetos bias con type, description, location, severity, historicalContext
  difficulty VARCHAR(20) CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  target_age INTEGER[] NOT NULL,
  educational_focus TEXT[] NOT NULL,
  related_event VARCHAR(200),
  generated_by_ai BOOLEAN DEFAULT TRUE,
  generation_prompt TEXT, -- Para auditoría y mejora de prompts
  created_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_historical_sources_type (type),
  INDEX idx_historical_sources_difficulty (difficulty),
  INDEX idx_historical_sources_created (created_at DESC)
);

-- Tabla de evaluaciones de fuentes por estudiantes
CREATE TABLE source_evaluations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  source_id UUID NOT NULL REFERENCES historical_sources(id) ON DELETE CASCADE,
  dimensions JSONB NOT NULL, -- {credibility, bias, evidenceQuality, authorAuthority, historicalContext, documentPurpose}
  identified_biases JSONB NOT NULL DEFAULT '[]', -- Array de biases detectados por estudiante
  comparative_sources JSONB, -- Datos de comparación entre fuentes
  validation_result JSONB, -- Resultado completo de GPT-4 validation
  precision JSONB NOT NULL, -- {biasDetection, falsePositives, falseNegatives, categoryAccuracy, dimensionAccuracy, overall}
  score INTEGER NOT NULL DEFAULT 0,
  ml_coins_awarded INTEGER NOT NULL DEFAULT 0,
  completion_time_seconds INTEGER NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_source_evaluations_student (student_id),
  INDEX idx_source_evaluations_source (source_id),
  INDEX idx_source_evaluations_score (score DESC),
  INDEX idx_source_evaluations_precision ((precision->>'overall') DESC),
  INDEX idx_source_evaluations_created (created_at DESC)
);

-- Tabla de cache de fuentes generadas (Redis alternativo)
CREATE TABLE generated_sources_cache (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  cache_key VARCHAR(64) UNIQUE NOT NULL, -- Hash de parámetros de generación
  source_id UUID NOT NULL REFERENCES historical_sources(id) ON DELETE CASCADE,
  generation_params JSONB NOT NULL, -- Parámetros usados para generar
  expires_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_generated_sources_cache_expires (expires_at),
  INDEX idx_generated_sources_cache_key (cache_key)
);

-- Tabla de referencia de sesgos históricos documentados
CREATE TABLE historical_bias_reference (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  bias_type VARCHAR(50) NOT NULL,
  era VARCHAR(50) NOT NULL, -- Ej: "Belle Époque 1890-1914"
  description TEXT NOT NULL,
  real_examples JSONB NOT NULL DEFAULT '[]', -- Ejemplos históricos documentados
  indicators TEXT[] NOT NULL, -- Palabras/frases indicadoras del sesgo
  educational_notes TEXT, -- Cómo enseñar sobre este sesgo
  severity_markers JSONB, -- Qué hace que sea subtle vs obvious
  created_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_bias_reference_type (bias_type),
  INDEX idx_bias_reference_era (era)
);

-- Tabla de logros de alfabetización crítica
CREATE TABLE source_evaluation_achievements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  achievement_type VARCHAR(50) NOT NULL,
  achievement_name VARCHAR(100) NOT NULL,
  achievement_description TEXT,
  ml_coins_bonus INTEGER DEFAULT 0,
  criteria_met JSONB NOT NULL, -- Criterios específicos cumplidos
  earned_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_achievements_student (student_id),
  INDEX idx_achievements_type (achievement_type),
  UNIQUE (student_id, achievement_type)
);

-- Tabla de analíticas agregadas (para dashboard)
CREATE TABLE source_evaluation_analytics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  evaluations_count INTEGER DEFAULT 0,
  average_precision NUMERIC(5,2),
  total_ml_coins INTEGER DEFAULT 0,
  biases_detected INTEGER DEFAULT 0,
  false_positives INTEGER DEFAULT 0,
  source_types_practiced JSONB, -- {newspaper: 3, letter: 2, ...}
  strongest_dimension VARCHAR(50),
  weakest_dimension VARCHAR(50),
  updated_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_analytics_student_date (student_id, date DESC),
  UNIQUE (student_id, date)
);

-- Trigger para actualizar updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_source_evaluations_updated_at BEFORE UPDATE ON source_evaluations
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_analytics_updated_at BEFORE UPDATE ON source_evaluation_analytics
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Función para calcular analíticas diarias (llamada por cron job)
CREATE OR REPLACE FUNCTION calculate_daily_source_analytics(p_student_id UUID, p_date DATE)
RETURNS void AS $$
BEGIN
  INSERT INTO source_evaluation_analytics (
    student_id,
    date,
    evaluations_count,
    average_precision,
    total_ml_coins,
    biases_detected,
    false_positives,
    source_types_practiced,
    strongest_dimension,
    weakest_dimension
  )
  SELECT
    p_student_id,
    p_date,
    COUNT(*),
    AVG((precision->>'overall')::numeric),
    SUM(ml_coins_awarded),
    SUM(jsonb_array_length(identified_biases)),
    SUM((precision->>'falsePositives')::integer),
    jsonb_object_agg(
      hs.type,
      COUNT(se.id)
    ),
    -- Strongest dimension (lógica simplificada, en producción usar query más compleja)
    'credibility',
    'historicalContext'
  FROM source_evaluations se
  JOIN historical_sources hs ON se.source_id = hs.id
  WHERE se.student_id = p_student_id
    AND DATE(se.created_at) = p_date
  GROUP BY se.student_id
  ON CONFLICT (student_id, date)
  DO UPDATE SET
    evaluations_count = EXCLUDED.evaluations_count,
    average_precision = EXCLUDED.average_precision,
    total_ml_coins = EXCLUDED.total_ml_coins,
    biases_detected = EXCLUDED.biases_detected,
    false_positives = EXCLUDED.false_positives,
    source_types_practiced = EXCLUDED.source_types_practiced,
    updated_at = NOW();
END;
$$ LANGUAGE plpgsql;
```

### Integración GPT-4

#### Prompt Templates

**Template para Generación de Fuente Periodística (Beginner)**:
```typescript
const NEWSPAPER_PROMPT_BEGINNER = `
Eres un periodista parisino del año 1903 escribiendo para "Le Petit Journal".
Escribe un artículo de 400 palabras sobre el reciente Premio Nobel de Física otorgado a Pierre y Marie Curie.

CONTEXTO HISTÓRICO:
- Fecha: Diciembre 1903
- Marie Curie es la primera mujer en ganar un Premio Nobel
- Prejuicios de género eran comunes en prensa de la época
- Tendencia a minimizar contribuciones femeninas a la ciencia

INSTRUCCIONES:
1. Escribe en estilo periodístico sensacionalista de principios del siglo XX
2. Incluye EXACTAMENTE 2 sesgos evidentes:
   - Sesgo de género: Minimiza contribuciones de Marie, exagera las de Pierre
   - Sensacionalismo: Lenguaje dramático sobre "sustancias misteriosas" y "peligros desconocidos"
3. Usa vocabulario accesible para estudiantes de 10-12 años
4. Incluye: titular impactante, firma de periodista, fecha de publicación
5. Mezcla hechos reales con lenguaje sesgado
6. NO indiques explícitamente que hay sesgos (deben ser detectables pero sutiles)

FORMATO:
---
LE PETIT JOURNAL - [Fecha]
[Titular impactante]
Por [Nombre periodista]

[Cuerpo del artículo...]
---

HECHOS REALES A INCLUIR:
- Descubrimiento del Radio y Polonio
- Premio Nobel compartido con Henri Becquerel
- Años de investigación en laboratorio precario
- Contribución al entendimiento de la radiactividad
`;

const LETTER_PROMPT_ADVANCED = `
Eres un científico varón colega de Pierre Curie en la Sorbonne, París, 1898.
Escribe una carta personal de 600 palabras a un amigo describiendo los experimentos con sustancias radioactivas.

CONTEXTO HISTÓRICO:
- Academia científica dominada por hombres
- Marie Curie trabaja sin salario oficial, en laboratorio improvisado
- Prejuicios: mujeres consideradas asistentes, no investigadoras principales
- Nacionalismo: Marie es polaca en Francia, contexto de tensiones franco-prusianas

INSTRUCCIONES:
1. Escribe en estilo epistolar íntimo del siglo XIX
2. Incluye EXACTAMENTE 3 sesgos sutiles:
   - Género: Referirse a Marie como "la esposa de Pierre" o "su asistente"
   - Nacionalismo: Comentarios sobre su origen extranjero
   - Clasismo: Menciones a condiciones de trabajo inapropiadas para una "dama"
3. Vocabulario más complejo para estudiantes avanzados
4. Incluye: fecha, lugar, saludo, firma
5. Mezcla admiración genuina con prejuicios inconscientes de la época
6. Lenguaje técnico básico sobre radiactividad

FORMATO:
París, [fecha]

Estimado [nombre],

[Cuerpo de la carta...]

Tu amigo,
[Firma]
`;
```

**Template para Validación de Análisis del Estudiante**:
```typescript
const VALIDATION_PROMPT = `
Eres un experto historiador y educador especializado en alfabetización crítica y análisis de fuentes.
Evalúa el análisis crítico que un estudiante de ${targetAge} años ha realizado sobre una fuente histórica.

FUENTE ORIGINAL:
${sourceContent}

SESGOS REALES INTENCIONADOS EN LA FUENTE:
${JSON.stringify(realBiases, null, 2)}

ANÁLISIS DEL ESTUDIANTE:
Dimensiones evaluadas:
- Credibilidad: ${dimensions.credibility}/5
- Sesgo: ${dimensions.bias}/5
- Calidad de Evidencia: ${dimensions.evidenceQuality}/5
- Autoridad del Autor: ${dimensions.authorAuthority}/5
- Contexto Histórico: ${dimensions.historicalContext}/5
- Propósito: ${dimensions.documentPurpose}

Sesgos identificados por el estudiante:
${JSON.stringify(identifiedBiases, null, 2)}

TAREAS:
1. Evalúa la PRECISIÓN de detección de sesgos:
   - ¿Cuántos sesgos reales detectó correctamente?
   - ¿Hay falsos positivos (marcó como sesgo algo que no lo es)?
   - ¿Hay falsos negativos (sesgos reales que no detectó)?

2. Evalúa la CALIDAD de las evaluaciones de dimensiones:
   - ¿Qué tan cercanas están a una evaluación experta?
   - ¿El estudiante entiende cada dimensión?

3. Evalúa PROFUNDIDAD de pensamiento crítico:
   - ¿Considera contexto histórico?
   - ¿Identifica propósito del autor?
   - ¿Evalúa calidad de evidencia presentada?

4. Proporciona FEEDBACK PEDAGÓGICO:
   - Fortalezas específicas del análisis
   - Áreas de mejora concretas
   - Sugerencias educativas adaptadas a la edad
   - Explicación de cada sesgo real y por qué es problemático

FORMATO DE RESPUESTA (JSON estricto):
{
  "detectedBiases": [
    {
      "type": "gender|nationalism|classism|sensationalism|anachronism|glorification|demonization",
      "location": {"start": number, "end": number},
      "severity": "subtle|moderate|obvious",
      "explanation": "Explicación pedagógica clara para estudiante de ${targetAge} años",
      "studentDetected": boolean
    }
  ],
  "dimensionFeedback": {
    "credibility": {"score": 1-5, "reasoning": "string"},
    "bias": {"score": 1-5, "reasoning": "string"},
    "evidenceQuality": {"score": 1-5, "reasoning": "string"},
    "authorAuthority": {"score": 1-5, "reasoning": "string"},
    "historicalContext": {"score": 1-5, "reasoning": "string"},
    "documentPurpose": {"assessment": "string", "reasoning": "string"}
  },
  "criticalThinkingQuality": {
    "depth": 0-1,
    "contextualAwareness": 0-1,
    "evidenceEvaluation": 0-1,
    "overall": 0-1
  },
  "strengths": ["string"],
  "areasForImprovement": ["string"],
  "missedBiases": [
    {"type": "string", "location": "string", "whyImportant": "string"}
  ],
  "falsePositives": [
    {"location": "string", "whyNotBias": "string"}
  ],
  "pedagogicalSuggestions": ["string"]
}

IMPORTANTE:
- Sé específico y educativo
- Usa lenguaje apropiado para edad del estudiante
- Balancea crítica constructiva con reconocimiento de logros
- Proporciona ejemplos concretos del texto
`;
```

#### Configuración OpenAI

```typescript
// services/SourceEvaluationService.ts
import OpenAI from 'openai';

const openai = new OpenAI({
  apiKey: process.env.OPENAI_API_KEY,
  timeout: 15000, // 15 segundos
  maxRetries: 3,
});

interface GenerateSourceOptions {
  type: SourceType;
  difficulty: Difficulty;
  specificTopic?: string;
  biasTypes?: BiasType[];
  targetAge: number;
  wordCount?: number;
}

class SourceEvaluationService {

  async generateHistoricalSource(options: GenerateSourceOptions): Promise<HistoricalSource> {
    const cacheKey = this.generateCacheKey(options);

    // Verificar cache en Redis
    const cached = await this.redis.get(cacheKey);
    if (cached) {
      return JSON.parse(cached);
    }

    // Construir prompt según tipo y dificultad
    const prompt = this.buildGenerationPrompt(options);

    try {
      const completion = await openai.chat.completions.create({
        model: 'gpt-4-turbo-preview',
        messages: [
          {
            role: 'system',
            content: 'Eres un historiador experto especializado en la vida de Marie Curie y el contexto histórico de la Belle Époque y principios del siglo XX. Generas fuentes históricas educativas con sesgos controlados para enseñar pensamiento crítico.'
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.8, // Creatividad moderada para variedad
        max_tokens: 1500,
        presence_penalty: 0.3, // Evitar repetición
        frequency_penalty: 0.3,
      });

      const generatedText = completion.choices[0].message.content;

      // Parsear y estructurar la fuente generada
      const source = this.parseGeneratedSource(generatedText, options);

      // Guardar en PostgreSQL
      const savedSource = await this.db.historicalSources.create({
        data: source
      });

      // Guardar en cache Redis (30 días)
      await this.redis.setex(
        cacheKey,
        30 * 24 * 60 * 60, // 30 días en segundos
        JSON.stringify(savedSource)
      );

      // Log para monitoreo de costos
      await this.logAPIUsage({
        operation: 'generate_source',
        model: 'gpt-4-turbo-preview',
        tokens: completion.usage?.total_tokens || 0,
        cost: this.calculateCost(completion.usage?.total_tokens || 0),
      });

      return savedSource;

    } catch (error) {
      console.error('Error generating source with GPT-4:', error);

      // Fallback: obtener fuente pre-generada de la base de datos
      return this.getFallbackSource(options);
    }
  }

  async validateStudentAnalysis(
    sourceId: string,
    evaluation: SourceEvaluationRequest
  ): Promise<GPT4ValidationResult> {

    // Obtener fuente original con sesgos reales
    const source = await this.db.historicalSources.findUnique({
      where: { id: sourceId }
    });

    if (!source) {
      throw new Error('Source not found');
    }

    // Construir prompt de validación
    const prompt = this.buildValidationPrompt(source, evaluation);

    try {
      const completion = await openai.chat.completions.create({
        model: 'gpt-4-turbo-preview',
        messages: [
          {
            role: 'system',
            content: 'Eres un experto educador en pensamiento crítico y alfabetización mediática. Evalúas el análisis de fuentes históricas realizado por estudiantes, proporcionando feedback pedagógico constructivo y preciso.'
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.3, // Baja temperatura para evaluación consistente
        max_tokens: 2000,
        response_format: { type: 'json_object' }, // Forzar respuesta JSON
      });

      const validationResult = JSON.parse(
        completion.choices[0].message.content || '{}'
      ) as GPT4ValidationResult;

      // Log de auditoría
      await this.logAPIUsage({
        operation: 'validate_analysis',
        model: 'gpt-4-turbo-preview',
        tokens: completion.usage?.total_tokens || 0,
        cost: this.calculateCost(completion.usage?.total_tokens || 0),
      });

      return validationResult;

    } catch (error) {
      console.error('Error validating with GPT-4:', error);

      // Fallback: validación local basada en reglas
      return this.localValidation(source, evaluation);
    }
  }

  private buildGenerationPrompt(options: GenerateSourceOptions): string {
    // Seleccionar template según tipo de fuente
    const templates = {
      newspaper: options.difficulty === 'beginner'
        ? NEWSPAPER_PROMPT_BEGINNER
        : NEWSPAPER_PROMPT_ADVANCED,
      personal_letter: LETTER_PROMPT_ADVANCED,
      scientific_publication: SCIENTIFIC_PROMPT,
      oral_testimony: TESTIMONY_PROMPT,
    };

    let prompt = templates[options.type];

    // Personalizar con tema específico si se proporciona
    if (options.specificTopic) {
      prompt += `\n\nENFOQUE ESPECÍFICO: ${options.specificTopic}`;
    }

    // Personalizar sesgos si se especifican
    if (options.biasTypes && options.biasTypes.length > 0) {
      prompt += `\n\nSESGOS REQUERIDOS: ${options.biasTypes.join(', ')}`;
    }

    return prompt;
  }

  private buildValidationPrompt(
    source: HistoricalSource,
    evaluation: SourceEvaluationRequest
  ): string {
    return VALIDATION_PROMPT
      .replace('${targetAge}', evaluation.targetAge.toString())
      .replace('${sourceContent}', source.content)
      .replace('${JSON.stringify(realBiases, null, 2)}', JSON.stringify(source.biases, null, 2))
      .replace('${dimensions.credibility}', evaluation.dimensions.credibility.toString())
      .replace('${dimensions.bias}', evaluation.dimensions.bias.toString())
      .replace('${dimensions.evidenceQuality}', evaluation.dimensions.evidenceQuality.toString())
      .replace('${dimensions.authorAuthority}', evaluation.dimensions.authorAuthority.toString())
      .replace('${dimensions.historicalContext}', evaluation.dimensions.historicalContext.toString())
      .replace('${dimensions.documentPurpose}', evaluation.dimensions.documentPurpose)
      .replace('${JSON.stringify(identifiedBiases, null, 2)}', JSON.stringify(evaluation.identifiedBiases, null, 2));
  }

  private calculateCost(tokens: number): number {
    // Precios aproximados GPT-4 Turbo (a verificar con precios actuales)
    const COST_PER_1K_TOKENS = 0.01; // $0.01 por 1K tokens input
    return (tokens / 1000) * COST_PER_1K_TOKENS;
  }

  private async localValidation(
    source: HistoricalSource,
    evaluation: SourceEvaluationRequest
  ): Promise<GPT4ValidationResult> {
    // Validación basada en reglas cuando GPT-4 no está disponible
    // Compara sesgos identificados por estudiante con sesgos reales en source.biases

    const realBiases = source.biases;
    const studentBiases = evaluation.identifiedBiases;

    const truePositives = studentBiases.filter(sb =>
      realBiases.some(rb =>
        this.overlaps(sb.position, rb.location) &&
        sb.category === rb.type
      )
    );

    const falsePositives = studentBiases.filter(sb =>
      !realBiases.some(rb => this.overlaps(sb.position, rb.location))
    );

    const falseNegatives = realBiases.filter(rb =>
      !studentBiases.some(sb => this.overlaps(sb.position, rb.location))
    );

    return {
      detectedBiases: realBiases.map(rb => ({
        type: rb.type,
        location: { start: rb.location.start, end: rb.location.end },
        severity: rb.severity,
        explanation: rb.description,
        studentDetected: studentBiases.some(sb => this.overlaps(sb.position, rb.location))
      })),
      dimensionFeedback: this.generateBasicDimensionFeedback(evaluation.dimensions),
      criticalThinkingQuality: {
        depth: truePositives.length / realBiases.length,
        contextualAwareness: 0.5, // Valor por defecto
        evidenceEvaluation: 0.5,
        overall: truePositives.length / realBiases.length
      },
      strengths: truePositives.length > 0
        ? [`Detectaste correctamente ${truePositives.length} sesgo(s)`]
        : [],
      areasForImprovement: falseNegatives.length > 0
        ? [`Considera revisar más detenidamente ciertos pasajes`]
        : [],
      missedBiases: falseNegatives.map(fn => ({
        type: fn.type,
        location: `Párrafo ${fn.location.paragraph}`,
        whyImportant: fn.description
      })),
      falsePositives: falsePositives.map(fp => ({
        location: `Posición ${fp.position.start}-${fp.position.end}`,
        whyNotBias: 'Este fragmento no contiene sesgo según análisis de referencia'
      })),
      pedagogicalSuggestions: [
        'Practica identificar lenguaje emocional vs objetivo',
        'Considera el contexto histórico de la época'
      ]
    };
  }

  private overlaps(
    pos1: { start: number; end: number },
    pos2: { start: number; end: number }
  ): boolean {
    return !(pos1.end < pos2.start || pos2.end < pos1.start);
  }
}

export default new SourceEvaluationService();
```

### Componente React Principal

```tsx
// components/educational/SourceEvaluation.tsx
import React, { useState, useEffect, useCallback } from 'react';
import { useParams } from 'react-router-dom';
import Lexical from '@lexical/react/LexicalComposer';
import { HighlightPlugin } from './plugins/HighlightPlugin';
import DimensionSlider from './DimensionSlider';
import BiasMarker from './BiasMarker';
import ComparisonMatrix from './ComparisonMatrix';
import FeedbackPanel from './FeedbackPanel';
import { useSourceEvaluation } from '@/hooks/useSourceEvaluation';
import { useTimer } from '@/hooks/useTimer';
import { useGamification } from '@/hooks/useGamification';

interface SourceEvaluationProps {
  sourceId?: string;
  difficulty?: 'beginner' | 'intermediate' | 'advanced';
}

export const SourceEvaluation: React.FC<SourceEvaluationProps> = ({
  sourceId: propSourceId,
  difficulty = 'beginner'
}) => {
  const { sourceId: paramSourceId } = useParams<{ sourceId: string }>();
  const sourceId = propSourceId || paramSourceId;

  const [source, setSource] = useState<HistoricalSource | null>(null);
  const [dimensions, setDimensions] = useState({
    credibility: 3,
    bias: 3,
    evidenceQuality: 3,
    authorAuthority: 3,
    historicalContext: 3,
    documentPurpose: 'inform' as const
  });
  const [identifiedBiases, setIdentifiedBiases] = useState<IdentifiedBias[]>([]);
  const [isValidating, setIsValidating] = useState(false);
  const [validationResult, setValidationResult] = useState<SourceEvaluationResponse | null>(null);

  const {
    generateSource,
    validateAnalysis,
    loading,
    error
  } = useSourceEvaluation();

  const { timeElapsed, isRunning, startTimer, stopTimer } = useTimer();
  const { awardCoins, unlockAchievement } = useGamification();

  // Cargar o generar fuente al montar
  useEffect(() => {
    const loadSource = async () => {
      if (sourceId) {
        // Cargar fuente existente
        const fetchedSource = await fetch(`/api/educational/sources/${sourceId}`).then(r => r.json());
        setSource(fetchedSource);
      } else {
        // Generar nueva fuente
        const newSource = await generateSource({
          type: 'newspaper', // Rotar entre tipos
          difficulty,
          targetAge: 11
        });
        setSource(newSource);
      }
      startTimer();
    };

    loadSource();
  }, [sourceId, difficulty]);

  const handleDimensionChange = useCallback((dimension: string, value: number) => {
    setDimensions(prev => ({ ...prev, [dimension]: value }));
  }, []);

  const handleBiasIdentified = useCallback((bias: IdentifiedBias) => {
    setIdentifiedBiases(prev => [...prev, bias]);
  }, []);

  const handleBiasRemoved = useCallback((biasId: string) => {
    setIdentifiedBiases(prev => prev.filter(b => b.id !== biasId));
  }, []);

  const handleValidate = async () => {
    if (!source) return;

    stopTimer();
    setIsValidating(true);

    try {
      const result = await validateAnalysis(source.id, {
        dimensions,
        identifiedBiases,
        completionTimeSeconds: timeElapsed
      });

      setValidationResult(result);

      // Actualizar gamificación
      await awardCoins(result.mlCoinsAwarded);

      // Verificar logros
      if (result.achievements) {
        for (const achievement of result.achievements) {
          await unlockAchievement(achievement.id);
        }
      }

    } catch (err) {
      console.error('Validation error:', err);
    } finally {
      setIsValidating(false);
    }
  };

  const canValidate = identifiedBiases.length >= 2 && timeElapsed > 60; // Mínimo 2 sesgos y 1 minuto

  if (!source) {
    return (
      <div className="flex items-center justify-center min-h-screen">
        <div className="animate-spin rounded-full h-16 w-16 border-t-2 border-b-2 border-maya-blue"></div>
      </div>
    );
  }

  return (
    <div className="container mx-auto px-4 py-8 max-w-7xl">
      {/* Header */}
      <div className="mb-6">
        <div className="flex justify-between items-center">
          <div>
            <h1 className="text-3xl font-bold text-gray-900 dark:text-gray-100">
              Evaluación de Fuentes Históricas
            </h1>
            <p className="text-gray-600 dark:text-gray-400 mt-2">
              Analiza críticamente este documento sobre Marie Curie
            </p>
          </div>
          <div className="flex items-center gap-4">
            <div className="text-right">
              <div className="text-sm text-gray-500">Tiempo transcurrido</div>
              <div className="text-2xl font-mono font-bold text-maya-blue">
                {Math.floor(timeElapsed / 60)}:{(timeElapsed % 60).toString().padStart(2, '0')}
              </div>
            </div>
            <div className="px-4 py-2 bg-maya-gold rounded-lg">
              <div className="text-sm text-gray-700">Dificultad</div>
              <div className="text-lg font-bold capitalize">{source.difficulty}</div>
            </div>
          </div>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        {/* Panel izquierdo: Documento fuente */}
        <div className="space-y-4">
          <div className="bg-white dark:bg-gray-800 rounded-lg shadow-md p-6">
            <SourceDocument
              source={source}
              identifiedBiases={identifiedBiases}
              onBiasIdentified={handleBiasIdentified}
              onBiasRemoved={handleBiasRemoved}
            />
          </div>

          {/* Contador de sesgos identificados */}
          <div className="bg-maya-blue/10 rounded-lg p-4">
            <div className="flex items-center justify-between">
              <span className="text-sm font-medium">Sesgos identificados</span>
              <span className="text-2xl font-bold text-maya-blue">
                {identifiedBiases.length}
              </span>
            </div>
            <div className="mt-2 flex flex-wrap gap-2">
              {identifiedBiases.map(bias => (
                <span
                  key={bias.id}
                  className="px-2 py-1 bg-maya-red/20 text-maya-red text-xs rounded"
                >
                  {bias.category}
                </span>
              ))}
            </div>
          </div>
        </div>

        {/* Panel derecho: Herramientas de análisis */}
        <div className="space-y-4">
          {/* Análisis dimensional */}
          <div className="bg-white dark:bg-gray-800 rounded-lg shadow-md p-6">
            <h3 className="text-xl font-bold mb-4">Análisis Multidimensional</h3>

            <DimensionSlider
              label="Credibilidad"
              value={dimensions.credibility}
              onChange={(val) => handleDimensionChange('credibility', val)}
              tooltip="¿Qué tan confiable es esta fuente?"
              min={1}
              max={5}
            />

            <DimensionSlider
              label="Sesgo"
              value={dimensions.bias}
              onChange={(val) => handleDimensionChange('bias', val)}
              tooltip="¿Cuánto sesgo contiene? (5 = sin sesgo)"
              min={1}
              max={5}
              inverted
            />

            <DimensionSlider
              label="Calidad de Evidencia"
              value={dimensions.evidenceQuality}
              onChange={(val) => handleDimensionChange('evidenceQuality', val)}
              tooltip="¿Qué tan sólidos son los datos presentados?"
              min={1}
              max={5}
            />

            <DimensionSlider
              label="Autoridad del Autor"
              value={dimensions.authorAuthority}
              onChange={(val) => handleDimensionChange('authorAuthority', val)}
              tooltip="¿El autor es experto en el tema?"
              min={1}
              max={5}
            />

            <DimensionSlider
              label="Contexto Histórico"
              value={dimensions.historicalContext}
              onChange={(val) => handleDimensionChange('historicalContext', val)}
              tooltip="¿La fuente es apropiada a su época?"
              min={1}
              max={5}
            />

            <div className="mt-4">
              <label className="block text-sm font-medium mb-2">
                Propósito del Documento
              </label>
              <select
                value={dimensions.documentPurpose}
                onChange={(e) => handleDimensionChange('documentPurpose', e.target.value)}
                className="w-full px-3 py-2 border border-gray-300 rounded-md"
              >
                <option value="inform">Informar</option>
                <option value="persuade">Persuadir</option>
                <option value="entertain">Entretener</option>
                <option value="propaganda">Propaganda</option>
                <option value="educate">Educar</option>
              </select>
            </div>
          </div>

          {/* Botón de validación */}
          <button
            onClick={handleValidate}
            disabled={!canValidate || isValidating}
            className={`w-full py-4 px-6 rounded-lg font-bold text-white transition-all ${
              canValidate && !isValidating
                ? 'bg-maya-green hover:bg-maya-green/90 hover:scale-105'
                : 'bg-gray-400 cursor-not-allowed'
            }`}
          >
            {isValidating ? (
              <span className="flex items-center justify-center gap-2">
                <svg className="animate-spin h-5 w-5" viewBox="0 0 24 24">
                  <circle className="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" strokeWidth="4" fill="none" />
                  <path className="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z" />
                </svg>
                Validando con IA...
              </span>
            ) : (
              'Validar Análisis'
            )}
          </button>

          {!canValidate && (
            <p className="text-sm text-center text-gray-500">
              {identifiedBiases.length < 2 && 'Identifica al menos 2 sesgos '}
              {timeElapsed < 60 && 'Toma al menos 1 minuto para analizar'}
            </p>
          )}
        </div>
      </div>

      {/* Panel de resultados y feedback */}
      {validationResult && (
        <div className="mt-8">
          <FeedbackPanel
            result={validationResult}
            source={source}
          />
        </div>
      )}
    </div>
  );
};

export default SourceEvaluation;
```

### API Endpoints

```typescript
// routes/sourceEvaluation.routes.ts
import express from 'express';
import { authMiddleware } from '@/middleware/auth';
import { rateLimitMiddleware } from '@/middleware/rateLimit';
import SourceEvaluationController from '@/controllers/SourceEvaluationController';

const router = express.Router();

// Generar nueva fuente histórica
router.post(
  '/sources/generate',
  authMiddleware,
  rateLimitMiddleware({ max: 10, windowMs: 60 * 60 * 1000 }), // 10/hora
  SourceEvaluationController.generateSource
);

// Obtener fuente existente
router.get(
  '/sources/:id',
  authMiddleware,
  SourceEvaluationController.getSource
);

// Validar análisis del estudiante
router.post(
  '/sources/evaluate',
  authMiddleware,
  rateLimitMiddleware({ max: 30, windowMs: 60 * 60 * 1000 }), // 30/hora
  SourceEvaluationController.evaluateAnalysis
);

// Obtener historial de evaluaciones
router.get(
  '/sources/history',
  authMiddleware,
  SourceEvaluationController.getHistory
);

// Obtener analíticas de progreso
router.get(
  '/sources/analytics',
  authMiddleware,
  SourceEvaluationController.getAnalytics
);

// Obtener fuentes de comparación
router.get(
  '/sources/:id/comparative',
  authMiddleware,
  SourceEvaluationController.getComparativeSources
);

export default router;
```

### Wireframe ASCII

```
┌─────────────────────────────────────────────────────────────────────────────┐
│ EVALUACIÓN DE FUENTES HISTÓRICAS                    [⏱️ 12:34] [⭐ Medio]  │
│ Analiza críticamente este documento sobre Marie Curie                       │
├──────────────────────────────────┬──────────────────────────────────────────┤
│                                  │                                          │
│  📰 LE PETIT JOURNAL             │  📊 ANÁLISIS MULTIDIMENSIONAL            │
│  París, 10 de diciembre de 1903  │                                          │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │  Credibilidad              ●────○  3/5  │
│                                  │  [?] ¿Qué tan confiable es esta fuente?  │
│  ¡TRIUNFO FRANCÉS EN ESTOCOLMO!  │                                          │
│  Por Jean-Baptiste Moreau        │  Sesgo                     ●────○  2/5  │
│                                  │  [?] ¿Cuánto sesgo contiene?             │
│  El prestigioso científico       │                                          │
│  francés Pierre Curie, junto     │  Calidad de Evidencia      ──●──○  4/5  │
│  con su [asistente polaca],      │  [?] ¿Qué tan sólidos son los datos?     │
│  Marie, ha sido galardonado...   │                                          │
│           ╰─────────╯            │  Autoridad del Autor       ──●──○  3/5  │
│                ↑ Sesgo: género   │  [?] ¿El autor es experto?               │
│                                  │                                          │
│  ...años de [brillante trabajo]  │  Contexto Histórico        ────●○  4/5  │
│  del Dr. Curie en el laboratorio │  [?] ¿Es apropiada a su época?           │
│  de la Sorbonne, donde su        │                                          │
│  [devotada esposa] le asistía    │  Propósito del Documento                 │
│  en las arduas tareas...         │  [▼ Informar ─────────────────]         │
│      ╰──────────╯                │      • Persuadir                         │
│         ↑ Sesgo: género          │      • Propaganda                        │
│                                  │      • Educar                            │
│  [📌 Marcar sesgo] [💬 Nota]     │                                          │
│                                  │  ┌────────────────────────────────────┐  │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │  │ 🎯 Sesgos identificados: 2        │  │
│                                  │  │                                    │  │
│  👁️ SESGOS DETECTADOS            │  │ • Género (x2)                     │  │
│  ┌─────────────────────────────┐ │  │ • Minimiza contribuciones Marie   │  │
│  │ 1. "asistente polaca"       │ │  └────────────────────────────────────┘  │
│  │    Tipo: Sesgo de género    │ │                                          │
│  │    Confianza: Alta          │ │  ┌────────────────────────────────────┐  │
│  │    Nota: Minimiza rol Marie │ │  │ [✓] Análisis completo             │  │
│  │    [✏️ Editar] [🗑️ Eliminar] │ │  │ [✓] 2+ sesgos identificados       │  │
│  └─────────────────────────────┘ │  │ [✓] Tiempo > 1 minuto             │  │
│  ┌─────────────────────────────┐ │  └────────────────────────────────────┘  │
│  │ 2. "devotada esposa"        │ │                                          │
│  │    Tipo: Sesgo de género    │ │  ┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓  │
│  │    Confianza: Alta          │ │  ┃  🤖 Validar Análisis con IA     ┃  │
│  │    Nota: Rol doméstico      │ │  ┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛  │
│  │    [✏️ Editar] [🗑️ Eliminar] │ │                                          │
│  └─────────────────────────────┘ │                                          │
│                                  │                                          │
├──────────────────────────────────┴──────────────────────────────────────────┤
│ 📚 COMPARACIÓN DE FUENTES                                                   │
│ ┌──────────────────┬──────────────────┬──────────────────┐                 │
│ │ Fuente Principal │ Fuente 2         │ Fuente 3         │                 │
│ ├──────────────────┼──────────────────┼──────────────────┤                 │
│ │ Le Petit Journal │ Carta Langevin   │ Nature (journal) │                 │
│ │ Periodista       │ Colega científico│ Publicación      │                 │
│ │ Tono: Dramático  │ Tono: Admirativo │ Tono: Objetivo   │                 │
│ │ ⚠️ Sesgo alto    │ ✓ Neutral        │ ✓ Confiable      │                 │
│ └──────────────────┴──────────────────┴──────────────────┘                 │
│                                                                             │
│ ❓ ¿Cuál fuente es más confiable? [Fuente 3 - Nature ▼]                    │
│ 💬 Justificación: Es publicación científica revisada por pares...          │
└─────────────────────────────────────────────────────────────────────────────┘

[DESPUÉS DE VALIDACIÓN]

┌─────────────────────────────────────────────────────────────────────────────┐
│ 🎉 RESULTADOS DE TU ANÁLISIS                                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ 💰 +42 ML COINS                                        🏆 Logro      │   │
│  │                                                        Desbloqueado  │   │
│  │ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │   │
│  │                                                                       │   │
│  │ Puntuación Base:           +15 ML                                    │   │
│  │ Sesgos Correctos (2):      +6 ML                                     │   │
│  │ Dimensiones Precisas (4):  +8 ML                                     │   │
│  │ Comparación Correcta:      +10 ML                                    │   │
│  │ Notas Explicativas:        +8 ML                                     │   │
│  │ Falsos Positivos (0):      +0 ML                                     │   │
│  │ Bonus Tiempo (< 15 min):   +5 ML                                     │   │
│  │                            ─────                                      │   │
│  │ TOTAL:                     42 ML                                     │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  📊 PRECISIÓN DE TU ANÁLISIS                                                │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ Detección de Sesgos:       ████████████████████░░  85%               │   │
│  │ Categorización:            ███████████████████████  100%             │   │
│  │ Análisis Dimensional:      ███████████████████░░░  80%               │   │
│  │ Comparación de Fuentes:    ███████████████████████  100%             │   │
│  │                                                                       │   │
│  │ Precisión General:         ████████████████████░░  88%               │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  ✅ FORTALEZAS                                                              │
│  • Excelente detección del sesgo de género en "asistente polaca"           │
│  • Correcta identificación del propósito persuasivo del artículo            │
│  • Buena evaluación del contexto histórico de la época                      │
│                                                                             │
│  💡 ÁREAS DE MEJORA                                                         │
│  • Sesgo omitido: Nacionalismo en "TRIUNFO FRANCÉS" (título)               │
│  • Considera analizar más el lenguaje sensacionalista usado                 │
│                                                                             │
│  📚 RETROALIMENTACIÓN EDUCATIVA                                             │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │ El sesgo de género que detectaste es muy común en prensa de 1903.   │   │
│  │ Las palabras "asistente" y "devotada esposa" minimizan el rol de    │   │
│  │ Marie como científica independiente. En realidad, Marie fue la      │   │
│  │ investigadora principal del descubrimiento del Radio.                │   │
│  │                                                                       │   │
│  │ El título "TRIUNFO FRANCÉS" muestra sesgo nacionalista, ignorando   │   │
│  │ los orígenes polacos de Marie y su contribución individual.          │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│                                                                             │
│  🏆 LOGRO DESBLOQUEADO: "DETECTOR DE SESGOS"                                │
│  Has identificado correctamente 25 sesgos acumulados                        │
│  Bonus: +50 ML Coins                                                        │
│                                                                             │
│  [📈 Ver Analíticas] [🔄 Nueva Fuente] [🏠 Dashboard]                      │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Fórmula de Puntuación

```typescript
function calculateSourceEvaluationScore(
  identifiedBiases: IdentifiedBias[],
  realBiases: Bias[],
  dimensions: DimensionEvaluation,
  referenceDimensions: DimensionEvaluation,
  comparativeCorrect: boolean,
  completionTimeSeconds: number
): ScoreBreakdown {

  // 1. Calcular True Positives, False Positives, False Negatives
  const truePositives = identifiedBiases.filter(ib =>
    realBiases.some(rb =>
      overlaps(ib.position, rb.location) &&
      ib.category === rb.type
    )
  ).length;

  const falsePositives = identifiedBiases.filter(ib =>
    !realBiases.some(rb => overlaps(ib.position, rb.location))
  ).length;

  const falseNegatives = realBiases.filter(rb =>
    !identifiedBiases.some(ib => overlaps(ib.position, rb.location))
  ).length;

  // 2. Puntuación base
  const baseScore = 15; // ML Coins por completar

  // 3. Bonus por sesgos correctamente identificados
  const biasBonus = truePositives * 3; // 3 ML por cada sesgo correcto
  const maxBiasBonus = 24; // Máximo 8 sesgos × 3

  // 4. Bonus por dimensiones precisas
  // Contar dimensiones dentro de ±1 punto de referencia
  const dimensionAccuracy = [
    Math.abs(dimensions.credibility - referenceDimensions.credibility) <= 1,
    Math.abs(dimensions.bias - referenceDimensions.bias) <= 1,
    Math.abs(dimensions.evidenceQuality - referenceDimensions.evidenceQuality) <= 1,
    Math.abs(dimensions.authorAuthority - referenceDimensions.authorAuthority) <= 1,
    Math.abs(dimensions.historicalContext - referenceDimensions.historicalContext) <= 1,
    dimensions.documentPurpose === referenceDimensions.documentPurpose
  ].filter(Boolean).length;

  const dimensionBonus = dimensionAccuracy * 2; // 2 ML por dimensión precisa
  const maxDimensionBonus = 12; // 6 dimensiones × 2

  // 5. Bonus por comparación correcta de fuentes
  const comparisonBonus = comparativeCorrect ? 10 : 0;

  // 6. Bonus por profundidad (notas explicativas)
  const notesProvided = identifiedBiases.filter(ib => ib.explanation).length;
  const notesRatio = identifiedBiases.length > 0
    ? notesProvided / identifiedBiases.length
    : 0;
  const depthBonus = notesRatio >= 0.5 ? 8 : 0;

  // 7. Penalización por falsos positivos
  const falsePositivePenalty = falsePositives * -2;

  // 8. Bonus por tiempo
  const timeMinutes = completionTimeSeconds / 60;
  let timeBonus = 0;
  if (timeMinutes < 15 && truePositives >= 2) {
    timeBonus = 5;
  }

  // 9. Total
  const totalScore = Math.max(0,
    baseScore +
    Math.min(biasBonus, maxBiasBonus) +
    Math.min(dimensionBonus, maxDimensionBonus) +
    comparisonBonus +
    depthBonus +
    falsePositivePenalty +
    timeBonus
  );

  // 10. Cálculo de precisión
  const precision = realBiases.length > 0
    ? truePositives / realBiases.length
    : 0;

  const categoryAccuracy = truePositives > 0
    ? identifiedBiases.filter(ib =>
        realBiases.some(rb =>
          overlaps(ib.position, rb.location) && ib.category === rb.type
        )
      ).length / truePositives
    : 0;

  const dimensionPrecision = dimensionAccuracy / 6;

  const overallPrecision = (
    precision * 0.4 +           // 40% peso detección
    categoryAccuracy * 0.2 +    // 20% peso categorización
    dimensionPrecision * 0.4    // 40% peso análisis dimensional
  );

  return {
    totalScore,
    breakdown: {
      base: baseScore,
      biasDetection: Math.min(biasBonus, maxBiasBonus),
      dimensions: Math.min(dimensionBonus, maxDimensionBonus),
      comparison: comparisonBonus,
      depth: depthBonus,
      falsePositivePenalty,
      timeBonus
    },
    precision: {
      biasDetection: precision,
      falsePositives,
      falseNegatives,
      categoryAccuracy,
      dimensionAccuracy: dimensionPrecision,
      overall: overallPrecision
    }
  };
}
```

### Dependencias

```json
{
  "dependencies": {
    "openai": "^4.20.0",
    "lexical": "^0.12.0",
    "@lexical/react": "^0.12.0",
    "redis": "^4.6.0",
    "express-rate-limit": "^7.1.0"
  }
}
```

### Seguridad

- Rate limiting estricto para prevenir abuso de OpenAI API (10 generaciones/hora, 30 evaluaciones/hora por usuario)
- Sanitización de inputs antes de enviar a GPT-4 (máx 2000 caracteres)
- Validación de tokens JWT en todos los endpoints
- Logs de auditoría de todas las interacciones con OpenAI API
- Monitoreo de costos con alertas ($50/día threshold)
- Fallback a validación local si OpenAI API falla o excede presupuesto
- Cache agresivo en Redis (30 días) para reutilizar fuentes generadas de calidad
- Sanitización de respuestas de GPT-4 antes de mostrar a estudiantes

### Performance

- Generación de fuentes: < 8s en p95 (OpenAI API)
- Validación de análisis: < 5s en p90 (OpenAI API + procesamiento)
- Carga inicial de interfaz: < 2s
- Cache hit rate objetivo: > 40% para generación de fuentes
- Lazy loading de imágenes y componentes no críticos
- Paginación de historial (20 items por página)
- Índices PostgreSQL optimizados para queries de analíticas
- Debouncing de sliders de dimensiones (300ms) para reducir renders

---

## Riesgos y Mitigaciones

### Riesgo 1: Costos Elevados de OpenAI API
**Impacto**: Alto
**Probabilidad**: Media
**Mitigación**:
- Implementar cache agresivo de fuentes generadas (30 días)
- Rate limiting estricto (10 gen/hora por usuario)
- Monitoreo de costos en tiempo real con alertas
- Fallback a base de datos de fuentes pre-generadas
- Usar GPT-4 Turbo (más económico) en lugar de GPT-4

### Riesgo 2: Latencia de OpenAI API
**Impacto**: Medio
**Probabilidad**: Media
**Mitigación**:
- Timeout de 15 segundos con reintentos exponenciales
- Fallback inmediato a validación local si API falla
- Indicadores de progreso claros durante validación
- Cache de respuestas comunes de validación

### Riesgo 3: Calidad Variable de Fuentes Generadas
**Impacto**: Alto
**Probabilidad**: Baja
**Mitigación**:
- Prompts altamente específicos con ejemplos históricos reales
- Validación de calidad post-generación antes de mostrar a estudiantes
- Sistema de feedback para reportar fuentes de baja calidad
- Revisión humana periódica de fuentes generadas más usadas
- Base de datos de referencia histórica para validar precisión

### Riesgo 4: Complejidad para Estudiantes Jóvenes
**Impacto**: Alto
**Probabilidad**: Media
**Mitigación**:
- Tres niveles de dificultad claramente diferenciados
- Tooltips educativos en cada dimensión de análisis
- Tutorial interactivo en primera sesión
- Feedback pedagógico adaptado a edad del estudiante
- Ejemplos visuales de cada tipo de sesgo

---

## Notas de Implementación

1. **Prioridad de Desarrollo**: Comenzar por generación de fuentes de tipo "newspaper" (más sencillo) antes de "scientific_publication" (más complejo)

2. **Testing de Prompts GPT-4**: Dedicar Sprint 0.5 a iterar prompts con historiadores antes de implementación completa

3. **Contenido Inicial**: Poblar base de datos con 20 fuentes pre-generadas y validadas por expertos para garantizar calidad inicial

4. **Accesibilidad**: Sistema de highlight debe ser navegable por teclado (Tab, Enter para marcar, Shift+Tab para desmarcar)

5. **Internacionalización**: Preparar para futuro soporte multilingüe (fuentes en inglés/francés además de español)

6. **Integración con Módulos Previos**: Mostrar badge de "Evaluación de Fuentes" solo después de completar al menos 3 mecánicas de Módulo 2 (Comprensión Inferencial)

---

**Creado**: 2025-10-28
**Última actualización**: 2025-10-28
**Autor**: Equipo GAMILIT - Módulo de Comprensión Crítica
**Revisores**: Equipo Pedagógico, Equipo de IA, Equipo Frontend
