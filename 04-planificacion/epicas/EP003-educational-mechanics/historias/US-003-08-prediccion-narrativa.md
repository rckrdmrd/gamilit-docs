# US-003-08: Predicción Narrativa con IA

**ID**: US-003-08
**Título**: Predictor Narrativo - Anticipación con Razonamiento
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 2 - Comprensión Inferencial
**Sprint**: Sprint 6
**Story Points**: 16
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante desarrollando comprensión inferencial
**Quiero** predecir qué sucederá en la historia de Marie Curie basándome en pistas y contexto
**Para** mejorar mi capacidad de anticipación, razonamiento lógico y comprensión narrativa profunda

---

## Valor de Negocio

Esta mecánica desarrolla habilidades críticas de comprensión inferencial y pensamiento predictivo, competencias esenciales en las evaluaciones PISA de lectura. Al integrar GPT-4 para generar predicciones alternativas y evaluación multi-dimensional, GAMILIT ofrece feedback personalizado y constructivo que va más allá de respuestas "correctas o incorrectas".

**Beneficios clave:**
- **Desarrollo cognitivo**: Fortalece razonamiento lógico, anticipación y análisis contextual
- **Engagement narrativo**: La historia de Marie Curie mantiene alta motivación al crear suspense
- **Evaluación sofisticada**: GPT-4 evalúa coherencia, creatividad y fundamentación, no solo "aciertos"
- **Diferenciación competitiva**: Evaluación con IA generativa es innovadora en edtech K-12
- **Preparación PISA**: Alinea directamente con competencias de inferencia y predicción evaluadas internacionalmente
- **Retención**: Comparación predicción vs realidad genera momentos de alta emoción y aprendizaje memorable

---

## Criterios de Aceptación

### CA-1: Presentación de Fragmento Narrativo Incompleto
**Given** un estudiante accede a la mecánica de Predicción Narrativa
**When** el sistema carga un fragmento aleatorio de la biografía de Marie Curie
**Then** debe mostrarse:
- Contexto narrativo previo (200-400 palabras)
- Punto de suspensión dramático (cliffhanger)
- Título con época histórica
- Indicador de tiempo estimado (10-15 min)

### CA-2: Identificación de Pistas Contextuales Automática
**Given** un fragmento narrativo se muestra al estudiante
**When** el sistema procesa el contenido
**Then** debe:
- Identificar y destacar automáticamente 4-6 pistas contextuales
- Clasificar cada pista por tipo: temporal, causal, character_trait, historical_fact
- Asignar nivel de importancia (1-3) visualizado con iconos distintivos
- Mostrar las pistas en panel lateral organizado por relevancia

### CA-3: Campo para Escribir Predicción con Validación
**Given** el estudiante desea escribir su predicción
**When** interactúa con el editor de predicción
**Then** debe:
- Proporcionar textarea con placeholder descriptivo
- Mostrar contador de palabras en tiempo real (actual/150-300)
- Cambiar color del contador: rojo (<150), amarillo (150-179), verde (180-300), naranja (>300)
- Deshabilitar envío si longitud está fuera del rango 150-300 palabras
- Limitar máximo a 1000 caracteres para prevenir abuso

### CA-4: Generación de 3 Predicciones Alternativas por GPT-4
**Given** el estudiante solicita ver predicciones alternativas
**When** presiona el botón "Ver Predicciones Alternativas de IA"
**Then** debe:
- Enviar fragmento y pistas a GPT-4 con prompt estructurado
- Recibir 3 predicciones plausibles (100-150 palabras cada una)
- Mostrar predicciones en cards expansibles numeradas
- Indicar que son generadas por IA con icono distintivo
- Tiempo de respuesta < 5 segundos
- Manejar errores de API con mensaje amigable

### CA-5: Campo de Justificación de la Predicción
**Given** el estudiante ha escrito su predicción
**When** procede a la sección de justificación
**Then** debe:
- Mostrar textarea secundario con placeholder "¿Por qué crees que sucederá esto?"
- Requerir mínimo 50 caracteres de justificación
- Permitir máximo 500 caracteres
- Mostrar contador de caracteres
- Validar que contenga al menos una referencia a las pistas contextuales
- Deshabilitar envío si justificación es insuficiente

### CA-6: Evaluación Multi-dimensional por IA
**Given** el estudiante envía su predicción y justificación
**When** el backend procesa la evaluación con GPT-4
**Then** debe:
- Evaluar en 3 dimensiones (0-100): coherencia, creatividad, fundamentación
- Calcular score general como promedio de las 3 dimensiones
- Generar feedback textual constructivo (100-150 palabras)
- Resaltar fortalezas específicas de la predicción
- Sugerir áreas de mejora concretas
- Tiempo de procesamiento < 4 segundos
- Guardar evaluación completa en base de datos

### CA-7: Revelación del Desenlace Real con Comparación
**Given** la evaluación ha sido completada
**When** transcurren 2 segundos tras mostrar scores
**Then** debe:
- Revelar el desenlace histórico real con animación de fade-in
- Mostrar sección de comparación lado a lado: predicción vs realidad
- Destacar elementos coincidentes con color verde
- Señalar divergencias interesantes con color azul
- Incluir breve explicación histórica del contexto real
- Permitir al estudiante reflexionar con campo de "Aprendizajes"

### CA-8: Sistema de Puntuación con ML Coins
**Given** la evaluación está completa
**When** se calcula la recompensa
**Then** debe:
- Otorgar base: score general * 0.3 (mínimo 5 ML, máximo 20 ML)
- Bonus +5 ML por predicción entre 200-250 palabras (longitud óptima)
- Bonus +5 ML por justificación robusta (>200 caracteres)
- Bonus +10 ML si coherence > 80
- Total máximo: 30 ML Coins por predicción
- Actualizar saldo de ML Coins del usuario inmediatamente
- Mostrar animación de monedas acumulándose
- Registrar transacción en progress_tracking

### CA-9: Sistema de Logros Narrativos
**Given** el estudiante completa predicciones exitosamente
**When** se evalúa progreso de logros
**Then** debe desbloquear:
- "Visionario Novato" (3 predicciones con coherence > 60): Badge bronce + 50 ML
- "Profeta Narrativo" (10 predicciones con coherence > 70): Badge plata + 100 ML
- "Oracle Curie" (20 predicciones con coherence > 80): Badge oro + 200 ML
- "Fundamentador Experto" (15 predicciones con grounding > 85): Badge especial
- "Creativo Histórico" (5 predicciones con creativity > 90): Badge arcoíris
- Notificación visual con celebración al desbloquear
- Actualización de perfil con nuevos badges

### CA-10: Historial de Predicciones con Análisis
**Given** el estudiante accede a su historial
**When** navega a la sección "Mis Predicciones"
**Then** debe mostrar:
- Lista cronológica de todas las predicciones realizadas
- Para cada predicción: fragmento, texto completo, scores, feedback IA
- Filtros: por fecha, por score, por nivel de creatividad
- Estadísticas generales: promedio coherencia, creatividad, fundamentación
- Gráfico de evolución de scores en el tiempo
- Descargar historial como PDF
- Compartir predicción destacada en perfil público

---

## Definition of Done

- [ ] Componente React `NarrativePrediction.tsx` implementado con TypeScript
- [ ] Sistema de highlighting de pistas contextuales con algoritmo de clasificación automática
- [ ] Editor de predicción con contador de palabras dinámico y validación en tiempo real
- [ ] Integración OpenAI GPT-4 para generación de alternativas y evaluación multi-dimensional
- [ ] Backend service: `POST /api/educational/prediction/evaluate` con validación robusta
- [ ] Backend service: `GET /api/educational/prediction/fragment/random` con exclusión de completados
- [ ] Backend service: `GET /api/educational/prediction/history` con paginación
- [ ] Algoritmo de scoring multi-dimensional con bonificaciones configurables
- [ ] UI de comparación predicción vs realidad con visualización side-by-side
- [ ] Animaciones de revelación con Framer Motion (fade-in, slide-up, confetti para logros)
- [ ] Base de datos: tabla `narrative_predictions` con campos de evaluación IA
- [ ] Base de datos: 15+ fragmentos narrativos de Marie Curie con pistas etiquetadas
- [ ] Registro en `progress_tracking` con métricas específicas de predicción
- [ ] Sistema de logros narrativos integrado con badges visuales
- [ ] Rate limiting: 15 predicciones por hora por usuario
- [ ] Monitoreo de costos OpenAI con alertas a $200/mes
- [ ] Content moderation para prevenir predicciones inapropiadas
- [ ] Tests unitarios: evaluación service, scoring algorithm (cobertura ≥85%)
- [ ] Tests de integración: flujo completo de predicción con mock de OpenAI
- [ ] Tests e2e: usuario completa predicción y recibe evaluación
- [ ] Documentación API con ejemplos de request/response OpenAI
- [ ] Documentación de criterios de evaluación de IA para transparencia educativa
- [ ] Responsive design: mobile, tablet, desktop con editor adaptativo
- [ ] Accesibilidad WCAG 2.1 AA: navegación por teclado, ARIA labels, contraste
- [ ] Performance: carga de fragmento < 1s, evaluación IA < 4s, animaciones 60fps
- [ ] Manejo de errores: timeout OpenAI, rate limit, validación fallida con mensajes claros

