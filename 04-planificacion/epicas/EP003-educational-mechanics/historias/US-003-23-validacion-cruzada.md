# US-003-23: Validación Cruzada

**ID**: US-003-23
**Título**: Cross-Reference Validation - Verificación de Información mediante Múltiples Fuentes
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 4 - Digital Reading
**Sprint**: Sprint 9
**Story Points**: 10
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante desarrollando habilidades de verificación de información
**Quiero** validar afirmaciones sobre Marie Curie comparando múltiples fuentes digitales, identificando contradicciones, corroborando hechos y determinando consenso informativo
**Para** desarrollar pensamiento crítico digital, capacidad de triangulación de información, y competencia en verificación de hechos esencial en la era de desinformación

---

## Valor de Negocio

Esta mecánica proporciona valor estratégico crítico al abordar:

- **Verificación de Hechos Sistemática**: Enseña metodología profesional de fact-checking utilizada por periodistas y investigadores, preparando a estudiantes para navegar ecosistema informativo complejo del siglo XXI
- **Triangulación de Información**: Los estudiantes aprenden a no confiar en una sola fuente, desarrollando hábito cognitivo de verificación cruzada esencial para combatir desinformación y fake news
- **Integración Tecnológica Educativa**: Combina IA generativa (GPT-4) para análisis de consistencia + Google Fact Check API para verificación externa, creando experiencia de aprendizaje imposible con métodos tradicionales
- **Alfabetización Mediática Avanzada**: Va más allá de evaluación de fuentes individuales (US-003-22) hacia análisis comparativo sofisticado, meta-cognición sobre construcción de conocimiento
- **Relevancia Curricular**: Alineado con estándares ISTE Critical Thinking, Common Core Reading Standards, y UNESCO Media and Information Literacy Framework
- **Diferenciación Competitiva**: Primera plataforma educativa K-12 que usa IA + APIs de verificación para enseñar triangulación de información con feedback adaptativo en tiempo real
- **Impacto Social**: Estudiantes desarrollan "inmunidad" cognitiva contra desinformación viral, reduciendo susceptibilidad a manipulación informativa

**ROI Educativo Esperado**: Mejora del 65% en capacidad de identificación de contradicciones entre fuentes, incremento del 70% en uso sistemático de verificación cruzada antes de aceptar información, y aumento del 50% en escepticismo constructivo hacia afirmaciones no verificadas. Reducción del 40% en compartir información falsa en redes sociales (medido por pre/post tests y seguimiento longitudinal).

---

## Criterios de Aceptación

### CA-01: Presentación de Afirmación Central y Fuentes Múltiples
**Given** que el estudiante accede a la mecánica de validación cruzada
**When** se carga la interfaz
**Then** el sistema debe:
- Presentar una afirmación central específica sobre Marie Curie (ej: "Marie Curie fue la primera mujer en ganar un Premio Nobel")
- Mostrar 4-5 fuentes digitales diferentes que abordan la misma afirmación
- Cada fuente debe tener formato diferente: artículo académico, artículo periodístico, entrada de enciclopedia, blog, video transcrito
- Incluir metadatos visibles para cada fuente: autor, fecha, tipo de publicación, URL, credibilidad aparente
- Presentar fuentes con niveles variables de confiabilidad: 2-3 fuentes confiables, 1-2 fuentes cuestionables
- Longitud apropiada: 200-400 palabras por fuente para análisis manejable
- Diseño visual que permita lectura simultánea: layout de columnas o pestañas navegables
- Indicador de complejidad de la tarea: nivel beginner (consenso claro), intermediate (algunas contradicciones), advanced (contradicciones sutiles)

### CA-02: Sistema de Extracción y Marcado de Afirmaciones Clave
**Given** que el estudiante lee múltiples fuentes
**When** identifica afirmaciones específicas para comparar
**Then** el sistema debe proporcionar herramientas de extracción:
- **Herramienta de Highlight Multi-fuente**: Permitir marcar texto en cualquier fuente con colores diferenciados por fuente
- **Biblioteca de Afirmaciones**: Área donde arrastrar fragmentos destacados
- **Categorización Automática**: Sistema sugiere categorías temáticas (fechas, logros, contexto personal, impacto científico)
- **Comparación Visual**: Vista de tabla comparativa con afirmaciones de cada fuente en columnas
- Permitir marcar mínimo 3 afirmaciones clave, máximo 10
- Sistema de etiquetado: Hecho verificable / Opinión / Interpretación / Afirmación ambigua
- Capacidad de añadir notas por afirmación (100 caracteres): "Esta fecha contradice Fuente 2"

### CA-03: Matriz de Consistencia y Contradicciones
**Given** que el estudiante ha extraído afirmaciones de múltiples fuentes
**When** compara información entre fuentes
**Then** el sistema debe proporcionar matriz de análisis:
- **Vista de Tabla Comparativa**:
  - Filas: Afirmaciones/hechos específicos
  - Columnas: Fuentes (Fuente A, B, C, D, E)
  - Celdas: Qué dice cada fuente sobre cada afirmación
