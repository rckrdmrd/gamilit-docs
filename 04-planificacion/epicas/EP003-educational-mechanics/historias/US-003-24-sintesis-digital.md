# US-003-24: Síntesis Digital

**ID**: US-003-24
**Título**: Digital Synthesis - Síntesis de Información de Múltiples Fuentes Digitales
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 4 - Digital Reading
**Sprint**: Sprint 9
**Story Points**: 8
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante desarrollando competencias de lectura digital avanzada
**Quiero** sintetizar información de múltiples fuentes digitales sobre Marie Curie en un documento coherente, integrando perspectivas diversas y creando conocimiento nuevo
**Para** desarrollar habilidades de síntesis cognitiva, escritura académica basada en investigación, y competencia en construcción de conocimiento a partir de múltiples fuentes digitales

---

## Valor de Negocio

Esta mecánica proporciona valor estratégico diferenciado al abordar:

- **Competencia del Siglo XXI**: Síntesis de información es una habilidad crítica de orden superior (taxonomía de Bloom revisada: "Crear") esencial para investigación académica, redacción profesional, y toma de decisiones informadas
- **Alfabetización Académica Digital**: Los estudiantes aprenden metodología de research papers universitarios adaptada a nivel K-12: integración de fuentes, atribución correcta, construcción de argumentos basados en evidencia
- **Integración AI Educativa Avanzada**: GPT-4 actúa como tutor de escritura académica, evaluando coherencia, integración de fuentes, calidad de síntesis, y originalidad del pensamiento del estudiante
- **Habilidades de Investigación Auténticas**: Va más allá de comprensión individual de fuentes hacia meta-competencia de crear nuevo conocimiento sintetizando múltiples perspectivas, preparando para educación superior
- **Diferenciación Competitiva**: Primera plataforma educativa K-12 que combina generación de fuentes múltiples + editor estructurado + evaluación IA de calidad de síntesis con feedback pedagógico en tiempo real
- **Alineación Curricular**: Estándares Common Core Writing (integración de información de múltiples fuentes), ISTE Knowledge Constructor, y preparación para Advanced Placement (AP) research skills
- **Desarrollo de Pensamiento Crítico**: Requiere análisis, evaluación y creación simultáneos, representando el nivel más alto de competencia cognitiva

**ROI Educativo Esperado**: Mejora del 70% en capacidad de integración coherente de múltiples fuentes, incremento del 65% en calidad de escritura académica basada en investigación, y aumento del 55% en habilidad de atribución correcta de ideas. Mejora del 50% en originalidad de pensamiento y construcción de argumentos propios (medido por rúbricas de evaluación académica y análisis de GPT-4).

---

## Criterios de Aceptación

### CA-01: Presentación de Fuentes Digitales para Síntesis
**Given** que el estudiante accede a la mecánica de síntesis digital
**When** se carga la interfaz
**Then** el sistema debe:
- Presentar 5-6 fuentes digitales diversas sobre un aspecto específico de Marie Curie (ej: "Impacto de Marie Curie en la ciencia moderna")
- Fuentes deben incluir tipos variados: artículo académico, artículo periodístico, entrevista, entrada de enciclopedia, blog de divulgación, video educativo (transcripción)
- Mostrar fuentes con perspectivas complementarias y/o ligeramente contradictorias para requerir análisis crítico
- Incluir metadatos visibles: autor, fecha, tipo de fuente, credibilidad, longitud
- Presentar extractos relevantes de 300-500 palabras por fuente (no fuentes completas, para simular investigación real)
- Proporcionar panel de lectura con pestañas o layout de columnas para navegación fácil entre fuentes
- Incluir prompt de síntesis específico (ej: "Sintetiza el impacto científico de Marie Curie integrando información de estas fuentes")
- Especificar longitud objetivo del documento de síntesis: 400-600 palabras (beginner), 600-800 (intermediate), 800-1000 (advanced)
- Proporcionar rúbrica de evaluación visible antes de comenzar

### CA-02: Editor Estructurado con Scaffolding para Síntesis
**Given** que el estudiante escribe su documento de síntesis
**When** accede al editor
**Then** el sistema debe proporcionar editor estructurado con:
- **Editor de Texto Rico (TipTap)**:
  - Formato básico: negrita, cursiva, listas
  - Sistema de citas/referencias integrado
  - Word count en tiempo real
  - Auto-guardado cada 30 segundos
- **Panel de Fuentes Lateral**:
  - Acceso rápido a todas las fuentes sin salir del editor
  - Capacidad de highlight en fuentes y arrastrar fragmentos al documento
  - Registro automático de qué fuentes el estudiante consultó
