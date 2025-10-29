# US-003-22: Evaluación de Credibilidad

**ID**: US-003-22
**Título**: Credibility Evaluation - Evaluación de Confiabilidad de Fuentes Digitales
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 4 - Digital Reading
**Sprint**: Sprint 9
**Story Points**: 10
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante desarrollando habilidades de lectura digital
**Quiero** evaluar la credibilidad y confiabilidad de fuentes digitales sobre Marie Curie utilizando criterios sistemáticos de validación
**Para** desarrollar pensamiento crítico digital, identificar fuentes confiables vs no confiables, y tomar decisiones informadas sobre qué información aceptar en línea

---

## Valor de Negocio

Esta mecánica proporciona valor estratégico fundamental al abordar:

- **Alfabetización Digital Crítica**: En la era de desinformación digital masiva, enseñar a estudiantes a evaluar credibilidad de fuentes en línea es una competencia esencial del siglo XXI, alineándose con marcos como el ISTE Digital Citizenship y UNESCO Media and Information Literacy
- **Habilidades de Verificación**: Los estudiantes aprenden metodologías sistemáticas para evaluar credibilidad (criterio CRAAP: Currency, Relevance, Authority, Accuracy, Purpose) aplicables a cualquier fuente digital
- **Integración AI Educativa**: GPT-4 analiza las evaluaciones de los estudiantes y proporciona feedback experto sobre la calidad de su razonamiento crítico, creando experiencias de aprendizaje adaptativas
- **Conexión con Realidad Actual**: Usar contexto de Marie Curie permite explorar cómo desinformación histórica (minimización de contribuciones científicas, distorsión de logros) se relaciona con patrones actuales de desinformación
- **Diferenciación Competitiva**: Primera plataforma educativa K-12 que usa IA generativa para enseñar evaluación sistemática de credibilidad de fuentes digitales con feedback personalizado en tiempo real
- **Protección contra Desinformación**: Estudiantes desarrollan "inmunidad" cognitiva contra desinformación, fake news, y manipulación informativa

**ROI Educativo Esperado**: Mejora del 55% en capacidad de identificación de fuentes confiables, incremento del 60% en uso de criterios sistemáticos de evaluación, y aumento del 40% en escepticismo saludable hacia información en línea. Reducción del 35% en compartir información no verificada (medido por pre/post tests).

---

## Criterios de Aceptación

### CA-01: Presentación de Fuente Digital para Evaluación
**Given** que el estudiante accede a la mecánica de evaluación de credibilidad
**When** se carga la interfaz
**Then** el sistema debe:
- Presentar una fuente digital sobre Marie Curie (artículo web, post de blog, entrada de wiki, publicación de redes sociales, video educativo)
- Mostrar contenido completo con metadatos visibles: URL, autor/organización, fecha de publicación, dominio (.edu, .org, .com)
- Incluir indicadores visuales de tipo de fuente (académica, periodística, blog personal, comercial, redes sociales)
- Presentar elementos contextuales: diseño del sitio, presencia de publicidad, calidad de redacción, referencias/links externos
- Generar fuentes con niveles variables de credibilidad: alta (publicaciones académicas verificadas), media (blogs de divulgación), baja (sitios sin respaldo)
- Mostrar longitud apropiada: 400-600 palabras para análisis completo
- Incluir señales sutiles de credibilidad o problemas: errores tipográficos, lenguaje sensacionalista, falta de fuentes, etc.

### CA-02: Marco de Evaluación CRAAP Sistemático
**Given** que el estudiante está evaluando una fuente digital
**When** accede a las herramientas de evaluación
**Then** el sistema debe proporcionar marco CRAAP con 5 dimensiones:

**1. Currency (Actualidad)**:
- ¿Cuándo fue publicada la información? (fecha exacta visible)
- ¿La información ha sido actualizada recientemente?
- ¿Los enlaces funcionan y son actuales?
- Evaluación: 1-5 estrellas con tooltips explicativos

**2. Relevance (Relevancia)**:
- ¿La información es apropiada para el tema?
- ¿El nivel de profundidad es adecuado?
- ¿A quién está dirigida la información?
- Evaluación: 1-5 estrellas

**3. Authority (Autoridad)**:
- ¿Quién es el autor? (credenciales visibles)
- ¿Qué calificaciones tiene el autor sobre el tema?
- ¿La organización publicadora es reconocida?
- ¿El dominio indica autoridad (.edu, .gov, .org)?
- Evaluación: 1-5 estrellas

**4. Accuracy (Precisión)**:
- ¿La información está respaldada por evidencia?
- ¿Hay citas y referencias verificables?
- ¿El lenguaje es objetivo o emocional?
- ¿Hay errores evidentes (tipográficos, factuales)?
- Evaluación: 1-5 estrellas

