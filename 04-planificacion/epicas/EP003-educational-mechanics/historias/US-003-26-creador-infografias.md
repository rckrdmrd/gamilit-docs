# US-003-26: Creador de Infografías (Argumentative Writing)

## Información Básica

- **ID**: US-003-26
- **Título**: Creador de Infografías con Redacción Argumentativa sobre Marie Curie
- **Epic**: EPIC-003 - Educational Mechanics
- **Módulo**: Módulo 5 - Producción Lectora (Reading Production)
- **Mecánica**: MC-26 Argumentative Writing
- **Sprint**: Sprint 7
- **Estimación**: 18 Story Points
- **Complejidad**: Alta
- **Prioridad**: Alta
- **Estado**: 📝 Pendiente (Backend AI Integration Required)

---

## Historia de Usuario

**Como** estudiante que ha analizado la vida de Marie Curie
**Quiero** crear un argumento científico estructurado utilizando el framework CER (Claim-Evidence-Reasoning) y recibir evaluación detallada
**Para** desarrollar habilidades de pensamiento crítico, argumentación científica y comunicación persuasiva basada en evidencias

---

## Valor de Negocio

### Impacto Pedagógico
- **Argumentación Científica**: Desarrollo de habilidades de construcción de argumentos basados en evidencia
- **Pensamiento Crítico**: Evaluación de información y construcción de razonamientos lógicos
- **Framework CER**: Aplicación del método Claim-Evidence-Reasoning usado en educación científica
- **Comunicación Persuasiva**: Capacidad de defender posiciones con evidencia y lógica
- **Feedback Estructurado**: Evaluación diferenciada de cada componente del argumento (claim, evidence, reasoning)

### Métricas de Éxito
- **Tasa de Completación**: >65% de estudiantes completan un argumento completo con CER
- **Calidad de Argumentos**: Score promedio >68/100 en primera versión
- **Uso de Evidencias**: >80% incluyen al menos 2 evidencias específicas del texto
- **Razonamiento Lógico**: >70% demuestran conexión lógica entre evidencia y claim
- **Revisión**: >45% revisan después del feedback para mejorar argumentación
- **Tiempo Promedio**: 20-30 minutos para completar primer draft

---

## Criterios de Aceptación

### CA-01: Framework CER Estructurado
**Dado** que un estudiante inicia la mecánica de escritura argumentativa
**Cuando** accede al editor
**Entonces** debe ver un formulario estructurado con 3 secciones claramente diferenciadas:

**1. CLAIM (Afirmación/Tesis)**
- Campo de texto de 1-2 oraciones (100-200 caracteres)
- Prompt: "¿Cuál es tu afirmación principal sobre Marie Curie?"
- Placeholder: "Ej: Marie Curie fue la científica más influyente del siglo XX debido a..."
- Tooltip explicativo: "Un claim es una declaración que puedes probar con evidencia"
- Contador de caracteres en tiempo real
- Validación: Debe ser una afirmación clara, no una pregunta

**2. EVIDENCE (Evidencia)**
- Múltiples campos para añadir evidencias (mínimo 2, máximo 5)
- Cada evidencia incluye:
  - Campo de texto (200-400 caracteres)
  - Botón "+Añadir Evidencia" para agregar más
  - Botón "×" para eliminar evidencia
  - Tipo de evidencia (dropdown):
    - Cita textual
    - Dato estadístico
    - Evento histórico
    - Logro específico
    - Contexto biográfico
- Prompt: "¿Qué evidencias del texto apoyan tu afirmación?"
- Placeholder: "Ej: El texto menciona que Marie Curie fue la primera mujer en ganar un Nobel..."
- Contador de evidencias: "2/5 evidencias añadidas"

**3. REASONING (Razonamiento)**
- Campo de texto largo (300-600 palabras)
- Editor rico con formato básico (negrita, cursiva, listas)
- Prompt: "Explica cómo tus evidencias apoyan tu afirmación"
- Placeholder: "Conecta cada evidencia con tu claim explicando el 'por qué' y 'cómo'..."
- Guía visible:
  - "Para cada evidencia, explica:"
  - "¿Por qué esta evidencia es relevante?"
  - "¿Cómo apoya tu afirmación?"
  - "¿Qué conexión lógica existe?"
- Contador de palabras: "234 / 300-600 palabras"

### CA-02: Prompt Argumentativo Contextualizado
**Dado** que el estudiante está en el editor CER
**Cuando** visualiza la pantalla inicial
**Entonces** debe ver instrucciones específicas:

```
📊 CREA TU ARGUMENTO CIENTÍFICO SOBRE MARIE CURIE

Tu tarea: Construir un argumento convincente sobre el impacto o legado de
Marie Curie utilizando el framework CER.

Temas sugeridos (elige uno o propón el tuyo):
1. ¿Por qué Marie Curie es considerada pionera en la ciencia?
2. ¿Cómo superó Marie Curie las barreras de género de su época?
3. ¿Cuál fue el mayor aporte de Marie Curie a la ciencia moderna?
4. ¿Por qué el trabajo de Marie Curie sigue siendo relevante hoy?

Rúbrica de Evaluación:
• Claim Claro: 25 puntos
• Evidencias Relevantes: 30 puntos
• Razonamiento Lógico: 30 puntos
• Coherencia General: 10 puntos
• Mecánica de Escritura: 5 puntos

[Ver Ejemplo de CER] [Ver Tutorial de Argumentación]
```

### CA-03: Validación en Tiempo Real
**Dado** que el estudiante está completando el formulario CER
**Cuando** ingresa información en cada campo
**Entonces** el sistema debe validar y proporcionar feedback inmediato:

**Validación de CLAIM**:
- ✓ Verde: Claim claro y específico (>50 caracteres, sin preguntas)
- ⚠️ Amarillo: Demasiado vago o corto (<50 caracteres)
- ✗ Rojo: Es una pregunta o no es una afirmación
- Sugerencias automáticas:
  - "Intenta ser más específico"
  - "Convierte tu pregunta en una afirmación"
  - "Tu claim es claro y específico ✓"

**Validación de EVIDENCE**:
- ✓ Verde: Tiene al menos 2 evidencias específicas (>100 caracteres cada una)
- ⚠️ Amarillo: Solo 1 evidencia o evidencias muy vagas
- ✗ Rojo: Sin evidencias añadidas
- Verificación de especificidad:
  - Detectar si incluye detalles concretos (fechas, nombres, números)
  - Alertar si evidencias son demasiado generales
  - Sugerir categorizar el tipo de evidencia

