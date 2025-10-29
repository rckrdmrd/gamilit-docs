# US-003-25: Generador de Resúmenes (Creative Writing)

## Información Básica

- **ID**: US-003-25
- **Título**: Generador de Resúmenes con Escritura Creativa sobre Marie Curie
- **Epic**: EPIC-003 - Educational Mechanics
- **Módulo**: Módulo 5 - Producción Lectora (Reading Production)
- **Mecánica**: MC-25 Creative Writing
- **Sprint**: Sprint 7
- **Estimación**: 16 Story Points
- **Complejidad**: Alta
- **Prioridad**: Alta
- **Estado**: 📝 Pendiente (Backend AI Integration Required)

---

## Historia de Usuario

**Como** estudiante que ha completado la lectura sobre Marie Curie
**Quiero** escribir un resumen creativo de su vida utilizando un editor de texto enriquecido y recibir retroalimentación inteligente
**Para** demostrar mi comprensión del contenido a través de la producción escrita original y mejorar mis habilidades de escritura creativa

---

## Valor de Negocio

### Impacto Pedagógico
- **Producción Escrita**: Transición de consumo pasivo a producción activa de contenido
- **Creatividad**: Fomento de expresión personal mientras se demuestra comprensión
- **Síntesis de Información**: Capacidad de condensar información compleja en narrativas coherentes
- **Feedback Constructivo**: Retroalimentación específica y accionable mediante IA (GPT-4)
- **Iteración y Mejora**: Sistema de drafts que permite revisión y refinamiento

### Métricas de Éxito
- **Tasa de Completación**: >70% de estudiantes escriben al menos un draft completo
- **Longitud Promedio**: 200-400 palabras por resumen
- **Calidad Promedio**: Score promedio >65/100 en primera versión
- **Revisión**: >40% de estudiantes revisan su trabajo después del feedback
- **Satisfacción**: Rating >4.0/5 en feedback recibido
- **Tiempo Promedio**: 15-25 minutos para completar primer draft

---

## Criterios de Aceptación

### CA-01: Rich Text Editor Integrado
**Dado** que un estudiante inicia la mecánica de escritura creativa
**Cuando** accede al editor de texto
**Entonces** debe tener acceso a un editor rico (TipTap) con:
- Formato de texto: negrita, cursiva, subrayado
- Listas: viñetas y numeradas
- Encabezados: H1, H2, H3
- Alineación de texto: izquierda, centro, derecha
- Undo/Redo completo
- Shortcuts de teclado estándar (Ctrl+B, Ctrl+I, Ctrl+Z)
- Interfaz limpia y no intrusiva
- Compatible con copy/paste desde otras fuentes

### CA-02: Prompt Creativo Contextualizado
**Dado** que el estudiante está en el editor
**Cuando** visualiza la pantalla inicial
**Entonces** debe ver un prompt creativo que incluya:
- Título claro: "Escribe un Resumen Creativo sobre Marie Curie"
- Instrucciones específicas:
  - "Escribe una narrativa creativa (200-400 palabras) que resuma la vida de Marie Curie"
  - "Puedes usar primera persona, diálogo imaginado o estilo periodístico"
  - "Incluye al menos: 3 eventos importantes, 2 descubrimientos científicos, 1 desafío superado"
- Objetivos de aprendizaje visibles
- Rúbrica de evaluación resumida
- Ejemplo opcional (colapsable) de cómo podría verse un buen resumen

### CA-03: Contador de Palabras en Tiempo Real
**Dado** que el estudiante está escribiendo
**Cuando** ingresa texto en el editor
**Entonces** el sistema debe:
- Mostrar contador de palabras en tiempo real actualizado cada segundo
- Indicar objetivo visual: "234 / 200-400 palabras"
- Usar código de colores:
  - Rojo: <150 palabras (muy corto)
  - Amarillo: 150-199 palabras (casi suficiente)
  - Verde: 200-400 palabras (rango ideal)
  - Amarillo: 401-500 palabras (un poco largo)
  - Rojo: >500 palabras (demasiado largo)
- Mostrar también contador de caracteres (información secundaria)
- No bloquear envío si está fuera del rango ideal (permitir flexibilidad)

### CA-04: Auto-Guardado de Drafts
**Dado** que el estudiante está escribiendo
**Cuando** ha transcurrido 30 segundos desde el último cambio
**Entonces** el sistema debe:
- Guardar automáticamente el contenido como draft
- Mostrar indicador visual sutil: "Guardado automáticamente a las 14:23"
- Mantener historial de últimos 10 drafts con timestamp
- Permitir recuperación si el navegador se cierra accidentalmente
- Almacenar drafts en localStorage como backup local
- Sincronizar con backend cuando hay conexión disponible
- No interrumpir la experiencia de escritura (guardado silencioso)

### CA-05: Historial de Versiones
**Dado** que el estudiante ha guardado múltiples versiones
**Cuando** accede a "Ver Historial de Versiones"
**Entonces** debe ver:
- Lista cronológica de todas las versiones guardadas
- Timestamp de cada versión (ej: "Hace 5 minutos", "Hace 1 hora")
- Primeras 50 palabras de cada versión como preview
- Contador de palabras de cada versión
- Botones de acción:
  - **Ver**: Visualizar versión completa en modal
  - **Restaurar**: Cargar esta versión en el editor (con confirmación)
  - **Eliminar**: Borrar esta versión (excepto la más reciente)
- Indicador de cuál es la versión actualmente en el editor
- Capacidad de comparar dos versiones lado a lado (diff view)

### CA-06: Evaluación con IA (GPT-4)
**Dado** que el estudiante completa su resumen y hace clic en "Enviar para Evaluación"
**Cuando** el sistema procesa el texto con GPT-4
**Entonces** debe recibir evaluación estructurada basada en la siguiente rúbrica:

**Rúbrica de Evaluación (100 puntos total)**:

1. **Creatividad & Originalidad** (25 puntos)
   - Ideas originales y perspectiva única
   - Uso de recursos literarios (metáforas, diálogo, descripción vivida)
   - Enfoque innovador al contenido
   - Voz personal auténtica

2. **Coherencia & Organización** (25 puntos)
   - Estructura narrativa lógica (inicio, desarrollo, cierre)
   - Transiciones fluidas entre ideas
   - Párrafos bien organizados
   - Ritmo y flow de lectura

3. **Comprensión del Contenido** (25 puntos)
   - Inclusión precisa de eventos importantes de Marie Curie
   - Mención correcta de descubrimientos científicos
   - Representación de desafíos superados
   - Contextualización histórica apropiada
   - Uso correcto de terminología científica

4. **Voz & Estilo** (15 puntos)
   - Tono apropiado al objetivo
   - Consistencia de voz narrativa
   - Estilo atractivo y envolvente
   - Conexión emocional con el lector

