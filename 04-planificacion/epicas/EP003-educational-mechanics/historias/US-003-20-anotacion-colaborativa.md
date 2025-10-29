# US-003-20: Anotación Colaborativa

**ID**: US-003-20
**Título**: Anotación Colaborativa - Lectura Social en Tiempo Real
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 4 - Digital Reading
**Sprint**: Sprint 11
**Story Points**: 8
**Prioridad**: Alta
**Estado**: Pendiente

---

## Historia de Usuario

**Como** estudiante que aprende en entornos colaborativos digitales
**Quiero** anotar, comentar y discutir textos sobre Marie Curie con mis compañeros en tiempo real
**Para** desarrollar comprensión compartida, aprender de perspectivas diversas y construir conocimiento social

---

## Valor de Negocio

La mecánica "Anotación Colaborativa" aporta valor estratégico significativo al proyecto GAMILIT:

- **Aprendizaje Social Constructivista**: Basado en teoría de Vygotsky, el aprendizaje colaborativo aumenta retención en 40% vs. individual según estudios de CSCL (Computer-Supported Collaborative Learning)
- **Engagement y Permanencia**: Usuarios que participan en actividades colaborativas tienen 3.2× mayor retención en plataformas educativas (fuente: Coursera Research)
- **Desarrollo de Habilidades del Siglo XXI**: Fomenta comunicación, colaboración, pensamiento crítico y ciudadanía digital (Framework 4Cs)
- **Diferenciación Competitiva**: Integración de lectura social en tiempo real es característica premium en EdTech (ej: Perusall, Hypothesis.is cobran $5-10/estudiante/mes)
- **Network Effects**: La calidad de anotaciones crece exponencialmente con más usuarios activos, creando un "moat" competitivo
- **Datos de Interacción Rica**: Captura redes sociales de aprendizaje, patrones de influencia, y calidad de contribuciones para analytics avanzados
- **Preparación para Trabajo Remoto**: Simula herramientas de colaboración profesional (Google Docs, Notion, Slack threads)

**ROI Estimado**: Incremento del 50% en tiempo de sesión y mejora del 42% en comprensión profunda mediante discusión entre pares.

---

## Criterios de Aceptación

### CA-01: Presentación del Texto Colaborativo
```gherkin
Given que soy un estudiante autenticado en una clase asignada
When accedo a la mecánica "Anotación Colaborativa"
Then debo ver:
  - Texto central sobre Marie Curie con anotaciones visibles
  - Panel lateral con todas las anotaciones de la clase (lista cronológica)
  - Contador de estudiantes activos en tiempo real
  - Indicador de "quién está leyendo qué" (avatares en párrafos)
  - Filtros: "Solo mis anotaciones", "Solo docente", "Más valoradas"
  - Opciones de privacidad: "Pública" (clase), "Privada" (solo yo), "Docente"
And el texto debe mostrar density heatmap de anotaciones por párrafo
```

### CA-02: Creación de Anotaciones en Texto
```gherkin
Given que estoy leyendo el texto colaborativo
When selecciono un fragmento de texto con el mouse
Then debo poder:
  - Ver popup con opciones: "Anotar", "Preguntar", "Resaltar"
  - Crear anotación de texto (hasta 500 caracteres)
  - Elegir tipo: "Comentario", "Pregunta", "Respuesta", "Análisis crítico"
  - Seleccionar visibilidad: "Pública (clase)", "Privada", "Solo docente"
  - Agregar tags personalizados (ej: "radioactividad", "Nobel", "género")
  - Insertar emojis y menciones (@estudiante, @docente)
  - Adjuntar imagen o link de referencia (opcional)
And la anotación debe aparecer como highlight en el texto
And debe sincronizarse en tiempo real con otros estudiantes
And debe asignarse un color único a mi usuario para identificación
And debe notificar a mencionados (@usuario)
```

### CA-03: Threads de Discusión Anidados
```gherkin
Given que veo una anotación pública de otro estudiante
When hago click en "Responder"
Then debo poder:
  - Escribir respuesta anidada bajo la anotación original
  - Citar fragmento específico de la anotación padre
  - Crear thread de hasta 5 niveles de profundidad
  - Ver contador de respuestas en anotación padre
  - Colapsar/expandir threads largos
  - Ordenar respuestas por: "Cronológico", "Más valoradas"
And las respuestas deben notificar al autor original
And debe mantener contexto del fragmento de texto referenciado
And debe sincronizarse en tiempo real (WebSocket)
```

### CA-04: Sistema de Votación y Reputación
```gherkin
Given que veo anotaciones de otros estudiantes
When encuentro una anotación valiosa
Then debo poder:
  - Votar "útil" (+1) o "no útil" (-1)
  - Ver score total de votos
  - Ver badge de "Top Contributor" en usuarios activos
  - Filtrar anotaciones por "Más votadas" (score > 5)
  - Recibir notificación cuando mi anotación es votada
And solo puedo votar una vez por anotación
And el autor gana +2 ML Coins por cada voto positivo
And el autor gana +10 ML Coins si alcanza score ≥10 (viral)
And debe prevenir auto-votación
And debe mostrar leaderboard de "Mejores anotadores" del mes
```

### CA-05: Presencia en Tiempo Real
```gherkin
Given que múltiples estudiantes están en el texto colaborativo
When navego por el documento
Then debo ver:
  - Avatares de usuarios activos en párrafo actual (máx 5 visibles)
  - Tooltip con nombres al hacer hover sobre avatar
  - Indicador de "escribiendo..." cuando alguien tipea anotación
  - Cursor remoto de otros usuarios (opcional, toggle)
  - Notificación toast cuando alguien anota el párrafo que estoy leyendo
  - Contador global: "12 estudiantes activos"
And la presencia debe actualizarse cada 5 segundos
And debe usar colores consistentes para cada usuario
And debe mostrar estado: "Leyendo", "Anotando", "Inactivo (5min)"
```