**Validación de REASONING**:
- ✓ Verde: 300-600 palabras, conecta evidencias con claim
- ⚠️ Amarillo: Menos de 300 palabras o no menciona evidencias
- ✗ Rojo: Menos de 150 palabras
- Análisis de conexión:
  - Detectar si menciona las evidencias listadas
  - Verificar uso de conectores lógicos ("porque", "por lo tanto", "esto demuestra que")
  - Sugerir expandir razonamiento si es muy breve

### CA-04: Visualización de Argumento Completo
**Dado** que el estudiante ha llenado las 3 secciones del CER
**Cuando** hace clic en "Vista Previa del Argumento"
**Entonces** debe ver su argumento formateado como ensayo coherente:

```
┌────────────────────────────────────────────────────────┐
│           VISTA PREVIA DE TU ARGUMENTO                │
├────────────────────────────────────────────────────────┤
│                                                        │
│  [Tu Claim aparece aquí como primer párrafo]          │
│                                                        │
│  Evidencia 1: [Tu primera evidencia]                  │
│  Evidencia 2: [Tu segunda evidencia]                  │
│  [Evidencias adicionales...]                          │
│                                                        │
│  [Tu razonamiento completo aquí, mostrando cómo       │
│   conectas las evidencias con el claim]               │
│                                                        │
│  Conclusión: [Reafirmación del claim basado en el     │
│               razonamiento presentado]                 │
│                                                        │
└────────────────────────────────────────────────────────┘

[Volver a Editar]  [Enviar para Evaluación]
```

### CA-05: Evaluación con IA (GPT-4) - Rúbrica CER
**Dado** que el estudiante completa su argumento y hace clic en "Enviar para Evaluación"
**Cuando** el sistema procesa el argumento con GPT-4
**Entonces** debe recibir evaluación estructurada basada en la siguiente rúbrica:

**Rúbrica de Evaluación CER (100 puntos total)**:

1. **Claridad del Claim** (25 puntos)
   - Claim específico y demostrable (10 pts)
   - Relevante al tema de Marie Curie (8 pts)
   - Adecuadamente delimitado (no demasiado amplio) (7 pts)

2. **Calidad de las Evidencias** (30 puntos)
   - Evidencias específicas y concretas (12 pts)
   - Evidencias relevantes al claim (10 pts)
   - Cantidad apropiada de evidencias (2-5) (4 pts)
   - Diversidad de tipos de evidencia (4 pts)

3. **Solidez del Razonamiento** (30 puntos)
   - Conexión lógica entre evidencias y claim (15 pts)
   - Explicación del "por qué" y "cómo" (10 pts)
   - Profundidad de análisis (5 pts)

4. **Coherencia General** (10 puntos)
   - Fluidez entre secciones (5 pts)
   - Organización lógica (3 pts)
   - Consistencia argumentativa (2 pts)

5. **Mecánica de Escritura** (5 puntos)
   - Gramática y ortografía (3 pts)
   - Claridad de expresión (2 pts)

**Respuesta de la IA debe incluir**:
```json
{
  "scores": {
    "claimClarity": 0-25,
    "evidenceQuality": 0-30,
    "reasoningSolidity": 0-30,
    "coherence": 0-10,
    "mechanics": 0-5,
    "total": 0-100
  },
  "claimAnalysis": {
    "isSpecific": boolean,
    "isTestable": boolean,
    "isRelevant": boolean,
    "feedback": "Análisis específico del claim",
    "suggestedImprovement": "Cómo mejorar el claim si es necesario"
  },
  "evidenceAnalysis": {
    "count": number,
    "areSpecific": boolean,
    "areRelevant": boolean,
    "diversityScore": 0-10,
    "perEvidenceFeedback": [
      {
        "evidenceNumber": number,
        "feedback": "Análisis de esta evidencia específica",
        "strengths": "Qué funciona bien",
        "improvements": "Cómo mejorarla"
      }
    ]
  },
  "reasoningAnalysis": {
    "connectsToEvidence": boolean,
    "explainsHow": boolean,
    "explainsWhy": boolean,
    "logicalDepth": "superficial|adequate|deep",
    "feedback": "Análisis del razonamiento",
    "missingConnections": ["Qué conexiones faltan"]
  },
  "overallFeedback": "Párrafo de retroalimentación general integrando todos los aspectos",
  "strengths": ["Fortaleza 1", "Fortaleza 2", "Fortaleza 3"],
  "improvements": [
    {
      "aspect": "claim|evidence|reasoning",
      "issue": "Descripción del problema",
      "suggestion": "Sugerencia concreta de mejora",
      "priority": "high|medium|low"
    }
  ],
  "encouragement": "Mensaje motivacional personalizado"
}
```

### CA-06: Panel de Retroalimentación Especializado CER
**Dado** que el estudiante recibe feedback de la IA
**Cuando** visualiza los resultados
**Entonces** debe ver un panel interactivo con análisis diferenciado:

**Sección 1: Score General y Desglose**
- Círculo radial con score total (0-100)
- 5 barras horizontales para cada dimensión
- Código de colores por nivel de logro

**Sección 2: Análisis del CLAIM**
```
┌────────────────────────────────────────────────┐
│  🎯 ANÁLISIS DE TU AFIRMACIÓN (CLAIM)         │
├────────────────────────────────────────────────┤
│  Tu Claim: "Marie Curie fue la científica     │
│            más influyente del siglo XX..."     │
│                                                │
│  ✓ Específico: Sí                             │
│  ✓ Demostrable: Sí                            │
│  ✓ Relevante: Sí                              │
│                                                │
│  Score: 23/25 (Excelente)                     │
│                                                │
│  Feedback: Tu claim es claro y específico.    │
│  Establece una posición argumentativa sólida  │
│  que puede ser respaldada con evidencia.      │
│                                                │
│  💡 Sugerencia menor: Podrías delimitar el    │
│  alcance añadiendo "en el campo de la física" │
│  para hacer el claim aún más preciso.         │
└────────────────────────────────────────────────┘
```

**Sección 3: Análisis de EVIDENCIAS**
```
┌────────────────────────────────────────────────┐
│  📚 ANÁLISIS DE TUS EVIDENCIAS                │
├────────────────────────────────────────────────┤
│  Cantidad: 3 evidencias (Óptimo)              │
│  Diversidad: Alta ✓                           │
│                                                │
│  Score: 26/30 (Muy Bueno)                     │
│                                                │
│  ──────────────────────────────────────────   │
│  EVIDENCIA 1: [Primera evidencia del estudiante]
│                                                │
│  ✓ Fortaleza: Específica, incluye fecha       │
│    y contexto preciso                         │
│  💡 Mejora: Podrías citar la fuente exacta    │
│    del texto para mayor credibilidad          │
│                                                │
│  ──────────────────────────────────────────   │
│  EVIDENCIA 2: [Segunda evidencia]             │
│                                                │
│  ✓ Fortaleza: Dato cuantificable que añade   │
│    peso al argumento                          │
│  ✓ Fortaleza: Relevante directamente al claim│
│                                                │
│  ──────────────────────────────────────────   │
│  EVIDENCIA 3: [Tercera evidencia]             │
│                                                │
│  ⚠️  Nota: Esta evidencia es válida pero      │
│     algo general. Ser más específico la       │
│     fortalecería.                             │
│  💡 Sugerencia: En lugar de "ganó premios",   │
│    especifica "ganó el Nobel de Química en    │
│    1911"                                      │
└────────────────────────────────────────────────┘
```

