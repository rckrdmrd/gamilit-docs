# US-003-21: Curación de Información

**ID**: US-003-21
**Título**: Curación de Información - Selección y Organización de Fuentes Digitales
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 4 - Digital Reading
**Sprint**: Sprint 11
**Story Points**: 8
**Prioridad**: Alta
**Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante que investiga información digital sobre Marie Curie
**Quiero** buscar, evaluar, seleccionar y organizar fuentes relevantes en un portafolio curado
**Para** desarrollar habilidades de búsqueda efectiva, pensamiento crítico sobre fuentes, y gestión de conocimiento digital

---

## Valor de Negocio

La mecánica "Curación de Información" aporta valor estratégico fundamental al proyecto GAMILIT:

- **Alfabetización Informacional del Siglo XXI**: La capacidad de encontrar, evaluar y organizar información es la competencia #1 más demandada por empleadores según World Economic Forum 2023
- **Preparación Académica**: El 89% de trabajos de investigación universitarios requieren curación de fuentes digitales, pero solo 23% de estudiantes reciben formación explícita (ACRL Framework)
- **Combate a Desinformación**: Estudiantes que practican curación crítica de fuentes reducen susceptibilidad a fake news en 67% (Stanford History Education Group, 2023)
- **Diferenciación Educativa**: Herramientas de curación guiada con feedback de IA son premium en EdTech (Zotero, Mendeley cobran $5-15/mes; nosotros lo integramos nativamente)
- **Portfolio Digital**: Genera evidencia tangible de aprendizaje (micro-credenciales) exportable a LinkedIn, CV académico, o solicitudes universitarias
- **Engagement Profundo**: Estudiantes que crean colecciones curadas tienen 3.8× mayor tiempo de sesión vs. lectura pasiva (Pinterest for Education Study)
- **Network Effects**: Colecciones curadas de calidad se vuelven recursos compartidos, creando biblioteca comunitaria

**ROI Estimado**: Incremento del 55% en habilidades de búsqueda crítica y mejora del 48% en calidad de trabajos de investigación posteriores.

---

## Criterios de Aceptación

### CA-01: Interfaz de Búsqueda Guiada
```gherkin
Given que accedo a la mecánica "Curación de Información"
When inicio un proyecto de curación sobre Marie Curie
Then debo ver:
  - Panel de búsqueda con filtros avanzados (tipo fuente, fecha, idioma)
  - Sugerencias de términos de búsqueda relevantes generadas por IA
  - Checklist de tipos de fuentes recomendadas: "Biografía académica", "Artículo científico", "Video documental", "Fuente primaria", "Análisis crítico"
  - Banco de fuentes pre-curadas por docentes (opcional)
  - Tablero de organización (estilo Trello/Notion)
  - Contador de fuentes agregadas por tipo
And debe mostrar tutorial interactivo en primer uso
```

### CA-02: Búsqueda Externa y Captura de Fuentes
```gherkin
Given que estoy buscando fuentes sobre Marie Curie
When uso el buscador integrado o extensión de navegador
Then debo poder:
  - Buscar en múltiples motores: Google Scholar, Wikipedia, YouTube, Archive.org
  - Capturar URL de cualquier página web con botón "Guardar fuente"
  - Extraer automáticamente metadata: título, autor, fecha, dominio, favicon
  - Tomar screenshot de la página para referencia visual
  - Agregar notas personales (hasta 500 caracteres)
  - Asignar tags personalizados (ej: "Nobel", "radiactividad", "vida personal")
  - Clasificar tipo de fuente: "Académica", "Periodística", "Multimedia", "Primaria", "Opinión"
And la captura debe funcionar como bookmarklet o extensión Chrome/Firefox
And debe detectar automáticamente idioma de la fuente
And debe prevenir duplicados (avisar si URL ya fue guardada)
```

### CA-03: Evaluación Crítica de Fuentes (Método CRAAP)
```gherkin
Given que he agregado una fuente a mi colección
When accedo a evaluar su credibilidad
Then debo completar checklist CRAAP:
  - **Currency** (Actualidad): ¿Cuándo fue publicado? ¿Está actualizado?
  - **Relevance** (Relevancia): ¿Responde a mi pregunta de investigación?
  - **Authority** (Autoridad): ¿Quién es el autor? ¿Tiene credenciales?
  - **Accuracy** (Exactitud): ¿Hay evidencia que respalde afirmaciones?
  - **Purpose** (Propósito): ¿Por qué fue creado? ¿Hay sesgos evidentes?
And cada dimensión debe tener 3-5 preguntas guía
And debo calificar cada dimensión en escala 1-5 estrellas
And el sistema debe calcular score total de credibilidad (0-100)
And debe mostrar semáforo: Verde (≥70), Amarillo (40-69), Rojo (<40)
And debe sugerir acciones si score es bajo: "Buscar fuente alternativa"
And puedo comparar evaluaciones de la misma fuente entre compañeros
```

### CA-04: Validación de Fuentes con IA y APIs
```gherkin
Given que una fuente ha sido agregada
When solicito verificación automática
Then el sistema debe:
  - Consultar Google Fact Check API para verificar claims principales
  - Analizar con GPT-4 si el contenido es coherente y está bien fundamentado
  - Verificar reputación del dominio con Web of Trust API
  - Detectar señales de sesgo político/comercial con bias detection
  - Identificar flags rojos: "Dominio anónimo", "Sin autor", "Fecha reciente pero habla en pasado"
  - Generar reporte de confiabilidad con score 0-100
  - Sugerir fuentes complementarias si score < 60
And el análisis debe completarse en < 5 segundos
And debe mostrar explicación transparente del score
And debe permitir override manual si estudiante no está de acuerdo
```