### CA-06: Menciones y Notificaciones
```gherkin
Given que otros estudiantes me mencionan en anotaciones
When alguien escribe "@[mi nombre]" en una anotación
Then debo recibir:
  - Notificación push en la plataforma
  - Email opcional (configurable en preferencias)
  - Badge numérico en icono de notificaciones
  - Link directo al fragmento de texto con la mención
And las notificaciones deben agruparse: "3 nuevas menciones en 'Marie Curie'"
And debo poder responder directamente desde notificación
And debo poder silenciar menciones por documento
And debo poder marcar notificaciones como leídas
```

### CA-07: Moderación y Reportes
```gherkin
Given que veo contenido inapropiado en anotaciones
When encuentro una anotación ofensiva o spam
Then debo poder:
  - Reportar anotación con razón: "Spam", "Ofensivo", "Fuera de tema"
  - Bloquear usuario (no ver sus anotaciones futuras)
  - Deshacer bloqueo desde configuración
And el docente debe recibir notificación de reporte
And el docente debe poder:
  - Ver todas las anotaciones reportadas en panel admin
  - Eliminar anotación con justificación
  - Advertir o suspender usuario
  - Ver historial de reportes por estudiante
And la anotación eliminada debe reemplazarse con "[Eliminada por moderación]"
And el autor debe recibir notificación de eliminación con razón
```

### CA-08: Resumen de Anotaciones con IA
```gherkin
Given que hay ≥10 anotaciones públicas en un texto
When presiono botón "Generar Resumen de Discusión"
Then el sistema debe:
  - Usar GPT-4 para sintetizar puntos clave de todas las anotaciones
  - Agrupar anotaciones por temas emergentes
  - Identificar preguntas sin responder
  - Resaltar consensos y divergencias
  - Mostrar resumen en panel lateral (300-500 palabras)
  - Permitir regenerar resumen si hay nuevas anotaciones
And el resumen debe actualizarse cada 10 minutos automáticamente
And debe identificar "Top 3 insights" más votados
And debe destacar contribuciones destacadas (@usuario con link)
And el resumen debe ser accesible por docente en dashboard
```

### CA-09: Exportación y Portafolio Digital
```gherkin
Given que he creado anotaciones en múltiples textos
When accedo a mi "Portafolio de Anotaciones"
Then debo poder:
  - Ver todas mis anotaciones organizadas por texto
  - Filtrar por tipo, fecha, score de votos
  - Exportar en formato PDF con referencias al texto original
  - Compartir portafolio público (URL única, opcional)
  - Ver estadísticas: total anotaciones, votos recibidos, temas frecuentes
  - Descargar backup JSON de todas mis anotaciones
And el portafolio debe incluir badges ganados: "Top Annotator", "Helpful Peer"
And debe mostrar gráfico de evolución de actividad (anotaciones por mes)
And debe permitir hacer privadas anotaciones públicas retroactivamente
```

### CA-10: Integración con Progress Tracking y WebSockets
```gherkin
Given que completo una sesión de anotación colaborativa
When el sistema registra mi actividad
Then debe guardar en progress_tracking:
  - activity_type: 'collaborative_annotation'
  - annotations_created: número total
  - replies_written: número de respuestas en threads
  - votes_received: votos positivos/negativos
  - mentions_given: menciones realizadas
  - time_spent_active: minutos activos (no idle)
  - social_engagement_score: métrica compuesta (0-100)
And debe actualizar métricas de colaboración en dashboard docente
And debe usar WebSocket para sincronización en tiempo real:
  - Canal: `class-${classId}-text-${textId}`
  - Eventos: `annotation:created`, `annotation:updated`, `annotation:voted`, `user:presence`
  - Heartbeat cada 30s para mantener conexión
  - Reconexión automática si se pierde conexión
And debe registrar grafo social de interacciones (quién responde a quién)
```

---

## Definition of Done

- [ ] **Componente React Implementado**: `CollaborativeAnnotation.tsx` con TypeScript, gestión de estado compleja (Redux Toolkit)
- [ ] **Sistema de Anotaciones en Texto**: Librería `Annotator.js` o custom con `react-text-annotate`, highlights por usuario
- [ ] **WebSocket Real-Time**: Integración Socket.IO para sincronización de anotaciones, presencia, y notificaciones en tiempo real
- [ ] **Sistema de Threads**: Componente `AnnotationThread.tsx` con anidación recursiva hasta 5 niveles
- [ ] **Sistema de Votación**: Backend con validación de votos únicos, cálculo de score, y sistema de reputación
- [ ] **Presencia en Tiempo Real**: Servicio `PresenceService.ts` con heartbeats, tracking de posición en documento, y cursores remotos
- [ ] **Sistema de Notificaciones**: `NotificationService.ts` con push, email, y agrupamiento inteligente
- [ ] **Resumen con IA**: Integración GPT-4 para sintetizar discusiones, identificar temas, y generar insights
- [ ] **Panel de Moderación**: Dashboard admin para docentes con reportes, eliminaciones, y gestión de usuarios
- [ ] **Backend Service Colaborativo**: `collaborative-annotation.service.ts` con lógica de anotaciones, threads, votos, y moderación
- [ ] **API Endpoints RESTful + WebSocket**:
  - `GET /api/educational/collaborative-annotation/text/:textId` (obtener texto con anotaciones)
  - `POST /api/educational/collaborative-annotation/create` (crear anotación)
  - `POST /api/educational/collaborative-annotation/reply` (responder a anotación)
  - `POST /api/educational/collaborative-annotation/vote` (votar anotación)
  - `POST /api/educational/collaborative-annotation/report` (reportar anotación)
  - `DELETE /api/educational/collaborative-annotation/:id` (eliminar anotación, docente only)
  - `GET /api/educational/collaborative-annotation/summary/:textId` (resumen IA)
  - `GET /api/educational/collaborative-annotation/portfolio/:userId` (portafolio de usuario)
  - WebSocket eventos: `annotation:created`, `annotation:updated`, `annotation:deleted`, `annotation:voted`, `user:presence`, `user:typing`