5. **Mecánica de Escritura** (10 puntos)
   - Gramática correcta
   - Ortografía sin errores
   - Puntuación apropiada
   - Construcción de oraciones variada

**Respuesta de la IA debe incluir**:
```json
{
  "scores": {
    "creativity": 0-25,
    "coherence": 0-25,
    "comprehension": 0-25,
    "voice": 0-15,
    "mechanics": 0-10,
    "total": 0-100
  },
  "strengths": [
    "Fortaleza específica 1 con ejemplo del texto",
    "Fortaleza específica 2 con ejemplo del texto"
  ],
  "improvements": [
    "Área de mejora 1 con sugerencia concreta",
    "Área de mejora 2 con sugerencia concreta"
  ],
  "feedback": "Párrafo de retroalimentación narrativa que conecta los puntos anteriores",
  "encouragement": "Mensaje motivacional personalizado",
  "specificExamples": [
    {
      "quote": "Fragmento del texto del estudiante",
      "comment": "Por qué este fragmento es efectivo o cómo mejorarlo"
    }
  ]
}
```

### CA-07: Panel de Retroalimentación Visualizada
**Dado** que el estudiante recibe feedback de la IA
**Cuando** visualiza los resultados
**Entonces** debe ver un panel interactivo con:

**Sección 1: Score General**
- Círculo radial animado mostrando score total (0-100)
- Código de colores:
  - 90-100: Verde (Excelente)
  - 75-89: Azul (Muy Bueno)
  - 60-74: Amarillo (Bueno)
  - 40-59: Naranja (Necesita Mejora)
  - 0-39: Rojo (Requiere Revisión)
- Mensaje de nivel alcanzado

**Sección 2: Desglose por Dimensión**
- 5 barras horizontales animadas (una por dimensión)
- Puntuación y porcentaje para cada dimensión
- Tooltips explicando qué evalúa cada dimensión
- Ordenadas de mayor a menor puntuación

**Sección 3: Fortalezas (Destacadas en Verde)**
- Mínimo 2 fortalezas identificadas
- Iconos positivos (✓, ⭐)
- Citas específicas del texto del estudiante
- Explicación de por qué es efectivo

**Sección 4: Áreas de Mejora (Destacadas en Azul Constructivo)**
- Mínimo 2 áreas de mejora
- Iconos de mejora (💡, 🎯)
- Sugerencias concretas y accionables
- Ejemplos de cómo podría mejorarse

**Sección 5: Ejemplos Específicos**
- 2-3 fragmentos del texto del estudiante citados
- Análisis de cada fragmento (qué funciona, qué mejorar)
- Sugerencias de reescritura cuando sea aplicable

**Sección 6: Mensaje de Cierre**
- Feedback narrativo personalizado (2-3 oraciones)
- Mensaje motivacional
- Invitación a revisar y reenviar

### CA-08: Sistema de Revisión e Iteración
**Dado** que el estudiante ha recibido feedback
**Cuando** decide revisar su trabajo
**Entonces** el sistema debe:
- Mantener visible el panel de feedback mientras edita (panel lateral o colapsable)
- Permitir editar el texto directamente en el mismo editor
- Resaltar (opcionalmente) las áreas mencionadas en el feedback
- Ofrecer botón "Enviar Revisión" para nueva evaluación
- Permitir múltiples iteraciones sin límite
- Registrar número de revisiones para analytics
- Otorgar bonus de XP por revisar (+10% de XP si mejora el score)
- Comparar scores entre versiones original y revisada
- Mostrar gráfico de progreso si hay múltiples iteraciones

### CA-09: Puntuación y Recompensas
**Dado** que el estudiante completa la mecánica
**Cuando** recibe su score final de la IA
**Entonces** el sistema debe calcular recompensas:

**Fórmula de Puntuación**:
```javascript
// Score base de la IA
const baseScore = aiEvaluation.scores.total; // 0-100

// Bonus por longitud apropiada
const wordCount = countWords(text);
const lengthBonus = (wordCount >= 200 && wordCount <= 400) ? 10 : 0;

// Bonus por revisión e iteración
const revisionBonus = (revisionsCount >= 1 && improvedScore) ? 10 : 0;

// Bonus por creatividad excepcional
const creativityBonus = (aiEvaluation.scores.creativity >= 23) ? 5 : 0;

// Score final
const finalScore = Math.min(100, baseScore + lengthBonus + revisionBonus + creativityBonus);
```

**Recompensas**:
- **ML Coins**: `finalScore * 3` (ej: 80 puntos = 240 ML Coins)
- **XP**: `finalScore * 2.5` (ej: 80 puntos = 200 XP)
- **Badges**:
  - "Primera Historia" (primer resumen completado)
  - "Escritor Persistente" (3+ revisiones)
  - "Maestro Creativo" (score de creatividad >23/25)
  - "Perfeccionista" (score total >95/100)
  - "Biógrafo de Curie" (completa resumen de Marie Curie)

### CA-10: Diseño Responsive y Experiencia de Escritura
**Dado** que el estudiante accede desde cualquier dispositivo
**Cuando** usa el editor de escritura creativa
**Entonces** debe:

**Desktop (>1024px)**:
- Editor principal ocupa 60% del ancho
- Panel de instrucciones lateral visible (40%)
- Contador de palabras en esquina superior derecha
- Toolbar de formato siempre visible
- Vista previa opcional en modal
- Atajos de teclado funcionales

**Tablet (768px - 1023px)**:
- Editor ocupa ancho completo
- Instrucciones en panel colapsable superior
- Contador de palabras en barra inferior
- Toolbar sticky en scroll
- Orientación landscape recomendada

**Mobile (320px - 767px)**:
- Editor full-screen con scroll
- Instrucciones en modal inicial (descartable)
- Contador de palabras siempre visible arriba
- Toolbar simplificada en formato colapsable
- Teclado virtual no oculta contador
- Botón flotante para guardar/enviar
- Opción de modo "sin distracciones" (oculta UI excepto editor)

**Accesibilidad**:
- Navegación completa por teclado
- ARIA labels en todos los botones de formato
- Alto contraste opcional
- Tamaño de fuente ajustable (14px-20px)
- Compatible con lectores de pantalla
- Focus visible en elementos interactivos

### CA-11: Prevención de Plagio y Originalidad
**Dado** que el sistema evalúa contenido de estudiantes
**Cuando** detecta posible contenido copiado
**Entonces** debe:
- Integrar verificación básica de similitud con texto original de Marie Curie
- Alertar si >40% del texto es copia literal del contenido fuente
- Mostrar advertencia: "Detectamos similitud alta con el texto original. Recuerda usar tus propias palabras."
- No bloquear envío pero reducir score de originalidad
- Registrar flag para revisión manual por docente
- Educar sobre parafraseo apropiado vs plagio
- Permitir citas breves si están entrecomilladas