**5. Purpose (Propósito)**:
- ¿Cuál es el propósito? (informar, vender, persuadir, entretener)
- ¿Hay sesgo evidente o agenda oculta?
- ¿Hay publicidad o contenido patrocinado?
- Evaluación: Dropdown (Informar/Educar/Persuadir/Vender/Entretener)

- Cada dimensión debe incluir ejemplos visuales de qué buscar
- Tooltips educativos con preguntas guía para cada criterio
- Sistema de puntuación visual acumulativa

### CA-03: Checklist de Señales de Advertencia
**Given** que el estudiante evalúa la credibilidad de la fuente
**When** revisa señales específicas de problemas
**Then** el sistema debe proporcionar checklist interactivo de red flags:
- ☐ URL sospechosa (dominio extraño, errores ortográficos, exceso de números)
- ☐ Sin autor identificable o autor sin credenciales
- ☐ Fecha de publicación ausente o muy antigua
- ☐ Diseño web amateur o excesivos anuncios
- ☐ Lenguaje sensacionalista o emocional extremo
- ☐ Falta de citas o referencias externas
- ☐ Afirmaciones extraordinarias sin evidencia extraordinaria
- ☐ Errores gramaticales o tipográficos frecuentes
- ☐ Llamados a acción de compra o suscripción agresivos
- ☐ Contenido copiado de otras fuentes sin atribución
- ☐ Sesgo político o ideológico evidente
- ☐ Información contradictoria con fuentes establecidas
- Permitir marcar red flags identificadas (mínimo 2, máximo 8)
- Añadir evidencia específica (citar fragmento del texto)
- Indicar nivel de gravedad: leve/moderado/grave

### CA-04: Comparación con Fuentes de Referencia Confiables
**Given** que el estudiante ha evaluado la fuente principal
**When** accede a la sección de verificación cruzada
**Then** el sistema debe:
- Presentar 2 fuentes de referencia confiables sobre el mismo tema (Marie Curie)
- Fuentes de referencia deben ser de alta credibilidad: .edu, publicaciones científicas, instituciones reconocidas
- Crear matriz comparativa con columnas: Fuente evaluada / Referencia 1 / Referencia 2
- Filas de comparación: Hechos clave presentados, Tono, Profundidad, Referencias citadas, Objetividad
- Resaltar coincidencias (verde) y discrepancias (rojo) entre fuentes
- Permitir identificar información en fuente evaluada que contradice referencias confiables
- Solicitar conclusión: ¿Es la fuente original confiable? (Sí/Parcialmente/No)
- Campo de justificación (200-300 caracteres): ¿Por qué llegaste a esa conclusión?

### CA-05: Análisis de Indicadores de Dominio y URL
**Given** que el estudiante analiza la URL de la fuente
**When** revisa el dominio y estructura de la URL
**Then** el sistema debe proporcionar herramientas para analizar:
- Visualización descompuesta de URL: protocolo / dominio / path / parámetros
- Indicador de tipo de dominio con código de colores:
  - Verde: .edu, .gov (alta credibilidad)
  - Amarillo: .org, .net (credibilidad variable)
  - Naranja: .com (requiere escrutinio)
  - Rojo: dominios sospechosos (números excesivos, ortografía extraña)
- Información sobre propietario del dominio (WHOIS simplificado para estudiantes)
- Edad del dominio (reciente vs establecido)
- Presencia de HTTPS (seguridad)
- Preguntas guía: ¿El dominio coincide con el autor/organización? ¿Hay señales de imitación (ej: "gogle.com")?
- Clasificación del estudiante: Dominio confiable / Requiere verificación / Sospechoso

### CA-06: Evaluación con GPT-4 de Razonamiento Crítico
**Given** que el estudiante completa su evaluación de credibilidad
**When** presiona "Validar Evaluación con IA"
**Then** el sistema debe:
- Enviar a GPT-4: fuente original, evaluación CRAAP del estudiante, red flags identificadas, justificación
- Recibir análisis experto de GPT-4 sobre:
  - Precisión de la evaluación de cada dimensión CRAAP
  - Red flags correctamente identificadas vs omitidas
  - Calidad del razonamiento crítico demostrado
  - Sofisticación del análisis (superficial vs profundo)
- Calcular porcentaje de coincidencia entre evaluación del estudiante y análisis experto (0-100%)
- Proporcionar evaluación de credibilidad correcta de la fuente (Alta/Media/Baja/Muy Baja)
- Identificar qué señales el estudiante no detectó
- Validación debe completarse en < 6 segundos en 90% de casos
- En caso de fallo de API, aplicar validación contra rubrica predefinida