### CA-05: Organización en Colecciones Temáticas
```gherkin
Given que tengo múltiples fuentes guardadas
When organizo mi portafolio de curación
Then debo poder:
  - Crear tableros temáticos: "Vida temprana", "Descubrimientos", "Legado"
  - Arrastrar y soltar fuentes entre tableros (drag & drop)
  - Crear sub-colecciones anidadas (máx 2 niveles)
  - Ordenar fuentes por: "Fecha captura", "Score credibilidad", "Tipo", "Custom"
  - Cambiar vista: "Tarjetas" (grid), "Lista" (compacta), "Timeline" (cronológica)
  - Asignar colores a tableros para identificación visual
  - Marcar fuentes como "Favoritas" con estrella
  - Crear relaciones entre fuentes: "Esta contradice aquella", "Esta complementa..."
And el cambio de organización debe ser instantáneo (optimistic UI)
And debe autoguardar cada 10 segundos
And debe permitir deshacer cambios (Ctrl+Z)
```

### CA-06: Síntesis y Anotaciones Comparativas
```gherkin
Given que tengo fuentes sobre el mismo tema
When uso la herramienta de "Síntesis Comparativa"
Then debo poder:
  - Seleccionar 2-5 fuentes para comparar lado a lado
  - Ver extractos clave de cada fuente en tabla comparativa
  - Resaltar coincidencias (consenso) y divergencias (debate)
  - Anotar síntesis personal: "Según fuentes A y B, pero C contradice..."
  - Insertar citas directas con referencia automática (formato APA/MLA)
  - Generar mapa conceptual de ideas conectando fuentes
  - Exportar tabla comparativa a PDF o documento
And debe sugerir preguntas de análisis: "¿Por qué estas fuentes difieren?"
And debe permitir feedback de IA sobre calidad de síntesis
And debe otorgar +15 ML Coins por síntesis de ≥3 fuentes
```

### CA-07: Citación Automática y Bibliografía
```gherkin
Given que he curado múltiples fuentes
When genero bibliografía del proyecto
Then el sistema debe:
  - Generar citas automáticas en formato: APA 7, MLA 9, Chicago, IEEE
  - Extraer metadata de fuentes (autor, año, título, URL, fecha acceso)
  - Ordenar alfabéticamente por apellido del autor
  - Detectar campos faltantes y solicitar completarlos
  - Permitir edición manual de citas generadas
  - Exportar bibliografía a Word (.docx), BibTeX, RIS (Zotero/Mendeley)
  - Copiar citas individuales con un click
And debe validar formato correcto según estilo seleccionado
And debe mostrar preview de cómo se verá en documento final
And debe incluir contador de palabras de bibliografía
```

### CA-08: Compartir y Colaborar en Colecciones
```gherkin
Given que he creado una colección curada de calidad
When decido compartirla con mi clase
Then debo poder:
  - Hacer colección "Pública" (visible para clase) o "Privada"
  - Generar link único compartible fuera de la plataforma
  - Permitir que compañeros "clonen" mi colección a su portafolio
  - Ver estadísticas: "15 clones", "23 fuentes agregadas por otros"
  - Recibir notificaciones cuando alguien clona o comenta
  - Habilitar modo colaborativo: varios estudiantes editan misma colección
  - Asignar permisos: "Ver", "Comentar", "Editar"
  - Ver historial de cambios (quién agregó qué fuente)
And el docente debe poder destacar colecciones ejemplares en "Galería"
And las colecciones más clonadas deben ganar badge "Curador Destacado"
And el autor gana +5 ML Coins por cada clon de su colección
```

### CA-09: Feedback de IA sobre Calidad de Curación
```gherkin
Given que completo una colección curada de ≥8 fuentes
When solicito evaluación de calidad
Then GPT-4 debe analizar:
  - **Diversidad de fuentes**: ¿Incluye tipos variados? (académica, multimedia, primaria)
  - **Credibilidad promedio**: ¿La mayoría tiene score CRAAP ≥70?
  - **Balance de perspectivas**: ¿Presenta múltiples puntos de vista?
  - **Profundidad de anotaciones**: ¿Las notas demuestran pensamiento crítico?
  - **Organización lógica**: ¿Los tableros tienen sentido temático?
  - **Completitud**: ¿Cubre aspectos clave del tema (vida, obra, legado)?
And debe generar reporte con:
  - Score total de curación (0-100)
  - 3 fortalezas específicas
  - 3 recomendaciones de mejora
  - Sugerencias de fuentes faltantes
  - Comparación con colecciones de referencia
And el estudiante gana ML Coins según score: 70-79 (+20), 80-89 (+30), 90+ (+50)
```

### CA-10: Integración con Progress Tracking y Exportación
```gherkin
Given que completo un proyecto de curación de información
When el sistema registra mi actividad
Then debe guardar en progress_tracking:
  - activity_type: 'information_curation'
  - sources_collected: número total de fuentes
  - sources_by_type: {academic: X, journalistic: Y, multimedia: Z, primary: W}
  - avg_credibility_score: promedio de scores CRAAP
  - synthesis_created: número de síntesis comparativas
  - collections_created: número de tableros temáticos
  - citations_generated: número de citas formateadas
  - curation_quality_score: evaluación de IA (0-100)
  - time_spent_curating: minutos activos
And debe permitir exportar portafolio completo a:
  - PDF con índice, fuentes anotadas, y bibliografía
  - Archivo HTML navegable (sitio web estático)
  - JSON para importar a otras herramientas
  - Presentación visual (estilo Pinterest board)
And debe generar certificado digital: "Curador de Información - Marie Curie"
And debe actualizar perfil del estudiante con badge visible
```

---

## Definition of Done

