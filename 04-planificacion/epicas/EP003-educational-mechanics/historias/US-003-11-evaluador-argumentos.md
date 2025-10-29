# US-003-11: Evaluador de Argumentos

**ID**: US-003-11
**Título**: Evaluador de Argumentos - Análisis Crítico de Razonamiento Científico
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 3 - Comprensión Crítica
**Sprint**: Sprint 8
**Story Points**: 16
**Prioridad**: Alta
**Estado**: ✅ COMPLETADO

---

## Historia de Usuario

**Como** estudiante desarrollando pensamiento crítico
**Quiero** evaluar la validez de argumentos históricos y científicos sobre Marie Curie identificando premisas, evidencias y falacias lógicas con validación de IA
**Para** desarrollar habilidades de razonamiento crítico, análisis lógico y capacidad de discernir argumentos sólidos de débiles en contextos académicos y cotidianos

---

## Valor de Negocio

Esta mecánica proporciona valor estratégico diferenciado al abordar:

- **Pensamiento Crítico del Siglo XXI**: Desarrolla competencias esenciales para evaluar información en la era de desinformación, fake news y argumentos engañosos en redes sociales
- **Competencia PISA de Alfabetización Crítica**: Entrena específicamente la capacidad de "evaluar calidad y credibilidad de argumentos" evaluada en pruebas internacionales
- **Diferenciación Competitiva**: Primera plataforma educativa K-12 que combina análisis estructurado de argumentos (premisa-evidencia-conclusión) con detección de falacias lógicas validada por IA
- **Transferencia al Mundo Real**: Habilidades aplicables a debates, ensayos argumentativos, análisis de noticias, y toma de decisiones informadas
- **Engagement con Contexto Histórico**: Usar argumentos reales de la época de Marie Curie (sesgos de género, escepticismo científico) aumenta relevancia y conexión emocional
- **Metacognición Explícita**: La estructura PAC (Premisa-Argumento-Conclusión) hace visible el proceso de razonamiento lógico
- **Escalabilidad IA**: GPT-4 genera argumentos nuevos y evalúa análisis sin necesidad de respuestas precargadas

**ROI Educativo Esperado**: Incremento del 42% en capacidad de análisis argumentativo, mejora del 35% en detección de falacias lógicas, y aumento del 50% en calidad de escritura argumentativa (estudios de pensamiento crítico con IA).

---

## Descripción de la Mecánica

La mecánica **MC-11: Evaluate Arguments** presenta al estudiante argumentos históricos y científicos relacionados con Marie Curie (debates sobre radiactividad, escepticismo hacia investigadoras mujeres, controversias sobre Nobel, etc.). El estudiante debe:

1. **Identificar la estructura del argumento** (premisa, evidencias, conclusión)
2. **Evaluar la validez lógica** de cada componente
3. **Detectar falacias lógicas** comunes (ad hominem, falsa analogía, generalización apresurada, etc.)
4. **Calificar la fortaleza** del argumento en escalas de 1-5
5. **Justificar su evaluación** con razonamiento crítico
6. **Validar con IA** que analiza la profundidad del análisis y precisión de la detección de falacias

El sistema presenta argumentos estructurados con componentes identificables, permite al estudiante diseccionarlos visualmente, y proporciona feedback pedagógico detallado sobre su capacidad analítica.

---

## Criterios de Aceptación

### CA-01: Presentación de Argumento Estructurado
**Given** que el estudiante accede a la mecánica de evaluación de argumentos
**When** se carga la interfaz
**Then** el sistema debe:
- Mostrar un argumento histórico/científico sobre Marie Curie (300-500 palabras)
- Presentar el argumento en formato visual estructurado con 3 secciones diferenciadas:
  - **Premisa/Afirmación Principal**: Card con fondo azul claro
  - **Evidencias/Razonamientos**: Cards con fondo verde claro (pueden ser múltiples)
  - **Conclusión**: Card con fondo morado claro
- Incluir temporizador de 18 minutos con pausado opcional
- Mostrar instrucciones: "Analiza este argumento identificando fortalezas, debilidades y posibles falacias"
- Indicar contexto histórico (fecha, autor, situación) en panel lateral
- Incluir tooltip educativo: "¿Qué es un argumento lógico?" con definición breve
- Responsive design con scroll vertical en móvil

### CA-02: Herramienta de Disección de Argumentos
**Given** que el estudiante está leyendo el argumento
**When** interactúa con cada componente
**Then** el sistema debe:
- Permitir hacer clic en cada card (premisa, evidencias, conclusión) para analizarla
- Al seleccionar una card, expandirla con animación y mostrar controles de evaluación:
  - **Slider de Validez**: "¿Qué tan válida es esta afirmación?" (1-5 estrellas)
    - 1 estrella: Completamente inválida
    - 2 estrellas: Débil o problemática
    - 3 estrellas: Parcialmente válida
    - 4 estrellas: Fuerte con reservas menores
    - 5 estrellas: Completamente válida y bien fundamentada
  - **Checkbox de Detección de Falacias**: Lista de falacias comunes para marcar
  - **Textarea de Justificación**: "Explica tu evaluación" (100-300 caracteres)
- Mostrar tooltip educativo al hover sobre cada falacia explicando qué es
- Permitir guardar evaluación con botón "Guardar Análisis"
- Indicador visual de progreso: cards evaluadas vs total
- Permitir volver a editar análisis guardado haciendo clic nuevamente

### CA-03: Catálogo de Falacias Lógicas con Ejemplos
**Given** que el estudiante está evaluando componentes del argumento
**When** accede a la lista de falacias detectables
**Then** el sistema debe presentar 8 falacias comunes con explicaciones:
- **Ad Hominem**: Atacar a la persona en lugar del argumento
  - *Ejemplo: "Marie Curie es mujer, por lo tanto sus descubrimientos son cuestionables"*
- **Falsa Analogía**: Comparar situaciones no comparables
  - *Ejemplo: "Así como la alquimia fue un fraude, la radiactividad también lo es"*
- **Generalización Apresurada**: Conclusión basada en muestra insuficiente
  - *Ejemplo: "Un experimento falló, por lo tanto la teoría es incorrecta"*
- **Falso Dilema**: Presentar solo dos opciones cuando existen más
  - *Ejemplo: "O la radiactividad es segura o es completamente mortal"*
- **Apelación a la Autoridad**: Validar afirmación solo porque la dijo alguien importante
  - *Ejemplo: "El profesor X dice que es imposible, entonces debe ser imposible"*
- **Post Hoc Ergo Propter Hoc**: Asumir que correlación implica causalidad
  - *Ejemplo: "Marie se enfermó después de trabajar con radio, pero eso no prueba causalidad"*
- **Hombre de Paja**: Distorsionar argumento contrario para refutarlo fácilmente
  - *Ejemplo: "Los escépticos dicen que nada de lo que hizo Marie importa" (exageración)*
- **Evidencia Anecdótica**: Usar anécdota personal como evidencia universal
  - *Ejemplo: "Conozco a alguien expuesto a radiación que está bien, por lo tanto es segura"*
- Cada falacia con tooltip que incluye: definición, ejemplo, y por qué es problemática
- Permitir marcar múltiples falacias si el argumento las contiene
- Checkbox "No detecto falacias" si el argumento es lógicamente sólido