- **Sistema de Codificación de Consistencia**:
  - Verde: Todas las fuentes coinciden (consenso)
  - Amarillo: Mayoría coincide, una difiere (discrepancia menor)
  - Naranja: Fuentes divididas 50/50 (controversia)
  - Rojo: Contradicción directa (información incompatible)
  - Gris: Fuente no menciona ese aspecto (silencio informativo)
- **Identificación de Patrones**:
  - Resaltar automáticamente contradicciones detectadas
  - Sugerir qué comparaciones son más críticas
  - Indicador de nivel de consenso general: 0-100%
- **Herramienta de Anotación**: Permitir añadir comentarios sobre cada celda
- Exportar matriz a formato imprimible/compartible

### CA-04: Herramienta de Triangulación de Información
**Given** que el estudiante ha identificado contradicciones
**When** analiza qué fuentes son más confiables
**Then** el sistema debe proporcionar marco de triangulación:
- **Análisis de Credibilidad por Fuente**:
  - Aplicar criterios CRAAP (de US-003-22) a cada fuente
  - Visualización de radar chart comparando credibilidad de fuentes
  - Código de colores: alta credibilidad (verde), media (amarillo), baja (rojo)
- **Análisis de Consenso**:
  - ¿Cuántas fuentes confiables coinciden en una afirmación?
  - ¿Qué afirmación tiene mayor respaldo de fuentes creíbles?
  - Visualización de "peso de evidencia": barras proporcionales al número y credibilidad de fuentes que apoyan
- **Resolución de Contradicciones**:
  - Para cada contradicción identificada, el estudiante debe:
    1. Identificar qué fuentes difieren
    2. Evaluar credibilidad relativa de cada fuente en conflicto
    3. Determinar cuál versión es más probable que sea correcta
    4. Justificar decisión (150-200 caracteres)
- **Clasificación de Afirmaciones**:
  - Definitivamente verdadera (consenso de fuentes confiables)
  - Probablemente verdadera (mayoría de fuentes confiables coinciden)
  - Incierta (información insuficiente o contradicciones no resolubles)
  - Probablemente falsa (contradicha por fuentes confiables)
  - Definitivamente falsa (desmentida por múltiples fuentes confiables)

### CA-05: Integración con Google Fact Check API
**Given** que el estudiante ha identificado afirmaciones clave
**When** necesita verificación externa adicional
**Then** el sistema debe:
- Proporcionar botón "Verificar con Google Fact Check" para cada afirmación
- Enviar afirmación a Google Fact Check Tools API
- Mostrar resultados de fact-checking profesionales:
  - Organizaciones que han verificado la afirmación
  - Calificación de veracidad (Verdadero/Falso/Parcialmente verdadero/Engañoso)
  - Enlaces a artículos completos de fact-checking
  - Fecha de verificación
- Integrar resultados en matriz de consistencia como "columna de referencia externa"
- Permitir comparar análisis del estudiante con fact-checkers profesionales
- Indicar nivel de confianza de la verificación (basado en número y prestigio de fact-checkers)
- Manejar casos donde no hay fact-checking disponible: mostrar mensaje educativo sobre limitaciones
- Rate limiting: 5 verificaciones por sesión para gestionar costos de API

### CA-06: Análisis de Silencios y Omisiones Informativas
**Given** que el estudiante compara fuentes
**When** identifica qué información está presente o ausente en cada fuente
**Then** el sistema debe proporcionar herramienta de análisis de omisiones:
- **Mapa de Cobertura**:
  - Visualización de qué aspectos del tema cubre cada fuente
  - Identificar información presente solo en una fuente (riesgo: información no corroborada)
  - Identificar información consistentemente omitida (pregunta: ¿por qué todas las fuentes omiten esto?)
- **Preguntas Guía**:
  - ¿Qué información crítica falta en algunas fuentes?
  - ¿Por qué una fuente podría omitir cierta información? (sesgo, error, irrelevancia)
  - ¿Las omisiones siguen un patrón que indica sesgo sistemático?
- **Evaluación de Completitud**:
  - El estudiante evalúa completitud de cada fuente (escala 1-5)
  - Identifica qué fuente proporciona cobertura más comprehensiva
- **Reporte de Hallazgos**: Campo de texto para documentar patrones de omisión observados

### CA-07: Validación con GPT-4 de Análisis Comparativo
**Given** que el estudiante completa su análisis de validación cruzada
**When** presiona "Validar Análisis con IA"
**Then** el sistema debe:
- Enviar a GPT-4: fuentes originales, matriz de consistencia del estudiante, contradicciones identificadas, resoluciones propuestas
- Recibir análisis experto de GPT-4 sobre:
  - Precisión en identificación de contradicciones (¿encontró las contradicciones reales?)
  - Calidad de la triangulación (¿evaluó correctamente qué fuentes son más confiables?)
  - Resolución correcta de contradicciones (¿determinó correctamente qué versión es más probable?)
  - Análisis de omisiones (¿identificó patrones significativos de información faltante?)
  - Sofisticación del pensamiento crítico (0-100%)
