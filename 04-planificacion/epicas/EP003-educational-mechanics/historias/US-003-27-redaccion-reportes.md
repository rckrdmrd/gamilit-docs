# US-003-27: Redacción de Reportes (Reflective Journaling)

## Información Básica

- **ID**: US-003-27
- **Título**: Redacción de Reportes con Diario Reflexivo sobre Aprendizaje de Marie Curie
- **Epic**: EPIC-003 - Educational Mechanics
- **Módulo**: Módulo 5 - Producción Lectora (Reading Production)
- **Mecánica**: MC-27 Reflective Journaling
- **Sprint**: Sprint 7
- **Estimación**: 16 Story Points
- **Complejidad**: Alta
- **Prioridad**: Alta
- **Estado**: 📝 Pendiente (Backend AI Integration Required)

---

## Historia de Usuario

**Como** estudiante que ha completado el estudio sobre Marie Curie
**Quiero** escribir reflexiones personales sobre mi aprendizaje, conectando el contenido con mi propia vida y pensamientos
**Para** desarrollar metacognición, autoconciencia de mi proceso de aprendizaje y habilidades de expresión personal auténtica

---

## Valor de Negocio

### Impacto Pedagógico
- **Metacognición**: Desarrollo de conciencia sobre el propio proceso de aprendizaje
- **Conexión Personal**: Vinculación del contenido académico con experiencias y valores personales
- **Expresión Auténtica**: Espacio seguro para voz personal sin presión de "respuesta correcta"
- **Autoevaluación**: Capacidad de identificar fortalezas y áreas de crecimiento propias
- **Aprendizaje Emocional**: Integración de dimensión emocional y personal en el aprendizaje
- **Privacy-First**: Entradas privadas por defecto con opción de compartir voluntariamente

### Métricas de Éxito
- **Tasa de Participación**: >60% de estudiantes escriben al menos una reflexión
- **Profundidad Reflexiva**: Score promedio >65/100 en profundidad de reflexión
- **Conexión Personal**: >70% incluyen conexiones personales significativas
- **Frecuencia**: >40% escriben múltiples entradas (2+)
- **Autenticidad**: >80% consideran el espacio "seguro" para expresión personal
- **Tiempo Promedio**: 10-20 minutos por entrada reflexiva

---

## Criterios de Aceptación

### CA-01: Espacio de Escritura Privado y Seguro
**Dado** que un estudiante inicia la mecánica de diario reflexivo
**Cuando** accede al espacio de escritura
**Entonces** debe ver claramente que es un espacio privado:

```
┌────────────────────────────────────────────────────┐
│  🔒 TU DIARIO REFLEXIVO PRIVADO                   │
├────────────────────────────────────────────────────┤
│                                                    │
│  Este es tu espacio personal de reflexión.        │
│  Tus entradas son PRIVADAS por defecto.           │
│                                                    │
│  Solo tú y tu docente pueden ver tus reflexiones  │
│  (si eliges compartirlas).                        │
│                                                    │
│  Aquí puedes:                                      │
│  ✓ Expresar tus pensamientos honestamente         │
│  ✓ Conectar el aprendizaje con tu vida           │
│  ✓ Hacer preguntas sin miedo                     │
│  ✓ Explorar tus emociones sobre el tema          │
│                                                    │
│  [Comenzar a Escribir]                            │
└────────────────────────────────────────────────────┘
```

- Badge visual claro: "🔒 Entrada Privada"
- Controles de privacidad visibles:
  - [ ] Solo yo
  - [ ] Yo y mi docente
  - [ ] Compartir con la clase (requiere confirmación)
- Confirmación antes de compartir: "¿Seguro que quieres compartir?"

### CA-02: Prompts Reflexivos Guiados
**Dado** que el estudiante está en el editor de diario
**Cuando** necesita inspiración para reflexionar
**Entonces** debe tener acceso a prompts guiados en 4 categorías:

**Categoría 1: Conexión Personal (Personal Connection)**
```
💭 Reflexiona sobre Conexiones Personales:

• ¿Qué parte de la historia de Marie Curie te resonó más
  personalmente? ¿Por qué?

• ¿Has enfrentado desafíos similares a los que enfrentó
  Marie Curie? ¿Cómo los manejaste?

• Si pudieras tener una conversación con Marie Curie,
  ¿qué le preguntarías?

• ¿Qué cualidades de Marie Curie admiras y te gustaría
  desarrollar en ti?

• ¿Cómo podría la historia de Marie Curie influir en
  tus decisiones futuras?
```

**Categoría 2: Aprendizaje Metacognitivo (Learning About Learning)**
```
🧠 Reflexiona sobre tu Proceso de Aprendizaje:

• ¿Qué fue lo más difícil de entender sobre Marie Curie?
  ¿Por qué crees que fue difícil?

• ¿Qué estrategias usaste para comprender mejor el contenido?

• ¿En qué momento sentiste que "todo hizo clic"?
  ¿Qué lo provocó?

• ¿Qué descubriste sobre tu forma de aprender mientras
  estudiabas este tema?

• Si tuvieras que enseñar sobre Marie Curie a alguien más,
  ¿cómo lo harías de manera diferente a como lo aprendiste?
```

**Categoría 3: Emociones y Reacciones (Emotional Response)**
```
❤️ Reflexiona sobre tus Emociones y Reacciones:

• ¿Qué emoción sentiste más fuerte al aprender sobre
  Marie Curie? (inspiración, tristeza, asombro, etc.)

• ¿Hubo algo que te sorprendió o te hizo cambiar de
  perspectiva?

• ¿Qué te frustra o te molesta sobre las barreras que
  enfrentó Marie Curie?

• ¿Cómo te hace sentir saber sobre los sacrificios que
  hizo por la ciencia?

• ¿Qué aspecto de su historia te motiva o te desanima?
  ¿Por qué?
```

**Categoría 4: Aplicación y Acción (Application & Action)**
```
🎯 Reflexiona sobre Aplicación y Acción:

• ¿Cómo puedes aplicar las lecciones de Marie Curie en
  tu vida diaria?

• ¿Qué acción concreta podrías tomar inspirado por su
  historia?

• ¿Qué obstáculos en tu propia vida podrías enfrentar
  de manera diferente después de aprender sobre ella?

• Si tuvieras su determinación, ¿qué meta perseguirías?

• ¿Cómo compartirías lo que aprendiste sobre Marie Curie
  con alguien que lo necesite escuchar?
```

**Interacción con Prompts**:
- Botón "✨ Inspirarme" muestra prompt aleatorio
- Botón "🔄 Otro Prompt" para cambiar
- Filtro por categoría
- Posibilidad de seleccionar múltiples prompts
- Prompts insertables en el texto con un clic

### CA-03: Editor de Texto Flexible y Expresivo
**Dado** que el estudiante está escribiendo su reflexión
**Cuando** usa el editor
**Entonces** debe tener herramientas que fomenten expresión personal:

**Herramientas de Formato**:
- Formato básico: negrita, cursiva, subrayado
- Listas y viñetas
- Emojis integrados (selector de emojis)
- Resaltado de texto (colores)
- Notas al margen (comentarios para sí mismo)