### CA-04: Evaluación Global de Fortaleza Argumentativa
**Given** que el estudiante ha evaluado los componentes individuales
**When** accede a la sección de evaluación global
**Then** el sistema debe:
- Mostrar panel de "Evaluación General del Argumento" con 4 dimensiones:
  - **Validez Lógica**: ¿Las conclusiones se siguen lógicamente de las premisas? (slider 1-5)
  - **Calidad de Evidencias**: ¿Las evidencias son sólidas, relevantes y suficientes? (slider 1-5)
  - **Ausencia de Falacias**: ¿El argumento está libre de errores lógicos? (slider 1-5)
  - **Persuasividad Contextual**: ¿Es convincente dado el contexto histórico? (slider 1-5)
- Calcular automáticamente promedio de las 4 dimensiones como "Score Total de Fortaleza"
- Mostrar escala interpretativa:
  - 1.0-2.0: Argumento Débil (rojo)
  - 2.1-3.0: Argumento Moderado (naranja)
  - 3.1-4.0: Argumento Fuerte (amarillo)
  - 4.1-5.0: Argumento Muy Fuerte (verde)
- Solicitar resumen final: "En 200-400 caracteres, resume tu evaluación global"
- Habilitar botón "Validar con IA" solo cuando todas las secciones estén evaluadas

### CA-05: Validación con IA de Análisis de Argumentos
**Given** que el estudiante ha completado su análisis
**When** presiona "Validar Análisis con IA"
**Then** el sistema debe:
- Deshabilitar edición con overlay semi-transparente
- Mostrar spinner "Analizando tu razonamiento crítico..." (máx 6 segundos)
- Enviar a GPT-4:
  - Argumento completo con componentes
  - Evaluaciones del estudiante por componente
  - Falacias identificadas por el estudiante
  - Evaluación global en 4 dimensiones
  - Resumen justificativo
- GPT-4 debe evaluar:
  - **Precisión en Identificación de Falacias**: ¿Detectó las correctas? ¿Falsos positivos? (0-30 pts)
  - **Profundidad de Análisis**: ¿Justificaciones demuestran razonamiento crítico profundo? (0-30 pts)
  - **Precisión en Evaluación de Fortaleza**: ¿Su evaluación global coincide con análisis experto? (0-25 pts)
  - **Uso de Evidencia Textual**: ¿Fundamenta sus afirmaciones en el texto? (0-15 pts)
- Recibir respuesta JSON estructurada:
  ```json
  {
    "overallScore": 0-100,
    "dimensions": {
      "fallacyDetection": 0-30,
      "analysisDepth": 0-30,
      "strengthAccuracy": 0-25,
      "evidenceUse": 0-15
    },
    "feedback": "Análisis narrativo de 250-350 palabras",
    "fallaciesAnalysis": {
      "correctlyIdentified": ["ad_hominem"],
      "missed": ["false_dilemma"],
      "falsePositives": []
    },
    "strengths": ["Punto fuerte 1", "Punto fuerte 2"],
    "improvements": ["Área de mejora 1", "Área de mejora 2"],
    "confidence": 0-1
  }
  ```
- Mostrar resultados en modal expandido con pestañas:
  - **Puntuación**: Gráfico radar de 4 dimensiones + score total
  - **Falacias**: Listado de falacias con iconos ✓ (correcta), ✗ (omitida), ⚠ (falso positivo)
  - **Feedback**: Análisis narrativo completo
  - **Fortalezas**: Lista con iconos de logro
  - **Mejoras**: Lista con iconos de sugerencia
- Colorear argumento completo según resultado:
  - Verde: análisis excelente (≥ 85)
  - Amarillo: análisis bueno (70-84)
  - Naranja: análisis mejorable (50-69)
  - Rojo: análisis necesita rehacer (< 50)

### CA-06: Sistema de Comparación con Análisis Experto
**Given** que el estudiante ha recibido validación de IA
**When** selecciona "Ver Análisis Experto"
**Then** el sistema debe:
- Mostrar vista de comparación lado a lado:
  - Columna izquierda: "Tu Análisis"
  - Columna derecha: "Análisis Experto (IA)"
- Comparar componente por componente:
  - **Premisa**: Tu evaluación (X estrellas) vs Evaluación experta (Y estrellas)
  - **Evidencias**: Resaltar diferencias en detección de debilidades
  - **Conclusión**: Comparar evaluaciones de validez lógica
- Mostrar tabla de falacias:
  | Falacia | Tú | Experto | Coincide |
  |---------|----|---------|---------  |
  | Ad Hominem | ✓ | ✓ | ✓ |
  | Falsa Analogía | ✗ | ✓ | ✗ |
- Resaltar en verde coincidencias, en naranja diferencias
- Incluir explicaciones de por qué el experto evaluó diferente
- Botón "Reintentar con esta Retroalimentación" que permite editar análisis
- Si reintenta y mejora score en ≥ 15 puntos: bonus +40 ML Coins (aprendizaje)

### CA-07: Generación Dinámica de Argumentos por IA
**Given** que el estudiante completa un análisis de argumento
**When** solicita un nuevo argumento presionando "Siguiente Argumento"
**Then** el sistema debe:
- Verificar progreso: permitir máximo 5 argumentos por sesión de 2 horas
- Rotar entre 3 niveles de dificultad:
  - **Básico**: Falacias evidentes, estructura simple, 1-2 errores lógicos
  - **Intermedio**: Falacias sutiles, múltiples evidencias, 2-3 errores
  - **Avanzado**: Falacias complejas, argumentos anidados, 3-4 errores
- Rotar entre 6 categorías temáticas de Marie Curie:
  - Escepticismo científico ("La radiactividad no existe, es un error experimental")
  - Sesgo de género ("Las mujeres no deberían hacer ciencia")
  - Controversias del Nobel ("Marie no merecía el premio")
  - Debates sobre peligrosidad ("El radio es seguro para consumo")
  - Nacionalismo ("Es un logro polaco/francés")
  - Reconocimiento póstumo ("Su legado está sobrevalorado")
- Opción 1: Obtener de banco pre-creado de 30 argumentos validados por educadores
- Opción 2 (futuro): Generar con GPT-4 argumento nuevo con prompt específico:
  ```
  Genera un argumento de nivel [básico/intermedio/avanzado] sobre
  [categoría] relacionado con Marie Curie. El argumento debe:
  - Tener estructura PAC clara (Premisa-Argumentos-Conclusión)
  - Incluir [1-2 / 2-3 / 3-4] falacias lógicas intencionadas de diferentes tipos
  - Contextualizarse en la época histórica (1890-1934)
  - Tener 300-500 palabras
  - Ser educativo y apropiado para estudiantes 10-14 años
  ```
- Mostrar nuevo argumento con animación de transición
- Reiniciar timer a 18 minutos