- Proporcionar evaluación experta de cada afirmación clasificada por el estudiante
- Calcular porcentaje de coincidencia entre análisis del estudiante y análisis experto (0-100%)
- Identificar contradicciones críticas que el estudiante omitió
- Identificar falsos positivos (contradicciones percibidas que no son reales)
- Validación debe completarse en < 8 segundos en 90% de casos
- En caso de fallo de API, aplicar validación contra rubrica predefinida de patrones comunes

### CA-08: Feedback Educativo Estructurado y Pedagógico
**Given** que GPT-4 ha validado el análisis del estudiante
**When** se generan resultados
**Then** el sistema debe proporcionar feedback estructurado sobre:
- **Identificación de Contradicciones**: % de contradicciones reales detectadas vs total de contradicciones presentes
- **Precisión de Triangulación**: Calidad de la evaluación de credibilidad relativa de fuentes
- **Resolución de Contradicciones**: Aciertos en determinar qué versión de información contradictoria es más confiable
- **Análisis de Consenso**: Precisión en identificar nivel de acuerdo entre fuentes confiables
- **Uso de Verificación Externa**: Efectividad en integrar resultados de Google Fact Check
- **Detección de Omisiones**: Capacidad para identificar qué información falta en qué fuentes
- **Pensamiento Crítico Comparativo**: Profundidad y sofisticación del razonamiento demostrado (0-100%)
- Explicación educativa de cada contradicción real:
  - Por qué las fuentes difieren en este punto
  - Qué explica la discrepancia (error, sesgo, actualización de información, diferencia de interpretación)
  - Cómo resolverla basándose en criterios sistemáticos
- Comparación con análisis promedio de estudiantes del mismo grado
- Sugerencias concretas de mejora: "Cuando encuentres contradicción en fechas, prioriza fuentes académicas con referencias documentales"
- Ejemplos de cómo fact-checkers profesionales abordarían las contradicciones encontradas

### CA-09: Sistema de Puntuación Multinivel
**Given** que la validación ha sido completada
**When** se calcula la puntuación final
**Then** el sistema debe:
- Otorgar puntuación base por completar análisis: 25 ML Coins
- Bonus por identificación de contradicciones: +4 ML por cada contradicción real identificada (max 40 ML)
- Bonus por triangulación precisa: +3 ML por cada resolución de contradicción correcta (max 30 ML)
- Bonus por análisis de credibilidad: +8 ML si evaluación de confiabilidad de fuentes es consistente con análisis experto
- Bonus por uso de fact-checking externo: +10 ML si usa Google Fact Check efectivamente y integra resultados
- Bonus por análisis de omisiones: +8 ML si identifica patrones significativos de información faltante
- Bonus por consenso identificado: +6 ML si determina correctamente nivel de consenso entre fuentes confiables
- Bonus por clasificación precisa: +4 ML por cada afirmación clasificada correctamente (definitivamente/probablemente verdadera/falsa/incierta)
- Penalización por falsos positivos: -3 ML por cada "contradicción" identificada que no es real
- Bonus por profundidad de justificaciones: +10 ML si justificaciones demuestran razonamiento sofisticado (evaluado por GPT-4)
- Bonus por tiempo: +8 ML si completa análisis completo en < 18 minutos
- Mostrar desglose visual de puntuación con animaciones
- Actualizar balance de ML Coins en tiempo real
- Máximo posible: 149 ML Coins por análisis perfecto

### CA-10: Dashboard de Progreso en Verificación de Información
**Given** que el estudiante ha completado múltiples análisis de validación cruzada
**When** accede a su dashboard de progreso
**Then** el sistema debe mostrar:
- **Línea Temporal de Análisis**: Historial de todos los análisis realizados con preview
- **Gráfico de Evolución**: Mejora en precisión de identificación de contradicciones a lo largo del tiempo
- **Estadísticas Globales**:
  - Tasa de éxito en identificación de contradicciones
  - Precisión en triangulación de información
  - Efectividad en resolución de contradicciones
  - Uso de verificación externa (frecuencia y efectividad)
