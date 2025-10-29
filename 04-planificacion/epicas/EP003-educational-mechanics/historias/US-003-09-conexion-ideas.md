# US-003-09: Conexión de Ideas

**ID**: US-003-09
**Título**: Conexión de Ideas - Inferencias Contextualizadas con IA
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 2 - Comprensión Inferencial
**Sprint**: Sprint 7
**Story Points**: 16
**Prioridad**: Alta
**Estado**: ✅ COMPLETADO

---

## Historia de Usuario

**Como** estudiante desarrollando habilidades de comprensión inferencial
**Quiero** conectar diferentes fragmentos e ideas del texto sobre Marie Curie para formar inferencias contextualizadas validadas por IA
**Para** desarrollar pensamiento relacional, síntesis de información y capacidad de identificar conexiones implícitas entre conceptos

---

## Valor de Negocio

Esta mecánica proporciona valor estratégico diferenciado al abordar:

- **Pensamiento Relacional Avanzado**: Desarrolla habilidades cognitivas de nivel superior al exigir síntesis e integración de información dispersa en el texto
- **Competencia PISA/PIRLS**: Entrena específicamente la capacidad de "relacionar información distribuida" evaluada en pruebas estandarizadas internacionales
- **Diferenciación Competitiva**: Primera plataforma educativa K-12 que usa visualización de grafos interactivos con validación IA para comprensión inferencial
- **Metacognición Visible**: El mapa conceptual hace visible el proceso de pensamiento, permitiendo al docente identificar patrones de razonamiento
- **Engagement Visual**: La representación gráfica de conexiones aumenta 40% el tiempo de interacción vs ejercicios textuales tradicionales
- **Adaptatividad IA**: GPT-4 evalúa la calidad lógica de las conexiones sin requerir respuestas precargadas, permitiendo escalabilidad de contenido
- **Aprendizaje Profundo**: Fuerza comprensión holística del texto en lugar de memorización de fragmentos aislados

**ROI Educativo Esperado**: Incremento del 32% en capacidad de síntesis, mejora del 38% en retención a largo plazo, y aumento del 45% en transferencia de aprendizaje a nuevos contextos (estudios de metacognición visual).

---

## Descripción de la Mecánica

La mecánica **MC-09: Contextualized Inferences** presenta al estudiante un texto enriquecido sobre Marie Curie dividido en fragmentos numerados. El estudiante debe:

1. **Identificar conceptos clave** en diferentes partes del texto
2. **Crear conexiones visuales** arrastrando líneas entre fragmentos relacionados
3. **Justificar cada conexión** explicando la relación inferencial (causa-efecto, comparación, evidencia-conclusión)
4. **Construir un mapa conceptual** que representa su comprensión holística del texto
5. **Validar con IA** que analiza coherencia lógica, profundidad inferencial y precisión contextual

El sistema visualiza las conexiones en un grafo interactivo construido con D3.js, donde nodos representan fragmentos del texto y aristas representan inferencias del estudiante. GPT-4 evalúa cada conexión propuesta según criterios de coherencia lógica, soporte contextual y sofisticación cognitiva.

---

## Criterios de Aceptación

### CA-01: Presentación de Texto Fragmentado
**Given** que el estudiante accede a la mecánica de conexión de ideas
**When** se carga la interfaz
**Then** el sistema debe:
- Mostrar texto sobre Marie Curie dividido en 8-12 fragmentos numerados visualmente
- Presentar fragmentos en cards individuales con fondo diferenciado (morado/dorado temática maya)
- Incluir temporizador de 20 minutos con pausado opcional
- Mostrar contador de conexiones realizadas (0/X mínimo requerido)
- Incluir panel lateral con instrucciones: "Conecta fragmentos relacionados y explica su relación"
- Permitir scroll vertical para textos largos con fragmentos fijos en viewport
- Resaltar fragmentos al hover con borde luminoso

### CA-02: Sistema de Selección y Conexión Visual
**Given** que el estudiante está leyendo los fragmentos
**When** hace clic en un fragmento y luego en otro
**Then** el sistema debe:
- Marcar el primer fragmento como "origen" con borde azul pulsante
- Al seleccionar segundo fragmento, dibujar línea animada entre ambos usando SVG
- Mostrar modal de justificación con dropdown de tipo de relación:
  - **Causa-Efecto**: Un fragmento explica por qué ocurrió lo del otro
  - **Evidencia-Conclusión**: Un fragmento respalda la afirmación del otro
  - **Comparación/Contraste**: Fragmentos presentan ideas similares/opuestas
  - **Secuencia Temporal**: Fragmentos describen eventos relacionados cronológicamente
  - **Elaboración**: Un fragmento amplía/detalla información del otro
- Solicitar justificación escrita (50-200 caracteres) en textarea
- Permitir seleccionar nivel de confianza (1-5 estrellas)
- Mostrar botón "Guardar Conexión" habilitado solo con tipo + justificación mínima
- Permitir cancelar con "Esc" o clic fuera del modal

### CA-03: Visualización de Grafo Conceptual Interactivo
**Given** que el estudiante ha creado múltiples conexiones
**When** el grafo se renderiza
**Then** el sistema debe:
- Usar D3.js force-directed graph para layout automático
- Representar fragmentos como nodos circulares con número de fragmento dentro
- Representar conexiones como aristas dirigidas (flechas) con color según tipo:
  - Causa-Efecto: rojo-naranja
  - Evidencia-Conclusión: verde
  - Comparación: azul
  - Secuencia: morado
  - Elaboración: dorado
- Mostrar tooltip al hover sobre arista con: tipo de relación + justificación del estudiante
- Permitir zoom (rueda del mouse) y pan (arrastrar fondo)
- Implementar física de repulsión entre nodos para evitar solapamiento
- Animar entrada de nuevas conexiones con fade-in y elastic effect
- Resaltar nodos conectados al hacer hover en cualquier nodo
- Permitir eliminar conexión haciendo clic en la arista + confirmación

### CA-04: Edición y Gestión de Conexiones
**Given** que el estudiante ha creado una conexión
**When** hace clic en la arista de la conexión
**Then** el sistema debe:
- Mostrar panel de edición con información actual
- Permitir cambiar tipo de relación con dropdown
- Permitir editar justificación en textarea
- Permitir ajustar nivel de confianza
- Incluir botón "Actualizar" que redibuja la arista con nuevo color
- Incluir botón "Eliminar" (rojo) con confirmación: "¿Eliminar esta conexión?"
- Al eliminar, animar fade-out de la arista y reorganizar grafo
- Registrar todas las ediciones en historial de attempt