### CA-07: Feedback Educativo Detallado y Pedagógico
**Given** que GPT-4 ha validado la evaluación del estudiante
**When** se generan resultados
**Then** el sistema debe proporcionar feedback estructurado sobre:
- **Precisión de Evaluación CRAAP**: Evaluación dimensión por dimensión con explicación de por qué cada puntuación es correcta o incorrecta
- **Detección de Red Flags**: % de señales de advertencia correctamente identificadas
- **Análisis de Autoridad**: Calidad de la evaluación de credenciales del autor
- **Verificación Cruzada**: Efectividad en comparar con fuentes de referencia
- **Razonamiento Crítico**: Profundidad del análisis demostrado (0-100%)
- **Escepticismo Saludable**: Balance entre desconfianza excesiva y credulidad ingenua
- Explicación educativa de por qué la fuente tiene la credibilidad que tiene
- Qué señales específicas indican alta/baja credibilidad
- Comparación con evaluación promedio de estudiantes del mismo grado
- Sugerencias concretas de mejora: "Al evaluar autoridad, verifica si el autor tiene publicaciones previas sobre el tema"
- Ejemplos de qué buscar la próxima vez

### CA-08: Sistema de Puntuación y Recompensas
**Given** que la evaluación ha sido validada
**When** se calcula la puntuación final
**Then** el sistema debe:
- Otorgar puntuación base por completar evaluación: 20 ML Coins
- Bonus por evaluación CRAAP precisa: +3 ML por cada dimensión dentro de ±1 punto de referencia (max 15 ML)
- Bonus por detección de red flags: +4 ML por cada señal correctamente identificada (max 32 ML)
- Bonus por análisis de dominio correcto: +8 ML
- Bonus por verificación cruzada efectiva: +12 ML si conclusión coincide con análisis experto
- Bonus por justificación sólida: +10 ML si razonamiento es lógico y bien fundamentado
- Penalización por falsos positivos: -3 ML por cada red flag marcada incorrectamente
- Bonus por tiempo: +6 ML si completa análisis completo en < 12 minutos
- Mostrar desglose visual de puntuación con iconos educativos
- Actualizar balance de ML Coins en tiempo real con animación
- Máximo posible: 103 ML Coins por evaluación perfecta

### CA-09: Biblioteca de Tipos de Fuentes Digitales
**Given** que el estudiante utiliza la mecánica regularmente
**When** accede a diferentes sesiones
**Then** el sistema debe rotar entre 5 tipos de fuentes digitales:

**1. Artículos Académicos**:
- Dominio .edu o revistas científicas
- Lenguaje técnico, referencias extensas
- Autor con credenciales académicas
- Credibilidad: Alta

**2. Artículos Periodísticos Establecidos**:
- Medios reconocidos (The Guardian, National Geographic)
- Autor identificado con historial
- Citas a expertos, balance editorial
- Credibilidad: Media-Alta

**3. Blogs de Divulgación**:
- Dominio personal o plataforma de blogs
- Autor con expertise variable
- Tono informal, menos referencias formales
- Credibilidad: Media

**4. Sitios Comerciales**:
- Dominio .com con intención de venta
- Sesgo hacia productos/servicios
- Información mezclada con marketing
- Credibilidad: Media-Baja

**5. Redes Sociales/Contenido Viral**:
- Posts, hilos, videos virales
- Autor anónimo o sin verificar
- Información sin fuentes, sensacionalista
- Credibilidad: Baja

- Cada tipo debe tener señales características específicas
- Distribuir tipos equitativamente: cada 5 sesiones, el estudiante debe haber visto los 5 tipos
- Generar contenido con credibilidad variable dentro de cada tipo

### CA-10: Sistema de Logros de Alfabetización Digital
**Given** que el estudiante completa evaluaciones de credibilidad
**When** se evalúan sus logros acumulados
**Then** el sistema debe otorgar badges según criterios:
- **"Verificador Digital"**: Primera evaluación completa con precisión ≥ 70% (25 ML bonus)
- **"Detective de Fuentes"**: Identificar correctamente 30 red flags acumuladas (60 ML bonus)
- **"Escéptico Saludable"**: 5 evaluaciones consecutivas clasificando correctamente credibilidad de fuentes (80 ML bonus)
- **"Experto CRAAP"**: Evaluación perfecta de las 5 dimensiones CRAAP en 3 ocasiones (100 ML bonus)
- **"Guardián de la Verdad"**: 90%+ precisión en 10 evaluaciones de credibilidad (150 ML bonus)
- **"Comparador Crítico"**: 15 verificaciones cruzadas exitosas con fuentes de referencia (70 ML bonus)
- **"Analista de Dominio"**: 20 análisis correctos de URLs y dominios (50 ML bonus)
- **"Inmune a Desinformación"**: Identificar correctamente 100% de fuentes de baja credibilidad en 5 intentos consecutivos (200 ML bonus)
- Animación de desbloqueo con diseño de escudo/verificación digital
- Registro en perfil del estudiante con fecha de obtención
- Compartir logros en dashboard del aula (opcional, con privacidad)

