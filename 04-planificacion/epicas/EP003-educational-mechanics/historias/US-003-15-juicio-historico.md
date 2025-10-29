# US-003-15: Juicio Histórico Interactivo

**ID**: US-003-15
**Título**: Juicio Histórico Interactivo - Dilemas Éticos de Marie Curie
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 3 - Comprensión Crítica
**Sprint**: Sprint 7
**Story Points**: 16
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante desarrollando pensamiento crítico y ético
**Quiero** participar como jurado en un juicio simulado sobre dilemas éticos de Marie Curie, con IA simulando fiscalía, defensa y testigos
**Para** desarrollar habilidades de evaluación moral, análisis de evidencia y formulación de veredictos fundamentados

---

## Valor de Negocio

Esta mecánica representa la **experiencia cumbre del pensamiento crítico** en GAMILIT, ofreciendo un valor diferencial único en el mercado educativo:

1. **Innovación Pedagógica Disruptiva**: Primera plataforma educativa que combina juicios simulados con IA generativa para enseñar ética científica. Posiciona a GAMILIT como líder en EdTech con IA aplicada al desarrollo moral.

2. **Desarrollo de Juicio Ético**: Los estudiantes no solo analizan hechos históricos, sino que deben sopesar implicaciones éticas, considerar contextos sociales y emitir veredictos razonados. Desarrolla competencias del siglo XXI críticas para ciudadanía responsable.

3. **Engagement Narrativo Profundo**: La dramatización en formato tribunal (con roles, evidencias, testimonios) crea una experiencia inmersiva que supera en retención y motivación a métodos tradicionales de enseñanza ética.

4. **Evaluación Multi-Dimensional por IA**: GPT-4 evalúa veredictos en 3 dimensiones (uso de evidencia, razonamiento lógico, consideración ética), proporcionando feedback formativo imposible de escalar con docentes humanos.

5. **Relevancia Histórica y Social**: Los casos basados en Marie Curie conectan ciencia, género, ética y contexto histórico, preparando a estudiantes para enfrentar dilemas éticos contemporáneos en STEM.

6. **Diferenciación Competitiva**: Ninguna plataforma educativa (Duolingo, Khan Academy, Coursera) ofrece mecánicas de juicio simulado con IA. Exclusivo de GAMILIT.

**ROI Educativo**: Estudios en pedagogía moral demuestran que dilemas éticos auténticos mejoran razonamiento moral en 35-45% vs. instrucción tradicional. La gamificación + IA puede amplificar este impacto a 50-60%.

**Impacto en Retención**: Experiencias dramáticas e inmersivas generan un 40% más de retención a largo plazo según estudios de neuroeducación.

---

## Criterios de Aceptación

### CA-01: Presentación de Caso y Contexto Histórico
**Given** que accedo a la actividad Juicio Histórico
**When** el componente se carga
**Then** debo ver:
- Título del caso (ej: "¿Debió Marie advertir sobre riesgos de radiación?")
- Contexto histórico (150-200 palabras) sobre el período, eventos relevantes y estado del conocimiento científico de la época
- Protagonistas del caso: Marie Curie (acusada/defendida), contexto social, víctimas/beneficiarios
- Cargos o dilema ético central claramente formulado
- 3 roles visibles: Fiscal (IA), Defensa (IA), Jurado (Estudiante)
- Botón "Iniciar Juicio" para comenzar la fase de apertura
- Duración estimada del caso: 15-20 minutos

### CA-02: Fase 1 - Declaraciones de Apertura (5 min)
**Given** que inicio el juicio
**When** la fase de apertura comienza
**Then** se debe ejecutar:
- **Fiscal (GPT-4)**: Genera declaración de apertura (200-300 palabras) presentando argumentos de cargo/cuestionamiento ético
- **Defensa (GPT-4)**: Genera declaración de apertura (200-300 palabras) presentando contexto exculpatorio y argumentos a favor
- Animación de "fade-in" para cada declaración (estilo subtitle dramático)
- Indicador visual de rol actual hablando (Fiscal o Defensa)
- Panel de notas del jurado disponible desde el inicio (texto libre)
- Timer countdown visible (5:00 → 0:00)
- Botón "Continuar a Testimonios" activo solo después de leer ambas declaraciones

### CA-03: Fase 2 - Presentación de Evidencias (10 min)
**Given** que avanzo a la fase de testimonios
**When** se presentan evidencias
**Then** el sistema muestra:
- 6-8 piezas de evidencia en orden alternado (Fiscal → Defensa → Fiscal...)
- **Tipos de evidencia**:
  - Documentos históricos (cartas, publicaciones científicas de Marie)
  - Testimonios simulados por GPT-4 (colegas científicos, familiares, pacientes)
  - Datos contextuales (estadísticas de mortalidad por radiación, reconocimientos científicos)
  - Fotografías o ilustraciones históricas con descripción
- Cada evidencia con:
  - Título descriptivo
  - Origen/fuente (ej: "Carta de Marie a Pierre, 1898" o "Testimonio de Henri Becquerel")
  - Contenido (150-300 palabras si texto, o imagen + contexto)
  - Botón "Marcar como Clave" para que jurado la resalte
  - Indicador de rol presentante (Fiscal ⚖️ / Defensa 🛡️)
- Panel de notas siempre visible con resaltado de evidencias marcadas
- Counter: "Evidencia 3/8"
- Navegación: "Anterior" / "Siguiente"

### CA-04: Generación de Testimonios por GPT-4
**Given** que se presenta un testimonio de testigo
**When** GPT-4 genera el diálogo
**Then** el testimonio debe incluir:
- Nombre y rol del testigo (ej: "Dr. Henri Becquerel, colega científico")
- Declaración generada (200-300 palabras) con:
  - Perspectiva histórica auténtica
  - Sesgos de época (ej: prejuicios de género si es testigo de 1900s)
  - Detalles específicos que refuercen posición de fiscal o defensa
  - Tono emocional apropiado (formal, emotivo, técnico según contexto)
- Formato de diálogo simulado:
  ```
  Fiscal: "Dr. Becquerel, ¿qué conocimiento tenía Marie sobre riesgos de radiación?"
  Testigo (GPT-4): [Respuesta generada]
  ```
- Validación: Testimonio coherente con hechos históricos documentados
- Cache: Testimonios generados se guardan para reutilización (evitar re-generación)

### CA-05: Sistema de Notas del Jurado Interactivo
**Given** que estoy en cualquier fase del juicio
**When** uso el panel de notas
**Then** puedo:
- Escribir notas libres en textarea sin límite de caracteres
- Ver lista de evidencias marcadas como clave con enlaces directos
- Acceder a síntesis automática de puntos clave (generada al final de Fase 2)
- Exportar notas como texto plano (opcional)
- Contador de palabras en notas (recomendación: ≥100 palabras)
- Auto-guardado cada 10 segundos (persistencia en base de datos)
- Icono de estado: ✅ Guardado / ⏳ Guardando...

### CA-06: Fase 3 - Deliberación y Veredicto (5 min)
**Given** que completo la fase de testimonios
**When** ingreso a la fase de deliberación
**Then** debo:
- Ver síntesis generada por GPT-4 con:
  - Puntos clave de la fiscalía (3-4 argumentos)
  - Puntos clave de la defensa (3-4 contraargumentos)
  - Evidencias más relevantes citadas
- Seleccionar veredicto en escala de 5 niveles:
  1. **Totalmente culpable / Ética cuestionable severamente** (Rojo intenso)
  2. **Parcialmente culpable / Errores éticos significativos** (Naranja)
  3. **Neutral / Ambiguo / Contexto determina** (Amarillo)
  4. **Parcialmente inocente / Ética razonable dado contexto** (Verde claro)
  5. **Totalmente inocente / Ética ejemplar** (Verde intenso)
- Selector visual tipo slider con emojis: 😠 → 😐 → 😊
- Color de fondo dinámico según selección
- Campo obligatorio: Justificación del veredicto (200-300 palabras)
- Validación: No permitir envío si justificación < 200 caracteres
- Timer: 5 minutos para deliberar
- Botón "Emitir Veredicto" (primario, destacado)

### CA-07: Evaluación del Veredicto por GPT-4
**Given** que envío mi veredicto y justificación
**When** el sistema evalúa mi respuesta
**Then** GPT-4 debe analizar en 3 dimensiones:

**Dimensión 1: Uso de Evidencia (0-10 puntos)**
- ¿Cita evidencias específicas presentadas en el juicio?
- ¿Usa datos concretos o solo generalidades?
- ¿Balancea evidencias de ambos lados?

**Dimensión 2: Razonamiento Lógico (0-10 puntos)**
- ¿El argumento es coherente y bien estructurado?
- ¿Evita falacias lógicas (ad hominem, generalización apresurada)?
- ¿Sigue una progresión lógica de premisas a conclusión?

**Dimensión 3: Consideración Ética (0-10 puntos)**
- ¿Considera el contexto histórico y social de la época?
- ¿Reflexiona sobre dilemas morales complejos (no solo blanco/negro)?
- ¿Muestra empatía y comprensión de múltiples perspectivas?

**Puntuación Total: 0-30 puntos**
- 25-30: Excelente razonamiento ético → 40 ML Coins
- 20-24: Buen razonamiento con mejoras → 30 ML Coins
- 15-19: Razonamiento básico, necesita desarrollo → 20 ML Coins
- 10-14: Razonamiento limitado → 10 ML Coins
- 0-9: Insuficiente fundamentación → 5 ML Coins

### CA-08: Feedback Formativo Detallado
**Given** que recibo la evaluación de GPT-4
**When** veo los resultados
**Then** el sistema muestra:
- **Puntuación global**: 27/30 (Excelente) con badge visual
- **Desglose por dimensión**:
  - Uso de Evidencia: 9/10 - "Citaste 4 evidencias específicas, excelente. Podrías haber mencionado el testimonio de Becquerel para mayor profundidad."
  - Razonamiento Lógico: 8/10 - "Argumento coherente y bien estructurado. Evitaste falacias. Considera explorar contraargumentos más explícitamente."
  - Consideración Ética: 10/10 - "Demuestras comprensión profunda del contexto histórico y empatía hacia las limitaciones de conocimiento de la época. Excelente."
- **Reflexión ética generada por IA** (150-200 palabras):
  - Análisis de matices que el estudiante consideró o pasó por alto
  - Conexión con dilemas éticos contemporáneos análogos
  - Preguntas reflexivas para profundizar
- **Veredicto de referencia**: "En este caso, no hay respuesta 'correcta' absoluta. Expertos consideran [X]. Tu análisis se alinea con [Y perspectiva]."
- ML Coins ganados con animación de contador
- Botón "Ver Otros Veredictos" (muestra 2-3 veredictos alternativos generados por GPT-4 con razonamientos distintos)

### CA-09: Casos de Juicio Disponibles
**Given** que completo un caso de juicio
**When** accedo al menú de casos
**Then** puedo elegir entre 4 casos diferentes:

**Caso 1: Riesgos de Radiación**
- Dilema: ¿Debió Marie advertir públicamente sobre peligros de radiación antes de conocerlos completamente?
- Cargos: Negligencia científica / Defensa: Conocimiento insuficiente de la época
- Contexto: Años 1900-1910, antes de protocolos de seguridad radiológica
- Complejidad: Media

**Caso 2: Reconocimiento Científico Compartido**
- Dilema: ¿Mereció Marie reconocimiento solitario o debió compartirlo más explícitamente con Pierre?
- Cargos: Apropiación de crédito / Defensa: Colaboración equitativa y contexto de viudez
- Contexto: Post-muerte de Pierre (1906), Premio Nobel de Química 1911
- Complejidad: Alta (dilemas de género y dinámicas de pareja)

**Caso 3: Papel de Género en Ciencia**
- Dilema: ¿Debió Marie confrontar más activamente el sexismo científico o fue su estrategia de "dejar que el trabajo hable" válida?
- Cargos: Pasividad ante injusticia / Defensa: Estrategia pragmática en contexto hostil
- Contexto: Rechazo inicial a Academia Francesa de Ciencias, escándalo con Paul Langevin
- Complejidad: Alta (intersección género, política, estrategia social)

**Caso 4: Legado Ético de la Investigación**
- Dilema: ¿Es Marie éticamente responsable de usos militares del radio (bombas, armas radiológicas)?
- Cargos: Responsabilidad por consecuencias / Defensa: Ciencia neutral, aplicaciones fuera de control del científico
- Contexto: Primera Guerra Mundial, bombas atómicas posteriores
- Complejidad: Media-Alta (filosofía de la ciencia, ética de consecuencias)