---

## Notas Técnicas

### Arquitectura

```
┌─────────────┐
│   React     │  NarrativePrediction.tsx
│  Frontend   │  - Editor de predicción
│             │  - Visualización de pistas
└──────┬──────┘  - Comparación resultados
       │
       │ HTTPS (JWT)
       ▼
┌─────────────┐
│ API Gateway │  /api/educational/prediction/*
│  (Express)  │  - Rate limiting
│             │  - Autenticación
└──────┬──────┘  - Validación de input
       │
       │
       ▼
┌─────────────┐
│ Prediction  │  narrative-prediction.service.ts
│  Service    │  - Lógica de evaluación
│             │  - Gestión de fragmentos
└──────┬──────┘  - Cálculo de scoring
       │
       ├─────────────────────┐
       │                     │
       ▼                     ▼
┌─────────────┐      ┌─────────────┐
│   OpenAI    │      │ PostgreSQL  │
│   GPT-4     │      │  gamilit_   │
│     API     │      │  platform   │
│             │      │             │
│ - Alternati-│      │ - narrative_│
│   vas       │      │   predictions│
│ - Evaluación│      │ - progress_ │
└─────────────┘      │   tracking  │
                     └─────────────┘
```

### Modelo de Datos

```typescript
interface NarrativeFragment {
  id: string;
  title: string;
  context: string; // Fragmento previo de la biografía (200-400 palabras)
  cliffhanger: string; // Punto de suspensión dramático
  contextualClues: Array<{
    text: string;
    type: 'temporal' | 'causal' | 'character_trait' | 'historical_fact';
    importance: 1 | 2 | 3; // 1=crítica, 2=importante, 3=secundaria
    highlightStart?: number; // Posición inicial en el texto para highlighting
    highlightEnd?: number; // Posición final en el texto
  }>;
  realOutcome: string; // Lo que realmente sucedió (revelado después)
  timeframe: string; // Época histórica (ej: "París, 1891")
  difficulty: 'easy' | 'medium' | 'hard'; // Complejidad del fragmento
  historicalContext?: string; // Contexto adicional opcional
  createdAt: Date;
  updatedAt: Date;
}

interface StudentPrediction {
  id: string;
  studentId: string;
  fragmentId: string;
  prediction: string; // 150-300 palabras
  justification: string; // Fundamentación de la predicción
  wordCount: number; // Calculado automáticamente
  submittedAt: Date;
  aiEvaluation?: {
    coherence: number; // 0-100: lógica y consistencia con contexto
    creativity: number; // 0-100: originalidad manteniendo plausibilidad
    grounding: number; // 0-100: uso efectivo de pistas contextuales
    overallScore: number; // Promedio de las 3 dimensiones
    feedback: string; // Feedback constructivo de 100-150 palabras
    alternativePredictions: string[]; // 3 predicciones generadas por GPT-4
    processingTime: number; // Milisegundos
  };
  coinsEarned: number; // ML Coins otorgados
  bonusDetails?: {
    baseCoins: number;
    lengthBonus: number;
    justificationBonus: number;
    coherenceBonus: number;
  };
  reflection?: string; // Reflexión opcional post-evaluación
}

interface PredictionHistory {
  studentId: string;
  totalPredictions: number;
  averageCoherence: number;
  averageCreativity: number;
  averageGrounding: number;
  totalCoinsEarned: number;
  predictions: StudentPrediction[];
  unlockedAchievements: string[];
}
```

### Integración OpenAI GPT-4

```typescript
// Backend: services/narrative-prediction-ai.service.ts
import OpenAI from 'openai';

export class NarrativePredictionAIService {
  private openai: OpenAI;
  private costTracker: CostTracker;

  constructor() {
    this.openai = new OpenAI({
      apiKey: process.env.OPENAI_API_KEY,
      timeout: 10000 // 10 segundos timeout
    });
    this.costTracker = new CostTracker(250); // Budget mensual $250
  }

  /**
   * Genera 3 predicciones alternativas plausibles usando GPT-4
   */
  async generateAlternativePredictions(
    fragment: NarrativeFragment
  ): Promise<string[]> {
    // Verificar presupuesto
    if (this.costTracker.isOverBudget()) {
      throw new Error('OpenAI monthly budget exceeded');
    }

    const prompt = `
Eres un experto en narrativa histórica y biografía de Marie Curie.

**CONTEXTO PREVIO:**
${fragment.context}

**PUNTO DE SUSPENSIÓN:**
${fragment.cliffhanger}

**PISTAS CONTEXTUALES:**
${fragment.contextualClues.map((c, i) =>
  `${i+1}. [${c.type.toUpperCase()}] ${c.text} (Importancia: ${c.importance}/3)`
).join('\n')}

**ÉPOCA HISTÓRICA:** ${fragment.timeframe}

**TAREA:**
Genera exactamente 3 predicciones plausibles de lo que podría suceder a continuación. Cada predicción debe tener entre 100-150 palabras.

**CRITERIOS PARA CADA PREDICCIÓN:**
1. Ser coherente con el contexto histórico y la época
2. Considerar al menos 2 de las pistas proporcionadas
3. Ser educativamente valiosa (enseñar algo sobre Marie Curie o su época)
4. Estar fundamentada en hechos históricos plausibles de finales del siglo XIX
5. Mostrar diferentes niveles de creatividad pero mantener verosimilitud
6. Usar lenguaje apropiado para estudiantes de 12-16 años

**FORMATO DE RESPUESTA:**
Devuelve un objeto JSON con este formato exacto:
{
  "predictions": [
    "Predicción 1 aquí...",
    "Predicción 2 aquí...",
    "Predicción 3 aquí..."
  ]
}

NO incluyas ningún texto adicional fuera del JSON.
    `;

    try {
      const startTime = Date.now();

      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: 'Eres un experto en historia de la ciencia y biografía de Marie Curie. Generas predicciones narrativas educativas y plausibles.'
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.7, // Balance creatividad/coherencia
        max_tokens: 800,
        response_format: { type: 'json_object' }
      });

      const processingTime = Date.now() - startTime;

      // Tracking de costos
      this.costTracker.recordRequest('gpt-4', response.usage);

      const result = JSON.parse(response.choices[0].message.content);

      // Validar estructura
      if (!result.predictions || result.predictions.length !== 3) {
        throw new Error('Invalid response format from GPT-4');
      }

      // Log para monitoreo
      console.log(`GPT-4 alternatives generated in ${processingTime}ms`);

      return result.predictions;

    } catch (error) {
      console.error('Error generating alternatives:', error);

      // Fallback: predicciones pre-escritas
      return this.getFallbackPredictions(fragment.id);
    }
  }

  /**
   * Evalúa la predicción del estudiante en múltiples dimensiones
   */
  async evaluatePrediction(
    fragment: NarrativeFragment,
    studentPrediction: string,
    justification: string
  ): Promise<AIEvaluation> {
    if (this.costTracker.isOverBudget()) {
      throw new Error('OpenAI monthly budget exceeded');
    }

    const prompt = `
Eres un evaluador educativo experto en comprensión lectora inferencial.

**CONTEXTO NARRATIVO:**
${fragment.context}

**SUSPENSIÓN:**
${fragment.cliffhanger}

**PISTAS CONTEXTUALES:**
${fragment.contextualClues.map(c => `- [${c.type}] ${c.text}`).join('\n')}

**PREDICCIÓN DEL ESTUDIANTE:**
"${studentPrediction}"

**JUSTIFICACIÓN DEL ESTUDIANTE:**
"${justification}"

**DESENLACE HISTÓRICO REAL:**
${fragment.realOutcome}

**TAREA DE EVALUACIÓN:**
Evalúa la predicción del estudiante en 3 dimensiones usando una escala de 0-100:

1. **COHERENCIA (0-100):**
   - ¿Es lógica y consistente con el contexto narrativo?
   - ¿Respeta la época histórica y el carácter de Marie Curie?
   - ¿Sigue una progresión causal razonable?