**Sección 4: Análisis del RAZONAMIENTO**
```
┌────────────────────────────────────────────────┐
│  🧠 ANÁLISIS DE TU RAZONAMIENTO               │
├────────────────────────────────────────────────┤
│  Longitud: 387 palabras (Ideal)               │
│  Conexión con evidencias: ✓ Todas mencionadas│
│  Explicación lógica: ✓ Presente               │
│                                                │
│  Score: 25/30 (Bueno)                         │
│                                                │
│  ✓ Fortalezas:                                │
│  • Explicas claramente cómo cada evidencia    │
│    apoya tu claim                             │
│  • Usas conectores lógicos efectivamente      │
│    ("por lo tanto", "esto demuestra que")     │
│  • Mantienes enfoque en la argumentación      │
│                                                │
│  💡 Áreas de Mejora:                          │
│  • Profundiza más en el "por qué" la segunda  │
│    evidencia es significativa. Actualmente    │
│    solo la describes, pero podrías analizar   │
│    su impacto histórico.                      │
│                                                │
│  • Tu razonamiento conecta bien evidencias    │
│    1 y 2, pero la evidencia 3 queda un poco   │
│    desconectada al final. Intenta integrarla  │
│    mejor en tu argumento general.             │
│                                                │
│  • Considera añadir una contraargumentación:  │
│    ¿Qué dirían los críticos y cómo refutarías │
│    sus objeciones? Esto fortalecería tu       │
│    argumento.                                 │
└────────────────────────────────────────────────┘
```

**Sección 5: Feedback Global e Iteración**
- Mensaje integrador de todos los componentes
- Priorización de mejoras (high/medium/low priority)
- Invitación explícita a revisar y reenviar

### CA-07: Sistema de Revisión Guiada
**Dado** que el estudiante recibe feedback
**Cuando** decide revisar su argumento
**Entonces** el sistema debe:
- Mantener feedback visible en panel lateral
- Resaltar visualmente las secciones que necesitan mejora:
  - Borde amarillo: Mejora sugerida (media prioridad)
  - Borde rojo: Mejora importante (alta prioridad)
  - Borde verde: Sección bien lograda
- Mostrar checklist de mejoras sugeridas:
  ```
  □ Delimitar mejor el claim (Alta prioridad)
  □ Hacer evidencia 3 más específica (Media)
  □ Profundizar conexión de evidencia 2 (Media)
  □ Añadir contraargumento (Baja - opcional)
  ```
- Marcar checklist automáticamente cuando detecta mejoras
- Permitir reenviar para nueva evaluación
- Comparar scores entre versiones

### CA-08: Templates y Ejemplos Guiados
**Dado** que el estudiante necesita ayuda para empezar
**Cuando** hace clic en "Ver Ejemplos de CER"
**Entonces** debe ver:

**Ejemplo Completo Comentado**:
```
CLAIM (Ejemplo):
"Marie Curie revolucionó la ciencia del siglo XX al ser
pionera en la investigación de la radioactividad."

📝 Nota: Este claim es específico (habla de radioactividad,
no solo "ciencia en general") y demostrable con evidencia.

────────────────────────────────────────────────────────

EVIDENCIAS (Ejemplo):

1. [Cita textual] El texto menciona: "Marie Curie acuñó
   el término 'radioactividad' en 1898 durante sus
   investigaciones sobre uranio y torio."

2. [Logro específico] Fue la primera mujer en ganar un
   Premio Nobel (1903, Física) y la primera persona en
   ganar dos Premios Nobel en diferentes ciencias (1911,
   Química).

3. [Impacto histórico] Sus técnicas de aislamiento de
   elementos radioactivos sentaron las bases de la física
   nuclear moderna y la radioterapia en medicina.

📝 Nota: Las evidencias son específicas (incluyen fechas,
nombres, datos), relevantes al claim, y de diferentes tipos.

────────────────────────────────────────────────────────

RAZONAMIENTO (Ejemplo):

Las evidencias presentadas demuestran que Marie Curie
fue una revolucionaria científica. Primero, el hecho de
que ella misma acuñara el término "radioactividad" (evidencia 1)
muestra que no solo estudió el fenómeno, sino que lo definió
conceptualmente. Esto la posiciona como fundadora del campo,
no solo como participante.

Segundo, ganar dos Premios Nobel en diferentes disciplinas
(evidencia 2) es un logro sin precedentes que solo ella ha
alcanzado. Esto demuestra que su impacto trascendió una
sola área científica...

[continúa explicando cómo cada evidencia apoya el claim]

📝 Nota: El razonamiento conecta explícitamente cada
evidencia con el claim, explicando el "por qué" y "cómo".
```

**Frases Conectoras Sugeridas**:
```
Para conectar evidencias con claim:
• "Esto demuestra que..."
• "Esta evidencia apoya la idea de que..."
• "Como se puede ver en..."
• "El hecho de que... indica que..."

Para explicar razonamiento:
• "Esto es significativo porque..."
• "La razón por la cual esto importa es..."
• "Esto implica que..."
• "En consecuencia..."
```

### CA-09: Puntuación y Recompensas
**Dado** que el estudiante completa la mecánica
**Cuando** recibe su score final de la IA
**Entonces** el sistema debe calcular recompensas:

**Fórmula de Puntuación**:
```javascript
// Score base de la IA
const baseScore = aiEvaluation.scores.total; // 0-100

// Bonus por argumentación sólida
const strongClaimBonus = (aiEvaluation.scores.claimClarity >= 23) ? 5 : 0;
const strongEvidenceBonus = (aiEvaluation.evidenceAnalysis.count >= 3 &&
                              aiEvaluation.scores.evidenceQuality >= 27) ? 5 : 0;
const strongReasoningBonus = (aiEvaluation.scores.reasoningSolidity >= 27) ? 5 : 0;

// Bonus por revisión que mejora score
const revisionBonus = (revisionsCount >= 1 && improvedScore >= 10) ? 10 : 0;

// Score final
const finalScore = Math.min(100, baseScore + strongClaimBonus +
                            strongEvidenceBonus + strongReasoningBonus +
                            revisionBonus);
```