### CA-12: Exportación y Compartir
**Dado** que el estudiante completa su resumen
**Cuando** quiere guardar o compartir su trabajo
**Entonces** debe poder:
- **Descargar** en formatos:
  - PDF (formateado con estilo)
  - DOCX (Microsoft Word)
  - TXT (texto plano)
  - HTML (con estilos)
- **Copiar** al portapapeles con formato preservado
- **Compartir** con:
  - Docente (mediante plataforma)
  - Compañeros de clase (si habilitado por docente)
  - Portfolio personal (si feature está activa)
- **Imprimir** con opción de incluir feedback de IA
- Incluir watermark con nombre de estudiante y fecha

---

## Notas Técnicas

### Frontend

#### Componente Principal: `CreativeWritingMechanic.tsx`

```typescript
import { useEditor, EditorContent } from '@tiptap/react';
import StarterKit from '@tiptap/starter-kit';
import CharacterCount from '@tiptap/extension-character-count';
import Placeholder from '@tiptap/extension-placeholder';

interface CreativeWritingProps {
  contentId: string;        // ID del contenido (Marie Curie)
  mechanicId: string;       // ID de la mecánica
  userId: string;           // ID del estudiante
  prompt: WritingPrompt;    // Prompt específico
  onComplete: (result: WritingResult) => void;
}

interface WritingPrompt {
  id: string;
  title: string;
  instructions: string[];
  requirements: {
    minWords: number;
    maxWords: number;
    requiredElements: string[];
  };
  rubric: EvaluationRubric;
  exampleText?: string;
}

interface WritingResult {
  text: string;
  wordCount: number;
  evaluation: AIEvaluation;
  score: number;
  timeSpent: number;
  revisionsCount: number;
}

interface AIEvaluation {
  scores: {
    creativity: number;      // 0-25
    coherence: number;       // 0-25
    comprehension: number;   // 0-25
    voice: number;           // 0-15
    mechanics: number;       // 0-10
    total: number;           // 0-100
  };
  strengths: string[];
  improvements: string[];
  feedback: string;
  encouragement: string;
  specificExamples: {
    quote: string;
    comment: string;
  }[];
}

const CreativeWritingMechanic: React.FC<CreativeWritingProps> = ({
  contentId,
  mechanicId,
  userId,
  prompt,
  onComplete
}) => {
  const [wordCount, setWordCount] = useState(0);
  const [drafts, setDrafts] = useState<Draft[]>([]);
  const [evaluation, setEvaluation] = useState<AIEvaluation | null>(null);
  const [isEvaluating, setIsEvaluating] = useState(false);
  const [showFeedback, setShowFeedback] = useState(false);

  const editor = useEditor({
    extensions: [
      StarterKit,
      CharacterCount.configure({
        limit: prompt.requirements.maxWords * 6, // Rough estimate
      }),
      Placeholder.configure({
        placeholder: 'Comienza a escribir tu resumen creativo aquí...',
      }),
    ],
    content: loadLastDraft(userId, mechanicId),
    onUpdate: ({ editor }) => {
      const text = editor.getText();
      const words = text.trim().split(/\s+/).filter(w => w.length > 0);
      setWordCount(words.length);

      // Auto-save every 30 seconds
      debouncedSave(editor.getHTML());
    },
  });

  const debouncedSave = useCallback(
    debounce((content: string) => {
      saveDraft({
        userId,
        mechanicId,
        content,
        wordCount,
        timestamp: Date.now(),
      });
    }, 30000),
    [userId, mechanicId]
  );

  const handleSubmit = async () => {
    if (!editor) return;

    const text = editor.getHTML();
    const plainText = editor.getText();

    setIsEvaluating(true);

    try {
      const result = await evaluateCreativeWriting({
        mechanicId,
        userId,
        text: plainText,
        wordCount,
        prompt,
      });

      setEvaluation(result.evaluation);
      setShowFeedback(true);

      // Save as final submission
      await submitFinalVersion({
        mechanicId,
        userId,
        text,
        evaluation: result.evaluation,
      });

      onComplete(result);
    } catch (error) {
      console.error('Evaluation error:', error);
      toast.error('Error al evaluar tu escritura. Intenta de nuevo.');
    } finally {
      setIsEvaluating(false);
    }
  };

  const handleRevision = () => {
    setShowFeedback(false);
    // Keep feedback visible in side panel
  };

  return (
    <div className="creative-writing-mechanic">
      {/* Prompt Section */}
      <PromptPanel prompt={prompt} />

      {/* Editor Section */}
      <div className="editor-container">
        <MenuBar editor={editor} />

        <EditorContent editor={editor} className="prose-editor" />

        <div className="editor-footer">
          <WordCounter
            count={wordCount}
            min={prompt.requirements.minWords}
            max={prompt.requirements.maxWords}
          />

          <AutoSaveIndicator lastSaved={lastSavedTime} />
        </div>
      </div>

      {/* Draft History */}
      <DraftHistoryPanel
        drafts={drafts}
        onRestore={(draft) => editor?.commands.setContent(draft.content)}
      />

      {/* Actions */}
      <div className="actions">
        <Button
          variant="secondary"
          onClick={showDraftHistory}
        >
          Ver Historial
        </Button>

        <Button
          variant="primary"
          onClick={handleSubmit}
          disabled={wordCount < prompt.requirements.minWords || isEvaluating}
          loading={isEvaluating}
        >
          {isEvaluating ? 'Evaluando...' : 'Enviar para Evaluación'}
        </Button>
      </div>

      {/* Feedback Panel */}
      {showFeedback && evaluation && (
        <FeedbackPanel
          evaluation={evaluation}
          onRevise={handleRevision}
          onClose={() => setShowFeedback(false)}
        />
      )}
    </div>
  );
};
```

#### TipTap Editor Configuration

```typescript
// components/CreativeWriting/MenuBar.tsx
const MenuBar = ({ editor }) => {
  if (!editor) return null;

  return (
    <div className="menu-bar">
      <button
        onClick={() => editor.chain().focus().toggleBold().run()}
        className={editor.isActive('bold') ? 'is-active' : ''}
        title="Negrita (Ctrl+B)"
      >
        <Bold />
      </button>

      <button
        onClick={() => editor.chain().focus().toggleItalic().run()}
        className={editor.isActive('italic') ? 'is-active' : ''}
        title="Cursiva (Ctrl+I)"
      >
        <Italic />
      </button>

      <button
        onClick={() => editor.chain().focus().toggleUnderline().run()}
        className={editor.isActive('underline') ? 'is-active' : ''}
        title="Subrayado (Ctrl+U)"
      >
        <Underline />
      </button>

      <Separator />

      <button
        onClick={() => editor.chain().focus().toggleHeading({ level: 2 }).run()}
        className={editor.isActive('heading', { level: 2 }) ? 'is-active' : ''}
        title="Encabezado"
      >
        <Heading />
      </button>

      <button
        onClick={() => editor.chain().focus().toggleBulletList().run()}
        className={editor.isActive('bulletList') ? 'is-active' : ''}
        title="Lista"
      >
        <List />
      </button>

      <Separator />

      <button
        onClick={() => editor.chain().focus().undo().run()}
        disabled={!editor.can().undo()}
        title="Deshacer (Ctrl+Z)"
      >
        <Undo />
      </button>

      <button
        onClick={() => editor.chain().focus().redo().run()}
        disabled={!editor.can().redo()}
        title="Rehacer (Ctrl+Shift+Z)"
      >
        <Redo />
      </button>
    </div>
  );
};
```