### CA-11: Dashboard de Progreso y Analíticas
**Given** que el estudiante ha evaluado múltiples fuentes
**When** accede a su dashboard de alfabetización digital
**Then** el sistema debe mostrar:
- Línea temporal de evaluaciones con preview de cada fuente
- Gráfico de evolución de precisión en evaluación CRAAP a lo largo del tiempo
- Estadísticas globales: tasa de identificación correcta de credibilidad, dimensión CRAAP más fuerte/débil
- Heatmap de fortalezas por tipo de fuente (académica, periodística, blog, comercial, redes sociales)
- Comparación con promedio de cohorte (mismo grado/edad)
- Tipos de red flags más/menos detectados (con gráfico de barras)
- Tasa de falsos positivos vs falsos negativos
- Mejora porcentual desde primera evaluación
- Proyección de nivel de alfabetización digital: Principiante / Intermedio / Avanzado / Experto
- Filtros: por fecha, por tipo de fuente, por puntuación
- Exportación de progreso a PDF para compartir con docentes/padres
- Recomendaciones personalizadas: "Practica más con fuentes comerciales donde tu precisión es 20% menor"
- Objetivos sugeridos para siguiente nivel

---

## Definition of Done

- [ ] Componente React `CredibilityEvaluationMechanic.tsx` implementado con TypeScript y estado gestionado con Zustand
- [ ] Sistema de generación de fuentes digitales integrado con OpenAI GPT-4 API con prompts para cada tipo de fuente (académica, periodística, blog, comercial, redes sociales)
- [ ] UI de marco CRAAP con 5 dimensiones (sliders de 1-5 estrellas, tooltips educativos, ejemplos visuales)
- [ ] Checklist interactivo de red flags con capacidad de añadir evidencia específica y nivel de gravedad
- [ ] Sistema de análisis de URL y dominio con visualización descompuesta y código de colores de credibilidad
- [ ] Matriz de comparación con fuentes de referencia implementada con tabla responsiva
- [ ] Backend service `CredibilityEvaluationService` con métodos: generateDigitalSource(), validateEvaluation(), analyzeDomain(), compareWithReferences()
- [ ] Endpoints REST implementados: `POST /api/educational/credibility/generate`, `POST /api/educational/credibility/evaluate`, `GET /api/educational/credibility/analytics`
- [ ] Base de datos de fuentes digitales de referencia poblada con ≥ 40 ejemplos verificados por tipo y nivel de credibilidad
- [ ] Integración GPT-4 con manejo robusto de errores, reintentos exponenciales y fallback a validación local
- [ ] Tabla PostgreSQL `credibility_evaluations` con foreign keys a `students` y `gamification_tracking`
- [ ] Sistema de caché de fuentes generadas usando Redis (TTL 30 días)
- [ ] Tests unitarios para generación de fuentes, cálculo de precisión CRAAP, análisis de dominio (coverage ≥ 85%)
- [ ] Tests E2E con Playwright cubriendo flujo completo: generar fuente → evaluar CRAAP → marcar red flags → analizar dominio → comparar con referencias → validar → recibir feedback
- [ ] Documentación API con Swagger/OpenAPI 3.0 incluyendo ejemplos de evaluaciones y respuestas
- [ ] Diseño responsive verificado en móvil (360px), tablet (768px) y desktop (1920px)
- [ ] Accesibilidad WCAG 2.1 AA: navegación por teclado, compatibilidad con lectores de pantalla, contraste ≥ 4.5:1
- [ ] Rate limiting: 12 generaciones/hora por usuario, 35 evaluaciones/hora
- [ ] Performance verificado: generación de fuente < 7s en p95, validación < 6s en p90, carga inicial < 2s
- [ ] Logs de auditoría registrando todas las generaciones y evaluaciones con timestamps
- [ ] Sistema de monitoreo de costos de OpenAI API con alertas cuando gasto supera $45/día

---

## Notas Técnicas

### Arquitectura