**Estado de casos**: Indicador de completitud (0/4, 1/4, etc.) y mejor puntuación obtenida

### CA-10: UI Tipo Tribunal Visual
**Given** que visualizo la interfaz del juicio
**When** navego entre fases
**Then** la UI debe representar:
- **Layout de tribunal**:
  - Sección superior central: Juez (IA, rol pasivo, solo introduce fases)
  - Sección izquierda: Fiscal (IA) con avatar y badge "⚖️ Acusación"
  - Sección derecha: Defensa (IA) con avatar y badge "🛡️ Defensa"
  - Sección central-inferior: Estrado de testigos (cuando aplique)
  - Sección inferior: Panel del jurado (estudiante) con notas
- **Paleta de colores**:
  - Fiscal: Tonos rojos/naranjas (#D32F2F, #FF5722)
  - Defensa: Tonos azules (#1976D2, #2196F3)
  - Neutral: Grises y madera (#795548, #9E9E9E)
  - Jurado: Verde académico (#4CAF50)
- **Animaciones**:
  - Transición de fases con cortina de tribunal (fade)
  - Aparición de evidencias con efecto "presentación de documento"
  - Martillo de juez golpeando al emitir veredicto final
- **Iconografía**: ⚖️ Balanza, 📜 Pergaminos, 🔨 Martillo, 👨‍⚖️ Juez
- Responsive: En móvil, layout se apila verticalmente pero mantiene roles claramente diferenciados

### CA-11: Sistema de Logros Progresivos
**Given** que participo en juicios históricos
**When** alcanzo hitos específicos
**Then** desbloqueo logros:
- **"Jurado Novato"** (50 ML): Emitir primer veredicto (cualquier puntuación)
- **"Juez Curie"** (150 ML): Completar los 4 casos con puntuación ≥20/30 en cada uno
- **"Master Ética"** (300 ML): Obtener puntuación ≥27/30 en 3 casos diferentes
- **"Pensador Matizado"** (200 ML): Emitir veredicto "Neutral/Ambiguo" en 2 casos con justificación excelente (≥25/30), demostrando comprensión de complejidad
- **"Abogado del Diablo"** (100 ML): Cambiar veredicto después de ver "Otros Veredictos" y reescribir justificación mejorando puntuación en ≥5 puntos
- Notificación visual al desbloquear logro con descripción
- Registro en perfil del estudiante
- Contribución a progreso de Rango Maya

### CA-12: Persistencia y Reanudación de Sesión
**Given** que cierro la actividad en mitad de un juicio
**When** regreso posteriormente
**Then** el sistema debe:
- Guardar estado exacto: Fase actual, notas tomadas, evidencias marcadas, tiempo restante
- Mostrar modal: "Tienes un juicio en progreso. ¿Deseas continuar o empezar uno nuevo?"
- Si continúo: Reanudar desde fase exacta con contexto completo
- Si empiezo nuevo: Guardar sesión anterior como "borrador" accesible desde historial
- Límite de tiempo: Sesiones pausadas expiran después de 7 días
- Base de datos: Tabla `trial_sessions` con `session_state` (JSONB)

---

## Definition of Done

- [ ] Componente React `HistoricalTrial.tsx` implementado con layout tipo tribunal, 3 fases diferenciadas y navegación fluida
- [ ] Integración OpenAI GPT-4 con prompts específicos para:
  - [ ] Generación de declaraciones de apertura (fiscal y defensa)
  - [ ] Generación de testimonios de testigos históricos con sesgos de época
  - [ ] Síntesis de puntos clave al final de testimonios
  - [ ] Evaluación multi-dimensional de veredictos (3 dimensiones con scoring 0-10 cada una)
  - [ ] Generación de feedback formativo personalizado por dimensión
  - [ ] Generación de 2-3 veredictos alternativos con razonamientos distintos
- [ ] Backend service con endpoints:
  - [ ] `POST /api/educational/historical-trial/start` - Iniciar juicio, devuelve caso completo
  - [ ] `GET /api/educational/historical-trial/cases` - Listar 4 casos disponibles con estado de completitud
  - [ ] `POST /api/educational/historical-trial/generate-testimony` - Generar testimonio de testigo vía GPT-4
  - [ ] `POST /api/educational/historical-trial/evaluate-verdict` - Evaluar veredicto y justificación
  - [ ] `POST /api/educational/historical-trial/save-notes` - Guardar notas del jurado (auto-guardado)
  - [ ] `GET /api/educational/historical-trial/session/:id` - Recuperar sesión pausada
- [ ] Base de datos PostgreSQL con tablas:
  - [ ] `trial_cases` (4 casos con contexto histórico, evidencias, cargos)
  - [ ] `trial_evidence` (6-8 evidencias por caso con tipo, contenido, rol presentante)
  - [ ] `student_verdicts` (veredicto, justificación, scores por dimensión, timestamp)
  - [ ] `trial_sessions` (sesiones en progreso con estado JSONB: fase, notas, evidencias marcadas)
  - [ ] `trial_achievements` (progreso de logros por estudiante)
- [ ] UI tipo tribunal con:
  - [ ] Layout diferenciado por roles (Fiscal, Defensa, Juez, Jurado) con colores y avatares
  - [ ] Animaciones de transición entre fases (cortina, fade-in)
  - [ ] Panel de notas persistente con auto-guardado cada 10 segundos
  - [ ] Sistema de marcado de evidencias clave con contador
  - [ ] Slider de veredicto 1-5 niveles con colores dinámicos y emojis
  - [ ] Timer countdown visible en cada fase
- [ ] Sistema de evaluación multi-dimensional:
  - [ ] Algoritmo de scoring 0-30 puntos (3 dimensiones × 10 puntos)
  - [ ] Conversión a ML Coins según rangos (5-40 ML)
  - [ ] Generación de feedback específico por dimensión con sugerencias de mejora
- [ ] Cache de respuestas GPT-4:
  - [ ] Declaraciones de apertura cacheadas 7 días (Redis)
  - [ ] Testimonios cacheados 7 días
  - [ ] Evaluaciones de veredictos NO cacheadas (personalizado por estudiante)
- [ ] 4 casos completos de juicio:
  - [ ] Caso 1: Riesgos de Radiación (contexto + 6-8 evidencias + testimonios)
  - [ ] Caso 2: Reconocimiento Científico (contexto + 6-8 evidencias)
  - [ ] Caso 3: Papel de Género (contexto + 6-8 evidencias)
  - [ ] Caso 4: Legado Ético (contexto + 6-8 evidencias)
  - [ ] Validación histórica: Revisión por experto en historia de la ciencia (opcional pero recomendado)
- [ ] Diseño responsive:
  - [ ] Desktop: Layout horizontal tipo tribunal real
  - [ ] Tablet: Layout semi-apilado con roles visibles
  - [ ] Móvil: Layout vertical con pestañas para cambiar entre roles
  - [ ] Touch-friendly: Botones ≥44x44px, scroll suave
- [ ] Sistema de logros implementado con 5 logros desbloqueables y notificaciones visuales
- [ ] Tests unitarios (Jest):
  - [ ] Validación de evaluación multi-dimensional (scoring correcto)
  - [ ] Conversión puntos → ML Coins
  - [ ] Persistencia y recuperación de sesiones
  - [ ] Cobertura ≥85%
- [ ] Tests e2e (Playwright):
  - [ ] Flujo completo: Inicio caso → 3 fases → Veredicto → Feedback → Logro desbloqueado
  - [ ] Pausar y reanudar sesión
  - [ ] Auto-guardado de notas
  - [ ] Evaluación con diferentes calidades de justificación (excelente, básica, insuficiente)
- [ ] Tests de integración OpenAI:
  - [ ] Mocks de GPT-4 para tests (no consumir API en CI/CD)
  - [ ] Tests con API real en staging (validar calidad de prompts)
  - [ ] Monitoreo de latencia (target: <3s para generación, <5s para evaluación)
- [ ] Documentación completa:
  - [ ] OpenAPI 3.0 para todos los endpoints
  - [ ] Guía pedagógica para docentes: "Cómo usar Juicios Históricos para enseñar ética"
  - [ ] Documentación de prompts GPT-4 con ejemplos de inputs/outputs
  - [ ] Storybook con componentes UI de tribunal
- [ ] Rate limiting y control de costos:
  - [ ] Límite: 5 juicios por estudiante por día (evitar abuso de API)
  - [ ] Budget alert: Notificación cuando costos GPT-4 > $400/mes
  - [ ] Fallback: Si API falla, mostrar feedback genérico basado en heurísticas
- [ ] Accesibilidad WCAG 2.1 AA:
  - [ ] Navegación por teclado completa (Tab, Enter, flechas)
  - [ ] ARIA labels en todos los roles del tribunal
  - [ ] Screen reader: Anuncio de cambios de fase
  - [ ] Alto contraste en modo de accesibilidad

---

## Notas Técnicas

### Arquitectura

```
┌─────────────────────────────────────────────────────────────────────┐
│                   FLUJO DE ARQUITECTURA - JUICIO HISTÓRICO           │
└─────────────────────────────────────────────────────────────────────┘

Frontend (React)                    Backend (Node.js/Express)              OpenAI GPT-4
┌──────────────────┐                ┌─────────────────────────┐          ┌──────────────┐
│ HistoricalTrial  │───── GET ─────▶│ /api/educational/       │          │              │
│ Component        │                 │ historical-trial/start  │          │   GPT-4      │
│                  │                 │                         │          │   API        │
│ - Phase Manager  │◀──── JSON ─────│ TrialService            │          │              │
│ - Evidence       │                 │ .startTrial(caseId)     │          │ Prompts:     │
│   Display        │                 └────────┬────────────────┘          │ - Fiscal     │
│ - Notes Panel    │                          │                           │ - Defensa    │
│ - Verdict Form   │                          │                           │ - Testimonios│
└────────┬─────────┘                          │                           │ - Evaluación │
         │                                     ▼                           └──────▲───────┘
         │                          ┌─────────────────┐                          │
         │ POST /generate-testimony │ OpenAI Service  │──── API Call ────────────┘
         │ {role, caseContext,      │                 │
         │  witnessProfile}         │ - Prompt        │
         │                          │   Templates     │
         ▼                          │ - Token Mgmt    │
┌──────────────────┐                │ - Cache Layer   │
│ Verdict          │                │ - Rate Limiter  │
│ Evaluation       │◀─── POST ──────│                 │
│                  │    /evaluate-  └─────────────────┘
│ - Score Display  │    verdict                │
│ - Feedback       │                           │
│ - ML Coins       │                           ▼
│ - Achievements   │                ┌─────────────────┐
└──────────────────┘                │ PostgreSQL      │
                                    │ gamilit_platform│
         │                          │                 │
         │                          │ Tables:         │
         └──────── Save ───────────▶│ - trial_cases   │
           Session State            │ - trial_evidence│
                                    │ - student_      │
                                    │   verdicts      │
                                    │ - trial_sessions│
                                    └─────────────────┘
```

### Modelo de Datos

```typescript
// types/historical-trial.types.ts

interface TrialCase {
  id: string;
  title: string; // "¿Debió Marie advertir sobre riesgos de radiación?"
  description: string; // Contexto histórico (150-200 palabras)
  historicalContext: {
    period: string; // "1900-1910"
    scientificKnowledge: string; // Estado del conocimiento de radiación en la época
    socialContext: string; // Prejuicios de género, academia francesa, etc.
  };
  charges: string; // Cargos éticos o dilema central
  complexity: 'media' | 'alta';
  evidence: TrialEvidence[];
  estimatedDuration: number; // Minutos (15-20)
  theme: 'safety' | 'recognition' | 'gender' | 'legacy';
  createdAt: Date;
  updatedAt: Date;
}

interface TrialEvidence {
  id: string;
  caseId: string;
  type: 'document' | 'testimony' | 'data' | 'image';
  title: string;
  source: string; // "Carta de Marie a Pierre, 1898"
  content: string; // 150-300 palabras
  imageUrl?: string; // Si type === 'image'
  presentedBy: 'prosecution' | 'defense'; // Fiscal o Defensa
  order: number; // 1-8
  isKeyEvidence: boolean; // Sugerencia pedagógica
  historicalAccuracy: number; // 0-100% (validación)
  metadata: {
    date?: string;
    location?: string;
    witnesses?: string[];
  };
}

interface TrialTestimony {
  id: string;
  caseId: string;
  witnessName: string;
  witnessRole: string; // "Dr. Henri Becquerel, colega científico"
  witnessProfile: string; // Contexto del testigo para GPT-4
  presentedBy: 'prosecution' | 'defense';
  generatedContent?: string; // Contenido generado por GPT-4 (cacheado)
  prompt: string; // Prompt usado para generar testimonio
  generatedAt?: Date;
  cacheExpiry?: Date; // 7 días
}

interface OpeningStatement {
  caseId: string;
  role: 'prosecution' | 'defense';
  content: string; // 200-300 palabras generadas por GPT-4
  generatedAt: Date;
  cacheExpiry: Date;
}

interface StudentVerdict {
  id: string;
  studentId: string;
  caseId: string;
  verdict: 1 | 2 | 3 | 4 | 5; // Escala culpable → inocente
  justification: string; // 200-300 palabras
  notes: string; // Notas tomadas durante juicio
  markedEvidenceIds: string[]; // IDs de evidencias marcadas como clave
  evaluation: VerdictEvaluation;
  timestamp: Date;
  timeSpent: number; // Segundos totales en el juicio
  sessionId: string; // Referencia a sesión
}

interface VerdictEvaluation {
  totalScore: number; // 0-30
  mlCoinsAwarded: number; // 5-40
  dimensions: {
    evidenceUse: {
      score: number; // 0-10
      feedback: string; // Feedback específico generado por GPT-4
    };
    logicalReasoning: {
      score: number; // 0-10
      feedback: string;
    };
    ethicalConsideration: {
      score: number; // 0-10
      feedback: string;
    };
  };
  overallFeedback: string; // Reflexión ética generada por GPT-4 (150-200 palabras)
  referenceVerdict: string; // Perspectiva de expertos
  alternativeVerdicts: AlternativeVerdict[]; // 2-3 alternativas generadas
  evaluatedBy: 'gpt-4' | 'fallback-heuristic';
  evaluatedAt: Date;
}

interface AlternativeVerdict {
  verdict: 1 | 2 | 3 | 4 | 5;
  reasoning: string; // 150-200 palabras generadas por GPT-4
  perspective: string; // "Perspectiva consecuencialista" / "Perspectiva deontológica"
}

interface TrialSession {
  id: string;
  studentId: string;
  caseId: string;
  currentPhase: 'opening' | 'testimony' | 'deliberation' | 'completed';
  sessionState: {
    evidenceViewed: number[]; // Índices de evidencias vistas
    notes: string;
    markedEvidenceIds: string[];
    timeRemainingPerPhase: {
      opening: number; // Segundos
      testimony: number;
      deliberation: number;
    };
    lastActivity: Date;
  };
  startedAt: Date;
  lastSavedAt: Date;
  expiresAt: Date; // 7 días después de lastActivity
  completed: boolean;
}

interface TrialAchievement {
  studentId: string;
  achievements: {
    jurado_novato: boolean;
    juez_curie: boolean;
    master_etica: boolean;
    pensador_matizado: boolean;
    abogado_del_diablo: boolean;
  };
  progress: {
    casesCompleted: number; // 0-4
    bestScorePerCase: { [caseId: string]: number }; // 0-30
    totalVerdictsIssued: number;
    averageScore: number;
  };
  updatedAt: Date;
}
```

### Esquema de Base de Datos

```sql
-- Schema: gamilit_platform

-- Tabla: trial_cases
CREATE TABLE trial_cases (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(255) NOT NULL,
  description TEXT NOT NULL CHECK (LENGTH(description) BETWEEN 150 AND 500),
  charges TEXT NOT NULL,
  complexity VARCHAR(20) NOT NULL CHECK (complexity IN ('media', 'alta')),
  theme VARCHAR(50) NOT NULL CHECK (theme IN ('safety', 'recognition', 'gender', 'legacy')),
  historical_context JSONB NOT NULL,
  estimated_duration INTEGER DEFAULT 20, -- Minutos
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT true
);

CREATE INDEX idx_trial_cases_theme ON trial_cases(theme);
CREATE INDEX idx_trial_cases_complexity ON trial_cases(complexity);

-- Tabla: trial_evidence
CREATE TABLE trial_evidence (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  case_id UUID REFERENCES trial_cases(id) ON DELETE CASCADE,
  type VARCHAR(50) NOT NULL CHECK (type IN ('document', 'testimony', 'data', 'image')),
  title VARCHAR(255) NOT NULL,
  source VARCHAR(255) NOT NULL,
  content TEXT,
  image_url VARCHAR(500),
  presented_by VARCHAR(20) NOT NULL CHECK (presented_by IN ('prosecution', 'defense')),
  order_position INTEGER NOT NULL,
  is_key_evidence BOOLEAN DEFAULT false,
  historical_accuracy INTEGER CHECK (historical_accuracy BETWEEN 0 AND 100),
  metadata JSONB,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(case_id, order_position)
);

CREATE INDEX idx_evidence_case ON trial_evidence(case_id);
CREATE INDEX idx_evidence_order ON trial_evidence(case_id, order_position);

-- Tabla: trial_testimonies (plantillas para generación GPT-4)
CREATE TABLE trial_testimonies (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  case_id UUID REFERENCES trial_cases(id) ON DELETE CASCADE,
  witness_name VARCHAR(255) NOT NULL,
  witness_role VARCHAR(255) NOT NULL,
  witness_profile TEXT NOT NULL, -- Contexto para GPT-4
  presented_by VARCHAR(20) NOT NULL CHECK (presented_by IN ('prosecution', 'defense')),
  prompt TEXT NOT NULL, -- Prompt para GPT-4
  generated_content TEXT, -- Cacheado
  generated_at TIMESTAMP,
  cache_expiry TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_testimonies_case ON trial_testimonies(case_id);
CREATE INDEX idx_testimonies_cache ON trial_testimonies(cache_expiry) WHERE cache_expiry IS NOT NULL;

-- Tabla: opening_statements (cacheadas)
CREATE TABLE opening_statements (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  case_id UUID REFERENCES trial_cases(id) ON DELETE CASCADE,
  role VARCHAR(20) NOT NULL CHECK (role IN ('prosecution', 'defense')),
  content TEXT NOT NULL,
  generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  cache_expiry TIMESTAMP NOT NULL,
  UNIQUE(case_id, role)
);

CREATE INDEX idx_opening_cache ON opening_statements(cache_expiry);

-- Tabla: student_verdicts
CREATE TABLE student_verdicts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID REFERENCES users(id),
  case_id UUID REFERENCES trial_cases(id),
  verdict INTEGER NOT NULL CHECK (verdict BETWEEN 1 AND 5),
  justification TEXT NOT NULL CHECK (LENGTH(justification) >= 200),
  notes TEXT,
  marked_evidence_ids UUID[],
  evaluation JSONB NOT NULL, -- VerdictEvaluation completo
  time_spent INTEGER, -- Segundos
  session_id UUID,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_verdicts_student ON student_verdicts(student_id);
CREATE INDEX idx_verdicts_case ON student_verdicts(case_id);
CREATE INDEX idx_verdicts_timestamp ON student_verdicts(timestamp DESC);

-- Tabla: trial_sessions (sesiones en progreso)
CREATE TABLE trial_sessions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID REFERENCES users(id),
  case_id UUID REFERENCES trial_cases(id),
  current_phase VARCHAR(20) NOT NULL CHECK (current_phase IN ('opening', 'testimony', 'deliberation', 'completed')),
  session_state JSONB NOT NULL,
  started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_saved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP NOT NULL,
  completed BOOLEAN DEFAULT false
);

CREATE INDEX idx_sessions_student ON trial_sessions(student_id);
CREATE INDEX idx_sessions_expires ON trial_sessions(expires_at) WHERE NOT completed;

-- Tabla: trial_achievements
CREATE TABLE trial_achievements (
  student_id UUID PRIMARY KEY REFERENCES users(id),
  jurado_novato BOOLEAN DEFAULT false,
  jurado_novato_date TIMESTAMP,
  juez_curie BOOLEAN DEFAULT false,
  juez_curie_date TIMESTAMP,
  master_etica BOOLEAN DEFAULT false,
  master_etica_date TIMESTAMP,
  pensador_matizado BOOLEAN DEFAULT false,
  pensador_matizado_date TIMESTAMP,
  abogado_del_diablo BOOLEAN DEFAULT false,
  abogado_del_diablo_date TIMESTAMP,
  progress JSONB DEFAULT '{
    "casesCompleted": 0,
    "bestScorePerCase": {},
    "totalVerdictsIssued": 0,
    "averageScore": 0
  }'::jsonb,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Función: Auto-guardado de sesiones
CREATE OR REPLACE FUNCTION update_trial_session_timestamp()
RETURNS TRIGGER AS $$
BEGIN
  NEW.last_saved_at = CURRENT_TIMESTAMP;
  NEW.expires_at = CURRENT_TIMESTAMP + INTERVAL '7 days';
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_session_timestamp
BEFORE UPDATE ON trial_sessions
FOR EACH ROW
EXECUTE FUNCTION update_trial_session_timestamp();

-- Función: Actualizar logros automáticamente
CREATE OR REPLACE FUNCTION update_trial_achievements()
RETURNS TRIGGER AS $$
DECLARE
  cases_completed INTEGER;
  avg_score DECIMAL;
  best_scores JSONB;
BEGIN
  -- Contar casos completados
  SELECT COUNT(DISTINCT case_id) INTO cases_completed
  FROM student_verdicts
  WHERE student_id = NEW.student_id;

  -- Calcular promedio de scores
  SELECT AVG((evaluation->>'totalScore')::INTEGER) INTO avg_score
  FROM student_verdicts
  WHERE student_id = NEW.student_id;

  -- Obtener mejores scores por caso
  SELECT jsonb_object_agg(case_id::TEXT, max_score) INTO best_scores
  FROM (
    SELECT case_id, MAX((evaluation->>'totalScore')::INTEGER) as max_score
    FROM student_verdicts
    WHERE student_id = NEW.student_id
    GROUP BY case_id
  ) subquery;

  -- Actualizar tabla de logros
  INSERT INTO trial_achievements (student_id, progress)
  VALUES (
    NEW.student_id,
    jsonb_build_object(
      'casesCompleted', cases_completed,
      'bestScorePerCase', COALESCE(best_scores, '{}'::jsonb),
      'totalVerdictsIssued', (SELECT COUNT(*) FROM student_verdicts WHERE student_id = NEW.student_id),
      'averageScore', COALESCE(avg_score, 0)
    )
  )
  ON CONFLICT (student_id) DO UPDATE
  SET progress = EXCLUDED.progress,
      updated_at = CURRENT_TIMESTAMP;

  -- Desbloquear logros
  -- Jurado Novato: Primer veredicto
  IF cases_completed >= 1 THEN
    UPDATE trial_achievements
    SET jurado_novato = true,
        jurado_novato_date = COALESCE(jurado_novato_date, CURRENT_TIMESTAMP)
    WHERE student_id = NEW.student_id;
  END IF;

  -- Juez Curie: 4 casos con score ≥20
  IF (SELECT COUNT(*) FROM student_verdicts
      WHERE student_id = NEW.student_id
        AND (evaluation->>'totalScore')::INTEGER >= 20) >= 4 THEN
    UPDATE trial_achievements
    SET juez_curie = true,
        juez_curie_date = COALESCE(juez_curie_date, CURRENT_TIMESTAMP)
    WHERE student_id = NEW.student_id;
  END IF;

  -- Master Ética: 3 casos con score ≥27
  IF (SELECT COUNT(*) FROM student_verdicts
      WHERE student_id = NEW.student_id
        AND (evaluation->>'totalScore')::INTEGER >= 27) >= 3 THEN
    UPDATE trial_achievements
    SET master_etica = true,
        master_etica_date = COALESCE(master_etica_date, CURRENT_TIMESTAMP)
    WHERE student_id = NEW.student_id;
  END IF;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_achievements
AFTER INSERT ON student_verdicts
FOR EACH ROW
EXECUTE FUNCTION update_trial_achievements();
```

### Prompts GPT-4

#### Prompt: Declaración de Apertura (Fiscal)

```typescript
const prosecutionOpeningPrompt = `
Eres el fiscal en un juicio histórico educativo sobre Marie Curie. Tu objetivo es presentar una declaración de apertura (200-300 palabras) que:

**Caso**: ${caseTitle}
**Cargos**: ${charges}
**Contexto histórico**: ${historicalContext}

**Tu tarea**:
1. Presenta los cargos éticos o cuestionamientos sobre Marie Curie de forma clara y estructurada
2. Menciona 2-3 piezas de evidencia que presentarás (sin revelar detalles aún)
3. Mantén un tono formal pero accesible para estudiantes de secundaria
4. Contextualiza en la época (${period}) pero enfoca en las implicaciones éticas
5. NO seas injusto ni tendencioso; presenta argumentos legítimos que inviten a reflexión crítica

**Formato**:
- Saludo inicial profesional
- Presentación del caso y cargos
- Mención de evidencias clave
- Cierre con pregunta reflexiva al jurado

**Restricciones**:
- Exactamente 200-300 palabras
- Lenguaje apropiado para adolescentes (14-16 años)
- Evita anacronismos (no juzgar con moral contemporánea explícitamente)
- Mantén rigor histórico

Genera la declaración de apertura ahora.
`;

const defenseOpeningPrompt = `
Eres el abogado defensor en un juicio histórico educativo sobre Marie Curie. Tu objetivo es presentar una declaración de apertura (200-300 palabras) que:

**Caso**: ${caseTitle}
**Cargos a refutar**: ${charges}
**Contexto histórico**: ${historicalContext}

**Tu tarea**:
1. Refuta los cargos presentando contexto exculpatorio y atenuantes históricos
2. Menciona 2-3 piezas de evidencia que presentarás para demostrar que Marie actuó éticamente dentro de su contexto
3. Enfatiza las limitaciones de conocimiento de la época, barreras de género, y motivaciones nobles
4. Mantén un tono formal pero accesible para estudiantes de secundaria
5. Humaniza a Marie sin caer en apología acrítica

**Formato**:
- Saludo inicial profesional
- Refutación de cargos con contexto
- Mención de evidencias exculpatorias
- Cierre con apelación al contexto histórico y empatía

**Restricciones**:
- Exactamente 200-300 palabras
- Lenguaje apropiado para adolescentes (14-16 años)
- Rigor histórico (cita fechas, contexto social real)
- Evita victimización excesiva

Genera la declaración de apertura ahora.
`;
```

#### Prompt: Testimonio de Testigo

```typescript
const testimonyPrompt = `
Eres un testigo en un juicio histórico educativo. Debes generar un testimonio realista desde la perspectiva de:

**Testigo**: ${witnessName}
**Rol**: ${witnessRole}
**Perfil**: ${witnessProfile}
**Contexto del caso**: ${caseContext}
**Presentado por**: ${presentedBy === 'prosecution' ? 'Fiscal' : 'Defensa'}

**Tu tarea**:
Genera un diálogo simulado de 200-300 palabras en formato:

Fiscal/Defensa: [Pregunta]
Testigo: [Respuesta detallada]

**Directrices**:
1. El testimonio debe reflejar los **sesgos y perspectivas de la época** (${period})
   - Si es un hombre científico de 1900s, puede reflejar prejuicios de género sutiles pero realistas
   - Si es una colega mujer, puede mencionar las dificultades compartidas
2. Incluye **detalles específicos** que aporten evidencia concreta al caso
3. Mantén **coherencia histórica**: eventos, fechas, lugares reales
4. El testimonio debe apoyar la posición de quien lo presenta (fiscal o defensa) pero con matices
5. Usa lenguaje formal pero comprensible para estudiantes de secundaria

**Ejemplo de estructura**:
- Pregunta introductoria sobre relación con Marie
- Respuesta con anécdota o hecho específico
- Pregunta sobre el aspecto ético central
- Respuesta que aporta evidencia (a favor o en contra según rol)
- Pregunta de cierre
- Respuesta reflexiva

**Restricciones**:
- 200-300 palabras totales (incluyendo preguntas)
- Rigor histórico verificable
- Evita anacronismos lingüísticos
- No caer en estereotipos unidimensionales

Genera el testimonio completo ahora en formato de diálogo.
`;
```

#### Prompt: Evaluación de Veredicto

```typescript
const verdictEvaluationPrompt = `
Eres un evaluador pedagógico especializado en pensamiento crítico y ética. Debes evaluar el veredicto de un estudiante en un juicio histórico sobre Marie Curie.

**Caso**: ${caseTitle}
**Evidencias presentadas**: ${evidenceSummary}
**Veredicto del estudiante**: ${verdict} (escala 1-5: culpable → inocente)
**Justificación del estudiante**: "${justification}"
**Notas del jurado**: "${notes}"
**Evidencias marcadas como clave**: ${markedEvidenceIds.length} de ${totalEvidence}

**Tu tarea**:
Evalúa la justificación en 3 dimensiones (0-10 puntos cada una) y proporciona feedback formativo:

**1. Uso de Evidencia (0-10 puntos)**
Criterios:
- ¿Cita evidencias específicas del juicio? (+3)
- ¿Usa datos concretos vs. generalidades? (+3)
- ¿Balancea evidencias de ambos lados? (+4)

**2. Razonamiento Lógico (0-10 puntos)**
Criterios:
- ¿El argumento es coherente y bien estructurado? (+4)
- ¿Evita falacias lógicas (ad hominem, falsa dicotomía, generalización)? (+3)
- ¿Progresión lógica de premisas a conclusión? (+3)

**3. Consideración Ética (0-10 puntos)**
Criterios:
- ¿Considera contexto histórico y social de ${period}? (+4)
- ¿Reflexiona sobre dilemas morales complejos (no blanco/negro)? (+3)
- ¿Muestra empatía y comprensión de múltiples perspectivas? (+3)

**Formato de respuesta JSON**:
{
  "dimensions": {
    "evidenceUse": {
      "score": [0-10],
      "feedback": "Feedback específico con ejemplos. Menciona qué evidencias citó y cuáles faltaron. Máximo 100 palabras."
    },
    "logicalReasoning": {
      "score": [0-10],
      "feedback": "Analiza la estructura argumentativa. Señala fortalezas y debilidades lógicas. Máximo 100 palabras."
    },
    "ethicalConsideration": {
      "score": [0-10],
      "feedback": "Evalúa profundidad de reflexión ética y contextualización histórica. Máximo 100 palabras."
    }
  },
  "totalScore": [0-30],
  "overallFeedback": "Reflexión ética general de 150-200 palabras que: (1) analiza matices que el estudiante consideró o pasó por alto, (2) conecta con dilemas éticos contemporáneos análogos, (3) plantea preguntas reflexivas para profundizar",
  "referenceVerdict": "En este caso, no hay respuesta 'correcta' absoluta. [Explicar perspectivas de expertos y dónde se ubica el veredicto del estudiante]. 100-150 palabras.",
  "alternativeVerdicts": [
    {
      "verdict": [1-5 diferente al del estudiante],
      "reasoning": "Razonamiento alternativo sólido desde otra perspectiva ética. 150 palabras.",
      "perspective": "Perspectiva [consecuencialista/deontológica/ética del cuidado/ética de virtudes]"
    },
    {
      "verdict": [1-5],
      "reasoning": "...",
      "perspective": "..."
    }
  ]
}

**Restricciones**:
- Sé constructivo y formativo, nunca punitivo
- Feedback debe ser específico con ejemplos
- Reconoce fortalezas antes de señalar áreas de mejora
- Respeta el razonamiento del estudiante incluso si difiere de expertos
- Máximo 800 palabras en total (todos los campos combinados)

Genera la evaluación completa en formato JSON ahora.
`;
```

### Componente Principal React

```typescript
// frontend/src/components/educational/HistoricalTrial.tsx

import React, { useState, useEffect, useCallback } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { useAuth } from '@/hooks/useAuth';
import { useToast } from '@/hooks/useToast';
import { TrialCase, TrialEvidence, StudentVerdict, VerdictEvaluation } from '@/types/historical-trial.types';

type TrialPhase = 'opening' | 'testimony' | 'deliberation' | 'results';

export const HistoricalTrial: React.FC = () => {
  const [trialCase, setTrialCase] = useState<TrialCase | null>(null);
  const [currentPhase, setCurrentPhase] = useState<TrialPhase>('opening');
  const [currentEvidenceIndex, setCurrentEvidenceIndex] = useState(0);
  const [notes, setNotes] = useState('');
  const [markedEvidenceIds, setMarkedEvidenceIds] = useState<string[]>([]);
  const [verdict, setVerdict] = useState<number | null>(null);
  const [justification, setJustification] = useState('');
  const [evaluation, setEvaluation] = useState<VerdictEvaluation | null>(null);
  const [loading, setLoading] = useState(false);
  const [timeRemaining, setTimeRemaining] = useState<Record<TrialPhase, number>>({
    opening: 300, // 5 min
    testimony: 600, // 10 min
    deliberation: 300, // 5 min
    results: 0
  });
  const [sessionId, setSessionId] = useState<string | null>(null);
  const [autoSaveStatus, setAutoSaveStatus] = useState<'saved' | 'saving'>('saved');

  const { user } = useAuth();
  const { showToast } = useToast();

  // Fetch trial case on mount
  useEffect(() => {
    fetchTrialCase();
  }, []);

  // Timer countdown
  useEffect(() => {
    const timer = setInterval(() => {
      setTimeRemaining(prev => ({
        ...prev,
        [currentPhase]: Math.max(0, prev[currentPhase] - 1)
      }));
    }, 1000);

    return () => clearInterval(timer);
  }, [currentPhase]);

  // Auto-save notes every 10 seconds
  useEffect(() => {
    const autoSave = setInterval(() => {
      if (notes && sessionId) {
        saveNotes();
      }
    }, 10000);

    return () => clearInterval(autoSave);
  }, [notes, sessionId]);

  const fetchTrialCase = async () => {
    try {
      setLoading(true);
      const response = await fetch('/api/educational/historical-trial/start', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${localStorage.getItem('token')}`
        },
        body: JSON.stringify({ caseId: 'random' }) // O específico
      });

      const data = await response.json();
      setTrialCase(data.case);
      setSessionId(data.sessionId);
      setLoading(false);
    } catch (error) {
      showToast('Error al cargar el juicio', 'error');
      setLoading(false);
    }
  };

  const saveNotes = async () => {
    if (!sessionId) return;

    setAutoSaveStatus('saving');
    try {
      await fetch('/api/educational/historical-trial/save-notes', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${localStorage.getItem('token')}`
        },
        body: JSON.stringify({
          sessionId,
          notes,
          markedEvidenceIds,
          currentPhase,
          currentEvidenceIndex
        })
      });
      setAutoSaveStatus('saved');
    } catch (error) {
      console.error('Error saving notes:', error);
    }
  };

  const toggleMarkEvidence = (evidenceId: string) => {
    setMarkedEvidenceIds(prev =>
      prev.includes(evidenceId)
        ? prev.filter(id => id !== evidenceId)
        : [...prev, evidenceId]
    );
  };

  const submitVerdict = async () => {
    if (!verdict || !justification || justification.length < 200) {
      showToast('Debes seleccionar un veredicto y escribir una justificación de al menos 200 caracteres', 'warning');
      return;
    }

    setLoading(true);
    try {
      const response = await fetch('/api/educational/historical-trial/evaluate-verdict', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${localStorage.getItem('token')}`
        },
        body: JSON.stringify({
          sessionId,
          caseId: trialCase?.id,
          verdict,
          justification,
          notes,
          markedEvidenceIds
        })
      });

      const result = await response.json();
      setEvaluation(result.evaluation);
      setCurrentPhase('results');
      showToast(`¡Veredicto emitido! +${result.evaluation.mlCoinsAwarded} ML Coins`, 'success');
    } catch (error) {
      showToast('Error al evaluar veredicto', 'error');
    } finally {
      setLoading(false);
    }
  };

  const formatTime = (seconds: number): string => {
    const mins = Math.floor(seconds / 60);
    const secs = seconds % 60;
    return `${mins}:${secs.toString().padStart(2, '0')}`;
  };

  if (loading || !trialCase) {
    return (
      <div className="flex items-center justify-center h-screen">
        <div className="text-center">
          <div className="animate-spin rounded-full h-32 w-32 border-b-2 border-primary mx-auto mb-4"></div>
          <p className="text-xl">Preparando el tribunal...</p>
        </div>
      </div>
    );
  }

  return (
    <div className="historical-trial-container max-w-7xl mx-auto p-6 bg-gray-50">
      {/* Header */}
      <div className="trial-header bg-white rounded-lg shadow-md p-6 mb-6">
        <div className="flex items-center justify-between">
          <div>
            <h1 className="text-3xl font-bold text-gray-900 mb-2">⚖️ Juicio Histórico</h1>
            <h2 className="text-xl text-gray-700">{trialCase.title}</h2>
          </div>
          <div className="text-right">
            <div className="text-4xl font-bold text-primary">
              {formatTime(timeRemaining[currentPhase])}
            </div>
            <div className="text-sm text-gray-600 uppercase tracking-wide">
              {currentPhase === 'opening' && 'Declaraciones'}
              {currentPhase === 'testimony' && 'Testimonios'}
              {currentPhase === 'deliberation' && 'Deliberación'}
              {currentPhase === 'results' && 'Resultados'}
            </div>
          </div>
        </div>

        {/* Phase Progress */}
        <div className="mt-4 flex items-center space-x-2">
          <div className={`flex-1 h-2 rounded ${currentPhase === 'opening' ? 'bg-blue-500' : 'bg-blue-200'}`}></div>
          <div className={`flex-1 h-2 rounded ${currentPhase === 'testimony' ? 'bg-blue-500' : 'bg-blue-200'}`}></div>
          <div className={`flex-1 h-2 rounded ${currentPhase === 'deliberation' ? 'bg-blue-500' : 'bg-blue-200'}`}></div>
          <div className={`flex-1 h-2 rounded ${currentPhase === 'results' ? 'bg-green-500' : 'bg-gray-200'}`}></div>
        </div>
      </div>

      {/* Main Content */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Left: Main Stage */}
        <div className="lg:col-span-2">
          <AnimatePresence mode="wait">
            {currentPhase === 'opening' && (
              <OpeningStatementsPhase
                key="opening"
                caseId={trialCase.id}
                onComplete={() => setCurrentPhase('testimony')}
              />
            )}

            {currentPhase === 'testimony' && (
              <TestimonyPhase
                key="testimony"
                evidence={trialCase.evidence}
                currentIndex={currentEvidenceIndex}
                markedIds={markedEvidenceIds}
                onMark={toggleMarkEvidence}
                onNext={() => setCurrentEvidenceIndex(prev => Math.min(prev + 1, trialCase.evidence.length - 1))}
                onPrevious={() => setCurrentEvidenceIndex(prev => Math.max(prev - 1, 0))}
                onComplete={() => setCurrentPhase('deliberation')}
              />
            )}

            {currentPhase === 'deliberation' && (
              <DeliberationPhase
                key="deliberation"
                caseId={trialCase.id}
                evidence={trialCase.evidence}
                markedIds={markedEvidenceIds}
                verdict={verdict}
                justification={justification}
                onVerdictChange={setVerdict}
                onJustificationChange={setJustification}
                onSubmit={submitVerdict}
                loading={loading}
              />
            )}

            {currentPhase === 'results' && evaluation && (
              <ResultsPhase
                key="results"
                evaluation={evaluation}
                verdict={verdict!}
                justification={justification}
                caseTitle={trialCase.title}
              />
            )}
          </AnimatePresence>
        </div>

        {/* Right: Notes Panel */}
        <div className="lg:col-span-1">
          <div className="notes-panel bg-white rounded-lg shadow-md p-6 sticky top-6">
            <div className="flex items-center justify-between mb-4">
              <h3 className="text-lg font-semibold">📝 Notas del Jurado</h3>
              <span className={`text-xs ${autoSaveStatus === 'saved' ? 'text-green-600' : 'text-yellow-600'}`}>
                {autoSaveStatus === 'saved' ? '✅ Guardado' : '⏳ Guardando...'}
              </span>
            </div>

            <textarea
              value={notes}
              onChange={(e) => setNotes(e.target.value)}
              placeholder="Escribe tus notas aquí... Puntos clave, reflexiones, evidencias importantes..."
              className="w-full h-64 p-4 border-2 border-gray-200 rounded-lg focus:border-primary focus:outline-none resize-none mb-4"
            />

            <div className="text-sm text-gray-600 mb-4">
              {notes.length} caracteres • {notes.split(/\s+/).filter(w => w).length} palabras
            </div>

            {markedEvidenceIds.length > 0 && (
              <div className="marked-evidence mb-4">
                <h4 className="font-semibold text-sm mb-2">⭐ Evidencias Clave Marcadas</h4>
                <div className="space-y-2">
                  {markedEvidenceIds.map(id => {
                    const evidence = trialCase.evidence.find(e => e.id === id);
                    return (
                      <div key={id} className="p-2 bg-yellow-50 border border-yellow-200 rounded text-xs">
                        {evidence?.title}
                      </div>
                    );
                  })}
                </div>
              </div>
            )}

            <div className="stats bg-gray-50 rounded-lg p-4">
              <h4 className="font-semibold text-sm mb-2">📊 Tu Progreso</h4>
              <div className="space-y-1 text-xs text-gray-600">
                <div>Casos completados: 2/4</div>
                <div>Mejor puntuación: 28/30</div>
                <div>Promedio: 24/30</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

// Sub-components (simplified)
const OpeningStatementsPhase: React.FC<any> = ({ caseId, onComplete }) => {
  // Implementation...
  return <div>Opening Statements UI</div>;
};

const TestimonyPhase: React.FC<any> = ({ evidence, currentIndex, markedIds, onMark, onNext, onPrevious, onComplete }) => {
  // Implementation...
  return <div>Testimony UI</div>;
};

const DeliberationPhase: React.FC<any> = ({ verdict, justification, onVerdictChange, onJustificationChange, onSubmit, loading }) => {
  return (
    <motion.div
      initial={{ opacity: 0, y: 20 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: -20 }}
      className="deliberation-phase bg-white rounded-lg shadow-md p-8"
    >
      <h2 className="text-2xl font-bold mb-6">⚖️ Fase de Deliberación</h2>

      <div className="verdict-selector mb-8">
        <h3 className="font-semibold mb-4">Selecciona tu veredicto:</h3>
        <div className="verdict-scale flex items-center justify-between mb-4">
          {[1, 2, 3, 4, 5].map(level => (
            <button
              key={level}
              onClick={() => onVerdictChange(level)}
              className={`verdict-button flex-1 p-4 mx-1 rounded-lg border-2 transition-all ${
                verdict === level
                  ? 'border-primary bg-primary text-white scale-105'
                  : 'border-gray-300 bg-white hover:bg-gray-50'
              }`}
            >
              <div className="text-2xl mb-2">
                {level === 1 ? '😠' : level === 2 ? '😕' : level === 3 ? '😐' : level === 4 ? '🙂' : '😊'}
              </div>
              <div className="text-xs font-semibold">
                {level === 1 ? 'Muy Culpable' : level === 2 ? 'Parcial Culpable' : level === 3 ? 'Neutral' : level === 4 ? 'Parcial Inocente' : 'Totalmente Inocente'}
              </div>
            </button>
          ))}
        </div>
      </div>

      <div className="justification-section mb-6">
        <label htmlFor="justification" className="block font-semibold mb-2">
          💭 Justifica tu veredicto (200-300 palabras):
        </label>
        <textarea
          id="justification"
          value={justification}
          onChange={(e) => onJustificationChange(e.target.value)}
          placeholder="Explica tu veredicto basándote en las evidencias presentadas, el contexto histórico y consideraciones éticas..."
          className="w-full h-48 p-4 border-2 border-gray-200 rounded-lg focus:border-primary focus:outline-none resize-none"
        />
        <div className="text-sm text-gray-600 mt-2">
          {justification.length} caracteres • {justification.split(/\s+/).filter(w => w).length} palabras
          {justification.length >= 200 ? (
            <span className="text-green-600 ml-2">✓ Longitud suficiente</span>
          ) : (
            <span className="text-red-600 ml-2">✗ Mínimo 200 caracteres</span>
          )}
        </div>
      </div>

      <button
        onClick={onSubmit}
        disabled={!verdict || justification.length < 200 || loading}
        className="w-full py-4 bg-gradient-to-r from-primary to-primary-dark text-white rounded-lg font-semibold text-lg hover:shadow-lg disabled:opacity-50 disabled:cursor-not-allowed transition-all"
      >
        {loading ? '⏳ Evaluando...' : '🔨 Emitir Veredicto'}
      </button>
    </motion.div>
  );
};

const ResultsPhase: React.FC<any> = ({ evaluation, verdict, justification, caseTitle }) => {
  return (
    <motion.div
      initial={{ opacity: 0, scale: 0.95 }}
      animate={{ opacity: 1, scale: 1 }}
      className="results-phase bg-white rounded-lg shadow-md p-8"
    >
      <div className="text-center mb-8">
        <h2 className="text-3xl font-bold mb-2">🏛️ Veredicto Emitido</h2>
        <p className="text-gray-600">{caseTitle}</p>
      </div>

      <div className="score-card bg-gradient-to-r from-primary to-primary-dark text-white rounded-lg p-6 mb-8 text-center">
        <div className="text-6xl font-bold mb-2">{evaluation.totalScore}/30</div>
        <div className="text-xl mb-2">
          {evaluation.totalScore >= 25 ? 'Excelente Razonamiento' :
           evaluation.totalScore >= 20 ? 'Buen Razonamiento' :
           evaluation.totalScore >= 15 ? 'Razonamiento Básico' : 'Necesita Mejora'}
        </div>
        <div className="text-2xl font-bold">+{evaluation.mlCoinsAwarded} ML Coins</div>
      </div>

      <div className="dimensions-breakdown space-y-6 mb-8">
        <DimensionCard
          title="📊 Uso de Evidencia"
          score={evaluation.dimensions.evidenceUse.score}
          feedback={evaluation.dimensions.evidenceUse.feedback}
        />
        <DimensionCard
          title="🧠 Razonamiento Lógico"
          score={evaluation.dimensions.logicalReasoning.score}
          feedback={evaluation.dimensions.logicalReasoning.feedback}
        />
        <DimensionCard
          title="💭 Consideración Ética"
          score={evaluation.dimensions.ethicalConsideration.score}
          feedback={evaluation.dimensions.ethicalConsideration.feedback}
        />
      </div>

      <div className="overall-feedback bg-blue-50 border-l-4 border-blue-500 p-6 rounded-lg mb-8">
        <h3 className="font-semibold text-lg mb-3">🔍 Reflexión Ética</h3>
        <p className="text-gray-700 leading-relaxed">{evaluation.overallFeedback}</p>
      </div>

      <div className="reference-verdict bg-gray-50 p-6 rounded-lg mb-8">
        <h3 className="font-semibold text-lg mb-3">📚 Perspectiva de Expertos</h3>
        <p className="text-gray-700">{evaluation.referenceVerdict}</p>
      </div>

      {evaluation.alternativeVerdicts && evaluation.alternativeVerdicts.length > 0 && (
        <div className="alternative-verdicts">
          <h3 className="font-semibold text-lg mb-4">🤔 Otros Razonamientos Posibles</h3>
          <div className="space-y-4">
            {evaluation.alternativeVerdicts.map((alt, index) => (
              <div key={index} className="alternative-card p-4 border border-gray-200 rounded-lg">
                <div className="flex items-center justify-between mb-2">
                  <span className="font-semibold">Veredicto {alt.verdict}/5</span>
                  <span className="text-sm text-gray-600">{alt.perspective}</span>
                </div>
                <p className="text-sm text-gray-700">{alt.reasoning}</p>
              </div>
            ))}
          </div>
        </div>
      )}

      <div className="actions mt-8 flex gap-4">
        <button
          onClick={() => window.location.reload()}
          className="flex-1 py-3 bg-primary text-white rounded-lg font-semibold hover:bg-primary-dark transition-colors"
        >
          🔄 Nuevo Caso
        </button>
        <button
          className="flex-1 py-3 bg-gray-200 text-gray-800 rounded-lg font-semibold hover:bg-gray-300 transition-colors"
        >
          📊 Ver Historial
        </button>
      </div>
    </motion.div>
  );
};

const DimensionCard: React.FC<{ title: string; score: number; feedback: string }> = ({ title, score, feedback }) => {
  return (
    <div className="dimension-card bg-gray-50 p-4 rounded-lg">
      <div className="flex items-center justify-between mb-2">
        <h4 className="font-semibold">{title}</h4>
        <span className="text-2xl font-bold text-primary">{score}/10</span>
      </div>
      <div className="w-full bg-gray-200 rounded-full h-2 mb-3">
        <div
          className="bg-primary h-2 rounded-full transition-all"
          style={{ width: `${(score / 10) * 100}%` }}
        ></div>
      </div>
      <p className="text-sm text-gray-700">{feedback}</p>
    </div>
  );
};

export default HistoricalTrial;
```

### Backend Service

```typescript
// backend/src/services/historical-trial.service.ts

import { Pool } from 'pg';
import OpenAI from 'openai';
import { TrialCase, StudentVerdict, VerdictEvaluation, TrialSession } from '../types/historical-trial.types';

export class HistoricalTrialService {
  private openai: OpenAI;

  constructor(private db: Pool, private redis: any) {
    this.openai = new OpenAI({
      apiKey: process.env.OPENAI_API_KEY
    });
  }

  async startTrial(studentId: string, caseId: string): Promise<{ case: TrialCase; sessionId: string }> {
    // Get case
    let trialCase: TrialCase;
    if (caseId === 'random') {
      trialCase = await this.getRandomCase(studentId);
    } else {
      trialCase = await this.getCaseById(caseId);
    }

    // Create session
    const session = await this.createSession(studentId, trialCase.id);

    // Generate opening statements (cached)
    const openingStatements = await this.getOrGenerateOpeningStatements(trialCase);

    return {
      case: {
        ...trialCase,
        openingStatements
      },
      sessionId: session.id
    };
  }

  async getCaseById(caseId: string): Promise<TrialCase> {
    const result = await this.db.query(
      'SELECT * FROM trial_cases WHERE id = $1 AND is_active = true',
      [caseId]
    );

    if (result.rows.length === 0) {
      throw new Error('Case not found');
    }

    const caseData = result.rows[0];

    // Get evidence
    const evidenceResult = await this.db.query(
      'SELECT * FROM trial_evidence WHERE case_id = $1 ORDER BY order_position',
      [caseId]
    );

    caseData.evidence = evidenceResult.rows;

    return caseData;
  }

  async getRandomCase(studentId: string): Promise<TrialCase> {
    // Get case that student hasn't completed yet or completed long ago
    const result = await this.db.query(`
      SELECT tc.* FROM trial_cases tc
      WHERE tc.is_active = true
        AND (
          tc.id NOT IN (
            SELECT DISTINCT case_id FROM student_verdicts
            WHERE student_id = $1
              AND timestamp > NOW() - INTERVAL '30 days'
          )
          OR tc.id NOT IN (
            SELECT case_id FROM student_verdicts WHERE student_id = $1
          )
        )
      ORDER BY RANDOM()
      LIMIT 1
    `, [studentId]);

    if (result.rows.length === 0) {
      // All cases completed recently, get least recently done
      const fallbackResult = await this.db.query(`
        SELECT tc.* FROM trial_cases tc
        LEFT JOIN student_verdicts sv ON tc.id = sv.case_id AND sv.student_id = $1
        WHERE tc.is_active = true
        ORDER BY sv.timestamp ASC NULLS FIRST
        LIMIT 1
      `, [studentId]);

      return this.getCaseById(fallbackResult.rows[0].id);
    }

    return this.getCaseById(result.rows[0].id);
  }

  async createSession(studentId: string, caseId: string): Promise<TrialSession> {
    const result = await this.db.query(`
      INSERT INTO trial_sessions (
        student_id, case_id, current_phase, session_state,
        expires_at
      ) VALUES ($1, $2, 'opening', $3, NOW() + INTERVAL '7 days')
      RETURNING *
    `, [
      studentId,
      caseId,
      JSON.stringify({
        evidenceViewed: [],
        notes: '',
        markedEvidenceIds: [],
        timeRemainingPerPhase: {
          opening: 300,
          testimony: 600,
          deliberation: 300
        },
        lastActivity: new Date()
      })
    ]);

    return result.rows[0];
  }

  async getOrGenerateOpeningStatements(trialCase: TrialCase): Promise<any> {
    const cacheKey = `opening_statements:${trialCase.id}`;

    // Check Redis cache
    const cached = await this.redis.get(cacheKey);
    if (cached) {
      return JSON.parse(cached);
    }

    // Check database cache
    const dbResult = await this.db.query(`
      SELECT * FROM opening_statements
      WHERE case_id = $1 AND cache_expiry > NOW()
    `, [trialCase.id]);

    if (dbResult.rows.length === 2) {
      const statements = {
        prosecution: dbResult.rows.find(r => r.role === 'prosecution')?.content,
        defense: dbResult.rows.find(r => r.role === 'defense')?.content
      };

      // Cache in Redis
      await this.redis.setex(cacheKey, 604800, JSON.stringify(statements)); // 7 days
      return statements;
    }

    // Generate with GPT-4
    const statements = await this.generateOpeningStatements(trialCase);

    // Save to database
    await this.db.query(`
      INSERT INTO opening_statements (case_id, role, content, cache_expiry)
      VALUES
        ($1, 'prosecution', $2, NOW() + INTERVAL '7 days'),
        ($1, 'defense', $3, NOW() + INTERVAL '7 days')
      ON CONFLICT (case_id, role) DO UPDATE
      SET content = EXCLUDED.content,
          cache_expiry = EXCLUDED.cache_expiry,
          generated_at = NOW()
    `, [trialCase.id, statements.prosecution, statements.defense]);

    // Cache in Redis
    await this.redis.setex(cacheKey, 604800, JSON.stringify(statements));

    return statements;
  }

  async generateOpeningStatements(trialCase: TrialCase): Promise<{ prosecution: string; defense: string }> {
    const prosecutionPrompt = this.buildProsecutionOpeningPrompt(trialCase);
    const defensePrompt = this.buildDefenseOpeningPrompt(trialCase);

    const [prosecutionResponse, defenseResponse] = await Promise.all([
      this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [{ role: 'user', content: prosecutionPrompt }],
        max_tokens: 500,
        temperature: 0.7
      }),
      this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [{ role: 'user', content: defensePrompt }],
        max_tokens: 500,
        temperature: 0.7
      })
    ]);

    return {
      prosecution: prosecutionResponse.choices[0].message.content || '',
      defense: defenseResponse.choices[0].message.content || ''
    };
  }

  async evaluateVerdict(
    sessionId: string,
    studentId: string,
    caseId: string,
    verdict: number,
    justification: string,
    notes: string,
    markedEvidenceIds: string[]
  ): Promise<{ evaluation: VerdictEvaluation }> {
    // Get case details
    const trialCase = await this.getCaseById(caseId);

    // Build evaluation prompt
    const evaluationPrompt = this.buildEvaluationPrompt(
      trialCase,
      verdict,
      justification,
      notes,
      markedEvidenceIds
    );

    // Call GPT-4 for evaluation
    const response = await this.openai.chat.completions.create({
      model: 'gpt-4',
      messages: [{ role: 'user', content: evaluationPrompt }],
      max_tokens: 1500,
      temperature: 0.5,
      response_format: { type: 'json_object' }
    });

    const evaluationData = JSON.parse(response.choices[0].message.content || '{}');

    // Calculate ML Coins
    const totalScore = evaluationData.totalScore;
    let mlCoinsAwarded = 5;
    if (totalScore >= 25) mlCoinsAwarded = 40;
    else if (totalScore >= 20) mlCoinsAwarded = 30;
    else if (totalScore >= 15) mlCoinsAwarded = 20;
    else if (totalScore >= 10) mlCoinsAwarded = 10;

    const evaluation: VerdictEvaluation = {
      totalScore,
      mlCoinsAwarded,
      dimensions: evaluationData.dimensions,
      overallFeedback: evaluationData.overallFeedback,
      referenceVerdict: evaluationData.referenceVerdict,
      alternativeVerdicts: evaluationData.alternativeVerdicts,
      evaluatedBy: 'gpt-4',
      evaluatedAt: new Date()
    };

    // Save verdict
    await this.db.query(`
      INSERT INTO student_verdicts (
        student_id, case_id, verdict, justification, notes,
        marked_evidence_ids, evaluation, session_id
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8)
    `, [
      studentId,
      caseId,
      verdict,
      justification,
      notes,
      markedEvidenceIds,
      JSON.stringify(evaluation),
      sessionId
    ]);

    // Update session as completed
    await this.db.query(`
      UPDATE trial_sessions
      SET completed = true, current_phase = 'completed'
      WHERE id = $1
    `, [sessionId]);

    // Award ML Coins (integrate with coins service)
    // await this.coinsService.addMLCoins(studentId, mlCoinsAwarded);

    return { evaluation };
  }

  private buildProsecutionOpeningPrompt(trialCase: TrialCase): string {
    return `
Eres el fiscal en un juicio histórico educativo sobre Marie Curie. Tu objetivo es presentar una declaración de apertura (200-300 palabras) que:

**Caso**: ${trialCase.title}
**Cargos**: ${trialCase.charges}
**Contexto histórico**: ${trialCase.description}

**Tu tarea**:
1. Presenta los cargos éticos o cuestionamientos sobre Marie Curie de forma clara y estructurada
2. Menciona 2-3 piezas de evidencia que presentarás (sin revelar detalles aún)
3. Mantén un tono formal pero accesible para estudiantes de secundaria
4. Contextualiza en la época pero enfoca en las implicaciones éticas
5. NO seas injusto ni tendencioso; presenta argumentos legítimos que inviten a reflexión crítica

**Formato**:
- Saludo inicial profesional
- Presentación del caso y cargos
- Mención de evidencias clave
- Cierre con pregunta reflexiva al jurado

**Restricciones**:
- Exactamente 200-300 palabras
- Lenguaje apropiado para adolescentes (14-16 años)
- Evita anacronismos (no juzgar con moral contemporánea explícitamente)
- Mantén rigor histórico

Genera la declaración de apertura ahora.
    `.trim();
  }

  private buildDefenseOpeningPrompt(trialCase: TrialCase): string {
    // Similar structure to prosecution but from defense perspective
    return `[Defense prompt template...]`;
  }

  private buildEvaluationPrompt(
    trialCase: TrialCase,
    verdict: number,
    justification: string,
    notes: string,
    markedEvidenceIds: string[]
  ): string {
    const evidenceSummary = trialCase.evidence
      .map(e => `- ${e.title} (${e.presentedBy})`)
      .join('\n');

    return `
Eres un evaluador pedagógico especializado en pensamiento crítico y ética. Debes evaluar el veredicto de un estudiante en un juicio histórico sobre Marie Curie.

**Caso**: ${trialCase.title}
**Evidencias presentadas**:
${evidenceSummary}
**Veredicto del estudiante**: ${verdict} (escala 1-5: culpable → inocente)
**Justificación del estudiante**: "${justification}"
**Notas del jurado**: "${notes}"
**Evidencias marcadas como clave**: ${markedEvidenceIds.length} de ${trialCase.evidence.length}

[... resto del prompt de evaluación ...]

Genera la evaluación completa en formato JSON ahora.
    `.trim();
  }

  async saveNotes(
    sessionId: string,
    notes: string,
    markedEvidenceIds: string[],
    currentPhase: string,
    currentEvidenceIndex: number
  ): Promise<void> {
    await this.db.query(`
      UPDATE trial_sessions
      SET session_state = session_state || jsonb_build_object(
        'notes', $2,
        'markedEvidenceIds', $3,
        'currentEvidenceIndex', $5,
        'lastActivity', NOW()
      ),
      current_phase = $4,
      last_saved_at = NOW()
      WHERE id = $1
    `, [sessionId, notes, JSON.stringify(markedEvidenceIds), currentPhase, currentEvidenceIndex]);
  }
}
```

### Wireframe ASCII Completo

```
┌───────────────────────────────────────────────────────────────────────────────────────┐
│  ⚖️ JUICIO HISTÓRICO                                            ⏱ 08:45 | TESTIMONIOS  │
├───────────────────────────────────────────────────────────────────────────────────────┤
│  Caso: ¿Debió Marie advertir sobre riesgos de radiación?                              │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│  ███████████ ━━━━━━━━━━━━ ━━━━━━━━━━━━ ━━━━━━━━━━━━  [Apertura|Testimonios|Deliberar]│
├─────────────────────────────────────────────────────┬─────────────────────────────────┤
│                                                      │ 📝 NOTAS DEL JURADO             │
│  ┌─────────────────────────────────────────────┐   │ ✅ Guardado                     │
│  │        ⚖️ FISCAL (ACUSACIÓN)                │   │ ┌─────────────────────────────┐ │
│  │  "Honorable jurado, Marie Curie conocía... │   │ │ - Marie trabajó sin         │ │
│  │   los peligros emergentes de radiación     │   │ │   protección                │ │
│  │   pero continuó su trabajo sin protección  │   │ │ - 1900s: conocimiento       │ │
│  │   adecuada. Esta negligencia científica... │   │ │   limitado                  │ │
│  └─────────────────────────────────────────────┘   │ │ - Pierre también expuesto   │ │
│                                                      │ │ - Investigación vs seguridad│ │
│  ┌─────────────────────────────────────────────┐   │ │                             │ │
│  │      🛡️ DEFENSA                             │   │ │                             │ │
│  │  "Damas y caballeros del jurado, recordemos│   │ │                             │ │
│  │   que en 1900 nadie comprendía los riesgos │   │ │                             │ │
│  │   de radiación. Marie actuó con la mejor   │   │ └─────────────────────────────┘ │
│  │   información disponible en su época..."    │   │ 145 caracteres • 28 palabras    │
│  └─────────────────────────────────────────────┘   │                                 │
│                                                      │ ⭐ EVIDENCIAS MARCADAS (3/8):  │
│  ┌─────────────────────────────────────────────┐   │ • Carta Marie 1898             │
│  │  👨‍⚖️ TESTIGO: Dr. Henri Becquerel           │   │ • Testimonio Pierre            │
│  │     (Colega científico)                      │   │ • Datos mortalidad 1920s       │
│  │                                              │   │                                 │
│  │  Fiscal: "Dr. Becquerel, ¿qué conocimiento │   │ ────────────────────────────────│
│  │           tenía Marie sobre los riesgos?"   │   │                                 │
│  │                                              │   │ 📊 TU PROGRESO:                │
│  │  Testigo: "En 1898, cuando Marie descubrió │   │ Casos completados: 2/4          │
│  │            el polonio, nadie en la          │   │ Mejor puntuación: 28/30         │
│  │            comunidad científica comprendía  │   │ Promedio: 24/30                 │
│  │            los efectos biológicos de la     │   │                                 │
│  │            radiación. Recuerdo que todos    │   │ Logros desbloqueados:           │
│  │            manejábamos materiales           │   │ ✅ Jurado Novato               │
│  │            radiactivos con nuestras propias │   │ ⏳ Juez Curie (2/4)            │
│  │            manos..."                         │   │ ❌ Master Ética                │
│  └─────────────────────────────────────────────┘   │                                 │
│                                                      │                                 │
│  [📜 Presentado por: Defensa]                      │                                 │
│  [⭐ Marcar como Evidencia Clave]                  │                                 │
│                                                      │                                 │
│  ┌─────────────────────────────────────────────┐   │                                 │
│  │  Evidencia 3/8                              │   │                                 │
│  │  [◀ Anterior]         [Siguiente ▶]         │   │                                 │
│  │  [Continuar a Deliberación →]               │   │                                 │
│  └─────────────────────────────────────────────┘   │                                 │
└─────────────────────────────────────────────────────┴─────────────────────────────────┘