- **Sistema de Atribución de Fuentes**:
  - Herramienta para citar: seleccionar texto → clic en "Citar fuente" → elegir fuente → generar atribución automática
  - Formatos de citación: Paréntesis (Autor, Fecha), Narrativo (Según Autor...), Numérico [1]
  - Lista de referencias auto-generada al final del documento
- **Plantilla Estructurada (Opcional, nivel beginner)**:
  - Secciones sugeridas: Introducción / Idea principal 1 (con evidencia) / Idea principal 2 (con evidencia) / Conclusión
  - Prompts dentro de cada sección: "¿Qué dice la mayoría de fuentes sobre...?", "¿Qué evidencia apoyas esto?"
- **Indicadores de Progreso**:
  - % de fuentes integradas
  - Distribución de uso de fuentes (gráfico de barras: cuánto usa cada fuente)
  - Balance de síntesis (¿está parafraseando o copiando?)
- **Herramienta Anti-Plagio Local**:
  - Detectar texto copiado directamente de fuentes
  - Alertar cuando más del 20% del texto es copia literal
  - Sugerir parafraseo

### CA-03: Evaluación de Calidad de Síntesis con Múltiples Dimensiones
**Given** que el estudiante completa su documento de síntesis
**When** presiona "Evaluar Síntesis"
**Then** el sistema debe evaluar 6 dimensiones:

**1. Integración de Fuentes (0-100%)**:
- ¿Cuántas fuentes fueron integradas?
- ¿La integración es balanceada o domina una fuente?
- ¿Las fuentes se relacionan entre sí o están yuxtapuestas?
- Ideal: usar 80%+ de fuentes disponibles con distribución equitativa

**2. Coherencia y Organización (0-100%)**:
- ¿El texto tiene estructura clara (introducción, desarrollo, conclusión)?
- ¿Las ideas fluyen lógicamente?
- ¿Hay transiciones efectivas entre ideas?
- ¿La síntesis responde al prompt?

**3. Originalidad y Síntesis Genuina (0-100%)**:
- ¿El estudiante creó conocimiento nuevo o solo copió?
- ¿Hay análisis propio, conexiones originales, insights?
- ¿Se evitó plagio mediante parafraseo efectivo?
- Penalización fuerte por copia literal (>20%)

**4. Atribución y Citación (0-100%)**:
- ¿Las ideas de las fuentes están correctamente atribuidas?
- ¿El formato de citación es consistente?
- ¿Se distingue claramente entre ideas del autor y de las fuentes?
- ¿Hay lista de referencias completa?

**5. Calidad de Escritura (0-100%)**:
- Gramática, ortografía, puntuación
- Claridad de expresión
- Vocabulario apropiado
- Estilo académico

**6. Profundidad de Comprensión (0-100%)**:
- ¿El texto demuestra comprensión profunda del tema?
- ¿Se integran perspectivas diversas?
- ¿Se resuelven contradicciones entre fuentes?
- ¿Hay pensamiento crítico evidente?

- Cada dimensión debe tener feedback específico, no solo puntuación numérica
- Visualización de radar chart con las 6 dimensiones
- Puntuación general: promedio ponderado (Integración 20%, Coherencia 15%, Originalidad 25%, Atribución 15%, Escritura 10%, Comprensión 15%)

### CA-04: Validación con GPT-4 de Calidad de Síntesis
**Given** que el estudiante ha completado su síntesis
**When** se envía para validación
**Then** el sistema debe:
- Enviar a GPT-4: fuentes originales, documento de síntesis del estudiante, prompt de síntesis, rúbrica de evaluación
- Recibir análisis experto de GPT-4 sobre:
  - **Integración de fuentes**: precisión en evaluación de qué tan bien integró múltiples fuentes
  - **Detección de plagio**: identificación de texto copiado vs parafraseado efectivamente
  - **Coherencia**: evaluación de estructura lógica y flujo de ideas
  - **Originalidad**: identificación de insights propios vs repetición de fuentes
  - **Atribución**: verificación de correcta citación y referencias
  - **Calidad académica**: evaluación de nivel de escritura y profundidad de comprensión
- Generar puntuación de 0-100 para cada dimensión con justificación específica
- Identificar fortalezas específicas: "Excelente parafraseo en párrafo 3", "Conexión original entre Fuente A y D"
- Identificar áreas de mejora: "Fuente C no fue integrada", "Falta citación en párrafo 5"
- Proporcionar sugerencias concretas de revisión
- Validación debe completarse en < 10 segundos en 90% de casos
- En caso de fallo de API, aplicar validación contra rubrica predefinida