**Recompensas**:
- **ML Coins**: `finalScore * 3.5` (ej: 75 puntos = 262 ML Coins)
- **XP**: `finalScore * 3` (ej: 75 puntos = 225 XP)
- **Badges**:
  - "Argumentador Novato" (primer argumento completado)
  - "Evidencia Sólida" (3+ evidencias específicas)
  - "Razonador Lógico" (score de reasoning >27/30)
  - "Argumentador Maestro" (score total >90/100)
  - "Pensador Crítico" (analiza contraargumentos)
  - "Defensor de Curie" (completa argumento sobre Marie Curie)

### CA-10: Exportación como Ensayo Argumentativo
**Dado** que el estudiante completa su argumento
**Cuando** quiere exportar su trabajo
**Entonces** debe poder descargar en formatos:

**PDF Formateado**:
```
────────────────────────────────────────────────
ENSAYO ARGUMENTATIVO
Tema: Marie Curie y su Legado Científico
Autor: [Nombre del Estudiante]
Fecha: [Fecha de Completación]
Score: [X/100]
────────────────────────────────────────────────

TESIS:
[Claim del estudiante]

EVIDENCIAS:
1. [Primera evidencia]
2. [Segunda evidencia]
3. [Tercera evidencia]

DESARROLLO ARGUMENTATIVO:
[Razonamiento completo del estudiante]

CONCLUSIÓN:
[Reafirmación del claim]

────────────────────────────────────────────────
EVALUACIÓN RECIBIDA:
Score Total: [X/100]
Fortalezas:
• [Fortaleza 1]
• [Fortaleza 2]

Áreas de Mejora:
• [Mejora 1]
• [Mejora 2]
────────────────────────────────────────────────
```

**DOCX** (Microsoft Word): Formato editable con estilos
**TXT**: Texto plano sin formato
**HTML**: Con estilos CSS para web

### CA-11: Banco de Claims y Contraargumentos
**Dado** que el estudiante busca inspiración
**Cuando** hace clic en "Explorar Temas y Claims Sugeridos"
**Entonces** debe ver:

**Claims Sugeridos por Categoría**:

```
🎓 PIONERISMO CIENTÍFICO:
• Marie Curie revolucionó la física al descubrir la radioactividad
• El trabajo de Curie sentó las bases de la física nuclear moderna
• Marie Curie demostró que las mujeres podían liderar en ciencia

⚡ SUPERACIÓN DE OBSTÁCULOS:
• Marie Curie superó barreras de género sin precedentes en su época
• La perseverancia de Curie ante la adversidad es su mayor legado
• Marie Curie transformó la discriminación en motivación

💡 IMPACTO Y LEGADO:
• El legado de Marie Curie trasciende la ciencia pura
• Marie Curie sigue siendo relevante 90 años después de su muerte
• El impacto médico de Curie ha salvado millones de vidas

🌍 CONTEXTO HISTÓRICO:
• Marie Curie cambió la visión de la mujer en la academia
• El trabajo de Curie durante la Primera Guerra Mundial fue revolucionario
• Marie Curie es el mejor ejemplo de científica del siglo XX
```

**Contraargumentos Comunes** (para estudiantes avanzados):
```
Si eliges: "Marie Curie fue la científica más influyente del siglo XX"

Posibles contraargumentos a considerar:
• ¿Y Albert Einstein? ¿No fue más influyente?
• ¿Su influencia fue global o principalmente europea?
• ¿Su impacto fue inmediato o solo reconocido póstumamente?

Cómo refutarlos:
• Compara cantidad de Nobels, campos impactados, etc.
• Presenta evidencia de impacto global (ej: uso médico mundial)
• Documenta reconocimiento en vida (profesora Sorbona, etc.)
```

### CA-12: Modo Colaborativo (Opcional - Future Feature)
**Dado** que el docente habilita modo colaborativo
**Cuando** los estudiantes trabajan en parejas
**Entonces** pueden:
- Co-construir el argumento en tiempo real
- Uno escribe el claim, otro las evidencias
- Ambos colaboran en el razonamiento
- Sistema registra contribución individual
- Evaluación indica qué partes escribió cada estudiante
- Chat integrado para discusión durante construcción

---

## Notas Técnicas

### Frontend

#### Componente Principal: `ArgumentativeWritingMechanic.tsx`