**Herramientas de Estructura**:
- Secciones colapsables ("Hoy aprendí...", "Me pregunto...", "Siento que...")
- Templates de entrada:
  - Entrada libre (sin estructura)
  - What/So What/Now What
  - 3-2-1 (3 cosas aprendidas, 2 preguntas, 1 acción)
  - Rose-Thorn-Bud (positivo, desafío, potencial)

**Ejemplo de Template "What/So What/Now What"**:
```
┌────────────────────────────────────────────┐
│  📝 WHAT (¿Qué aprendí?)                  │
├────────────────────────────────────────────┤
│  [Escribe aquí lo que aprendiste]         │
│                                            │
└────────────────────────────────────────────┘

┌────────────────────────────────────────────┐
│  💡 SO WHAT (¿Por qué importa?)           │
├────────────────────────────────────────────┤
│  [Escribe por qué es significativo]       │
│                                            │
└────────────────────────────────────────────┘

┌────────────────────────────────────────────┐
│  🎯 NOW WHAT (¿Qué haré con esto?)        │
├────────────────────────────────────────────┤
│  [Escribe cómo aplicarás esto]            │
│                                            │
└────────────────────────────────────────────┘
```

**Contador de Palabras Flexible**:
- Sin mínimo estricto (se acepta desde 50 palabras)
- Guía sugerida: 150-400 palabras
- Mensaje: "Sin presión. Escribe lo que sientas necesario."

### CA-04: Auto-Guardado y Múltiples Entradas
**Dado** que el estudiante está escribiendo en su diario
**Cuando** trabaja en su reflexión
**Entonces** el sistema debe:
- Auto-guardar cada 20 segundos (más frecuente que otras mecánicas)
- Permitir crear múltiples entradas sobre el mismo contenido
- Organizar entradas cronológicamente
- Mostrar vista de "todas mis entradas" con:
  - Fecha y hora de creación
  - Primera línea como preview
  - Estado: borrador/completa
  - Etiquetas opcionales (estudiante puede etiquetar)
  - Mood/emoción asociada (opcional)
- Permitir editar entradas anteriores
- Comparar entradas: "¿Cómo ha evolucionado mi pensamiento?"

**Vista de Historial de Entradas**:
```
┌────────────────────────────────────────────────────────┐
│  📔 MIS REFLEXIONES SOBRE MARIE CURIE                 │
├────────────────────────────────────────────────────────┤
│                                                        │
│  [Nueva Entrada +]                                    │
│                                                        │
│  ──────────────────────────────────────────────────   │
│  📅 Hace 2 días (Lunes 26 Oct, 14:30)                │
│  😊 Inspirado                                         │
│  "Lo que más me impresiona de Marie Curie es..."     │
│  🔒 Privada  |  234 palabras  |  [Editar] [Ver]      │
│  ──────────────────────────────────────────────────   │
│                                                        │
│  ──────────────────────────────────────────────────   │
│  📅 Hace 4 días (Sábado 24 Oct, 10:15)               │
│  🤔 Pensativo                                         │
│  "Me pregunto cómo Marie Curie manejaba el..."       │
│  🔒 Privada  |  187 palabras  |  [Editar] [Ver]      │
│  ──────────────────────────────────────────────────   │
│                                                        │
│  ──────────────────────────────────────────────────   │
│  📅 Hace 1 semana (Lunes 19 Oct, 16:45)              │
│  😮 Sorprendido                                       │
│  "No sabía que Marie Curie había enfrentado..."      │
│  🔒 Privada  |  156 palabras  |  [Editar] [Ver]      │
│  ──────────────────────────────────────────────────   │
│                                                        │
└────────────────────────────────────────────────────────┘
```

### CA-05: Evaluación con IA - Enfoque en Reflexión, No Corrección
**Dado** que el estudiante completa una entrada reflexiva y opta por recibir feedback
**Cuando** hace clic en "Recibir Feedback Reflexivo" (opcional)
**Entonces** debe recibir retroalimentación de GPT-4 que:

**Principios de Evaluación Reflexiva**:
- **NO corregir** contenido o "respuestas incorrectas" (no hay incorrectas)
- **NO juzgar** emociones o perspectivas personales
- **SÍ reconocer** profundidad de reflexión
- **SÍ celebrar** conexiones personales significativas
- **SÍ invitar** a profundizar con preguntas abiertas
- **SÍ validar** expresión auténtica

**Rúbrica de Evaluación Reflexiva (100 puntos total)**:

1. **Autenticidad y Honestidad** (30 puntos)
   - Expresión personal genuina (15 pts)
   - Vulnerabilidad apropiada (10 pts)
   - Voz auténtica (no "lo que el docente quiere oír") (5 pts)

2. **Profundidad de Reflexión** (30 puntos)
   - Va más allá de resumen superficial (15 pts)
   - Explora el "por qué" y "cómo" (10 pts)
   - Hace conexiones complejas (5 pts)

3. **Conexión Personal** (25 puntos)
   - Relaciona contenido con propia vida (15 pts)
   - Identifica relevancia personal (10 pts)

4. **Metacognición** (10 puntos)
   - Reflexiona sobre propio aprendizaje (5 pts)
   - Identifica crecimiento o cambios de perspectiva (5 pts)

5. **Claridad de Expresión** (5 puntos)
   - Ideas comunicadas claramente (5 pts)

**Respuesta de la IA debe incluir**:
```json
{
  "scores": {
    "authenticity": 0-30,
    "depth": 0-30,
    "personalConnection": 0-25,
    "metacognition": 0-10,
    "clarity": 0-5,
    "total": 0-100
  },
  "recognitions": [
    "Reconocimiento específico de algo auténtico/profundo 1",
    "Reconocimiento 2",
    "Reconocimiento 3"
  ],
  "deepeningQuestions": [
    "Pregunta abierta para invitar a reflexión más profunda 1",
    "Pregunta 2",
    "Pregunta 3"
  ],
  "connectionsObserved": [
    "Conexión interesante que el estudiante hizo 1",
    "Conexión 2"
  ],
  "reflectiveFeedback": "Párrafo de feedback empático y validador que reconoce el esfuerzo reflexivo",
  "encouragement": "Mensaje que valida la expresión personal y anima a seguir reflexionando",
  "suggestedNextSteps": [
    "Sugerencia opcional de hacia dónde expandir la reflexión",
    "Otra sugerencia"
  ],
  "noJudgment": true // Flag para recordar que esta es evaluación sin juicio
}
```

### CA-06: Panel de Feedback Reflexivo Validador
**Dado** que el estudiante recibe feedback de su reflexión
**Cuando** visualiza los resultados
**Entonces** debe ver un panel que valida y profundiza:

```
┌────────────────────────────────────────────────────────┐
│  ✨ FEEDBACK REFLEXIVO                                │
├────────────────────────────────────────────────────────┤
│                                                        │
│  Gracias por compartir tu reflexión honesta. Tu voz   │
│  personal y tu pensamiento profundo son valiosos.     │
│                                                        │
│  ──────────────────────────────────────────────────   │
│  💎 LO QUE RECONOZCO EN TU REFLEXIÓN                  │
│  ──────────────────────────────────────────────────   │
│                                                        │
│  ✓ Notaste una conexión profunda entre la            │
│    perseverancia de Marie Curie ante la               │
│    discriminación y tu propia experiencia en el       │
│    equipo deportivo. Esta es una conexión            │
│    significativa que demuestra comprensión            │
│    personal real.                                     │
│                                                        │
│  ✓ Fuiste honesto sobre tus sentimientos de          │
│    frustración al leer sobre las barreras que        │
│    Marie enfrentó. Esta honestidad emocional es      │
│    parte importante del aprendizaje profundo.        │
│                                                        │
│  ✓ Reflexionaste metacognitivamente al darte         │
│    cuenta de que tu perspectiva sobre las mujeres    │
│    en ciencia cambió durante la lectura. Reconocer   │
│    este cambio muestra autoconciencia.               │
│                                                        │
│  ──────────────────────────────────────────────────   │
│  🤔 PREGUNTAS PARA PROFUNDIZAR                       │
│  ──────────────────────────────────────────────────   │
│                                                        │
│  Te invito a reflexionar más sobre:                  │
│                                                        │
│  • Mencionaste que admiras su "determinación         │
│    implacable." ¿De dónde crees que venía esa       │
│    determinación? ¿Qué la alimentaba en los          │
│    momentos más difíciles?                           │
│                                                        │
│  • Escribiste sobre cómo podrías aplicar su          │
│    ejemplo en tu vida. ¿Qué sería lo más difícil    │
│    de implementar? ¿Qué te detendría?                │
│                                                        │
│  • Notaste un cambio en tu perspectiva. Si pudieras  │
│    hablar con tu "yo" de antes de esta lectura,      │
│    ¿qué le dirías?                                    │
│                                                        │
│  ──────────────────────────────────────────────────   │
│  🔗 CONEXIONES INTERESANTES                          │
│  ──────────────────────────────────────────────────   │
│                                                        │
│  → Tu comparación entre Marie Curie trabajando en    │
│    un cobertizo frío con pocos recursos y tu         │
│    situación de estudiar sin una computadora         │
│    rápida es una analogía poderosa sobre hacer lo    │
│    mejor con lo que se tiene.                        │
│                                                        │
│  → Es interesante que conectes su experiencia como   │
│    extranjera en París con tus propios sentimientos  │
│    de ser "diferente" en tu escuela. Ambos hablan    │
│    de identidad y pertenencia.                       │
│                                                        │
│  ──────────────────────────────────────────────────   │
│  💬 MENSAJE REFLEXIVO                                │
│  ──────────────────────────────────────────────────   │
│                                                        │
│  Tu reflexión va mucho más allá de simplemente       │
│  resumir lo que aprendiste sobre Marie Curie. Te     │
│  atreviste a ser vulnerable al compartir tus propias │
│  luchas y hacer conexiones reales entre su vida y    │
│  la tuya. Esto es exactamente lo que significa       │
│  aprender de manera significativa.                    │
│                                                        │
│  Tu capacidad de reconocer cómo tu pensamiento       │
│  cambió durante la lectura demuestra metacognición   │
│  real. Sigue confiando en tu voz y en tu capacidad   │
│  de hacer estas conexiones profundas.                │
│                                                        │
│  ──────────────────────────────────────────────────   │
│  🌱 POSIBLES SIGUIENTES PASOS                        │
│  ──────────────────────────────────────────────────   │
│                                                        │
│  Si quieres llevar tu reflexión más allá:            │
│                                                        │
│  • Podrías escribir una segunda entrada explorando   │
│    las preguntas que te hice arriba                  │
│                                                        │
│  • Considera reflexionar sobre qué obstáculos        │
│    específicos de Marie Curie son más similares a    │
│    los tuyos y cuáles son completamente diferentes   │
│                                                        │
│  • Si te sientes cómodo, podrías compartir tu        │
│    reflexión con un compañero para ver si tuvieron   │
│    conexiones personales similares o diferentes      │
│                                                        │
│  Nota: Estas son solo sugerencias, no requisitos. Tu │
│  reflexión ya es valiosa tal como está.              │
│                                                        │
└────────────────────────────────────────────────────────┘

[Cerrar]  [Escribir Nueva Entrada]  [Responder Preguntas]
```

**IMPORTANTE**: No se muestra score numérico prominentemente. El score existe internamente para analytics, pero la UI enfatiza reconocimiento cualitativo.

### CA-07: Mood Tracking y Visualización Emocional
**Dado** que el estudiante crea múltiples entradas reflexivas
**Cuando** accede a su dashboard de diario
**Entonces** debe poder:

**Registrar Mood por Entrada**:
- Selector de emoji/mood al crear entrada:
  - 😊 Inspirado
  - 🤔 Pensativo
  - 😮 Sorprendido
  - 😤 Frustrado
  - 😢 Conmovido
  - 🤯 Asombrado
  - 😌 En paz
  - 🔥 Motivado
  - ❓ Confundido
  - 💪 Empoderado

**Ver Evolución Emocional**:
```
┌────────────────────────────────────────────┐
│  📊 TU VIAJE EMOCIONAL                    │
├────────────────────────────────────────────┤
│                                            │
│  Cómo han evolucionado tus emociones      │
│  mientras aprendes sobre Marie Curie:     │
│                                            │
│      😮 ────> 🤔 ────> 😊 ────> 💪       │
│   (Entrada 1) (Entrada 2) (Entrada 3)     │
│                                            │
│  Patrón observado: Fuiste de sorpresa     │
│  inicial a reflexión profunda, luego      │
│  inspiración y finalmente empoderamiento. │
│                                            │
│  [Ver Timeline Emocional Completo]        │
└────────────────────────────────────────────┘
```

**Nube de Palabras Personal**:
- Genera nube de palabras más usadas en todas las reflexiones
- Muestra temas recurrentes personales
- "Estas son tus palabras más frecuentes al reflexionar:"

### CA-08: Compartir Selectivo y Construcción de Comunidad
**Dado** que el estudiante tiene una reflexión que quiere compartir
**Cuando** decide hacerla pública a la clase
**Entonces** puede:

**Controles de Compartir**:
- Confirmar intención: "Esta reflexión es personal. ¿Seguro quieres compartirla?"
- Opción de compartir anónimamente
- Opción de compartir solo fragmentos (seleccionar qué partes)
- Elegir con quién: docente, clase, grupo pequeño

**Galería de Reflexiones Compartidas (Feed de Clase)**:
```
┌────────────────────────────────────────────────────────┐
│  🌟 REFLEXIONES COMPARTIDAS                           │
│  (Solo reflexiones que tus compañeros eligieron       │
│   compartir voluntariamente)                          │
├────────────────────────────────────────────────────────┤
│                                                        │
│  ──────────────────────────────────────────────────   │
│  Por: Ana (hace 1 día)                                │
│  😊 Inspirada                                         │
│                                                        │
│  "Lo que más me impacta de Marie Curie es que no     │
│   dejó que las puertas cerradas la detuvieran. En    │
│   mi propia vida, he sentido que a veces las         │
│   oportunidades no están disponibles para mí..."     │
│                                                        │
│  👏 12 compañeros resonaron con esto                  │
│  💬 3 comentarios  [Leer más] [También resonó]       │
│  ──────────────────────────────────────────────────   │
│                                                        │
│  ──────────────────────────────────────────────────   │
│  Por: Carlos (hace 2 días)                            │
│  🤔 Pensativo                                         │
│                                                        │
│  "Me pregunto qué habría logrado Marie Curie si no   │
│   hubiera enfrentado tanta discriminación. Pero      │
│   también pienso: ¿acaso la adversidad la hizo      │
│   más fuerte? Es complicado..."                      │
│                                                        │
│  👏 8 compañeros resonaron con esto                   │
│  💬 5 comentarios  [Leer más] [También resonó]       │
│  ──────────────────────────────────────────────────   │
│                                                        │
└────────────────────────────────────────────────────────┘
```