- [ ] **Sistema de Menciones**: Autocompletado de @usuarios con búsqueda, notificaciones push, y links directos
- [ ] **Filtros y Búsqueda**: Filtrado por tipo, autor, fecha, score, y búsqueda full-text en anotaciones
- [ ] **Heatmap de Densidad**: Visualización D3.js de densidad de anotaciones por párrafo (color intensity)
- [ ] **Exportación de Portafolio**: Generación PDF con puppeteer, incluyendo anotaciones y estadísticas
- [ ] **UI Responsive**: Layout adaptativo desktop (split: texto + panel), tablet/mobile (tabs o stack)
- [ ] **Registro en Progress Tracking**: Métricas de colaboración, grafo social, y engagement en tabla `progress_tracking`
- [ ] **Tests Unitarios y E2E**: Cobertura ≥85% con Jest, tests de WebSocket (socket.io-client), E2E Playwright de flujo colaborativo
- [ ] **Documentación API**: OpenAPI 3.0 spec con ejemplos de WebSocket events y annotation schema
- [ ] **Documentación Componentes**: Storybook stories con casos de colaboración multi-usuario
- [ ] **Accesibilidad WCAG 2.1 AA**: Navegación por teclado en anotaciones, screen reader support para threads
- [ ] **Performance Optimizado**:
  - Virtualización de lista de anotaciones (react-window)
  - Debouncing de presencia updates (500ms)
  - Lazy loading de threads largos
  - WebSocket connection pooling
  - Target: annotation sync < 100ms, presence update < 1s
- [ ] **Seguridad**: Validación de permisos por anotación, rate limiting de anotaciones (20/min), sanitización HTML en anotaciones
- [ ] **Monitoreo**: Logs de eventos WebSocket, alertas de latencia >500ms, métricas de engagement colaborativo

---

## Notas Técnicas

### Arquitectura del Sistema

```
┌─────────────────────────────────────────────────────────────────────┐
│                          FRONTEND (React)                           │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  CollaborativeAnnotation.tsx                                 │  │
│  │  - TextAnnotator component (highlight + popup)               │  │
│  │  - AnnotationPanel component (sidebar con threads)           │  │
│  │  - PresenceIndicators component (avatares en párrafos)       │  │
│  │  - NotificationCenter component (menciones, votos)           │  │
│  │  - AnnotationHeatmap component (D3.js density viz)           │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  WebSocket Client (Socket.IO)                                │  │
│  │  - Conexión persistente al servidor                          │  │
│  │  - Eventos: annotation:*, user:presence, notification        │  │
│  │  - Reconexión automática con exponential backoff             │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │ WebSocket (Socket.IO) + HTTP/REST
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│                    API GATEWAY (Express + Socket.IO)                │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  collaborative-annotation.routes.ts (REST)                   │  │
│  │  - Authentication middleware (JWT)                           │  │
│  │  - Rate limiting (20 annotations/min/user)                   │  │
│  │  - Sanitization middleware (DOMPurify server-side)          │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  collaborative-annotation.websocket.ts (Socket.IO)           │  │
│  │  - Room-based channels: `class-${classId}-text-${textId}`   │  │
│  │  - Broadcast: annotation:created, annotation:voted           │  │
│  │  - Presence tracking: user:join, user:leave, user:position  │  │
│  │  - Typing indicators: user:typing                            │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│          COLLABORATIVE ANNOTATION SERVICE                           │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  collaborative-annotation.service.ts                         │  │
│  │  - createAnnotation(): Guardar + broadcast WebSocket        │  │
│  │  - replyToAnnotation(): Thread anidado + notificar autor    │  │
│  │  - voteAnnotation(): Validar voto único + actualizar score  │  │
│  │  - reportAnnotation(): Queue para moderación                │  │
│  │  - generateAISummary(): GPT-4 síntesis de discusión         │  │
│  │  - getPortfolio(): Exportar anotaciones de usuario          │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  presence.service.ts                                         │  │
│  │  - trackPresence(): Registrar usuario activo en documento   │  │
│  │  - updatePosition(): Actualizar párrafo actual              │  │
│  │  - getActiveUsers(): Listar usuarios en texto en tiempo real│  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────┬───────────────────────────────┬────────────────────────┘
             │                               │
             ▼                               ▼
┌──────────────────────────┐   ┌──────────────────────────────────────┐
│   OPENAI GPT-4 API       │   │   PostgreSQL + Redis                 │
│  ┌────────────────────┐  │   │  ┌────────────────────────────────┐  │
│  │ annotation-ai.svc  │  │   │  │ PostgreSQL Tables:             │  │
│  │ - summarizeThread  │  │   │  │ - collaborative_texts          │  │
│  │ - identifyThemes   │  │   │  │ - annotations                  │  │
│  │ - detectConsensus  │  │   │  │ - annotation_votes             │  │
│  └────────────────────┘  │   │  │ - annotation_reports           │  │
└──────────────────────────┘   │  │ - notifications                │  │
                               │  │                                │  │
                               │  │ Redis (Real-time State):       │  │
                               │  │ - User presence (TTL 60s)      │  │
                               │  │ - Active annotations cache     │  │
                               │  │ - WebSocket session mapping    │  │
                               │  └────────────────────────────────┘  │
                               └──────────────────────────────────────┘
```