```
┌──────────────────┐      ┌─────────────┐      ┌───────────────────────┐
│   Frontend       │─────>│ API Gateway │─────>│ Credibility          │
│  React +TS       │      │  Express    │      │ Evaluation Service    │
│  + CRAAP UI      │      └─────────────┘      └───────────────────────┘
└──────────────────┘              │                       │
                                  │                       ↓
                                  │             ┌───────────────────────┐
                                  │             │ OpenAI GPT-4 API      │
                                  │             │ (Generación +         │
                                  │             │  Validación)          │
                                  │             └───────────────────────┘
                                  │                       │
                                  ↓                       ↓
                          ┌─────────────┐       ┌───────────────────────┐
                          │ PostgreSQL  │<──────│ Cache Layer           │
                          │ Database    │       │ (Redis)               │
                          └─────────────┘       │ - Fuentes generadas   │
                                  │             │ - Evaluaciones        │
                                  ↓             └───────────────────────┘
                          ┌─────────────┐
                          │ Reference   │
                          │ Sources     │
                          │ Database    │
                          └─────────────┘
```

### Modelo de Datos

```typescript
interface DigitalSource {
  id: string;
  type: 'academic' | 'journalistic' | 'blog' | 'commercial' | 'social_media';
  title: string;
  content: string; // 400-600 palabras
  url: string; // URL ficticia pero realista
  domain: string; // Dominio analizable
  metadata: {
    author: string;
    authorCredentials?: string;
    organization?: string;
    publishDate: string;
    lastUpdate?: string;
    hasAdvertising: boolean;
    designQuality: 'professional' | 'amateur' | 'poor';
    citationsCount: number;
    externalLinksCount: number;
  };
  credibilityLevel: 'very_high' | 'high' | 'medium' | 'low' | 'very_low';
  redFlags: Array<{
    type: 'suspicious_url' | 'no_author' | 'no_date' | 'poor_design' | 'sensationalist' |
          'no_citations' | 'errors' | 'sales_focus' | 'plagiarism' | 'bias' | 'contradictions';
    description: string;
    location: string; // Dónde se encuentra la señal
    severity: 'minor' | 'moderate' | 'major';
  }>;
  referenceSources?: Array<{
    id: string;
    title: string;
    url: string;
    credibility: 'very_high';
    keyFactsAlignment: string[]; // Hechos que coinciden o contradicen
  }>;
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  targetAge: number[];
  educationalFocus: string[]; // ["evaluación de autoridad", "análisis de sesgo"]
  generatedByAI: boolean;
  prompt?: string; // Para auditoría
  createdAt: Date;
}

interface CredibilityEvaluation {
  id: string;
  studentId: string;
  sourceId: string;
  craapEvaluation: {
    currency: number; // 1-5
    relevance: number; // 1-5
    authority: number; // 1-5
    accuracy: number; // 1-5
    purpose: 'inform' | 'educate' | 'persuade' | 'sell' | 'entertain';
  };
  identifiedRedFlags: Array<{
    type: string;
    evidence: string; // Fragmento citado
    severity: 'minor' | 'moderate' | 'major';
  }>;
  domainAnalysis: {
    classification: 'trusted' | 'requires_verification' | 'suspicious';
    reasoning: string;
  };
  crossReferenceComparison?: {
    mostReliableSource: string; // ID de fuente de referencia
    justification: string; // 200-300 caracteres
    contradictionsFound: string[];
  };
  finalCredibilityAssessment: 'high' | 'medium' | 'low' | 'very_low';
  justification: string; // 200-300 caracteres
  validationResult?: GPT4ValidationResult;
  precision: {
    craapAccuracy: number; // 0-1
    redFlagDetection: number; // 0-1
    falsePositives: number;
    domainAnalysisCorrect: boolean;
    finalAssessmentCorrect: boolean;
    reasoningQuality: number; // 0-1
    overall: number; // 0-1
  };
  score: number;
  mlCoinsAwarded: number;
  completionTimeSeconds: number;
  createdAt: Date;
  updatedAt: Date;
}

interface GPT4ValidationResult {
  craapEvaluationFeedback: {
    currency: { correctScore: number; studentScore: number; feedback: string };
    relevance: { correctScore: number; studentScore: number; feedback: string };
    authority: { correctScore: number; studentScore: number; feedback: string };
    accuracy: { correctScore: number; studentScore: number; feedback: string };
    purpose: { correctAssessment: string; studentAssessment: string; feedback: string };
  };
  redFlagsAnalysis: {
    correctlyIdentified: string[];
    missed: Array<{ type: string; location: string; whyImportant: string }>;
    falsePositives: Array<{ type: string; whyNotRedFlag: string }>;
  };
  domainAnalysisFeedback: {
    correct: boolean;
    expertAnalysis: string;
    studentMissed: string;
  };
  credibilityAssessment: {
    correctLevel: string;
    studentLevel: string;
    isCorrect: boolean;
    explanation: string;
  };
  reasoningQuality: {
    depth: number; // 0-1
    logicalCoherence: number; // 0-1
    evidenceUse: number; // 0-1
    overall: number; // 0-1
  };
  strengths: string[];
  areasForImprovement: string[];
  pedagogicalSuggestions: string[];
}
```