2. **CREATIVIDAD (0-100):**
   - ¿Demuestra pensamiento original?
   - ¿Va más allá de lo obvio manteniendo plausibilidad?
   - ¿Aporta una perspectiva interesante?

3. **FUNDAMENTACIÓN (0-100):**
   - ¿Usa las pistas contextuales efectivamente?
   - ¿La justificación apoya la predicción con evidencia?
   - ¿Demuestra análisis profundo del contexto?

**FEEDBACK CONSTRUCTIVO:**
Proporciona feedback de 100-150 palabras que:
- Resalte 2 fortalezas específicas de la predicción
- Sugiera 1 área de mejora concreta
- Sea motivador y educativo
- Use lenguaje apropiado para estudiantes de 12-16 años
- NO mencione el score numérico

**FORMATO DE RESPUESTA:**
Devuelve un objeto JSON con este formato exacto:
{
  "coherence": <número 0-100>,
  "creativity": <número 0-100>,
  "grounding": <número 0-100>,
  "feedback": "<texto del feedback>"
}

NO incluyas texto adicional fuera del JSON.
    `;

    try {
      const startTime = Date.now();

      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: 'Eres un evaluador educativo especializado en comprensión inferencial y pensamiento crítico. Evalúas predicciones narrativas de estudiantes con criterios pedagógicos rigurosos.'
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.3, // Baja para evaluaciones consistentes
        max_tokens: 400,
        response_format: { type: 'json_object' }
      });

      const processingTime = Date.now() - startTime;

      // Tracking de costos
      this.costTracker.recordRequest('gpt-4', response.usage);

      const evaluation = JSON.parse(response.choices[0].message.content);

      // Validar rangos
      if (
        evaluation.coherence < 0 || evaluation.coherence > 100 ||
        evaluation.creativity < 0 || evaluation.creativity > 100 ||
        evaluation.grounding < 0 || evaluation.grounding > 100
      ) {
        throw new Error('Invalid score ranges from GPT-4');
      }

      // Calcular score general
      evaluation.overallScore = Math.round(
        (evaluation.coherence + evaluation.creativity + evaluation.grounding) / 3
      );

      evaluation.processingTime = processingTime;

      console.log(`Prediction evaluated in ${processingTime}ms - Overall: ${evaluation.overallScore}`);

      return evaluation;

    } catch (error) {
      console.error('Error evaluating prediction:', error);

      // Fallback: evaluación heurística básica
      return this.getHeuristicEvaluation(
        fragment,
        studentPrediction,
        justification
      );
    }
  }

  /**
   * Predicciones de respaldo si GPT-4 falla
   */
  private getFallbackPredictions(fragmentId: string): string[] {
    // Base de datos de predicciones pre-escritas por fragmento
    const fallbacks = {
      default: [
        'Marie podría encontrarse con su hermana Bronislawa, quien había viajado desde Polonia preocupada por su salud. Esta visita traería apoyo emocional pero también recordatorios de las expectativas familiares.',
        'Un profesor de la Sorbona habría notado su dedicación excepcional y le ofrecería una beca parcial. Este giro cambiaría su situación financiera y validaría su esfuerzo académico.',
        'Marie descubriría una comunidad de estudiantes polacos en París que se apoyaban mutuamente. Este hallazgo le proporcionaría no solo ayuda material sino también un sentido de pertenencia en tierra extranjera.'
      ]
    };

    return fallbacks[fragmentId] || fallbacks.default;
  }

  /**
   * Evaluación heurística de respaldo
   */
  private getHeuristicEvaluation(
    fragment: NarrativeFragment,
    prediction: string,
    justification: string
  ): AIEvaluation {
    const wordCount = prediction.split(/\s+/).length;
    const cluesMentioned = fragment.contextualClues.filter(clue =>
      prediction.includes(clue.text) || justification.includes(clue.text)
    ).length;

    const coherence = Math.min(100, 50 + (cluesMentioned * 10));
    const creativity = Math.min(100, 40 + (wordCount > 200 ? 20 : 0));
    const grounding = Math.min(100, cluesMentioned * 20);

    return {
      coherence,
      creativity,
      grounding,
      overallScore: Math.round((coherence + creativity + grounding) / 3),
      feedback: 'Tu predicción muestra comprensión del contexto. Para mejorar, intenta incorporar más pistas específicas del texto y desarrolla con mayor detalle las conexiones causales.',
      processingTime: 0
    };
  }
}

/**
 * Tracking de costos de OpenAI
 */
class CostTracker {
  private monthlyBudget: number;
  private currentMonthSpend: number = 0;

  constructor(budgetUSD: number) {
    this.monthlyBudget = budgetUSD;
    this.loadCurrentSpend();
  }

  recordRequest(model: string, usage: any): void {
    const costs = {
      'gpt-4': { input: 0.03 / 1000, output: 0.06 / 1000 } // USD por token
    };

    const cost =
      (usage.prompt_tokens * costs[model].input) +
      (usage.completion_tokens * costs[model].output);

    this.currentMonthSpend += cost;
    this.saveCurrentSpend();

    if (this.currentMonthSpend > this.monthlyBudget * 0.8) {
      console.warn(`OpenAI spend at ${(this.currentMonthSpend / this.monthlyBudget * 100).toFixed(1)}% of budget`);
    }
  }

  isOverBudget(): boolean {
    return this.currentMonthSpend >= this.monthlyBudget;
  }

  private loadCurrentSpend(): void {
    // Cargar desde Redis o base de datos
  }

  private saveCurrentSpend(): void {
    // Guardar en Redis o base de datos
  }
}

interface AIEvaluation {
  coherence: number;
  creativity: number;
  grounding: number;
  overallScore: number;
  feedback: string;
  processingTime: number;
}
```

### Componente Frontend