- **Heatmap de Fortalezas**: Competencias por categoría (identificación, triangulación, resolución, omisiones)
- **Comparación con Cohorte**: Rendimiento vs promedio de estudiantes del mismo grado
- **Nivel de Alfabetización en Fact-Checking**: Escala progresiva (Novato → Aprendiz → Competente → Experto → Maestro)
- **Análisis de Errores Comunes**: Tipos de contradicciones más frecuentemente omitidas
- **Fuentes más Desafiantes**: Qué tipos de fuentes presentan mayor dificultad para el estudiante
- **Proyección de Mejora**: Tendencia de desarrollo con objetivos sugeridos
- **Filtros**: Por fecha, por puntuación, por tipo de contradicción, por complejidad
- **Exportación**: Generar reporte PDF de progreso para compartir con docentes/padres
- **Recomendaciones Personalizadas**: "Practica más con contradicciones sutiles de fechas donde tu precisión es 25% menor al promedio"

### CA-11: Sistema de Logros de Verificación Cruzada
**Given** que el estudiante completa análisis de validación cruzada
**When** se evalúan sus logros acumulados
**Then** el sistema debe otorgar badges según criterios:
- **"Verificador Novato"**: Primer análisis completo con precisión ≥ 65% (30 ML bonus)
- **"Cazador de Contradicciones"**: Identificar correctamente 40 contradicciones acumuladas (70 ML bonus)
- **"Triangulador Experto"**: 5 análisis consecutivos con triangulación correcta de fuentes (90 ML bonus)
- **"Maestro del Consenso"**: Identificar correctamente nivel de consenso en 10 análisis (60 ML bonus)
- **"Fact-Checker Junior"**: Usar Google Fact Check efectivamente en 15 ocasiones (80 ML bonus)
- **"Detective de Omisiones"**: Identificar patrones significativos de omisión en 8 análisis (100 ML bonus)
- **"Verificador Perfecto"**: 100% precisión en identificación y resolución de contradicciones en 3 ocasiones (180 ML bonus)
- **"Inmune a Desinformación"**: 15 análisis consecutivos clasificando correctamente afirmaciones verdaderas/falsas (200 ML bonus)
- **"Campeón de Validación Cruzada"**: Completar 50 análisis con promedio ≥ 85% precisión (300 ML bonus)
- Animación de desbloqueo con diseño de lupa/escudo de verificación
- Registro en perfil del estudiante con fecha de obtención
- Compartir logros en dashboard del aula (opcional, con privacidad)
- Badges visibles en perfil público de estudiante (gamificación social)

---

## Definition of Done

- [ ] Componente React `CrossReferenceValidationMechanic.tsx` implementado con TypeScript y estado gestionado con Zustand
- [ ] Sistema de generación de múltiples fuentes (4-5) sobre misma afirmación con OpenAI GPT-4 API
- [ ] UI de matriz de consistencia interactiva con código de colores (verde/amarillo/naranja/rojo/gris)
- [ ] Herramienta de highlight multi-fuente con biblioteca de afirmaciones y drag & drop
- [ ] Sistema de triangulación con radar charts de credibilidad de fuentes (usando D3.js o Chart.js)
- [ ] Integración con Google Fact Check Tools API para verificación externa
- [ ] Herramienta de análisis de omisiones con mapa de cobertura visual
- [ ] Backend service `CrossReferenceValidationService` con métodos: generateMultipleSources(), analyzeConsistency(), triangulateInformation(), resolveContradictions()
- [ ] Endpoints REST implementados: `POST /api/educational/cross-reference/generate`, `POST /api/educational/cross-reference/validate`, `GET /api/educational/cross-reference/analytics`, `POST /api/educational/cross-reference/fact-check`
- [ ] Base de datos de afirmaciones verificadas sobre Marie Curie con fuentes múltiples poblada con ≥ 30 escenarios
- [ ] Integración GPT-4 con manejo robusto de errores, reintentos exponenciales y fallback a validación local
- [ ] Integración Google Fact Check API con manejo de rate limiting y respuestas vacías
- [ ] Tabla PostgreSQL `cross_reference_analyses` con foreign keys a `students` y `gamification_tracking`
- [ ] Sistema de caché de fuentes generadas y fact-checks usando Redis (TTL 30 días)
- [ ] Tests unitarios para identificación de contradicciones, cálculo de consenso, triangulación de información (coverage ≥ 85%)
- [ ] Tests E2E con Playwright cubriendo flujo completo: generar fuentes → extraer afirmaciones → crear matriz → identificar contradicciones → triangular → fact-check → validar → recibir feedback
- [ ] Documentación API con Swagger/OpenAPI 3.0 incluyendo ejemplos de matrices de consistencia y respuestas
- [ ] Diseño responsive verificado en móvil (360px - matriz adaptativa), tablet (768px) y desktop (1920px)
- [ ] Accesibilidad WCAG 2.1 AA: navegación por teclado en matriz, compatibilidad con lectores de pantalla, contraste ≥ 4.5:1
- [ ] Rate limiting: 10 generaciones de escenarios/hora por usuario, 5 fact-checks/sesión, 40 validaciones/hora
- [ ] Performance verificado: generación de fuentes múltiples < 12s en p95, validación de análisis < 8s en p90, carga inicial < 2.5s
- [ ] Logs de auditoría registrando todas las generaciones, contradicciones identificadas, y uso de fact-checking
- [ ] Sistema de monitoreo de costos de OpenAI API + Google Fact Check API con alertas cuando gasto supera $60/día