### Schema PostgreSQL

```sql
-- Tabla de fuentes digitales generadas
CREATE TABLE digital_sources (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  type VARCHAR(30) CHECK (type IN ('academic', 'journalistic', 'blog', 'commercial', 'social_media')),
  title VARCHAR(300) NOT NULL,
  content TEXT NOT NULL,
  url VARCHAR(500) NOT NULL,
  domain VARCHAR(200) NOT NULL,
  metadata JSONB NOT NULL,
  credibility_level VARCHAR(20) CHECK (credibility_level IN ('very_high', 'high', 'medium', 'low', 'very_low')),
  red_flags JSONB NOT NULL DEFAULT '[]',
  reference_sources JSONB DEFAULT '[]',
  difficulty VARCHAR(20) CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  target_age INTEGER[] NOT NULL,
  educational_focus TEXT[] NOT NULL,
  generated_by_ai BOOLEAN DEFAULT TRUE,
  generation_prompt TEXT,
  created_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_digital_sources_type (type),
  INDEX idx_digital_sources_credibility (credibility_level),
  INDEX idx_digital_sources_difficulty (difficulty),
  INDEX idx_digital_sources_created (created_at DESC)
);

-- Tabla de evaluaciones de credibilidad por estudiantes
CREATE TABLE credibility_evaluations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  source_id UUID NOT NULL REFERENCES digital_sources(id) ON DELETE CASCADE,
  craap_evaluation JSONB NOT NULL,
  identified_red_flags JSONB NOT NULL DEFAULT '[]',
  domain_analysis JSONB NOT NULL,
  cross_reference_comparison JSONB,
  final_credibility_assessment VARCHAR(20) CHECK (final_credibility_assessment IN ('high', 'medium', 'low', 'very_low')),
  justification TEXT NOT NULL,
  validation_result JSONB,
  precision JSONB NOT NULL,
  score INTEGER NOT NULL DEFAULT 0,
  ml_coins_awarded INTEGER NOT NULL DEFAULT 0,
  completion_time_seconds INTEGER NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_credibility_evaluations_student (student_id),
  INDEX idx_credibility_evaluations_source (source_id),
  INDEX idx_credibility_evaluations_score (score DESC),
  INDEX idx_credibility_evaluations_precision ((precision->>'overall') DESC),
  INDEX idx_credibility_evaluations_created (created_at DESC)
);

-- Tabla de fuentes de referencia confiables
CREATE TABLE reference_sources (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(300) NOT NULL,
  url VARCHAR(500) NOT NULL,
  domain VARCHAR(200) NOT NULL,
  type VARCHAR(50) NOT NULL,
  organization VARCHAR(200) NOT NULL,
  credibility_rating NUMERIC(3,2) DEFAULT 5.0,
  key_facts JSONB NOT NULL DEFAULT '[]',
  topic VARCHAR(100) NOT NULL,
  verified_by VARCHAR(100),
  verified_date DATE,
  created_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_reference_sources_topic (topic),
  INDEX idx_reference_sources_credibility (credibility_rating DESC)
);

-- Tabla de logros de alfabetización digital
CREATE TABLE credibility_achievements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  achievement_type VARCHAR(50) NOT NULL,
  achievement_name VARCHAR(100) NOT NULL,
  achievement_description TEXT,
  ml_coins_bonus INTEGER DEFAULT 0,
  criteria_met JSONB NOT NULL,
  earned_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_credibility_achievements_student (student_id),
  INDEX idx_credibility_achievements_type (achievement_type),
  UNIQUE (student_id, achievement_type)
);

-- Tabla de analíticas de alfabetización digital
CREATE TABLE credibility_analytics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  evaluations_count INTEGER DEFAULT 0,
  average_precision NUMERIC(5,2),
  total_ml_coins INTEGER DEFAULT 0,
  red_flags_detected INTEGER DEFAULT 0,
  false_positives INTEGER DEFAULT 0,
  source_types_practiced JSONB,
  strongest_craap_dimension VARCHAR(50),
  weakest_craap_dimension VARCHAR(50),
  digital_literacy_level VARCHAR(20),
  updated_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_credibility_analytics_student_date (student_id, date DESC),
  UNIQUE (student_id, date)
);
```

### Integración GPT-4