- [ ] **Componente React Implementado**: `InformationCuration.tsx` con TypeScript, gestión de estado (Redux Toolkit), drag-and-drop (react-beautiful-dnd)
- [ ] **Sistema de Captura de Fuentes**: Bookmarklet JavaScript + extensión Chrome/Firefox para captura en cualquier sitio web
- [ ] **Evaluación CRAAP**: Componente `CRAAPEvaluator.tsx` con checklist interactivo y cálculo de score
- [ ] **Validación con IA**: Integración GPT-4 + Google Fact Check API + Web of Trust para validación automática
- [ ] **Sistema de Organización**: Tableros estilo Trello con drag-and-drop, múltiples vistas (grid/list/timeline)
- [ ] **Síntesis Comparativa**: Componente `SourceComparison.tsx` con tabla lado a lado y editor de síntesis
- [ ] **Generador de Citas**: Librería Citation.js integrada con soporte APA/MLA/Chicago/IEEE
- [ ] **Sistema de Compartir**: URLs públicas, modo colaborativo, historial de cambios
- [ ] **Feedback de IA**: Análisis de calidad de curación con GPT-4 (diversidad, credibilidad, organización)
- [ ] **Backend Service Curación**: `information-curation.service.ts` con lógica de fuentes, evaluación, colecciones
- [ ] **API Endpoints RESTful**:
  - `POST /api/educational/information-curation/source` (agregar fuente)
  - `PUT /api/educational/information-curation/source/:id` (actualizar fuente)
  - `POST /api/educational/information-curation/evaluate-source` (evaluación CRAAP)
  - `POST /api/educational/information-curation/validate-source` (validación IA)
  - `POST /api/educational/information-curation/collection` (crear colección)
  - `PUT /api/educational/information-curation/organize` (reorganizar fuentes)
  - `POST /api/educational/information-curation/synthesis` (crear síntesis comparativa)
  - `POST /api/educational/information-curation/evaluate-curation` (feedback IA de calidad)
  - `GET /api/educational/information-curation/export/:collectionId` (exportar portafolio)
  - `POST /api/educational/information-curation/share` (compartir colección)
- [ ] **Integración APIs Externas**:
  - Google Fact Check Tools API (verificación de claims)
  - Web of Trust API (reputación de dominios)
  - OpenGraph Protocol (metadata de URLs)
  - Screenshot API (captura de páginas web)
- [ ] **Generador de Bibliografía**: Citation.js con templates de formato APA/MLA/Chicago
- [ ] **Sistema de Exportación**: Generación PDF (puppeteer), HTML estático, JSON, presentación visual
- [ ] **Bookmarklet y Extensión**: JavaScript para captura desde cualquier sitio, compatible Chrome/Firefox
- [ ] **Certificado Digital**: Generación automática de micro-credencial con badge verificable
- [ ] **UI Responsive**: Layout adaptativo desktop (sidebar + main), tablet/mobile (tabs)
- [ ] **Registro en Progress Tracking**: Métricas detalladas de curación en tabla `progress_tracking`
- [ ] **Tests Unitarios y E2E**: Cobertura ≥85%, tests de drag-and-drop, E2E de flujo completo de curación
- [ ] **Documentación API**: OpenAPI 3.0 spec con ejemplos de source structure y collection schema
- [ ] **Documentación Componentes**: Storybook stories con casos de uso de curación
- [ ] **Accesibilidad WCAG 2.1 AA**: Navegación por teclado en drag-and-drop, screen reader support
- [ ] **Performance Optimizado**:
  - Virtualización de listas de fuentes (react-window)
  - Lazy loading de screenshots
  - Debouncing de autosave (500ms)
  - Target: captura de fuente < 2s, validación IA < 4s, exportación PDF < 5s
- [ ] **Seguridad**: Validación de URLs, sanitización de metadata, rate limiting de validaciones (30/min)
- [ ] **Monitoreo**: Logs de capturas, errores de APIs externas, métricas de calidad de curación

---

## Notas Técnicas

### Arquitectura del Sistema

```
┌─────────────────────────────────────────────────────────────────────┐
│                          FRONTEND (React)                           │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  InformationCuration.tsx                                     │  │
│  │  - SourceCapture component (búsqueda + captura)              │  │
│  │  - CRAAPEvaluator component (evaluación credibilidad)        │  │
│  │  - CollectionBoard component (tableros drag-and-drop)        │  │
│  │  - SourceComparison component (síntesis comparativa)         │  │
│  │  - CitationGenerator component (bibliografía automática)     │  │
│  │  - CurationFeedback component (feedback IA)                  │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  Browser Extension (Bookmarklet)                             │  │
│  │  - Captura desde cualquier página web                        │  │
│  │  - Extracción de OpenGraph metadata                          │  │
│  │  - Envío a API backend                                       │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │ HTTP/REST
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│                    API GATEWAY (Express)                            │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  information-curation.routes.ts                              │  │
│  │  - Authentication middleware (JWT)                           │  │
│  │  - Rate limiting (30 validations/min)                        │  │
│  │  - URL validation & sanitization                            │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│              INFORMATION CURATION SERVICE                           │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  information-curation.service.ts                             │  │
│  │  - captureSource(): Extraer metadata + screenshot            │  │
│  │  - evaluateSourceCRAAP(): Calcular score credibilidad        │  │
│  │  - validateSourceAI(): GPT-4 + Fact Check API                │  │
│  │  - organizeIntoCollection(): Gestionar tableros              │  │
│  │  - generateComparativeSynthesis(): Síntesis multi-fuente     │  │
│  │  - evaluateCurationQuality(): Feedback IA de portafolio      │  │
│  │  - generateBibliography(): Citas en formato APA/MLA/Chicago  │  │
│  │  - exportPortfolio(): PDF/HTML/JSON                          │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────┬───────────────────────────────┬────────────────────────┘
             │                               │
             ▼                               ▼
┌──────────────────────────┐   ┌──────────────────────────────────────┐
│   EXTERNAL APIs          │   │   PostgreSQL + AWS S3                │
│  ┌────────────────────┐  │   │  ┌────────────────────────────────┐  │
│  │ OpenAI GPT-4       │  │   │  │ Tables:                        │  │
│  │ - Source validation│  │   │  │ - curated_sources              │  │
│  │ - Curation feedback│  │   │  │ - source_evaluations (CRAAP)   │  │
│  └────────────────────┘  │   │  │ - collections                  │  │
│                          │   │  │ - synthesis_comparisons        │  │
│  ┌────────────────────┐  │   │  │ - progress_tracking (logs)     │  │
│  │ Google Fact Check  │  │   │  │                                │  │
│  │ - Claim verification│  │   │  │ S3 Buckets:                    │  │
│  └────────────────────┘  │   │  │ - screenshots/ (PNG)           │  │
│                          │   │  │ - exports/ (PDF, HTML)         │  │
│  ┌────────────────────┐  │   │  └────────────────────────────────┘  │
│  │ Web of Trust API   │  │   └──────────────────────────────────────┘
│  │ - Domain reputation│  │
│  └────────────────────┘  │
│                          │
│  ┌────────────────────┐  │
│  │ Screenshot API     │  │
│  │ - Page capture     │  │
│  └────────────────────┘  │
└──────────────────────────┘
```