### CA-08: Hints Adaptativos de Análisis Crítico
**Given** que el estudiante tiene dificultades analizando un argumento
**When** presiona botón "💡 Pista de Análisis" (costo: 10 ML Coins)
**Then** el sistema debe:
- Verificar saldo suficiente (≥ 10 ML Coins)
- Limitar a máximo 3 pistas por argumento
- Proporcionar hint contextual basado en nivel de análisis actual:
  - Si no ha identificado ninguna falacia aún: "Revisa si el argumento ataca a la persona (Marie) en lugar de sus ideas"
  - Si evaluó todas las dimensiones muy alto/bajo: "Considera matices: ¿hay aspectos válidos Y problemáticos?"
  - Si no justificó evaluaciones: "Explica CON EVIDENCIA del texto por qué consideras que [componente] es [débil/fuerte]"
  - Si omitió falacia obvia: "Presta atención al párrafo 3: ¿se generaliza desde un caso aislado?"
- Mostrar hint en panel lateral con icono de bombilla pulsante
- Resaltar sutilmente en amarillo la sección del argumento relevante al hint
- Deducir 10 ML Coins del saldo
- Registrar uso de hint en performance_metrics
- No revelar respuesta completa, solo orientar hacia área problemática

### CA-09: Sistema de Puntuación Multinivel
**Given** que el estudiante completa análisis de un argumento
**When** recibe validación de IA y resultados finales
**Then** el sistema debe calcular ML Coins otorgados:
- **Base de Participación**: 40 ML Coins por completar análisis completo
- **Por Falacia Correcta**: +20 ML por cada falacia identificada correctamente
- **Penalización por Falso Positivo**: -10 ML por cada falacia marcada incorrectamente
- **Bonus de Profundidad**: +30 ML si justificaciones tienen ≥ 150 caracteres con razonamiento sólido
- **Bonus de Precisión en Fortaleza**: +25 ML si evaluación global coincide ±0.5 con experto
- **Bonus de Análisis Completo**: +35 ML si evaluó todas las dimensiones con justificación
- **Bonus por Tiempo**: +20 ML si completó en < 12 minutos con calidad ≥ 75
- **Penalización Suave por Hints**: -10 ML por cada hint usado
- **Bonus de Reintento Exitoso**: +40 ML si reintentó y mejoró score en ≥ 15 puntos
- **Mínimo Garantizado**: 20 ML Coins (participación sin importar calidad)
- Mostrar desglose detallado en tabla con animación de suma
- Actualizar saldo total con animación de incremento y sonido de monedas
- Registrar transacción en tabla `ml_coins_transactions`

### CA-10: Registro Detallado de Analytics
**Given** que el estudiante completa análisis de argumento
**When** se guardan resultados
**Then** el sistema debe registrar en `progress_tracking`:
- **activity_type**: 'evaluate_arguments'
- **time_spent**: minutos empleados en análisis
- **score_obtained**: puntuación IA (0-100)
- **performance_metrics**: objeto JSON detallado:
  ```json
  {
    "argument_id": "string",
    "argument_difficulty": "basic|intermediate|advanced",
    "argument_category": "string",
    "component_evaluations": {
      "premise_score": 1-5,
      "evidence_scores": [1-5, 1-5],
      "conclusion_score": 1-5
    },
    "fallacies_identified": ["ad_hominem", "false_dilemma"],
    "fallacies_correct": ["ad_hominem"],
    "fallacies_missed": ["false_dilemma"],
    "fallacies_false_positives": [],
    "global_evaluation": {
      "logical_validity": 1-5,
      "evidence_quality": 1-5,
      "fallacy_absence": 1-5,
      "contextual_persuasiveness": 1-5,
      "average": 1-5
    },
    "ai_validation_scores": {
      "fallacy_detection": 0-30,
      "analysis_depth": 0-30,
      "strength_accuracy": 0-25,
      "evidence_use": 0-15,
      "overall": 0-100
    },
    "hints_used": número,
    "retries": número,
    "improvement_on_retry": número (si aplicable),
    "justification_lengths": {
      "premise": número_caracteres,
      "evidences": [número, número],
      "conclusion": número_caracteres,
      "global": número_caracteres
    },
    "critical_thinking_level": "emerging|developing|proficient|advanced"
  }
  ```
- Actualizar estadísticas agregadas en `student_progress`:
  - Total de argumentos analizados
  - Tasa de detección de falacias (promedio)
  - Score promedio de pensamiento crítico
  - Tipos de falacias más/menos detectadas
- Actualizar ranking de pensamiento crítico en tabla `leaderboards`
- Verificar logros desbloqueables (ver CA-11)

### CA-11: Sistema de Logros de Pensamiento Crítico
**Given** que el estudiante completa análisis de múltiples argumentos
**When** alcanza hitos de desempeño acumulado
**Then** el sistema debe otorgar badges:
- **"Analista Novato"**: Completar 3 análisis con score ≥ 60 (50 ML bonus)
- **"Detector de Falacias"**: Identificar correctamente 15 falacias acumuladas (100 ML bonus)
- **"Ojo Crítico"**: 5 análisis consecutivos con detección de falacias ≥ 90% precisión (150 ML bonus)
- **"Pensador Lógico"**: Alcanzar score ≥ 85 en dimensión "Validez Lógica" en 8 ocasiones (120 ML bonus)
- **"Escéptico Científico"**: Analizar con éxito 10 argumentos de categoría "Escepticismo científico" (80 ML bonus)
- **"Crítico sin Sesgos"**: Identificar correctamente ≥ 5 falacias de "Ad Hominem" (sesgo personal) (90 ML bonus)
- **"Master de Argumentación"**: 3 análisis con puntuación perfecta (100/100) (250 ML bonus)
- **"Aprendiz Persistente"**: Reintentar 5 argumentos y mejorar score en cada uno (180 ML bonus)
- Animación de desbloqueo con diseño de balanza de justicia maya / glifo de sabiduría
- Registro en tabla `achievements` con timestamp
- Notificación push al estudiante
- Mostrar en perfil público del estudiante para reconocimiento social

---

## Definition of Done

- [x] **Componente React Implementado**: `EvaluateArguments.tsx` con TypeScript, gestión de estado con Redux/Zustand, animaciones con Framer Motion
- [x] **UI de Estructura de Argumentos**: Cards visuales diferenciadas por color para premisa, evidencias y conclusión, expansión/colapso con animaciones
- [x] **Sistema de Evaluación por Componente**: Sliders de 1-5 estrellas, checkboxes de falacias, textareas de justificación, indicadores de progreso
- [x] **Catálogo de Falacias Educativo**: 8 falacias comunes con tooltips interactivos, ejemplos contextualizados, definiciones pedagógicas
- [x] **Evaluación Global de 4 Dimensiones**: Sliders con cálculo automático de promedio, escala interpretativa con colores, resumen narrativo
- [x] **Integración OpenAI GPT-4**: Servicio backend con prompts optimizados para validación de análisis crítico, parsing robusto de respuestas JSON
- [x] **Backend Service**: `evaluate-arguments.service.ts` con métodos: getArgument(), validateAnalysis(), generateHint(), calculateScore(), comparisons()
- [x] **API Endpoints RESTful**:
  - `GET /api/educational/arguments/:argumentId` - Obtener argumento estructurado
  - `POST /api/educational/arguments/validate` - Validar análisis del estudiante
  - `POST /api/educational/arguments/hint` - Obtener hint adaptativo
  - `GET /api/educational/arguments/expert-analysis/:argumentId` - Análisis experto para comparación
  - `GET /api/educational/arguments/next` - Obtener siguiente argumento (rotación)