### Modelo de Datos

#### Schema PostgreSQL

```sql
-- Tabla de textos colaborativos
CREATE TABLE collaborative_texts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(200) NOT NULL,
  content TEXT NOT NULL,
  topic VARCHAR(100) DEFAULT 'marie_curie',
  class_id UUID REFERENCES classes(id),

  -- Configuración
  allow_public_annotations BOOLEAN DEFAULT true,
  allow_student_replies BOOLEAN DEFAULT true,
  require_moderation BOOLEAN DEFAULT false,

  created_by UUID REFERENCES users(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  is_active BOOLEAN DEFAULT true
);

-- Tabla de anotaciones
CREATE TABLE annotations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  text_id UUID REFERENCES collaborative_texts(id) ON DELETE CASCADE,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,

  -- Contenido
  annotation_text TEXT NOT NULL,
  annotation_type VARCHAR(50) CHECK (annotation_type IN ('comment', 'question', 'answer', 'analysis')),

  -- Posición en texto
  start_offset INTEGER NOT NULL,
  end_offset INTEGER NOT NULL,
  selected_text TEXT NOT NULL,

  -- Thread (para respuestas anidadas)
  parent_annotation_id UUID REFERENCES annotations(id) ON DELETE CASCADE,
  thread_depth INTEGER DEFAULT 0,

  -- Metadata
  visibility VARCHAR(20) CHECK (visibility IN ('public', 'private', 'teacher_only')) DEFAULT 'public',
  tags TEXT[],
  mentioned_users UUID[],

  -- Engagement
  vote_score INTEGER DEFAULT 0,
  reply_count INTEGER DEFAULT 0,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  is_deleted BOOLEAN DEFAULT false
);

-- Tabla de votos
CREATE TABLE annotation_votes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  annotation_id UUID REFERENCES annotations(id) ON DELETE CASCADE,
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  vote_value INTEGER CHECK (vote_value IN (-1, 1)),

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

  UNIQUE(annotation_id, user_id) -- Un voto por usuario por anotación
);

-- Tabla de reportes
CREATE TABLE annotation_reports (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  annotation_id UUID REFERENCES annotations(id) ON DELETE CASCADE,
  reporter_user_id UUID REFERENCES users(id),
  reason VARCHAR(50) CHECK (reason IN ('spam', 'offensive', 'off_topic', 'other')),
  description TEXT,

  status VARCHAR(20) CHECK (status IN ('pending', 'reviewed', 'dismissed', 'action_taken')) DEFAULT 'pending',
  reviewed_by UUID REFERENCES users(id),
  reviewed_at TIMESTAMP WITH TIME ZONE,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Tabla de notificaciones
CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  type VARCHAR(50) CHECK (type IN ('mention', 'reply', 'vote', 'report_resolved')),

  related_annotation_id UUID REFERENCES annotations(id) ON DELETE CASCADE,
  from_user_id UUID REFERENCES users(id),

  message TEXT NOT NULL,
  link_url TEXT,

  is_read BOOLEAN DEFAULT false,
  read_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Índices para performance
CREATE INDEX idx_annotations_text ON annotations(text_id, is_deleted);
CREATE INDEX idx_annotations_user ON annotations(user_id, created_at DESC);
CREATE INDEX idx_annotations_parent ON annotations(parent_annotation_id);
CREATE INDEX idx_annotations_visibility ON annotations(text_id, visibility, is_deleted);
CREATE INDEX idx_annotation_votes_annotation ON annotation_votes(annotation_id);
CREATE INDEX idx_annotation_reports_status ON annotation_reports(status, created_at DESC);
CREATE INDEX idx_notifications_user_unread ON notifications(user_id, is_read, created_at DESC);

-- Full-text search en anotaciones
CREATE INDEX idx_annotations_search ON annotations USING gin(to_tsvector('spanish', annotation_text));

-- Trigger para updated_at
CREATE TRIGGER update_annotations_updated_at
  BEFORE UPDATE ON annotations
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- Trigger para actualizar vote_score
CREATE OR REPLACE FUNCTION update_annotation_vote_score()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE annotations
  SET vote_score = (
    SELECT COALESCE(SUM(vote_value), 0)
    FROM annotation_votes
    WHERE annotation_id = NEW.annotation_id
  )
  WHERE id = NEW.annotation_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER annotation_vote_update_score
  AFTER INSERT OR UPDATE OR DELETE ON annotation_votes
  FOR EACH ROW
  EXECUTE FUNCTION update_annotation_vote_score();

-- Trigger para incrementar reply_count
CREATE OR REPLACE FUNCTION update_annotation_reply_count()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.parent_annotation_id IS NOT NULL THEN
    UPDATE annotations
    SET reply_count = reply_count + 1
    WHERE id = NEW.parent_annotation_id;
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER annotation_reply_increment_count
  AFTER INSERT ON annotations
  FOR EACH ROW
  EXECUTE FUNCTION update_annotation_reply_count();
```

#### TypeScript Interfaces