#### Word Counter Component

```typescript
// components/CreativeWriting/WordCounter.tsx
const WordCounter: React.FC<{ count: number; min: number; max: number }> = ({
  count,
  min,
  max,
}) => {
  const getStatus = () => {
    if (count < min * 0.75) return 'too-short';
    if (count < min) return 'almost';
    if (count <= max) return 'ideal';
    if (count <= max * 1.25) return 'slightly-long';
    return 'too-long';
  };

  const status = getStatus();

  const statusMessages = {
    'too-short': 'Muy corto',
    'almost': 'Casi suficiente',
    'ideal': 'Longitud ideal',
    'slightly-long': 'Un poco largo',
    'too-long': 'Demasiado largo',
  };

  return (
    <div className={`word-counter status-${status}`}>
      <span className="count">{count}</span>
      <span className="separator">/</span>
      <span className="range">{min}-{max} palabras</span>
      <span className="status-label">{statusMessages[status]}</span>
    </div>
  );
};
```

#### Feedback Panel Component

```typescript
// components/CreativeWriting/FeedbackPanel.tsx
const FeedbackPanel: React.FC<{
  evaluation: AIEvaluation;
  onRevise: () => void;
  onClose: () => void;
}> = ({ evaluation, onRevise, onClose }) => {
  const { scores, strengths, improvements, feedback, encouragement, specificExamples } = evaluation;

  const getScoreColor = (score: number, max: number) => {
    const percentage = (score / max) * 100;
    if (percentage >= 90) return 'text-green-600';
    if (percentage >= 75) return 'text-blue-600';
    if (percentage >= 60) return 'text-yellow-600';
    if (percentage >= 40) return 'text-orange-600';
    return 'text-red-600';
  };

  const getScoreLevel = (score: number) => {
    if (score >= 90) return 'Excelente';
    if (score >= 75) return 'Muy Bueno';
    if (score >= 60) return 'Bueno';
    if (score >= 40) return 'Necesita Mejora';
    return 'Requiere Revisión';
  };

  return (
    <div className="feedback-panel">
      <div className="feedback-header">
        <h2>Retroalimentación de tu Escritura</h2>
        <button onClick={onClose} className="close-btn">×</button>
      </div>

      {/* Score General */}
      <div className="overall-score">
        <CircularProgress value={scores.total} max={100} size={120} />
        <div className="score-details">
          <h3 className={getScoreColor(scores.total, 100)}>
            {scores.total}/100
          </h3>
          <p className="score-level">{getScoreLevel(scores.total)}</p>
        </div>
      </div>

      {/* Desglose por Dimensión */}
      <div className="score-breakdown">
        <h3>Desglose por Dimensión</h3>

        <ScoreBar
          label="Creatividad & Originalidad"
          score={scores.creativity}
          max={25}
          tooltip="Ideas originales, recursos literarios, perspectiva única"
        />

        <ScoreBar
          label="Coherencia & Organización"
          score={scores.coherence}
          max={25}
          tooltip="Estructura lógica, transiciones, organización de párrafos"
        />

        <ScoreBar
          label="Comprensión del Contenido"
          score={scores.comprehension}
          max={25}
          tooltip="Precisión de información, eventos importantes, terminología"
        />

        <ScoreBar
          label="Voz & Estilo"
          score={scores.voice}
          max={15}
          tooltip="Tono apropiado, consistencia de voz, estilo atractivo"
        />

        <ScoreBar
          label="Mecánica de Escritura"
          score={scores.mechanics}
          max={10}
          tooltip="Gramática, ortografía, puntuación"
        />
      </div>

      {/* Fortalezas */}
      <div className="strengths-section">
        <h3>✓ Fortalezas Destacadas</h3>
        <ul>
          {strengths.map((strength, index) => (
            <li key={index} className="strength-item">
              <CheckCircle className="icon" />
              <p>{strength}</p>
            </li>
          ))}
        </ul>
      </div>

      {/* Áreas de Mejora */}
      <div className="improvements-section">
        <h3>💡 Áreas para Mejorar</h3>
        <ul>
          {improvements.map((improvement, index) => (
            <li key={index} className="improvement-item">
              <Lightbulb className="icon" />
              <p>{improvement}</p>
            </li>
          ))}
        </ul>
      </div>

      {/* Ejemplos Específicos */}
      {specificExamples.length > 0 && (
        <div className="specific-examples">
          <h3>📝 Ejemplos de tu Texto</h3>
          {specificExamples.map((example, index) => (
            <div key={index} className="example-item">
              <blockquote>"{example.quote}"</blockquote>
              <p className="comment">{example.comment}</p>
            </div>
          ))}
        </div>
      )}

      {/* Feedback Narrativo */}
      <div className="narrative-feedback">
        <h3>Retroalimentación General</h3>
        <p>{feedback}</p>
      </div>

      {/* Mensaje Motivacional */}
      <div className="encouragement">
        <p className="encouragement-text">{encouragement}</p>
      </div>

      {/* Acciones */}
      <div className="feedback-actions">
        <Button variant="secondary" onClick={onClose}>
          Cerrar
        </Button>
        <Button variant="primary" onClick={onRevise}>
          Revisar y Mejorar
        </Button>
      </div>
    </div>
  );
};
```

#### Librerías Requeridas

```json
{
  "dependencies": {
    "react": "^18.2.0",
    "typescript": "^5.0.0",
    "@tiptap/react": "^2.1.0",
    "@tiptap/starter-kit": "^2.1.0",
    "@tiptap/extension-character-count": "^2.1.0",
    "@tiptap/extension-placeholder": "^2.1.0",
    "@tiptap/extension-underline": "^2.1.0",
    "framer-motion": "^10.0.0",
    "lodash": "^4.17.21",
    "react-icons": "^4.11.0",
    "date-fns": "^2.30.0"
  }
}
```

### Backend

#### API Endpoints