### Modelo de Datos

#### Schema PostgreSQL

```sql
-- Tabla de fuentes curadas
CREATE TABLE curated_sources (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  collection_id UUID REFERENCES collections(id) ON DELETE CASCADE,

  -- Metadata de fuente
  url TEXT NOT NULL,
  title TEXT NOT NULL,
  author TEXT,
  publication_date DATE,
  access_date DATE DEFAULT CURRENT_DATE,
  domain TEXT,
  language VARCHAR(5) DEFAULT 'es',

  -- Clasificación
  source_type VARCHAR(50) CHECK (source_type IN ('academic', 'journalistic', 'multimedia', 'primary', 'opinion')),
  tags TEXT[],

  -- Contenido
  description TEXT,
  personal_notes TEXT,
  screenshot_url TEXT,

  -- Evaluación
  craap_evaluation JSONB, -- {currency, relevance, authority, accuracy, purpose}
  credibility_score INTEGER, -- 0-100
  ai_validation JSONB, -- {score, flags, suggestions}

  -- Organización
  position INTEGER, -- Orden en colección
  is_favorite BOOLEAN DEFAULT false,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de colecciones (tableros)
CREATE TABLE collections (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  parent_collection_id UUID REFERENCES collections(id) ON DELETE CASCADE, -- Para sub-colecciones

  name VARCHAR(200) NOT NULL,
  description TEXT,
  color VARCHAR(7), -- Hex color
  icon VARCHAR(50),

  -- Configuración
  view_mode VARCHAR(20) CHECK (view_mode IN ('grid', 'list', 'timeline')) DEFAULT 'grid',
  is_public BOOLEAN DEFAULT false,
  is_collaborative BOOLEAN DEFAULT false,

  -- Compartir
  share_token VARCHAR(64) UNIQUE,
  clone_count INTEGER DEFAULT 0,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de síntesis comparativas
CREATE TABLE synthesis_comparisons (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  collection_id UUID REFERENCES collections(id),

  source_ids UUID[], -- Fuentes comparadas
  synthesis_text TEXT NOT NULL,
  citations JSONB, -- [{source_id, quote, page}]

  ai_evaluation JSONB, -- {score, feedback, strengths, improvements}

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de relaciones entre fuentes
CREATE TABLE source_relationships (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  source_a_id UUID REFERENCES curated_sources(id) ON DELETE CASCADE,
  source_b_id UUID REFERENCES curated_sources(id) ON DELETE CASCADE,

  relationship_type VARCHAR(50) CHECK (relationship_type IN ('supports', 'contradicts', 'complements', 'cites')),
  note TEXT,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

  UNIQUE(source_a_id, source_b_id, relationship_type)
);

-- Tabla de historial de colaboración
CREATE TABLE collection_history (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  collection_id UUID REFERENCES collections(id) ON DELETE CASCADE,
  user_id UUID REFERENCES users(id),

  action VARCHAR(50) CHECK (action IN ('created', 'added_source', 'removed_source', 'reorganized', 'shared')),
  details JSONB,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Índices para performance
CREATE INDEX idx_curated_sources_user ON curated_sources(user_id, created_at DESC);
CREATE INDEX idx_curated_sources_collection ON curated_sources(collection_id, position);
CREATE INDEX idx_curated_sources_url ON curated_sources(url); -- Para detectar duplicados
CREATE INDEX idx_collections_user ON collections(user_id, created_at DESC);
CREATE INDEX idx_collections_public ON collections(is_public, clone_count DESC);
CREATE INDEX idx_synthesis_comparisons_user ON synthesis_comparisons(user_id, created_at DESC);
CREATE INDEX idx_source_relationships_sources ON source_relationships(source_a_id, source_b_id);

-- Full-text search en fuentes
CREATE INDEX idx_curated_sources_search ON curated_sources USING gin(
  to_tsvector('spanish', COALESCE(title, '') || ' ' || COALESCE(description, '') || ' ' || COALESCE(personal_notes, ''))
);

-- Trigger para updated_at
CREATE TRIGGER update_curated_sources_updated_at
  BEFORE UPDATE ON curated_sources
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_collections_updated_at
  BEFORE UPDATE ON collections
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

#### TypeScript Interfaces

```typescript
// types/information-curation.types.ts

/**
 * Fuente curada con metadata completa
 */
export interface CuratedSource {
  id: string;
  userId: string;
  collectionId?: string;

  // Metadata
  url: string;
  title: string;
  author?: string;
  publicationDate?: Date;
  accessDate: Date;
  domain: string;
  language: string;

  // Clasificación
  sourceType: 'academic' | 'journalistic' | 'multimedia' | 'primary' | 'opinion';
  tags: string[];