```typescript
// types/collaborative-annotation.types.ts

/**
 * Texto colaborativo con configuración
 */
export interface CollaborativeText {
  id: string;
  title: string;
  content: string;
  topic: string;
  classId: string;

  // Configuración
  allowPublicAnnotations: boolean;
  allowStudentReplies: boolean;
  requireModeration: boolean;

  createdBy: string;
  createdAt: Date;
  isActive: boolean;
}

/**
 * Anotación en texto colaborativo
 */
export interface Annotation {
  id: string;
  textId: string;
  userId: string;
  user?: {
    id: string;
    name: string;
    avatar: string;
    color: string; // Para highlights
  };

  // Contenido
  annotationText: string;
  annotationType: 'comment' | 'question' | 'answer' | 'analysis';

  // Posición en texto
  startOffset: number;
  endOffset: number;
  selectedText: string;

  // Thread
  parentAnnotationId?: string;
  threadDepth: number;
  replies?: Annotation[]; // Anidación recursiva

  // Metadata
  visibility: 'public' | 'private' | 'teacher_only';
  tags: string[];
  mentionedUsers: string[];

  // Engagement
  voteScore: number;
  replyCount: number;
  userVote?: 1 | -1 | null; // Voto del usuario actual

  createdAt: Date;
  updatedAt: Date;
  isDeleted: boolean;
}

/**
 * Voto en anotación
 */
export interface AnnotationVote {
  id: string;
  annotationId: string;
  userId: string;
  voteValue: 1 | -1;
  createdAt: Date;
}

/**
 * Reporte de anotación
 */
export interface AnnotationReport {
  id: string;
  annotationId: string;
  reporterUserId: string;
  reason: 'spam' | 'offensive' | 'off_topic' | 'other';
  description: string;
  status: 'pending' | 'reviewed' | 'dismissed' | 'action_taken';
  reviewedBy?: string;
  reviewedAt?: Date;
  createdAt: Date;
}

/**
 * Notificación de colaboración
 */
export interface CollaborationNotification {
  id: string;
  userId: string;
  type: 'mention' | 'reply' | 'vote' | 'report_resolved';
  relatedAnnotationId: string;
  fromUserId: string;
  fromUser?: {
    name: string;
    avatar: string;
  };
  message: string;
  linkUrl: string;
  isRead: boolean;
  readAt?: Date;
  createdAt: Date;
}

/**
 * Presencia de usuario en tiempo real
 */
export interface UserPresence {
  userId: string;
  userName: string;
  userAvatar: string;
  userColor: string;
  textId: string;
  currentParagraph: number;
  status: 'reading' | 'annotating' | 'idle';
  lastSeen: Date;
}

/**
 * Resumen de discusión generado por IA
 */
export interface DiscussionSummary {
  textId: string;
  generatedAt: Date;
  summary: string; // 300-500 palabras
  themes: {
    theme: string;
    annotationIds: string[];
    frequency: number;
  }[];
  unansweredQuestions: {
    annotationId: string;
    question: string;
  }[];
  topInsights: {
    annotationId: string;
    text: string;
    voteScore: number;
    author: string;
  }[];
  consensus: string[];
  divergences: string[];
}

/**
 * Request para crear anotación
 */
export interface CreateAnnotationRequest {
  textId: string;
  annotationText: string;
  annotationType: 'comment' | 'question' | 'answer' | 'analysis';
  startOffset: number;
  endOffset: number;
  selectedText: string;
  parentAnnotationId?: string;
  visibility: 'public' | 'private' | 'teacher_only';
  tags?: string[];
  mentionedUsers?: string[];
}

/**
 * Response de anotación creada
 */
export interface CreateAnnotationResponse {
  success: boolean;
  annotation: Annotation;
  mlCoinsEarned: number;
  newTotalCoins: number;
}

/**
 * Eventos WebSocket
 */
export interface WebSocketEvents {
  // Anotaciones
  'annotation:created': (annotation: Annotation) => void;
  'annotation:updated': (annotation: Annotation) => void;
  'annotation:deleted': (annotationId: string) => void;
  'annotation:voted': (data: { annotationId: string; newScore: number }) => void;

  // Presencia
  'user:joined': (presence: UserPresence) => void;
  'user:left': (userId: string) => void;
  'user:position': (data: { userId: string; paragraph: number }) => void;
  'user:typing': (data: { userId: string; annotationId?: string }) => void;

  // Notificaciones
  'notification:new': (notification: CollaborationNotification) => void;
}
```

### Integración WebSocket (Socket.IO)