```typescript
import { useEditor, EditorContent } from '@tiptap/react';
import StarterKit from '@tiptap/starter-kit';

interface ArgumentativeWritingProps {
  contentId: string;
  mechanicId: string;
  userId: string;
  prompt: ArgumentativePrompt;
  onComplete: (result: ArgumentResult) => void;
}

interface ArgumentativePrompt {
  id: string;
  title: string;
  instructions: string;
  suggestedClaims: string[];
  rubric: CERRubric;
}

interface CERArgument {
  claim: string;
  evidences: Evidence[];
  reasoning: string;
}

interface Evidence {
  id: string;
  text: string;
  type: 'quote' | 'statistic' | 'event' | 'achievement' | 'context';
}

interface ArgumentResult {
  argument: CERArgument;
  evaluation: AIEvaluation;
  score: number;
  timeSpent: number;
  revisionsCount: number;
}

interface AIEvaluation {
  scores: {
    claimClarity: number;      // 0-25
    evidenceQuality: number;   // 0-30
    reasoningSolidity: number; // 0-30
    coherence: number;         // 0-10
    mechanics: number;         // 0-5
    total: number;             // 0-100
  };
  claimAnalysis: {
    isSpecific: boolean;
    isTestable: boolean;
    isRelevant: boolean;
    feedback: string;
    suggestedImprovement?: string;
  };
  evidenceAnalysis: {
    count: number;
    areSpecific: boolean;
    areRelevant: boolean;
    diversityScore: number;
    perEvidenceFeedback: Array<{
      evidenceNumber: number;
      feedback: string;
      strengths: string;
      improvements: string;
    }>;
  };
  reasoningAnalysis: {
    connectsToEvidence: boolean;
    explainsHow: boolean;
    explainsWhy: boolean;
    logicalDepth: 'superficial' | 'adequate' | 'deep';
    feedback: string;
    missingConnections: string[];
  };
  overallFeedback: string;
  strengths: string[];
  improvements: Array<{
    aspect: 'claim' | 'evidence' | 'reasoning';
    issue: string;
    suggestion: string;
    priority: 'high' | 'medium' | 'low';
  }>;
  encouragement: string;
}

const ArgumentativeWritingMechanic: React.FC<ArgumentativeWritingProps> = ({
  contentId,
  mechanicId,
  userId,
  prompt,
  onComplete
}) => {
  const [argument, setArgument] = useState<CERArgument>({
    claim: '',
    evidences: [],
    reasoning: ''
  });

  const [validation, setValidation] = useState<ValidationState>({
    claim: null,
    evidences: null,
    reasoning: null
  });

  const [evaluation, setEvaluation] = useState<AIEvaluation | null>(null);
  const [isEvaluating, setIsEvaluating] = useState(false);
  const [showPreview, setShowPreview] = useState(false);
  const [showFeedback, setShowFeedback] = useState(false);

  // TipTap editor for reasoning section
  const reasoningEditor = useEditor({
    extensions: [StarterKit],
    content: argument.reasoning,
    onUpdate: ({ editor }) => {
      const text = editor.getText();
      setArgument(prev => ({ ...prev, reasoning: text }));
      validateReasoning(text);
    }
  });

  const validateClaim = (claim: string) => {
    const length = claim.length;
    const isQuestion = claim.trim().endsWith('?');

    if (isQuestion) {
      setValidation(prev => ({
        ...prev,
        claim: {
          status: 'error',
          message: 'Tu claim debe ser una afirmación, no una pregunta'
        }
      }));
    } else if (length < 50) {
      setValidation(prev => ({
        ...prev,
        claim: {
          status: 'warning',
          message: 'Intenta ser más específico (al menos 50 caracteres)'
        }
      }));
    } else {
      setValidation(prev => ({
        ...prev,
        claim: {
          status: 'success',
          message: 'Tu claim es claro y específico ✓'
        }
      }));
    }
  };

  const validateEvidences = (evidences: Evidence[]) => {
    if (evidences.length === 0) {
      setValidation(prev => ({
        ...prev,
        evidences: {
          status: 'error',
          message: 'Añade al menos 2 evidencias'
        }
      }));
    } else if (evidences.length === 1) {
      setValidation(prev => ({
        ...prev,
        evidences: {
          status: 'warning',
          message: 'Añade al menos una evidencia más'
        }
      }));
    } else {
      const allSpecific = evidences.every(e => e.text.length > 100);
      setValidation(prev => ({
        ...prev,
        evidences: {
          status: allSpecific ? 'success' : 'warning',
          message: allSpecific
            ? `${evidences.length} evidencias específicas ✓`
            : 'Algunas evidencias podrían ser más específicas'
        }
      }));
    }
  };

  const validateReasoning = (reasoning: string) => {
    const wordCount = reasoning.split(/\s+/).filter(w => w.length > 0).length;
    const mentionsEvidences = argument.evidences.every(e =>
      reasoning.toLowerCase().includes(e.text.substring(0, 20).toLowerCase())
    );

    if (wordCount < 150) {
      setValidation(prev => ({
        ...prev,
        reasoning: {
          status: 'error',
          message: `Muy corto (${wordCount} palabras). Mínimo: 300 palabras`
        }
      }));
    } else if (wordCount < 300) {
      setValidation(prev => ({
        ...prev,
        reasoning: {
          status: 'warning',
          message: `Casi suficiente (${wordCount}/300 palabras)`
        }
      }));
    } else if (!mentionsEvidences) {
      setValidation(prev => ({
        ...prev,
        reasoning: {
          status: 'warning',
          message: 'Asegúrate de mencionar todas tus evidencias'
        }
      }));
    } else {
      setValidation(prev => ({
        ...prev,
        reasoning: {
          status: 'success',
          message: `${wordCount} palabras. Conecta bien con evidencias ✓`
        }
      }));
    }
  };

  const addEvidence = () => {
    if (argument.evidences.length < 5) {
      setArgument(prev => ({
        ...prev,
        evidences: [
          ...prev.evidences,
          { id: generateId(), text: '', type: 'quote' }
        ]
      }));
    }
  };

  const removeEvidence = (id: string) => {
    setArgument(prev => ({
      ...prev,
      evidences: prev.evidences.filter(e => e.id !== id)
    }));
  };

  const updateEvidence = (id: string, updates: Partial<Evidence>) => {
    setArgument(prev => ({
      ...prev,
      evidences: prev.evidences.map(e =>
        e.id === id ? { ...e, ...updates } : e
      )
    }));
    validateEvidences(argument.evidences);
  };

  const handleSubmit = async () => {
    setIsEvaluating(true);

    try {
      const result = await evaluateArgumentativeWriting({
        mechanicId,
        userId,
        argument,
        prompt
      });

      setEvaluation(result.evaluation);
      setShowFeedback(true);

      onComplete(result);
    } catch (error) {
      console.error('Evaluation error:', error);
      toast.error('Error al evaluar tu argumento. Intenta de nuevo.');
    } finally {
      setIsEvaluating(false);
    }
  };

  const canSubmit = () => {
    return (
      validation.claim?.status === 'success' &&
      argument.evidences.length >= 2 &&
      argument.reasoning.split(/\s+/).length >= 300
    );
  };

  return (
    <div className="argumentative-writing-mechanic">
      {/* Prompt Section */}
      <PromptPanel prompt={prompt} />

      {/* CER Form */}
      <div className="cer-form">
        {/* CLAIM Section */}
        <section className="claim-section">
          <h3>🎯 CLAIM (Afirmación)</h3>
          <p className="helper-text">
            ¿Cuál es tu afirmación principal sobre Marie Curie?
          </p>

          <textarea
            value={argument.claim}
            onChange={(e) => {
              const claim = e.target.value;
              setArgument(prev => ({ ...prev, claim }));
              validateClaim(claim);
            }}
            placeholder="Ej: Marie Curie fue la científica más influyente del siglo XX debido a..."
            maxLength={200}
            className={`claim-input ${validation.claim?.status || ''}`}
          />

          <div className="input-footer">
            <CharacterCount current={argument.claim.length} max={200} />
            {validation.claim && (
              <ValidationMessage
                status={validation.claim.status}
                message={validation.claim.message}
              />
            )}
          </div>

          <Tooltip content="Un claim es una declaración que puedes probar con evidencia" />
        </section>

        {/* EVIDENCE Section */}
        <section className="evidence-section">
          <h3>📚 EVIDENCE (Evidencias)</h3>
          <p className="helper-text">
            ¿Qué evidencias del texto apoyan tu afirmación? (Mínimo 2)
          </p>

          {argument.evidences.map((evidence, index) => (
            <div key={evidence.id} className="evidence-item">
              <div className="evidence-header">
                <span className="evidence-number">Evidencia {index + 1}</span>
                <select
                  value={evidence.type}
                  onChange={(e) =>
                    updateEvidence(evidence.id, { type: e.target.value as Evidence['type'] })
                  }
                  className="evidence-type"
                >
                  <option value="quote">Cita textual</option>
                  <option value="statistic">Dato estadístico</option>
                  <option value="event">Evento histórico</option>
                  <option value="achievement">Logro específico</option>
                  <option value="context">Contexto biográfico</option>
                </select>
                <button
                  onClick={() => removeEvidence(evidence.id)}
                  className="remove-evidence"
                  disabled={argument.evidences.length <= 1}
                >
                  ×
                </button>
              </div>

              <textarea
                value={evidence.text}
                onChange={(e) =>
                  updateEvidence(evidence.id, { text: e.target.value })
                }
                placeholder="Ej: El texto menciona que Marie Curie fue la primera mujer en ganar un Nobel..."
                maxLength={400}
                className="evidence-text"
              />

              <CharacterCount current={evidence.text.length} max={400} />
            </div>
          ))}

          <button
            onClick={addEvidence}
            disabled={argument.evidences.length >= 5}
            className="add-evidence-btn"
          >
            + Añadir Evidencia
          </button>

          <div className="evidence-counter">
            {argument.evidences.length}/5 evidencias añadidas
          </div>

          {validation.evidences && (
            <ValidationMessage
              status={validation.evidences.status}
              message={validation.evidences.message}
            />
          )}
        </section>

        {/* REASONING Section */}
        <section className="reasoning-section">
          <h3>🧠 REASONING (Razonamiento)</h3>
          <p className="helper-text">
            Explica cómo tus evidencias apoyan tu afirmación
          </p>

          <div className="reasoning-guide">
            <p>Para cada evidencia, explica:</p>
            <ul>
              <li>¿Por qué esta evidencia es relevante?</li>
              <li>¿Cómo apoya tu afirmación?</li>
              <li>¿Qué conexión lógica existe?</li>
            </ul>
          </div>

          <div className="reasoning-editor">
            <EditorContent editor={reasoningEditor} />
          </div>

          <div className="input-footer">
            <WordCounter
              count={argument.reasoning.split(/\s+/).filter(w => w.length > 0).length}
              min={300}
              max={600}
            />
            {validation.reasoning && (
              <ValidationMessage
                status={validation.reasoning.status}
                message={validation.reasoning.message}
              />
            )}
          </div>

          <ConnectorPhrases />
        </section>
      </div>

      {/* Actions */}
      <div className="actions">
        <Button
          variant="secondary"
          onClick={() => setShowPreview(true)}
          disabled={!canSubmit()}
        >
          👁️ Vista Previa
        </Button>

        <Button
          variant="primary"
          onClick={handleSubmit}
          disabled={!canSubmit() || isEvaluating}
          loading={isEvaluating}
        >
          {isEvaluating ? 'Evaluando...' : 'Enviar para Evaluación'}
        </Button>
      </div>

      {/* Preview Modal */}
      {showPreview && (
        <ArgumentPreviewModal
          argument={argument}
          onClose={() => setShowPreview(false)}
          onSubmit={handleSubmit}
        />
      )}

      {/* Feedback Panel */}
      {showFeedback && evaluation && (
        <CERFeedbackPanel
          evaluation={evaluation}
          argument={argument}
          onRevise={() => setShowFeedback(false)}
          onClose={() => setShowFeedback(false)}
        />
      )}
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
    "framer-motion": "^10.0.0",
    "lodash": "^4.17.21",
    "react-icons": "^4.11.0",
    "uuid": "^9.0.0"
  }
}
```