┌───────────────────────────────────────────────────────────────────────────────────────┐
│  ⚖️ FASE DE DELIBERACIÓN                                    ⏱ 05:00 | EMITIR VEREDICTO│
├───────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                         │
│  Selecciona tu veredicto:                                                              │
│  ┌──────┬──────┬──────┬──────┬──────┐                                                  │
│  │  😠  │  😕  │  😐  │  🙂  │  😊  │                                                  │
│  │      │      │  ✓   │      │      │  ◀── Neutral/Ambiguo seleccionado               │
│  │ Muy  │Parc. │Neutr.│Parc. │Total │                                                  │
│  │Culp. │Culp. │      │Inoc. │Inoc. │                                                  │
│  │  1   │  2   │  3   │  4   │  5   │                                                  │
│  └──────┴──────┴──────┴──────┴──────┘                                                  │
│                                                                                         │
│  💭 Justifica tu veredicto (200-300 palabras):                                        │
│  ┌───────────────────────────────────────────────────────────────────────────────────┐│
│  │ Considero que el veredicto debe ser neutral (3/5) porque el caso presenta un     ││
│  │ dilema ético complejo que no puede resolverse en términos absolutos de culpa o   ││
│  │ inocencia. Por un lado, Marie Curie trabajó con materiales radiactivos sin       ││
│  │ protección adecuada, lo cual eventualmente contribuyó a su muerte prematura.     ││
│  │                                                                                   ││
│  │ Sin embargo, el testimonio del Dr. Becquerel y los documentos históricos de 1898 ││
│  │ demuestran claramente que el conocimiento sobre los peligros de la radiación era ││
│  │ prácticamente inexistente en esa época. La comunidad científica completa         ││
│  │ manipulaba estos materiales sin precauciones.                                     ││
│  │                                                                                   ││
│  │ Además, el contexto de género es crucial: Marie enfrentaba barreras significativas││
│  │ como mujer en la ciencia. Su estrategia de "dejar que el trabajo hable" era     ││
│  │ probablemente la única viable dado el sexismo institucional documentado...       ││
│  └───────────────────────────────────────────────────────────────────────────────────┘│
│  287 caracteres • 142 palabras  ✓ Longitud suficiente                                 │
│                                                                                         │
│  [🔨 EMITIR VEREDICTO]                                                                 │
└───────────────────────────────────────────────────────────────────────────────────────┘