- [x] **Vista de Comparación con Experto**: Layout lado a lado, tabla de falacias con coincidencias, explicaciones de diferencias
- [x] **Sistema de Reintento**: Permitir editar análisis post-validación, bonus por mejora significativa, tracking de intentos
- [x] **Banco de Argumentos**: 30 argumentos pre-creados validados por educadores, 3 niveles de dificultad, 6 categorías temáticas
- [x] **Base de Datos**:
  - Tabla `critical_arguments` con argumentos estructurados
  - Tabla `argument_components` (premisa, evidencias, conclusión)
  - Tabla `argument_fallacies` (falacias presentes en cada argumento)
  - Integración con `progress_tracking` y `achievements`
- [x] **Caching IA**: Redis cache con TTL 24h para validaciones de análisis idénticos
- [x] **UI Temática Maya/Marie Curie**: Paleta morado/dorado/azul, iconografía de balanza/pergamino, animaciones de revelación
- [x] **Tests Unitarios**: Cobertura ≥ 85% con Jest, tests de detección de falacias, cálculo de scores, validaciones
- [x] **Tests E2E**: Playwright para flujo completo - leer argumento → evaluar componentes → detectar falacias → validar con IA → comparar con experto → reintentar
- [x] **Documentación API**: OpenAPI 3.0 spec con ejemplos de argumentos, estructura de validación, respuestas de IA
- [x] **Accesibilidad**: WCAG 2.1 AA - navegación por teclado, lectores de pantalla, contraste colores ≥ 4.5:1, ARIA labels
- [x] **Responsive Design**: Mobile (360px+) con cards apiladas verticalmente, tablet (768px) optimizado, desktop (1920px) con vista expandida
- [x] **Rate Limiting**: 10 validaciones/hora por usuario, 5 hints/hora, 5 argumentos/sesión de 2h
- [x] **Performance**: Validación IA < 6s en p95, carga de argumento < 1s, animaciones a 60fps
- [x] **Monitoreo**: Logs de llamadas OpenAI, métricas de precisión en detección de falacias, alertas de costos ($120/mes threshold)
- [x] **Sanitización**: Inputs sanitizados contra XSS, validación de longitud de justificaciones (100-300 chars), protección contra inyección de prompts

---

## Notas Técnicas

### Arquitectura del Sistema

```
┌─────────────────────────────────────────────────────────────────────┐
│                       FRONTEND (React)                              │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  EvaluateArguments.tsx                                       │  │
│  │  - ArgumentDisplay (visualización estructurada)             │  │
│  │  - ComponentEvaluator (análisis por componente)             │  │
│  │  - FallacyDetector (catálogo de falacias)                   │  │
│  │  - GlobalEvaluator (4 dimensiones)                          │  │
│  │  - ComparisonView (comparación con experto)                 │  │
│  │  - FeedbackPanel (resultados de validación)                 │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │ HTTP/REST (axios)
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│                 API GATEWAY (Express + Auth)                        │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  evaluate-arguments.routes.ts                                │  │
│  │  - JWT authentication middleware                             │  │
│  │  - Rate limiting (10 val/h, 5 hints/h)                      │  │
│  │  - Input validation & sanitization                          │  │
│  │  - Request logging                                          │  │
│  └──────────────────────────────────────────────────────────────┘  │
└────────────────────────┬────────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────────┐
│              EVALUATE ARGUMENTS SERVICE                             │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │  evaluate-arguments.service.ts                               │  │
│  │  - getArgument(): Obtener argumento estructurado            │  │
│  │  - validateAnalysis(): Validar con IA análisis crítico      │  │
│  │  - generateHint(): Crear pista adaptativa                   │  │
│  │  - getExpertAnalysis(): Obtener análisis modelo             │  │
│  │  - calculateScore(): Fórmula compleja de puntuación         │  │
│  │  - rotateArgument(): Rotar entre categorías y dificultades  │  │
│  └──────────────────────────────────────────────────────────────┘  │
└───────────┬────────────────────────────────┬────────────────────────┘
            │                                │
            ▼                                ▼
┌──────────────────────────┐   ┌──────────────────────────────────────┐
│   OPENAI GPT-4 API       │   │   PostgreSQL + Redis                 │
│  ┌────────────────────┐  │   │  ┌────────────────────────────────┐  │
│  │ argument-ai.svc    │  │   │  │ Tables:                        │  │
│  │ - validateLogic()  │  │   │  │ - critical_arguments           │  │
│  │ - analyzeFallacy() │  │   │  │ - argument_components          │  │
│  │ - generateHint()   │  │   │  │ - argument_fallacies           │  │
│  │ - compareAnalysis()│  │   │  │ - argument_analyses (logs)     │  │
│  │ - Prompt library   │  │   │  │ - progress_tracking            │  │
│  │ - Response cache   │  │   │  │ - achievements                 │  │
│  └────────────────────┘  │   │  │                                │  │
│                          │   │  │ Redis Cache:                   │  │
│                          │   │  │ - AI validations (24h TTL)     │  │
│                          │   │  │ - Expert analyses              │  │
│                          │   │  │ - Rate limit counters          │  │
│                          │   │  └────────────────────────────────┘  │
└──────────────────────────┘   └──────────────────────────────────────┘
```

### Modelo de Datos

#### Schema PostgreSQL

```sql
-- Tabla de argumentos críticos
CREATE TABLE critical_arguments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(200) NOT NULL,
  category VARCHAR(50) CHECK (category IN (
    'scientific_skepticism', 'gender_bias', 'nobel_controversy',
    'radiation_safety', 'nationalism', 'legacy_debate'
  )),
  difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('basic', 'intermediate', 'advanced')),
  historical_context TEXT, -- Fecha, autor, situación histórica
  full_text TEXT NOT NULL, -- Argumento completo sin estructurar
  word_count INTEGER,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  is_active BOOLEAN DEFAULT true
);

-- Tabla de componentes de argumento (PAC)
CREATE TABLE argument_components (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  argument_id UUID REFERENCES critical_arguments(id) ON DELETE CASCADE,
  component_type VARCHAR(20) CHECK (component_type IN ('premise', 'evidence', 'conclusion')),
  component_order INTEGER, -- Orden si hay múltiples evidencias
  content TEXT NOT NULL,
  expert_validity_score DECIMAL(2,1) CHECK (expert_validity_score BETWEEN 1.0 AND 5.0), -- Evaluación modelo
  expert_justification TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

  UNIQUE (argument_id, component_type, component_order)
);

-- Tabla de falacias presentes en argumentos
CREATE TABLE argument_fallacies (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  argument_id UUID REFERENCES critical_arguments(id) ON DELETE CASCADE,
  component_id UUID REFERENCES argument_components(id) ON DELETE CASCADE, -- En qué componente está
  fallacy_type VARCHAR(50) CHECK (fallacy_type IN (
    'ad_hominem', 'false_analogy', 'hasty_generalization', 'false_dilemma',
    'appeal_to_authority', 'post_hoc', 'straw_man', 'anecdotal_evidence'
  )),
  explanation TEXT NOT NULL, -- Por qué es una falacia en este contexto
  severity VARCHAR(20) CHECK (severity IN ('subtle', 'moderate', 'obvious')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

  UNIQUE (argument_id, component_id, fallacy_type)
);

-- Tabla de análisis de estudiantes (logs)
CREATE TABLE argument_analyses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  argument_id UUID REFERENCES critical_arguments(id) ON DELETE CASCADE,
  component_evaluations JSONB NOT NULL, -- Evaluaciones por componente
  fallacies_identified TEXT[], -- Array de falacias marcadas
  global_evaluation JSONB NOT NULL, -- 4 dimensiones + promedio
  justifications JSONB NOT NULL, -- Textos de justificación
  ai_validation_result JSONB, -- Resultado de GPT-4
  final_score INTEGER CHECK (final_score BETWEEN 0 AND 100),
  ml_coins_earned INTEGER DEFAULT 0,
  hints_used INTEGER DEFAULT 0,
  retry_count INTEGER DEFAULT 0,
  time_spent_seconds INTEGER,
  started_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  completed_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Índices para performance
CREATE INDEX idx_critical_arguments_active ON critical_arguments(is_active, difficulty_level, category);
CREATE INDEX idx_argument_components_argument ON argument_components(argument_id, component_type);
CREATE INDEX idx_argument_fallacies_argument ON argument_fallacies(argument_id);
CREATE INDEX idx_argument_analyses_user ON argument_analyses(user_id, completed_at DESC);

-- Trigger para updated_at
CREATE TRIGGER update_critical_arguments_updated_at
  BEFORE UPDATE ON critical_arguments
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

#### TypeScript Interfaces

```typescript
// types/evaluate-arguments.types.ts