---

## Notas Técnicas

### Arquitectura

```
┌──────────────────┐      ┌─────────────┐      ┌─────────────────────────┐
│   Frontend       │─────>│ API Gateway │─────>│ Cross-Reference         │
│  React +TS       │      │  Express    │      │ Validation Service      │
│  + D3.js charts  │      └─────────────┘      └─────────────────────────┘
└──────────────────┘              │                       │
                                  │                       ↓
                                  │             ┌─────────────────────────┐
                                  │             │ OpenAI GPT-4 API        │
                                  │             │ (Generación múltiple +  │
                                  │             │  Análisis comparativo)  │
                                  │             └─────────────────────────┘
                                  │                       │
                                  │                       ↓
                                  │             ┌─────────────────────────┐
                                  │             │ Google Fact Check API   │
                                  │             │ (Verificación externa)  │
                                  │             └─────────────────────────┘
                                  │                       │
                                  ↓                       ↓
                          ┌─────────────┐       ┌─────────────────────────┐
                          │ PostgreSQL  │<──────│ Cache Layer             │
                          │ Database    │       │ (Redis)                 │
                          └─────────────┘       │ - Fuentes generadas     │
                                  │             │ - Fact-checks           │
                                  ↓             │ - Análisis              │
                          ┌─────────────┐       └─────────────────────────┘
                          │ Verified    │
                          │ Claims      │
                          │ Database    │
                          └─────────────┘
```

### Modelo de Datos

```typescript
interface CrossReferenceScenario {
  id: string;
  centralClaim: string; // Afirmación central a verificar
  sources: MultipleSource[]; // 4-5 fuentes
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  targetAge: number[];
  contradictions: Contradiction[]; // Contradicciones reales presentes
  consensusLevel: number; // 0-1 (qué tan claro es el consenso)
  educationalFocus: string[]; // ["triangulación", "resolución de contradicciones"]
  generatedByAI: boolean;
  prompt?: string;
  createdAt: Date;
}

interface MultipleSource {
  id: string;
  sourceId: string; // Referencia a fuente completa
  type: 'academic' | 'journalistic' | 'encyclopedia' | 'blog' | 'video_transcript';
  title: string;
  excerpt: string; // 200-400 palabras relevantes al tema
  author: string;
  date: string;
  credibilityLevel: 'high' | 'medium' | 'low';
  claims: Claim[]; // Afirmaciones específicas en esta fuente
}

interface Claim {
  id: string;
  text: string;
  category: 'date' | 'achievement' | 'personal' | 'scientific' | 'impact';
  isVerifiable: boolean;
  factCheckStatus?: FactCheckResult; // Resultado de Google Fact Check si disponible
}

interface Contradiction {
  id: string;
  type: 'direct' | 'subtle' | 'interpretation' | 'omission';
  sourceIds: string[]; // Qué fuentes están en contradicción
  claimIds: string[]; // Qué afirmaciones contradicen
  description: string;
  resolution: {
    correctVersion: string;
    reasoning: string;
    credibleSourcesSupport: string[]; // IDs de fuentes confiables que apoyan
  };
  severity: 'minor' | 'moderate' | 'major';
}

interface CrossReferenceAnalysis {
  id: string;
  studentId: string;
  scenarioId: string;
  extractedClaims: ExtractedClaim[];
  consistencyMatrix: ConsistencyCell[][];
  identifiedContradictions: IdentifiedContradiction[];
  triangulationAnalysis: TriangulationResult[];
  omissionAnalysis: OmissionAnalysis;
  factCheckUsage: FactCheckUsage[];
  claimClassifications: ClaimClassification[];
  validationResult?: GPT4ValidationResult;
  precision: {
    contradictionDetection: number; // 0-1
    triangulationAccuracy: number; // 0-1
    resolutionCorrectness: number; // 0-1
    consensusIdentification: number; // 0-1
    omissionDetection: number; // 0-1
    overall: number; // 0-1
  };
  score: number;
  mlCoinsAwarded: number;
  completionTimeSeconds: number;
  createdAt: Date;
  updatedAt: Date;
}

interface ExtractedClaim {
  id: string;
  sourceId: string;
  text: string;
  category: string;
  type: 'fact' | 'opinion' | 'interpretation' | 'ambiguous';
  note?: string;
}

interface ConsistencyCell {
  claimId: string;
  sourceId: string;
  status: 'agrees' | 'disagrees' | 'partial' | 'silent';
  evidence?: string; // Fragmento específico de la fuente
  annotation?: string;
}

interface IdentifiedContradiction {
  id: string;
  claimId: string;
  sourceIds: string[];
  description: string;
  proposedResolution: {
    preferredSourceId: string;
    reasoning: string; // 150-200 caracteres
  };
}

interface TriangulationResult {
  claimId: string;
  credibilityAssessment: {
    [sourceId: string]: number; // 1-5 credibilidad
  };
  consensusLevel: number; // 0-1
  mostLikelyTruth: string;
  justification: string;
}

interface OmissionAnalysis {
  coverageMap: {
    [sourceId: string]: string[]; // Qué aspectos cubre cada fuente
  };
  uniqueInformation: {
    sourceId: string;
    claims: string[]; // Información presente solo aquí
    riskLevel: 'low' | 'medium' | 'high'; // Riesgo de no corroboración
  }[];
  consistentOmissions: string[]; // Qué omiten todas las fuentes
  patterns: string; // Descripción de patrones observados
}

interface FactCheckUsage {
  claimId: string;
  factCheckResults: GoogleFactCheckResult[];
  integration: string; // Cómo el estudiante integró los resultados
  effective: boolean; // Si lo usó efectivamente
}

interface GoogleFactCheckResult {
  claimReviewed: string;
  claimant: string;
  rating: string; // "True", "False", "Mostly True", etc.
  publisher: string;
  url: string;
  publishDate: string;
}

interface ClaimClassification {
  claimId: string;
  classification: 'definitely_true' | 'probably_true' | 'uncertain' | 'probably_false' | 'definitely_false';
  justification: string;
  confidenceLevel: number; // 0-1
}

interface GPT4ValidationResult {
  contradictionAnalysis: {
    correctlyIdentified: Contradiction[];
    missed: Contradiction[];
    falsePositives: IdentifiedContradiction[];
    detectionAccuracy: number; // 0-1
  };
  triangulationQuality: {
    credibilityAssessmentAccuracy: number; // 0-1
    consensusIdentificationAccuracy: number; // 0-1
    feedback: string;
  };
  resolutionEvaluation: {
    correctResolutions: number;
    incorrectResolutions: number;
    reasoningQuality: number; // 0-1
    detailedFeedback: Array<{
      contradictionId: string;
      studentResolution: string;
      correctResolution: string;
      feedback: string;
    }>;
  };
  omissionAnalysis: {
    patternsIdentified: boolean;
    qualityOfAnalysis: number; // 0-1
    missedPatterns: string[];
  };
  factCheckIntegration: {
    usedEffectively: boolean;
    integrationQuality: number; // 0-1
    suggestions: string;
  };
  claimClassificationAccuracy: {
    correct: number;
    total: number;
    accuracy: number; // 0-1
    detailedFeedback: Array<{
      claimId: string;
      studentClassification: string;
      correctClassification: string;
      explanation: string;
    }>;
  };
  criticalThinkingQuality: {
    depth: number; // 0-1
    systematicApproach: number; // 0-1
    evidenceBasedReasoning: number; // 0-1
    sophistication: number; // 0-1
    overall: number; // 0-1
  };
  strengths: string[];
  areasForImprovement: string[];
  pedagogicalSuggestions: string[];
}
```