**Interacción con Reflexiones de Otros**:
- "También resonó conmigo" (no "like" para evitar competencia)
- Comentarios reflexivos (moderados por docente)
- Hilo de conversación respetuosa
- Reglas claras de respeto y empatía

### CA-09: Reflexión Guiada con Docente (Opcional)
**Dado** que el docente quiere facilitar reflexión más profunda
**Cuando** crea un "prompt de clase"
**Entonces** todos los estudiantes reciben:

**Prompt Personalizado del Docente**:
```
┌────────────────────────────────────────────┐
│  📬 PROMPT REFLEXIVO DE TU DOCENTE        │
│  Prof. González - Hace 1 hora             │
├────────────────────────────────────────────┤
│                                            │
│  Después de aprender sobre Marie Curie,   │
│  me gustaría que reflexionaran sobre:     │
│                                            │
│  "Piensen en un momento en sus vidas      │
│   cuando tuvieron que ser valientes para  │
│   hacer algo que les importaba, aunque    │
│   otros no lo entendieran o apoyaran.     │
│   ¿Qué los motivó? ¿Cómo se conecta con   │
│   la historia de Marie Curie?"            │
│                                            │
│  No hay respuestas correctas o incorrectas│
│  Compartan solo lo que se sientan cómodos.│
│                                            │
│  [Escribir mi Reflexión]                  │
└────────────────────────────────────────────┘
```

**Dashboard del Docente** (vista privada):
- Ver todas las reflexiones de estudiantes (si permiso)
- Identificar patrones de comprensión
- Ver quién ha reflexionado y quién no (sin presión pública)
- Enviar feedback personalizado privado
- Identificar estudiantes que necesitan apoyo adicional

### CA-10: Puntuación y Recompensas Reflexivas
**Dado** que el estudiante completa entradas reflexivas
**Cuando** el sistema calcula recompensas
**Entonces** debe usar un enfoque no punitivo:

**Fórmula de Puntuación**:
```javascript
// No se penaliza por "baja calidad" - solo se recompensa esfuerzo reflexivo

// Score base por participar
const participationScore = 40; // Solo por escribir >50 palabras

// Bonus por profundidad reflexiva (evaluación AI)
const depthBonus = (aiEvaluation.scores.depth >= 25) ? 20 : 10;

// Bonus por autenticidad
const authenticityBonus = (aiEvaluation.scores.authenticity >= 25) ? 20 : 10;

// Bonus por conexión personal
const connectionBonus = (aiEvaluation.scores.personalConnection >= 20) ? 15 : 7;

// Bonus por múltiples entradas (fomenta reflexión continua)
const frequencyBonus = (entriesCount >= 2) ? 10 : 0;

// Score final (todos pueden alcanzar puntaje alto con esfuerzo genuino)
const finalScore = Math.min(100, participationScore + depthBonus +
                            authenticityBonus + connectionBonus +
                            frequencyBonus);
```

**Recompensas**:
- **ML Coins**: `finalScore * 2.5` (ej: 85 puntos = 212 ML Coins)
- **XP**: `finalScore * 2` (ej: 85 puntos = 170 XP)
- **Badges**:
  - "Primera Reflexión" (primera entrada)
  - "Reflexionador Frecuente" (5+ entradas)
  - "Voz Auténtica" (score de autenticidad >27/30)
  - "Pensador Profundo" (score de profundidad >27/30)
  - "Conexionista" (conexiones personales significativas)
  - "Metacognitivo" (reflexiona sobre propio aprendizaje)
  - "Comunidad" (comparte reflexión con clase)

**IMPORTANTE**: No se otorgan badges por "mejor reflexión" o que creen competencia. Todos los badges son alcanzables con esfuerzo auténtico.

### CA-11: Exportación como Diario Personal
**Dado** que el estudiante quiere conservar sus reflexiones
**Cuando** exporta su diario
**Entonces** puede descargar:

**Formato PDF Estilizado**:
```
────────────────────────────────────────────
MI DIARIO REFLEXIVO
Marie Curie: Una Vida de Ciencia y Perseverancia
[Nombre del Estudiante]
────────────────────────────────────────────

ENTRADA 1: [Fecha]
Mood: 😮 Sorprendido

[Contenido de la reflexión]

────────────────────────────────────────────

ENTRADA 2: [Fecha]
Mood: 🤔 Pensativo

[Contenido de la reflexión]

────────────────────────────────────────────

[Todas las entradas...]

────────────────────────────────────────────
RESUMEN DE MI VIAJE REFLEXIVO

Total de Entradas: [X]
Período: [fecha inicio] - [fecha fin]
Moods predominantes: [lista]
Temas recurrentes: [nube de palabras]

────────────────────────────────────────────
```

**Formatos Disponibles**:
- PDF con diseño personal
- DOCX editable
- TXT plano
- JSON (para importar a otras apps de journaling)

**Opción de Imprimir "Libro"**:
- Layout tipo libro físico
- Incluye portada personalizada
- Márgenes para encuadernar
- "Mi Diario de Aprendizaje sobre Marie Curie"

### CA-12: Protección y Privacidad de Datos
**Dado** que las reflexiones son contenido personal sensible
**Cuando** el sistema maneja estos datos
**Entonces** debe garantizar:

**Medidas de Privacidad**:
- Encriptación de entradas en base de datos
- Acceso restringido: solo estudiante, docente autorizado, admin con causa
- Opción de eliminar permanentemente entradas
- Confirmación doble antes de compartir con clase
- No se usa para entrenar modelos de AI sin consentimiento explícito
- Exportación completa de datos (GDPR compliance)
- Derecho al olvido: eliminar todas las reflexiones

**Controles de Estudiante**:
- Dashboard de privacidad: ver quién tiene acceso a qué
- Revocar acceso del docente a entradas específicas
- Modo "totalmente privado": ni docente puede ver
- Historial de quién ha visto cada entrada (audit log)

**Política Clara**:
```
┌────────────────────────────────────────────┐
│  🔒 TU PRIVACIDAD                         │
├────────────────────────────────────────────┤
│                                            │
│  Tus reflexiones son TUYAS.               │
│                                            │
│  • Son privadas por defecto               │
│  • Tú decides qué compartir y con quién   │
│  • Puedes eliminarlas cuando quieras      │
│  • Están encriptadas en nuestros sistemas │
│  • No las vendemos ni compartimos         │
│  • Tu docente solo ve lo que permites    │
│                                            │
│  [Ver Política Completa de Privacidad]    │
└────────────────────────────────────────────┘
```

---

## Notas Técnicas

### Frontend