```typescript
// POST /api/mechanics/creative-writing/evaluate
// Evalúa un texto escrito por el estudiante usando GPT-4
Request: {
  mechanicId: string;
  userId: string;
  text: string;
  wordCount: number;
  prompt: WritingPrompt;
}

Response: {
  evaluation: {
    scores: {
      creativity: number;
      coherence: number;
      comprehension: number;
      voice: number;
      mechanics: number;
      total: number;
    };
    strengths: string[];
    improvements: string[];
    feedback: string;
    encouragement: string;
    specificExamples: Array<{
      quote: string;
      comment: string;
    }>;
  };
  tokensUsed: number;
  cached: boolean;
}

// POST /api/mechanics/creative-writing/save-draft
// Guarda un draft automáticamente
Request: {
  mechanicId: string;
  userId: string;
  content: string;
  wordCount: number;
  isDraft: boolean;
}

Response: {
  draftId: string;
  savedAt: string; // ISO timestamp
}

// GET /api/mechanics/creative-writing/drafts/:userId/:mechanicId
// Obtiene historial de drafts
Response: {
  drafts: Array<{
    id: string;
    content: string;
    wordCount: number;
    savedAt: string;
    preview: string; // First 50 words
  }>;
}

// POST /api/mechanics/creative-writing/submit
// Envío final de la escritura
Request: {
  mechanicId: string;
  userId: string;
  text: string;
  evaluation: AIEvaluation;
  revisionsCount: number;
  timeSpent: number; // seconds
}

Response: {
  success: boolean;
  rewards: {
    mlCoins: number;
    xp: number;
    badges: string[];
  };
  submissionId: string;
}

// GET /api/mechanics/creative-writing/export/:submissionId
// Exporta la escritura en diferentes formatos
Query Params: format=pdf|docx|txt|html

Response: File download
```

#### Database Schema

```sql
-- Tabla de configuración de prompts de escritura
CREATE TABLE creative_writing_prompts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  content_id UUID REFERENCES contents(id),
  title VARCHAR(255) NOT NULL,
  instructions TEXT[] NOT NULL,
  min_words INTEGER DEFAULT 200,
  max_words INTEGER DEFAULT 400,
  required_elements JSONB, -- Array de elementos requeridos
  rubric JSONB NOT NULL,   -- Rúbrica de evaluación
  example_text TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de drafts de estudiantes
CREATE TABLE creative_writing_drafts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  mechanic_id UUID REFERENCES creative_writing_prompts(id),
  content TEXT NOT NULL,
  word_count INTEGER NOT NULL,
  is_final BOOLEAN DEFAULT FALSE,
  saved_at TIMESTAMP DEFAULT NOW(),
  INDEX idx_user_mechanic (user_id, mechanic_id)
);

-- Tabla de submissions finales
CREATE TABLE creative_writing_submissions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  mechanic_id UUID REFERENCES creative_writing_prompts(id),
  draft_id UUID REFERENCES creative_writing_drafts(id),
  text TEXT NOT NULL,
  word_count INTEGER NOT NULL,
  evaluation JSONB NOT NULL,       -- Evaluación completa de IA
  score INTEGER NOT NULL,          -- 0-100
  revisions_count INTEGER DEFAULT 0,
  time_spent INTEGER NOT NULL,     -- segundos
  submitted_at TIMESTAMP DEFAULT NOW(),
  INDEX idx_user_submissions (user_id),
  INDEX idx_mechanic_submissions (mechanic_id)
);

-- Tabla de evaluaciones de IA (para analytics)
CREATE TABLE ai_writing_evaluations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  submission_id UUID REFERENCES creative_writing_submissions(id),
  creativity_score INTEGER NOT NULL,
  coherence_score INTEGER NOT NULL,
  comprehension_score INTEGER NOT NULL,
  voice_score INTEGER NOT NULL,
  mechanics_score INTEGER NOT NULL,
  total_score INTEGER NOT NULL,
  strengths TEXT[],
  improvements TEXT[],
  feedback TEXT NOT NULL,
  tokens_used INTEGER NOT NULL,
  cost_usd DECIMAL(10, 6),
  evaluated_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de historial de revisiones
CREATE TABLE creative_writing_revisions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  submission_id UUID REFERENCES creative_writing_submissions(id),
  previous_text TEXT NOT NULL,
  new_text TEXT NOT NULL,
  previous_score INTEGER NOT NULL,
  new_score INTEGER NOT NULL,
  improvement INTEGER GENERATED ALWAYS AS (new_score - previous_score) STORED,
  revised_at TIMESTAMP DEFAULT NOW()
);
```

#### AI Service Implementation

```typescript
// services/creativeWritingAI.ts

class CreativeWritingAIService {
  private openai: OpenAI;
  private cache: RedisCache;

  async evaluateCreativeWriting(
    text: string,
    prompt: WritingPrompt,
    originalContent: string
  ): Promise<AIEvaluation> {
    // Check cache first
    const cacheKey = this.generateCacheKey(text, prompt.id);
    const cached = await this.cache.get(cacheKey);
    if (cached) return cached;

    // Build evaluation prompt for GPT-4
    const aiPrompt = this.buildEvaluationPrompt(text, prompt, originalContent);

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: `You are an expert writing tutor evaluating student creative writing.
                      Provide constructive, encouraging, and specific feedback.
                      Be supportive but honest about areas for improvement.
                      Focus on both content understanding and creative expression.`
          },
          {
            role: 'user',
            content: aiPrompt
          }
        ],
        temperature: 0.3, // Lower for consistency
        max_tokens: 1000,
        response_format: { type: 'json_object' }
      });

      const evaluation = JSON.parse(response.choices[0].message.content);

      // Validate response structure
      this.validateEvaluation(evaluation);

      // Cache for 24 hours
      await this.cache.set(cacheKey, evaluation, 86400);

      // Track usage
      await this.trackUsage(response.usage.total_tokens);

      return evaluation;
    } catch (error) {
      console.error('GPT-4 evaluation error:', error);
      return this.fallbackEvaluation(text, prompt);
    }
  }

  private buildEvaluationPrompt(
    text: string,
    prompt: WritingPrompt,
    originalContent: string
  ): string {
    return `
Evaluate this student's creative writing based on the following criteria:

PROMPT GIVEN TO STUDENT:
"${prompt.instructions.join(' ')}"

REQUIRED ELEMENTS:
${prompt.requirements.requiredElements.map(el => `- ${el}`).join('\n')}

STUDENT'S WRITING (${text.split(/\s+/).length} words):
"""
${text}
"""

ORIGINAL CONTENT FOR REFERENCE:
"""
${originalContent.substring(0, 1000)}...
"""

EVALUATION RUBRIC (100 points total):

1. Creativity & Originality (0-25 points)
   - Original ideas and unique perspective
   - Use of literary devices (metaphors, dialogue, vivid description)
   - Innovative approach to content
   - Authentic personal voice

2. Coherence & Organization (0-25 points)
   - Logical narrative structure (beginning, development, conclusion)
   - Smooth transitions between ideas
   - Well-organized paragraphs
   - Reading flow and rhythm

3. Comprehension Demonstration (0-25 points)
   - Accurate inclusion of important Marie Curie events
   - Correct mention of scientific discoveries
   - Representation of challenges overcome
   - Appropriate historical contextualization
   - Proper use of scientific terminology