### CA-05: Herramienta de Comparación de Borradores
**Given** que el estudiante recibe feedback sobre su síntesis
**When** desea revisar y mejorar su documento
**Then** el sistema debe proporcionar:
- **Sistema de Versiones**: Guardar cada borrador con timestamp
- **Comparación Lado a Lado**: Ver versión anterior vs nueva versión
- **Tracking de Mejoras**: Resaltar cambios realizados (verde: añadido, rojo: eliminado, amarillo: modificado)
- **Re-evaluación**: Permitir re-enviar versión revisada para nueva evaluación
- **Visualización de Progreso**: Gráfico que muestra mejora en cada dimensión entre versiones
- Máximo 3 revisiones permitidas por sesión (para fomentar reflexión, no prueba-error)
- Bonus de ML Coins por mejora significativa entre versiones

### CA-06: Feedback Pedagógico Detallado y Constructivo
**Given** que GPT-4 ha evaluado la síntesis del estudiante
**When** se generan resultados
**Then** el sistema debe proporcionar feedback estructurado sobre:
- **Resumen Ejecutivo**: Evaluación general en lenguaje claro (2-3 oraciones)
- **Fortalezas Específicas** (3-5 puntos):
  - Citar ejemplos concretos del texto del estudiante
  - Explicar por qué son fortalezas
  - Ejemplo: "En el párrafo 2, integraste efectivamente las perspectivas de Fuente A y B para mostrar el impacto dual de Marie Curie"
- **Áreas de Mejora** (3-5 puntos):
  - Identificar problemas específicos con ubicación en el texto
  - Explicar por qué es problemático
  - Ejemplo: "El párrafo 4 contiene texto copiado directamente de Fuente C sin parafraseo. Considera expresar la idea con tus propias palabras"
- **Sugerencias de Revisión Concretas**:
  - Acciones específicas que el estudiante puede tomar
  - Ejemplo: "Integra información de Fuente E sobre aplicaciones médicas en el párrafo 5 para completar tu análisis"
- **Análisis de Integración de Fuentes**:
  - Gráfico visual de cuánto usó cada fuente
  - Identificar fuentes subrepresentadas o sobrerepresentadas
  - Sugerir balance
- **Evaluación de Atribución**:
  - Lista de afirmaciones que necesitan citación
  - Verificación de formato de referencias
- **Comparación con Nivel de Grado**:
  - Cómo se compara con promedio de estudiantes del mismo grado
  - Percentil de calidad de síntesis
- **Ejemplos de Excelencia**:
  - Fragmentos de síntesis excelente (anónimos) de otros estudiantes para inspiración
- **Recursos de Apoyo**:
  - Enlaces a tutoriales sobre parafraseo, citación, estructura de síntesis
  - Videos cortos sobre técnicas de síntesis efectiva

### CA-07: Sistema de Puntuación y Recompensas
**Given** que la síntesis ha sido evaluada
**When** se calcula la puntuación final
**Then** el sistema debe:
- Otorgar puntuación base por completar síntesis: 30 ML Coins
- Bonus por integración de fuentes: +5 ML por cada fuente integrada efectivamente (max 30 ML)
- Bonus por coherencia y organización: +15 ML si estructura es clara y lógica
- Bonus por originalidad: +20 ML si demuestra síntesis genuina con insights propios (evaluado por GPT-4)
- Bonus por atribución correcta: +12 ML si todas las citas son correctas y completas
- Bonus por calidad de escritura: +10 ML si gramática, ortografía y estilo son excelentes
- Bonus por profundidad de comprensión: +15 ML si demuestra análisis sofisticado
- Bonus por revisión efectiva: +12 ML si segunda versión mejora significativamente (≥15 puntos)
- Penalización por plagio: -5 ML por cada 10% de texto copiado literalmente (máximo -25 ML)
- Bonus por tiempo razonable: +8 ML si completa síntesis de calidad en < 30 minutos
- Mostrar desglose visual de puntuación con explicaciones
- Actualizar balance de ML Coins en tiempo real con animación celebratoria
- Máximo posible: 152 ML Coins por síntesis perfecta

### CA-08: Biblioteca de Prompts de Síntesis Temáticos
**Given** que el estudiante utiliza la mecánica regularmente
**When** accede a diferentes sesiones
**Then** el sistema debe rotar entre 8 tipos de prompts de síntesis:

**1. Síntesis Cronológica**:
- "Sintetiza la vida de Marie Curie en orden cronológico, integrando eventos clave de múltiples fuentes"
- Énfasis: organización temporal, selección de eventos significativos

**2. Síntesis Temática**:
- "Sintetiza los principales logros científicos de Marie Curie, agrupando por áreas temáticas"
- Énfasis: categorización, identificación de temas comunes

**3. Síntesis Comparativa**:
- "Compara las contribuciones de Marie Curie con otros científicos de su época"
- Énfasis: análisis comparativo, contraste