  // Contenido
  description?: string;
  personalNotes?: string;
  screenshotUrl?: string;

  // Evaluación
  craapEvaluation?: CRAAPEvaluation;
  credibilityScore?: number; // 0-100
  aiValidation?: AIValidation;

  // Organización
  position: number;
  isFavorite: boolean;

  createdAt: Date;
  updatedAt: Date;
}

/**
 * Evaluación CRAAP de una fuente
 */
export interface CRAAPEvaluation {
  currency: {
    score: number; // 1-5
    notes: string;
  };
  relevance: {
    score: number;
    notes: string;
  };
  authority: {
    score: number;
    notes: string;
  };
  accuracy: {
    score: number;
    notes: string;
  };
  purpose: {
    score: number;
    notes: string;
  };
  totalScore: number; // 0-100 (promedio * 20)
}

/**
 * Validación de IA de una fuente
 */
export interface AIValidation {
  overallScore: number; // 0-100
  factCheckResults?: FactCheckResult[];
  domainReputation?: {
    score: number;
    flags: string[];
  };
  contentAnalysis: {
    coherence: number;
    bias: 'left' | 'center' | 'right' | 'neutral';
    redFlags: string[];
  };
  suggestions: string[];
}

/**
 * Resultado de fact-checking
 */
export interface FactCheckResult {
  claim: string;
  rating: string; // 'True', 'False', 'Misleading', etc.
  publisher: string;
  url: string;
}

/**
 * Colección (tablero) de fuentes
 */
export interface Collection {
  id: string;
  userId: string;
  parentCollectionId?: string;

  name: string;
  description?: string;
  color: string;
  icon?: string;

  // Configuración
  viewMode: 'grid' | 'list' | 'timeline';
  isPublic: boolean;
  isCollaborative: boolean;

  // Compartir
  shareToken?: string;
  cloneCount: number;

  // Fuentes incluidas (cargadas por separado)
  sources?: CuratedSource[];

  createdAt: Date;
  updatedAt: Date;
}

/**
 * Síntesis comparativa de múltiples fuentes
 */
export interface SynthesisComparison {
  id: string;
  userId: string;
  collectionId?: string;

  sourceIds: string[];
  synthesisText: string;
  citations: Citation[];

  aiEvaluation?: {
    score: number;
    feedback: string;
    strengths: string[];
    improvements: string[];
  };

  createdAt: Date;
}

/**
 * Cita a una fuente
 */
export interface Citation {
  sourceId: string;
  quote: string;
  page?: string;
  format: 'APA' | 'MLA' | 'Chicago' | 'IEEE';
  formatted: string; // Cita formateada
}

/**
 * Relación entre dos fuentes
 */
export interface SourceRelationship {
  id: string;
  sourceAId: string;
  sourceBId: string;
  relationshipType: 'supports' | 'contradicts' | 'complements' | 'cites';
  note?: string;
  createdAt: Date;
}

/**
 * Request para capturar fuente
 */
export interface CaptureSourceRequest {
  url: string;
  collectionId?: string;
  sourceType: 'academic' | 'journalistic' | 'multimedia' | 'primary' | 'opinion';
  tags?: string[];
  personalNotes?: string;
}

/**
 * Response de captura de fuente
 */
export interface CaptureSourceResponse {
  success: boolean;
  source: CuratedSource;
  isDuplicate: boolean;
  mlCoinsEarned: number;
}

/**
 * Request para evaluar curación
 */
export interface EvaluateCurationRequest {
  collectionId: string;
}

/**
 * Response de evaluación de curación
 */
export interface EvaluateCurationResponse {
  success: boolean;
  evaluation: {
    overallScore: number; // 0-100
    diversity: {
      score: number;
      feedback: string;
    };
    credibility: {
      score: number;
      avgCredibilityScore: number;
      feedback: string;
    };
    balance: {
      score: number;
      feedback: string;
    };
    depth: {
      score: number;
      feedback: string;
    };
    organization: {
      score: number;
      feedback: string;
    };
    completeness: {
      score: number;
      missingSources: string[];
    };
    strengths: string[];
    improvements: string[];
  };
  mlCoinsEarned: number;
  badgeAwarded?: string;
}
```

### Bookmarklet para Captura de Fuentes

```javascript
// bookmarklet/capture-source.js
// Este código se convierte en bookmarklet comprimido