```typescript
// components/educational/NarrativePrediction.tsx
import React, { useState, useEffect } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { Loader2, Sparkles, BookOpen, Lightbulb, TrendingUp } from 'lucide-react';

interface Props {
  onComplete?: (coinsEarned: number) => void;
}

export const NarrativePrediction: React.FC<Props> = ({ onComplete }) => {
  const [fragment, setFragment] = useState<NarrativeFragment | null>(null);
  const [prediction, setPrediction] = useState('');
  const [justification, setJustification] = useState('');
  const [showAlternatives, setShowAlternatives] = useState(false);
  const [alternatives, setAlternatives] = useState<string[]>([]);
  const [evaluation, setEvaluation] = useState<AIEvaluation | null>(null);
  const [showRealOutcome, setShowRealOutcome] = useState(false);
  const [isLoading, setIsLoading] = useState(false);
  const [isSubmitting, setIsSubmitting] = useState(false);

  const wordCount = prediction.trim().split(/\s+/).filter(w => w.length > 0).length;
  const isValidLength = wordCount >= 150 && wordCount <= 300;
  const justificationLength = justification.trim().length;
  const isValidJustification = justificationLength >= 50;

  const canSubmit = isValidLength && isValidJustification && !isSubmitting;

  useEffect(() => {
    loadFragment();
  }, []);

  const loadFragment = async () => {
    setIsLoading(true);
    try {
      const response = await fetch('/api/educational/prediction/fragment/random', {
        headers: {
          'Authorization': `Bearer ${localStorage.getItem('token')}`
        }
      });

      if (!response.ok) throw new Error('Failed to load fragment');

      const data = await response.json();
      setFragment(data);
    } catch (error) {
      console.error('Error loading fragment:', error);
      // TODO: Mostrar error toast
    } finally {
      setIsLoading(false);
    }
  };

  const loadAlternatives = async () => {
    if (alternatives.length > 0) {
      setShowAlternatives(!showAlternatives);
      return;
    }

    setIsLoading(true);
    try {
      const response = await fetch(
        `/api/educational/prediction/alternatives/${fragment.id}`,
        {
          headers: {
            'Authorization': `Bearer ${localStorage.getItem('token')}`
          }
        }
      );

      if (!response.ok) throw new Error('Failed to load alternatives');

      const data = await response.json();
      setAlternatives(data.alternatives);
      setShowAlternatives(true);
    } catch (error) {
      console.error('Error loading alternatives:', error);
    } finally {
      setIsLoading(false);
    }
  };

  const handleSubmitPrediction = async () => {
    setIsSubmitting(true);

    try {
      const response = await fetch('/api/educational/prediction/evaluate', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Authorization': `Bearer ${localStorage.getItem('token')}`
        },
        body: JSON.stringify({
          fragmentId: fragment.id,
          prediction: prediction.trim(),
          justification: justification.trim()
        })
      });

      if (!response.ok) {
        const error = await response.json();
        throw new Error(error.message || 'Evaluation failed');
      }

      const result = await response.json();

      setEvaluation(result.aiEvaluation);

      // Revelar desenlace real después de 2 segundos
      setTimeout(() => {
        setShowRealOutcome(true);
        if (onComplete) {
          onComplete(result.coinsEarned);
        }
      }, 2000);

    } catch (error) {
      console.error('Error submitting prediction:', error);
      // TODO: Mostrar error toast
    } finally {
      setIsSubmitting(false);
    }
  };

  const getWordCountColor = (): string => {
    if (wordCount < 150) return 'text-red-500';
    if (wordCount < 180) return 'text-yellow-500';
    if (wordCount <= 300) return 'text-green-500';
    return 'text-orange-500';
  };

  const getClueIcon = (type: string): string => {
    const icons = {
      temporal: '⏰',
      causal: '🔗',
      character_trait: '👤',
      historical_fact: '📜'
    };
    return icons[type] || '💡';
  };

  const getClueLabel = (type: string): string => {
    const labels = {
      temporal: 'Temporal',
      causal: 'Causal',
      character_trait: 'Carácter',
      historical_fact: 'Contexto Histórico'
    };
    return labels[type] || 'Pista';
  };

  if (isLoading && !fragment) {
    return (
      <div className="flex items-center justify-center min-h-[400px]">
        <Loader2 className="w-8 h-8 animate-spin text-purple-600" />
        <span className="ml-3 text-lg text-gray-600">Cargando fragmento narrativo...</span>
      </div>
    );
  }

  if (!fragment) {
    return (
      <div className="text-center py-12">
        <p className="text-gray-600">No se pudo cargar el fragmento. Por favor, intenta de nuevo.</p>
        <button
          onClick={loadFragment}
          className="mt-4 px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700"
        >
          Reintentar
        </button>
      </div>
    );
  }

  return (
    <div className="narrative-prediction max-w-6xl mx-auto p-6 space-y-6">
      {/* Header */}
      <div className="bg-gradient-to-r from-purple-600 to-indigo-600 rounded-xl p-6 text-white">
        <div className="flex items-center justify-between">
          <div className="flex items-center space-x-3">
            <BookOpen className="w-8 h-8" />
            <div>
              <h2 className="text-2xl font-bold">Predicción Narrativa</h2>
              <p className="text-purple-100">Marie Curie: {fragment.title}</p>
            </div>
          </div>
          <div className="text-right">
            <div className="text-sm text-purple-100">Tiempo estimado</div>
            <div className="text-xl font-bold">10-15 min</div>
          </div>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Narrativa principal */}
        <div className="lg:col-span-2 space-y-6">
          {/* Contexto narrativo */}
          <div className="bg-white rounded-xl shadow-md p-6">
            <div className="flex items-center space-x-2 mb-4">
              <Sparkles className="w-5 h-5 text-amber-500" />
              <h3 className="text-lg font-semibold text-gray-800">
                {fragment.timeframe}
              </h3>
            </div>

            <div className="prose prose-lg max-w-none">
              <p className="text-gray-700 leading-relaxed whitespace-pre-line">
                {fragment.context}
              </p>

              <p className="text-gray-800 font-medium leading-relaxed mt-4">
                {fragment.cliffhanger}
              </p>

              <div className="text-center my-6">
                <span className="inline-flex items-center text-3xl text-purple-600">
                  ⏸️ ¿QUÉ SUCEDERÁ A CONTINUACIÓN?
                </span>
              </div>
            </div>
          </div>

          {/* Campo de predicción */}
          <div className="bg-white rounded-xl shadow-md p-6">
            <div className="flex items-center space-x-2 mb-4">
              <Lightbulb className="w-5 h-5 text-yellow-500" />
              <h3 className="text-lg font-semibold text-gray-800">Tu Predicción</h3>
            </div>

            <textarea
              value={prediction}
              onChange={(e) => setPrediction(e.target.value)}
              placeholder="¿Qué crees que sucederá a continuación? Usa las pistas contextuales para fundamentar tu predicción..."
              className="w-full h-40 px-4 py-3 border-2 border-gray-200 rounded-lg focus:border-purple-500 focus:ring-2 focus:ring-purple-200 transition-all resize-none"
              maxLength={1000}
              disabled={evaluation !== null}
            />

            <div className="flex items-center justify-between mt-2">
              <div className={`text-sm font-medium ${getWordCountColor()}`}>
                {wordCount} / 150-300 palabras
                {wordCount < 150 && ' (mínimo no alcanzado)'}
                {wordCount > 300 && ' (máximo excedido)'}
              </div>
              {isValidLength && (
                <span className="text-green-600 text-sm font-medium">✓ Longitud válida</span>
              )}
            </div>
          </div>

          {/* Campo de justificación */}
          <div className="bg-white rounded-xl shadow-md p-6">
            <div className="flex items-center space-x-2 mb-4">
              <TrendingUp className="w-5 h-5 text-blue-500" />
              <h3 className="text-lg font-semibold text-gray-800">Justificación</h3>
            </div>

            <textarea
              value={justification}
              onChange={(e) => setJustification(e.target.value)}
              placeholder="¿Por qué crees que sucederá esto? ¿En qué pistas contextuales te basas? ¿Qué elementos del carácter de Marie apoyan tu predicción?"
              className="w-full h-32 px-4 py-3 border-2 border-gray-200 rounded-lg focus:border-purple-500 focus:ring-2 focus:ring-purple-200 transition-all resize-none"
              maxLength={500}
              disabled={evaluation !== null}
            />

            <div className="flex items-center justify-between mt-2">
              <div className={`text-sm font-medium ${justificationLength >= 50 ? 'text-green-600' : 'text-gray-400'}`}>
                {justificationLength} / 50 caracteres mínimos
              </div>
              {isValidJustification && (
                <span className="text-green-600 text-sm font-medium">✓ Justificación válida</span>
              )}
            </div>
          </div>

          {/* Botones de acción */}
          {!evaluation && (
            <div className="flex space-x-4">
              <button
                onClick={handleSubmitPrediction}
                disabled={!canSubmit}
                className={`
                  flex-1 py-3 px-6 rounded-lg font-semibold text-white
                  transition-all duration-200 flex items-center justify-center space-x-2
                  ${canSubmit
                    ? 'bg-purple-600 hover:bg-purple-700 shadow-lg hover:shadow-xl'
                    : 'bg-gray-300 cursor-not-allowed'
                  }
                `}
              >
                {isSubmitting ? (
                  <>
                    <Loader2 className="w-5 h-5 animate-spin" />
                    <span>Evaluando con IA...</span>
                  </>
                ) : (
                  <>
                    <span>📨</span>
                    <span>Enviar Predicción</span>
                  </>
                )}
              </button>

              <button
                onClick={loadAlternatives}
                className="px-6 py-3 bg-indigo-100 text-indigo-700 rounded-lg font-semibold hover:bg-indigo-200 transition-all"
              >
                🤖 {showAlternatives ? 'Ocultar' : 'Ver'} Alternativas IA
              </button>
            </div>
          )}

          {/* Predicciones alternativas de IA */}
          <AnimatePresence>
            {showAlternatives && alternatives.length > 0 && (
              <motion.div
                initial={{ opacity: 0, height: 0 }}
                animate={{ opacity: 1, height: 'auto' }}
                exit={{ opacity: 0, height: 0 }}
                className="bg-indigo-50 rounded-xl p-6"
              >
                <h3 className="text-lg font-semibold text-indigo-900 mb-4">
                  🤖 Predicciones Alternativas Generadas por IA
                </h3>
                <div className="space-y-4">
                  {alternatives.map((alt, idx) => (
                    <div key={idx} className="bg-white rounded-lg p-4 border-l-4 border-indigo-400">
                      <div className="text-sm font-semibold text-indigo-600 mb-2">
                        Alternativa {idx + 1}
                      </div>
                      <p className="text-gray-700">{alt}</p>
                    </div>
                  ))}
                </div>
              </motion.div>
            )}
          </AnimatePresence>

          {/* Evaluación de IA */}
          <AnimatePresence>
            {evaluation && (
              <motion.div
                initial={{ opacity: 0, scale: 0.95 }}
                animate={{ opacity: 1, scale: 1 }}
                className="bg-gradient-to-br from-purple-50 to-indigo-50 rounded-xl p-6 shadow-lg"
              >
                <h3 className="text-2xl font-bold text-purple-900 mb-6 flex items-center">
                  <Sparkles className="w-6 h-6 mr-2" />
                  Evaluación de tu Predicción
                </h3>

                <div className="grid grid-cols-3 gap-4 mb-6">
                  <ScoreBar
                    label="Coherencia"
                    score={evaluation.coherence}
                    color="purple"
                    icon="🎯"
                  />
                  <ScoreBar
                    label="Creatividad"
                    score={evaluation.creativity}
                    color="pink"
                    icon="✨"
                  />
                  <ScoreBar
                    label="Fundamentación"
                    score={evaluation.grounding}
                    color="blue"
                    icon="📚"
                  />
                </div>

                <div className="bg-white rounded-lg p-5 mb-6">
                  <h4 className="text-lg font-semibold text-gray-800 mb-3">
                    💬 Feedback de IA
                  </h4>
                  <p className="text-gray-700 leading-relaxed">{evaluation.feedback}</p>
                </div>

                <div className="bg-gradient-to-r from-amber-400 to-yellow-400 rounded-lg p-4 text-center">
                  <div className="text-3xl font-bold text-amber-900">
                    💰 +{evaluation.coinsEarned} ML Coins
                  </div>
                  <div className="text-sm text-amber-800 mt-1">
                    Score general: {evaluation.overallScore}/100
                  </div>
                </div>
              </motion.div>
            )}
          </AnimatePresence>

          {/* Desenlace real */}
          <AnimatePresence>
            {showRealOutcome && fragment.realOutcome && (
              <motion.div
                initial={{ opacity: 0, y: 30 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.3 }}
                className="bg-gradient-to-br from-emerald-50 to-teal-50 rounded-xl p-6 shadow-lg border-2 border-emerald-200"
              >
                <h3 className="text-2xl font-bold text-emerald-900 mb-4 flex items-center">
                  ✨ Lo que Realmente Sucedió
                </h3>

                <p className="text-gray-800 leading-relaxed text-lg mb-6">
                  {fragment.realOutcome}
                </p>

                <div className="bg-white rounded-lg p-5">
                  <h4 className="text-lg font-semibold text-gray-800 mb-3">
                    🔄 Comparación: Tu Predicción vs Realidad
                  </h4>

                  <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div className="border-l-4 border-purple-400 pl-4">
                      <div className="text-sm font-semibold text-purple-600 mb-2">
                        Tu Predicción
                      </div>
                      <p className="text-gray-600 text-sm line-clamp-4">
                        {prediction}
                      </p>
                    </div>

                    <div className="border-l-4 border-emerald-400 pl-4">
                      <div className="text-sm font-semibold text-emerald-600 mb-2">
                        Realidad Histórica
                      </div>
                      <p className="text-gray-600 text-sm line-clamp-4">
                        {fragment.realOutcome}
                      </p>
                    </div>
                  </div>
                </div>

                <button
                  onClick={loadFragment}
                  className="mt-6 w-full py-3 bg-emerald-600 text-white rounded-lg font-semibold hover:bg-emerald-700 transition-all"
                >
                  🔄 Probar con otro fragmento
                </button>
              </motion.div>
            )}
          </AnimatePresence>
        </div>

        {/* Panel lateral: Pistas contextuales */}
        <div className="lg:col-span-1">
          <div className="bg-white rounded-xl shadow-md p-6 sticky top-6">
            <h3 className="text-lg font-semibold text-gray-800 mb-4 flex items-center">
              <span className="text-2xl mr-2">🔍</span>
              Pistas Contextuales
            </h3>

            <div className="space-y-3">
              {fragment.contextualClues
                .sort((a, b) => a.importance - b.importance)
                .map((clue, idx) => (
                  <div
                    key={idx}
                    className={`
                      p-3 rounded-lg border-l-4
                      ${clue.importance === 1 ? 'bg-red-50 border-red-400' : ''}
                      ${clue.importance === 2 ? 'bg-amber-50 border-amber-400' : ''}
                      ${clue.importance === 3 ? 'bg-blue-50 border-blue-400' : ''}
                    `}
                  >
                    <div className="flex items-start space-x-2">
                      <span className="text-xl">{getClueIcon(clue.type)}</span>
                      <div className="flex-1">
                        <div className={`
                          text-xs font-semibold mb-1
                          ${clue.importance === 1 ? 'text-red-600' : ''}
                          ${clue.importance === 2 ? 'text-amber-600' : ''}
                          ${clue.importance === 3 ? 'text-blue-600' : ''}
                        `}>
                          {getClueLabel(clue.type)}
                          {clue.importance === 1 && ' - CRÍTICA'}
                          {clue.importance === 2 && ' - IMPORTANTE'}
                        </div>
                        <p className="text-sm text-gray-700">{clue.text}</p>
                      </div>
                    </div>
                  </div>
                ))}
            </div>

            <div className="mt-6 p-4 bg-purple-50 rounded-lg">
              <div className="text-sm font-semibold text-purple-800 mb-2">
                💡 Consejo
              </div>
              <p className="text-xs text-purple-700">
                Usa al menos 2-3 pistas en tu predicción para mejorar tu score de fundamentación.
              </p>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

// Componente auxiliar para barras de score
interface ScoreBarProps {
  label: string;
  score: number;
  color: 'purple' | 'pink' | 'blue';
  icon: string;
}

const ScoreBar: React.FC<ScoreBarProps> = ({ label, score, color, icon }) => {
  const colorClasses = {
    purple: 'bg-purple-500',
    pink: 'bg-pink-500',
    blue: 'bg-blue-500'
  };

  return (
    <div>
      <div className="flex items-center justify-between mb-2">
        <span className="text-sm font-semibold text-gray-700">
          {icon} {label}
        </span>
        <span className="text-lg font-bold text-gray-800">{score}</span>
      </div>
      <div className="h-3 bg-gray-200 rounded-full overflow-hidden">
        <motion.div
          initial={{ width: 0 }}
          animate={{ width: `${score}%` }}
          transition={{ duration: 1, ease: 'easeOut' }}
          className={`h-full ${colorClasses[color]}`}
        />
      </div>
      <div className="text-xs text-gray-500 mt-1">{score}/100</div>
    </div>
  );
};
```