**4. Síntesis de Impacto**:
- "Sintetiza el impacto de Marie Curie en la ciencia moderna y la sociedad"
- Énfasis: relaciones causa-efecto, legado

**5. Síntesis de Perspectivas**:
- "Integra diferentes perspectivas sobre los desafíos que Marie Curie enfrentó como mujer en ciencia"
- Énfasis: múltiples viewpoints, análisis de contexto social

**6. Síntesis Argumentativa**:
- "Argumenta por qué Marie Curie es considerada una de las científicas más influyentes, usando evidencia de múltiples fuentes"
- Énfasis: construcción de argumento, uso de evidencia

**7. Síntesis Explicativa**:
- "Explica cómo los descubrimientos de Marie Curie revolucionaron la comprensión de la radioactividad"
- Énfasis: claridad explicativa, precisión científica

**8. Síntesis Reflexiva**:
- "Reflexiona sobre las lecciones que estudiantes actuales pueden aprender de la vida de Marie Curie"
- Énfasis: conexiones personales, aplicación de conocimiento

- Cada tipo debe tener fuentes específicamente curadas para ese tipo de síntesis
- Distribuir tipos equitativamente: cada 8 sesiones, el estudiante debe haber practicado los 8 tipos
- Dificultad progresiva: comenzar con cronológica/temática (más estructurado), avanzar a comparativa/argumentativa (más complejo)

### CA-09: Sistema de Logros de Síntesis Digital
**Given** que el estudiante completa síntesis digitales
**When** se evalúan sus logros acumulados
**Then** el sistema debe otorgar badges según criterios:
- **"Sintetizador Novato"**: Primera síntesis completa con calidad ≥ 70% (35 ML bonus)
- **"Integrador de Fuentes"**: Integrar efectivamente 5+ fuentes en 5 síntesis diferentes (80 ML bonus)
- **"Escritor Coherente"**: 5 síntesis consecutivas con coherencia ≥ 85% (100 ML bonus)
- **"Pensador Original"**: 3 síntesis con originalidad ≥ 90% (demostrar insights propios) (150 ML bonus)
- **"Maestro de Citación"**: 10 síntesis con atribución perfecta (100%) (90 ML bonus)
- **"Revisor Reflexivo"**: 5 revisiones que mejoran significativamente (≥20 puntos) la síntesis inicial (110 ML bonus)
- **"Sintetizador Versátil"**: Completar los 8 tipos de síntesis con calidad ≥ 75% (200 ML bonus)
- **"Escritor Académico"**: 3 síntesis consecutivas con calidad general ≥ 90% (250 ML bonus)
- **"Maestro de Síntesis"**: 20 síntesis completadas con promedio ≥ 85% (350 ML bonus)
- Animación de desbloqueo con diseño de libro/pergamino académico
- Registro en perfil del estudiante con fecha de obtención
- Badges visibles en perfil público (gamificación social)
- Certificado digital descargable de "Competencia en Síntesis Digital" al alcanzar nivel Maestro

### CA-10: Dashboard de Progreso en Escritura de Síntesis
**Given** que el estudiante ha completado múltiples síntesis
**When** accede a su dashboard de progreso
**Then** el sistema debe mostrar:
- **Línea Temporal de Síntesis**: Historial de todas las síntesis con preview y puntuación
- **Gráfico de Evolución**: Mejora en las 6 dimensiones de evaluación a lo largo del tiempo
- **Estadísticas Globales**:
  - Promedio de calidad de síntesis
  - Dimensión más fuerte / más débil
  - Tasa de revisión (% de síntesis revisadas)
  - Mejora promedio entre versiones
- **Análisis de Integración de Fuentes**:
  - Promedio de fuentes integradas por síntesis
  - Balance de uso de fuentes (¿tiende a favorecer ciertas fuentes?)
- **Análisis de Originalidad**:
  - Tendencia de originalidad a lo largo del tiempo
  - Insights propios más destacados
- **Análisis de Atribución**:
  - Precisión de citación (%)
  - Errores comunes en formato de referencias
- **Comparación con Cohorte**: Rendimiento vs promedio de estudiantes del mismo grado
- **Nivel de Competencia en Síntesis**: Escala progresiva (Novato → Aprendiz → Competente → Avanzado → Experto → Maestro)
- **Portfolio de Mejores Síntesis**: Colección de las 5 síntesis de mayor calidad con opción de compartir
- **Mapa de Calor por Tipo de Síntesis**: Rendimiento en cada uno de los 8 tipos de síntesis
- **Proyección de Mejora**: Tendencia y objetivos sugeridos para siguiente nivel
- **Filtros**: Por fecha, por tipo de síntesis, por puntuación, por dimensión
- **Exportación**: Generar PDF con portfolio completo de síntesis + analíticas de progreso
- **Recomendaciones Personalizadas**: "Tu dimensión más débil es Atribución. Practica con el tipo 'Síntesis Argumentativa' que requiere citación frecuente"

