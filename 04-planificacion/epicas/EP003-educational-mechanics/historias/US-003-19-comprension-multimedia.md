# US-003-19: Comprensión Multimedia

**ID**: US-003-19
**Título**: Comprensión Multimedia - Análisis de Contenido Multimodal
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 4 - Digital Reading
**Sprint**: Sprint 10
**Story Points**: 10
**Prioridad**: Alta
**Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante que practica comprensión en entornos digitales multimediales
**Quiero** analizar y sintetizar información de videos, audios e imágenes sobre Marie Curie con herramientas interactivas
**Para** desarrollar habilidades de comprensión multimedia y alfabetización digital en múltiples formatos

---

## Valor de Negocio

La mecánica "Comprensión Multimedia" proporciona valor crítico al proyecto GAMILIT:

- **Alfabetización Digital del Siglo XXI**: Entrena competencias esenciales para consumir y analizar información multimedia en contextos académicos y profesionales modernos
- **Engagement Multimodal**: El uso de videos, audios e imágenes aumenta la retención de información en un 65% comparado con texto solo (Mayer's Multimedia Learning Theory)
- **Preparación PISA Digital**: Alineado con el nuevo componente de lectura digital de PISA que incluye interpretación de gráficos, videos y contenido multimedia
- **Diferenciación Educativa**: Pocas plataformas integran análisis multimedia estructurado con feedback personalizado y herramientas de anotación sincronizadas
- **Inclusión Educativa**: Beneficia a estudiantes con diferentes estilos de aprendizaje (visual, auditivo, kinestésico) y necesidades especiales
- **Desarrollo de Pensamiento Crítico**: Fomenta análisis comparativo entre formatos y síntesis de información dispersa en múltiples medios
- **Datos de Aprendizaje Rico**: Captura patrones de interacción multimedia (pausas, retrocesos, anotaciones) para optimizar contenidos futuros

**ROI Estimado**: Incremento del 45% en engagement multimedia y mejora del 38% en retención de conceptos complejos según estudios de aprendizaje multimodal.

---

## Criterios de Aceptación

### CA-01: Presentación de Contenido Multimedia
```gherkin
Given que soy un estudiante autenticado en el módulo de lectura digital
When accedo a la mecánica "Comprensión Multimedia"
Then debo ver una interfaz con:
  - Reproductor multimedia principal (video/audio) con controles avanzados
  - Galería de imágenes relacionadas (miniaturas)
  - Panel de preguntas de análisis contextual
  - Área de anotaciones temporales (timeline)
  - Contador de progreso multimedia consumido
  - Tema visual maya/Marie Curie integrado
And el contenido debe cargarse en formato adaptativo según conexión
```

### CA-02: Controles Avanzados del Reproductor Multimedia
```gherkin
Given que estoy visualizando un video/audio sobre Marie Curie
When interactúo con el reproductor multimedia
Then debo poder:
  - Reproducir/pausar con barra espaciadora
  - Ajustar velocidad de reproducción (0.5×, 0.75×, 1×, 1.25×, 1.5×, 2×)
  - Activar/desactivar subtítulos en español
  - Navegar con timeline interactivo (drag o click)
  - Retroceder/avanzar 10 segundos (teclas ← →)
  - Ver timestamps de momentos clave marcados
  - Capturar screenshots con timestamping
And los controles deben ser táctiles y accesibles (mobile-first)
And el estado de reproducción debe persistir si salgo y vuelvo
```

### CA-03: Sistema de Anotaciones Temporales
```gherkin
Given que estoy visualizando contenido multimedia
When pauso en un momento específico y presiono "Anotar"
Then debo poder:
  - Crear una nota de texto (hasta 300 caracteres)
  - Asociar la nota al timestamp exacto del video/audio
  - Marcar la nota como "concepto clave", "pregunta", o "reflexión"
  - Agregar tags personalizados (ej: "radiactividad", "Nobel")
  - Ver la anotación reflejada en el timeline como marcador visual
And las anotaciones deben guardarse en tiempo real
And al hacer click en una anotación del timeline, debe saltar a ese momento
And debe mostrar contador de anotaciones realizadas
```

### CA-04: Análisis de Imágenes y Gráficos
```gherkin
Given que tengo una galería de imágenes relacionadas al contenido
When selecciono una imagen (ej: diagrama de experimento de Marie Curie)
Then debo poder:
  - Verla en modal ampliado con zoom y pan
  - Leer descripción contextual de la imagen
  - Responder preguntas de análisis visual específicas
  - Marcar áreas de la imagen con hotspots anotados
  - Comparar lado a lado dos imágenes relacionadas
  - Descargar imagen con anotaciones para estudio posterior
And las preguntas deben evaluar interpretación visual, no solo descripción
And debe registrar tiempo de análisis por imagen
```

### CA-05: Preguntas de Comprensión Multimodal
```gherkin
Given que he consumido contenido multimedia (video + imágenes)
When accedo a las preguntas de comprensión
Then debo ver preguntas que requieren:
  - Síntesis de información de video + imagen (ej: "Según el video y el diagrama, ¿cómo...")
  - Comparación entre formatos (ej: "¿Qué muestra la imagen que no menciona el audio?")
  - Interpretación de visualizaciones (gráficos, tablas, diagramas)
  - Secuenciación de eventos presentados en diferentes medios
  - Identificación de contradicciones entre formatos
And las preguntas deben estar sincronizadas con los medios (link a timestamps)
And debe permitir revisar contenido multimedia durante respuesta
And las respuestas deben validarse automáticamente (opción múltiple) o con IA (abiertas)
```

### CA-06: Sincronización Multimedia Multipantalla
```gherkin
Given que estoy analizando contenido multimedia
When reproduzco un video sobre el descubrimiento del radio
Then el sistema debe:
  - Mostrar automáticamente imágenes relevantes en momentos clave del video
  - Resaltar transcripción sincronizada con el audio (karaoke-style)
  - Mostrar gráficos animados que complementan narración
  - Permitir pausar video para explorar imagen relacionada sin perder contexto
And la sincronización debe ser precisa (±500ms)
And debe funcionar en tablet con vista split-screen optimizada
```

### CA-07: Herramienta de Captura y Síntesis
```gherkin
Given que he consumido múltiples elementos multimedia
When accedo a la herramienta de "Síntesis Multimedia"
Then debo poder:
  - Ver mis anotaciones agrupadas por tema/tag
  - Crear una síntesis escrita combinando información de todos los medios
  - Referenciar timestamps específicos de video/audio en mi síntesis
  - Insertar imágenes analizadas como evidencia visual
  - Comparar mi síntesis con un modelo de respuesta ejemplar
  - Recibir feedback de IA sobre completitud de síntesis multimodal
And la síntesis debe tener editor rich text (negrita, listas, citas)
And debe validar que incluye información de al menos 2 formatos distintos
And debe otorgar bonus por integración efectiva de múltiples medios
```

### CA-08: Sistema de Puntuación Multimedia
```gherkin
Given que completo un ejercicio de comprensión multimedia
When el sistema calcula mi puntuación
Then debe considerar:
  - Respuestas correctas en preguntas multimodales: +20 ML cada una
  - Calidad de anotaciones (relevancia, profundidad): +5-15 ML
  - Análisis de imágenes (precisión, insights): +15 ML por imagen
  - Síntesis multimedia (integración de formatos): +30 ML
  - Bonus por consumir 100% del contenido: +20 ML
  - Bonus por velocidad (completar < 20 min): +10 ML
  - Penalización por saltar contenido crítico: -10 ML
  - Mínimo garantizado: 20 ML Coins
And la fórmula debe mostrarse transparentemente al finalizar
And debe registrarse en progress_tracking con métricas multimedia
```

### CA-09: Accesibilidad y Formatos Alternativos
```gherkin
Given que tengo necesidades de accesibilidad específicas
When accedo al contenido multimedia
Then el sistema debe ofrecer:
  - Subtítulos en español (sincronizados automáticamente)
  - Transcripción completa navegable por párrafos
  - Descripciones de audio para imágenes (alt text extendido)
  - Modo de alto contraste para visualizaciones
  - Navegación completa por teclado (Tab, Enter, Space, Arrows)
  - Compatibilidad con screen readers (ARIA labels)
  - Opción de pausar animaciones automáticas
And debe cumplir WCAG 2.1 Nivel AA
And debe funcionar con lectores de pantalla (NVDA, JAWS)
```

### CA-10: Integración con Progress Tracking y Analytics
```gherkin
Given que completo un ejercicio de comprensión multimedia
When se registran mis resultados
Then el sistema debe guardar en progress_tracking:
  - activity_type: 'multimedia_comprehension'
  - multimedia_consumed: {video_minutes, images_analyzed, audio_minutes}
  - annotations_created: número y distribución temporal
  - synthesis_quality_score: evaluación de síntesis multimodal
  - time_spent_per_format: {video: X min, images: Y min, synthesis: Z min}
  - interaction_patterns: {pauses, rewinds, speed_changes}
  - comprehension_accuracy: porcentaje de respuestas correctas
  - multimodal_integration_score: capacidad de sintetizar entre formatos
And debe actualizar métricas globales de alfabetización digital
And debe alimentar sistema de recomendaciones multimedia
And los datos deben visualizarse en dashboard docente con heatmaps de engagement
```

---

## Definition of Done

- [ ] **Componente React Implementado**: `MultimediaComprehension.tsx` con TypeScript, React Player (video/audio), y Lightbox para imágenes
- [ ] **Sistema de Anotaciones Temporales**: Componente `TimelineAnnotations.tsx` con sincronización precisa (±500ms) y persistencia en tiempo real
- [ ] **Reproductor Multimedia Avanzado**: Controles custom sobre React Player, hotkeys, velocidad variable, y captura de screenshots
- [ ] **Analizador de Imágenes**: Componente `ImageAnalyzer.tsx` con zoom, pan, hotspots anotables, y comparación lado a lado
- [ ] **Editor de Síntesis**: Integración TipTap con inserción de referencias multimedia (timestamps, imágenes)
- [ ] **Backend Service Multimedia**: `multimedia-comprehension.service.ts` con procesamiento de anotaciones, validación de síntesis, y cálculo de engagement
- [ ] **API Endpoints RESTful**:
  - `GET /api/educational/multimedia-comprehension/content/:contentId` (obtener multimedia)
  - `POST /api/educational/multimedia-comprehension/annotate` (crear anotación temporal)
  - `GET /api/educational/multimedia-comprehension/annotations/:attemptId` (obtener anotaciones)
  - `POST /api/educational/multimedia-comprehension/analyze-image` (registrar análisis de imagen)
  - `POST /api/educational/multimedia-comprehension/submit-synthesis` (validar síntesis)
  - `POST /api/educational/multimedia-comprehension/complete` (completar ejercicio)
- [ ] **Validación de Síntesis con IA**: Integración GPT-4 para evaluar integración multimodal, coherencia, y completitud
- [ ] **Sistema de Subtítulos**: Integración con formato WebVTT, sincronización automática, y edición de timestamps
- [ ] **Transcripción Navegable**: Generación automática con Whisper API (futuro) o carga manual, con scroll-to-timestamp
- [ ] **Almacenamiento Multimedia**: Integración con AWS S3 o CloudFlare Stream para videos, con CDN para imágenes
- [ ] **UI Responsive Multimedios**: Layout adaptativo para desktop (split-screen), tablet (stack vertical), mobile (tabs)
- [ ] **Sistema de Hotkeys**: Implementación completa de atajos de teclado (Space, ←→, M, F, S) con overlay de ayuda
- [ ] **Registro en Progress Tracking**: Métricas detalladas de engagement multimedia en tabla `progress_tracking`
- [ ] **Tests Unitarios y E2E**: Cobertura ≥85% con Jest, tests de integración multimedia, y E2E Playwright de flujo completo
- [ ] **Documentación API**: OpenAPI 3.0 spec con ejemplos de multimedia content structure y annotation schema
- [ ] **Documentación Componentes**: Storybook stories con casos de uso multimedia, guía de accesibilidad
- [ ] **Accesibilidad WCAG 2.1 AA**: Subtítulos, transcripciones, navegación por teclado, compatibilidad screen readers
- [ ] **Performance Optimizado**:
  - Lazy loading de videos (thumbnail preview)
  - Adaptive bitrate streaming (HLS/DASH)
  - Image lazy loading y responsive images (srcset)
  - Preload de siguiente contenido multimedia
  - Target: video start < 2s, image load < 500ms
- [ ] **Offline Support**: Cache de transcripciones y anotaciones con Service Workers
- [ ] **Monitoreo Multimedia**: Logs de buffering, errores de carga, analytics de engagement (watch time, completion rate)

---

## Notas Técnicas

### Arquitectura del Sistema

```
┌─────────────────────────────────────────────────────────────────────┐
│                          FRONTEND (React)                           │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  MultimediaComprehension.tsx                                 │  │
│  │  - MediaPlayer component (React Player wrapper)              │  │
│  │  - TimelineAnnotations component (temporal markers)          │  │
│  │  - ImageGallery component (lightbox + analysis)             │  │
│  │  - SynthesisEditor component (TipTap + multimedia refs)     │  │
│  │  - ComprehensionQuestions component (multimodal q's)        │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │ HTTP/REST + WebSocket (real-time annotations)
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│                    API GATEWAY (Express)                            │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  multimedia-comprehension.routes.ts                          │  │
│  │  - Authentication middleware (JWT)                           │  │
│  │  - Rate limiting (video streaming: 100 req/min)             │  │
│  │  - Multipart upload handling (images)                       │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│              MULTIMEDIA COMPREHENSION SERVICE                       │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  multimedia-comprehension.service.ts                         │  │
│  │  - getMultimediaContent(): Cargar videos/imágenes/audios    │  │
│  │  - saveAnnotation(): Guardar anotación temporal             │  │
│  │  - analyzeImage(): Registrar análisis de imagen             │  │
│  │  - validateSynthesis(): Validar síntesis multimodal con IA  │  │
│  │  - calculateMultimediaScore(): Fórmula de puntuación        │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────┬───────────────────────────────┬────────────────────────┘
             │                               │
             ▼                               ▼
┌──────────────────────────┐   ┌──────────────────────────────────────┐
│   OPENAI GPT-4 API       │   │   PostgreSQL + AWS S3                │
│  ┌────────────────────┐  │   │  ┌────────────────────────────────┐  │
│  │ multimedia-ai.svc  │  │   │  │ Tables:                        │  │
│  │ - validateSynthesis│  │   │  │ - multimedia_content           │  │
│  │ - scoreIntegration │  │   │  │ - multimedia_annotations       │  │
│  │ - feedbackGen      │  │   │  │ - progress_tracking (logs)     │  │
│  └────────────────────┘  │   │  │                                │  │
│                          │   │  │ S3 Buckets:                    │  │
│   WHISPER API (future)   │   │  │ - videos/ (MP4, WebM)          │  │
│  ┌────────────────────┐  │   │  │ - audios/ (MP3, OGG)           │  │
│  │ - transcribeAudio  │  │   │  │ - images/ (JPG, PNG, WebP)     │  │
│  └────────────────────┘  │   │  └────────────────────────────────┘  │
└──────────────────────────┘   └──────────────────────────────────────┘
```

### Modelo de Datos

#### Schema PostgreSQL

```sql
-- Tabla de contenido multimedia
CREATE TABLE multimedia_content (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(200) NOT NULL,
  description TEXT,
  topic VARCHAR(100) DEFAULT 'marie_curie',
  difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('beginner', 'intermediate', 'advanced')),

  -- Recursos multimedia
  video_url TEXT,
  video_duration_seconds INTEGER,
  audio_url TEXT,
  audio_duration_seconds INTEGER,
  images JSONB, -- [{url, caption, analysis_questions}]

  -- Subtítulos y transcripción
  subtitles_url TEXT, -- WebVTT file
  transcript_url TEXT, -- VTT or SRT

  -- Metadatos
  key_moments JSONB, -- [{timestamp, title, description}]
  learning_objectives TEXT[],

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  is_active BOOLEAN DEFAULT true
);

-- Tabla de anotaciones temporales
CREATE TABLE multimedia_annotations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  content_id UUID REFERENCES multimedia_content(id) ON DELETE CASCADE,
  attempt_id UUID,

  -- Anotación
  timestamp_seconds DECIMAL(10,3) NOT NULL, -- Precisión de milisegundos
  annotation_text TEXT NOT NULL,
  annotation_type VARCHAR(50) CHECK (annotation_type IN ('concept', 'question', 'reflection', 'note')),
  tags TEXT[],

  -- Metadata
  media_type VARCHAR(20) CHECK (media_type IN ('video', 'audio')),
  screenshot_url TEXT, -- Si capturaron screenshot

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de análisis de imágenes
CREATE TABLE multimedia_image_analysis (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  content_id UUID REFERENCES multimedia_content(id) ON DELETE CASCADE,
  attempt_id UUID,

  image_url TEXT NOT NULL,
  time_spent_seconds INTEGER,
  hotspots_marked JSONB, -- [{x, y, note}]
  analysis_responses JSONB, -- [{question_id, answer, is_correct}]

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de síntesis multimodal
CREATE TABLE multimedia_synthesis (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  content_id UUID REFERENCES multimedia_content(id) ON DELETE CASCADE,
  attempt_id UUID,

  synthesis_text TEXT NOT NULL,
  multimedia_references JSONB, -- [{type: 'video'|'image'|'audio', ref: timestamp|url, note}]
  word_count INTEGER,

  -- Evaluación IA
  ai_evaluation JSONB, -- {score, feedback, strengths, improvements}
  integration_score INTEGER, -- 0-100: qué tan bien integró múltiples formatos

  submitted_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Índices para performance
CREATE INDEX idx_multimedia_content_active ON multimedia_content(is_active, difficulty_level);
CREATE INDEX idx_annotations_user_content ON multimedia_annotations(user_id, content_id);
CREATE INDEX idx_annotations_attempt ON multimedia_annotations(attempt_id);
CREATE INDEX idx_image_analysis_attempt ON multimedia_image_analysis(attempt_id);
CREATE INDEX idx_synthesis_user ON multimedia_synthesis(user_id, submitted_at DESC);

-- Trigger para updated_at
CREATE TRIGGER update_multimedia_content_updated_at
  BEFORE UPDATE ON multimedia_content
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

#### TypeScript Interfaces

```typescript
// types/multimedia-comprehension.types.ts

/**
 * Contenido multimedia completo
 */
export interface MultimediaContent {
  id: string;
  title: string;
  description: string;
  topic: 'marie_curie' | 'general';
  difficultyLevel: 'beginner' | 'intermediate' | 'advanced';

  // Recursos
  videoUrl?: string;
  videoDurationSeconds?: number;
  audioUrl?: string;
  audioDurationSeconds?: number;
  images: MultimediaImage[];

  // Subtítulos y transcripción
  subtitlesUrl?: string; // WebVTT
  transcriptUrl?: string;
  transcript?: TranscriptSegment[]; // Cargado en cliente

  // Metadata
  keyMoments: KeyMoment[];
  learningObjectives: string[];

  createdAt: Date;
  isActive: boolean;
}

/**
 * Imagen multimedia con metadata
 */
export interface MultimediaImage {
  url: string;
  caption: string;
  analysisQuestions?: ImageAnalysisQuestion[];
  width?: number;
  height?: number;
}

/**
 * Pregunta de análisis de imagen
 */
export interface ImageAnalysisQuestion {
  id: string;
  question: string;
  type: 'multiple-choice' | 'hotspot-marking' | 'open-ended';
  options?: string[];
  correctAnswer?: string | string[];
  explanation?: string;
}

/**
 * Momento clave del video/audio
 */
export interface KeyMoment {
  timestamp: number; // Segundos
  title: string;
  description: string;
  type: 'concept' | 'example' | 'transition' | 'question';
}

/**
 * Segmento de transcripción
 */
export interface TranscriptSegment {
  id: string;
  startTime: number;
  endTime: number;
  text: string;
  speaker?: string;
}

/**
 * Anotación temporal del estudiante
 */
export interface MultimediaAnnotation {
  id: string;
  userId: string;
  contentId: string;
  attemptId: string;

  timestampSeconds: number;
  annotationText: string;
  annotationType: 'concept' | 'question' | 'reflection' | 'note';
  tags: string[];

  mediaType: 'video' | 'audio';
  screenshotUrl?: string;

  createdAt: Date;
}

/**
 * Análisis de imagen realizado
 */
export interface ImageAnalysis {
  id: string;
  userId: string;
  contentId: string;
  attemptId: string;

  imageUrl: string;
  timeSpentSeconds: number;
  hotspotsMarked: ImageHotspot[];
  analysisResponses: ImageAnalysisResponse[];

  createdAt: Date;
}

/**
 * Hotspot marcado en imagen
 */
export interface ImageHotspot {
  x: number; // Porcentaje (0-100)
  y: number; // Porcentaje (0-100)
  note: string;
}

/**
 * Respuesta a pregunta de análisis de imagen
 */
export interface ImageAnalysisResponse {
  questionId: string;
  answer: string | string[];
  isCorrect: boolean;
}

/**
 * Síntesis multimodal del estudiante
 */
export interface MultimediaSynthesis {
  id: string;
  userId: string;
  contentId: string;
  attemptId: string;

  synthesisText: string;
  multimediaReferences: MultimediaReference[];
  wordCount: number;

  aiEvaluation?: {
    score: number;
    feedback: string;
    strengths: string[];
    improvements: string[];
  };
  integrationScore?: number; // 0-100

  submittedAt: Date;
}

/**
 * Referencia multimedia en síntesis
 */
export interface MultimediaReference {
  type: 'video' | 'audio' | 'image';
  reference: string; // Timestamp (HH:MM:SS) o URL
  note: string;
}

/**
 * Request para guardar anotación
 */
export interface SaveAnnotationRequest {
  attemptId: string;
  contentId: string;
  timestampSeconds: number;
  annotationText: string;
  annotationType: 'concept' | 'question' | 'reflection' | 'note';
  tags?: string[];
  mediaType: 'video' | 'audio';
  screenshotUrl?: string;
}

/**
 * Request para validar síntesis
 */
export interface ValidateSynthesisRequest {
  attemptId: string;
  contentId: string;
  synthesisText: string;
  multimediaReferences: MultimediaReference[];
}

/**
 * Response de validación de síntesis
 */
export interface ValidateSynthesisResponse {
  success: boolean;
  evaluation: {
    score: number;
    feedback: string;
    strengths: string[];
    improvements: string[];
  };
  integrationScore: number;
  mlCoinsEarned: number;
  newTotalCoins: number;
}
```

### Integración React Player

```typescript
// components/multimedia/MediaPlayer.tsx
import React, { useState, useRef, useCallback } from 'react';
import ReactPlayer from 'react-player';
import { MultimediaContent, MultimediaAnnotation } from '../../types/multimedia-comprehension.types';
import screenfull from 'screenfull';

interface MediaPlayerProps {
  content: MultimediaContent;
  annotations: MultimediaAnnotation[];
  onAnnotate: (timestamp: number) => void;
  onProgress: (progress: { playedSeconds: number; played: number }) => void;
}

export const MediaPlayer: React.FC<MediaPlayerProps> = ({
  content,
  annotations,
  onAnnotate,
  onProgress
}) => {
  const playerRef = useRef<ReactPlayer>(null);
  const [playing, setPlaying] = useState(false);
  const [volume, setVolume] = useState(0.8);
  const [playbackRate, setPlaybackRate] = useState(1.0);
  const [seeking, setSeeking] = useState(false);
  const [currentTime, setCurrentTime] = useState(0);

  // Hotkeys
  const handleKeyDown = useCallback((e: KeyboardEvent) => {
    if (e.target instanceof HTMLInputElement || e.target instanceof HTMLTextAreaElement) {
      return; // No interferir con inputs
    }

    switch (e.key) {
      case ' ':
        e.preventDefault();
        setPlaying(prev => !prev);
        break;
      case 'ArrowLeft':
        e.preventDefault();
        playerRef.current?.seekTo(currentTime - 10, 'seconds');
        break;
      case 'ArrowRight':
        e.preventDefault();
        playerRef.current?.seekTo(currentTime + 10, 'seconds');
        break;
      case 'f':
      case 'F':
        e.preventDefault();
        if (screenfull.isEnabled) {
          screenfull.toggle();
        }
        break;
      case 'm':
      case 'M':
        e.preventDefault();
        setVolume(prev => prev === 0 ? 0.8 : 0);
        break;
      case 'n':
      case 'N':
        e.preventDefault();
        onAnnotate(currentTime);
        break;
    }
  }, [currentTime, onAnnotate]);

  useEffect(() => {
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [handleKeyDown]);

  const handleProgress = (state: { playedSeconds: number; played: number }) => {
    if (!seeking) {
      setCurrentTime(state.playedSeconds);
      onProgress(state);
    }
  };

  const handleSeekChange = (value: number) => {
    setCurrentTime(value);
  };

  const handleSeekMouseDown = () => {
    setSeeking(true);
  };

  const handleSeekMouseUp = (value: number) => {
    setSeeking(false);
    playerRef.current?.seekTo(value, 'seconds');
  };

  const jumpToAnnotation = (annotation: MultimediaAnnotation) => {
    playerRef.current?.seekTo(annotation.timestampSeconds, 'seconds');
  };

  return (
    <div className="media-player-container">
      {/* Player principal */}
      <div className="player-wrapper">
        <ReactPlayer
          ref={playerRef}
          url={content.videoUrl || content.audioUrl}
          playing={playing}
          volume={volume}
          playbackRate={playbackRate}
          onProgress={handleProgress}
          width="100%"
          height="100%"
          config={{
            file: {
              tracks: content.subtitlesUrl ? [
                {
                  kind: 'subtitles',
                  src: content.subtitlesUrl,
                  srcLang: 'es',
                  label: 'Español',
                  default: true
                }
              ] : []
            }
          }}
        />
      </div>

      {/* Controles personalizados */}
      <div className="player-controls">
        {/* Play/Pause */}
        <button
          onClick={() => setPlaying(!playing)}
          className="control-btn"
          aria-label={playing ? 'Pausar' : 'Reproducir'}
        >
          {playing ? '⏸' : '▶'}
        </button>

        {/* Timeline con anotaciones */}
        <div className="timeline-container">
          <input
            type="range"
            min={0}
            max={content.videoDurationSeconds || content.audioDurationSeconds || 100}
            value={currentTime}
            onChange={(e) => handleSeekChange(parseFloat(e.target.value))}
            onMouseDown={handleSeekMouseDown}
            onMouseUp={(e) => handleSeekMouseUp(parseFloat(e.currentTarget.value))}
            className="timeline-slider"
          />

          {/* Marcadores de anotaciones */}
          <div className="annotation-markers">
            {annotations.map(annotation => (
              <button
                key={annotation.id}
                className="annotation-marker"
                style={{
                  left: `${(annotation.timestampSeconds / (content.videoDurationSeconds || 100)) * 100}%`
                }}
                onClick={() => jumpToAnnotation(annotation)}
                title={annotation.annotationText}
              />
            ))}
          </div>

          {/* Marcadores de momentos clave */}
          <div className="key-moment-markers">
            {content.keyMoments.map(moment => (
              <button
                key={moment.timestamp}
                className="key-moment-marker"
                style={{
                  left: `${(moment.timestamp / (content.videoDurationSeconds || 100)) * 100}%`
                }}
                onClick={() => playerRef.current?.seekTo(moment.timestamp, 'seconds')}
                title={moment.title}
              />
            ))}
          </div>
        </div>

        {/* Tiempo actual / duración */}
        <div className="time-display">
          {formatTime(currentTime)} / {formatTime(content.videoDurationSeconds || content.audioDurationSeconds || 0)}
        </div>

        {/* Velocidad de reproducción */}
        <select
          value={playbackRate}
          onChange={(e) => setPlaybackRate(parseFloat(e.target.value))}
          className="playback-rate-select"
        >
          <option value={0.5}>0.5×</option>
          <option value={0.75}>0.75×</option>
          <option value={1}>1×</option>
          <option value={1.25}>1.25×</option>
          <option value={1.5}>1.5×</option>
          <option value={2}>2×</option>
        </select>

        {/* Volumen */}
        <input
          type="range"
          min={0}
          max={1}
          step={0.1}
          value={volume}
          onChange={(e) => setVolume(parseFloat(e.target.value))}
          className="volume-slider"
        />

        {/* Botón anotar */}
        <button
          onClick={() => onAnnotate(currentTime)}
          className="annotate-btn"
          title="Crear anotación (tecla N)"
        >
          📝 Anotar
        </button>

        {/* Pantalla completa */}
        <button
          onClick={() => screenfull.isEnabled && screenfull.toggle()}
          className="fullscreen-btn"
          title="Pantalla completa (tecla F)"
        >
          ⛶
        </button>
      </div>

      {/* Ayuda de hotkeys */}
      <div className="hotkeys-help">
        <small>
          Espacio: Play/Pausa | ← →: -/+ 10s | F: Pantalla completa | M: Silenciar | N: Anotar
        </small>
      </div>
    </div>
  );
};

function formatTime(seconds: number): string {
  const h = Math.floor(seconds / 3600);
  const m = Math.floor((seconds % 3600) / 60);
  const s = Math.floor(seconds % 60);

  if (h > 0) {
    return `${h}:${m.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
  }
  return `${m}:${s.toString().padStart(2, '0')}`;
}
```

### Servicio Backend Principal

```typescript
// services/multimedia-comprehension.service.ts
import { DatabaseService } from './database.service';
import { ProgressTrackingService } from './progress-tracking.service';
import { MLCoinsService } from './ml-coins.service';
import { OpenAIService } from './openai.service';
import {
  MultimediaContent,
  MultimediaAnnotation,
  MultimediaSynthesis,
  ValidateSynthesisRequest,
  ValidateSynthesisResponse
} from '../types/multimedia-comprehension.types';
import { Logger } from '../utils/logger';

export class MultimediaComprehensionService {
  private db: DatabaseService;
  private progressService: ProgressTrackingService;
  private coinsService: MLCoinsService;
  private aiService: OpenAIService;
  private logger: Logger;

  private readonly ANNOTATION_REWARD = 5; // ML Coins por anotación relevante
  private readonly IMAGE_ANALYSIS_REWARD = 15;
  private readonly SYNTHESIS_BASE_REWARD = 30;
  private readonly COMPLETION_BONUS = 20;

  constructor() {
    this.db = DatabaseService.getInstance();
    this.progressService = new ProgressTrackingService();
    this.coinsService = new MLCoinsService();
    this.aiService = new OpenAIService();
    this.logger = new Logger('MultimediaComprehension');
  }

  /**
   * Obtiene contenido multimedia por ID
   */
  async getMultimediaContent(contentId: string): Promise<MultimediaContent> {
    const query = `
      SELECT * FROM multimedia_content
      WHERE id = $1 AND is_active = true
    `;

    const result = await this.db.query(query, [contentId]);

    if (result.rows.length === 0) {
      throw new Error(`Multimedia content ${contentId} not found`);
    }

    return this.mapToMultimediaContent(result.rows[0]);
  }

  /**
   * Guarda una anotación temporal
   */
  async saveAnnotation(
    userId: string,
    annotation: {
      attemptId: string;
      contentId: string;
      timestampSeconds: number;
      annotationText: string;
      annotationType: string;
      tags?: string[];
      mediaType: 'video' | 'audio';
      screenshotUrl?: string;
    }
  ): Promise<MultimediaAnnotation> {
    const query = `
      INSERT INTO multimedia_annotations (
        user_id, content_id, attempt_id, timestamp_seconds,
        annotation_text, annotation_type, tags, media_type, screenshot_url
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9)
      RETURNING *
    `;

    const result = await this.db.query(query, [
      userId,
      annotation.contentId,
      annotation.attemptId,
      annotation.timestampSeconds,
      annotation.annotationText,
      annotation.annotationType,
      annotation.tags || [],
      annotation.mediaType,
      annotation.screenshotUrl
    ]);

    // Otorgar ML Coins por anotación de calidad
    if (annotation.annotationText.length >= 20) {
      await this.coinsService.addCoins(
        userId,
        this.ANNOTATION_REWARD,
        'multimedia_annotation',
        annotation.attemptId
      );
    }

    this.logger.info('Annotation saved', { userId, contentId: annotation.contentId });

    return this.mapToAnnotation(result.rows[0]);
  }

  /**
   * Obtiene anotaciones de un attempt
   */
  async getAnnotations(attemptId: string): Promise<MultimediaAnnotation[]> {
    const query = `
      SELECT * FROM multimedia_annotations
      WHERE attempt_id = $1
      ORDER BY timestamp_seconds ASC
    `;

    const result = await this.db.query(query, [attemptId]);
    return result.rows.map(row => this.mapToAnnotation(row));
  }

  /**
   * Valida síntesis multimodal con IA
   */
  async validateSynthesis(
    userId: string,
    request: ValidateSynthesisRequest
  ): Promise<ValidateSynthesisResponse> {
    const content = await this.getMultimediaContent(request.contentId);

    // Construir prompt para GPT-4
    const aiPrompt = `
      Evalúa esta síntesis multimedia del estudiante:

      Tema: "${content.title}"
      Descripción del contenido: "${content.description}"

      Recursos disponibles:
      - Video: ${content.videoUrl ? 'Sí' : 'No'} (${content.videoDurationSeconds || 0}s)
      - Audio: ${content.audioUrl ? 'Sí' : 'No'}
      - Imágenes: ${content.images.length}

      Síntesis del estudiante:
      "${request.synthesisText}"

      Referencias multimedia utilizadas:
      ${request.multimediaReferences.map(ref => `- ${ref.type}: ${ref.reference} (${ref.note})`).join('\n')}

      Evalúa según estos criterios:
      1. Integración multimodal (0-40 puntos): ¿Integró información de múltiples formatos?
      2. Coherencia y síntesis (0-30 puntos): ¿La síntesis es coherente y bien estructurada?
      3. Profundidad de análisis (0-30 puntos): ¿Demuestra comprensión profunda?

      Responde en formato JSON:
      {
        "score": number (0-100),
        "integrationScore": number (0-100, evalúa uso de múltiples formatos),
        "feedback": string (2-3 frases constructivas),
        "strengths": [string] (2-3 fortalezas específicas),
        "improvements": [string] (2-3 áreas de mejora)
      }
    `;

    try {
      const aiResponse = await this.aiService.generateChatCompletion(aiPrompt, {
        temperature: 0.3,
        maxTokens: 400,
        responseFormat: 'json_object'
      });

      const evaluation = JSON.parse(aiResponse.content);

      // Guardar síntesis en BD
      await this.saveSynthesis(userId, request, evaluation);

      // Calcular ML Coins ganados
      const mlCoinsEarned = this.calculateSynthesisReward(
        evaluation.score,
        request.multimediaReferences.length
      );

      await this.coinsService.addCoins(
        userId,
        mlCoinsEarned,
        'multimedia_synthesis',
        request.attemptId
      );

      const newTotal = await this.coinsService.getBalance(userId);

      return {
        success: true,
        evaluation: {
          score: evaluation.score,
          feedback: evaluation.feedback,
          strengths: evaluation.strengths,
          improvements: evaluation.improvements
        },
        integrationScore: evaluation.integrationScore,
        mlCoinsEarned,
        newTotalCoins: newTotal
      };

    } catch (error) {
      this.logger.error('Error validating synthesis with AI', error);
      throw new Error('Failed to validate synthesis');
    }
  }

  /**
   * Calcula recompensa de síntesis
   */
  private calculateSynthesisReward(score: number, referencesCount: number): number {
    let reward = this.SYNTHESIS_BASE_REWARD;

    // Bonus por score alto
    if (score >= 90) reward += 20;
    else if (score >= 75) reward += 10;

    // Bonus por usar múltiples formatos
    if (referencesCount >= 5) reward += 15;
    else if (referencesCount >= 3) reward += 10;

    return reward;
  }

  /**
   * Completa ejercicio multimedia
   */
  async completeExercise(
    userId: string,
    attemptId: string,
    contentId: string
  ): Promise<{
    totalScore: number;
    mlCoinsEarned: number;
    summary: {
      annotationsCount: number;
      imagesAnalyzed: number;
      synthesisScore?: number;
    };
  }> {
    const annotations = await this.getAnnotations(attemptId);
    const synthesis = await this.getSynthesisByAttempt(attemptId);

    // Calcular métricas
    const annotationsCount = annotations.length;
    const imagesAnalyzed = await this.getImagesAnalyzedCount(attemptId);
    const synthesisScore = synthesis?.aiEvaluation?.score || 0;

    // Registrar en progress_tracking
    await this.progressService.recordActivity(userId, {
      activityType: 'multimedia_comprehension',
      moduleId: 'EP003-M04',
      contentId,
      performanceMetrics: {
        annotationsCreated: annotationsCount,
        imagesAnalyzed,
        synthesisScore,
        multimediaIntegration: synthesis?.integrationScore || 0
      }
    });

    // Bonus por completar todo
    await this.coinsService.addCoins(
      userId,
      this.COMPLETION_BONUS,
      'multimedia_completion',
      attemptId
    );

    const totalScore = synthesisScore;
    const mlCoinsEarned = this.COMPLETION_BONUS + (synthesis?.aiEvaluation?.score || 0);

    return {
      totalScore,
      mlCoinsEarned,
      summary: {
        annotationsCount,
        imagesAnalyzed,
        synthesisScore
      }
    };
  }

  // Métodos auxiliares privados...
  private async saveSynthesis(
    userId: string,
    request: ValidateSynthesisRequest,
    evaluation: any
  ): Promise<void> {
    const wordCount = request.synthesisText.split(/\s+/).length;

    const query = `
      INSERT INTO multimedia_synthesis (
        user_id, content_id, attempt_id, synthesis_text,
        multimedia_references, word_count, ai_evaluation, integration_score
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8)
    `;

    await this.db.query(query, [
      userId,
      request.contentId,
      request.attemptId,
      request.synthesisText,
      JSON.stringify(request.multimediaReferences),
      wordCount,
      JSON.stringify(evaluation),
      evaluation.integrationScore
    ]);
  }

  private async getSynthesisByAttempt(attemptId: string): Promise<MultimediaSynthesis | null> {
    const query = `SELECT * FROM multimedia_synthesis WHERE attempt_id = $1`;
    const result = await this.db.query(query, [attemptId]);
    return result.rows.length > 0 ? this.mapToSynthesis(result.rows[0]) : null;
  }

  private async getImagesAnalyzedCount(attemptId: string): Promise<number> {
    const query = `SELECT COUNT(*) FROM multimedia_image_analysis WHERE attempt_id = $1`;
    const result = await this.db.query(query, [attemptId]);
    return parseInt(result.rows[0].count);
  }

  private mapToMultimediaContent(row: any): MultimediaContent {
    return {
      id: row.id,
      title: row.title,
      description: row.description,
      topic: row.topic,
      difficultyLevel: row.difficulty_level,
      videoUrl: row.video_url,
      videoDurationSeconds: row.video_duration_seconds,
      audioUrl: row.audio_url,
      audioDurationSeconds: row.audio_duration_seconds,
      images: row.images || [],
      subtitlesUrl: row.subtitles_url,
      transcriptUrl: row.transcript_url,
      keyMoments: row.key_moments || [],
      learningObjectives: row.learning_objectives || [],
      createdAt: row.created_at,
      isActive: row.is_active
    };
  }

  private mapToAnnotation(row: any): MultimediaAnnotation {
    return {
      id: row.id,
      userId: row.user_id,
      contentId: row.content_id,
      attemptId: row.attempt_id,
      timestampSeconds: parseFloat(row.timestamp_seconds),
      annotationText: row.annotation_text,
      annotationType: row.annotation_type,
      tags: row.tags || [],
      mediaType: row.media_type,
      screenshotUrl: row.screenshot_url,
      createdAt: row.created_at
    };
  }

  private mapToSynthesis(row: any): MultimediaSynthesis {
    return {
      id: row.id,
      userId: row.user_id,
      contentId: row.content_id,
      attemptId: row.attempt_id,
      synthesisText: row.synthesis_text,
      multimediaReferences: row.multimedia_references || [],
      wordCount: row.word_count,
      aiEvaluation: row.ai_evaluation,
      integrationScore: row.integration_score,
      submittedAt: row.submitted_at
    };
  }
}
```

---

## Dependencias

### Técnicas
- **US-001-02**: Base de datos `gamilit_platform` (PostgreSQL 16+)
- **US-002-01**: Sistema de autenticación JWT
- **US-004-02**: Sistema ML Coins para recompensas
- **EP003-M01**: Sistema de puntuación base

### Externas
- **OpenAI GPT-4 API**: Validación de síntesis multimodal
- **AWS S3 / CloudFlare Stream**: Almacenamiento y streaming de videos
- **Whisper API (futuro)**: Transcripción automática de audios
- **WebVTT**: Formato de subtítulos
- **React Player**: Reproductor multimedia React
- **Screenfull.js**: API de pantalla completa
- **Redis**: Cache de transcripciones

### Frontend
- **React 19.2.0**: Framework de UI
- **React Player 2.12+**: Reproductor multimedia
- **Framer Motion**: Animaciones
- **Screenfull.js**: Fullscreen API

### Backend
- **Node.js 20+**: Runtime
- **Express 4.18+**: Framework web
- **Multer**: Upload de imágenes
- **Sharp**: Procesamiento de imágenes

---

## Consideraciones de Seguridad

1. **Protección de Contenido Multimedia**:
   - URLs firmadas con expiración (S3 pre-signed URLs)
   - Watermarking de videos (opcional)
   - Rate limiting de streaming (100 req/min)

2. **Validación de Uploads**:
   - Máximo 5MB por imagen
   - Formatos permitidos: JPG, PNG, WebP
   - Sanitización de nombres de archivo
   - Escaneado antivirus (ClamAV)

3. **Privacidad de Anotaciones**:
   - Anotaciones privadas por defecto
   - Opción de compartir con docente
   - No se comparten entre estudiantes

---

## Performance y Optimización

### Targets de Performance
- **Carga inicial de página**: < 2s
- **Inicio de video (buffering)**: < 2s
- **Carga de imagen**: < 500ms
- **Guardado de anotación**: < 200ms
- **Validación de síntesis**: < 4s

### Estrategias de Optimización
1. **Streaming Adaptativo**: HLS/DASH para videos
2. **Lazy Loading**: Imágenes fuera de viewport
3. **CDN**: Distribución de contenido multimedia
4. **Preload**: Next video/images mientras consume actual
5. **Compression**: WebP para imágenes, H.265 para videos
6. **Cache**: Transcripciones y subtítulos en LocalStorage

---

## Testing

### Tests Unitarios
- Componente MediaPlayer (controles, hotkeys)
- TimelineAnnotations (sincronización)
- Servicio backend (validaciones)

### Tests de Integración
- Flujo completo: ver video → anotar → analizar imagen → sintetizar
- Integración GPT-4 (mocked)
- Persistencia de anotaciones

### Tests E2E (Playwright)
- Reproducir video y crear anotación
- Analizar imagen con hotspots
- Enviar síntesis y recibir feedback

---

## Progreso Actual

**Estado**: Pendiente
**Implementación**: 0%
**Testing**: 0%

### Próximos Pasos

1. **Setup de Infraestructura Multimedia** (2 días)
   - Configurar S3 bucket para videos/imágenes
   - Implementar CDN (CloudFlare)
   - Generar URLs firmadas

2. **Desarrollo Frontend** (4 días)
   - Componente MediaPlayer con React Player
   - Sistema de anotaciones temporales
   - Analizador de imágenes
   - Editor de síntesis

3. **Desarrollo Backend** (3 días)
   - Servicio multimedia-comprehension
   - API endpoints
   - Validación IA de síntesis
   - Persistencia de anotaciones

4. **Creación de Contenido** (2 días)
   - Grabar/editar videos Marie Curie
   - Generar subtítulos WebVTT
   - Seleccionar imágenes de análisis
   - Crear transcripciones

5. **Testing y Optimización** (2 días)
   - Tests unitarios y E2E
   - Optimización de streaming
   - Pruebas de carga multimedia

**Duración Total Estimada**: 13 días (2.6 semanas)

---

**Fecha de Creación**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Equipo GAMILIT
**Revisores**: Pendiente