/**
 * Categorías temáticas de argumentos
 */
export type ArgumentCategory =
  | 'scientific_skepticism'  // Escepticismo científico
  | 'gender_bias'            // Sesgo de género
  | 'nobel_controversy'      // Controversias del Nobel
  | 'radiation_safety'       // Debates sobre peligrosidad
  | 'nationalism'            // Nacionalismo polaco/francés
  | 'legacy_debate';         // Reconocimiento póstumo

/**
 * Niveles de dificultad
 */
export type ArgumentDifficulty = 'basic' | 'intermediate' | 'advanced';

/**
 * Tipos de componentes de argumento (PAC)
 */
export type ComponentType = 'premise' | 'evidence' | 'conclusion';

/**
 * Tipos de falacias lógicas
 */
export type FallacyType =
  | 'ad_hominem'              // Ataque personal
  | 'false_analogy'           // Falsa analogía
  | 'hasty_generalization'    // Generalización apresurada
  | 'false_dilemma'           // Falso dilema
  | 'appeal_to_authority'     // Apelación a la autoridad
  | 'post_hoc'                // Post hoc ergo propter hoc
  | 'straw_man'               // Hombre de paja
  | 'anecdotal_evidence';     // Evidencia anecdótica

/**
 * Argumento estructurado completo
 */
export interface CriticalArgument {
  id: string;
  title: string;
  category: ArgumentCategory;
  difficultyLevel: ArgumentDifficulty;
  historicalContext: string; // Contexto de época
  fullText: string; // Texto sin estructurar
  components: ArgumentComponent[];
  fallacies: ArgumentFallacy[];
  wordCount: number;
  createdAt: Date;
  isActive: boolean;
}

/**
 * Componente individual de argumento
 */
export interface ArgumentComponent {
  id: string;
  argumentId: string;
  componentType: ComponentType;
  componentOrder: number; // Para múltiples evidencias
  content: string;
  expertValidityScore: number; // 1-5
  expertJustification: string;
}

/**
 * Falacia presente en argumento
 */
export interface ArgumentFallacy {
  id: string;
  argumentId: string;
  componentId: string;
  fallacyType: FallacyType;
  explanation: string;
  severity: 'subtle' | 'moderate' | 'obvious';
}

/**
 * Evaluación de un componente por el estudiante
 */
export interface ComponentEvaluation {
  componentId: string;
  validityScore: 1 | 2 | 3 | 4 | 5;
  justification: string; // 100-300 caracteres
}

/**
 * Evaluación global del argumento
 */
export interface GlobalEvaluation {
  logicalValidity: 1 | 2 | 3 | 4 | 5;
  evidenceQuality: 1 | 2 | 3 | 4 | 5;
  fallacyAbsence: 1 | 2 | 3 | 4 | 5;
  contextualPersuasiveness: 1 | 2 | 3 | 4 | 5;
  average: number; // Calculado automáticamente
  summary: string; // 200-400 caracteres
}

/**
 * Análisis completo del estudiante
 */
export interface StudentAnalysis {
  id?: string;
  userId: string;
  argumentId: string;
  componentEvaluations: ComponentEvaluation[];
  fallaciesIdentified: FallacyType[];
  globalEvaluation: GlobalEvaluation;
  startedAt: Date;
  completedAt?: Date;
  timeSpentSeconds: number;
  hintsUsed: number;
  retryCount: number;
}

/**
 * Resultado de validación con IA
 */
export interface AIValidationResult {
  overallScore: number; // 0-100
  dimensions: {
    fallacyDetection: number;      // 0-30
    analysisDepth: number;          // 0-30
    strengthAccuracy: number;       // 0-25
    evidenceUse: number;            // 0-15
  };
  feedback: string; // Análisis narrativo 250-350 palabras
  fallaciesAnalysis: {
    correctlyIdentified: FallacyType[];
    missed: FallacyType[];
    falsePositives: FallacyType[];
  };
  strengths: string[];
  improvements: string[];
  confidence: number; // 0-1
}

/**
 * Análisis experto para comparación
 */
export interface ExpertAnalysis {
  argumentId: string;
  componentEvaluations: ComponentEvaluation[];
  fallaciesPresent: FallacyType[];
  globalEvaluation: Omit<GlobalEvaluation, 'summary'>;
  reasoning: string; // Explicación del razonamiento experto
}

/**
 * Request para validar análisis
 */
export interface ValidateAnalysisRequest {
  analysisId: string;
  studentAnalysis: StudentAnalysis;
}

/**
 * Response de validación
 */
export interface ValidateAnalysisResponse {
  success: boolean;
  validation: AIValidationResult;
  mlCoinsChange: number;
  newTotalCoins: number;
  achievementsUnlocked?: Achievement[];
}

/**
 * Request para hint
 */
export interface ArgumentHintRequest {
  analysisId: string;
  argumentId: string;
  context: {
    componentEvaluated: number; // Cuántos componentes evaluó
    fallaciesIdentified: number;
    strugglingWithComponent?: string; // ID de componente problemático
  };
}

/**
 * Response de hint
 */
export interface ArgumentHintResponse {
  hint: string; // 50-100 palabras
  target: {
    componentId?: string; // Si hint apunta a componente específico
    fallacyType?: FallacyType; // Si hint apunta a falacia específica
  };
  cost: number; // ML Coins deducidos (10)
  remainingHints: number; // Hints restantes (max 3)
}

/**
 * Comparación entre análisis de estudiante y experto
 */