### API Endpoints

```typescript
// Backend: routes/narrative-prediction.routes.ts
import express from 'express';
import { authenticate } from '../middleware/auth';
import { rateLimit } from '../middleware/rate-limit';
import { NarrativePredictionService } from '../services/narrative-prediction.service';
import { NarrativePredictionAIService } from '../services/narrative-prediction-ai.service';

const router = express.Router();
const predictionService = new NarrativePredictionService();
const aiService = new NarrativePredictionAIService();

/**
 * GET /api/educational/prediction/fragment/random
 * Obtiene un fragmento narrativo aleatorio que el usuario no haya completado
 */
router.get('/fragment/random',
  authenticate,
  async (req, res) => {
    try {
      const fragment = await predictionService.getRandomFragment(req.user.id);

      if (!fragment) {
        return res.status(404).json({
          error: 'No available fragments',
          message: 'Has completado todos los fragmentos disponibles'
        });
      }

      // NO incluir realOutcome en la respuesta inicial
      const { realOutcome, ...fragmentWithoutOutcome } = fragment;

      res.json(fragmentWithoutOutcome);

    } catch (error) {
      console.error('Error getting random fragment:', error);
      res.status(500).json({ error: 'Internal server error' });
    }
  }
);

/**
 * GET /api/educational/prediction/alternatives/:fragmentId
 * Genera predicciones alternativas con GPT-4
 */
router.get('/alternatives/:fragmentId',
  authenticate,
  rateLimit({ windowMs: 60000, max: 10 }), // 10 requests/min
  async (req, res) => {
    try {
      const { fragmentId } = req.params;

      const fragment = await predictionService.getFragment(fragmentId);

      if (!fragment) {
        return res.status(404).json({ error: 'Fragment not found' });
      }

      const alternatives = await aiService.generateAlternativePredictions(fragment);

      res.json({ alternatives });

    } catch (error) {
      console.error('Error generating alternatives:', error);

      if (error.message.includes('budget')) {
        return res.status(503).json({
          error: 'Service temporarily unavailable',
          message: 'Límite de IA alcanzado. Intenta más tarde.'
        });
      }

      res.status(500).json({ error: 'Internal server error' });
    }
  }
);

/**
 * POST /api/educational/prediction/evaluate
 * Evalúa la predicción del estudiante con IA
 */
router.post('/evaluate',
  authenticate,
  rateLimit({ windowMs: 3600000, max: 15 }), // 15 requests/hour
  async (req, res) => {
    try {
      const { fragmentId, prediction, justification } = req.body;

      // Validación de input
      if (!fragmentId || !prediction || !justification) {
        return res.status(400).json({
          error: 'Missing required fields',
          required: ['fragmentId', 'prediction', 'justification']
        });
      }

      // Validar longitud de predicción
      const wordCount = prediction.trim().split(/\s+/).filter(w => w.length > 0).length;
      if (wordCount < 150 || wordCount > 300) {
        return res.status(400).json({
          error: 'Invalid word count',
          message: 'La predicción debe tener entre 150-300 palabras',
          current: wordCount
        });
      }

      // Validar longitud de justificación
      const justificationLength = justification.trim().length;
      if (justificationLength < 50) {
        return res.status(400).json({
          error: 'Invalid justification length',
          message: 'La justificación debe tener al menos 50 caracteres',
          current: justificationLength
        });
      }

      // Sanitizar texto
      const sanitizedPrediction = prediction.trim();
      const sanitizedJustification = justification.trim();

      // Content moderation básica
      if (containsInappropriateContent(sanitizedPrediction) ||
          containsInappropriateContent(sanitizedJustification)) {
        return res.status(400).json({
          error: 'Inappropriate content detected',
          message: 'El contenido contiene palabras inapropiadas'
        });
      }

      const fragment = await predictionService.getFragment(fragmentId);

      if (!fragment) {
        return res.status(404).json({ error: 'Fragment not found' });
      }

      // Verificar si ya existe predicción para este fragmento
      const existing = await predictionService.getUserPrediction(
        req.user.id,
        fragmentId
      );

      if (existing) {
        return res.status(409).json({
          error: 'Prediction already exists',
          message: 'Ya has enviado una predicción para este fragmento'
        });
      }

      // Evaluar con GPT-4
      const evaluation = await aiService.evaluatePrediction(
        fragment,
        sanitizedPrediction,
        sanitizedJustification
      );

      // Calcular ML Coins
      const coinsEarned = calculatePredictionScore(
        evaluation,
        wordCount,
        justificationLength
      );

      // Guardar en base de datos
      const savedPrediction = await predictionService.savePrediction({
        studentId: req.user.id,
        fragmentId,
        prediction: sanitizedPrediction,
        justification: sanitizedJustification,
        wordCount,
        aiEvaluation: evaluation,
        coinsEarned
      });

      // Actualizar ML Coins del usuario
      await predictionService.addMLCoins(req.user.id, coinsEarned);

      // Verificar logros
      const achievements = await predictionService.checkAchievements(req.user.id);

      res.json({
        id: savedPrediction.id,
        aiEvaluation: {
          ...evaluation,
          coinsEarned
        },
        realOutcome: fragment.realOutcome,
        achievements: achievements.newlyUnlocked
      });

    } catch (error) {
      console.error('Error evaluating prediction:', error);

      if (error.message.includes('budget')) {
        return res.status(503).json({
          error: 'Service temporarily unavailable',
          message: 'Límite de evaluaciones IA alcanzado. Intenta más tarde.'
        });
      }

      res.status(500).json({ error: 'Internal server error' });
    }
  }
);

/**
 * GET /api/educational/prediction/history
 * Obtiene el historial de predicciones del usuario
 */
router.get('/history',
  authenticate,
  async (req, res) => {
    try {
      const { page = 1, limit = 10, sortBy = 'submittedAt' } = req.query;

      const history = await predictionService.getUserHistory(
        req.user.id,
        {
          page: parseInt(page as string),
          limit: parseInt(limit as string),
          sortBy: sortBy as string
        }
      );

      res.json(history);

    } catch (error) {
      console.error('Error getting history:', error);
      res.status(500).json({ error: 'Internal server error' });
    }
  }
);

/**
 * GET /api/educational/prediction/statistics
 * Obtiene estadísticas del usuario
 */
router.get('/statistics',
  authenticate,
  async (req, res) => {
    try {
      const stats = await predictionService.getUserStatistics(req.user.id);
      res.json(stats);

    } catch (error) {
      console.error('Error getting statistics:', error);
      res.status(500).json({ error: 'Internal server error' });
    }
  }
);

/**
 * Calcula el score de ML Coins basado en la evaluación
 */
function calculatePredictionScore(
  aiEvaluation: AIEvaluation,
  wordCount: number,
  justificationLength: number
): number {
  const overallScore = aiEvaluation.overallScore; // 0-100

  // Base: 0-20 ML Coins basado en score general
  let mlCoins = Math.round((overallScore / 100) * 20);

  // Bonus por longitud óptima (200-250 palabras)
  if (wordCount >= 200 && wordCount <= 250) {
    mlCoins += 5;
  }

  // Bonus por justificación robusta (>200 caracteres)
  if (justificationLength > 200) {
    mlCoins += 5;
  }

  // Bonus por coherencia excepcional
  if (aiEvaluation.coherence > 80) {
    mlCoins += 10;
  }

  // Asegurar rango 5-30
  return Math.max(5, Math.min(30, mlCoins));
}

/**
 * Content moderation básica
 */
function containsInappropriateContent(text: string): boolean {
  const inappropriateWords = [
    // Lista de palabras inapropiadas
    // TODO: Implementar lista más completa o usar servicio externo
  ];

  const lowerText = text.toLowerCase();
  return inappropriateWords.some(word => lowerText.includes(word));
}

export default router;
```