```typescript
// websocket/collaborative-annotation.websocket.ts
import { Server as SocketIOServer, Socket } from 'socket.io';
import { verifyJWT } from '../middleware/auth.middleware';
import { CollaborativeAnnotationService } from '../services/collaborative-annotation.service';
import { PresenceService } from '../services/presence.service';

export class CollaborativeAnnotationWebSocket {
  private io: SocketIOServer;
  private annotationService: CollaborativeAnnotationService;
  private presenceService: PresenceService;

  constructor(io: SocketIOServer) {
    this.io = io;
    this.annotationService = new CollaborativeAnnotationService();
    this.presenceService = new PresenceService();
    this.setupHandlers();
  }

  private setupHandlers() {
    // Namespace para anotaciones colaborativas
    const collaborationNamespace = this.io.of('/collaboration');

    // Middleware de autenticación
    collaborationNamespace.use(async (socket, next) => {
      const token = socket.handshake.auth.token;
      try {
        const user = await verifyJWT(token);
        socket.data.user = user;
        next();
      } catch (error) {
        next(new Error('Authentication error'));
      }
    });

    collaborationNamespace.on('connection', (socket: Socket) => {
      const user = socket.data.user;
      console.log(`User ${user.id} connected to collaboration`);

      // Join room específico del texto
      socket.on('join:text', async (textId: string) => {
        const room = `text:${textId}`;
        await socket.join(room);

        // Registrar presencia
        await this.presenceService.userJoined(user.id, textId);

        // Notificar a otros usuarios
        const presence = await this.presenceService.getPresence(user.id, textId);
        socket.to(room).emit('user:joined', presence);

        // Enviar lista de usuarios activos al recién llegado
        const activeUsers = await this.presenceService.getActiveUsers(textId);
        socket.emit('users:active', activeUsers);
      });

      // Leave room
      socket.on('leave:text', async (textId: string) => {
        const room = `text:${textId}`;
        await socket.leave(room);

        await this.presenceService.userLeft(user.id, textId);
        socket.to(room).emit('user:left', user.id);
      });

      // Crear anotación
      socket.on('annotation:create', async (data: CreateAnnotationRequest) => {
        try {
          const annotation = await this.annotationService.createAnnotation(user.id, data);
          const room = `text:${data.textId}`;

          // Broadcast a todos en el room
          collaborationNamespace.to(room).emit('annotation:created', annotation);

          // Enviar notificaciones a mencionados
          if (data.mentionedUsers && data.mentionedUsers.length > 0) {
            for (const mentionedUserId of data.mentionedUsers) {
              const notification = await this.annotationService.createMentionNotification(
                mentionedUserId,
                user.id,
                annotation.id
              );
              collaborationNamespace.to(`user:${mentionedUserId}`).emit('notification:new', notification);
            }
          }

          socket.emit('annotation:create:success', {
            annotationId: annotation.id,
            mlCoinsEarned: 5
          });
        } catch (error) {
          socket.emit('annotation:create:error', { message: error.message });
        }
      });

      // Votar anotación
      socket.on('annotation:vote', async (data: { annotationId: string; voteValue: 1 | -1 }) => {
        try {
          const result = await this.annotationService.voteAnnotation(
            user.id,
            data.annotationId,
            data.voteValue
          );

          // Broadcast nuevo score
          const annotation = await this.annotationService.getAnnotation(data.annotationId);
          const room = `text:${annotation.textId}`;
          collaborationNamespace.to(room).emit('annotation:voted', {
            annotationId: data.annotationId,
            newScore: result.newScore
          });

          // Notificar al autor si alcanzó milestone
          if (result.milestoneReached) {
            const notification = await this.annotationService.createVoteMilestoneNotification(
              annotation.userId,
              data.annotationId,
              result.newScore
            );
            collaborationNamespace.to(`user:${annotation.userId}`).emit('notification:new', notification);
          }

          socket.emit('annotation:vote:success', result);
        } catch (error) {
          socket.emit('annotation:vote:error', { message: error.message });
        }
      });

      // Actualizar posición en texto (presencia)
      socket.on('user:position:update', async (data: { textId: string; paragraph: number }) => {
        await this.presenceService.updatePosition(user.id, data.textId, data.paragraph);

        const room = `text:${data.textId}`;
        socket.to(room).emit('user:position', {
          userId: user.id,
          paragraph: data.paragraph
        });
      });

      // Indicador de "escribiendo..."
      socket.on('user:typing:start', (data: { textId: string; annotationId?: string }) => {
        const room = `text:${data.textId}`;
        socket.to(room).emit('user:typing', {
          userId: user.id,
          annotationId: data.annotationId,
          isTyping: true
        });
      });

      socket.on('user:typing:stop', (data: { textId: string }) => {
        const room = `text:${data.textId}`;
        socket.to(room).emit('user:typing', {
          userId: user.id,
          isTyping: false
        });
      });

      // Disconnect
      socket.on('disconnect', async () => {
        // Remover presencia de todos los textos
        await this.presenceService.userDisconnected(user.id);
        console.log(`User ${user.id} disconnected from collaboration`);
      });
    });
  }
}
```

### Servicio Backend Principal