#### Componente Principal: `ReflectiveJournalingMechanic.tsx`

```typescript
import { useEditor, EditorContent } from '@tiptap/react';
import StarterKit from '@tiptap/starter-kit';
import Highlight from '@tiptap/extension-highlight';
import Emoji from '@tiptap/extension-emoji';

interface ReflectiveJournalingProps {
  contentId: string;
  mechanicId: string;
  userId: string;
  onComplete: (result: JournalResult) => void;
}

interface JournalEntry {
  id: string;
  content: string;
  mood?: Mood;
  template?: JournalTemplate;
  wordCount: number;
  privacy: 'private' | 'teacher' | 'class';
  isAnonymous: boolean;
  createdAt: string;
  updatedAt: string;
}

interface JournalResult {
  entry: JournalEntry;
  evaluation?: AIEvaluation;
  score: number;
  entriesCount: number;
}

interface AIEvaluation {
  scores: {
    authenticity: number;      // 0-30
    depth: number;             // 0-30
    personalConnection: number;// 0-25
    metacognition: number;     // 0-10
    clarity: number;           // 0-5
    total: number;             // 0-100
  };
  recognitions: string[];
  deepeningQuestions: string[];
  connectionsObserved: string[];
  reflectiveFeedback: string;
  encouragement: string;
  suggestedNextSteps: string[];
}

type Mood = 'inspired' | 'thoughtful' | 'surprised' | 'frustrated' |
             'moved' | 'amazed' | 'peaceful' | 'motivated' |
             'confused' | 'empowered';

type JournalTemplate = 'free' | 'what-so-what-now-what' | '3-2-1' | 'rose-thorn-bud';

const ReflectiveJournalingMechanic: React.FC<ReflectiveJournalingProps> = ({
  contentId,
  mechanicId,
  userId,
  onComplete
}) => {
  const [entries, setEntries] = useState<JournalEntry[]>([]);
  const [currentEntry, setCurrentEntry] = useState<Partial<JournalEntry>>({
    privacy: 'private',
    isAnonymous: false
  });
  const [showPrompts, setShowPrompts] = useState(false);
  const [showFeedback, setShowFeedback] = useState(false);
  const [evaluation, setEvaluation] = useState<AIEvaluation | null>(null);
  const [viewMode, setViewMode] = useState<'write' | 'history'>('write');

  const editor = useEditor({
    extensions: [
      StarterKit,
      Highlight.configure({
        multicolor: true
      }),
      Emoji
    ],
    content: currentEntry.content || '',
    onUpdate: ({ editor }) => {
      const text = editor.getText();
      const wordCount = text.split(/\s+/).filter(w => w.length > 0).length;
      setCurrentEntry(prev => ({
        ...prev,
        content: editor.getHTML(),
        wordCount
      }));

      // Auto-save every 20 seconds
      debouncedSave(editor.getHTML());
    }
  });

  const debouncedSave = useCallback(
    debounce((content: string) => {
      saveEntryDraft({
        userId,
        mechanicId,
        content,
        ...currentEntry
      });
    }, 20000),
    [userId, mechanicId, currentEntry]
  );

  const reflectivePrompts = {
    personalConnection: [
      "¿Qué parte de la historia de Marie Curie te resonó más personalmente? ¿Por qué?",
      "¿Has enfrentado desafíos similares a los que enfrentó Marie Curie?",
      "Si pudieras hablar con Marie Curie, ¿qué le preguntarías?",
      "¿Qué cualidades admiras y te gustaría desarrollar?"
    ],
    metacognition: [
      "¿Qué fue lo más difícil de entender? ¿Por qué crees que fue difícil?",
      "¿Qué estrategias usaste para comprender mejor?",
      "¿En qué momento sentiste que 'todo hizo clic'?",
      "¿Qué descubriste sobre tu forma de aprender?"
    ],
    emotions: [
      "¿Qué emoción sentiste más fuerte al aprender sobre Marie Curie?",
      "¿Hubo algo que te sorprendió o cambió tu perspectiva?",
      "¿Qué te frustra sobre las barreras que enfrentó?",
      "¿Cómo te hace sentir saber sobre sus sacrificios?"
    ],
    application: [
      "¿Cómo puedes aplicar las lecciones de Marie Curie en tu vida?",
      "¿Qué acción concreta podrías tomar inspirado por su historia?",
      "¿Qué obstáculos podrías enfrentar de manera diferente ahora?",
      "Si tuvieras su determinación, ¿qué meta perseguirías?"
    ]
  };

  const insertPrompt = (prompt: string) => {
    editor?.commands.insertContent(`<p><strong>💭 ${prompt}</strong></p><p></p>`);
    editor?.commands.focus();
    setShowPrompts(false);
  };

  const handleSubmitForFeedback = async () => {
    if (!currentEntry.content || currentEntry.wordCount < 50) {
      toast.error('Escribe al menos 50 palabras para recibir feedback');
      return;
    }

    try {
      const result = await evaluateReflectiveJournal({
        mechanicId,
        userId,
        content: currentEntry.content,
        entriesCount: entries.length
      });

      setEvaluation(result.evaluation);
      setShowFeedback(true);

      // Save as completed entry
      const savedEntry = await saveJournalEntry({
        ...currentEntry,
        evaluation: result.evaluation,
        isComplete: true
      });

      setEntries(prev => [savedEntry, ...prev]);
      onComplete(result);
    } catch (error) {
      console.error('Evaluation error:', error);
      toast.error('Error al evaluar tu reflexión');
    }
  };

  const handlePrivacyChange = (privacy: JournalEntry['privacy']) => {
    if (privacy === 'class') {
      // Confirm before making public
      const confirmed = window.confirm(
        'Esta reflexión es personal. ¿Estás seguro de que quieres compartirla con tu clase?'
      );
      if (!confirmed) return;
    }

    setCurrentEntry(prev => ({ ...prev, privacy }));
  };

  const loadTemplate = (template: JournalTemplate) => {
    const templates = {
      'free': '',
      'what-so-what-now-what': `
        <h3>📝 WHAT (¿Qué aprendí?)</h3>
        <p></p>
        <h3>💡 SO WHAT (¿Por qué importa?)</h3>
        <p></p>
        <h3>🎯 NOW WHAT (¿Qué haré con esto?)</h3>
        <p></p>
      `,
      '3-2-1': `
        <h3>3 cosas que aprendí:</h3>
        <ol><li></li><li></li><li></li></ol>
        <h3>2 preguntas que tengo:</h3>
        <ol><li></li><li></li></ol>
        <h3>1 acción que tomaré:</h3>
        <p></p>
      `,
      'rose-thorn-bud': `
        <h3>🌹 Rosa (Algo positivo):</h3>
        <p></p>
        <h3>🌵 Espina (Un desafío):</h3>
        <p></p>
        <h3>🌱 Brote (Potencial futuro):</h3>
        <p></p>
      `
    };

    editor?.commands.setContent(templates[template]);
    setCurrentEntry(prev => ({ ...prev, template }));
  };

  return (
    <div className="reflective-journaling-mechanic">
      {/* Privacy Banner */}
      <div className="privacy-banner">
        <Lock className="icon" />
        <div>
          <strong>Tu Diario Reflexivo Privado</strong>
          <p>Tus entradas son privadas por defecto. Tú decides qué compartir.</p>
        </div>
      </div>

      {/* View Toggle */}
      <div className="view-toggle">
        <button
          onClick={() => setViewMode('write')}
          className={viewMode === 'write' ? 'active' : ''}
        >
          ✍️ Escribir
        </button>
        <button
          onClick={() => setViewMode('history')}
          className={viewMode === 'history' ? 'active' : ''}
        >
          📔 Mis Entradas ({entries.length})
        </button>
      </div>

      {viewMode === 'write' ? (
        <div className="write-mode">
          {/* Mood Selector */}
          <div className="mood-selector">
            <label>¿Cómo te sientes ahora?</label>
            <div className="mood-options">
              <MoodButton mood="inspired" emoji="😊" onClick={() => setCurrentEntry(prev => ({ ...prev, mood: 'inspired' }))} />
              <MoodButton mood="thoughtful" emoji="🤔" onClick={() => setCurrentEntry(prev => ({ ...prev, mood: 'thoughtful' }))} />
              <MoodButton mood="surprised" emoji="😮" onClick={() => setCurrentEntry(prev => ({ ...prev, mood: 'surprised' }))} />
              {/* More moods... */}
            </div>
          </div>

          {/* Template Selector */}
          <div className="template-selector">
            <label>¿Quieres usar una estructura?</label>
            <select onChange={(e) => loadTemplate(e.target.value as JournalTemplate)}>
              <option value="free">Entrada Libre</option>
              <option value="what-so-what-now-what">What / So What / Now What</option>
              <option value="3-2-1">3-2-1</option>
              <option value="rose-thorn-bud">Rose-Thorn-Bud</option>
            </select>
          </div>

          {/* Prompts Button */}
          <button
            onClick={() => setShowPrompts(!showPrompts)}
            className="prompts-btn"
          >
            ✨ Inspirarme con Prompts
          </button>

          {showPrompts && (
            <PromptsPanel
              prompts={reflectivePrompts}
              onSelectPrompt={insertPrompt}
              onClose={() => setShowPrompts(false)}
            />
          )}

          {/* Editor */}
          <div className="journal-editor">
            <EditorContent editor={editor} />
          </div>

          {/* Word Count */}
          <div className="editor-footer">
            <span className="word-count">
              {currentEntry.wordCount || 0} palabras
              <small>(Sin presión. Escribe lo que sientas necesario.)</small>
            </span>
          </div>

          {/* Privacy Controls */}
          <div className="privacy-controls">
            <label>Privacidad de esta entrada:</label>
            <div className="privacy-options">
              <label>
                <input
                  type="radio"
                  checked={currentEntry.privacy === 'private'}
                  onChange={() => handlePrivacyChange('private')}
                />
                🔒 Solo yo
              </label>
              <label>
                <input
                  type="radio"
                  checked={currentEntry.privacy === 'teacher'}
                  onChange={() => handlePrivacyChange('teacher')}
                />
                👨‍🏫 Yo y mi docente
              </label>
              <label>
                <input
                  type="radio"
                  checked={currentEntry.privacy === 'class'}
                  onChange={() => handlePrivacyChange('class')}
                />
                🌍 Compartir con la clase
              </label>
            </div>

            {currentEntry.privacy === 'class' && (
              <label className="anonymous-option">
                <input
                  type="checkbox"
                  checked={currentEntry.isAnonymous}
                  onChange={(e) => setCurrentEntry(prev => ({ ...prev, isAnonymous: e.target.checked }))}
                />
                Compartir anónimamente
              </label>
            )}
          </div>

          {/* Actions */}
          <div className="actions">
            <Button variant="secondary" onClick={saveAndContinueLater}>
              💾 Guardar Borrador
            </Button>

            <Button
              variant="primary"
              onClick={handleSubmitForFeedback}
              disabled={!currentEntry.content || currentEntry.wordCount < 50}
            >
              Recibir Feedback Reflexivo (Opcional)
            </Button>
          </div>
        </div>
      ) : (
        <JournalHistoryView
          entries={entries}
          onEdit={(entry) => {
            setCurrentEntry(entry);
            setViewMode('write');
          }}
        />
      )}

      {/* Feedback Panel */}
      {showFeedback && evaluation && (
        <ReflectiveFeedbackPanel
          evaluation={evaluation}
          onClose={() => setShowFeedback(false)}
          onContinueReflecting={() => {
            setShowFeedback(false);
            setCurrentEntry({
              privacy: 'private',
              isAnonymous: false
            });
            editor?.commands.setContent('');
          }}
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
    "@tiptap/extension-highlight": "^2.1.0",
    "@tiptap/extension-emoji": "^2.1.0",
    "framer-motion": "^10.0.0",
    "lodash": "^4.17.21",
    "react-icons": "^4.11.0",
    "date-fns": "^2.30.0",
    "recharts": "^2.9.0"
  }
}
```