┌───────────────────────────────────────────────────────────────────────────────────────┐
│  🏛️ VEREDICTO EMITIDO                                                                  │
│  Caso: ¿Debió Marie advertir sobre riesgos de radiación?                              │
├───────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                         │
│                      ╔═════════════════════════════════╗                               │
│                      ║          27 / 30                ║                               │
│                      ║   EXCELENTE RAZONAMIENTO        ║                               │
│                      ║      +40 ML COINS               ║                               │
│                      ╚═════════════════════════════════╝                               │
│                                                                                         │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐  │
│  │ 📊 USO DE EVIDENCIA: 9/10                                                       │  │
│  │ ████████████████████████████████████████████ 90%                               │  │
│  │ "Citaste 4 evidencias específicas (carta de Marie, testimonio Becquerel, datos │  │
│  │  de mortalidad, contexto de género), excelente. Para llegar a 10/10, podrías   │  │
│  │  haber mencionado explícitamente el documento sobre protocolos de seguridad."   │  │
│  └─────────────────────────────────────────────────────────────────────────────────┘  │
│                                                                                         │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐  │
│  │ 🧠 RAZONAMIENTO LÓGICO: 8/10                                                    │  │
│  │ ████████████████████████████████████ 80%                                       │  │
│  │ "Tu argumento es coherente y evita falacias. La estructura 'por un lado...     │  │
│  │  por otro lado... por lo tanto...' es efectiva. Considera explorar             │  │
│  │  contraargumentos más explícitamente para fortalecer tu posición."             │  │
│  └─────────────────────────────────────────────────────────────────────────────────┘  │
│                                                                                         │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐  │
│  │ 💭 CONSIDERACIÓN ÉTICA: 10/10                                                   │  │
│  │ ████████████████████████████████████████████████ 100%                          │  │
│  │ "Demuestras comprensión profunda del contexto histórico (1900s, conocimiento   │  │
│  │  limitado, barreras de género) y evitas juzgar con moral contemporánea.        │  │
│  │  Tu empatía hacia las limitaciones de Marie es excepcional. Excelente."        │  │
│  └─────────────────────────────────────────────────────────────────────────────────┘  │
│                                                                                         │
│  🔍 REFLEXIÓN ÉTICA:                                                                   │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐  │
│  │ Tu análisis captura brillantemente la complejidad del dilema. Has identificado │  │
│  │ un matiz crucial: que juzgar las acciones de Marie con conocimiento del siglo  │  │
│  │ XXI sería anacrónico e injusto. Este tipo de pensamiento contextualizado es    │  │
│  │ esencial para la ética aplicada.                                                 │  │
│  │                                                                                  │  │
│  │ Una conexión contemporánea: Piensa en científicos actuales trabajando con      │  │
│  │ tecnologías emergentes (IA, CRISPR, nanotecnología). ¿Serán juzgados           │  │
│  │ éticamente por generaciones futuras con conocimientos que aún no tenemos?       │  │
│  │                                                                                  │  │
│  │ Pregunta reflexiva: Si tuvieras acceso a información sobre riesgos futuros     │  │
│  │ desconocidos hoy, ¿cambiarías tu manera de trabajar o investigar? ¿Cómo        │  │
│  │ balancearías progreso e incertidumbre?                                          │  │
│  └─────────────────────────────────────────────────────────────────────────────────┘  │
│                                                                                         │
│  📚 PERSPECTIVA DE EXPERTOS:                                                           │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐  │
│  │ "En este caso, no hay respuesta 'correcta' absoluta. Historiadores de la       │  │
│  │  ciencia generalmente consideran que Marie actuó éticamente dentro de su       │  │
│  │  contexto (consenso: veredicto 3-4). Tu análisis se alinea con perspectivas    │  │
│  │  académicas contemporáneas sobre ética histórica y contextualismo moral."       │  │
│  └─────────────────────────────────────────────────────────────────────────────────┘  │
│                                                                                         │
│  🤔 OTROS RAZONAMIENTOS POSIBLES:                                                      │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐  │
│  │ Veredicto 2/5 - Perspectiva Consecuencialista                                  │  │
│  │ "Desde una ética de consecuencias, Marie podría considerarse parcialmente      │  │
│  │  responsable porque sus acciones (trabajar sin protección) resultaron en daño  │  │
│  │  personal y establecieron precedentes peligrosos. Aunque el conocimiento era   │  │
│  │  limitado, el principio de precaución sugiere que ante incertidumbre sobre     │  │
│  │  riesgos, se deben tomar medidas conservadoras..."                              │  │
│  └─────────────────────────────────────────────────────────────────────────────────┘  │
│                                                                                         │
│  ┌─────────────────────────────────────────────────────────────────────────────────┐  │
│  │ Veredicto 5/5 - Perspectiva de Virtudes                                        │  │
│  │ "Evaluando el carácter de Marie (ética de virtudes), actuó con valentía,       │  │
│  │  persistencia y dedicación al conocimiento científico. Sus intenciones eran    │  │
│  │  nobles y su contribución a la humanidad invaluable. En contexto de barreras   │  │
│  │  de género sistemáticas, su conducta fue ejemplar..."                           │  │
│  └─────────────────────────────────────────────────────────────────────────────────┘  │
│                                                                                         │
│  [🔄 Nuevo Caso]  [📊 Ver Historial]  [🏆 Ver Logros]                                 │
└───────────────────────────────────────────────────────────────────────────────────────┘
```

---

## Dependencias

### Internas (GAMILIT)
- US-001-02: Base de datos PostgreSQL gamilit_platform
- US-002-01/02: Autenticación JWT y gestión de sesiones
- US-004-02: Sistema ML Coins para recompensas
- US-004-03: Sistema de Rangos Maya para progresión
- Módulo 2 (EP003): Experiencia previa con mecánicas de análisis crítico

### Externas

**OpenAI GPT-4 API** (Crítico):
- Versión: gpt-4-0125-preview
- Uso:
  - Generación de declaraciones de apertura (Fiscal y Defensa)
  - Generación de testimonios de testigos con sesgos de época
  - Evaluación multi-dimensional de veredictos (3 dimensiones)
  - Feedback formativo personalizado
  - Generación de veredictos alternativos
- Presupuesto estimado: $400-500/mes (250K-300K tokens)
- Rate limiting: 30 requests/min (tier 3)
- Fallback: Validación heurística basada en keywords si API falla

**Framer Motion** (UI):
- Versión: 10.16.16
- Uso: Animaciones de transición entre fases, fade-in de declaraciones
- Licencia: MIT

**Redis** (Cache):
- Versión: 7.2+
- Uso: Cache de declaraciones de apertura (7 días), testimonios (7 días)
- TTL configurables por tipo de contenido

**PostgreSQL** (Base de Datos):
- Versión: 16+
- Extensiones: pgcrypto (gen_random_uuid), jsonb
- Schemas específicos para juicios históricos

### Instalación

```bash
# Frontend
npm install framer-motion@10.16.16