### Wireframe ASCII

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│  🔮 PREDICCIÓN NARRATIVA - Marie Curie en París                       ⏱ 10-15 min  │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                       │
│  ┌──────────────────────────────────────────────────┬──────────────────────────────┐│
││  │  📖 París, 1891                                  │  🔍 Pistas Contextuales      ││
││  │                                                  │                              ││
││  │  Marie llegó a París con apenas 24 años y muy   │  ⏰ TEMPORAL - CRÍTICA        ││
││  │  poco dinero. Su habitación en el Barrio Latino │  ┌──────────────────────────┐││
││  │  era diminuta y helada. A menudo pasaba hambre  │  │ Época: 1891, Marie tiene │││
││  │  para ahorrar en alimentos y comprar libros.    │  │ 24 años, recién llegada  │││
││  │  Una noche, mientras estudiaba bajo la tenue    │  │ a París                  │││
││  │  luz de una vela, escuchó golpes en su puerta.  │  └──────────────────────────┘││
││  │  Al abrir, encontró a...                        │                              ││
││  │                                                  │  👤 CARÁCTER - IMPORTANTE    ││
││  │  ... ⏸️ ¿QUÉ SUCEDERÁ A CONTINUACIÓN?           │  ┌──────────────────────────┐││
││  │                                                  │  │ Determinada, indepen-    │││
││  ├──────────────────────────────────────────────────┤  │ diente, orgullosa, no   │││
││  │  🔮 Tu Predicción: [185/150-300 palabras] ✅     │  │ acepta caridad fácilmente│││
││  │  ┌────────────────────────────────────────────┐ │  └──────────────────────────┘││
││  │  │ Creo que al abrir la puerta, Marie        │ │                              ││
││  │  │ encontró a su hermana Bronislawa, quien   │ │  📜 CONTEXTO - IMPORTANTE    ││
││  │  │ había viajado desde Polonia preocupada    │ │  ┌──────────────────────────┐││
││  │  │ por las cartas donde Marie mencionaba su  │ │  │ Estudiando en la Sorbona,│││
││  │  │ situación precaria. Sin embargo, Marie    │ │  │ situación económica muy  │││
││  │  │ inicialmente rechazaría la ayuda,         │ │  │ precaria, familia está   │││
││  │  │ mostrando su característico orgullo...    │ │  │ en Polonia               │││
││  │  │                                           │ │  └──────────────────────────┘││
││  │  │ [Texto continúa...]                       │ │                              ││
││  │  └────────────────────────────────────────────┘ │  🔗 CAUSAL                   ││
││  │                                                  │  ┌──────────────────────────┐││
││  │  💭 Justificación: [120 caracteres] ✅           │  │ Visitante inesperado en  │││
││  │  ┌────────────────────────────────────────────┐ │  │ la noche - evento que    │││
││  │  │ Las pistas indican que Marie mantenía     │ │  │ interrumpe su rutina     │││
││  │  │ correspondencia con su familia y su       │ │  └──────────────────────────┘││
││  │  │ hermana era muy cercana. El carácter      │ │                              ││
││  │  │ orgulloso de Marie sugiere que...         │ │  💡 Consejo                  ││
││  │  └────────────────────────────────────────────┘ │  ┌──────────────────────────┐││
││  │                                                  │  │ Usa al menos 2-3 pistas  │││
││  │  [📨 Enviar Predicción]  [🤖 Ver Alternativas]  │  │ en tu predicción para    │││
││  │                                                  │  │ mejorar tu score de      │││
││  │  💰 Potencial: 15-30 ML Coins según evaluación  │  │ fundamentación.          │││
││  │                                                  │  └──────────────────────────┘││
│  └──────────────────────────────────────────────────┴──────────────────────────────┘│
│                                                                                       │
│  ╔═══════════════════════════════════════════════════════════════════════════════╗  │
│  ║  📊 EVALUACIÓN DE TU PREDICCIÓN                                               ║  │
│  ╠═══════════════════════════════════════════════════════════════════════════════╣  │
│  ║                                                                               ║  │
│  ║  🎯 Coherencia        ████████████████████░░  85/100                          ║  │
│  ║  ✨ Creatividad       ███████████████░░░░░░░  72/100                          ║  │
│  ║  📚 Fundamentación    ██████████████████████  92/100                          ║  │
│  ║                                                                               ║  │
│  ║  💬 Feedback de IA:                                                           ║  │
│  ║  ┌─────────────────────────────────────────────────────────────────────────┐ ║  │
│  ║  │ Excelente predicción que demuestra comprensión profunda del contexto    │ ║  │
│  ║  │ histórico. Tu análisis del carácter orgulloso de Marie es muy acertado  │ ║  │
│  ║  │ y usaste efectivamente las pistas temporales y de carácter. Para        │ ║  │
│  ║  │ mejorar, podrías explorar más opciones creativas manteniendo la         │ ║  │
│  ║  │ plausibilidad histórica. ¡Sigue así!                                    │ ║  │
│  ║  └─────────────────────────────────────────────────────────────────────────┘ ║  │
│  ║                                                                               ║  │
│  ║  ┌─────────────────────────────────────────────────────────────────────────┐ ║  │
│  ║  │               💰 +28 ML Coins Ganados                                   │ ║  │
│  ║  │               Score General: 83/100                                     │ ║  │
│  ║  └─────────────────────────────────────────────────────────────────────────┘ ║  │
│  ╚═══════════════════════════════════════════════════════════════════════════════╝  │
│                                                                                       │
│  ╔═══════════════════════════════════════════════════════════════════════════════╗  │
│  ║  ✨ LO QUE REALMENTE SUCEDIÓ                                                  ║  │
│  ╠═══════════════════════════════════════════════════════════════════════════════╣  │
│  ║                                                                               ║  │
│  ║  Al abrir la puerta, Marie encontró al portero del edificio quien le         ║  │
│  ║  entregaba un paquete enviado por su padre. Contenía abrigos de invierno     ║  │
│  ║  y algo de dinero. Aunque su primer impulso fue rechazarlo por orgullo,      ║  │
│  ║  el frío extremo de ese invierno la convenció de aceptar la ayuda familiar.  ║  │
│  ║  Esta humilde aceptación marcó un punto de inflexión en su capacidad para    ║  │
│  ║  balancear independencia con la necesidad de apoyo ocasional.                ║  │
│  ║                                                                               ║  │
│  ║  🔄 Comparación: Tu Predicción vs Realidad                                   ║  │
│  ║  ┌──────────────────────────────────────┬─────────────────────────────────┐  ║  │
│  ║  │ Tu Predicción                        │ Realidad Histórica              │  ║  │
│  ║  ├──────────────────────────────────────┼─────────────────────────────────┤  ║  │
│  ║  │ Visitante: Hermana Bronislawa        │ Visitante: Portero con paquete  │  ║  │
│  ║  │ Motivo: Preocupación familiar ✅      │ Motivo: Entrega de padre ✅     │  ║  │
│  ║  │ Reacción: Orgullo inicial ✅          │ Reacción: Orgullo vencido ✅    │  ║  │
│  ║  │ Resultado: Rechaza ayuda             │ Resultado: Acepta por necesidad │  ║  │
│  ║  └──────────────────────────────────────┴─────────────────────────────────┘  ║  │
│  ║                                                                               ║  │
│  ║  [🔄 Probar con otro fragmento]                                               ║  │
│  ╚═══════════════════════════════════════════════════════════════════════════════╝  │
│                                                                                       │
│  🏆 LOGROS DESBLOQUEADOS:                                                             │
│  ┌──────────────────────────────────────────────────────────────────────────────┐   │
│  │  ⭐ "Fundamentador Experto" - 15 predicciones con grounding > 85             │   │
│  │  💎 +150 ML Coins de Bonus                                                   │   │
│  └──────────────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