### Backend

#### API Endpoints

```typescript
// POST /api/mechanics/reflective-journaling/evaluate
// Evalúa una entrada reflexiva con GPT-4 (enfoque validador, no correctivo)
Request: {
  mechanicId: string;
  userId: string;
  content: string;
  entriesCount: number;
}

Response: {
  evaluation: AIEvaluation;
  tokensUsed: number;
  cached: boolean;
}

// POST /api/mechanics/reflective-journaling/save-entry
// Guarda una entrada de diario
Request: {
  mechanicId: string;
  userId: string;
  content: string;
  mood?: Mood;
  template?: JournalTemplate;
  privacy: 'private' | 'teacher' | 'class';
  isAnonymous: boolean;
  isComplete: boolean;
}

Response: {
  entryId: string;
  savedAt: string;
}

// GET /api/mechanics/reflective-journaling/entries/:userId/:mechanicId
// Obtiene todas las entradas del estudiante
Response: {
  entries: JournalEntry[];
  totalEntries: number;
  moodDistribution: Record<Mood, number>;
  wordCloud: Array<{ word: string; frequency: number }>;
}

// GET /api/mechanics/reflective-journaling/shared-entries/:mechanicId
// Obtiene entradas compartidas con la clase (solo públicas)
Response: {
  sharedEntries: Array<{
    id: string;
    authorName: string | 'Anónimo';
    content: string;
    mood: Mood;
    createdAt: string;
    resonances: number;
    comments: Comment[];
  }>;
}

// POST /api/mechanics/reflective-journaling/resonate
// Marca que una reflexión compartida resonó contigo
Request: {
  entryId: string;
  userId: string;
}

Response: {
  success: boolean;
  totalResonances: number;
}

// POST /api/mechanics/reflective-journaling/export
// Exporta todas las entradas como diario personal
Request: {
  userId: string;
  mechanicId: string;
  format: 'pdf' | 'docx' | 'txt' | 'json';
}

Response: File download
```

#### Database Schema