### Backend

#### API Endpoints

```typescript
// POST /api/mechanics/argumentative-writing/evaluate
// Evalúa un argumento CER usando GPT-4
Request: {
  mechanicId: string;
  userId: string;
  argument: CERArgument;
  prompt: ArgumentativePrompt;
}

Response: {
  evaluation: AIEvaluation;
  tokensUsed: number;
  cached: boolean;
}

// POST /api/mechanics/argumentative-writing/validate-claim
// Valida un claim en tiempo real (opcional, para UX mejorada)
Request: {
  claim: string;
}

Response: {
  isSpecific: boolean;
  isTestable: boolean;
  suggestions: string[];
}

// POST /api/mechanics/argumentative-writing/submit
// Envío final del argumento
Request: {
  mechanicId: string;
  userId: string;
  argument: CERArgument;
  evaluation: AIEvaluation;
  revisionsCount: number;
  timeSpent: number;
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

// GET /api/mechanics/argumentative-writing/export/:submissionId
// Exporta el argumento como ensayo formateado
Query Params: format=pdf|docx|txt|html

Response: File download
```

#### Database Schema

```sql
-- Tabla de configuración de prompts argumentativos
CREATE TABLE argumentative_writing_prompts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  content_id UUID REFERENCES contents(id),
  title VARCHAR(255) NOT NULL,
  instructions TEXT NOT NULL,
  suggested_claims TEXT[],
  rubric JSONB NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de argumentos de estudiantes
CREATE TABLE argumentative_writing_submissions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  mechanic_id UUID REFERENCES argumentative_writing_prompts(id),
  claim TEXT NOT NULL,
  evidences JSONB NOT NULL,        -- Array de evidencias
  reasoning TEXT NOT NULL,
  evaluation JSONB NOT NULL,       -- Evaluación completa de IA
  score INTEGER NOT NULL,          -- 0-100
  revisions_count INTEGER DEFAULT 0,
  time_spent INTEGER NOT NULL,     -- segundos
  submitted_at TIMESTAMP DEFAULT NOW(),
  INDEX idx_user_submissions (user_id),
  INDEX idx_mechanic_submissions (mechanic_id)
);

-- Tabla de evaluaciones CER específicas
CREATE TABLE cer_evaluations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  submission_id UUID REFERENCES argumentative_writing_submissions(id),
  claim_clarity_score INTEGER NOT NULL,
  evidence_quality_score INTEGER NOT NULL,
  reasoning_solidity_score INTEGER NOT NULL,
  coherence_score INTEGER NOT NULL,
  mechanics_score INTEGER NOT NULL,
  total_score INTEGER NOT NULL,
  claim_is_specific BOOLEAN,
  claim_is_testable BOOLEAN,
  evidence_count INTEGER,
  evidence_are_specific BOOLEAN,
  reasoning_depth VARCHAR(20),
  tokens_used INTEGER NOT NULL,
  cost_usd DECIMAL(10, 6),
  evaluated_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de historial de revisiones
CREATE TABLE argumentative_writing_revisions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  submission_id UUID REFERENCES argumentative_writing_submissions(id),
  previous_version JSONB NOT NULL,
  new_version JSONB NOT NULL,
  previous_score INTEGER NOT NULL,
  new_score INTEGER NOT NULL,
  improvement INTEGER GENERATED ALWAYS AS (new_score - previous_score) STORED,
  changes_made TEXT[],              -- Lista de qué cambió (claim, evidence1, reasoning, etc.)
  revised_at TIMESTAMP DEFAULT NOW()
);
```

#### AI Service Implementation