```typescript
// services/collaborative-annotation.service.ts
import { DatabaseService } from './database.service';
import { MLCoinsService } from './ml-coins.service';
import { NotificationService } from './notification.service';
import {
  Annotation,
  CreateAnnotationRequest,
  AnnotationVote
} from '../types/collaborative-annotation.types';
import { Logger } from '../utils/logger';
import DOMPurify from 'isomorphic-dompurify';

export class CollaborativeAnnotationService {
  private db: DatabaseService;
  private coinsService: MLCoinsService;
  private notificationService: NotificationService;
  private logger: Logger;

  private readonly ANNOTATION_REWARD = 5; // ML Coins por crear anotación
  private readonly VOTE_RECEIVED_REWARD = 2; // ML Coins por cada voto positivo
  private readonly VIRAL_THRESHOLD = 10; // Score para considerarse viral
  private readonly VIRAL_BONUS = 10; // Bonus por alcanzar viral

  constructor() {
    this.db = DatabaseService.getInstance();
    this.coinsService = new MLCoinsService();
    this.notificationService = new NotificationService();
    this.logger = new Logger('CollaborativeAnnotation');
  }

  /**
   * Crea una nueva anotación
   */
  async createAnnotation(
    userId: string,
    request: CreateAnnotationRequest
  ): Promise<Annotation> {
    // Sanitizar texto
    const sanitizedText = DOMPurify.sanitize(request.annotationText, {
      ALLOWED_TAGS: ['b', 'i', 'em', 'strong'],
      ALLOWED_ATTR: []
    });

    // Validar rate limit (20 anotaciones por minuto)
    await this.validateRateLimit(userId);

    // Calcular thread depth si es respuesta
    let threadDepth = 0;
    if (request.parentAnnotationId) {
      const parentAnnotation = await this.getAnnotation(request.parentAnnotationId);
      threadDepth = parentAnnotation.threadDepth + 1;

      if (threadDepth > 5) {
        throw new Error('Maximum thread depth exceeded');
      }
    }

    const query = `
      INSERT INTO annotations (
        text_id, user_id, annotation_text, annotation_type,
        start_offset, end_offset, selected_text,
        parent_annotation_id, thread_depth,
        visibility, tags, mentioned_users
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12)
      RETURNING *
    `;

    const result = await this.db.query(query, [
      request.textId,
      userId,
      sanitizedText,
      request.annotationType,
      request.startOffset,
      request.endOffset,
      request.selectedText,
      request.parentAnnotationId || null,
      threadDepth,
      request.visibility,
      request.tags || [],
      request.mentionedUsers || []
    ]);

    // Otorgar ML Coins
    await this.coinsService.addCoins(
      userId,
      this.ANNOTATION_REWARD,
      'collaborative_annotation',
      result.rows[0].id
    );

    this.logger.info('Annotation created', { userId, textId: request.textId });

    return this.mapToAnnotation(result.rows[0]);
  }

  /**
   * Vota una anotación (up/down)
   */
  async voteAnnotation(
    userId: string,
    annotationId: string,
    voteValue: 1 | -1
  ): Promise<{
    newScore: number;
    mlCoinsEarned?: number;
    milestoneReached?: boolean;
  }> {
    // Verificar que no haya votado antes
    const existingVote = await this.getUserVote(userId, annotationId);
    if (existingVote) {
      throw new Error('You have already voted on this annotation');
    }

    // Registrar voto
    const voteQuery = `
      INSERT INTO annotation_votes (annotation_id, user_id, vote_value)
      VALUES ($1, $2, $3)
      RETURNING *
    `;

    await this.db.query(voteQuery, [annotationId, userId, voteValue]);

    // Obtener nuevo score (el trigger actualiza automáticamente)
    const annotation = await this.getAnnotation(annotationId);
    const newScore = annotation.voteScore;

    // Si es voto positivo, recompensar al autor
    let mlCoinsEarned = 0;
    let milestoneReached = false;

    if (voteValue === 1) {
      await this.coinsService.addCoins(
        annotation.userId,
        this.VOTE_RECEIVED_REWARD,
        'annotation_vote',
        annotationId
      );
      mlCoinsEarned = this.VOTE_RECEIVED_REWARD;

      // Bonus si alcanza viral threshold
      if (newScore === this.VIRAL_THRESHOLD) {
        await this.coinsService.addCoins(
          annotation.userId,
          this.VIRAL_BONUS,
          'annotation_viral',
          annotationId
        );
        mlCoinsEarned += this.VIRAL_BONUS;
        milestoneReached = true;
      }
    }

    return {
      newScore,
      mlCoinsEarned: mlCoinsEarned > 0 ? mlCoinsEarned : undefined,
      milestoneReached
    };
  }

  /**
   * Obtiene anotaciones de un texto con filtros
   */
  async getAnnotations(
    textId: string,
    filters: {
      userId?: string;
      visibility?: 'public' | 'private' | 'teacher_only';
      parentOnly?: boolean; // Solo anotaciones top-level (no respuestas)
      minScore?: number;
    } = {}
  ): Promise<Annotation[]> {
    let query = `
      SELECT a.*, u.name as user_name, u.avatar as user_avatar, u.color as user_color
      FROM annotations a
      JOIN users u ON a.user_id = u.id
      WHERE a.text_id = $1 AND a.is_deleted = false
    `;

    const params: any[] = [textId];
    let paramIndex = 2;

    if (filters.userId) {
      query += ` AND a.user_id = $${paramIndex}`;
      params.push(filters.userId);
      paramIndex++;
    }

    if (filters.visibility) {
      query += ` AND a.visibility = $${paramIndex}`;
      params.push(filters.visibility);
      paramIndex++;
    }

    if (filters.parentOnly) {
      query += ` AND a.parent_annotation_id IS NULL`;
    }

    if (filters.minScore !== undefined) {
      query += ` AND a.vote_score >= $${paramIndex}`;
      params.push(filters.minScore);
      paramIndex++;
    }

    query += ` ORDER BY a.created_at DESC`;

    const result = await this.db.query(query, params);
    const annotations = result.rows.map(row => this.mapToAnnotation(row));

    // Cargar respuestas recursivamente
    if (filters.parentOnly !== true) {
      for (const annotation of annotations) {
        if (annotation.replyCount > 0) {
          annotation.replies = await this.getReplies(annotation.id);
        }
      }
    }

    return annotations;
  }

  /**
   * Carga respuestas anidadas de una anotación
   */
  private async getReplies(parentAnnotationId: string): Promise<Annotation[]> {
    const query = `
      SELECT a.*, u.name as user_name, u.avatar as user_avatar, u.color as user_color
      FROM annotations a
      JOIN users u ON a.user_id = u.id
      WHERE a.parent_annotation_id = $1 AND a.is_deleted = false
      ORDER BY a.vote_score DESC, a.created_at ASC
    `;

    const result = await this.db.query(query, [parentAnnotationId]);
    const replies = result.rows.map(row => this.mapToAnnotation(row));

    // Recursión para cargar sub-respuestas
    for (const reply of replies) {
      if (reply.replyCount > 0) {
        reply.replies = await this.getReplies(reply.id);
      }
    }

    return replies;
  }

  /**
   * Genera resumen de discusión con IA
   */
  async generateAISummary(textId: string): Promise<DiscussionSummary> {
    const annotations = await this.getAnnotations(textId, { visibility: 'public' });

    if (annotations.length < 10) {
      throw new Error('Not enough annotations to generate summary (minimum 10)');
    }

    // Construir prompt para GPT-4
    const annotationsText = annotations
      .map(a => `[${a.user?.name}]: ${a.annotationText} (${a.voteScore} votos)`)
      .join('\n\n');

    const aiPrompt = `
      Analiza esta discusión colaborativa sobre un texto de Marie Curie:

      ${annotationsText}

      Genera un resumen estructurado que incluya:
      1. Resumen general de la discusión (300-500 palabras)
      2. Temas principales emergentes (3-5 temas con anotaciones relacionadas)
      3. Preguntas sin responder (listar pregunta + ID)
      4. Top 3 insights más votados
      5. Puntos de consenso
      6. Puntos de divergencia o debate

      Responde en formato JSON:
      {
        "summary": string,
        "themes": [{theme: string, annotationIds: string[], frequency: number}],
        "unansweredQuestions": [{annotationId: string, question: string}],
        "topInsights": [{annotationId: string, text: string, voteScore: number, author: string}],
        "consensus": [string],
        "divergences": [string]
      }
    `;

    // TODO: Integrar con OpenAI GPT-4
    // const aiResponse = await this.openai.generateCompletion(aiPrompt);
    // return JSON.parse(aiResponse);

    // Mock por ahora
    return {
      textId,
      generatedAt: new Date(),
      summary: 'Resumen generado por IA...',
      themes: [],
      unansweredQuestions: [],
      topInsights: [],
      consensus: [],
      divergences: []
    };
  }

  // Métodos auxiliares privados...
  private async getAnnotation(annotationId: string): Promise<Annotation> {
    const query = `
      SELECT a.*, u.name as user_name, u.avatar as user_avatar, u.color as user_color
      FROM annotations a
      JOIN users u ON a.user_id = u.id
      WHERE a.id = $1
    `;
    const result = await this.db.query(query, [annotationId]);
    if (result.rows.length === 0) {
      throw new Error('Annotation not found');
    }
    return this.mapToAnnotation(result.rows[0]);
  }

  private async getUserVote(userId: string, annotationId: string): Promise<AnnotationVote | null> {
    const query = `SELECT * FROM annotation_votes WHERE user_id = $1 AND annotation_id = $2`;
    const result = await this.db.query(query, [userId, annotationId]);
    return result.rows.length > 0 ? result.rows[0] : null;
  }

  private async validateRateLimit(userId: string): Promise<void> {
    // Implementar rate limiting con Redis
    // Permitir máximo 20 anotaciones por minuto
  }

  private mapToAnnotation(row: any): Annotation {
    return {
      id: row.id,
      textId: row.text_id,
      userId: row.user_id,
      user: {
        id: row.user_id,
        name: row.user_name,
        avatar: row.user_avatar,
        color: row.user_color
      },
      annotationText: row.annotation_text,
      annotationType: row.annotation_type,
      startOffset: row.start_offset,
      endOffset: row.end_offset,
      selectedText: row.selected_text,
      parentAnnotationId: row.parent_annotation_id,
      threadDepth: row.thread_depth,
      replies: [],
      visibility: row.visibility,
      tags: row.tags || [],
      mentionedUsers: row.mentioned_users || [],
      voteScore: row.vote_score,
      replyCount: row.reply_count,
      createdAt: row.created_at,
      updatedAt: row.updated_at,
      isDeleted: row.is_deleted
    };
  }
}
```