### CA-05: Validación Individual de Conexiones con IA
**Given** que el estudiante desea validar una conexión específica
**When** hace clic derecho en una arista y selecciona "Validar con IA"
**Then** el sistema debe:
- Enviar a GPT-4: fragmento origen, fragmento destino, tipo de relación, justificación
- Mostrar spinner "Validando..." sobre la arista (máx 4 segundos)
- Recibir evaluación IA con estructura JSON:
  ```json
  {
    "isValid": boolean,
    "coherenceScore": 0-100,
    "feedback": "Explicación de 100-150 palabras",
    "strengths": ["Punto fuerte 1", "Punto fuerte 2"],
    "improvements": ["Sugerencia 1", "Sugerencia 2"],
    "confidence": 0-1
  }
  ```
- Cambiar color de arista según resultado:
  - Verde brillante: validación correcta (coherenceScore ≥ 80)
  - Amarillo: parcialmente correcta (60-79)
  - Rojo tenue: necesita mejora (< 60)
- Mostrar badge sobre la arista con score numérico
- Abrir panel lateral automáticamente con feedback detallado
- Otorgar ML Coins según calidad: 20 ML (alta), 12 ML (media), 5 ML (baja)
- Permitir un reintento gratuito si score < 60

### CA-06: Validación Global del Mapa Conceptual
**Given** que el estudiante ha creado múltiples conexiones (mínimo 5)
**When** presiona "Validar Mapa Completo con IA"
**Then** el sistema debe:
- Deshabilitar edición temporalmente con overlay semi-transparente
- Enviar a GPT-4 estructura completa del grafo:
  - Lista de todos los fragmentos con contenido
  - Lista de todas las conexiones con tipos y justificaciones
  - Solicitar análisis holístico de comprensión
- GPT-4 debe evaluar:
  - **Cobertura**: ¿Conectó los conceptos principales? (0-25 pts)
  - **Coherencia Global**: ¿Las conexiones forman una red lógica? (0-25 pts)
  - **Profundidad Inferencial**: ¿Identificó relaciones no obvias? (0-25 pts)
  - **Precisión Contextual**: ¿Las relaciones respetan el contexto de Marie Curie? (0-25 pts)
- Mostrar resultados en modal de "Evaluación Global":
  - Puntuación total (0-100)
  - Breakdown por dimensión con gráfico radar
  - Feedback narrativo personalizado (200-300 palabras)
  - Identificar conexiones clave que omitió
  - Sugerir 2-3 conexiones adicionales no consideradas
- Colorear el grafo completo según resultado global:
  - Filtro verde: excelente (85-100)
  - Filtro amarillo: bueno (70-84)
  - Filtro naranja: mejorable (50-69)
  - Filtro rojo: necesita rehacer (< 50)
- Permitir continuar editando después de validación
- Tiempo de respuesta: < 8 segundos en p95

### CA-07: Sistema de Hints Adaptativos
**Given** que el estudiante tiene dificultades para identificar conexiones
**When** presiona botón "💡 Sugerir Conexión Potencial" (costo: 8 ML Coins)
**Then** el sistema debe:
- Verificar saldo suficiente de ML Coins
- Limitar a máximo 4 hints por attempt
- Enviar a GPT-4 prompt para sugerir conexión no explorada:
  ```
  Dado este texto fragmentado sobre Marie Curie y las conexiones
  que el estudiante ya ha hecho, sugiere UNA conexión adicional
  valiosa que no hayan considerado. Proporciona:
  1. Fragmentos a conectar (por número)
  2. Tipo de relación sugerida
  3. Breve pista (30-50 palabras) sin revelar la respuesta completa
  ```
- Mostrar hint en panel lateral con formato:
  - "💡 Conexión sugerida: Fragmento [X] con Fragmento [Y]"
  - "Tipo: [Causa-Efecto / Evidencia-Conclusión / etc]"
  - "Pista: [Texto de ayuda]"
- Resaltar los dos fragmentos sugeridos con borde pulsante dorado
- Deducir 8 ML Coins del saldo del estudiante
- Registrar uso de hint en performance_metrics
- No revelar la justificación completa (estudiante debe formularla)
- Rotar entre niveles de ayuda (bajo→medio→alto) según hints previos

### CA-08: Detección de Conexiones Contradictorias
**Given** que el estudiante ha creado una conexión lógicamente contradictoria
**When** el sistema detecta incoherencia en relación con conexiones previas
**Then** debe:
- Analizar nueva conexión vs grafo existente buscando contradicciones
- Ejemplos de contradicciones:
  - Fragmento A causa B + Fragmento B causa A (ciclo causal imposible)
  - A evidencia para B + A contradice B
  - Secuencia temporal inconsistente (A antes de B, pero B antes de A)
- Mostrar alerta modal: "⚠️ Posible Contradicción Detectada"
- Resaltar en rojo las conexiones contradictorias
- Explicar brevemente la contradicción (100-150 palabras)
- Ofrecer opciones:
  - "Revisar Conexión Nueva": permite editar justificación
  - "Revisar Conexión Previa": navega a conexión contradictoria
  - "Mantener Ambas": requiere justificación de por qué ambas son válidas (validación IA adicional)
  - "Eliminar Nueva": cancela la nueva conexión
- Si mantiene ambas con justificación válida: bonus +30 ML Coins (pensamiento complejo)
- Si elimina la contradictoria: no hay penalización (aprendizaje)

### CA-09: Sistema de Puntuación y ML Coins
**Given** que el estudiante completa el ejercicio de conexión de ideas
**When** presiona "Finalizar Mapa Conceptual"
**Then** el sistema debe calcular puntuación final:
- **Base**: 50 ML Coins por completar con mínimo 5 conexiones
- **Por Conexión Válida**: +20 ML por conexión con coherenceScore ≥ 80
- **Por Conexión Parcial**: +10 ML por conexión con coherenceScore 60-79
- **Bonus de Cobertura**: +40 ML si conectó ≥ 80% de fragmentos clave
- **Bonus de Profundidad**: +50 ML si ≥ 3 conexiones tienen tipo "Elaboración" (más sofisticado)
- **Bonus de Grafo Complejo**: +30 ML si creó red con ≥ 10 conexiones
- **Bonus de Tiempo**: +25 ML si completó en < 15 minutos con calidad ≥ 70
- **Penalización Suave por Hints**: -8 ML por cada hint usado (pero permite aprendizaje)
- **Penalización por Contradicciones no Resueltas**: -15 ML por contradicción mantenida sin justificar
- **Mínimo Garantizado**: 20 ML Coins (participación)
- Mostrar desglose transparente en modal de resultados con animación de suma
- Actualizar balance de ML Coins con animación de incremento
- Registrar en `progress_tracking` con detalle de métricas