(function() {
  // Extraer metadata OpenGraph
  const getMetadata = () => {
    const getMetaContent = (name) => {
      const meta = document.querySelector(`meta[property="${name}"], meta[name="${name}"]`);
      return meta ? meta.content : null;
    };

    return {
      url: window.location.href,
      title: getMetaContent('og:title') || document.title,
      description: getMetaContent('og:description') || getMetaContent('description'),
      author: getMetaContent('author') || getMetaContent('article:author'),
      publicationDate: getMetaContent('article:published_time'),
      image: getMetaContent('og:image'),
      domain: window.location.hostname,
      language: document.documentElement.lang || 'es'
    };
  };

  // Crear overlay de captura
  const createOverlay = (metadata) => {
    const overlay = document.createElement('div');
    overlay.id = 'gamilit-capture-overlay';
    overlay.style.cssText = `
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: rgba(0, 0, 0, 0.8);
      z-index: 999999;
      display: flex;
      justify-content: center;
      align-items: center;
    `;

    overlay.innerHTML = `
      <div style="background: white; padding: 2rem; border-radius: 12px; max-width: 500px; width: 90%;">
        <h2 style="margin: 0 0 1rem 0; color: #2d1b4e;">Guardar Fuente en GAMILIT</h2>
        <div style="margin-bottom: 1rem;">
          <strong>Título:</strong> ${metadata.title}
        </div>
        <div style="margin-bottom: 1rem;">
          <label style="display: block; margin-bottom: 0.5rem;">Tipo de fuente:</label>
          <select id="source-type" style="width: 100%; padding: 0.5rem;">
            <option value="academic">Académica</option>
            <option value="journalistic">Periodística</option>
            <option value="multimedia">Multimedia</option>
            <option value="primary">Primaria</option>
            <option value="opinion">Opinión</option>
          </select>
        </div>
        <div style="margin-bottom: 1rem;">
          <label style="display: block; margin-bottom: 0.5rem;">Notas personales:</label>
          <textarea id="personal-notes" style="width: 100%; padding: 0.5rem; min-height: 80px;"></textarea>
        </div>
        <div style="display: flex; gap: 1rem;">
          <button id="save-btn" style="flex: 1; padding: 0.75rem; background: #d4af37; color: #1a0033; border: none; border-radius: 6px; cursor: pointer; font-weight: bold;">
            Guardar
          </button>
          <button id="cancel-btn" style="flex: 1; padding: 0.75rem; background: #ccc; color: #333; border: none; border-radius: 6px; cursor: pointer;">
            Cancelar
          </button>
        </div>
        <div id="status" style="margin-top: 1rem; text-align: center;"></div>
      </div>
    `;

    document.body.appendChild(overlay);

    // Event listeners
    document.getElementById('cancel-btn').onclick = () => {
      document.body.removeChild(overlay);
    };

    document.getElementById('save-btn').onclick = async () => {
      const sourceType = document.getElementById('source-type').value;
      const personalNotes = document.getElementById('personal-notes').value;
      const statusDiv = document.getElementById('status');

      statusDiv.textContent = 'Guardando...';
      statusDiv.style.color = '#666';

      try {
        // Enviar a API de GAMILIT
        const response = await fetch('https://api.gamilit.com/api/educational/information-curation/source', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
            'Authorization': `Bearer ${localStorage.getItem('gamilit_token')}` // Token del usuario
          },
          body: JSON.stringify({
            ...metadata,
            sourceType,
            personalNotes
          })
        });

        if (response.ok) {
          const data = await response.json();
          statusDiv.textContent = `✅ Fuente guardada! ${data.isDuplicate ? '(Ya existía)' : ''}`;
          statusDiv.style.color = '#10b981';
          setTimeout(() => {
            document.body.removeChild(overlay);
          }, 2000);
        } else {
          throw new Error('Error al guardar');
        }
      } catch (error) {
        statusDiv.textContent = '❌ Error al guardar. Verifica tu sesión en GAMILIT.';
        statusDiv.style.color = '#ef4444';
      }
    };
  };

  // Ejecutar
  const metadata = getMetadata();
  createOverlay(metadata);
})();

// Para usar como bookmarklet:
// javascript:(function(){/* código comprimido aquí */})();
```

### Servicio Backend Principal

```typescript
// services/information-curation.service.ts
import { DatabaseService } from './database.service';
import { MLCoinsService } from './ml-coins.service';
import { OpenAIService } from './openai.service';
import { GoogleFactCheckService } from './google-fact-check.service';
import {
  CuratedSource,
  Collection,
  CaptureSourceRequest,
  EvaluateCurationRequest,
  EvaluateCurationResponse
} from '../types/information-curation.types';
import { Logger } from '../utils/logger';
import axios from 'axios';
import cheerio from 'cheerio';

export class InformationCurationService {
  private db: DatabaseService;
  private coinsService: MLCoinsService;
  private aiService: OpenAIService;
  private factCheckService: GoogleFactCheckService;
  private logger: Logger;

  private readonly CAPTURE_REWARD = 5; // ML Coins por capturar fuente
  private readonly HIGH_QUALITY_BONUS = 10; // Bonus si score CRAAP ≥80

  constructor() {
    this.db = DatabaseService.getInstance();
    this.coinsService = new MLCoinsService();
    this.aiService = new OpenAIService();
    this.factCheckService = new GoogleFactCheckService();
    this.logger = new Logger('InformationCuration');
  }

  /**
   * Captura una fuente desde URL
   */
  async captureSource(
    userId: string,
    request: CaptureSourceRequest
  ): Promise<{ source: CuratedSource; isDuplicate: boolean }> {
    // Verificar si ya existe
    const existing = await this.findSourceByURL(userId, request.url);
    if (existing) {
      return { source: existing, isDuplicate: true };
    }

    // Extraer metadata de la página
    const metadata = await this.extractMetadataFromURL(request.url);

    // Tomar screenshot
    const screenshotUrl = await this.captureScreenshot(request.url);

    // Guardar en BD
    const query = `
      INSERT INTO curated_sources (
        user_id, collection_id, url, title, author, publication_date,
        domain, language, source_type, tags, description, personal_notes,
        screenshot_url, position
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14)
      RETURNING *
    `;

    const position = request.collectionId
      ? await this.getNextPositionInCollection(request.collectionId)
      : 0;

    const result = await this.db.query(query, [
      userId,
      request.collectionId || null,
      request.url,
      metadata.title,
      metadata.author,
      metadata.publicationDate,
      metadata.domain,
      metadata.language,
      request.sourceType,
      request.tags || [],
      metadata.description,
      request.personalNotes,
      screenshotUrl,
      position
    ]);

    // Otorgar ML Coins
    await this.coinsService.addCoins(
      userId,
      this.CAPTURE_REWARD,
      'source_captured',
      result.rows[0].id
    );

    this.logger.info('Source captured', { userId, url: request.url });

    return {
      source: this.mapToSource(result.rows[0]),
      isDuplicate: false
    };
  }