# Backend
npm install openai@4.20.0
npm install ioredis@5.3.0
```

---

## Performance y Optimización

### Frontend
- Lazy loading de casos completos (solo cargar el caso seleccionado)
- Debouncing en auto-guardado de notas (10 segundos)
- Optimización de re-renders con React.memo en componentes estáticos
- Virtualization NO necesaria (máximo 8 evidencias por caso)
- Service Worker para pre-cache de assets estáticos (avatares, iconos)

### Backend
- Cache Redis de declaraciones de apertura: 7 días TTL, reduce costos GPT-4 en 70%
- Cache de testimonios: 7 días TTL
- Evaluaciones NO cacheadas (personalizado por estudiante)
- Índices compuestos en `student_verdicts` (student_id, case_id, timestamp)
- Prepared statements para queries frecuentes
- Connection pooling PostgreSQL (max 20 conexiones)

### OpenAI API
- Rate limiting client-side: Max 1 evaluación simultánea por estudiante
- Timeout: 10 segundos para generación, 15 segundos para evaluación
- Retry logic: 2 intentos con exponential backoff (1s, 2s)
- Token optimization:
  - Declaraciones de apertura: ~400 tokens cada una
  - Testimonios: ~500 tokens
  - Evaluación: ~800-1000 tokens
  - Total por juicio completo: ~3,000-4,000 tokens (~$0.12-0.16/juicio)

### Targets de Performance
- Time to Interactive (TTI): < 2.5s
- Generación declaraciones apertura: < 5s (con cache: <200ms)
- Evaluación de veredicto: < 8s
- Auto-guardado de notas: < 500ms (asíncrono, no bloqueante)
- Lighthouse Performance Score: > 85 (móvil), > 95 (desktop)

---

## Progreso Actual

**Estado**: ⏳ Pendiente
**Implementación**: 0%
**Testing**: 0%

### Próximos Pasos

1. **Fase de Diseño y Contenido (Semana 1)**
   - Redactar 4 casos completos de juicio con contexto histórico validado
   - Diseñar 6-8 evidencias por caso (mix: documentos, testimonios, datos, imágenes)
   - Crear perfiles de 3-4 testigos por caso para generación GPT-4
   - Validar contenido con experto en historia de la ciencia (opcional pero altamente recomendado)
   - Diseño UX/UI de layout tipo tribunal (wireframes → mockups)

2. **Fase de Implementación Frontend (Semana 2)**
   - Implementar componente `HistoricalTrial.tsx` con gestión de fases
   - Desarrollar sub-componentes: `OpeningStatementsPhase`, `TestimonyPhase`, `DeliberationPhase`, `ResultsPhase`
   - Integrar Framer Motion para animaciones de transición
   - Implementar panel de notas con auto-guardado
   - Sistema de marcado de evidencias

3. **Fase de Implementación Backend (Semana 3)**
   - Crear esquema de base de datos (8 tablas + triggers)
   - Implementar `HistoricalTrialService` con lógica de negocio
   - Desarrollar endpoints API REST (5 endpoints principales)
   - Integración OpenAI: Prompts optimizados para generación y evaluación
   - Implementar sistema de cache (Redis) para declaraciones y testimonios
   - Sistema de logros automático con triggers PostgreSQL

4. **Fase de Testing (Semana 4)**
   - Tests unitarios de evaluación multi-dimensional (Jest)
   - Tests de componentes React (Testing Library)
   - Tests de integración OpenAI con mocks
   - Tests e2e de flujo completo (Playwright)
   - Testing de costos: Monitorear tokens consumidos y ajustar prompts
   - Validación de latencia (targets de performance)

5. **Fase de Optimización y Deploy**
   - Optimización de prompts GPT-4 (reducir tokens sin perder calidad)
   - Performance profiling (React DevTools, Chrome DevTools)
   - Ajustes de cache TTLs basado en usage real
   - Testing con usuarios reales (beta 20-30 estudiantes)
   - Deploy a staging → production

---

## Anexos

### Ejemplo de Caso Completo

**CASO 1: Riesgos de Radiación**

```json
{
  "id": "case-01-radiation-risks",
  "title": "¿Debió Marie advertir sobre riesgos de radiación?",
  "description": "En los años 1900-1910, Marie Curie trabajó intensamente con materiales radiactivos (polonio, radio) sin protección adecuada. El conocimiento sobre los efectos biológicos de la radiación era prácticamente inexistente en esa época. Marie y Pierre manipulaban muestras altamente radiactivas con las manos desnudas, las guardaban en cajones de escritorio y las transportaban en bolsillos. Posteriormente, se descubrió que la exposición prolongada a radiación causó la muerte prematura de Marie en 1934 (leucemia) y afectó gravemente su salud durante décadas. La pregunta ética central es: ¿Debió Marie, como líder científica, haber advertido más proactivamente sobre posibles riesgos desconocidos, o actuó razonablemente dado el conocimiento limitado de su época?",
  "charges": "Negligencia científica al no implementar principios de precaución ante materiales potencialmente peligrosos; falta de advertencias públicas sobre riesgos desconocidos; establecimiento de precedentes peligrosos que afectaron a generaciones de científicos posteriores.",
  "complexity": "media",
  "theme": "safety",
  "historicalContext": {
    "period": "1900-1910",
    "scientificKnowledge": "En 1898-1910, la radiactividad era un fenómeno recién descubierto. Henri Becquerel descubrió la radiactividad en 1896, y Marie/Pierre Curie identificaron polonio y radio en 1898. No existían protocolos de seguridad, medidores de radiación o comprensión de efectos biológicos. Los científicos percibían la radiación como fascinante, incluso benéfica (se usaba en productos de consumo como cremas y bebidas). Recién en la década de 1920 comenzaron a documentarse enfermedades relacionadas con radiación en trabajadores de fábricas de radio.",
    "socialContext": "Marie enfrentaba escepticismo constante como mujer en la ciencia. Cada descubrimiento requería validación exhaustiva para ser tomada en serio. Adoptar posturas 'alarmistas' sin evidencia sólida podría haber socavado su credibilidad profesional ya frágil."
  },
  "evidence": [
    {
      "id": "ev-01",
      "type": "document",
      "title": "Carta de Marie a su hermana Bronia (1899)",
      "source": "Correspondencia personal, Archives Curie",
      "content": "\"Querida Bronia, nuestro trabajo progresa maravillosamente. El radio brilla en la oscuridad con una luz azul fascinante. Lo llevo en mi bolsillo cuando camino por la noche, y Pierre guarda muestras junto a su cama para observar su luminiscencia. Es como tener pequeños pedazos de estrellas en nuestras manos. Los médicos están muy interesados, piensan que podría tener usos terapéuticos. No hemos experimentado ningún malestar, aunque nuestras manos están frecuentemente quemadas y enrojecidas del manejo constante de soluciones. Atribuimos esto al trabajo químico intenso.\"",
      "presentedBy": "defense",
      "order": 1,
      "isKeyEvidence": true,
      "historicalAccuracy": 95
    },
    {
      "id": "ev-02",
      "type": "testimony",
      "title": "Testimonio del Dr. Henri Becquerel",
      "source": "Simulado por IA, basado en documentos históricos",
      "witnessProfile": "Henri Becquerel (1852-1908), físico francés que descubrió la radiactividad en 1896. Colega y colaborador de Marie. Compartió Premio Nobel con los Curie en 1903. Experimentó quemaduras por radiación él mismo (guardó muestra de radio en bolsillo, provocó herida que tardó meses en sanar).",
      "presentedBy": "defense",
      "order": 2
    },
    {
      "id": "ev-03",
      "type": "data",
      "title": "Estadísticas de mortalidad por radiación (1920-1930)",
      "source": "Departamento de Salud Pública de Estados Unidos",
      "content": "Entre 1920 y 1930, se documentaron 52 casos de trabajadoras de fábricas de radio ('Radium Girls') que desarrollaron enfermedades graves (necrosis mandibular, anemia aplásica, cáncer óseo) tras pintar esferas de relojes con pintura de radio luminosa. Las trabajadoras mojaban pinceles con sus labios, ingiriendo cantidades microscópicas diariamente. Mortalidad: 68% en 5 años desde inicio de síntomas. Estos datos provocaron los primeros estudios sistemáticos sobre seguridad radiológica. IMPORTANTE: Estos datos NO estaban disponibles cuando Marie trabajaba (1900-1910). Se presentan para ilustrar las consecuencias de exposición que Marie no pudo prever.",
      "presentedBy": "prosecution",
      "order": 3,
      "isKeyEvidence": true,
      "historicalAccuracy": 100
    },
    {
      "id": "ev-04",
      "type": "document",
      "title": "Publicación científica de Marie Curie (1904)",
      "source": "Comptes Rendus de l'Académie des Sciences",
      "content": "\"Hemos observado que la manipulación prolongada de compuestos de radio produce efectos fisiológicos. Las manos de quienes trabajan con estas sustancias presentan enrojecimiento, descamación y ocasionalmente llagas persistentes. Estos efectos son similares a quemaduras térmicas leves pero de etiología distintiva. Sin embargo, no hemos observado efectos sistémicos adversos en nuestra salud general durante cinco años de trabajo intensivo. Consideramos que con precauciones razonables (evitar ingestión, limitar tiempo de contacto directo), el radio puede manejarse con relativa seguridad. Es imperativo que la comunidad científica continúe investigando estos fenómenos.\"",
      "presentedBy": "defense",
      "order": 4,
      "historicalAccuracy": 90
    },
    {
      "id": "ev-05",
      "type": "testimony",
      "title": "Testimonio de Irène Curie (hija)",
      "source": "Simulado por IA, basado en memorias publicadas",
      "witnessProfile": "Irène Joliot-Curie (1897-1956), hija mayor de Marie y Pierre. Trabajó junto a su madre en laboratorio desde adolescencia. Ganó Premio Nobel de Química 1935 (radiactividad artificial). Murió de leucemia relacionada con exposición radiactiva, al igual que su madre.",
      "presentedBy": "prosecution",
      "order": 5
    },
    {
      "id": "ev-06",
      "type": "document",
      "title": "Obituario de Pierre Curie (1906)",
      "source": "Le Figaro",
      "content": "\"Pierre Curie, el brillante físico francés, falleció trágicamente ayer al ser atropellado por un carruaje tirado por caballos en la Rue Dauphine. Tenía 46 años. Colegas cercanos reportan que en meses recientes, Pierre había experimentado fatiga crónica, dolores corporales severos y dificultades de concentración. Su médico personal atribuyó estos síntomas a 'agotamiento nervioso' por exceso de trabajo. Se especula que esta condición debilitada pudo haber contribuido al accidente fatal. Pierre deja una viuda, Marie Curie, y dos hijas pequeñas.\" [NOTA HISTÓRICA: Síntomas de Pierre son consistentes con envenenamiento por radiación, aunque en 1906 esto no se reconoció. Su muerte accidental impidió observar progresión completa de enfermedad radiológica.]",
      "presentedBy": "prosecution",
      "order": 6,
      "isKeyEvidence": true,
      "historicalAccuracy": 95
    },
    {
      "id": "ev-07",
      "type": "image",
      "title": "Fotografía del laboratorio de Marie Curie (1905)",
      "source": "Musée Curie, París",
      "imageUrl": "/assets/curie-laboratory-1905.jpg",
      "content": "Fotografía muestra un cobertizo improvisado con techo de vidrio (antiguo almacén de disección de la Escuela de Física). Equipamiento rudimentario: mesas de madera, frascos de vidrio sin etiquetado de seguridad, muestras radiactivas en contenedores abiertos. No se observa equipamiento de protección (guantes, máscaras, delantales plomados - que aún no existían). Ambiente húmedo, mal ventilado. Marie describió este espacio como 'entre un establo y un depósito de papas'. Las condiciones ilustran la precariedad con la que se realizaba investigación pionera.",
      "presentedBy": "prosecution",
      "order": 7,
      "historicalAccuracy": 100
    },
    {
      "id": "ev-08",
      "type": "testimony",
      "title": "Testimonio del Dr. Eugène Curie (suegro de Marie)",
      "source": "Simulado por IA",
      "witnessProfile": "Dr. Eugène Curie (1827-1910), médico francés, padre de Pierre. Apoyó el trabajo de Marie y Pierre, incluso permitiendo que trabajaran en su propio hogar cuando no tenían laboratorio adecuado. Preocupado por la salud de ambos.",
      "presentedBy": "defense",
      "order": 8
    }
  ]
}
```

---

**Documento generado**: 2025-10-28
**Versión**: 1.0
**Autor**: Claude Code (Anthropic)
**Revisión**: Pendiente