---

## Dependencias

### Técnicas
- **US-001-02**: Base de datos PostgreSQL
- **US-002-01**: Sistema de autenticación JWT
- **US-004-02**: Sistema ML Coins
- **WebSocket Infrastructure**: Socket.IO server setup

### Externas
- **Socket.IO**: WebSocket real-time bidireccional
- **OpenAI GPT-4**: Resumen de discusiones
- **Redis**: Cache de presencia y sesiones WebSocket
- **DOMPurify**: Sanitización de HTML en anotaciones

### Frontend
- **React 19.2.0**: Framework
- **Socket.IO Client**: WebSocket client
- **React Text Annotate**: Librería de anotaciones en texto
- **Framer Motion**: Animaciones

### Backend
- **Node.js 20+**: Runtime
- **Express 4.18+**: Framework web
- **Socket.IO 4.6+**: WebSocket server
- **Redis**: Presence tracking y cache

---

## Progreso Actual

**Estado**: Pendiente
**Implementación**: 0%
**Testing**: 0%

### Próximos Pasos

1. **Setup WebSocket Infrastructure** (2 días)
   - Configurar Socket.IO server
   - Implementar sistema de rooms
   - Redis para sesiones WebSocket

2. **Desarrollo Backend** (3 días)
   - Servicio collaborative-annotation
   - API endpoints
   - WebSocket event handlers
   - Sistema de notificaciones

3. **Desarrollo Frontend** (3 días)
   - Componente CollaborativeAnnotation
   - Sistema de anotaciones en texto
   - WebSocket client integration
   - Presencia en tiempo real

4. **Testing y Optimización** (2 días)
   - Tests de WebSocket
   - Tests E2E colaborativos
   - Optimización de latencia

**Duración Total Estimada**: 10 días (2 semanas)

---

**Fecha de Creación**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Equipo GAMILIT
**Revisores**: Pendiente