```typescript
// Prompt para generación de fuente digital
const GENERATE_DIGITAL_SOURCE_PROMPT = `
Eres un generador de contenido educativo especializado en crear fuentes digitales realistas para enseñar alfabetización digital.

Genera una fuente digital ${type} sobre Marie Curie con credibilidad ${credibilityLevel}.

ESPECIFICACIONES:
- Tipo: ${type} (academic/journalistic/blog/commercial/social_media)
- Credibilidad objetivo: ${credibilityLevel} (very_high/high/medium/low/very_low)
- Longitud: 400-600 palabras
- Nivel: ${difficulty} (beginner/intermediate/advanced)
- Edad objetivo: ${targetAge} años

INSTRUCCIONES:
1. Genera contenido realista del tipo especificado
2. Incluye señales de credibilidad apropiadas al nivel objetivo:
   - very_high: dominio .edu, autor con PhD, referencias extensas, lenguaje académico
   - high: medio reconocido, autor con credenciales, citas verificables
   - medium: blog de divulgación, información correcta pero informal, pocas referencias
   - low: sitio comercial, sesgo evidente, información mezclada con marketing
   - very_low: diseño pobre, sin autor, errores factuales, sensacionalismo
3. Inserta red flags sutiles apropiadas al nivel de credibilidad
4. Usa hechos reales sobre Marie Curie mezclados con señales de credibilidad
5. Incluye metadatos realistas: URL, autor, fecha, organización

HECHOS REALES A INCLUIR:
- Nacida en Polonia (1867), trasladada a París (1891)
- Premios Nobel en Física (1903) y Química (1911)
- Descubrimientos: Radio y Polonio
- Primera mujer profesora en la Sorbonne
- Murió por exposición a radiación (1934)

FORMATO JSON:
{
  "title": "string",
  "content": "string (400-600 palabras)",
  "url": "string (URL ficticia realista)",
  "domain": "string",
  "metadata": {
    "author": "string",
    "authorCredentials": "string",
    "organization": "string",
    "publishDate": "YYYY-MM-DD",
    "lastUpdate": "YYYY-MM-DD",
    "hasAdvertising": boolean,
    "designQuality": "professional|amateur|poor",
    "citationsCount": number,
    "externalLinksCount": number
  },
  "redFlags": [
    {
      "type": "string",
      "description": "string",
      "location": "string",
      "severity": "minor|moderate|major"
    }
  ]
}
`;

// Prompt para validación de evaluación
const VALIDATE_CREDIBILITY_EVALUATION_PROMPT = `
Eres un experto en alfabetización digital y pensamiento crítico evaluando el análisis de credibilidad de un estudiante.

FUENTE ORIGINAL:
${sourceContent}

METADATOS:
${JSON.stringify(sourceMetadata, null, 2)}

NIVEL DE CREDIBILIDAD REAL:
${actualCredibilityLevel}

RED FLAGS REALES:
${JSON.stringify(actualRedFlags, null, 2)}

EVALUACIÓN DEL ESTUDIANTE:
CRAAP:
- Currency: ${studentCraap.currency}/5
- Relevance: ${studentCraap.relevance}/5
- Authority: ${studentCraap.authority}/5
- Accuracy: ${studentCraap.accuracy}/5
- Purpose: ${studentCraap.purpose}

Red Flags Identificadas: ${JSON.stringify(studentRedFlags, null, 2)}
Análisis de Dominio: ${JSON.stringify(studentDomainAnalysis, null, 2)}
Evaluación Final: ${studentFinalAssessment}
Justificación: ${studentJustification}

TAREAS:
1. Evalúa la PRECISIÓN de cada dimensión CRAAP
2. Identifica red flags correctamente detectadas vs omitidas
3. Evalúa la calidad del análisis de dominio
4. Valida si la evaluación final de credibilidad es correcta
5. Analiza la CALIDAD del razonamiento crítico:
   - Profundidad de análisis
   - Uso de evidencia específica
   - Coherencia lógica
   - Sofisticación del pensamiento
6. Proporciona FEEDBACK PEDAGÓGICO constructivo

Responde en JSON estricto siguiendo la estructura GPT4ValidationResult.
`;
```

### Fórmula de Puntuación