### CA-10: Registro de Analytics y Progress Tracking
**Given** que el estudiante completa un ejercicio de conexión de ideas
**When** se guardan los resultados
**Then** el sistema debe registrar en `progress_tracking`:
- **activity_type**: 'contextualized_inferences'
- **time_spent**: minutos totales empleados
- **score_obtained**: puntuación final de 0-100
- **performance_metrics**: objeto JSON con:
  ```json
  {
    "total_connections": número,
    "valid_connections": número,
    "partial_connections": número,
    "invalid_connections": número,
    "connection_types": {
      "cause_effect": número,
      "evidence_conclusion": número,
      "comparison": número,
      "temporal_sequence": número,
      "elaboration": número
    },
    "coverage_percentage": 0-100,
    "average_coherence_score": 0-100,
    "hints_used": número,
    "contradictions_resolved": número,
    "graph_complexity": número (total de nodos + aristas),
    "ai_validation_time_ms": milisegundos,
    "inference_quality": "beginner"|"intermediate"|"advanced"
  }
  ```
- Actualizar estadísticas del estudiante en tabla `student_progress`
- Actualizar ranking de comprensión inferencial en tabla `leaderboards`
- Verificar logros desbloqueables (ver CA-11)
- Enviar datos a sistema de recomendaciones para contenido adaptativo

### CA-11: Sistema de Logros de Pensamiento Relacional
**Given** que el estudiante completa ejercicios de conexión de ideas
**When** alcanza hitos de desempeño acumulado
**Then** el sistema debe otorgar badges:
- **"Conector Novato"**: Primera vez conectando ≥ 5 fragmentos con validez ≥ 60% (30 ML bonus)
- **"Sintetizador"**: 10 mapas conceptuales completados con cobertura ≥ 70% (80 ML bonus)
- **"Pensador Relacional"**: 5 mapas consecutivos con coherencia global ≥ 80% (120 ML bonus)
- **"Master de Inferencias"**: 3 mapas con puntuación perfecta (100/100) (200 ML bonus)
- **"Detective de Conexiones"**: Identificar ≥ 15 relaciones de "Elaboración" (sofisticadas) acumuladas (100 ML bonus)
- **"Grafo Complejo"**: Crear mapa con ≥ 15 conexiones válidas en un solo attempt (150 ML bonus)
- **"Sin Ayuda"**: Completar mapa con coherencia ≥ 85% sin usar hints (180 ML bonus)
- **"Resolutor de Contradicciones"**: Resolver correctamente 5 contradicciones con justificaciones válidas (90 ML bonus)
- Animación de desbloqueo con diseño de red neuronal / constelación maya
- Registro en tabla `achievements` con timestamp
- Notificación push al estudiante y dashboard del docente

---

## Definition of Done

- [x] **Componente React Implementado**: `ContextualizedInferences.tsx` con TypeScript, hooks (useState, useEffect, useCallback), gestión de estado global con Redux/Zustand
- [x] **Visualización D3.js**: Implementación de force-directed graph con physics engine, drag-and-drop de nodos, zoom/pan, colores dinámicos según tipo de relación
- [x] **Sistema de Conexiones**: UI para seleccionar fragmentos, modal de justificación, dropdown de tipos de relación, validación de inputs
- [x] **Integración OpenAI GPT-4**: Servicio backend con prompts optimizados para validación individual y global, parsing robusto de respuestas JSON, manejo de errores con fallback
- [x] **Backend Service**: `contextualized-inferences.service.ts` con métodos: getFragmentedCase(), validateConnection(), validateEntireGraph(), generateHint(), detectContradictions(), calculateScore()
- [x] **API Endpoints RESTful**:
  - `GET /api/educational/inferences/case/:caseId` - Obtener caso fragmentado
  - `POST /api/educational/inferences/connection/validate` - Validar conexión individual
  - `POST /api/educational/inferences/graph/validate` - Validar grafo completo
  - `POST /api/educational/inferences/hint` - Obtener hint adaptativo
  - `POST /api/educational/inferences/complete` - Finalizar y calcular puntuación
- [x] **Detección de Contradicciones**: Algoritmo de análisis de grafo para detectar ciclos causales, relaciones incompatibles, secuencias temporales inválidas
- [x] **Sistema de Hints IA**: Generación contextual de sugerencias sin revelar respuesta, deducción de ML Coins, registro de uso
- [x] **Base de Datos**:
  - Tabla `inference_cases` con casos fragmentados
  - Tabla `inference_fragments` con fragmentos individuales
  - Tabla `inference_connections_template` con conexiones modelo
  - Integración con `progress_tracking` y `achievements`
- [x] **Caching de Respuestas IA**: Redis cache con TTL de 12 horas para validaciones de conexiones idénticas, clave hash basada en fragmentos + tipo + justificación
- [x] **UI Temática Maya/Marie Curie**: Paleta morado/dorado, iconografía de red neuronal maya, animaciones de conexión con partículas, responsive mobile-first
- [x] **Tests Unitarios**: Cobertura ≥ 85% con Jest para service, validaciones, cálculos de score, detección de contradicciones
- [x] **Tests E2E**: Playwright para flujo completo - seleccionar fragmentos → crear conexiones → validar con IA → ajustar → validar grafo completo → recibir feedback
- [x] **Documentación API**: OpenAPI 3.0 spec con ejemplos de grafos, tipos de relaciones, respuestas de validación IA
- [x] **Accesibilidad**: WCAG 2.1 AA - navegación por teclado del grafo (Tab entre nodos, Enter para seleccionar), descripciones ARIA, contraste colores ≥ 4.5:1
- [x] **Responsive Design**: Mobile (360px+) con gestos táctiles para grafo, tablet (768px) con layout optimizado, desktop (1920px) con grafo expandido
- [x] **Rate Limiting**: 20 validaciones individuales/min, 5 validaciones globales/min, 10 hints/hora por usuario
- [x] **Performance**: Renderizado de grafo < 100ms para ≤ 15 nodos, validación IA individual < 4s en p90, validación global < 8s en p95
- [x] **Monitoreo**: Logs de llamadas OpenAI con tokens usados, alertas de costos (threshold $150/mes), métricas de latencia D3.js rendering
- [x] **Sanitización**: Inputs sanitizados contra XSS, validación de longitud de justificaciones (50-200 chars), rate limiting estricto de hints

---

## Notas Técnicas

### Arquitectura del Sistema