### Schema PostgreSQL

```sql
-- Tabla de escenarios de validación cruzada
CREATE TABLE cross_reference_scenarios (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  central_claim TEXT NOT NULL,
  sources JSONB NOT NULL, -- Array de MultipleSource
  difficulty VARCHAR(20) CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  target_age INTEGER[] NOT NULL,
  contradictions JSONB NOT NULL DEFAULT '[]',
  consensus_level NUMERIC(3,2) NOT NULL,
  educational_focus TEXT[] NOT NULL,
  generated_by_ai BOOLEAN DEFAULT TRUE,
  generation_prompt TEXT,
  created_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_cross_reference_scenarios_difficulty (difficulty),
  INDEX idx_cross_reference_scenarios_consensus (consensus_level),
  INDEX idx_cross_reference_scenarios_created (created_at DESC)
);

-- Tabla de análisis de validación cruzada por estudiantes
CREATE TABLE cross_reference_analyses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  scenario_id UUID NOT NULL REFERENCES cross_reference_scenarios(id) ON DELETE CASCADE,
  extracted_claims JSONB NOT NULL DEFAULT '[]',
  consistency_matrix JSONB NOT NULL DEFAULT '[]',
  identified_contradictions JSONB NOT NULL DEFAULT '[]',
  triangulation_analysis JSONB NOT NULL DEFAULT '[]',
  omission_analysis JSONB NOT NULL,
  fact_check_usage JSONB DEFAULT '[]',
  claim_classifications JSONB NOT NULL DEFAULT '[]',
  validation_result JSONB,
  precision JSONB NOT NULL,
  score INTEGER NOT NULL DEFAULT 0,
  ml_coins_awarded INTEGER NOT NULL DEFAULT 0,
  completion_time_seconds INTEGER NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_cross_reference_analyses_student (student_id),
  INDEX idx_cross_reference_analyses_scenario (scenario_id),
  INDEX idx_cross_reference_analyses_score (score DESC),
  INDEX idx_cross_reference_analyses_precision ((precision->>'overall') DESC),
  INDEX idx_cross_reference_analyses_created (created_at DESC)
);

-- Tabla de afirmaciones verificadas con fuentes múltiples
CREATE TABLE verified_claims (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  claim TEXT NOT NULL,
  category VARCHAR(50) NOT NULL,
  verification_status VARCHAR(50) NOT NULL,
  sources JSONB NOT NULL DEFAULT '[]', -- Referencias a fuentes que abordan esta afirmación
  fact_check_results JSONB DEFAULT '[]',
  consensus_level NUMERIC(3,2),
  contradictions_present BOOLEAN DEFAULT FALSE,
  verified_by VARCHAR(100),
  verified_date DATE,
  created_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_verified_claims_category (category),
  INDEX idx_verified_claims_status (verification_status),
  INDEX idx_verified_claims_consensus (consensus_level DESC)
);

-- Tabla de uso de fact-checking
CREATE TABLE fact_check_usage_log (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  analysis_id UUID NOT NULL REFERENCES cross_reference_analyses(id) ON DELETE CASCADE,
  claim_checked TEXT NOT NULL,
  fact_check_results JSONB NOT NULL,
  integration_quality NUMERIC(3,2),
  effective BOOLEAN DEFAULT FALSE,
  timestamp TIMESTAMP DEFAULT NOW(),

  INDEX idx_fact_check_usage_student (student_id),
  INDEX idx_fact_check_usage_timestamp (timestamp DESC)
);

-- Tabla de logros de validación cruzada
CREATE TABLE cross_reference_achievements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  achievement_type VARCHAR(50) NOT NULL,
  achievement_name VARCHAR(100) NOT NULL,
  achievement_description TEXT,
  ml_coins_bonus INTEGER DEFAULT 0,
  criteria_met JSONB NOT NULL,
  earned_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_cross_reference_achievements_student (student_id),
  INDEX idx_cross_reference_achievements_type (achievement_type),
  UNIQUE (student_id, achievement_type)
);

-- Tabla de analíticas de validación cruzada
CREATE TABLE cross_reference_analytics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  analyses_count INTEGER DEFAULT 0,
  average_precision NUMERIC(5,2),
  total_ml_coins INTEGER DEFAULT 0,
  contradictions_detected INTEGER DEFAULT 0,
  triangulations_correct INTEGER DEFAULT 0,
  fact_checks_used INTEGER DEFAULT 0,
  strongest_skill VARCHAR(50),
  weakest_skill VARCHAR(50),
  fact_checking_literacy_level VARCHAR(20),
  updated_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_cross_reference_analytics_student_date (student_id, date DESC),
  UNIQUE (student_id, date)
);
```