---

## Definition of Done

- [ ] Componente React `DigitalSynthesisMechanic.tsx` implementado con TypeScript y estado gestionado con Zustand
- [ ] Sistema de generación de fuentes múltiples (5-6) con perspectivas complementarias usando OpenAI GPT-4 API
- [ ] Editor de texto rico (TipTap) con sistema de citación integrado, panel de fuentes lateral, auto-guardado
- [ ] Sistema de atribución de fuentes con generación automática de citas en 3 formatos (paréntesis, narrativo, numérico)
- [ ] Herramienta anti-plagio local que detecta copia literal y calcula % de originalidad
- [ ] Plantilla estructurada opcional (nivel beginner) con secciones y prompts guía
- [ ] Indicadores de progreso en tiempo real: % fuentes integradas, distribución de uso, balance síntesis/copia
- [ ] Sistema de evaluación de 6 dimensiones con visualización de radar chart
- [ ] Backend service `DigitalSynthesisService` con métodos: generateSynthesisSources(), evaluateSynthesis(), detectPlagiarism(), generateCitation()
- [ ] Endpoints REST implementados: `POST /api/educational/synthesis/generate`, `POST /api/educational/synthesis/evaluate`, `POST /api/educational/synthesis/revise`, `GET /api/educational/synthesis/analytics`
- [ ] Base de datos de prompts de síntesis con fuentes curadas poblada con ≥ 24 escenarios (8 tipos × 3 dificultades)
- [ ] Integración GPT-4 con manejo robusto de errores, reintentos exponenciales y fallback a validación local
- [ ] Sistema de versiones y comparación de borradores con tracking de cambios
- [ ] Tabla PostgreSQL `digital_syntheses` con foreign keys a `students` y `gamification_tracking`
- [ ] Sistema de caché de evaluaciones usando Redis (TTL 24 horas)
- [ ] Tests unitarios para detección de plagio, generación de citas, cálculo de dimensiones de calidad (coverage ≥ 85%)
- [ ] Tests E2E con Playwright cubriendo flujo completo: generar fuentes → escribir síntesis → citar fuentes → evaluar → recibir feedback → revisar → re-evaluar
- [ ] Documentación API con Swagger/OpenAPI 3.0 incluyendo ejemplos de síntesis y evaluaciones
- [ ] Diseño responsive verificado en móvil (360px - editor adaptativo), tablet (768px - layout optimizado) y desktop (1920px)
- [ ] Accesibilidad WCAG 2.1 AA: navegación por teclado en editor, compatibilidad con lectores de pantalla, contraste ≥ 4.5:1
- [ ] Rate limiting: 8 generaciones/hora por usuario, 35 evaluaciones/hora
- [ ] Performance verificado: generación de fuentes < 10s en p95, evaluación de síntesis < 10s en p90, carga inicial < 2s, auto-guardado < 500ms
- [ ] Logs de auditoría registrando todas las síntesis, evaluaciones, revisiones y uso de citación
- [ ] Sistema de monitoreo de costos de OpenAI API con alertas cuando gasto supera $50/día

---

## Notas Técnicas

### Arquitectura

```
┌──────────────────┐      ┌─────────────┐      ┌───────────────────────┐
│   Frontend       │─────>│ API Gateway │─────>│ Digital Synthesis     │
│  React +TS       │      │  Express    │      │ Service               │
│  + TipTap Editor │      └─────────────┘      └───────────────────────┘
└──────────────────┘              │                       │
                                  │                       ↓
                                  │             ┌───────────────────────┐
                                  │             │ OpenAI GPT-4 API      │
                                  │             │ (Generación fuentes + │
                                  │             │  Evaluación síntesis) │
                                  │             └───────────────────────┘
                                  │                       │
                                  ↓                       ↓
                          ┌─────────────┐       ┌───────────────────────┐
                          │ PostgreSQL  │<──────│ Cache Layer           │
                          │ Database    │       │ (Redis)               │
                          └─────────────┘       │ - Fuentes generadas   │
                                  │             │ - Evaluaciones        │
                                  ↓             │ - Versiones           │
                          ┌─────────────┐       └───────────────────────┘
                          │ Synthesis   │
                          │ Prompts &   │
                          │ Sources DB  │
                          └─────────────┘
```

### Modelo de Datos