### Fórmula de Puntuación

```typescript
/**
 * Calcula los ML Coins ganados por una predicción
 *
 * Componentes:
 * - Base Score (0-20 ML): Basado en score general de IA (0-100)
 * - Length Bonus (+5 ML): Si predicción tiene longitud óptima (200-250 palabras)
 * - Justification Bonus (+5 ML): Si justificación es robusta (>200 caracteres)
 * - Coherence Bonus (+10 ML): Si coherencia > 80
 *
 * Rango total: 5-30 ML Coins
 */
function calculatePredictionScore(
  aiEvaluation: AIEvaluation,
  wordCount: number,
  justificationLength: number
): number {
  const overallScore = aiEvaluation.overallScore; // 0-100

  // Base: score general convertido a 0-20 ML Coins
  let baseCoins = Math.round((overallScore / 100) * 20);

  // Bonus por longitud óptima (200-250 palabras)
  const lengthBonus = (wordCount >= 200 && wordCount <= 250) ? 5 : 0;

  // Bonus por justificación robusta (>200 caracteres)
  const justificationBonus = justificationLength > 200 ? 5 : 0;

  // Bonus por coherencia excepcional (>80)
  const coherenceBonus = aiEvaluation.coherence > 80 ? 10 : 0;

  // Total
  let totalCoins = baseCoins + lengthBonus + justificationBonus + coherenceBonus;

  // Asegurar rango 5-30 (mínimo 5 ML para participación)
  totalCoins = Math.max(5, Math.min(30, totalCoins));

  return totalCoins;
}

/**
 * Ejemplos de scoring:
 *
 * Caso 1: Predicción excelente
 * - overallScore: 90 → baseCoins: 18
 * - wordCount: 230 → lengthBonus: 5
 * - justificationLength: 250 → justificationBonus: 5
 * - coherence: 92 → coherenceBonus: 10
 * - Total: 38 → capped at 30 ML ✓
 *
 * Caso 2: Predicción promedio
 * - overallScore: 60 → baseCoins: 12
 * - wordCount: 180 → lengthBonus: 0
 * - justificationLength: 180 → justificationBonus: 0
 * - coherence: 65 → coherenceBonus: 0
 * - Total: 12 ML ✓
 *
 * Caso 3: Predicción mínima
 * - overallScore: 30 → baseCoins: 6
 * - wordCount: 160 → lengthBonus: 0
 * - justificationLength: 80 → justificationBonus: 0
 * - coherence: 35 → coherenceBonus: 0
 * - Total: 6 ML ✓
 *
 * Caso 4: Predicción muy baja
 * - overallScore: 15 → baseCoins: 3
 * - No bonuses
 * - Total: 3 → bumped to 5 ML (mínimo garantizado) ✓
 */
```

### Schema de Base de Datos