```typescript
// services/argumentativeWritingAI.ts

class ArgumentativeWritingAIService {
  private openai: OpenAI;
  private cache: RedisCache;

  async evaluateCERArgument(
    argument: CERArgument,
    prompt: ArgumentativePrompt,
    originalContent: string
  ): Promise<AIEvaluation> {
    // Check cache
    const cacheKey = this.generateCacheKey(argument, prompt.id);
    const cached = await this.cache.get(cacheKey);
    if (cached) return cached;

    // Build evaluation prompt
    const aiPrompt = this.buildCEREvaluationPrompt(argument, prompt, originalContent);

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: `You are an expert educator evaluating student argumentative writing
                      using the CER (Claim-Evidence-Reasoning) framework. Provide detailed,
                      constructive feedback on each component. Be supportive but rigorous
                      in assessing logical coherence.`
          },
          {
            role: 'user',
            content: aiPrompt
          }
        ],
        temperature: 0.2, // Very low for consistency
        max_tokens: 1500,
        response_format: { type: 'json_object' }
      });

      const evaluation = JSON.parse(response.choices[0].message.content);

      // Validate response structure
      this.validateCERE evaluation(evaluation);

      // Cache for 24 hours
      await this.cache.set(cacheKey, evaluation, 86400);

      // Track usage
      await this.trackUsage(response.usage.total_tokens);

      return evaluation;
    } catch (error) {
      console.error('GPT-4 evaluation error:', error);
      return this.fallbackCEREvaluation(argument);
    }
  }

  private buildCEREvaluationPrompt(
    argument: CERArgument,
    prompt: ArgumentativePrompt,
    originalContent: string
  ): string {
    return `
Evaluate this student's argumentative writing using the CER (Claim-Evidence-Reasoning) framework:

CONTEXT:
The student read about Marie Curie and was asked to construct an argument about her life
and scientific contributions.

PROMPT GIVEN TO STUDENT:
"${prompt.instructions}"

STUDENT'S ARGUMENT:

CLAIM:
"${argument.claim}"

EVIDENCES (${argument.evidences.length}):
${argument.evidences.map((e, i) => `
${i + 1}. [Type: ${e.type}]
   "${e.text}"
`).join('\n')}

REASONING:
"${argument.reasoning}"

ORIGINAL CONTENT FOR REFERENCE (excerpt):
"${originalContent.substring(0, 1500)}..."

────────────────────────────────────────────────────────────────

EVALUATION RUBRIC (100 points total):

1. CLAIM CLARITY (0-25 points):
   - Specific and well-defined (10 pts)
   - Relevant to Marie Curie topic (8 pts)
   - Appropriately scoped (not too broad) (7 pts)

2. EVIDENCE QUALITY (0-30 points):
   - Evidences are specific and concrete (12 pts)
   - Evidences are relevant to claim (10 pts)
   - Appropriate quantity of evidences (2-5) (4 pts)
   - Diversity of evidence types (4 pts)

3. REASONING SOLIDITY (0-30 points):
   - Logical connection between evidences and claim (15 pts)
   - Explanation of "why" and "how" (10 pts)
   - Depth of analysis (5 pts)

4. OVERALL COHERENCE (0-10 points):
   - Flow between sections (5 pts)
   - Logical organization (3 pts)
   - Argumentative consistency (2 pts)

5. WRITING MECHANICS (0-5 points):
   - Grammar and spelling (3 pts)
   - Clarity of expression (2 pts)

────────────────────────────────────────────────────────────────

EVALUATION INSTRUCTIONS:

1. Analyze the CLAIM:
   - Is it specific or too vague?
   - Is it testable/provable with evidence?
   - Is it relevant to the Marie Curie content?
   - Provide specific feedback and a suggestion for improvement if needed

2. Analyze each EVIDENCE individually:
   - Is it specific (includes details, dates, names)?
   - Is it relevant to the claim?
   - Does it actually support the claim?
   - Provide feedback for each evidence

3. Analyze the REASONING:
   - Does it mention all the evidences listed?
   - Does it explain HOW each evidence supports the claim?
   - Does it explain WHY each evidence is significant?
   - What is the depth of logical thinking (superficial/adequate/deep)?
   - What connections are missing?

4. Provide:
   - Detailed scores for each dimension
   - Specific strengths (at least 3)
   - Specific improvements with priority levels
   - Overall integrative feedback
   - Encouraging message