```typescript
interface SynthesisScenario {
  id: string;
  prompt: string; // Prompt de síntesis específico
  type: 'chronological' | 'thematic' | 'comparative' | 'impact' | 'perspectives' | 'argumentative' | 'explanatory' | 'reflective';
  sources: SynthesisSource[]; // 5-6 fuentes
  targetWordCount: { min: number; max: number };
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  targetAge: number[];
  rubric: EvaluationRubric;
  educationalFocus: string[];
  generatedByAI: boolean;
  prompt?: string;
  createdAt: Date;
}

interface SynthesisSource {
  id: string;
  type: 'academic' | 'journalistic' | 'interview' | 'encyclopedia' | 'blog' | 'video_transcript';
  title: string;
  author: string;
  date: string;
  excerpt: string; // 300-500 palabras
  keyIdeas: string[]; // Ideas principales que el estudiante debería integrar
  perspective: string; // Qué perspectiva única aporta esta fuente
  credibility: 'high' | 'medium' | 'low';
}

interface EvaluationRubric {
  sourceIntegration: { weight: number; criteria: string[] };
  coherence: { weight: number; criteria: string[] };
  originality: { weight: number; criteria: string[] };
  attribution: { weight: number; criteria: string[] };
  writingQuality: { weight: number; criteria: string[] };
  comprehensionDepth: { weight: number; criteria: string[] };
}

interface DigitalSynthesis {
  id: string;
  studentId: string;
  scenarioId: string;
  content: string; // HTML del editor TipTap
  plainText: string; // Texto sin formato para análisis
  wordCount: number;
  citations: Citation[];
  references: Reference[];
  versionsHistory: SynthesisVersion[];
  currentVersion: number;
  evaluation?: SynthesisEvaluation;
  score: number;
  mlCoinsAwarded: number;
  timeSpentSeconds: number;
  sourcesConsulted: string[]; // IDs de fuentes que el estudiante abrió
  createdAt: Date;
  updatedAt: Date;
  submittedAt?: Date;
}

interface Citation {
  id: string;
  sourceId: string;
  format: 'parenthetical' | 'narrative' | 'numeric';
  location: { start: number; end: number }; // Posición en el texto
  text: string; // Texto citado
}

interface Reference {
  sourceId: string;
  author: string;
  title: string;
  date: string;
  format: string; // Referencia formateada
}

interface SynthesisVersion {
  versionNumber: number;
  content: string;
  wordCount: number;
  timestamp: Date;
  evaluation?: SynthesisEvaluation;
  changesSummary?: string; // Qué cambió respecto a versión anterior
}

interface SynthesisEvaluation {
  dimensions: {
    sourceIntegration: DimensionScore;
    coherence: DimensionScore;
    originality: DimensionScore;
    attribution: DimensionScore;
    writingQuality: DimensionScore;
    comprehensionDepth: DimensionScore;
  };
  overallScore: number; // 0-100
  plagiarismDetection: {
    percentageCopied: number; // 0-100
    copiedSegments: Array<{
      text: string;
      sourceId: string;
      location: { start: number; end: number };
    }>;
  };
  sourceUsage: {
    [sourceId: string]: {
      timesReferenced: number;
      effectiveIntegration: boolean;
    };
  };
  strengths: string[];
  improvements: string[];
  revisionSuggestions: string[];
  comparisonToGrade: {
    percentile: number;
    averageScore: number;
  };
  gptValidation?: GPT4SynthesisValidationResult;
}

interface DimensionScore {
  score: number; // 0-100
  feedback: string;
  examples: Array<{
    text: string;
    isPositive: boolean;
    explanation: string;
  }>;
}

interface GPT4SynthesisValidationResult {
  sourceIntegrationAnalysis: {
    score: number;
    sourcesUsedEffectively: string[];
    sourcesUnderrepresented: string[];
    balanceQuality: string;
  };
  coherenceAnalysis: {
    score: number;
    structureQuality: string;
    logicalFlow: string;
    transitionsQuality: string;
  };
  originalityAnalysis: {
    score: number;
    genuineSynthesis: boolean;
    originalInsights: string[];
    levelOfAnalysis: 'superficial' | 'adequate' | 'sophisticated';
  };
  attributionAnalysis: {
    score: number;
    citationsCorrect: number;
    citationsMissing: number;
    attributionErrors: Array<{
      location: string;
      issue: string;
      suggestion: string;
    }>;
  };
  writingQualityAnalysis: {
    score: number;
    grammarErrors: number;
    clarityRating: number;
    styleAppropriate: boolean;
  };
  comprehensionAnalysis: {
    score: number;
    depthOfUnderstanding: string;
    criticalThinkingEvident: boolean;
    perspectivesIntegrated: boolean;
  };
  overallAssessment: {
    score: number;
    level: 'novice' | 'developing' | 'proficient' | 'advanced' | 'exemplary';
    summary: string;
  };
  detailedFeedback: string;
  revisionPriorities: string[];
}
```

### Schema PostgreSQL