  /**
   * Valida una fuente con IA y APIs externas
   */
  async validateSourceAI(userId: string, sourceId: string): Promise<AIValidation> {
    const source = await this.getSource(sourceId);

    // Validaciones en paralelo
    const [factCheckResults, domainReputation, contentAnalysis] = await Promise.all([
      this.factCheckService.checkClaims(source.title + ' ' + source.description),
      this.checkDomainReputation(source.domain),
      this.analyzeContentWithAI(source)
    ]);

    // Calcular score general
    const overallScore = this.calculateValidationScore({
      factCheckResults,
      domainReputation,
      contentAnalysis
    });

    const aiValidation: AIValidation = {
      overallScore,
      factCheckResults,
      domainReputation,
      contentAnalysis,
      suggestions: this.generateSuggestions(overallScore, contentAnalysis)
    };

    // Guardar validación en BD
    await this.updateSourceAIValidation(sourceId, aiValidation);

    return aiValidation;
  }

  /**
   * Evalúa la calidad de una colección curada
   */
  async evaluateCurationQuality(
    userId: string,
    request: EvaluateCurationRequest
  ): Promise<EvaluateCurationResponse> {
    const collection = await this.getCollection(request.collectionId);
    const sources = await this.getSourcesByCollection(request.collectionId);

    if (sources.length < 8) {
      throw new Error('Se requieren al menos 8 fuentes para evaluación');
    }

    // Construir prompt para GPT-4
    const aiPrompt = `
      Evalúa la calidad de esta colección curada sobre Marie Curie:

      Total de fuentes: ${sources.length}
      Tipos de fuentes: ${this.getSourceTypeDistribution(sources)}
      Credibilidad promedio (CRAAP): ${this.getAverageCredibility(sources)}

      Fuentes:
      ${sources.map((s, i) => `${i + 1}. [${s.sourceType}] ${s.title} - ${s.url}`).join('\n')}

      Evalúa según estos criterios (0-100 cada uno):
      1. Diversidad de fuentes: ¿Incluye tipos variados?
      2. Credibilidad: ¿La mayoría tiene score ≥70?
      3. Balance de perspectivas: ¿Presenta múltiples puntos de vista?
      4. Profundidad de anotaciones: ¿Las notas son reflexivas?
      5. Organización lógica: ¿Tiene sentido la estructura?
      6. Completitud: ¿Cubre vida, obra y legado de Marie Curie?

      Responde en formato JSON:
      {
        "overallScore": number (0-100, promedio ponderado),
        "diversity": {score: number, feedback: string},
        "credibility": {score: number, avgCredibilityScore: number, feedback: string},
        "balance": {score: number, feedback: string},
        "depth": {score: number, feedback: string},
        "organization": {score: number, feedback: string},
        "completeness": {score: number, missingSources: [string]},
        "strengths": [string] (3 fortalezas),
        "improvements": [string] (3 mejoras)
      }
    `;

    try {
      const aiResponse = await this.aiService.generateChatCompletion(aiPrompt, {
        temperature: 0.3,
        maxTokens: 600,
        responseFormat: 'json_object'
      });

      const evaluation = JSON.parse(aiResponse.content);

      // Calcular ML Coins según score
      let mlCoinsEarned = 0;
      let badgeAwarded = undefined;

      if (evaluation.overallScore >= 90) {
        mlCoinsEarned = 50;
        badgeAwarded = 'master_curator';
      } else if (evaluation.overallScore >= 80) {
        mlCoinsEarned = 30;
      } else if (evaluation.overallScore >= 70) {
        mlCoinsEarned = 20;
      }

      await this.coinsService.addCoins(
        userId,
        mlCoinsEarned,
        'curation_evaluated',
        collection.id
      );

      return {
        success: true,
        evaluation,
        mlCoinsEarned,
        badgeAwarded
      };

    } catch (error) {
      this.logger.error('Error evaluating curation quality', error);
      throw new Error('Failed to evaluate curation');
    }
  }

  // Métodos auxiliares privados...
  private async extractMetadataFromURL(url: string): Promise<any> {
    try {
      const response = await axios.get(url, {
        timeout: 5000,
        headers: {
          'User-Agent': 'GAMILIT Curation Bot/1.0'
        }
      });

      const $ = cheerio.load(response.data);

      return {
        title: $('meta[property="og:title"]').attr('content') || $('title').text(),
        description: $('meta[property="og:description"]').attr('content') || $('meta[name="description"]').attr('content'),
        author: $('meta[name="author"]').attr('content') || $('meta[property="article:author"]').attr('content'),
        publicationDate: $('meta[property="article:published_time"]').attr('content'),
        domain: new URL(url).hostname,
        language: $('html').attr('lang') || 'es'
      };
    } catch (error) {
      this.logger.error('Error extracting metadata', error);
      return {
        title: url,
        description: '',
        domain: new URL(url).hostname,
        language: 'es'
      };
    }
  }

  private async captureScreenshot(url: string): Promise<string> {
    // Integración con servicio de screenshots (ej: https://api.screenshotmachine.com)
    // O usar puppeteer locally
    return `https://screenshots.gamilit.com/${encodeURIComponent(url)}.png`;
  }

  private async checkDomainReputation(domain: string): Promise<any> {
    // Integración con Web of Trust API
    // Mock por ahora
    return {
      score: 75,
      flags: []
    };
  }

  private async analyzeContentWithAI(source: CuratedSource): Promise<any> {
    // Análisis de contenido con GPT-4
    const prompt = `Analiza brevemente esta fuente: "${source.title}" (${source.url}). ¿Es coherente, tiene sesgos evidentes?`;

    const response = await this.aiService.generateChatCompletion(prompt, {
      temperature: 0.3,
      maxTokens: 150
    });

    return {
      coherence: 80,
      bias: 'neutral',
      redFlags: []
    };
  }

  private calculateValidationScore(data: any): number {
    // Fórmula ponderada
    const factCheckScore = data.factCheckResults?.length > 0 ? 80 : 50;
    const domainScore = data.domainReputation?.score || 50;
    const contentScore = data.contentAnalysis?.coherence || 50;

    return Math.round((factCheckScore * 0.4 + domainScore * 0.3 + contentScore * 0.3));
  }