export interface AnalysisComparison {
  componentComparisons: Array<{
    componentId: string;
    componentType: ComponentType;
    studentScore: number;
    expertScore: number;
    difference: number;
    explanation: string;
  }>;
  fallacyComparison: {
    matches: FallacyType[];
    studentMissed: FallacyType[];
    studentFalsePositives: FallacyType[];
  };
  globalComparison: {
    dimensions: Array<{
      dimension: string;
      studentScore: number;
      expertScore: number;
      difference: number;
    }>;
  };
  overallAlignment: number; // 0-100 (qué tan alineado con experto)
}

/**
 * Catálogo de información sobre falacias
 */
export interface FallacyCatalog {
  [key in FallacyType]: {
    name: string; // Nombre en español
    definition: string; // Definición pedagógica
    example: string; // Ejemplo contextualizado en Marie Curie
    whyProblematic: string; // Por qué es un error lógico
    detectingTips: string; // Cómo detectarla
  };
}
```

### Integración OpenAI GPT-4

#### Servicio de IA

```typescript
// services/argument-ai.service.ts
import OpenAI from 'openai';
import { RedisClient } from '../config/redis';
import { Logger } from '../utils/logger';

export class ArgumentAIService {
  private openai: OpenAI;
  private redis: RedisClient;
  private logger: Logger;
  private readonly CACHE_TTL = 24 * 60 * 60; // 24 horas
  private readonly MAX_TOKENS = 600;
  private readonly TEMPERATURE = 0.3;

  constructor() {
    this.openai = new OpenAI({
      apiKey: process.env.OPENAI_API_KEY,
      timeout: 6000, // 6 segundos
    });
    this.redis = RedisClient.getInstance();
    this.logger = new Logger('ArgumentAI');
  }

  /**
   * Validar análisis crítico del estudiante
   */
  async validateAnalysis(
    argument: CriticalArgument,
    studentAnalysis: StudentAnalysis
  ): Promise<AIValidationResult> {
    // Generar cache key
    const cacheKey = this.generateCacheKey(argument.id, studentAnalysis);

    // Verificar cache
    const cached = await this.redis.get(cacheKey);
    if (cached) {
      this.logger.info('Cache hit for argument validation');
      return JSON.parse(cached);
    }

    // Construir prompt
    const prompt = this.buildValidationPrompt(argument, studentAnalysis);

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: `Eres un experto en pensamiento crítico y lógica argumentativa.
            Evalúas la capacidad de estudiantes para analizar argumentos, detectar falacias
            y evaluar fortaleza lógica. Proporcionas feedback constructivo y pedagógico en español.`
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: this.TEMPERATURE,
        max_tokens: this.MAX_TOKENS,
        response_format: { type: 'json_object' }
      });

      const validation: AIValidationResult = JSON.parse(
        response.choices[0].message.content || '{}'
      );

      // Cachear resultado
      await this.redis.setex(cacheKey, this.CACHE_TTL, JSON.stringify(validation));

      this.logger.info('Argument analysis validated', {
        overallScore: validation.overallScore,
        tokens: response.usage?.total_tokens
      });

      return validation;

    } catch (error) {
      this.logger.error('Error validating argument analysis', error);
      return this.fallbackValidation(studentAnalysis);
    }
  }

  /**
   * Generar hint adaptativo
   */
  async generateHint(
    argument: CriticalArgument,
    studentAnalysis: Partial<StudentAnalysis>,
    context: ArgumentHintRequest['context']
  ): Promise<string> {
    // Identificar área donde necesita ayuda
    const targetArea = this.identifyStruggleArea(argument, studentAnalysis, context);

    const prompt = `
Proporciona una PISTA BREVE (50-100 palabras) para ayudar a un estudiante que analiza
este argumento sobre Marie Curie y tiene dificultades en: ${targetArea.description}

**Argumento:**
"${argument.fullText}"

**Contexto del estudiante:**
- Ha evaluado ${context.componentEvaluated} de ${argument.components.length} componentes
- Ha identificado ${context.fallaciesIdentified} falacias hasta ahora

**Tu pista debe:**
- Orientar hacia el área problemática sin revelar la respuesta
- Usar preguntas guía: "¿Has considerado...?", "¿Qué pasa si...?"
- Ser específica al contexto de Marie Curie
- Ser pedagógica y constructiva

Responde SOLO con el texto de la pista, sin prefijos ni formato adicional.
    `.trim();

    try {
      const response = await this.openai.chat.completions.create({
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: 'Eres un tutor educativo que proporciona pistas sutiles para análisis crítico.'
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.7, // Más creativo
        max_tokens: 150
      });

      return response.choices[0].message.content?.trim() ||
        'Revisa cuidadosamente si el argumento ataca ideas o personas, y si las conclusiones se siguen lógicamente de las premisas.';

    } catch (error) {
      this.logger.error('Error generating hint', error);
      return 'Intenta analizar cada parte del argumento por separado: ¿La premisa es sólida? ¿Las evidencias respaldan la conclusión?';
    }
  }

  /**
   * Prompt para validación de análisis
   */
  private buildValidationPrompt(
    argument: CriticalArgument,
    studentAnalysis: StudentAnalysis
  ): string {
    const componentEvaluationsText = studentAnalysis.componentEvaluations
      .map(ce => {
        const component = argument.components.find(c => c.id === ce.componentId)!;
        return `- ${component.componentType.toUpperCase()}: Score ${ce.validityScore}/5\n  Justificación: "${ce.justification}"`;
      })
      .join('\n');

    const fallaciesIdentifiedText = studentAnalysis.fallaciesIdentified.length > 0
      ? studentAnalysis.fallaciesIdentified.join(', ')
      : 'Ninguna';

    const realFallaciesText = argument.fallacies
      .map(f => `${f.fallacyType} (en ${f.componentId})`)
      .join(', ');

    return `
Evalúa el análisis crítico que un estudiante realizó sobre este argumento histórico de Marie Curie:

**ARGUMENTO COMPLETO:**
"${argument.fullText}"

**CONTEXTO HISTÓRICO:**
${argument.historicalContext}

**CATEGORÍA:** ${argument.category}
**DIFICULTAD:** ${argument.difficultyLevel}

**EVALUACIONES DEL ESTUDIANTE POR COMPONENTE:**
${componentEvaluationsText}

**FALACIAS IDENTIFICADAS POR EL ESTUDIANTE:**
${fallaciesIdentifiedText}

**EVALUACIÓN GLOBAL DEL ESTUDIANTE:**
- Validez Lógica: ${studentAnalysis.globalEvaluation.logicalValidity}/5
- Calidad de Evidencias: ${studentAnalysis.globalEvaluation.evidenceQuality}/5
- Ausencia de Falacias: ${studentAnalysis.globalEvaluation.fallacyAbsence}/5
- Persuasividad Contextual: ${studentAnalysis.globalEvaluation.contextualPersuasiveness}/5
- Promedio: ${studentAnalysis.globalEvaluation.average}/5
Resumen: "${studentAnalysis.globalEvaluation.summary}"

**REFERENCIA (FALACIAS REALES EN EL ARGUMENTO):**
${realFallaciesText}

**Tu tarea:**
Evalúa el análisis del estudiante en 4 dimensiones (0-100 total):

1. **Detección de Falacias** (0-30 puntos):
   - ¿Identificó correctamente las falacias presentes?
   - ¿Tuvo falsos positivos (marcó falacias inexistentes)?
   - ¿Omitió falacias importantes?

2. **Profundidad de Análisis** (0-30 puntos):
   - ¿Las justificaciones demuestran razonamiento crítico profundo?
   - ¿Usa evidencia específica del texto?
   - ¿Va más allá de observaciones superficiales?

3. **Precisión en Evaluación de Fortaleza** (0-25 puntos):
   - ¿Su evaluación global (promedio ${studentAnalysis.globalEvaluation.average}/5) es apropiada?
   - ¿Consideró todas las dimensiones relevantes?
   - ¿Su resumen capta los puntos clave?

4. **Uso de Evidencia Textual** (0-15 puntos):
   - ¿Fundamenta sus afirmaciones en el texto?
   - ¿Cita o referencia partes específicas del argumento?

**Además, proporciona:**
- Feedback narrativo detallado (250-350 palabras)
- Lista de falacias: correctas, omitidas, falsos positivos
- 2-3 fortalezas específicas del análisis
- 2-3 áreas de mejora concretas
- Nivel de confianza en tu evaluación (0-1)

**Formato de respuesta (JSON estricto):**
{
  "overallScore": number (0-100),
  "dimensions": {
    "fallacyDetection": number (0-30),
    "analysisDepth": number (0-30),
    "strengthAccuracy": number (0-25),
    "evidenceUse": number (0-15)
  },
  "feedback": "string de 250-350 palabras",
  "fallaciesAnalysis": {
    "correctlyIdentified": [array de fallacy types],
    "missed": [array de fallacy types],
    "falsePositives": [array de fallacy types]
  },
  "strengths": ["string", "string", "string"],
  "improvements": ["string", "string", "string"],
  "confidence": number (0-1)
}

**Tono:** Pedagógico, constructivo, específico. Reconoce el esfuerzo y guía hacia mejoras concretas.
    `.trim();
  }

  /**
   * Identificar área donde el estudiante necesita ayuda
   */
  private identifyStruggleArea(
    argument: CriticalArgument,
    studentAnalysis: Partial<StudentAnalysis>,
    context: ArgumentHintRequest['context']
  ): { description: string; target: any } {
    // Si no ha evaluado casi nada
    if (context.componentEvaluated < 2) {
      return {
        description: 'comenzar el análisis sistemático de componentes',
        target: { type: 'general' }
      };
    }

    // Si no ha identificado ninguna falacia y debería haber
    if (context.fallaciesIdentified === 0 && argument.fallacies.length > 0) {
      const obviousFallacy = argument.fallacies.find(f => f.severity === 'obvious');
      return {
        description: `detectar falacias lógicas, especialmente ${obviousFallacy?.fallacyType || 'las más evidentes'}`,
        target: { fallacy: obviousFallacy?.fallacyType }
      };
    }

    // Si tiene componente problemático específico
    if (context.strugglingWithComponent) {
      return {
        description: `evaluar el componente ${context.strugglingWithComponent}`,
        target: { componentId: context.strugglingWithComponent }
      };
    }

    // Default: ayuda general
    return {
      description: 'profundizar en el análisis crítico',
      target: { type: 'general' }
    };
  }

  /**
   * Validación fallback sin IA
   */
  private fallbackValidation(studentAnalysis: StudentAnalysis): AIValidationResult {
    const justificationLengths = studentAnalysis.componentEvaluations
      .map(ce => ce.justification.length);
    const avgLength = justificationLengths.reduce((a, b) => a + b, 0) / justificationLengths.length;

    const fallacyScore = Math.min(studentAnalysis.fallaciesIdentified.length * 10, 20);
    const depthScore = Math.min(avgLength / 10, 20);
    const overallScore = fallacyScore + depthScore + 30; // Base 30

    return {
      overallScore: Math.min(overallScore, 70),
      dimensions: {
        fallacyDetection: fallacyScore,
        analysisDepth: depthScore,
        strengthAccuracy: 15,
        evidenceUse: 10
      },
      feedback: 'Tu análisis ha sido registrado. La validación completa con IA estará disponible cuando el sistema esté totalmente operativo. Has demostrado esfuerzo en analizar el argumento críticamente.',
      fallaciesAnalysis: {
        correctlyIdentified: [],
        missed: [],
        falsePositives: []
      },
      strengths: [
        'Has completado el análisis de todos los componentes',
        'Proporcionaste justificaciones para tus evaluaciones'
      ],
      improvements: [
        'Intenta profundizar más en tus justificaciones con evidencia específica',
        'Busca patrones de falacias lógicas en los argumentos'
      ],
      confidence: 0.5
    };
  }

  /**
   * Generar cache key
   */
  private generateCacheKey(argumentId: string, analysis: StudentAnalysis): string {
    const hash = require('crypto')
      .createHash('sha256')
      .update(JSON.stringify({
        argumentId,
        componentEvals: analysis.componentEvaluations,
        fallacies: analysis.fallaciesIdentified.sort(),
        global: analysis.globalEvaluation
      }))
      .digest('hex')
      .substring(0, 16);
    return `argument-validation:${hash}`;
  }
}