```sql
-- Tabla de escenarios de síntesis
CREATE TABLE synthesis_scenarios (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  prompt TEXT NOT NULL,
  type VARCHAR(30) CHECK (type IN ('chronological', 'thematic', 'comparative', 'impact', 'perspectives', 'argumentative', 'explanatory', 'reflective')),
  sources JSONB NOT NULL, -- Array de SynthesisSource
  target_word_count JSONB NOT NULL, -- {min, max}
  difficulty VARCHAR(20) CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  target_age INTEGER[] NOT NULL,
  rubric JSONB NOT NULL,
  educational_focus TEXT[] NOT NULL,
  generated_by_ai BOOLEAN DEFAULT TRUE,
  generation_prompt TEXT,
  created_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_synthesis_scenarios_type (type),
  INDEX idx_synthesis_scenarios_difficulty (difficulty),
  INDEX idx_synthesis_scenarios_created (created_at DESC)
);

-- Tabla de síntesis digitales por estudiantes
CREATE TABLE digital_syntheses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  scenario_id UUID NOT NULL REFERENCES synthesis_scenarios(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  plain_text TEXT NOT NULL,
  word_count INTEGER NOT NULL,
  citations JSONB DEFAULT '[]',
  references JSONB DEFAULT '[]',
  versions_history JSONB DEFAULT '[]',
  current_version INTEGER DEFAULT 1,
  evaluation JSONB,
  score INTEGER NOT NULL DEFAULT 0,
  ml_coins_awarded INTEGER NOT NULL DEFAULT 0,
  time_spent_seconds INTEGER NOT NULL,
  sources_consulted TEXT[] DEFAULT '{}',
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  submitted_at TIMESTAMP,

  INDEX idx_digital_syntheses_student (student_id),
  INDEX idx_digital_syntheses_scenario (scenario_id),
  INDEX idx_digital_syntheses_score (score DESC),
  INDEX idx_digital_syntheses_created (created_at DESC)
);

-- Tabla de logros de síntesis digital
CREATE TABLE synthesis_achievements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  achievement_type VARCHAR(50) NOT NULL,
  achievement_name VARCHAR(100) NOT NULL,
  achievement_description TEXT,
  ml_coins_bonus INTEGER DEFAULT 0,
  criteria_met JSONB NOT NULL,
  earned_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_synthesis_achievements_student (student_id),
  INDEX idx_synthesis_achievements_type (achievement_type),
  UNIQUE (student_id, achievement_type)
);

-- Tabla de analíticas de síntesis
CREATE TABLE synthesis_analytics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  syntheses_count INTEGER DEFAULT 0,
  average_score NUMERIC(5,2),
  total_ml_coins INTEGER DEFAULT 0,
  average_word_count INTEGER DEFAULT 0,
  sources_integrated_avg NUMERIC(3,2),
  originality_avg NUMERIC(5,2),
  plagiarism_incidents INTEGER DEFAULT 0,
  revisions_count INTEGER DEFAULT 0,
  strongest_dimension VARCHAR(50),
  weakest_dimension VARCHAR(50),
  synthesis_competency_level VARCHAR(20),
  updated_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_synthesis_analytics_student_date (student_id, date DESC),
  UNIQUE (student_id, date)
);
```

### Integración GPT-4

```typescript
// Prompt para evaluación de síntesis
const EVALUATE_SYNTHESIS_PROMPT = `
Eres un experto en escritura académica y síntesis de información evaluando la síntesis de un estudiante.

FUENTES ORIGINALES:
${sources.map((s, i) => `Fuente ${i+1}: ${s.title}\\n${s.excerpt}`).join('\\n\\n')}

PROMPT DE SÍNTESIS:
${prompt}

SÍNTESIS DEL ESTUDIANTE:
${studentSynthesis}

RÚBRICA DE EVALUACIÓN:
${JSON.stringify(rubric, null, 2)}

TAREAS:
1. Evalúa INTEGRACIÓN DE FUENTES (0-100):
   - ¿Cuántas fuentes integró efectivamente?
   - ¿El uso está balanceado o domina una fuente?
   - ¿Las fuentes se relacionan o están yuxtapuestas?

2. Evalúa COHERENCIA Y ORGANIZACIÓN (0-100):
   - ¿Hay estructura clara (introducción, desarrollo, conclusión)?
   - ¿Ideas fluyen lógicamente con transiciones efectivas?
   - ¿Responde al prompt?

3. Evalúa ORIGINALIDAD Y SÍNTESIS GENUINA (0-100):
   - ¿Hay síntesis real o solo copia/yuxtaposición?
   - ¿Demuestra insights propios y conexiones originales?
   - ¿Parafrasea efectivamente o copia literalmente?
   - Identifica texto copiado literalmente