4. Voice & Style (0-15 points)
   - Appropriate tone for objective
   - Consistent narrative voice
   - Engaging and captivating style
   - Emotional connection with reader

5. Writing Mechanics (0-10 points)
   - Correct grammar
   - Spelling without errors
   - Appropriate punctuation
   - Varied sentence construction

INSTRUCTIONS FOR EVALUATION:
1. Be encouraging but honest
2. Provide 2-3 specific strengths with examples from the text
3. Provide 2-3 specific areas for improvement with concrete suggestions
4. Quote 2-3 specific fragments from the student's text to illustrate your points
5. Write a narrative feedback paragraph (3-4 sentences) connecting all points
6. End with a motivational message

RESPOND IN THIS EXACT JSON FORMAT:
{
  "scores": {
    "creativity": <number 0-25>,
    "coherence": <number 0-25>,
    "comprehension": <number 0-25>,
    "voice": <number 0-15>,
    "mechanics": <number 0-10>,
    "total": <sum of all scores>
  },
  "strengths": [
    "Specific strength 1 with example from text",
    "Specific strength 2 with example from text",
    "Specific strength 3 with example from text"
  ],
  "improvements": [
    "Area for improvement 1 with concrete suggestion",
    "Area for improvement 2 with concrete suggestion",
    "Area for improvement 3 with concrete suggestion"
  ],
  "specificExamples": [
    {
      "quote": "Exact fragment from student text",
      "comment": "Why this fragment is effective or how to improve it"
    },
    {
      "quote": "Another fragment",
      "comment": "Commentary on this fragment"
    }
  ],
  "feedback": "Narrative paragraph (3-4 sentences) connecting all evaluation points",
  "encouragement": "Personalized motivational message (1-2 sentences)"
}
`;
  }

  private validateEvaluation(evaluation: any): void {
    if (!evaluation.scores || typeof evaluation.scores.total !== 'number') {
      throw new Error('Invalid evaluation structure');
    }

    if (evaluation.scores.total < 0 || evaluation.scores.total > 100) {
      throw new Error('Invalid score range');
    }

    if (!Array.isArray(evaluation.strengths) || evaluation.strengths.length < 2) {
      throw new Error('Invalid strengths array');
    }

    if (!Array.isArray(evaluation.improvements) || evaluation.improvements.length < 2) {
      throw new Error('Invalid improvements array');
    }

    if (!evaluation.feedback || !evaluation.encouragement) {
      throw new Error('Missing feedback or encouragement');
    }
  }

  private fallbackEvaluation(text: string, prompt: WritingPrompt): AIEvaluation {
    // Basic rule-based evaluation when AI is unavailable
    const wordCount = text.split(/\s+/).length;

    let baseScore = 50;

    // Adjust based on word count
    if (wordCount >= prompt.requirements.minWords &&
        wordCount <= prompt.requirements.maxWords) {
      baseScore += 10;
    }

    // Check for required elements (basic keyword matching)
    prompt.requirements.requiredElements.forEach(element => {
      if (text.toLowerCase().includes(element.toLowerCase())) {
        baseScore += 5;
      }
    });

    return {
      scores: {
        creativity: Math.round(baseScore * 0.25),
        coherence: Math.round(baseScore * 0.25),
        comprehension: Math.round(baseScore * 0.25),
        voice: Math.round(baseScore * 0.15),
        mechanics: Math.round(baseScore * 0.10),
        total: Math.min(100, baseScore)
      },
      strengths: [
        'Has completado la actividad de escritura.',
        'Tu texto cumple con la longitud requerida.'
      ],
      improvements: [
        'Intenta añadir más detalles específicos.',
        'Considera revisar la organización de tus ideas.'
      ],
      specificExamples: [],
      feedback: 'Tu escritura ha sido recibida. La evaluación detallada estará disponible cuando el sistema esté completamente en línea.',
      encouragement: '¡Sigue escribiendo y mejorando!'
    };
  }

  private async trackUsage(tokens: number): Promise<void> {
    const cost = this.calculateCost(tokens);
    await db.query(`
      INSERT INTO ai_usage (
        mechanic_type,
        tokens,
        cost,
        timestamp
      ) VALUES (?, ?, ?, NOW())
    `, ['creative-writing', tokens, cost]);
  }

  private calculateCost(tokens: number): number {
    // GPT-4 pricing: ~$0.03 per 1K tokens (input) + $0.06 per 1K tokens (output)
    // Rough estimate
    return (tokens / 1000) * 0.045;
  }
}
```

---

## Mockups y Diseño

### Wireframe Desktop

```
┌─────────────────────────────────────────────────────────────────────────────────┐
│  [← Volver]  Escritura Creativa: Marie Curie      [💾 Guardado 14:23]  [👤 Ana] │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                   │
│  ┌────────────────────────────────┐  ┌──────────────────────────────────────┐  │
│  │  PROMPT & INSTRUCCIONES        │  │  EDITOR DE TEXTO                     │  │
│  │                                │  │                                      │  │
│  │  📝 Escribe un Resumen         │  │  [B][I][U][H] [•][1] [↶][↷]        │  │
│  │     Creativo sobre Marie Curie │  │                                      │  │
│  │                                │  │  ┌────────────────────────────────┐ │  │
│  │  Escribe una narrativa creativa│  │  │  Marie Curie fue mucho más que│ │  │
│  │  (200-400 palabras) que resuma │  │  │  una científica brillante.    │ │  │
│  │  la vida de Marie Curie.       │  │  │  Nació en Polonia en 1867,    │ │  │
│  │                                │  │  │  donde desde niña mostró      │ │  │
│  │  Requisitos:                   │  │  │  una curiosidad insaciable... │ │  │
│  │  ✓ 3 eventos importantes       │  │  │                               │ │  │
│  │  ✓ 2 descubrimientos científicos│ │  │                               │ │  │
│  │  ✓ 1 desafío superado          │  │  │                               │ │  │
│  │                                │  │  │                               │ │  │
│  │  [Ver Rúbrica] [Ver Ejemplo]   │  │  │                               │ │  │
│  │                                │  │  └────────────────────────────────┘ │  │
│  │  🎯 Objetivos de Aprendizaje:  │  │                                      │  │
│  │  • Síntesis de información     │  │  ┌────────────────────────────────┐ │  │
│  │  • Escritura creativa          │  │  │  234 / 200-400 palabras    ✓  │ │  │
│  │  • Expresión personal          │  │  │  1,456 caracteres              │ │  │
│  │                                │  │  └────────────────────────────────┘ │  │
│  └────────────────────────────────┘  └──────────────────────────────────────┘  │
│                                                                                   │
│  [📚 Ver Historial de Versiones (5)]           [Enviar para Evaluación →]       │
│                                                                                   │
└─────────────────────────────────────────────────────────────────────────────────┘
```

### Wireframe Feedback Panel