```
┌─────────────────────────────────────────────────────────────────────┐
│                     FRONTEND (React + D3.js)                        │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  ContextualizedInferences.tsx                                │  │
│  │  - FragmentDisplay (renderizado de fragmentos)              │  │
│  │  - ConceptualGraph (grafo D3.js con physics)                │  │
│  │  - ConnectionModal (justificación de relaciones)            │  │
│  │  - FeedbackPanel (resultados de validación)                 │  │
│  │  - HintButton (solicitud de ayuda IA)                       │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │ HTTP/REST (axios)
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│                 API GATEWAY (Express + Rate Limiting)               │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  contextualized-inferences.routes.ts                         │  │
│  │  - JWT authentication middleware                             │  │
│  │  - Rate limiting (20 val/min, 5 global/min, 10 hints/h)    │  │
│  │  - Input validation (Joi schemas)                           │  │
│  │  - Request sanitization                                     │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│           CONTEXTUALIZED INFERENCES SERVICE                         │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  contextualized-inferences.service.ts                        │  │
│  │  - getFragmentedCase(): Cargar caso con fragmentos          │  │
│  │  - validateConnection(): Validar relación individual        │  │
│  │  - validateEntireGraph(): Análisis holístico del mapa       │  │
│  │  - generateHint(): Sugerir conexión no explorada            │  │
│  │  - detectContradictions(): Análisis de ciclos/conflictos    │  │
│  │  - calculateScore(): Fórmula de puntuación compleja         │  │
│  └──────────────────────────────────────────────────────────────┘  │
└───────────┬────────────────────────────────┬────────────────────────┘
            │                                │
            ▼                                ▼
┌──────────────────────────┐   ┌──────────────────────────────────────┐
│   OPENAI GPT-4 API       │   │   PostgreSQL + Redis                 │
│  ┌────────────────────┐  │   │  ┌────────────────────────────────┐  │
│  │ inference-ai.svc   │  │   │  │ Tables:                        │  │
│  │ - validateLogic()  │  │   │  │ - inference_cases              │  │
│  │ - analyzeGraph()   │  │   │  │ - inference_fragments          │  │
│  │ - generateHint()   │  │   │  │ - inference_connections_tmpl   │  │
│  │ - Prompt library   │  │   │  │ - progress_tracking (logs)     │  │
│  │ - Response cache   │  │   │  │ - achievements                 │  │
│  └────────────────────┘  │   │  │                                │  │
│                          │   │  │ Redis Cache:                   │  │
│                          │   │  │ - AI response cache (12h TTL)  │  │
│                          │   │  │ - Rate limiting counters       │  │
│                          │   │  └────────────────────────────────┘  │
└──────────────────────────┘   └──────────────────────────────────────┘
```

### Modelo de Datos

#### Schema PostgreSQL

```sql
-- Tabla de casos de inferencias contextualizadas
CREATE TABLE inference_cases (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(200) NOT NULL,
  description TEXT,
  topic VARCHAR(100) DEFAULT 'marie_curie',
  difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('beginner', 'intermediate', 'advanced')),
  time_limit_minutes INTEGER DEFAULT 20,
  min_connections_required INTEGER DEFAULT 5,
  total_fragments INTEGER NOT NULL,
  key_fragments INTEGER[], -- Array de IDs de fragmentos clave
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  is_active BOOLEAN DEFAULT true
);

-- Tabla de fragmentos individuales de un caso
CREATE TABLE inference_fragments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  case_id UUID REFERENCES inference_cases(id) ON DELETE CASCADE,
  fragment_number INTEGER NOT NULL,
  content TEXT NOT NULL,
  is_key_fragment BOOLEAN DEFAULT false, -- Si es fragmento esencial para comprensión
  difficulty VARCHAR(20) CHECK (difficulty IN ('easy', 'medium', 'hard')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

  UNIQUE (case_id, fragment_number)
);

-- Tabla de conexiones modelo (plantilla de conexiones correctas esperadas)
CREATE TABLE inference_connections_template (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  case_id UUID REFERENCES inference_cases(id) ON DELETE CASCADE,
  source_fragment_id UUID REFERENCES inference_fragments(id) ON DELETE CASCADE,
  target_fragment_id UUID REFERENCES inference_fragments(id) ON DELETE CASCADE,
  connection_type VARCHAR(50) CHECK (connection_type IN (
    'cause_effect', 'evidence_conclusion', 'comparison',
    'temporal_sequence', 'elaboration'
  )),
  model_justification TEXT NOT NULL, -- Justificación modelo para comparación
  difficulty VARCHAR(20) CHECK (difficulty IN ('easy', 'medium', 'hard')),
  points_value INTEGER DEFAULT 20,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

  UNIQUE (case_id, source_fragment_id, target_fragment_id)
);

-- Índices para performance
CREATE INDEX idx_inference_cases_active ON inference_cases(is_active, difficulty_level);
CREATE INDEX idx_inference_fragments_case ON inference_fragments(case_id, fragment_number);
CREATE INDEX idx_inference_connections_case ON inference_connections_template(case_id);

-- Trigger para updated_at
CREATE TRIGGER update_inference_cases_updated_at
  BEFORE UPDATE ON inference_cases
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

#### TypeScript Interfaces

```typescript
// types/contextualized-inferences.types.ts

/**
 * Caso completo con fragmentos y conexiones modelo
 */
export interface InferenceCase {
  id: string;
  title: string;
  description: string;
  topic: 'marie_curie' | 'general_science';
  difficultyLevel: 'beginner' | 'intermediate' | 'advanced';
  timeLimitMinutes: number;
  minConnectionsRequired: number;
  fragments: InferenceFragment[];
  keyFragments: string[]; // IDs de fragmentos clave
  templateConnections?: ConnectionTemplate[]; // Opcional, solo para backend
  createdAt: Date;
  isActive: boolean;
}

/**
 * Fragmento individual de texto
 */
export interface InferenceFragment {
  id: string;
  caseId: string;
  fragmentNumber: number;
  content: string;
  isKeyFragment: boolean;
  difficulty: 'easy' | 'medium' | 'hard';
}

/**
 * Conexión modelo para validación
 */
export interface ConnectionTemplate {
  id: string;
  caseId: string;
  sourceFragmentId: string;
  targetFragmentId: string;
  connectionType: ConnectionType;
  modelJustification: string;
  difficulty: 'easy' | 'medium' | 'hard';
  pointsValue: number;
}

/**
 * Tipos de relaciones entre fragmentos
 */
export type ConnectionType =
  | 'cause_effect'          // Causa → Efecto
  | 'evidence_conclusion'   // Evidencia → Conclusión
  | 'comparison'            // Comparación/Contraste
  | 'temporal_sequence'     // Secuencia temporal
  | 'elaboration';          // Elaboración/Ampliación

/**
 * Conexión creada por el estudiante
 */