4. Evalúa ATRIBUCIÓN Y CITACIÓN (0-100):
   - ¿Ideas de fuentes están correctamente atribuidas?
   - ¿Formato de citación es consistente?
   - ¿Se distingue entre ideas propias y de fuentes?

5. Evalúa CALIDAD DE ESCRITURA (0-100):
   - Gramática, ortografía, puntuación
   - Claridad y vocabulario
   - Estilo académico

6. Evalúa PROFUNDIDAD DE COMPRENSIÓN (0-100):
   - ¿Demuestra comprensión profunda?
   - ¿Integra perspectivas diversas?
   - ¿Hay pensamiento crítico evidente?

PROPORCIONA FEEDBACK:
- Fortalezas específicas (citar ejemplos del texto)
- Áreas de mejora (ubicación específica en texto)
- Sugerencias concretas de revisión
- Evaluación general (novice/developing/proficient/advanced/exemplary)

Responde en JSON estricto siguiendo la estructura GPT4SynthesisValidationResult.
`;
```

### Fórmula de Puntuación

```typescript
function calculateSynthesisScore(
  evaluation: SynthesisEvaluation,
  revisedEffectively: boolean,
  timeSpentSeconds: number
): ScoreBreakdown {
  const baseScore = 30;

  // Integración de fuentes
  const sourcesUsedEffectively = Object.values(evaluation.sourceUsage)
    .filter(s => s.effectiveIntegration).length;
  const sourceBonus = sourcesUsedEffectively * 5; // max 30 ML

  // Dimensiones de calidad
  const coherenceBonus = evaluation.dimensions.coherence.score >= 85 ? 15 :
                         (evaluation.dimensions.coherence.score >= 70 ? 10 : 5);

  const originalityBonus = evaluation.dimensions.originality.score >= 90 ? 20 :
                           (evaluation.dimensions.originality.score >= 75 ? 15 :
                           (evaluation.dimensions.originality.score >= 60 ? 10 : 0));

  const attributionBonus = evaluation.dimensions.attribution.score === 100 ? 12 :
                           (evaluation.dimensions.attribution.score >= 90 ? 8 : 0);

  const writingBonus = evaluation.dimensions.writingQuality.score >= 90 ? 10 :
                       (evaluation.dimensions.writingQuality.score >= 75 ? 6 : 0);

  const comprehensionBonus = evaluation.dimensions.comprehensionDepth.score >= 85 ? 15 :
                             (evaluation.dimensions.comprehensionDepth.score >= 70 ? 10 : 5);

  // Revisión efectiva
  const revisionBonus = revisedEffectively ? 12 : 0;

  // Penalización por plagio
  const plagiarismPenalty = Math.floor(evaluation.plagiarismDetection.percentageCopied / 10) * -5;

  // Bonus por tiempo razonable
  const timeMinutes = timeSpentSeconds / 60;
  const timeBonus = (timeMinutes < 30 && evaluation.overallScore >= 80) ? 8 : 0;

  const totalScore = Math.max(0,
    baseScore +
    Math.min(sourceBonus, 30) +
    coherenceBonus +
    originalityBonus +
    attributionBonus +
    writingBonus +
    comprehensionBonus +
    revisionBonus +
    Math.max(plagiarismPenalty, -25) +
    timeBonus
  );

  return { totalScore, breakdown: { /* ... */ } };
}
```

---

## Riesgos y Mitigaciones

### Riesgo 1: Complejidad de Síntesis para Estudiantes Jóvenes
**Impacto**: Alto
**Probabilidad**: Alta
**Mitigación**:
- Plantilla estructurada con prompts guía para nivel beginner
- Tutorial interactivo paso a paso en primera sesión
- Ejemplos modelo de síntesis excelente para cada tipo
- Scaffolding progresivo: menos estructura a medida que mejoran

### Riesgo 2: Plagio No Intencional
**Impacto**: Medio
**Probabilidad**: Media
**Mitigación**:
- Detección en tiempo real con alertas educativas
- Tutoriales sobre parafraseo efectivo
- Ejemplos de parafraseo vs copia
- Enfoque educativo (no punitivo) en feedback

### Riesgo 3: Frustración por Feedback Negativo
**Impacto**: Medio
**Probabilidad**: Media
**Mitigación**:
- Feedback constructivo y específico (nunca solo "malo")
- Siempre comenzar con fortalezas identificadas
- Sugerencias concretas y accionables
- Permitir revisiones múltiples con mejora visible

---

**Creado**: 2025-10-28
**Última actualización**: 2025-10-28
**Autor**: Equipo GAMILIT - Módulo de Digital Reading
**Revisores**: Equipo Pedagógico, Equipo de IA, Equipo Frontend