```
┌─────────────────────────────────────────────────────────────────────────────────┐
│  Retroalimentación de tu Escritura                                         [×]   │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                   │
│  ┌─────────────────────────┐                                                    │
│  │      ┌───────┐           │         PUNTUACIÓN GENERAL                        │
│  │    ╱           ╲         │                                                    │
│  │  │      82      │        │         82/100                                    │
│  │  │   ───────    │        │         Muy Bueno                                 │
│  │    ╲           ╱         │                                                    │
│  │      └───────┘           │                                                    │
│  └─────────────────────────┘                                                    │
│                                                                                   │
│  ┌────────────────────────────────────────────────────────────────────────┐    │
│  │  DESGLOSE POR DIMENSIÓN                                                │    │
│  │                                                                          │    │
│  │  Creatividad & Originalidad      ████████████████████░░  21/25  (84%)  │    │
│  │  Coherencia & Organización       █████████████████████░  22/25  (88%)  │    │
│  │  Comprensión del Contenido       ███████████████░░░░░░  18/25  (72%)  │    │
│  │  Voz & Estilo                    ████████████░░░  12/15  (80%)  │    │
│  │  Mecánica de Escritura           ████████░░  9/10   (90%)  │    │
│  └────────────────────────────────────────────────────────────────────────┘    │
│                                                                                   │
│  ┌────────────────────────────────────────────────────────────────────────┐    │
│  │  ✓ FORTALEZAS DESTACADAS                                               │    │
│  │                                                                          │    │
│  │  ✓ Excelente uso de lenguaje descriptivo para contextualizar la época  │    │
│  │    de Marie Curie. Tu frase "Polonia bajo el yugo ruso" establece      │    │
│  │    vívidamente el contexto histórico.                                   │    │
│  │                                                                          │    │
│  │  ✓ Estructura narrativa clara con inicio, desarrollo y cierre bien     │    │
│  │    definidos. Las transiciones entre párrafos son fluidas.              │    │
│  │                                                                          │    │
│  │  ✓ Gramática y ortografía impecables. Se nota cuidado en la revisión.  │    │
│  └────────────────────────────────────────────────────────────────────────┘    │
│                                                                                   │
│  ┌────────────────────────────────────────────────────────────────────────┐    │
│  │  💡 ÁREAS PARA MEJORAR                                                  │    │
│  │                                                                          │    │
│  │  💡 Podrías profundizar más en los descubrimientos científicos.        │    │
│  │    Mencionas el radio y polonio, pero sería útil explicar brevemente   │    │
│  │    por qué fueron importantes.                                          │    │
│  │                                                                          │    │
│  │  💡 Considera añadir más voz personal o reflexión. ¿Qué te inspira     │    │
│  │    de la historia de Marie Curie? Una reflexión personal haría tu      │    │
│  │    narrativa aún más memorable.                                         │    │
│  └────────────────────────────────────────────────────────────────────────┘    │
│                                                                                   │
│  ┌────────────────────────────────────────────────────────────────────────┐    │
│  │  📝 EJEMPLOS DE TU TEXTO                                                │    │
│  │                                                                          │    │
│  │  "Polonia bajo el yugo ruso, donde soñar con ciencia siendo mujer       │    │
│  │   parecía imposible"                                                     │    │
│  │                                                                          │    │
│  │  → Excelente uso de lenguaje metafórico que captura la adversidad.     │    │
│  │     Esta frase establece efectivamente el contexto de desafío.          │    │
│  │                                                                          │    │
│  │  ──────────────────────────────────────────────────────────────────    │    │
│  │                                                                          │    │
│  │  "Descubrió el radio y polonio, elementos que cambiarían la ciencia"    │    │
│  │                                                                          │    │
│  │  → Información correcta, pero podrías expandir: ¿Cómo cambió la        │    │
│  │     ciencia exactamente? Una o dos palabras más darían más impacto.    │    │
│  └────────────────────────────────────────────────────────────────────────┘    │
│                                                                                   │
│  ┌────────────────────────────────────────────────────────────────────────┐    │
│  │  Tu escritura muestra una comprensión sólida de la vida de Marie Curie │    │
│  │  y has logrado crear una narrativa coherente y bien organizada. La     │    │
│  │  estructura es clara y el uso del lenguaje es apropiado. Para mejorar  │    │
│  │  aún más, enfócate en profundizar los descubrimientos científicos y    │    │
│  │  añadir tu voz personal a la narrativa.                                 │    │
│  │                                                                          │    │
│  │  ¡Excelente trabajo! Has demostrado buenas habilidades de síntesis y   │    │
│  │  escritura creativa. Con algunas revisiones menores, tu resumen será   │    │
│  │  excepcional. ¡Sigue así!                                               │    │
│  └────────────────────────────────────────────────────────────────────────┘    │
│                                                                                   │
│  [Cerrar]                                          [Revisar y Mejorar →]        │
│                                                                                   │
└─────────────────────────────────────────────────────────────────────────────────┘
```

### Wireframe Mobile