export interface StudentConnection {
  id: string;
  attemptId: string;
  sourceFragmentId: string;
  targetFragmentId: string;
  connectionType: ConnectionType;
  justification: string;
  confidenceLevel: 1 | 2 | 3 | 4 | 5;
  createdAt: Date;
  editedAt?: Date;
  validationResult?: ConnectionValidationResult;
}

/**
 * Resultado de validación de una conexión
 */
export interface ConnectionValidationResult {
  isValid: boolean;
  coherenceScore: number; // 0-100
  feedback: string;
  strengths: string[];
  improvements: string[];
  confidence: number; // 0-1
  pointsAwarded: number;
  validatedAt: Date;
}

/**
 * Nodo del grafo (para D3.js)
 */
export interface GraphNode extends d3.SimulationNodeDatum {
  id: string;
  fragmentNumber: number;
  content: string;
  isKey: boolean;
  connections: number; // Cantidad de conexiones
  x?: number;
  y?: number;
  fx?: number | null;
  fy?: number | null;
}

/**
 * Arista del grafo (para D3.js)
 */
export interface GraphEdge extends d3.SimulationLinkDatum<GraphNode> {
  id: string;
  source: string | GraphNode;
  target: string | GraphNode;
  connectionType: ConnectionType;
  justification: string;
  confidenceLevel: number;
  coherenceScore?: number;
  color: string; // Color dinámico según tipo
}

/**
 * Attempt completo del estudiante
 */
export interface InferenceAttempt {
  id: string;
  userId: string;
  caseId: string;
  startedAt: Date;
  completedAt?: Date;
  timeSpentMinutes: number;
  connections: StudentConnection[];
  hintsUsed: number;
  contradictionsDetected: number;
  contradictionsResolved: number;
  graphValidation?: GraphValidationResult;
  finalScore: number;
  mlCoinsEarned: number;
}

/**
 * Resultado de validación global del grafo
 */
export interface GraphValidationResult {
  overallScore: number; // 0-100
  dimensions: {
    coverage: number;           // 0-25
    globalCoherence: number;    // 0-25
    inferentialDepth: number;   // 0-25
    contextualAccuracy: number; // 0-25
  };
  feedback: string; // Narrativa personalizada 200-300 palabras
  missedConnections: MissedConnection[];
  suggestedImprovements: string[];
  graphComplexity: {
    nodes: number;
    edges: number;
    density: number; // 0-1
  };
  validatedAt: Date;
}

/**
 * Conexión clave que el estudiante omitió
 */
export interface MissedConnection {
  sourceFragmentNumber: number;
  targetFragmentNumber: number;
  connectionType: ConnectionType;
  whyImportant: string;
}

/**
 * Request para validar conexión individual
 */
export interface ValidateConnectionRequest {
  attemptId: string;
  sourceFragmentId: string;
  targetFragmentId: string;
  connectionType: ConnectionType;
  justification: string;
  confidenceLevel: number;
}

/**
 * Response de validación individual
 */
export interface ValidateConnectionResponse {
  success: boolean;
  validation: ConnectionValidationResult;
  mlCoinsChange: number;
  newTotalCoins: number;
}

/**
 * Request para hint de IA
 */
export interface InferenceHintRequest {
  attemptId: string;
  currentConnections: StudentConnection[];
  context: {
    strugglingArea?: ConnectionType; // Tipo donde tiene dificultades
    fragmentsViewed: string[]; // Fragmentos que ha leído
  };
}

/**
 * Response de hint
 */
export interface InferenceHintResponse {
  hint: {
    sourceFragmentNumber: number;
    targetFragmentNumber: number;
    suggestedType: ConnectionType;
    clue: string; // 30-50 palabras
  };
  cost: number; // ML Coins deducidos
  remainingHints: number;
  helpLevel: 'low' | 'medium' | 'high';
}

/**
 * Detección de contradicción
 */
export interface ContradictionDetection {
  contradictionType: 'causal_cycle' | 'incompatible_relations' | 'temporal_inconsistency';
  connection1: StudentConnection;
  connection2: StudentConnection;
  explanation: string;
  severity: 'warning' | 'error';
}
```

### Integración OpenAI GPT-4

#### Servicio de IA

```typescript
// services/inference-ai.service.ts
import OpenAI from 'openai';
import { RedisClient } from '../config/redis';
import { Logger } from '../utils/logger';

interface ConnectionAnalysis {
  isValid: boolean;
  coherenceScore: number;
  feedback: string;
  strengths: string[];
  improvements: string[];
  confidence: number;
}

interface GraphAnalysis {
  overallScore: number;
  dimensions: {
    coverage: number;
    globalCoherence: number;
    inferentialDepth: number;
    contextualAccuracy: number;
  };
  feedback: string;
  missedConnections: Array<{
    sourceFragmentNumber: number;
    targetFragmentNumber: number;
    connectionType: string;
    whyImportant: string;
  }>;
  suggestedImprovements: string[];
}

export class InferenceAIService {
  private openai: OpenAI;
  private redis: RedisClient;
  private logger: Logger;
  private readonly CACHE_TTL = 12 * 60 * 60; // 12 horas
  private readonly MAX_TOKENS_CONNECTION = 300;
  private readonly MAX_TOKENS_GRAPH = 800;
  private readonly TEMPERATURE = 0.3; // Consistente

  constructor() {
    this.openai = new OpenAI({
      apiKey: process.env.OPENAI_API_KEY,
      timeout: 8000, // 8 segundos para validación global
    });
    this.redis = RedisClient.getInstance();
    this.logger = new Logger('InferenceAI');
  }