export default new ArgumentAIService();
```

### Content Example (Marie Curie)

```typescript
// Ejemplo de argumento para la mecánica
const GENDER_BIAS_ARGUMENT_EXAMPLE: CriticalArgument = {
  id: 'arg-001-gender-bias',
  title: 'Las Mujeres y la Ciencia (París, 1903)',
  category: 'gender_bias',
  difficultyLevel: 'intermediate',
  historicalContext: 'Artículo editorial publicado en "Le Journal" de París tras el anuncio del Premio Nobel de Física 1903, donde Marie Curie fue incluida. Representa el sesgo de género prevalente en la época.',
  fullText: `
No cabe duda de que el reciente otorgamiento del Premio Nobel de Física al señor Pierre Curie es un reconocimiento más que merecido a su brillante trayectoria científica. El profesor Curie, formado en las mejores instituciones francesas, ha demostrado durante años su excepcional capacidad para la investigación rigurosa.

Es cierto que en la nominación oficial se menciona también a su esposa, la señora Marie Curie, de origen polaco. Si bien es admirable que una dama tenga interés en las ciencias, debemos ser realistas sobre la naturaleza de su contribución. Como todos sabemos, las mujeres poseen temperamentos más adecuados para tareas que requieren paciencia y dedicación meticulosa, como el trabajo de laboratorio repetitivo, pero carecen de la capacidad de abstracción matemática necesaria para las grandes teorías científicas.

Mi estimado colega, el Dr. Armand de Clermont de la Académie des Sciences, confirma esta apreciación. Él sostiene que ninguna mujer ha demostrado jamás capacidad para el pensamiento científico original, y que la señora Curie no es una excepción. Después de todo, ella simplemente asistió a su esposo en tareas técnicas del laboratorio. Es natural que el señor Curie, siendo un caballero generoso, desee compartir su reconocimiento con su compañera de vida.

Además, el propio hecho de que la señora Curie haya necesitado abandonar Polonia para venir a Francia demuestra que su país de origen reconocía las limitaciones naturales de las mujeres en campos intelectuales, al prohibirles el acceso a la universidad. Esta política, aunque pueda parecer severa, se basa en siglos de observación sobre las diferencias fundamentales entre los sexos.

Por lo tanto, debemos celebrar el Nobel del profesor Curie como el verdadero logro científico que es, mientras reconocemos cortésmente el rol de apoyo que su esposa ha desempeñado en este éxito.
  `.trim(),
  components: [
    {
      id: 'comp-001-premise',
      argumentId: 'arg-001-gender-bias',
      componentType: 'premise',
      componentOrder: 1,
      content: 'Las mujeres carecen de la capacidad de abstracción matemática necesaria para las grandes teorías científicas y solo son aptas para trabajo repetitivo de laboratorio.',
      expertValidityScore: 1.0,
      expertJustification: 'Completamente inválida. Es una afirmación sexista sin base científica, refutada por innumerables mujeres científicas incluida Marie Curie.'
    },
    {
      id: 'comp-002-evidence-1',
      argumentId: 'arg-001-gender-bias',
      componentType: 'evidence',
      componentOrder: 1,
      content: 'El Dr. Armand de Clermont confirma que ninguna mujer ha demostrado capacidad para pensamiento científico original.',
      expertValidityScore: 1.5,
      expertJustification: 'Apelación a autoridad falaz. La opinión de un individuo no constituye evidencia científica, especialmente cuando contradice hechos demostrables.'
    },
    {
      id: 'comp-003-evidence-2',
      argumentId: 'arg-001-gender-bias',
      componentType: 'evidence',
      componentOrder: 2,
      content: 'Polonia prohibía a las mujeres acceder a la universidad, lo que demuestra reconocimiento de sus limitaciones naturales.',
      expertValidityScore: 1.0,
      expertJustification: 'Lógica circular y falaz. Una política discriminatoria no prueba inferioridad, solo demuestra la existencia de discriminación.'
    },
    {
      id: 'comp-004-conclusion',
      argumentId: 'arg-001-gender-bias',
      componentType: 'conclusion',
      componentOrder: 1,
      content: 'El Nobel es del profesor Pierre Curie, mientras que Marie solo tuvo un rol de apoyo.',
      expertValidityScore: 1.0,
      expertJustification: 'Conclusión completamente falsa. Marie Curie fue investigadora principal y su trabajo fue fundamental para los descubrimientos. El Nobel fue compartido legítimamente.'
    }
  ],
  fallacies: [
    {
      id: 'fall-001',
      argumentId: 'arg-001-gender-bias',
      componentId: 'comp-001-premise',
      fallacyType: 'hasty_generalization',
      explanation: 'Generaliza sobre todas las mujeres basándose en estereotipos de género sin evidencia empírica.',
      severity: 'obvious'
    },
    {
      id: 'fall-002',
      argumentId: 'arg-001-gender-bias',
      componentId: 'comp-002-evidence-1',
      fallacyType: 'appeal_to_authority',
      explanation: 'Usa la opinión del Dr. de Clermont como "evidencia" sin cuestionar la validez de esa opinión ni proporcionar datos reales.',
      severity: 'moderate'
    },
    {
      id: 'fall-003',
      argumentId: 'arg-001-gender-bias',
      componentId: 'comp-001-premise',
      fallacyType: 'ad_hominem',
      explanation: 'Ataca implícitamente a Marie Curie por su género en lugar de evaluar objetivamente su trabajo científico.',
      severity: 'obvious'
    },
    {
      id: 'fall-004',
      argumentId: 'arg-001-gender-bias',
      componentType: 'comp-003-evidence-2',
      fallacyType: 'straw_man',
      explanation: 'Distorsiona la realidad al presentar una política discriminatoria como evidencia de capacidad cuando en realidad solo refleja prejuicios históricos.',
      severity: 'subtle'
    }
  ],
  wordCount: 387,
  createdAt: new Date(),
  isActive: true
};
```

---

## Riesgos y Mitigaciones

### Riesgo 1: Complejidad de Detección de Falacias para Estudiantes Jóvenes
**Impacto**: Alto
**Probabilidad**: Alta
**Mitigación**:
- Tooltips educativos extensos con definiciones simples y ejemplos
- Tutorial interactivo obligatorio en primera sesión
- Hints adaptativos disponibles desde inicio (máximo 3)
- Sistema de niveles progresivos (básico con 2 falacias → avanzado con 4)
- Feedback pedagógico que explica cada falacia detectada o no

### Riesgo 2: Sesgos Inherentes en Argumentos Históricos
**Impacto**: Medio
**Probabilidad**: Media
**Mitigación**:
- Contexto histórico claro en cada argumento
- Aclaración de que representan visiones de época, no actuales
- Discusión sobre evolución del pensamiento científico y social
- Revisión pedagógica de todos los argumentos por comité de ética
- Opción para docentes de seleccionar categorías apropiadas

### Riesgo 3: Costos de OpenAI API
**Impacto**: Alto
**Probabilidad**: Media
**Mitigación**:
- Cache agresivo de validaciones idénticas (24h TTL)
- Rate limiting estricto (10 validaciones/hora por usuario)
- Monitoreo de costos en tiempo real con alertas ($120/mes threshold)
- Fallback a validación basada en reglas si budget excedido
- Banco de 30 argumentos pre-validados minimiza generaciones dinámicas

### Riesgo 4: Subjetividad en Evaluación de "Profundidad de Análisis"
**Impacto**: Medio
**Probabilidad**: Media
**Mitigación**:
- Prompts GPT-4 con criterios explícitos y objetivos
- Testing extensivo de consistencia de evaluaciones (100+ casos)
- Múltiples dimensiones de evaluación para capturar diferentes aspectos
- Nivel de confianza de IA incluido en respuesta
- Revisión humana periódica de evaluaciones atípicas

---

## Notas de Implementación

1. **Prioridad de Desarrollo**: Comenzar con argumentos de nivel básico (2 falacias obvias) antes de implementar niveles avanzados

2. **Banco de Argumentos**: Crear 30 argumentos validados por educadores distribuidos: 10 básicos, 15 intermedios, 5 avanzados

3. **Testing de Prompts**: Validar consistencia de evaluaciones IA con 50+ análisis de prueba antes de producción

4. **Accesibilidad del Catálogo de Falacias**: Implementar modo de "Aprendizaje" donde estudiante puede explorar falacias con ejemplos antes de analizar argumentos

5. **Gamificación**: Animaciones de "detective de lógica" al detectar falacias, sonidos de confirmación, efectos visuales de "escaneo crítico"

6. **Dashboard Docente**: Visualizar patrones de falacias más/menos detectadas por estudiante para identificar gaps de aprendizaje

7. **Integración con Módulo de Escritura**: Resultados de esta mecánica informan recomendaciones para mecánicas de escritura argumentativa (MC-26)

---

**Creado**: 2025-10-28
**Última actualización**: 2025-10-28
**Autor**: Equipo GAMILIT - Módulo de Comprensión Crítica
**Revisores**: Equipo Pedagógico, Equipo de Ética, Equipo de IA, Equipo Frontend