```typescript
function calculateCredibilityScore(
  craapEvaluation: CRaapEvaluation,
  referenceCraap: CRaapEvaluation,
  identifiedRedFlags: RedFlag[],
  actualRedFlags: RedFlag[],
  domainAnalysisCorrect: boolean,
  finalAssessmentCorrect: boolean,
  reasoningQuality: number,
  completionTimeSeconds: number
): ScoreBreakdown {

  // 1. Puntuación base
  const baseScore = 20;

  // 2. Bonus por evaluación CRAAP precisa
  const craapAccuracy = [
    Math.abs(craapEvaluation.currency - referenceCraap.currency) <= 1,
    Math.abs(craapEvaluation.relevance - referenceCraap.relevance) <= 1,
    Math.abs(craapEvaluation.authority - referenceCraap.authority) <= 1,
    Math.abs(craapEvaluation.accuracy - referenceCraap.accuracy) <= 1,
    craapEvaluation.purpose === referenceCraap.purpose
  ].filter(Boolean).length;
  const craapBonus = craapAccuracy * 3; // 3 ML por dimensión correcta, max 15

  // 3. Bonus por detección de red flags
  const truePositives = identifiedRedFlags.filter(irf =>
    actualRedFlags.some(arf => arf.type === irf.type)
  ).length;
  const redFlagBonus = truePositives * 4; // 4 ML por red flag correcta, max 32

  // 4. Bonus por análisis de dominio
  const domainBonus = domainAnalysisCorrect ? 8 : 0;

  // 5. Bonus por evaluación final correcta
  const assessmentBonus = finalAssessmentCorrect ? 12 : 0;

  // 6. Bonus por calidad de justificación
  const justificationBonus = reasoningQuality >= 0.7 ? 10 : (reasoningQuality >= 0.5 ? 5 : 0);

  // 7. Penalización por falsos positivos
  const falsePositives = identifiedRedFlags.filter(irf =>
    !actualRedFlags.some(arf => arf.type === irf.type)
  ).length;
  const falsePositivePenalty = falsePositives * -3;

  // 8. Bonus por tiempo
  const timeMinutes = completionTimeSeconds / 60;
  const timeBonus = (timeMinutes < 12 && finalAssessmentCorrect) ? 6 : 0;

  // 9. Total
  const totalScore = Math.max(0,
    baseScore +
    craapBonus +
    Math.min(redFlagBonus, 32) +
    domainBonus +
    assessmentBonus +
    justificationBonus +
    falsePositivePenalty +
    timeBonus
  );

  return {
    totalScore,
    breakdown: {
      base: baseScore,
      craap: craapBonus,
      redFlags: Math.min(redFlagBonus, 32),
      domain: domainBonus,
      assessment: assessmentBonus,
      justification: justificationBonus,
      falsePositivePenalty,
      timeBonus
    }
  };
}
```

---

## Riesgos y Mitigaciones

### Riesgo 1: Complejidad del Marco CRAAP para Estudiantes Jóvenes
**Impacto**: Alto
**Probabilidad**: Media
**Mitigación**:
- Tooltips educativos con ejemplos visuales para cada dimensión
- Tutorial interactivo paso a paso en primera sesión
- Niveles de dificultad progresivos (beginner con 3 dimensiones, advanced con 5)
- Feedback pedagógico adaptado a edad del estudiante
- Ejemplos concretos de qué buscar en cada dimensión

### Riesgo 2: Generación de Fuentes Poco Realistas
**Impacto**: Alto
**Probabilidad**: Baja
**Mitigación**:
- Prompts altamente específicos con ejemplos de cada tipo de fuente
- Validación post-generación de calidad antes de mostrar
- Base de datos de referencia de fuentes reales para comparación
- Revisión humana periódica de fuentes más usadas
- Sistema de feedback para reportar fuentes no realistas

### Riesgo 3: Evaluación Subjetiva de Credibilidad
**Impacto**: Medio
**Probabilidad**: Media
**Mitigación**:
- Múltiples evaluadores expertos estableciendo criterios de referencia
- GPT-4 proporciona rango aceptable, no respuesta única
- Énfasis en calidad del razonamiento, no solo respuesta "correcta"
- Permitir evaluaciones válidas con justificaciones sólidas aunque difieran ligeramente

---

## Notas de Implementación

1. **Prioridad de Desarrollo**: Comenzar por tipo "journalistic" (más común) antes de "academic" (más complejo)

2. **Contenido Inicial**: Poblar base de datos con 15 fuentes pre-generadas por tipo verificadas por educadores

3. **Testing de Prompts**: Iterar prompts de generación con expertos en alfabetización digital antes de implementación completa

4. **Accesibilidad**: Sistema de evaluación debe ser navegable por teclado, compatible con lectores de pantalla

5. **Integración Curricular**: Alinear con estándares ISTE Digital Citizenship y AASL Information Literacy

6. **Escalabilidad**: Preparar para futuro soporte multilingüe y adaptación a otros temas más allá de Marie Curie

---

**Creado**: 2025-10-28
**Última actualización**: 2025-10-28
**Autor**: Equipo GAMILIT - Módulo de Digital Reading
**Revisores**: Equipo Pedagógico, Equipo de IA, Equipo Frontend