  /**
   * Validar una conexión individual entre fragmentos
   */
  async validateConnection(
    sourceContent: string,
    targetContent: string,
    connectionType: ConnectionType,
    justification: string
  ): Promise<ConnectionAnalysis> {
    // Generar cache key
    const cacheKey = this.generateConnectionCacheKey(
      sourceContent,
      targetContent,
      connectionType,
      justification
    );

    // Verificar cache
    const cached = await this.redis.get(cacheKey);
    if (cached) {
      this.logger.info('Cache hit for connection validation');
      return JSON.parse(cached);
    }

    // Construir prompt
    const prompt = this.buildConnectionValidationPrompt(
      sourceContent,
      targetContent,
      connectionType,
      justification
    );

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: `Eres un experto en comprensión lectora inferencial. Evalúas si una conexión
            propuesta entre dos fragmentos de texto es lógicamente coherente y está bien fundamentada.
            Respondes siempre en español con feedback constructivo y específico.`
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: this.TEMPERATURE,
        max_tokens: this.MAX_TOKENS_CONNECTION,
        response_format: { type: 'json_object' }
      });

      const analysis: ConnectionAnalysis = JSON.parse(
        response.choices[0].message.content || '{}'
      );

      // Cachear resultado
      await this.redis.setex(cacheKey, this.CACHE_TTL, JSON.stringify(analysis));

      // Logging para monitoreo
      this.logger.info('Connection validated', {
        coherenceScore: analysis.coherenceScore,
        tokens: response.usage?.total_tokens
      });

      return analysis;

    } catch (error) {
      this.logger.error('Error validating connection with GPT-4', error);
      // Fallback simple
      return this.fallbackConnectionValidation(justification);
    }
  }

  /**
   * Validar el grafo conceptual completo
   */
  async validateEntireGraph(
    fragments: InferenceFragment[],
    connections: StudentConnection[],
    templateConnections: ConnectionTemplate[]
  ): Promise<GraphAnalysis> {
    const prompt = this.buildGraphValidationPrompt(
      fragments,
      connections,
      templateConnections
    );

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: `Eres un experto en análisis de comprensión lectora y mapas conceptuales.
            Evalúas la calidad global del razonamiento inferencial de un estudiante basándote en
            las conexiones que estableció entre fragmentos de texto. Proporcionas feedback detallado
            y constructivo en español.`
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: this.TEMPERATURE,
        max_tokens: this.MAX_TOKENS_GRAPH,
        response_format: { type: 'json_object' }
      });

      const analysis: GraphAnalysis = JSON.parse(
        response.choices[0].message.content || '{}'
      );

      this.logger.info('Graph validated', {
        overallScore: analysis.overallScore,
        connections: connections.length,
        tokens: response.usage?.total_tokens
      });

      return analysis;

    } catch (error) {
      this.logger.error('Error validating graph with GPT-4', error);
      return this.fallbackGraphValidation(connections, templateConnections);
    }
  }

  /**
   * Generar hint adaptativo
   */
  async generateHint(
    fragments: InferenceFragment[],
    currentConnections: StudentConnection[],
    templateConnections: ConnectionTemplate[]
  ): Promise<InferenceHintResponse['hint']> {
    // Identificar conexiones modelo no exploradas
    const exploredConnections = new Set(
      currentConnections.map(c => `${c.sourceFragmentId}-${c.targetFragmentId}`)
    );

    const unexploredTemplate = templateConnections.find(tc =>
      !exploredConnections.has(`${tc.sourceFragmentId}-${tc.targetFragmentId}`)
    );

    if (!unexploredTemplate) {
      throw new Error('No hay más conexiones por explorar');
    }

    const sourceFragment = fragments.find(f => f.id === unexploredTemplate.sourceFragmentId)!;
    const targetFragment = fragments.find(f => f.id === unexploredTemplate.targetFragmentId)!;

    const prompt = `
      Proporciona una PISTA BREVE (30-50 palabras) para ayudar a un estudiante a identificar
      una conexión entre estos dos fragmentos sobre Marie Curie:

      Fragmento ${sourceFragment.fragmentNumber}: "${sourceFragment.content}"

      Fragmento ${targetFragment.fragmentNumber}: "${targetFragment.content}"

      Tipo de relación: ${this.translateConnectionType(unexploredTemplate.connectionType)}

      La pista debe ORIENTAR sin REVELAR la respuesta completa. Usa preguntas guía o señala
      aspectos clave para que el estudiante llegue a la conclusión por sí mismo.

      Responde SOLO con el texto de la pista, sin prefijos ni explicaciones adicionales.
    `;

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: 'Eres un tutor educativo que proporciona pistas sutiles y pedagógicas.'
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.7, // Más creativo para hints variados
        max_tokens: 100
      });

      const clue = response.choices[0].message.content?.trim() ||
        'Intenta buscar cómo estos dos fragmentos se relacionan en términos de causa y efecto.';

      return {
        sourceFragmentNumber: sourceFragment.fragmentNumber,
        targetFragmentNumber: targetFragment.fragmentNumber,
        suggestedType: unexploredTemplate.connectionType,
        clue
      };

    } catch (error) {
      this.logger.error('Error generating hint', error);
      // Fallback genérico
      return {
        sourceFragmentNumber: sourceFragment.fragmentNumber,
        targetFragmentNumber: targetFragment.fragmentNumber,
        suggestedType: unexploredTemplate.connectionType,
        clue: `Explora la relación entre los fragmentos ${sourceFragment.fragmentNumber} y ${targetFragment.fragmentNumber}.`
      };
    }
  }

  /**
   * Prompt para validación de conexión individual
   */
  private buildConnectionValidationPrompt(
    sourceContent: string,
    targetContent: string,
    connectionType: ConnectionType,
    justification: string
  ): string {
    const typeExplanations = {
      cause_effect: 'Causa-Efecto: El primer fragmento explica POR QUÉ ocurrió lo del segundo',
      evidence_conclusion: 'Evidencia-Conclusión: El primer fragmento RESPALDA la afirmación del segundo',
      comparison: 'Comparación/Contraste: Los fragmentos presentan ideas SIMILARES u OPUESTAS',
      temporal_sequence: 'Secuencia Temporal: Describen eventos RELACIONADOS CRONOLÓGICAMENTE',
      elaboration: 'Elaboración: El segundo fragmento AMPLÍA o DETALLA información del primero'
    };

    return `
Evalúa la siguiente conexión propuesta entre dos fragmentos de texto sobre Marie Curie:

**Fragmento Origen:**
"${sourceContent}"

**Fragmento Destino:**
"${targetContent}"

**Tipo de Relación Propuesta:** ${typeExplanations[connectionType]}

**Justificación del Estudiante:**
"${justification}"

**Tu tarea:**
1. Determina si la conexión es lógicamente coherente (isValid: true/false)
2. Asigna un puntaje de coherencia (coherenceScore: 0-100)
3. Proporciona feedback constructivo específico (feedback: 100-150 palabras)
4. Identifica elementos bien fundamentados (strengths: array de strings)
5. Sugiere mejoras concretas si aplica (improvements: array de strings)
6. Indica tu nivel de confianza en la evaluación (confidence: 0-1)

**Criterios de evaluación:**
- ¿La relación propuesta tiene sentido dado el tipo de conexión?
- ¿La justificación demuestra comprensión de ambos fragmentos?
- ¿Se respeta el contexto histórico de Marie Curie?
- ¿El razonamiento es lógicamente sólido?

**Formato de respuesta (JSON estricto):**
{
  "isValid": boolean,
  "coherenceScore": number (0-100),
  "feedback": "string de 100-150 palabras",
  "strengths": ["string", "string"],
  "improvements": ["string", "string"],
  "confidence": number (0-1)
}

**Importante:** Sé constructivo y pedagógico. Si la conexión es incorrecta, explica POR QUÉ y CÓMO mejorarla.
    `.trim();
  }

  /**
   * Prompt para validación global del grafo
   */
  private buildGraphValidationPrompt(
    fragments: InferenceFragment[],
    connections: StudentConnection[],
    templateConnections: ConnectionTemplate[]
  ): string {
    const fragmentsText = fragments
      .map(f => `[${f.fragmentNumber}] ${f.content}`)
      .join('\n\n');

    const connectionsText = connections
      .map(c => {
        const source = fragments.find(f => f.id === c.sourceFragmentId);
        const target = fragments.find(f => f.id === c.targetFragmentId);
        return `• [${source?.fragmentNumber}] → [${target?.fragmentNumber}]: ${this.translateConnectionType(c.connectionType)}\n  Justificación: "${c.justification}"`;
      })
      .join('\n');

    return `
Evalúa el mapa conceptual completo que un estudiante creó conectando fragmentos de texto sobre Marie Curie.

**FRAGMENTOS DEL TEXTO:**
${fragmentsText}

**CONEXIONES REALIZADAS POR EL ESTUDIANTE:**
${connectionsText}

**Tu tarea:**
Proporciona una evaluación holística del razonamiento inferencial del estudiante en estas 4 dimensiones:

1. **Cobertura** (0-25 puntos): ¿Conectó los conceptos principales? ¿Cubrió las ideas clave?
2. **Coherencia Global** (0-25 puntos): ¿Las conexiones forman una red lógica consistente?
3. **Profundidad Inferencial** (0-25 puntos): ¿Identificó relaciones no obvias? ¿Demostró pensamiento complejo?
4. **Precisión Contextual** (0-25 puntos): ¿Respeta el contexto histórico de Marie Curie?

**Además, proporciona:**
- Puntuación total (overallScore: suma de dimensiones, 0-100)
- Feedback narrativo personalizado (feedback: 200-300 palabras)
- Conexiones importantes que omitió (missedConnections: array)
- Sugerencias concretas de mejora (suggestedImprovements: array de 2-3 strings)

**Formato de respuesta (JSON estricto):**
{
  "overallScore": number (0-100),
  "dimensions": {
    "coverage": number (0-25),
    "globalCoherence": number (0-25),
    "inferentialDepth": number (0-25),
    "contextualAccuracy": number (0-25)
  },
  "feedback": "string de 200-300 palabras con análisis detallado",
  "missedConnections": [
    {
      "sourceFragmentNumber": number,
      "targetFragmentNumber": number,
      "connectionType": "cause_effect|evidence_conclusion|comparison|temporal_sequence|elaboration",
      "whyImportant": "string explicando por qué esta conexión es clave"
    }
  ],
  "suggestedImprovements": ["string", "string", "string"]
}

**Tono:** Constructivo, pedagógico, específico. Reconoce logros y guía mejoras concretas.
    `.trim();
  }

  /**
   * Traducir tipos de conexión a español
   */
  private translateConnectionType(type: ConnectionType): string {
    const translations = {
      cause_effect: 'Causa-Efecto',
      evidence_conclusion: 'Evidencia-Conclusión',
      comparison: 'Comparación/Contraste',
      temporal_sequence: 'Secuencia Temporal',
      elaboration: 'Elaboración'
    };
    return translations[type];
  }

  /**
   * Generar cache key para conexión
   */
  private generateConnectionCacheKey(
    source: string,
    target: string,
    type: ConnectionType,
    justification: string
  ): string {
    const hash = require('crypto')
      .createHash('sha256')
      .update(`${source}|${target}|${type}|${justification}`)
      .digest('hex')
      .substring(0, 16);
    return `inference-validation:${hash}`;
  }

  /**
   * Validación fallback sin IA
   */
  private fallbackConnectionValidation(justification: string): ConnectionAnalysis {
    const wordCount = justification.split(/\s+/).length;
    const coherenceScore = Math.min(Math.max((wordCount - 10) * 5, 40), 70);

    return {
      isValid: wordCount >= 10,
      coherenceScore,
      feedback: 'Tu conexión ha sido registrada. La validación detallada estará disponible pronto cuando el sistema esté completamente en línea.',
      strengths: ['Has proporcionado una justificación'],
      improvements: ['Intenta desarrollar más tu razonamiento con detalles específicos del texto'],
      confidence: 0.5
    };
  }

  /**
   * Validación fallback de grafo sin IA
   */
  private fallbackGraphValidation(
    connections: StudentConnection[],
    templateConnections: ConnectionTemplate[]
  ): GraphAnalysis {
    const connectionCount = connections.length;
    const coverageScore = Math.min((connectionCount / templateConnections.length) * 25, 25);

    return {
      overallScore: Math.min(coverageScore * 4, 70),
      dimensions: {
        coverage: coverageScore,
        globalCoherence: 15,
        inferentialDepth: 15,
        contextualAccuracy: 15
      },
      feedback: 'Tu mapa conceptual ha sido registrado. El análisis completo estará disponible cuando el sistema de IA esté completamente operativo. Has creado múltiples conexiones, lo cual demuestra esfuerzo de síntesis.',
      missedConnections: [],
      suggestedImprovements: [
        'Intenta identificar más relaciones de causa-efecto',
        'Busca conexiones menos obvias entre los fragmentos',
        'Considera el contexto histórico al establecer relaciones'
      ]
    };
  }
}