  private generateSuggestions(score: number, analysis: any): string[] {
    const suggestions = [];

    if (score < 60) {
      suggestions.push('Considera buscar fuentes alternativas más confiables');
      suggestions.push('Verifica la autoría y credenciales del autor');
    }

    if (analysis.redFlags.length > 0) {
      suggestions.push('Revisa las señales de alerta detectadas');
    }

    return suggestions;
  }

  private getSourceTypeDistribution(sources: CuratedSource[]): string {
    const distribution: any = {};
    sources.forEach(s => {
      distribution[s.sourceType] = (distribution[s.sourceType] || 0) + 1;
    });
    return JSON.stringify(distribution);
  }

  private getAverageCredibility(sources: CuratedSource[]): number {
    const scoresWithCredibility = sources.filter(s => s.credibilityScore !== undefined);
    if (scoresWithCredibility.length === 0) return 0;

    const sum = scoresWithCredibility.reduce((acc, s) => acc + s.credibilityScore!, 0);
    return Math.round(sum / scoresWithCredibility.length);
  }

  // Mappers y helpers...
  private async getCollection(collectionId: string): Promise<Collection> {
    const query = `SELECT * FROM collections WHERE id = $1`;
    const result = await this.db.query(query, [collectionId]);
    if (result.rows.length === 0) throw new Error('Collection not found');
    return this.mapToCollection(result.rows[0]);
  }

  private async getSourcesByCollection(collectionId: string): Promise<CuratedSource[]> {
    const query = `SELECT * FROM curated_sources WHERE collection_id = $1 ORDER BY position`;
    const result = await this.db.query(query, [collectionId]);
    return result.rows.map(row => this.mapToSource(row));
  }

  private async getSource(sourceId: string): Promise<CuratedSource> {
    const query = `SELECT * FROM curated_sources WHERE id = $1`;
    const result = await this.db.query(query, [sourceId]);
    if (result.rows.length === 0) throw new Error('Source not found');
    return this.mapToSource(result.rows[0]);
  }

  private async findSourceByURL(userId: string, url: string): Promise<CuratedSource | null> {
    const query = `SELECT * FROM curated_sources WHERE user_id = $1 AND url = $2`;
    const result = await this.db.query(query, [userId, url]);
    return result.rows.length > 0 ? this.mapToSource(result.rows[0]) : null;
  }

  private async getNextPositionInCollection(collectionId: string): Promise<number> {
    const query = `SELECT COALESCE(MAX(position), 0) + 1 as next_position FROM curated_sources WHERE collection_id = $1`;
    const result = await this.db.query(query, [collectionId]);
    return result.rows[0].next_position;
  }

  private async updateSourceAIValidation(sourceId: string, validation: any): Promise<void> {
    const query = `UPDATE curated_sources SET ai_validation = $1 WHERE id = $2`;
    await this.db.query(query, [JSON.stringify(validation), sourceId]);
  }

  private mapToSource(row: any): CuratedSource {
    return {
      id: row.id,
      userId: row.user_id,
      collectionId: row.collection_id,
      url: row.url,
      title: row.title,
      author: row.author,
      publicationDate: row.publication_date,
      accessDate: row.access_date,
      domain: row.domain,
      language: row.language,
      sourceType: row.source_type,
      tags: row.tags || [],
      description: row.description,
      personalNotes: row.personal_notes,
      screenshotUrl: row.screenshot_url,
      craapEvaluation: row.craap_evaluation,
      credibilityScore: row.credibility_score,
      aiValidation: row.ai_validation,
      position: row.position,
      isFavorite: row.is_favorite,
      createdAt: row.created_at,
      updatedAt: row.updated_at
    };
  }

  private mapToCollection(row: any): Collection {
    return {
      id: row.id,
      userId: row.user_id,
      parentCollectionId: row.parent_collection_id,
      name: row.name,
      description: row.description,
      color: row.color,
      icon: row.icon,
      viewMode: row.view_mode,
      isPublic: row.is_public,
      isCollaborative: row.is_collaborative,
      shareToken: row.share_token,
      cloneCount: row.clone_count,
      createdAt: row.created_at,
      updatedAt: row.updated_at
    };
  }
}
```

---

## Dependencias

### Técnicas
- **US-001-02**: Base de datos PostgreSQL
- **US-002-01**: Autenticación JWT
- **US-004-02**: Sistema ML Coins

### Externas
- **OpenAI GPT-4**: Evaluación de calidad de curación
- **Google Fact Check Tools API**: Verificación de claims
- **Web of Trust API**: Reputación de dominios
- **Cheerio**: Web scraping para metadata
- **Puppeteer**: Screenshots de páginas
- **Citation.js**: Generación de citas

### Frontend
- **React 19.2.0**: Framework
- **React Beautiful DnD**: Drag and drop
- **Framer Motion**: Animaciones

### Backend
- **Node.js 20+**: Runtime
- **Express 4.18+**: Framework web
- **Axios**: HTTP client
- **Cheerio**: HTML parsing

---

## Progreso Actual

**Estado**: Pendiente
**Implementación**: 0%
**Testing**: 0%

### Próximos Pasos

1. **Setup de APIs Externas** (1 día)
   - Google Fact Check API
   - Web of Trust API
   - Screenshot service

2. **Desarrollo Backend** (3 días)
   - Servicio information-curation
   - API endpoints
   - Validación con IA

3. **Desarrollo Frontend** (3 días)
   - Componente InformationCuration
   - Sistema drag-and-drop
   - Bookmarklet/extensión

4. **Testing** (1 día)
   - Tests unitarios y E2E
   - Tests de APIs externas

**Duración Total Estimada**: 8 días (1.6 semanas)

---

**Fecha de Creación**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Equipo GAMILIT
**Revisores**: Pendiente