```sql
-- Tabla de configuración de prompts de journaling
CREATE TABLE reflective_journaling_prompts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  content_id UUID REFERENCES contents(id),
  title VARCHAR(255) NOT NULL,
  instructions TEXT NOT NULL,
  prompt_categories JSONB NOT NULL, -- Categorías de prompts
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de entradas de diario
CREATE TABLE journal_entries (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  mechanic_id UUID REFERENCES reflective_journaling_prompts(id),
  content TEXT NOT NULL,
  word_count INTEGER NOT NULL,
  mood VARCHAR(20),
  template VARCHAR(50),
  privacy VARCHAR(10) CHECK (privacy IN ('private', 'teacher', 'class')),
  is_anonymous BOOLEAN DEFAULT FALSE,
  is_complete BOOLEAN DEFAULT FALSE,
  evaluation JSONB,               -- Evaluación de IA (si solicitada)
  score INTEGER,                  -- Score interno (no mostrado prominentemente)
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),
  INDEX idx_user_entries (user_id, mechanic_id),
  INDEX idx_shared_entries (mechanic_id, privacy) WHERE privacy = 'class'
);

-- Tabla de evaluaciones reflexivas
CREATE TABLE reflective_evaluations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  entry_id UUID REFERENCES journal_entries(id),
  authenticity_score INTEGER NOT NULL,
  depth_score INTEGER NOT NULL,
  personal_connection_score INTEGER NOT NULL,
  metacognition_score INTEGER NOT NULL,
  clarity_score INTEGER NOT NULL,
  total_score INTEGER NOT NULL,
  recognitions TEXT[],
  deepening_questions TEXT[],
  connections_observed TEXT[],
  reflective_feedback TEXT NOT NULL,
  encouragement TEXT NOT NULL,
  tokens_used INTEGER NOT NULL,
  cost_usd DECIMAL(10, 6),
  evaluated_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de resonancias (interacciones con entradas compartidas)
CREATE TABLE journal_resonances (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  entry_id UUID REFERENCES journal_entries(id),
  user_id UUID REFERENCES users(id),
  created_at TIMESTAMP DEFAULT NOW(),
  UNIQUE(entry_id, user_id)
);

-- Tabla de comentarios en entradas compartidas
CREATE TABLE journal_comments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  entry_id UUID REFERENCES journal_entries(id),
  user_id UUID REFERENCES users(id),
  comment TEXT NOT NULL,
  is_anonymous BOOLEAN DEFAULT FALSE,
  is_moderated BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT NOW(),
  INDEX idx_entry_comments (entry_id)
);

-- Tabla de prompts personalizados de docentes
CREATE TABLE teacher_prompts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  teacher_id UUID REFERENCES users(id),
  mechanic_id UUID REFERENCES reflective_journaling_prompts(id),
  class_id UUID REFERENCES classes(id),
  prompt_text TEXT NOT NULL,
  sent_at TIMESTAMP DEFAULT NOW()
);

-- Índices para privacidad y performance
CREATE INDEX idx_private_entries ON journal_entries(user_id) WHERE privacy = 'private';
CREATE INDEX idx_mood_distribution ON journal_entries(user_id, mood);
```

#### AI Service Implementation

```typescript
// services/reflectiveJournalingAI.ts

class ReflectiveJournalingAIService {
  private openai: OpenAI;
  private cache: RedisCache;

  async evaluateReflectiveEntry(
    content: string,
    entriesCount: number
  ): Promise<AIEvaluation> {
    // Check cache
    const cacheKey = this.generateCacheKey(content);
    const cached = await this.cache.get(cacheKey);
    if (cached) return cached;

    // Build evaluation prompt with validating, non-judgmental approach
    const aiPrompt = this.buildReflectiveEvaluationPrompt(content, entriesCount);

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: `You are a supportive, empathetic educator providing feedback on
                      student reflective journaling. Your role is to VALIDATE, not judge.

                      Key principles:
                      - NO "right" or "wrong" reflections
                      - CELEBRATE authentic expression
                      - ASK deepening questions, don't give answers
                      - RECOGNIZE emotional honesty
                      - ENCOURAGE vulnerability
                      - SUPPORT metacognitive thinking

                      Be warm, validating, and invite deeper reflection through open-ended
                      questions rather than directives.`
          },
          {
            role: 'user',
            content: aiPrompt
          }
        ],
        temperature: 0.5, // Higher for empathetic, varied responses
        max_tokens: 1200,
        response_format: { type: 'json_object' }
      });

      const evaluation = JSON.parse(response.choices[0].message.content);

      // Validate response
      this.validateReflectiveEvaluation(evaluation);

      // Cache for 24 hours
      await this.cache.set(cacheKey, evaluation, 86400);

      // Track usage
      await this.trackUsage(response.usage.total_tokens);

      return evaluation;
    } catch (error) {
      console.error('GPT-4 evaluation error:', error);
      return this.fallbackReflectiveEvaluation();
    }
  }

  private buildReflectiveEvaluationPrompt(content: string, entriesCount: number): string {
    return `
Provide empathetic, validating feedback on this student's reflective journal entry about Marie Curie:

STUDENT'S REFLECTION:
"""
${content}
"""