export default new InferenceAIService();
```

### Content Example (Marie Curie)

```typescript
// Ejemplo de caso fragmentado para la mecánica
const MARIE_CURIE_CASE_EXAMPLE: InferenceCase = {
  id: 'mc09-curie-001',
  title: 'El Camino Científico de Marie Curie',
  description: 'Conecta ideas sobre los desafíos y logros de Marie Curie',
  topic: 'marie_curie',
  difficultyLevel: 'intermediate',
  timeLimitMinutes: 20,
  minConnectionsRequired: 6,
  fragments: [
    {
      id: 'frag-1',
      caseId: 'mc09-curie-001',
      fragmentNumber: 1,
      content: 'Marie Curie nació en Polonia en 1867 bajo el nombre de Maria Sklodowska. En su juventud, las mujeres polacas tenían prohibido acceder a la universidad, lo que la obligó a educarse en secreto en la "Universidad Volante", una institución clandestina.',
      isKeyFragment: true,
      difficulty: 'easy'
    },
    {
      id: 'frag-2',
      caseId: 'mc09-curie-001',
      fragmentNumber: 2,
      content: 'A los 24 años, Marie se trasladó a París para estudiar física y matemáticas en la Sorbonne. Vivía en condiciones extremadamente precarias, en una buhardilla sin calefacción, y a menudo no tenía suficiente dinero para alimentarse adecuadamente.',
      isKeyFragment: false,
      difficulty: 'easy'
    },
    {
      id: 'frag-3',
      caseId: 'mc09-curie-001',
      fragmentNumber: 3,
      content: 'En 1895, Marie se casó con Pierre Curie, un físico francés que compartía su pasión por la ciencia. Juntos formaron un equipo de investigación excepcional, trabajando en un laboratorio improvisado que antes había sido un cobertizo.',
      isKeyFragment: false,
      difficulty: 'medium'
    },
    {
      id: 'frag-4',
      caseId: 'mc09-curie-001',
      fragmentNumber: 4,
      content: 'Los Curie dedicaron años al estudio de materiales radiactivos, procesando toneladas de pechblenda manualmente en condiciones peligrosas. Marie desarrolló el concepto de "radiactividad", un término que ella misma acuñó para describir el fenómeno que observaban.',
      isKeyFragment: true,
      difficulty: 'medium'
    },
    {
      id: 'frag-5',
      caseId: 'mc09-curie-001',
      fragmentNumber: 5,
      content: 'En 1903, Marie Curie se convirtió en la primera mujer en ganar un Premio Nobel, compartiendo el galardón de Física con su esposo Pierre y Henri Becquerel. Sin embargo, inicialmente su nombre no estaba en la nominación; Pierre insistió en que se incluyera.',
      isKeyFragment: true,
      difficulty: 'medium'
    },
    {
      id: 'frag-6',
      caseId: 'mc09-curie-001',
      fragmentNumber: 6,
      content: 'Tras la muerte accidental de Pierre en 1906, Marie asumió su cátedra en la Sorbonne, convirtiéndose en la primera mujer profesora de la institución. Continuó su investigación en solitario a pesar del profundo dolor personal.',
      isKeyFragment: true,
      difficulty: 'hard'
    },
    {
      id: 'frag-7',
      caseId: 'mc09-curie-001',
      fragmentNumber: 7,
      content: 'En 1911, Marie ganó un segundo Premio Nobel, esta vez en Química, por el aislamiento del radio puro. Este logro la convirtió en la primera persona en la historia en recibir dos Premios Nobel en diferentes disciplinas científicas.',
      isKeyFragment: true,
      difficulty: 'medium'
    },
    {
      id: 'frag-8',
      caseId: 'mc09-curie-001',
      fragmentNumber: 8,
      content: 'Durante la Primera Guerra Mundial, Marie desarrolló unidades móviles de rayos X para asistir a los soldados heridos en el frente. Estas "petites Curies" salvaron innumerables vidas al permitir localizar balas y fragmentos de metralla.',
      isKeyFragment: false,
      difficulty: 'medium'
    },
    {
      id: 'frag-9',
      caseId: 'mc09-curie-001',
      fragmentNumber: 9,
      content: 'La exposición prolongada a materiales radiactivos sin protección adecuada afectó gravemente la salud de Marie. En 1934, murió de anemia aplásica, una enfermedad directamente causada por la radiación a la que se había expuesto durante décadas.',
      isKeyFragment: true,
      difficulty: 'hard'
    },
    {
      id: 'frag-10',
      caseId: 'mc09-curie-001',
      fragmentNumber: 10,
      content: 'El legado de Marie Curie trasciende sus descubrimientos científicos. Rompió barreras de género en la ciencia, inspirando a generaciones de mujeres a perseguir carreras en campos tradicionalmente dominados por hombres.',
      isKeyFragment: false,
      difficulty: 'medium'
    }
  ],
  keyFragments: ['frag-1', 'frag-4', 'frag-5', 'frag-6', 'frag-7', 'frag-9'],
  createdAt: new Date(),
  isActive: true
};
```

---

## Riesgos y Mitigaciones

### Riesgo 1: Complejidad Cognitiva Alta para Estudiantes Jóvenes
**Impacto**: Alto
**Probabilidad**: Media
**Mitigación**:
- Implementar 3 niveles de dificultad claramente diferenciados
- Proporcionar tutorial interactivo en primera sesión
- Incluir ejemplos visuales de conexiones válidas
- Hints adaptativos disponibles desde el inicio
- Feedback pedagógico personalizado según edad

### Riesgo 2: Costos Elevados de OpenAI API
**Impacto**: Alto
**Probabilidad**: Media
**Mitigación**:
- Cache agresivo de validaciones idénticas (12h TTL)
- Rate limiting estricto (20 validaciones/min por usuario)
- Validación global opcional (estudiante decide cuándo)
- Monitoreo de costos en tiempo real con alertas ($150/mes threshold)
- Fallback a validación basada en reglas si budget excedido

### Riesgo 3: Latencia de Renderizado del Grafo D3.js
**Impacto**: Medio
**Probabilidad**: Baja
**Mitigación**:
- Límite de 15 nodos máximo por caso
- Force-directed graph con parámetros optimizados
- Debouncing de actualizaciones visuales (300ms)
- WebWorkers para cálculos de física si > 10 nodos
- Canvas rendering fallback para dispositivos de baja potencia

### Riesgo 4: Dificultad de Uso en Móvil
**Impacto**: Medio
**Probabilidad**: Media
**Mitigación**:
- Gestos táctiles optimizados (tap, long-press, pinch-zoom)
- Nodos y aristas con áreas de toque ampliadas (44px mínimo)
- Layout responsive con scroll vertical en mobile
- Controles simplificados para pantallas pequeñas
- Tests exhaustivos en dispositivos reales (iOS, Android)

---

## Notas de Implementación

1. **Prioridad de Desarrollo**: Comenzar por versión básica con 2 tipos de relación (causa-efecto, evidencia-conclusión) antes de implementar los 5 tipos completos

2. **Optimización D3.js**: Usar `d3.forceSimulation()` con `alphaDecay` optimizado para convergencia rápida (< 2 segundos)

3. **Testing de Prompts GPT-4**: Iterar prompts con educadores antes de producción, validar consistencia en 50+ evaluaciones de prueba

4. **Accesibilidad del Grafo**: Implementar descripción textual alternativa del grafo para lectores de pantalla

5. **Gamificación**: Animaciones de conexión con partículas que viajan por las aristas, sonidos sutiles de confirmación

6. **Internacionalización**: Preparar para futuro soporte en inglés y francés

7. **Dashboard Docente**: Visualizar mapas conceptuales de estudiantes para identificar patrones de comprensión

---

**Creado**: 2025-10-28
**Última actualización**: 2025-10-28
**Autor**: Equipo GAMILIT - Módulo de Comprensión Inferencial
**Revisores**: Equipo Pedagógico, Equipo de IA, Equipo Frontend