```
┌─────────────────────────┐
│ [←] Escritura Creativa  │
├─────────────────────────┤
│                         │
│  📝 Resumen Marie Curie │
│                         │
│  [i] Ver Instrucciones  │
│                         │
│  ┌─────────────────────┐│
│  │[B][I][U] [↶][↷]     ││
│  ├─────────────────────┤│
│  │                     ││
│  │ Marie Curie fue     ││
│  │ mucho más que una   ││
│  │ científica...       ││
│  │                     ││
│  │ Nació en Polonia en ││
│  │ 1867, donde desde   ││
│  │ niña mostró una     ││
│  │ curiosidad          ││
│  │ insaciable por      ││
│  │ aprender...         ││
│  │                     ││
│  │                     ││
│  │                     ││
│  └─────────────────────┘│
│                         │
│  234 / 200-400 pal. ✓  │
│                         │
│  [💾 Historial (5)]     │
│                         │
│  [Enviar Evaluación →] │
│                         │
└─────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Componente `CreativeWritingMechanic.tsx` implementado con TypeScript
- [ ] Integración TipTap editor completa con todas las extensiones
- [ ] Sistema de auto-guardado funcionando cada 30 segundos
- [ ] Contador de palabras en tiempo real con código de colores
- [ ] Historial de versiones con almacenamiento y restauración
- [ ] Panel de retroalimentación con visualizaciones interactivas
- [ ] Sistema de revisión e iteración funcional
- [ ] Diseño responsive 100% funcional (320px-2560px)
- [ ] Accesibilidad: navegación por teclado completa
- [ ] Accesibilidad: ARIA labels en todos los elementos
- [ ] Animaciones suaves con Framer Motion

### Backend
- [ ] API endpoints implementados y documentados (evaluate, save-draft, submit, export)
- [ ] Schema de base de datos creado con migraciones
- [ ] Integración real con OpenAI GPT-4 (producción)
- [ ] Sistema de caché de respuestas AI con Redis
- [ ] Validación de estructura de respuestas AI
- [ ] Fallback para cuando AI no está disponible
- [ ] Sistema de exportación en múltiples formatos (PDF, DOCX, TXT, HTML)
- [ ] Tracking de uso de AI y costos
- [ ] Registro de analytics (tiempo, revisiones, scores)

### Testing
- [ ] Tests unitarios: Componentes React (>80% cobertura)
- [ ] Tests unitarios: Contador de palabras y validaciones
- [ ] Tests unitarios: Sistema de auto-guardado
- [ ] Tests de integración: API endpoints
- [ ] Tests de integración: Integración con GPT-4 (mocks)
- [ ] Tests E2E: Flujo completo de escritura, evaluación y revisión
- [ ] Tests de regresión visual: Screenshots de diferentes estados
- [ ] Tests de performance: <2s tiempo de carga, autosave no lag
- [ ] Tests de accesibilidad: WCAG 2.1 AA compliance
- [ ] Tests de AI: Validación de respuestas con diferentes textos

### Documentación
- [ ] README del componente con ejemplos de uso
- [ ] Documentación de API endpoints (Swagger/OpenAPI)
- [ ] Guía de rúbrica de evaluación para docentes
- [ ] Documentación de prompts de AI
- [ ] Guía de interpretación de feedback para estudiantes
- [ ] Ejemplos de buenos y malos resúmenes
- [ ] Guía pedagógica sobre escritura creativa

### QA
- [ ] Revisión de código (Code Review) aprobada
- [ ] Testing manual en: Chrome, Firefox, Safari, Edge
- [ ] Testing en dispositivos: iOS, Android, Desktop
- [ ] Validación UX con 5+ estudiantes reales
- [ ] Validación pedagógica con 2+ docentes
- [ ] Performance: Lighthouse score >90
- [ ] Sin bugs críticos o blockers en Jira
- [ ] Validación de costos de AI en staging

### Deploy
- [ ] Deploy a staging exitoso
- [ ] Deploy a producción exitoso
- [ ] Configuración de API keys de OpenAI en producción
- [ ] Monitoreo de costos de AI configurado
- [ ] Alertas de errores configuradas (Sentry)
- [ ] Backup de base de datos configurado
- [ ] Documentación de rollback preparada

---

## Dependencias

### Depende de (Bloqueantes)
- **US-001-01**: Autenticación de Usuarios - Requiere sistema de login funcional
- **US-001-02**: Perfil de Usuario - Requiere gestión de ML Coins y XP
- **US-002-01**: Sistema de Gamificación - Requiere sistema de rewards
- **INFRA-001**: OpenAI API Keys - Requiere claves de producción para GPT-4

### Bloquea a (Posteriores)
- **US-003-26**: Creador de Infografías - Comparten estructura de evaluación AI
- **US-003-27**: Redacción de Reportes - Arquitectura similar de escritura
- **US-004-XX**: Portfolio de Estudiantes - Exportará trabajos escritos

### Relacionadas
- **US-002-01**: Sistema de Gamificación - Otorga ML Coins y XP
- **US-002-03**: Sistema de Badges - Desbloquea badges de escritura
- **US-003-26**: Argumentative Writing - Comparte editor y estructura
- **US-003-27**: Reflective Journaling - Comparte componentes de UI

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Costos altos de API de OpenAI | Media | Alto | Implementar caching agresivo (24h TTL), limitar evaluaciones a 1 por hora por estudiante, usar GPT-4-mini para drafts |
| Respuestas inconsistentes de IA | Media | Medio | Temperatura baja (0.3), validación estricta de estructura JSON, fallback a evaluación básica |
| Estudiantes copian texto original | Alta | Medio | Detección de similitud, educación sobre parafraseo, penalización de score de originalidad |
| Latencia alta en evaluación AI | Media | Medio | Loading states claros, processing en background, expectativas de tiempo (15-30s) |
| Pérdida de drafts por problemas técnicos | Baja | Alto | Auto-save cada 30s, backup en localStorage, sincronización con backend |
| Feedback de IA no apropiado pedagógicamente | Media | Alto | Revisión manual de primeros 50 evaluaciones, ajuste de prompts, opción de reporte por docentes |

---

## Estimación Detallada

### Desglose de Tareas (16 SP = 3 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseño de wireframes y UX del editor | 6h | UX Designer |
| Configuración de TipTap editor con extensiones | 8h | Frontend Dev |
| Componente de contador de palabras y validaciones | 4h | Frontend Dev |
| Sistema de auto-guardado y gestión de drafts | 8h | Frontend Dev |
| Panel de retroalimentación con visualizaciones | 10h | Frontend Dev |
| Sistema de historial y comparación de versiones | 6h | Frontend Dev |
| Diseño de prompts de AI y rúbrica | 6h | Content Designer + Pedagogo |
| Integración con OpenAI GPT-4 | 10h | Backend Dev |
| Sistema de caché con Redis | 4h | Backend Dev |
| API endpoints (evaluate, drafts, submit, export) | 10h | Backend Dev |
| Schema de base de datos + migraciones | 4h | Backend Dev |
| Sistema de exportación (PDF, DOCX) | 8h | Backend Dev |
| Responsive design + mobile optimization | 8h | Frontend Dev |
| Accesibilidad (ARIA, keyboard navigation) | 6h | Frontend Dev |
| Testing unitario + integración | 14h | QA + Devs |
| Testing con GPT-4 real (diferentes textos) | 8h | QA |
| Testing E2E + manual | 10h | QA |
| Documentación técnica y pedagógica | 6h | Tech Lead + Pedagogo |
| Validación con estudiantes y docentes | 8h | UX Researcher |
| **TOTAL** | **144h** | **~3 días (equipo de 8)** |

### Suposiciones
- Equipo de 8 personas (3 frontend, 2 backend, 1 QA, 1 UX, 1 content)
- OpenAI API keys disponibles para staging y producción
- TipTap ya evaluado y aprobado como editor
- Sistema de ML Coins ya está implementado
- Contenido de Marie Curie ya está cargado en DB

---

## Referencias

- [TipTap Documentation](https://tiptap.dev/)
- [OpenAI GPT-4 API](https://platform.openai.com/docs/guides/gpt)
- [Writing Rubrics Research](https://www.readingrockets.org/topics/writing/articles/developing-scoring-rubrics-writing-assignments)
- [Creative Writing Pedagogy](https://www.ncte.org/resources/journals/english-journal/creative-writing/)
- [Content Strategy Document](../documentacion/mecanicas-detalle.md)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Revisado por**: Tech Lead, Pedagogo Senior, UX Designer
**Aprobado por**: Stakeholders Educativos

---

## Tags

#educational #module5 #reading-production #creative-writing #mc-25 #ai-evaluation #gpt4 #tiptap #writing-feedback #marie-curie #draft-system #iteration #rubric-based #high-priority #pending