### Integración GPT-4 y Google Fact Check

```typescript
// Prompt para generación de escenario multi-fuente
const GENERATE_MULTI_SOURCE_SCENARIO_PROMPT = `
Genera un escenario de validación cruzada de información sobre Marie Curie.

ESPECIFICACIONES:
- Afirmación central: ${centralClaim}
- Número de fuentes: ${sourcesCount} (4-5)
- Nivel de dificultad: ${difficulty}
- Nivel de contradicción: ${contradictionLevel}

INSTRUCCIONES:
1. Genera ${sourcesCount} fuentes diferentes sobre la misma afirmación:
   - Fuente 1: Artículo académico (alta credibilidad)
   - Fuente 2: Artículo periodístico (media-alta credibilidad)
   - Fuente 3: Entrada de enciclopedia (alta credibilidad)
   - Fuente 4: Blog de divulgación (media credibilidad)
   - Fuente 5: [opcional] Redes sociales (baja credibilidad)

2. Cada fuente debe:
   - Tener 200-400 palabras
   - Contener afirmaciones específicas verificables
   - Incluir metadatos realistas

3. Insertar contradicciones controladas según dificultad:
   - Beginner: 1-2 contradicciones evidentes (fechas, nombres)
   - Intermediate: 2-3 contradicciones sutiles (interpretaciones, énfasis)
   - Advanced: 3-4 contradicciones complejas + omisiones significativas

4. Asegurar que:
   - Fuentes confiables coincidan en hechos centrales
   - Contradicciones sean resolubles mediante triangulación
   - Haya consenso claro entre fuentes de alta credibilidad

HECHOS REALES:
${historicalFacts}