RESPOND IN THIS EXACT JSON FORMAT:
{
  "scores": {
    "claimClarity": <number 0-25>,
    "evidenceQuality": <number 0-30>,
    "reasoningSolidity": <number 0-30>,
    "coherence": <number 0-10>,
    "mechanics": <number 0-5>,
    "total": <sum of all scores>
  },
  "claimAnalysis": {
    "isSpecific": <boolean>,
    "isTestable": <boolean>,
    "isRelevant": <boolean>,
    "feedback": "<detailed analysis of the claim>",
    "suggestedImprovement": "<how to improve if needed, or null if excellent>"
  },
  "evidenceAnalysis": {
    "count": <number of evidences>,
    "areSpecific": <boolean - are most evidences specific?>,
    "areRelevant": <boolean - are most evidences relevant?>,
    "diversityScore": <number 0-10>,
    "perEvidenceFeedback": [
      {
        "evidenceNumber": 1,
        "feedback": "<analysis of this evidence>",
        "strengths": "<what works well>",
        "improvements": "<how to improve it>"
      },
      // ... for each evidence
    ]
  },
  "reasoningAnalysis": {
    "connectsToEvidence": <boolean>,
    "explainsHow": <boolean>,
    "explainsWhy": <boolean>,
    "logicalDepth": "<superficial|adequate|deep>",
    "feedback": "<detailed analysis of reasoning>",
    "missingConnections": ["<connection 1>", "<connection 2>"]
  },
  "overallFeedback": "<integrative paragraph connecting all evaluation aspects>",
  "strengths": [
    "<specific strength 1>",
    "<specific strength 2>",
    "<specific strength 3>"
  ],
  "improvements": [
    {
      "aspect": "<claim|evidence|reasoning>",
      "issue": "<what needs improvement>",
      "suggestion": "<specific suggestion>",
      "priority": "<high|medium|low>"
    },
    // ... more improvements
  ],
  "encouragement": "<personalized motivational message>"
}
`;
  }

  private validateCEREvaluation(evaluation: any): void {
    // Validate structure
    if (!evaluation.scores || typeof evaluation.scores.total !== 'number') {
      throw new Error('Invalid evaluation structure');
    }

    if (evaluation.scores.total < 0 || evaluation.scores.total > 100) {
      throw new Error('Invalid score range');
    }

    if (!evaluation.claimAnalysis || !evaluation.evidenceAnalysis || !evaluation.reasoningAnalysis) {
      throw new Error('Missing required analysis sections');
    }

    if (!Array.isArray(evaluation.strengths) || evaluation.strengths.length < 2) {
      throw new Error('Invalid strengths array');
    }

    if (!Array.isArray(evaluation.improvements) || evaluation.improvements.length < 2) {
      throw new Error('Invalid improvements array');
    }
  }

  private fallbackCEREvaluation(argument: CERArgument): AIEvaluation {
    // Basic rule-based evaluation when AI is unavailable
    let baseScore = 50;

    // Adjust based on components
    if (argument.claim.length >= 50) baseScore += 10;
    if (argument.evidences.length >= 2) baseScore += 10;
    if (argument.reasoning.split(/\s+/).length >= 300) baseScore += 10;

    return {
      scores: {
        claimClarity: Math.round(baseScore * 0.25),
        evidenceQuality: Math.round(baseScore * 0.30),
        reasoningSolidity: Math.round(baseScore * 0.30),
        coherence: Math.round(baseScore * 0.10),
        mechanics: Math.round(baseScore * 0.05),
        total: Math.min(100, baseScore)
      },
      claimAnalysis: {
        isSpecific: argument.claim.length >= 50,
        isTestable: true,
        isRelevant: true,
        feedback: 'Tu argumento ha sido recibido. La evaluación detallada estará disponible cuando el sistema esté completamente en línea.'
      },
      evidenceAnalysis: {
        count: argument.evidences.length,
        areSpecific: true,
        areRelevant: true,
        diversityScore: 5,
        perEvidenceFeedback: argument.evidences.map((e, i) => ({
          evidenceNumber: i + 1,
          feedback: 'Evidencia registrada',
          strengths: 'Tu evidencia ha sido incluida',
          improvements: 'La evaluación detallada estará disponible pronto'
        }))
      },
      reasoningAnalysis: {
        connectsToEvidence: true,
        explainsHow: true,
        explainsWhy: true,
        logicalDepth: 'adequate',
        feedback: 'Tu razonamiento ha sido registrado',
        missingConnections: []
      },
      overallFeedback: 'Tu argumento ha sido recibido. La evaluación detallada con IA estará disponible cuando el sistema esté completamente en línea.',
      strengths: [
        'Has completado todas las secciones del CER',
        'Tu argumento tiene la estructura apropiada'
      ],
      improvements: [
        {
          aspect: 'claim',
          issue: 'Evaluación pendiente',
          suggestion: 'La retroalimentación detallada estará disponible pronto',
          priority: 'low'
        }
      ],
      encouragement: '¡Buen trabajo completando tu argumento!'
    };
  }
}
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Componente `ArgumentativeWritingMechanic.tsx` implementado
- [ ] Formulario CER con validación en tiempo real
- [ ] Sistema de múltiples evidencias (añadir/remover)
- [ ] Editor TipTap para sección de razonamiento
- [ ] Vista previa de argumento como ensayo
- [ ] Panel de retroalimentación CER diferenciado
- [ ] Sistema de revisión guiada con checklist
- [ ] Banco de claims sugeridos
- [ ] Ejemplos comentados de CER
- [ ] Diseño responsive completo
- [ ] Accesibilidad WCAG 2.1 AA

### Backend
- [ ] API endpoints implementados
- [ ] Schema de base de datos con migraciones
- [ ] Integración GPT-4 para evaluación CER
- [ ] Sistema de caché con Redis
- [ ] Sistema de exportación (PDF, DOCX, etc.)
- [ ] Tracking de uso de AI y costos
- [ ] Analytics de argumentos

### Testing
- [ ] Tests unitarios componentes (>80% cobertura)
- [ ] Tests validación en tiempo real
- [ ] Tests integración API
- [ ] Tests integración GPT-4 (mocks)
- [ ] Tests E2E flujo completo
- [ ] Tests performance
- [ ] Tests accesibilidad

### Documentación
- [ ] README con ejemplos
- [ ] Documentación API (Swagger)
- [ ] Guía pedagógica framework CER
- [ ] Ejemplos de buenos argumentos
- [ ] Documentación prompts AI

### QA
- [ ] Code review aprobada
- [ ] Testing manual multi-browser
- [ ] Testing multi-dispositivo
- [ ] Validación con estudiantes (5+)
- [ ] Validación con docentes (2+)
- [ ] Performance Lighthouse >90
- [ ] Sin bugs críticos

### Deploy
- [ ] Deploy staging exitoso
- [ ] Deploy producción exitoso
- [ ] API keys OpenAI configuradas
- [ ] Monitoreo costos AI
- [ ] Alertas configuradas
- [ ] Backup configurado

---

## Estimación Detallada

### Desglose de Tareas (18 SP = 3.5 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseño UX formulario CER | 8h | UX Designer |
| Componente formulario CER con validación | 12h | Frontend Dev |
| Sistema múltiples evidencias (CRUD) | 6h | Frontend Dev |
| Integración TipTap para reasoning | 4h | Frontend Dev |
| Vista previa de argumento | 6h | Frontend Dev |
| Panel feedback CER diferenciado | 12h | Frontend Dev |
| Sistema revisión guiada | 8h | Frontend Dev |
| Banco de claims y ejemplos | 6h | Content Designer |
| Diseño prompts AI para CER | 8h | Pedagogo + Tech Lead |
| Integración GPT-4 | 12h | Backend Dev |
| API endpoints | 10h | Backend Dev |
| Schema DB + migraciones | 4h | Backend Dev |
| Sistema exportación | 8h | Backend Dev |
| Responsive design | 8h | Frontend Dev |
| Accesibilidad | 6h | Frontend Dev |
| Testing unitario + integración | 16h | QA + Devs |
| Testing GPT-4 real | 10h | QA |
| Testing E2E + manual | 12h | QA |
| Documentación | 8h | Tech Lead + Pedagogo |
| Validación con usuarios | 10h | UX Researcher |
| **TOTAL** | **174h** | **~3.5 días (equipo de 8)** |

---

## Referencias

- [CER Framework in Science Education](https://www.nextgenscience.org/sites/default/files/resource/files/CER_Graphic_Organizer.pdf)
- [Teaching Argumentative Writing](https://www.readwritethink.org/professional-development/strategy-guides/using-claim-evidence-reasoning-30626.html)
- [TipTap Documentation](https://tiptap.dev/)
- [OpenAI GPT-4 API](https://platform.openai.com/docs/guides/gpt)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Revisado por**: Tech Lead, Pedagogo Senior, UX Designer
**Aprobado por**: Stakeholders Educativos

---

## Tags

#educational #module5 #reading-production #argumentative-writing #mc-26 #cer-framework #claim-evidence-reasoning #ai-evaluation #gpt4 #scientific-argumentation #marie-curie #high-priority #pending