CONTEXT:
- This is the student's ${entriesCount === 0 ? 'first' : 'entry #' + (entriesCount + 1)} reflection
- The student chose to receive feedback (it's optional)
- This is personal, private writing about their learning

EVALUATION RUBRIC (100 points - but score is INTERNAL, not shown prominently):

1. AUTHENTICITY & HONESTY (0-30 points):
   - Genuine personal expression (15 pts)
   - Appropriate vulnerability (10 pts)
   - Authentic voice, not "what teacher wants" (5 pts)

2. DEPTH OF REFLECTION (0-30 points):
   - Goes beyond surface summary (15 pts)
   - Explores "why" and "how" (10 pts)
   - Makes complex connections (5 pts)

3. PERSONAL CONNECTION (0-25 points):
   - Relates content to own life (15 pts)
   - Identifies personal relevance (10 pts)

4. METACOGNITION (0-10 points):
   - Reflects on own learning (5 pts)
   - Identifies growth or perspective shifts (5 pts)

5. CLARITY OF EXPRESSION (0-5 points):
   - Ideas communicated clearly (5 pts)

YOUR TASK:
Provide warm, validating feedback that:
1. RECOGNIZES specific authentic moments (3+ recognitions)
2. ASKS deepening questions (3+ open-ended questions that invite further reflection)
3. OBSERVES interesting connections they made (2+ connections)
4. VALIDATES their expression and thinking
5. ENCOURAGES continued reflection
6. SUGGESTS (not demands) possible next steps

RESPOND IN THIS JSON FORMAT:
{
  "scores": {
    "authenticity": <0-30>,
    "depth": <0-30>,
    "personalConnection": <0-25>,
    "metacognition": <0-10>,
    "clarity": <0-5>,
    "total": <sum>
  },
  "recognitions": [
    "Specific recognition of authentic/deep moment 1",
    "Recognition 2",
    "Recognition 3"
  ],
  "deepeningQuestions": [
    "Open-ended question that invites deeper reflection 1",
    "Question 2",
    "Question 3"
  ],
  "connectionsObserved": [
    "Interesting connection the student made 1",
    "Connection 2"
  ],
  "reflectiveFeedback": "Warm, empathetic paragraph (3-4 sentences) validating their reflective effort",
  "encouragement": "Validating, encouraging message about their authentic voice",
  "suggestedNextSteps": [
    "Optional suggestion for deepening reflection (phrased as invitation)",
    "Another optional suggestion"
  ]
}

IMPORTANT:
- Be genuinely warm and supportive
- Never judge or criticize their thoughts/emotions
- Celebrate vulnerability and honesty
- Ask questions, don't provide answers
- Validate their unique perspective
- Recognize effort, not just "quality"
`;
  }

  private validateReflectiveEvaluation(evaluation: any): void {
    if (!evaluation.scores || typeof evaluation.scores.total !== 'number') {
      throw new Error('Invalid evaluation structure');
    }

    if (!Array.isArray(evaluation.recognitions) || evaluation.recognitions.length < 2) {
      throw new Error('Need at least 2 recognitions');
    }

    if (!Array.isArray(evaluation.deepeningQuestions) || evaluation.deepeningQuestions.length < 2) {
      throw new Error('Need at least 2 deepening questions');
    }

    if (!evaluation.reflectiveFeedback || !evaluation.encouragement) {
      throw new Error('Missing feedback or encouragement');
    }
  }

  private fallbackReflectiveEvaluation(): AIEvaluation {
    // Generic validating feedback when AI unavailable
    return {
      scores: {
        authenticity: 25,
        depth: 25,
        personalConnection: 20,
        metacognition: 8,
        clarity: 4,
        total: 82
      },
      recognitions: [
        'Aprecio que hayas compartido tus pensamientos personales sobre Marie Curie.',
        'Tu reflexión muestra que te has tomado el tiempo de pensar en el significado personal.',
        'Noto que has hecho conexiones entre el contenido y tu propia experiencia.'
      ],
      deepeningQuestions: [
        '¿Qué más te gustaría explorar sobre este tema?',
        '¿Cómo ha influido esta reflexión en tu perspectiva?',
        '¿Qué nueva pregunta surgió mientras escribías?'
      ],
      connectionsObserved: [
        'Conectaste el contenido de Marie Curie con tu propia vida de manera significativa.'
      ],
      reflectiveFeedback: 'Gracias por compartir tu reflexión. Tu pensamiento personal es valioso y tu disposición a reflexionar profundamente sobre tu aprendizaje es admirable.',
      encouragement: 'Sigue confiando en tu voz y en tu capacidad de reflexionar auténticamente. Tu perspectiva única es importante.',
      suggestedNextSteps: [
        'Si te sientes inspirado, podrías escribir otra entrada explorando las preguntas que surgieron.',
        'Considera compartir tu reflexión con un compañero si te sientes cómodo.'
      ]
    };
  }
}
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Componente `ReflectiveJournalingMechanic.tsx` implementado
- [ ] Editor TipTap con extensiones (highlight, emoji)
- [ ] Sistema de prompts reflexivos por categorías
- [ ] Templates de journaling (4 tipos)
- [ ] Mood tracking y selector
- [ ] Controles de privacidad robustos
- [ ] Vista de historial de entradas
- [ ] Panel de feedback validador (no punitivo)
- [ ] Feed de reflexiones compartidas
- [ ] Sistema de resonancias
- [ ] Visualización de evolución emocional
- [ ] Nube de palabras personal
- [ ] Diseño responsive completo
- [ ] Accesibilidad WCAG 2.1 AA

### Backend
- [ ] API endpoints implementados
- [ ] Schema de base de datos con encriptación
- [ ] Integración GPT-4 con prompts validadores
- [ ] Sistema de privacidad y permisos
- [ ] Exportación en múltiples formatos
- [ ] Analytics de mood y patrones
- [ ] Sistema de moderación de comentarios
- [ ] Audit logs de acceso

### Testing
- [ ] Tests unitarios (>80% cobertura)
- [ ] Tests de privacidad y seguridad
- [ ] Tests integración API
- [ ] Tests integración GPT-4 (mocks)
- [ ] Tests E2E flujo completo
- [ ] Tests de encriptación
- [ ] Tests de controles de privacidad
- [ ] Tests performance
- [ ] Tests accesibilidad

### Documentación
- [ ] README con ejemplos
- [ ] Documentación API (Swagger)
- [ ] Guía pedagógica de journaling reflexivo
- [ ] Política de privacidad clara
- [ ] Documentación de prompts AI
- [ ] Guía para docentes

### QA
- [ ] Code review aprobada
- [ ] Testing manual multi-browser
- [ ] Testing multi-dispositivo
- [ ] Validación con estudiantes (5+)
- [ ] Validación con docentes (2+)
- [ ] Auditoría de privacidad
- [ ] Performance Lighthouse >90
- [ ] Sin bugs críticos

### Deploy
- [ ] Deploy staging exitoso
- [ ] Deploy producción exitoso
- [ ] Encriptación configurada
- [ ] API keys OpenAI configuradas
- [ ] Monitoreo privacidad configurado
- [ ] Alertas configuradas
- [ ] Backup seguro configurado
- [ ] Proceso de eliminación de datos (GDPR)

---

## Estimación Detallada

### Desglose de Tareas (16 SP = 3 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseño UX espacio privado de journaling | 8h | UX Designer |
| Sistema de privacidad y controles | 10h | Frontend Dev |
| Editor TipTap con extensiones | 6h | Frontend Dev |
| Banco de prompts reflexivos | 8h | Pedagogo + Content |
| Templates de journaling | 6h | Frontend Dev |
| Mood tracking y selector | 6h | Frontend Dev |
| Vista de historial y evolución | 8h | Frontend Dev |
| Feed de reflexiones compartidas | 8h | Frontend Dev |
| Sistema de resonancias y comentarios | 6h | Frontend Dev |
| Visualizaciones (nube de palabras, mood) | 8h | Frontend Dev |
| Diseño prompts AI validadores | 10h | Pedagogo + Tech Lead |
| Integración GPT-4 | 10h | Backend Dev |
| Sistema de encriptación | 8h | Backend Dev |
| API endpoints | 10h | Backend Dev |
| Schema DB + migraciones | 6h | Backend Dev |
| Sistema exportación | 8h | Backend Dev |
| Responsive design | 8h | Frontend Dev |
| Accesibilidad | 6h | Frontend Dev |
| Testing unitario + integración | 14h | QA + Devs |
| Testing privacidad y seguridad | 10h | QA Security |
| Testing E2E + manual | 10h | QA |
| Documentación + guías | 10h | Tech Lead + Pedagogo |
| Validación con usuarios | 10h | UX Researcher |
| **TOTAL** | **174h** | **~3 días (equipo de 8)** |

---

## Referencias

- [Reflective Journaling in Education](https://www.edutopia.org/article/power-reflective-journaling)
- [Metacognition and Self-Regulated Learning](https://cft.vanderbilt.edu/guides-sub-pages/metacognition/)
- [TipTap Documentation](https://tiptap.dev/)
- [GDPR Data Privacy Guidelines](https://gdpr.eu/)
- [Student Privacy Best Practices](https://studentprivacy.ed.gov/)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Revisado por**: Tech Lead, Pedagogo Senior, Privacy Officer, UX Designer
**Aprobado por**: Stakeholders Educativos

---

## Tags

#educational #module5 #reading-production #reflective-journaling #mc-27 #metacognition #privacy-first #ai-evaluation #gpt4 #personal-expression #authentic-voice #marie-curie #high-priority #pending