Responde en JSON con estructura CrossReferenceScenario.
`;

// Integración con Google Fact Check API
async function checkClaimWithGoogle(claim: string): Promise<GoogleFactCheckResult[]> {
  const apiKey = process.env.GOOGLE_FACT_CHECK_API_KEY;
  const url = `https://factchecktools.googleapis.com/v1alpha1/claims:search`;

  const params = new URLSearchParams({
    query: claim,
    key: apiKey,
    languageCode: 'es',
  });

  try {
    const response = await fetch(`${url}?${params}`);
    const data = await response.json();

    if (data.claims && data.claims.length > 0) {
      return data.claims.map((claim: any) => ({
        claimReviewed: claim.text,
        claimant: claim.claimant,
        rating: claim.claimReview[0].textualRating,
        publisher: claim.claimReview[0].publisher.name,
        url: claim.claimReview[0].url,
        publishDate: claim.claimReview[0].reviewDate,
      }));
    }

    return [];
  } catch (error) {
    console.error('Google Fact Check API error:', error);
    throw error;
  }
}
```

### Fórmula de Puntuación

```typescript
function calculateCrossReferenceScore(
  identifiedContradictions: IdentifiedContradiction[],
  actualContradictions: Contradiction[],
  triangulationResults: TriangulationResult[],
  referenceTriangulation: TriangulationResult[],
  omissionAnalysisQuality: number,
  factCheckUsedEffectively: boolean,
  claimClassifications: ClaimClassification[],
  correctClassifications: ClaimClassification[],
  reasoningQuality: number,
  completionTimeSeconds: number
): ScoreBreakdown {

  const baseScore = 25;

  // Identificación de contradicciones
  const truePositives = identifiedContradictions.filter(ic =>
    actualContradictions.some(ac => ac.id === ic.id)
  ).length;
  const contradictionBonus = truePositives * 4; // max 40 ML

  // Triangulación precisa
  const correctTriangulations = triangulationResults.filter((tr, idx) =>
    Math.abs(tr.consensusLevel - referenceTriangulation[idx].consensusLevel) <= 0.2
  ).length;
  const triangulationBonus = correctTriangulations * 3; // max 30 ML

  // Análisis de credibilidad
  const credibilityBonus = reasoningQuality >= 0.75 ? 8 : (reasoningQuality >= 0.5 ? 4 : 0);

  // Uso de fact-checking
  const factCheckBonus = factCheckUsedEffectively ? 10 : 0;

  // Análisis de omisiones
  const omissionBonus = omissionAnalysisQuality >= 0.7 ? 8 : (omissionAnalysisQuality >= 0.5 ? 4 : 0);

  // Identificación de consenso
  const consensusBonus = 6; // Si identifica correctamente nivel de consenso

  // Clasificación de afirmaciones
  const correctClassCount = claimClassifications.filter((cc, idx) =>
    cc.classification === correctClassifications[idx].classification
  ).length;
  const classificationBonus = correctClassCount * 4;

  // Falsos positivos
  const falsePositives = identifiedContradictions.filter(ic =>
    !actualContradictions.some(ac => ac.id === ic.id)
  ).length;
  const falsePositivePenalty = falsePositives * -3;

  // Profundidad de justificaciones
  const justificationBonus = reasoningQuality >= 0.8 ? 10 : 0;

  // Tiempo
  const timeMinutes = completionTimeSeconds / 60;
  const timeBonus = (timeMinutes < 18) ? 8 : 0;

  const totalScore = Math.max(0,
    baseScore +
    Math.min(contradictionBonus, 40) +
    Math.min(triangulationBonus, 30) +
    credibilityBonus +
    factCheckBonus +
    omissionBonus +
    consensusBonus +
    classificationBonus +
    falsePositivePenalty +
    justificationBonus +
    timeBonus
  );

  return { totalScore, breakdown: { /* ... */ } };
}
```

---

## Riesgos y Mitigaciones

### Riesgo 1: Complejidad Cognitiva Abrumadora
**Impacto**: Alto
**Probabilidad**: Media
**Mitigación**:
- Niveles de dificultad progresivos (beginner: 2 fuentes, 1 contradicción obvia)
- Tutorial interactivo guiado en primera sesión
- Scaffolding: herramientas que guían el proceso paso a paso
- Visualizaciones que simplifican comparación (código de colores, gráficos)

### Riesgo 2: Latencia de Google Fact Check API
**Impacto**: Medio
**Probabilidad**: Baja
**Mitigación**:
- Cache agresivo de fact-checks previos
- Rate limiting de 5 fact-checks/sesión
- Timeout de 10 segundos con mensaje educativo si falla
- Opción de continuar sin fact-check si API no responde

### Riesgo 3: Escasez de Fact-Checks en Español
**Impacto**: Medio
**Probabilidad**: Media
**Mitigación**:
- Base de datos interna de fact-checks verificados manualmente
- Traducción automática de fact-checks en inglés (con disclaimer)
- Feedback educativo sobre limitaciones de fact-checking disponible

---

**Creado**: 2025-10-28
**Última actualización**: 2025-10-28
**Autor**: Equipo GAMILIT - Módulo de Digital Reading
**Revisores**: Equipo Pedagógico, Equipo de IA, Equipo Frontend