```sql
-- Tabla de fragmentos narrativos
CREATE TABLE narrative_fragments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(200) NOT NULL,
  context TEXT NOT NULL,
  cliffhanger TEXT NOT NULL,
  real_outcome TEXT NOT NULL,
  timeframe VARCHAR(100) NOT NULL,
  difficulty VARCHAR(20) NOT NULL CHECK (difficulty IN ('easy', 'medium', 'hard')),
  contextual_clues JSONB NOT NULL, -- Array de objetos de pistas
  historical_context TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de predicciones de estudiantes
CREATE TABLE narrative_predictions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  fragment_id UUID NOT NULL REFERENCES narrative_fragments(id) ON DELETE CASCADE,
  prediction TEXT NOT NULL,
  justification TEXT NOT NULL,
  word_count INTEGER NOT NULL,
  submitted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,

  -- Evaluación de IA
  ai_coherence INTEGER CHECK (ai_coherence >= 0 AND ai_coherence <= 100),
  ai_creativity INTEGER CHECK (ai_creativity >= 0 AND ai_creativity <= 100),
  ai_grounding INTEGER CHECK (ai_grounding >= 0 AND ai_grounding <= 100),
  ai_overall_score INTEGER CHECK (ai_overall_score >= 0 AND ai_overall_score <= 100),
  ai_feedback TEXT,
  ai_processing_time INTEGER, -- milisegundos

  -- Recompensas
  coins_earned INTEGER NOT NULL DEFAULT 0,
  bonus_details JSONB, -- Desglose de bonificaciones

  -- Reflexión opcional
  reflection TEXT,

  -- Índice compuesto para prevenir duplicados
  UNIQUE(student_id, fragment_id)
);

-- Tabla de predicciones alternativas generadas por IA (cache)
CREATE TABLE ai_alternative_predictions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  fragment_id UUID NOT NULL REFERENCES narrative_fragments(id) ON DELETE CASCADE,
  alternatives JSONB NOT NULL, -- Array de 3 predicciones
  generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP WITH TIME ZONE NOT NULL, -- Cache 48 horas

  UNIQUE(fragment_id)
);

-- Índices para performance
CREATE INDEX idx_predictions_student ON narrative_predictions(student_id);
CREATE INDEX idx_predictions_fragment ON narrative_predictions(fragment_id);
CREATE INDEX idx_predictions_submitted ON narrative_predictions(submitted_at DESC);
CREATE INDEX idx_predictions_score ON narrative_predictions(ai_overall_score DESC);

CREATE INDEX idx_fragments_difficulty ON narrative_fragments(difficulty);

-- Trigger para actualizar updated_at
CREATE OR REPLACE FUNCTION update_narrative_fragments_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = CURRENT_TIMESTAMP;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER narrative_fragments_updated_at
  BEFORE UPDATE ON narrative_fragments
  FOR EACH ROW
  EXECUTE FUNCTION update_narrative_fragments_updated_at();

-- Función para limpiar cache expirado
CREATE OR REPLACE FUNCTION cleanup_expired_alternatives()
RETURNS void AS $$
BEGIN
  DELETE FROM ai_alternative_predictions
  WHERE expires_at < CURRENT_TIMESTAMP;
END;
$$ LANGUAGE plpgsql;

-- Vista para estadísticas de usuario
CREATE VIEW user_prediction_stats AS
SELECT
  student_id,
  COUNT(*) as total_predictions,
  ROUND(AVG(ai_coherence), 2) as avg_coherence,
  ROUND(AVG(ai_creativity), 2) as avg_creativity,
  ROUND(AVG(ai_grounding), 2) as avg_grounding,
  ROUND(AVG(ai_overall_score), 2) as avg_overall_score,
  SUM(coins_earned) as total_coins_earned,
  MAX(ai_overall_score) as best_score,
  MIN(submitted_at) as first_prediction_at,
  MAX(submitted_at) as last_prediction_at
FROM narrative_predictions
GROUP BY student_id;
```

### Dependencias

**Técnicas:**
- Módulo 1: Sistema de puntuación base y ML Coins
- US-001-02: Base de datos PostgreSQL gamilit_platform
- US-002-01/02: Sistema de autenticación JWT
- US-004-02: Sistema de economía ML Coins
- **Externa crítica**: OpenAI GPT-4 API
- **Externa crítica**: Content database con 15+ fragmentos biográficos de Marie Curie

**Funcionales:**
- Sistema de logros y badges para notificaciones
- Progress tracking para registro de actividad
- Rate limiting middleware
- Content moderation service

**Bibliotecas:**
- `openai@^4.20.0`: Cliente oficial OpenAI
- `framer-motion@^10.16.0`: Animaciones React
- `lucide-react@^0.294.0`: Iconos
- `date-fns@^2.30.0`: Manejo de fechas

### Consideraciones de Seguridad

1. **Rate Limiting Estricto:**
   - Evaluaciones: 15 requests/hora por usuario
   - Alternativas: 10 requests/minuto por usuario
   - Previene abuso de API de OpenAI

2. **Validación de Input:**
   - Longitud de predicción: 150-300 palabras
   - Longitud de justificación: 50-500 caracteres
   - Sanitización de texto HTML
   - Validación de caracteres especiales

3. **Content Moderation:**
   - Filtro de palabras inapropiadas
   - Detección de spam o texto sin sentido
   - Prevención de inyección de prompts maliciosos

4. **Presupuesto OpenAI:**
   - Límite mensual: $250
   - Alertas al 80% del presupuesto
   - Fallback a evaluación heurística si excede presupuesto
   - Tracking de costos por request

5. **Protección de Datos:**
   - No almacenar contenido sensible en logs
   - Anonimizar datos para análisis
   - Encriptación de predicciones del estudiante
   - Cumplimiento GDPR para menores

6. **Autenticación:**
   - JWT requerido para todas las rutas
   - Verificación de estudiante activo
   - Validación de ownership de predicciones

### Performance

**Targets:**
- Carga de fragmento: < 1 segundo
- Generación de alternativas: < 5 segundos
- Evaluación con IA: < 4 segundos
- Animaciones UI: 60fps consistente
- Total time to interactive: < 2 segundos

**Optimizaciones:**
1. **Caching:**
   - Alternativas de IA: cache 48 horas
   - Fragmentos: cache en memoria
   - Pistas contextuales pre-procesadas

2. **Procesamiento Asíncrono:**
   - Evaluación de IA en background
   - Actualización de ML Coins sin bloquear UI
   - Verificación de logros asíncrona

3. **Lazy Loading:**
   - Fragmentos históricos cargados bajo demanda
   - Imágenes con lazy loading
   - Code splitting de componentes

4. **Database Queries:**
   - Índices en campos de búsqueda frecuente
   - Vista materializada para estadísticas
   - Paginación de historial (limit 10)

5. **Bundle Optimization:**
   - Tree shaking de dependencias no usadas
   - Compresión Gzip/Brotli
   - CDN para assets estáticos

### Testing Strategy

**Unit Tests (≥85% coverage):**
- `calculatePredictionScore()`: Todos los casos edge
- `NarrativePredictionAIService.evaluatePrediction()`: Mock de OpenAI
- `NarrativePredictionService.savePrediction()`: Validación de datos
- Validadores de input: word count, justification length
- Content moderation filters

**Integration Tests:**
- Flujo completo: cargar fragmento → predecir → evaluar → recompensar
- Integración OpenAI con VCR para grabar/reproducir responses
- Rate limiting: verificar límites funcionan correctamente
- Database transactions: rollback en caso de error

**E2E Tests:**
- Usuario completa predicción y recibe evaluación
- Usuario ve predicciones alternativas de IA
- Usuario desbloquea logro tras múltiples predicciones
- Manejo de errores: timeout OpenAI, budget exceeded
- Responsive design en mobile y desktop

**Load Tests:**
- 50 requests concurrentes a `/evaluate`
- Verificar rate limiting bajo carga
- Monitorear tiempos de respuesta OpenAI
- Estrés test de database con 10k predicciones

---

## Progreso Actual

**Estado**: ⏳ Pendiente
**Implementación**: 0%
**Testing**: 0%

### Próximos Pasos
1. **Preparación de Contenido (Sprint 6, Semana 1)**
   - Crear base de datos de 15+ fragmentos biográficos de Marie Curie
   - Etiquetar pistas contextuales para cada fragmento
   - Validar desenlaces históricos con fuentes confiables
   - Escribir 3 predicciones de fallback por fragmento

2. **Configuración de Infraestructura (Sprint 6, Semana 1)**
   - Configurar cuenta OpenAI y obtener API key
   - Implementar CostTracker para monitoreo de presupuesto
   - Configurar alertas de presupuesto (80%, 100%)
   - Setup de rate limiting con Redis

3. **Backend Development (Sprint 6, Semana 2)**
   - Implementar `NarrativePredictionAIService` con OpenAI
   - Desarrollar algoritmo de evaluación multi-dimensional
   - Crear endpoints: `/fragment/random`, `/evaluate`, `/alternatives`
   - Implementar sistema de scoring con bonificaciones

4. **Frontend Development (Sprint 6, Semana 3)**
   - Construir componente `NarrativePrediction.tsx`
   - Implementar editor con contador de palabras
   - Desarrollar UI de comparación predicción vs realidad
   - Integrar animaciones con Framer Motion

5. **Testing & QA (Sprint 6, Semana 4)**
   - Unit tests para evaluación IA y scoring
   - Integration tests con mocks de OpenAI
   - E2E tests de flujo completo
   - Load testing y optimización de performance

6. **Documentación & Launch (Sprint 6, Semana 4)**
   - Documentar API con ejemplos de OpenAI
   - Crear guía pedagógica de evaluación IA
   - Manual de troubleshooting para errores comunes
   - Deploy a staging y pruebas con usuarios beta
