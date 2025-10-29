# US-003-13: Detector de Sesgos y Falacias con IA

**ID**: US-003-13
**Título**: Detector de Sesgos y Falacias - Análisis Crítico con GPT-4
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 3 - Comprensión Crítica
**Sprint**: Sprint 7
**Story Points**: 16
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante desarrollando pensamiento crítico
**Quiero** identificar y clasificar sesgos cognitivos y falacias lógicas en textos argumentativos sobre Marie Curie
**Para** fortalecer mi capacidad de análisis crítico, detectar razonamientos falaces y evaluar argumentos de manera objetiva

---

## Valor de Negocio

La mecánica "Detector de Sesgos y Falacias" desarrolla competencias críticas fundamentales del siglo XXI: pensamiento analítico, detección de manipulación argumentativa y evaluación de credibilidad de fuentes. Estas habilidades son esenciales en la era de la desinformación y están alineadas con los estándares PISA de lectura crítica.

**Beneficios clave:**

- **Pensamiento Crítico Avanzado**: Entrena la identificación de falacias lógicas y sesgos cognitivos que distorsionan el razonamiento
- **Alfabetización Mediática**: Prepara estudiantes para evaluar críticamente información en medios digitales y redes sociales
- **Competencias PISA**: Alinea con dimensiones de "reflexión y evaluación" de las pruebas internacionales de comprensión lectora
- **IA Generativa Pedagógica**: GPT-4 genera textos con falacias sutiles y realistas, y valida detecciones de manera contextual
- **Diferenciación Competitiva**: Pocas plataformas educativas ofrecen entrenamiento sistemático en detección de falacias con IA
- **Habilidades Transferibles**: Aplicables a análisis de discursos políticos, publicidad, noticias y argumentación cotidiana
- **Engagement Intelectual**: Desafío cognitivo alto que motiva a estudiantes avanzados y fortalece autoeficacia

**ROI Estimado**: Mejora del 40% en capacidad de identificación de sesgos y del 35% en evaluación de argumentos según estudios de pensamiento crítico gamificado.

---

## Criterios de Aceptación

### CA-01: Presentación de Texto Argumentativo con Falacias
```gherkin
Given que soy un estudiante autenticado en el módulo de comprensión crítica
When accedo a la mecánica "Detector de Sesgos y Falacias"
Then debo ver:
  - Texto argumentativo sobre Marie Curie (100-200 palabras)
  - Temporizador de 12 minutos
  - Contador de falacias/sesgos detectados (0/X esperadas)
  - Instrucciones: "Lee el texto y marca las falacias o sesgos que encuentres"
  - Panel lateral con catálogo de falacias y sesgos disponibles
  - Tema visual maya/Marie Curie integrado
And el texto debe contener 2-4 falacias o sesgos intencionales
And las falacias deben ser sutiles, no evidentes
```

### CA-02: Catálogo de 12 Falacias Lógicas
```gherkin
Given que estoy en la interfaz del detector
When accedo al panel de referencia "Catálogo de Falacias"
Then debo ver las siguientes 12 falacias con definiciones breves:
  1. Ad Hominem: Atacar a la persona en vez del argumento
  2. Hombre de Paja: Distorsionar el argumento del oponente para refutarlo fácilmente
  3. Falsa Dicotomía: Presentar solo dos opciones cuando hay más alternativas
  4. Apelación a la Autoridad: Argumentar que algo es cierto solo porque una autoridad lo dice
  5. Causa Falsa (Post Hoc): Asumir que correlación implica causalidad
  6. Pendiente Resbaladiza: Argumento que una acción llevará inevitablemente a consecuencias extremas
  7. Composición: Lo que es verdad para las partes es verdad para el todo
  8. División: Lo que es verdad para el todo es verdad para cada parte
  9. Equivocación: Usar misma palabra con diferentes significados en un argumento
  10. Ambigüedad: Argumento con lenguaje deliberadamente vago o confuso
  11. Apelación a la Emoción: Manipular emociones en vez de usar lógica
  12. Apelación a la Ignorancia: Argumentar que algo es verdadero porque no se ha probado falso
And cada falacia debe tener icono distintivo
And debe incluir ejemplo breve contextualizado con Marie Curie
And el catálogo debe ser colapsable para no obstruir el texto
```

### CA-03: Catálogo de 8 Sesgos Cognitivos
```gherkin
Given que estoy en la interfaz del detector
When accedo al panel de referencia "Catálogo de Sesgos"
Then debo ver los siguientes 8 sesgos con definiciones breves:
  1. Sesgo de Confirmación: Buscar información que confirme creencias previas
  2. Sesgo de Disponibilidad: Sobrevalorar información fácilmente recordable
  3. Sesgo de Anclaje: Basar juicios en primera información recibida
  4. Sesgo de Autoridad: Sobrevalorar opiniones de figuras autoritarias
  5. Aversión a la Pérdida: Temer más las pérdidas que valorar ganancias equivalentes
  6. Sesgo de Status Quo: Preferir que las cosas permanezcan igual
  7. Efecto Halo: Juzgar todo sobre algo basado en una característica positiva
  8. Sesgo de Género: Estereotipos que distorsionan evaluación por género
And cada sesgo debe tener icono distintivo
And debe incluir ejemplo breve contextualizado con Marie Curie
And el catálogo debe ser colapsable para no obstruir el texto
```

### CA-04: Sistema de Selección y Marcado de Fragmentos
```gherkin
Given que estoy leyendo el texto argumentativo
When selecciono un fragmento de texto con el mouse
Then debo poder:
  - Ver menú contextual con opción "Marcar como falacia/sesgo"
  - El fragmento seleccionado se resalta con color naranja semitransparente
  - Aparece tooltip flotante con dropdown de clasificación
  - El fragmento marcado muestra icono de interrogación hasta clasificarlo
  - Puedo ajustar los límites de la selección arrastrando los bordes
  - Puedo eliminar el marcador haciendo clic en icono de eliminar
And el sistema debe permitir marcadores superpuestos
And cada marcador debe tener ID único para seguimiento
And el marcador persiste hasta que lo elimine o clasifique
```

### CA-05: Clasificación Multi-etiqueta de Falacias/Sesgos
```gherkin
Given que he marcado un fragmento de texto
When hago clic en el dropdown de clasificación
Then debo ver:
  - Lista de 12 falacias lógicas con iconos
  - Lista de 8 sesgos cognitivos con iconos
  - Buscador de filtrado rápido por nombre
  - Opción de seleccionar múltiples tipos (multi-tag)
  - Botón "Confirmar clasificación"
And cuando selecciono un tipo:
  - El marcador cambia de color según el tipo
  - Se muestra el icono correspondiente sobre el texto
  - Puedo agregar otro tipo al mismo fragmento
  - El contador de detecciones se incrementa
And el sistema debe validar que seleccione al menos un tipo
```

### CA-06: Campo de Explicación Requerida
```gherkin
Given que he clasificado un fragmento como falacia o sesgo
When hago clic en "Confirmar clasificación"
Then debo ver un campo de texto que requiere:
  - Explicación de por qué es una falacia/sesgo (mínimo 50 caracteres)
  - Placeholder: "¿Por qué este fragmento contiene [tipo seleccionado]?"
  - Contador de caracteres en tiempo real
  - Validación: debe mencionar el tipo de falacia/sesgo
  - Botón "Guardar explicación" deshabilitado si <50 caracteres
And cuando guardo la explicación:
  - El marcador cambia a color definitivo (verde si correcto)
  - Se registra la explicación para validación posterior
  - No se otorgan puntos hasta validación con IA
And puedo editar la explicación antes de enviar para validación final
```

### CA-07: Generación de Textos con Falacias por GPT-4
```gherkin
Given que el sistema necesita generar un nuevo ejercicio
When el backend solicita texto a GPT-4
Then debe:
  - Enviar prompt estructurado: "Genera texto argumentativo sobre Marie Curie con [2-4] falacias sutiles"
  - Especificar tipos de falacias a incluir (aleatorio de los 20 tipos)
  - Solicitar que las falacias sean sutiles y realistas
  - Incluir contexto histórico preciso de Marie Curie
  - Longitud: 100-200 palabras
  - Recibir respuesta con texto y metadatos de falacias insertadas
  - Tiempo de respuesta < 4 segundos
  - Guardar texto generado en base de datos con falacias etiquetadas
And el sistema debe regenerar si falacias son demasiado evidentes
And debe cachear textos para reducir costos de API
```

### CA-08: Validación de Detección con GPT-4
```gherkin
Given que he completado el marcado y clasificación de todas las falacias
When presiono "Enviar para validación"
Then el sistema debe:
  - Enviar a GPT-4: texto original + marcadores + clasificaciones + explicaciones
  - Solicitar validación de cada detección: correcta/parcial/incorrecta
  - Solicitar feedback constructivo por cada detección
  - Identificar falacias que no detecté (falsos negativos)
  - Validar calidad de las explicaciones (profundidad, precisión)
  - Calcular score global de detección (0-100)
  - Tiempo de respuesta < 5 segundos
And la validación debe considerar:
  - Precisión de la identificación del fragmento
  - Corrección de la clasificación del tipo
  - Calidad de la explicación argumentativa
  - Completitud (¿encontré todas las falacias?)
```

### CA-09: Feedback Detallado y Educativo
```gherkin
Given que la validación con IA ha finalizado
When el sistema muestra los resultados
Then debo ver:
  - Resumen visual: X/Y falacias detectadas correctamente
  - Cada marcador en color: verde (correcto), amarillo (parcial), rojo (incorrecto)
  - Panel de feedback expandible por cada detección
  - Explicación de IA de por qué es correcta/incorrecta (50-100 palabras)
  - Falacias que no detecté resaltadas en azul con etiqueta
  - Explicación educativa de cada falacia no detectada
  - Sugerencias para mejorar análisis crítico
  - Score final con desglose: detección (50%) + clasificación (30%) + explicación (20%)
And debo poder:
  - Ver comparación lado a lado: mi clasificación vs correcta
  - Leer justificación de IA para cada evaluación
  - Acceder a definición ampliada de falacias no comprendidas
  - Guardar feedback para revisión posterior
```

### CA-10: Sistema de Puntuación con ML Coins
```gherkin
Given que he completado el ejercicio y recibí validación
When se calcula mi recompensa en ML Coins
Then debe:
  - Base: 100 ML por ejercicio completado
  - +25 ML por cada detección correcta (fragmento + clasificación)
  - +10 ML bonus por explicación de alta calidad (evaluada por IA)
  - -5 ML por cada falso positivo (marcar algo que no es falacia)
  - +50 ML bonus si detecté todas las falacias (100% recall)
  - +30 ML bonus si score de explicaciones > 85%
  - Máximo total: 250 ML por ejercicio
  - Mínimo garantizado: 30 ML (participación)
And la puntuación debe mostrarse con animación de acumulación
And debe registrarse en progress_tracking con métricas detalladas
And debe actualizar el saldo de ML Coins inmediatamente
```

### CA-11: Sistema de Logros Especializados
```gherkin
Given que completo ejercicios exitosamente
When alcanzo ciertos hitos de desempeño
Then debo desbloquear logros como:
  - "Detector Novato" (5 ejercicios con ≥60% precisión): Badge bronce + 50 ML
  - "Cazador de Falacias" (15 ejercicios con ≥70% precisión): Badge plata + 100 ML
  - "Lógico Curie" (Detectar 50 falacias correctamente): Badge oro + 150 ML
  - "Master de Sesgos" (Detectar 30 sesgos correctamente): Badge especial + 150 ML
  - "Perfeccionista Crítico" (10 ejercicios con 100% detección): Badge diamante + 250 ML
  - "Explicador Experto" (20 explicaciones con score >90%): Badge arcoíris + 200 ML
  - "Ad Hominem Hunter" (Detectar 15 falacias ad hominem): Badge temático
  - "Sesgo de Género Vigilante" (Detectar 10 sesgos de género): Badge temático
And cada logro debe mostrar:
  - Notificación visual con animación maya
  - Descripción del logro y su importancia pedagógica
  - Progreso hacia próximo logro de la categoría
  - Badge agregado al perfil público del estudiante
```

### CA-12: Estadísticas y Análisis de Progreso
```gherkin
Given que accedo a mi perfil de detector de sesgos
When visualizo la sección "Mis Estadísticas Críticas"
Then debo ver:
  - Tasa de detección global: X% de falacias identificadas
  - Tasa de precisión: Y% de detecciones correctas
  - Desglose por tipo de falacia: cuáles detecto mejor/peor
  - Desglose por tipo de sesgo: cuáles detecto mejor/peor
  - Gráfico de evolución de precisión en el tiempo
  - Comparación con promedio de mi rango Maya
  - Tipos de falacia que debo practicar más (recomendación IA)
  - Historial de todos los ejercicios con posibilidad de revisarlos
  - Tiempo promedio por ejercicio
  - Racha actual de ejercicios con ≥70% precisión
And debo poder:
  - Filtrar estadísticas por período (última semana, mes, todo)
  - Descargar reporte PDF de progreso
  - Comparar mi desempeño con compañeros (anónimo)
  - Acceder a ejercicios archivados para repasar
```

### CA-13: Modo Práctica por Tipo de Falacia
```gherkin
Given que quiero mejorar en un tipo específico de falacia
When selecciono "Modo Práctica: [tipo de falacia]"
Then el sistema debe:
  - Generar ejercicios con foco en ese tipo de falacia
  - Incluir 2-3 falacias del tipo seleccionado por texto
  - Proporcionar explicaciones más detalladas de ese tipo
  - Mostrar ejemplos adicionales contextualizados
  - Otorgar puntos dobles por detecciones correctas del tipo practicado
  - Limitar a 5 ejercicios de práctica por día por tipo
  - Registrar práctica enfocada en analytics
And al completar 5 ejercicios de práctica con ≥80% precisión:
  - Desbloquear badge "Especialista en [tipo de falacia]"
  - Otorgar bonus de 100 ML
  - Actualizar estadísticas de dominio por tipo
```

### CA-14: Integración con Progress Tracking
```gherkin
Given que completo un ejercicio de detector de sesgos
When el sistema registra mi progreso
Then debe guardar en progress_tracking:
  - activity_type: 'bias_fallacy_detector'
  - time_spent: minutos empleados
  - score_obtained: puntuación final (0-250 ML)
  - performance_metrics: {
      fallacies_detected: número de falacias detectadas,
      fallacies_total: número total de falacias en el texto,
      detection_rate: porcentaje de recall,
      precision_rate: porcentaje de precisión (sin falsos positivos),
      explanation_quality: score promedio de explicaciones (0-100),
      fallacy_types_breakdown: objeto con conteo por tipo,
      bias_types_breakdown: objeto con conteo por tipo,
      false_positives: número de marcadores incorrectos,
      false_negatives: número de falacias no detectadas,
      avg_explanation_length: longitud promedio de explicaciones
    }
And debe actualizar:
  - Estadísticas globales del estudiante en dashboard
  - Ranking de pensamiento crítico del módulo 3
  - Recomendaciones de ejercicios adaptativos
  - Perfil de fortalezas/debilidades en análisis crítico
```

---

## Definition of Done

### Frontend
- [ ] **Componente React Principal**: `BiasAndFallacyDetector.tsx` con TypeScript, hooks de estado, Framer Motion animations
- [ ] **Sistema de Text Highlighting**: Implementación de selección de texto, creación de marcadores superpuestos, ajuste de límites
- [ ] **Menú Contextual de Clasificación**: Dropdown multi-etiqueta con búsqueda, iconos distintivos, validación de selección
- [ ] **Panel de Catálogos**: `FallacyCatalog.tsx` y `BiasCatalog.tsx` con definiciones, ejemplos, iconos, colapsable
- [ ] **Editor de Explicaciones**: Textarea con validación de longitud, contador, placeholder dinámico, estado de guardado
- [ ] **Interfaz de Feedback**: Comparación visual mi clasificación vs correcta, desglose de scores, falacias no detectadas
- [ ] **Panel de Estadísticas**: Gráficos con Chart.js, filtros temporales, comparación con promedios, recomendaciones
- [ ] **Sistema de Logros**: Notificaciones toast con animación maya, badges visuales, progreso hacia próximos logros
- [ ] **Modo Práctica**: Selector de tipo de falacia, contador de ejercicios de práctica, explicaciones ampliadas
- [ ] **Responsive Design**: Mobile-first con adaptaciones para tablet y desktop, catálogos en sidebar/modal según viewport
- [ ] **Accesibilidad WCAG 2.1 AA**: Navegación por teclado completa, ARIA labels, roles, contraste de colores

### Backend
- [ ] **API Endpoints RESTful**:
  - `GET /api/educational/bias-detector/exercise` - Obtener ejercicio aleatorio o específico
  - `GET /api/educational/bias-detector/exercise/new` - Generar nuevo ejercicio con GPT-4
  - `POST /api/educational/bias-detector/validate` - Validar detecciones con GPT-4
  - `GET /api/educational/bias-detector/statistics/:studentId` - Obtener estadísticas del estudiante
  - `GET /api/educational/bias-detector/history/:studentId` - Historial de ejercicios
  - `POST /api/educational/bias-detector/practice/:fallacyType` - Iniciar modo práctica
- [ ] **Service Layer**: `bias-detector.service.ts` con lógica de negocio, validación, scoring, analytics
- [ ] **OpenAI Integration Service**: `openai-fallacy.service.ts` con generación de textos, validación de detecciones, manejo de errores
- [ ] **Prompts Optimizados GPT-4**:
  - Prompt de generación de textos con falacias sutiles (estructura, ejemplos, constraints)
  - Prompt de validación multi-dimensional (precisión fragmento, corrección clasificación, calidad explicación)
  - Prompt de feedback educativo constructivo (fortalezas, áreas de mejora, ejemplos)
- [ ] **Algoritmo de Scoring**: Cálculo de puntuación con bonificaciones, penalizaciones, máximos/mínimos configurables
- [ ] **Sistema de Logros**: Lógica de detección de hitos, otorgamiento de badges, bonus de ML Coins
- [ ] **Analytics Engine**: Agregación de métricas por estudiante, cálculo de tasas de detección/precisión, recomendaciones adaptativas

### Base de Datos
- [ ] **Tabla `fallacy_detection_exercises`**:
  ```sql
  - id (PK)
  - text (TEXT) - Texto argumentativo con falacias
  - source ('ai_generated' | 'curated')
  - fallacies_metadata (JSONB) - Falacias intencionales con posiciones
  - difficulty ('easy' | 'medium' | 'hard')
  - created_at, updated_at
  ```
- [ ] **Tabla `fallacy_detection_attempts`**:
  ```sql
  - id (PK)
  - student_id (FK)
  - exercise_id (FK)
  - markers (JSONB) - Fragmentos marcados con posiciones
  - classifications (JSONB) - Tipos de falacia/sesgo asignados
  - explanations (JSONB) - Explicaciones del estudiante
  - ai_validation (JSONB) - Resultados de validación GPT-4
  - score_obtained (INT)
  - time_spent (INT) - Segundos
  - submitted_at, validated_at
  ```
- [ ] **Tabla `fallacy_catalog`**:
  ```sql
  - id (PK)
  - name (VARCHAR) - Nombre de la falacia/sesgo
  - type ('fallacy' | 'bias')
  - definition (TEXT) - Definición breve
  - example_curie (TEXT) - Ejemplo contextualizado con Marie Curie
  - icon (VARCHAR) - Código del icono
  - category (VARCHAR) - Categoría (lógica, emocional, etc.)
  ```
- [ ] **Índices Optimizados**: student_id, exercise_id, submitted_at, score_obtained para queries rápidas
- [ ] **Triggers**: Actualización automática de estadísticas globales al insertar attempt

### Integración con OpenAI
- [ ] **Configuración Segura**: API key en variables de entorno, rotación periódica, rate limiting
- [ ] **Manejo de Errores**: Retry con exponential backoff, timeout de 10 segundos, fallback a ejercicios pre-generados
- [ ] **Cache de Respuestas**: Redis para cachear validaciones similares, ejercicios generados, reducir costos API
- [ ] **Monitoreo de Costos**: Dashboard con gasto diario/mensual, alertas a $500/mes, límite hard a $1000/mes
- [ ] **Content Moderation**: Filtros para prevenir generación de contenido inapropiado, validación de output antes de mostrar
- [ ] **Logging Detallado**: Registro de requests/responses para debugging, análisis de calidad de prompts

### Testing
- [ ] **Tests Unitarios (≥85% cobertura)**:
  - Algoritmo de scoring con diferentes escenarios
  - Validación de formato de marcadores y clasificaciones
  - Lógica de detección de logros y otorgamiento de recompensas
  - Parsing de respuestas de OpenAI con casos edge
- [ ] **Tests de Integración**:
  - Flujo completo: obtener ejercicio → marcar → clasificar → validar → recibir feedback
  - Integración con OpenAI con mocks de respuestas
  - Registro correcto en progress_tracking con métricas
  - Actualización de estadísticas globales
- [ ] **Tests E2E con Playwright**:
  - Usuario completa ejercicio básico (2 falacias detectadas correctamente)
  - Usuario comete errores (falsos positivos, falsos negativos) y recibe feedback
  - Usuario desbloquea logro tras completar múltiples ejercicios
  - Usuario accede a estadísticas y visualiza progreso
  - Modo práctica por tipo de falacia funciona correctamente
- [ ] **Tests de Performance**:
  - Carga de ejercicio < 1 segundo
  - Validación con GPT-4 < 5 segundos (p95)
  - Sistema soporta 50 validaciones concurrentes sin degradación

### Documentación
- [ ] **API Documentation**: OpenAPI/Swagger spec completo con ejemplos de request/response
- [ ] **Catálogo de Falacias**: Documento PDF/Markdown con las 12 falacias, definiciones ampliadas, múltiples ejemplos
- [ ] **Catálogo de Sesgos**: Documento PDF/Markdown con los 8 sesgos, definiciones ampliadas, contexto psicológico
- [ ] **Guía Pedagógica**: Documento para docentes explicando cómo usar la mecánica, objetivos de aprendizaje, rúbricas de evaluación
- [ ] **Prompts GPT-4**: Repositorio versionado de prompts con changelog, métricas de efectividad, ejemplos de outputs
- [ ] **Criterios de Evaluación IA**: Transparencia sobre cómo GPT-4 evalúa detecciones, rubrica interna, ejemplos de validación

### Calidad y Performance
- [ ] **Linting y Formatting**: ESLint + Prettier sin warnings, código pasa pre-commit hooks
- [ ] **Type Safety**: TypeScript strict mode, 0 any types, interfaces completas para todos los modelos
- [ ] **Security**: Input sanitization para prevenir XSS, rate limiting a 30 requests/min por usuario, validación de JWT
- [ ] **Performance**:
  - Lighthouse score > 90 en mobile
  - First Contentful Paint < 1.5s
  - Time to Interactive < 3s
  - Animaciones a 60fps
- [ ] **Monitoring**:
  - Sentry para error tracking
  - Logs estructurados con Winston
  - Métricas de latencia de OpenAI en Grafana
  - Alertas automáticas si tasa de error > 2%

### DevOps
- [ ] **CI/CD Pipeline**: Tests automáticos en cada PR, deploy automático a staging tras merge
- [ ] **Database Migrations**: Scripts Flyway/Knex para crear tablas, índices, seed data de catálogos
- [ ] **Environment Configuration**: Variables de entorno documentadas, ejemplos en .env.example
- [ ] **Rollback Plan**: Procedimiento documentado para revertir release si hay issues críticos

---

## Notas Técnicas

### Arquitectura

```
┌─────────────────────────────────────────────────────────────────┐
│                        FRONTEND (React)                          │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │  BiasAndFallacyDetector.tsx                              │   │
│  │  - Text highlighting con selección de fragmentos         │   │
│  │  - Menú contextual de clasificación multi-etiqueta       │   │
│  │  - Editor de explicaciones con validación                │   │
│  │  - Feedback visual comparativo                           │   │
│  │  - Panel de estadísticas con Chart.js                    │   │
│  └──────────────────────────────────────────────────────────┘   │
│                                                                   │
│  ┌──────────────────┐  ┌──────────────────┐                     │
│  │ FallacyCatalog   │  │  BiasCatalog     │                     │
│  │ - 12 falacias    │  │  - 8 sesgos      │                     │
│  │ - Definiciones   │  │  - Ejemplos      │                     │
│  └──────────────────┘  └──────────────────┘                     │
└──────────────────────────┬──────────────────────────────────────┘
                           │ HTTPS / JWT Auth
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│                    API GATEWAY (Express)                         │
│  - Rate Limiting (30 req/min por usuario)                       │
│  - Autenticación JWT                                             │
│  - Input Validation con Joi                                      │
│  - Error Handling centralizado                                   │
└──────────────────────────┬──────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────┐
│              BIAS DETECTOR SERVICE (Business Logic)              │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │  bias-detector.service.ts                                │   │
│  │  - Gestión de ejercicios (obtener, cachear)              │   │
│  │  - Validación de marcadores y clasificaciones            │   │
│  │  - Cálculo de scoring con bonificaciones                 │   │
│  │  - Detección de logros y otorgamiento de rewards         │   │
│  │  - Agregación de estadísticas por estudiante             │   │
│  │  - Generación de recomendaciones adaptativas             │   │
│  └──────────────────────────────────────────────────────────┘   │
└───────────┬─────────────────────────────────┬───────────────────┘
            │                                 │
            ▼                                 ▼
┌─────────────────────────┐     ┌─────────────────────────────────┐
│   OPENAI SERVICE        │     │   POSTGRESQL DATABASE           │
│  ┌────────────────────┐ │     │  gamilit_platform               │
│  │ openai-fallacy.    │ │     │                                 │
│  │ service.ts         │ │     │  ┌─────────────────────────┐   │
│  │                    │ │     │  │ fallacy_detection_      │   │
│  │ - Generación de    │ │     │  │ exercises               │   │
│  │   textos con       │ │     │  │ - id, text, metadata    │   │
│  │   falacias sutiles │ │     │  └─────────────────────────┘   │
│  │ - Validación multi-│ │     │                                 │
│  │   dimensional con  │ │     │  ┌─────────────────────────┐   │
│  │   GPT-4            │ │     │  │ fallacy_detection_      │   │
│  │ - Feedback         │ │     │  │ attempts                │   │
│  │   educativo        │ │     │  │ - student_id, markers,  │   │
│  │ - Manejo de        │ │     │  │   classifications,      │   │
│  │   errores y retry  │ │     │  │   ai_validation, score  │   │
│  │ - Cache en Redis   │ │     │  └─────────────────────────┘   │
│  └────────────────────┘ │     │                                 │
│                         │     │  ┌─────────────────────────┐   │
│  GPT-4 Turbo            │     │  │ fallacy_catalog         │   │
│  - Temperature: 0.7     │     │  │ - 12 falacias           │   │
│  - Max tokens: 500      │     │  │ - 8 sesgos              │   │
│  - Timeout: 10s         │     │  │ - Definiciones, ejemplos│   │
└─────────────────────────┘     │  └─────────────────────────┘   │
                                │                                 │
                                │  ┌─────────────────────────┐   │
                                │  │ progress_tracking       │   │
                                │  │ - Métricas detalladas   │   │
                                │  │ - Historial de intentos │   │
                                │  └─────────────────────────┘   │
                                └─────────────────────────────────┘
```

### Modelo de Datos Detallado

```typescript
// ==================== CATÁLOGOS ====================

interface FallacyDefinition {
  id: string;
  name: string;
  type: 'fallacy' | 'bias';
  category: 'logical' | 'emotional' | 'rhetorical' | 'cognitive';
  definition: string; // Definición breve (50-100 palabras)
  extendedDefinition: string; // Definición ampliada (200-300 palabras)
  exampleCurie: string; // Ejemplo contextualizado con Marie Curie
  additionalExamples: string[]; // 2-3 ejemplos adicionales
  icon: string; // Código del icono (ej: 'ad-hominem-icon')
  color: string; // Color hex para marcadores
  relatedTypes: string[]; // IDs de falacias/sesgos relacionados
  difficulty: 'easy' | 'medium' | 'hard'; // Dificultad de detección
}

// Catálogo de 12 falacias lógicas
const FALLACY_TYPES = {
  AD_HOMINEM: 'ad_hominem',
  STRAW_MAN: 'straw_man',
  FALSE_DICHOTOMY: 'false_dichotomy',
  APPEAL_TO_AUTHORITY: 'appeal_to_authority',
  FALSE_CAUSE: 'false_cause',
  SLIPPERY_SLOPE: 'slippery_slope',
  COMPOSITION: 'composition',
  DIVISION: 'division',
  EQUIVOCATION: 'equivocation',
  AMBIGUITY: 'ambiguity',
  APPEAL_TO_EMOTION: 'appeal_to_emotion',
  APPEAL_TO_IGNORANCE: 'appeal_to_ignorance'
} as const;

// Catálogo de 8 sesgos cognitivos
const BIAS_TYPES = {
  CONFIRMATION: 'confirmation_bias',
  AVAILABILITY: 'availability_bias',
  ANCHORING: 'anchoring_bias',
  AUTHORITY: 'authority_bias',
  LOSS_AVERSION: 'loss_aversion',
  STATUS_QUO: 'status_quo_bias',
  HALO_EFFECT: 'halo_effect',
  GENDER_BIAS: 'gender_bias'
} as const;

// ==================== EJERCICIOS ====================

interface FallacyExercise {
  id: string;
  text: string; // Texto argumentativo (100-200 palabras)
  source: 'ai_generated' | 'curated'; // Origen del texto

  // Metadata de falacias intencionales (ground truth)
  fallaciesMetadata: Array<{
    type: typeof FALLACY_TYPES[keyof typeof FALLACY_TYPES] | typeof BIAS_TYPES[keyof typeof BIAS_TYPES];
    startPosition: number; // Índice de inicio en el texto
    endPosition: number; // Índice de fin en el texto
    fragmentText: string; // Fragmento exacto con la falacia
    explanation: string; // Por qué es una falacia (para feedback)
    severity: 'subtle' | 'moderate' | 'obvious'; // Qué tan evidente es
  }>;

  difficulty: 'easy' | 'medium' | 'hard';
  expectedFallaciesCount: number; // Número de falacias a encontrar
  expectedTime: number; // Tiempo estimado en segundos (720 = 12 min)

  // Metadata de generación si es IA
  generationPrompt?: string;
  generatedAt?: Date;
  gpt4Model?: string;

  timesUsed: number; // Cuántas veces se usó este ejercicio
  avgDetectionRate: number; // Promedio de falacias detectadas por estudiantes

  createdAt: Date;
  updatedAt: Date;
}

// ==================== MARCADORES DEL ESTUDIANTE ====================

interface StudentMarker {
  id: string; // UUID del marcador
  startPosition: number; // Índice de inicio en el texto
  endPosition: number; // Índice de fin en el texto
  fragmentText: string; // Fragmento marcado por el estudiante

  // Clasificación multi-etiqueta
  classifications: Array<{
    type: typeof FALLACY_TYPES[keyof typeof FALLACY_TYPES] | typeof BIAS_TYPES[keyof typeof BIAS_TYPES];
    confidence?: number; // Nivel de confianza del estudiante (1-5) opcional
  }>;

  // Explicación del estudiante
  explanation: string; // Mínimo 50 caracteres
  explanationLength: number; // Para analytics

  markedAt: Date; // Timestamp de cuando se marcó
  classifiedAt?: Date; // Timestamp de cuando se clasificó
  explainedAt?: Date; // Timestamp de cuando se explicó
}

// ==================== VALIDACIÓN DE IA ====================

interface AIValidationResult {
  marker_id: string; // Referencia al marcador del estudiante

  // Validación de fragmento
  fragmentValidation: {
    isCorrectFragment: boolean; // ¿Marcó el fragmento correcto?
    fragmentAccuracy: number; // 0-100, precisión del fragmento
    feedback: string; // Feedback específico sobre el fragmento
  };

  // Validación de clasificación
  classificationValidation: {
    isCorrectType: boolean; // ¿Clasificó correctamente el tipo?
    suggestedTypes: string[]; // Tipos sugeridos por IA si es incorrecto
    feedback: string; // Feedback específico sobre la clasificación
  };

  // Validación de explicación
  explanationValidation: {
    qualityScore: number; // 0-100, calidad de la explicación
    depth: 'superficial' | 'adequate' | 'deep'; // Profundidad del análisis
    mentionsKeyElements: boolean; // ¿Menciona elementos clave de la falacia?
    feedback: string; // Feedback específico sobre la explicación
    strengths: string[]; // Fortalezas de la explicación
    improvements: string[]; // Áreas de mejora
  };

  // Validación global del marcador
  overallAssessment: 'correct' | 'partial' | 'incorrect';
  overallScore: number; // 0-100
  educationalFeedback: string; // Feedback constructivo general (100-200 palabras)
}

// ==================== INTENTO COMPLETO ====================

interface FallacyDetectionAttempt {
  id: string;
  studentId: string;
  exerciseId: string;

  // Marcadores del estudiante
  markers: StudentMarker[];

  // Validación de IA por marcador
  aiValidation: AIValidationResult[];

  // Falacias no detectadas (falsos negativos)
  missedFallacies: Array<{
    type: string;
    fragmentText: string;
    explanation: string; // Explicación educativa de por qué es importante
  }>;

  // Falsos positivos (marcó algo que no es falacia)
  falsePositives: Array<{
    markerId: string;
    reason: string; // Por qué no es una falacia
  }>;

  // Métricas de desempeño
  metrics: {
    detectionRate: number; // Recall: falacias encontradas / total falacias (0-100)
    precisionRate: number; // Precisión: detecciones correctas / total marcadores (0-100)
    f1Score: number; // Media armónica de precision y recall
    explanationAvgQuality: number; // Promedio de calidad de explicaciones (0-100)
    correctClassifications: number; // Número de clasificaciones correctas
    partialClassifications: number; // Número de clasificaciones parciales
    incorrectClassifications: number; // Número de clasificaciones incorrectas
    falsePositivesCount: number;
    falseNegativesCount: number;
  };

  // Puntuación
  scoreObtained: number; // ML Coins ganados (30-250)
  scoreBreakdown: {
    baseScore: number; // 100 ML base
    detectionBonus: number; // +25 ML por detección correcta
    explanationBonus: number; // +10 ML por explicación de calidad
    perfectRecallBonus: number; // +50 ML si detectó todas
    falsePositivePenalty: number; // -5 ML por falso positivo
    totalBeforeCap: number; // Antes de aplicar máximo/mínimo
    finalScore: number; // Después de aplicar límites
  };

  // Tiempo
  timeSpent: number; // Segundos
  startedAt: Date;
  submittedAt: Date;
  validatedAt: Date;

  // Estado
  status: 'in_progress' | 'submitted' | 'validated';

  // Modo de práctica
  practiceMode?: {
    enabled: boolean;
    focusType?: string; // Tipo de falacia/sesgo en práctica
  };
}

// ==================== ESTADÍSTICAS DEL ESTUDIANTE ====================

interface StudentFallacyStatistics {
  studentId: string;

  // Estadísticas globales
  totalAttempts: number;
  totalFallaciesDetected: number;
  totalFallaciesInExercises: number;

  // Tasas generales
  avgDetectionRate: number; // Promedio de recall
  avgPrecisionRate: number; // Promedio de precision
  avgF1Score: number;
  avgExplanationQuality: number;

  // Desglose por tipo de falacia
  fallacyTypeBreakdown: {
    [fallacyType: string]: {
      timesEncountered: number; // Veces que apareció en ejercicios
      timesDetected: number; // Veces que la detectó
      detectionRate: number; // Porcentaje de detección
      avgExplanationQuality: number; // Calidad promedio de explicaciones
      mastery: 'novice' | 'intermediate' | 'advanced' | 'expert'; // Nivel de dominio
    };
  };

  // Desglose por tipo de sesgo
  biasTypeBreakdown: {
    [biasType: string]: {
      timesEncountered: number;
      timesDetected: number;
      detectionRate: number;
      avgExplanationQuality: number;
      mastery: 'novice' | 'intermediate' | 'advanced' | 'expert';
    };
  };

  // Tendencias temporales
  weeklyProgress: Array<{
    weekStart: Date;
    attempts: number;
    avgDetectionRate: number;
    avgPrecisionRate: number;
  }>;

  // Recomendaciones
  recommendations: Array<{
    type: 'practice_focus' | 'strength' | 'improvement_area';
    message: string;
    relatedFallacyTypes: string[];
  }>;

  // Logros
  achievementsUnlocked: Array<{
    achievementId: string;
    unlockedAt: Date;
  }>;

  // Racha actual
  currentStreak: number; // Ejercicios consecutivos con ≥70% precisión
  longestStreak: number;

  lastUpdated: Date;
}
```

### Prompts GPT-4 Optimizados

#### 1. Prompt de Generación de Textos con Falacias

```typescript
const GENERATION_PROMPT = `
Eres un experto en lógica argumentativa y pensamiento crítico. Tu tarea es generar un texto argumentativo sobre Marie Curie que contenga falacias lógicas sutiles para un ejercicio educativo de nivel secundaria/preparatoria.

CONTEXTO:
- Audiencia: Estudiantes de 15-18 años
- Objetivo: Entrenar detección de falacias en argumentos aparentemente convincentes
- Tema: Marie Curie, su vida, logros científicos, desafíos, legado

INSTRUCCIONES:
1. Genera un texto argumentativo de 100-200 palabras sobre Marie Curie
2. El texto debe tener una tesis central (ej: "Marie Curie fue la mejor científica de la historia")
3. Incluye EXACTAMENTE {{fallacyCount}} falacias de los siguientes tipos: {{fallacyTypes}}
4. Las falacias deben ser SUTILES, no evidentes. Deben parecer argumentos válidos a primera vista
5. Mantén información histórica PRECISA. No inventes hechos sobre Marie Curie
6. El texto debe ser coherente y bien escrito, como un artículo de opinión real
7. Evita falacias demasiado obvias como "todos lo saben" o "siempre ha sido así"

TIPOS DE FALACIA A INCLUIR:
{{fallacyTypesDescriptions}}

FORMATO DE RESPUESTA (JSON):
{
  "text": "Texto completo del argumento...",
  "fallacies": [
    {
      "type": "ad_hominem",
      "fragmentText": "Fragmento exacto con la falacia",
      "startPosition": 45,
      "endPosition": 120,
      "explanation": "Por qué este fragmento contiene la falacia",
      "severity": "subtle"
    }
  ],
  "difficulty": "medium",
  "thesis": "Tesis central del argumento"
}

EJEMPLO DE FALACIA SUTIL:
"Aunque Marie Curie ganó dos premios Nobel, muchos científicos contemporáneos dudaban de su capacidad, por lo que sus logros son cuestionables."
→ Esto es ad hominem sutil: ataca la credibilidad basándose en opiniones de otros, no en evidencia de sus logros.

GENERA EL TEXTO AHORA:
`;

// Uso del prompt
const generateExerciseText = async (fallacyTypes: string[], count: number) => {
  const fallacyDescriptions = fallacyTypes.map(type =>
    `${type}: ${FALLACY_CATALOG[type].definition}`
  ).join('\n');

  const prompt = GENERATION_PROMPT
    .replace('{{fallacyCount}}', count.toString())
    .replace('{{fallacyTypes}}', fallacyTypes.join(', '))
    .replace('{{fallacyTypesDescriptions}}', fallacyDescriptions);

  const response = await openai.chat.completions.create({
    model: 'gpt-4-turbo',
    messages: [
      { role: 'system', content: 'Eres un experto en lógica y generación de contenido educativo.' },
      { role: 'user', content: prompt }
    ],
    temperature: 0.7,
    max_tokens: 800,
    response_format: { type: 'json_object' }
  });

  return JSON.parse(response.choices[0].message.content);
};
```

#### 2. Prompt de Validación Multi-dimensional

```typescript
const VALIDATION_PROMPT = `
Eres un profesor experto en pensamiento crítico evaluando la capacidad de un estudiante para detectar falacias y sesgos en textos argumentativos.

TEXTO ORIGINAL:
{{originalText}}

FALACIAS REALES EN EL TEXTO (ground truth):
{{actualFallacies}}

DETECCIÓN DEL ESTUDIANTE:
El estudiante marcó el siguiente fragmento:
- Fragmento: "{{studentFragment}}"
- Posición: {{startPos}} a {{endPos}}
- Clasificación: {{studentClassification}}
- Explicación: "{{studentExplanation}}"

TU TAREA:
Evalúa la detección del estudiante en 3 dimensiones:

1. VALIDACIÓN DE FRAGMENTO (0-100):
   - ¿El fragmento marcado contiene realmente una falacia?
   - ¿Es el fragmento correcto o debió marcar otro?
   - ¿La selección es precisa (no demasiado larga/corta)?

2. VALIDACIÓN DE CLASIFICACIÓN (0-100):
   - ¿La clasificación del tipo de falacia es correcta?
   - Si no es exacta, ¿está relacionada o completamente incorrecta?
   - ¿Hay tipos alternativos válidos?

3. VALIDACIÓN DE EXPLICACIÓN (0-100):
   - ¿La explicación demuestra comprensión profunda de por qué es una falacia?
   - ¿Menciona los elementos clave de la falacia?
   - ¿Es superficial, adecuada o profunda?
   - ¿Proporciona razonamiento lógico?

CRITERIOS DE EVALUACIÓN:
- Correcto: Fragmento preciso + Clasificación correcta + Explicación adecuada (score ≥80)
- Parcial: 1-2 dimensiones correctas (score 50-79)
- Incorrecto: Fragmento incorrecto o clasificación muy errónea (score <50)

FORMATO DE RESPUESTA (JSON):
{
  "fragmentValidation": {
    "isCorrectFragment": true/false,
    "fragmentAccuracy": 85,
    "feedback": "El fragmento marcado contiene efectivamente la falacia de... Sin embargo, podrías haber incluido..."
  },
  "classificationValidation": {
    "isCorrectType": true/false,
    "suggestedTypes": ["appeal_to_authority"],
    "feedback": "La clasificación como 'ad hominem' es correcta porque..."
  },
  "explanationValidation": {
    "qualityScore": 75,
    "depth": "adequate",
    "mentionsKeyElements": true,
    "feedback": "Tu explicación identifica correctamente que...",
    "strengths": ["Identifica el ataque a la persona", "Explica por qué es problemático"],
    "improvements": ["Podría profundizar en las implicaciones lógicas", "Agregar ejemplo de argumento válido alternativo"]
  },
  "overallAssessment": "correct",
  "overallScore": 82,
  "educationalFeedback": "Excelente detección. Identificaste correctamente que este fragmento contiene una falacia ad hominem porque... Para mejorar, considera..."
}

EVALÚA LA DETECCIÓN DEL ESTUDIANTE AHORA:
`;

const validateStudentDetection = async (
  originalText: string,
  actualFallacies: any[],
  studentMarker: StudentMarker
) => {
  const prompt = VALIDATION_PROMPT
    .replace('{{originalText}}', originalText)
    .replace('{{actualFallacies}}', JSON.stringify(actualFallacies, null, 2))
    .replace('{{studentFragment}}', studentMarker.fragmentText)
    .replace('{{startPos}}', studentMarker.startPosition.toString())
    .replace('{{endPos}}', studentMarker.endPosition.toString())
    .replace('{{studentClassification}}', JSON.stringify(studentMarker.classifications))
    .replace('{{studentExplanation}}', studentMarker.explanation);

  const response = await openai.chat.completions.create({
    model: 'gpt-4-turbo',
    messages: [
      { role: 'system', content: 'Eres un profesor experto en pensamiento crítico y evaluación educativa.' },
      { role: 'user', content: prompt }
    ],
    temperature: 0.3, // Más determinístico para evaluación
    max_tokens: 600,
    response_format: { type: 'json_object' }
  });

  return JSON.parse(response.choices[0].message.content);
};
```

#### 3. Prompt de Feedback Educativo Final

```typescript
const FINAL_FEEDBACK_PROMPT = `
Eres un profesor experto en pensamiento crítico proporcionando feedback constructivo a un estudiante que acaba de completar un ejercicio de detección de falacias.

RESUMEN DEL DESEMPEÑO:
- Falacias en el texto: {{totalFallacies}}
- Falacias detectadas correctamente: {{correctDetections}}
- Falsos positivos: {{falsePositives}}
- Falacias no detectadas: {{missedFallacies}}
- Tasa de detección: {{detectionRate}}%
- Tasa de precisión: {{precisionRate}}%
- Calidad promedio de explicaciones: {{avgExplanationQuality}}/100

FORTALEZAS OBSERVADAS:
{{strengths}}

ÁREAS DE MEJORA:
{{improvements}}

FALACIAS NO DETECTADAS:
{{missedFallaciesDetails}}

TU TAREA:
Genera feedback educativo constructivo (150-250 palabras) que:
1. Celebre los éxitos específicos del estudiante
2. Explique las áreas de mejora sin desmotivar
3. Proporcione consejos prácticos para mejorar detección
4. Sugiera recursos o tipos de falacia para practicar
5. Sea motivador y constructivo

TONO: Positivo, constructivo, mentor experimentado

FORMATO DE RESPUESTA (JSON):
{
  "overallFeedback": "Feedback general motivador y constructivo...",
  "specificStrengths": ["Fortaleza 1", "Fortaleza 2"],
  "actionableImprovements": ["Mejora 1 con sugerencia práctica", "Mejora 2 con ejemplo"],
  "practiceRecommendations": ["Practica detectar falacias de tipo X", "Revisa el catálogo de sesgos cognitivos"],
  "encouragement": "Mensaje motivador final"
}

GENERA EL FEEDBACK AHORA:
`;
```

### Algoritmo de Scoring Detallado

```typescript
interface ScoringConfig {
  baseScore: number; // 100 ML
  correctDetectionBonus: number; // 25 ML por detección correcta
  highQualityExplanationBonus: number; // 10 ML por explicación >85 calidad
  perfectRecallBonus: number; // 50 ML si detectó todas las falacias
  highPrecisionBonus: number; // 30 ML si precisión >85%
  falsePositivePenalty: number; // -5 ML por falso positivo
  minimumScore: number; // 30 ML garantizado
  maximumScore: number; // 250 ML máximo
}

const DEFAULT_SCORING_CONFIG: ScoringConfig = {
  baseScore: 100,
  correctDetectionBonus: 25,
  highQualityExplanationBonus: 10,
  perfectRecallBonus: 50,
  highPrecisionBonus: 30,
  falsePositivePenalty: 5,
  minimumScore: 30,
  maximumScore: 250
};

function calculateScore(
  attempt: FallacyDetectionAttempt,
  config: ScoringConfig = DEFAULT_SCORING_CONFIG
): { score: number; breakdown: any } {

  let score = config.baseScore;
  const breakdown: any = {
    baseScore: config.baseScore,
    bonuses: [],
    penalties: [],
    totalBeforeCap: 0,
    finalScore: 0
  };

  // Bonus por detecciones correctas
  const correctDetections = attempt.aiValidation.filter(
    v => v.overallAssessment === 'correct'
  ).length;

  const detectionBonus = correctDetections * config.correctDetectionBonus;
  score += detectionBonus;
  breakdown.bonuses.push({
    type: 'correct_detections',
    amount: detectionBonus,
    description: `${correctDetections} detecciones correctas × ${config.correctDetectionBonus} ML`
  });

  // Bonus por explicaciones de alta calidad
  const highQualityExplanations = attempt.aiValidation.filter(
    v => v.explanationValidation.qualityScore >= 85
  ).length;

  if (highQualityExplanations > 0) {
    const explanationBonus = highQualityExplanations * config.highQualityExplanationBonus;
    score += explanationBonus;
    breakdown.bonuses.push({
      type: 'high_quality_explanations',
      amount: explanationBonus,
      description: `${highQualityExplanations} explicaciones de alta calidad × ${config.highQualityExplanationBonus} ML`
    });
  }

  // Bonus por recall perfecto (detectó todas las falacias)
  if (attempt.metrics.detectionRate === 100) {
    score += config.perfectRecallBonus;
    breakdown.bonuses.push({
      type: 'perfect_recall',
      amount: config.perfectRecallBonus,
      description: `Detectaste todas las falacias: +${config.perfectRecallBonus} ML`
    });
  }

  // Bonus por alta precisión (pocas falsos positivos)
  if (attempt.metrics.precisionRate >= 85) {
    score += config.highPrecisionBonus;
    breakdown.bonuses.push({
      type: 'high_precision',
      amount: config.highPrecisionBonus,
      description: `Precisión ≥85% (pocos falsos positivos): +${config.highPrecisionBonus} ML`
    });
  }

  // Penalización por falsos positivos
  if (attempt.metrics.falsePositivesCount > 0) {
    const penalty = attempt.metrics.falsePositivesCount * config.falsePositivePenalty;
    score -= penalty;
    breakdown.penalties.push({
      type: 'false_positives',
      amount: penalty,
      description: `${attempt.metrics.falsePositivesCount} falsos positivos × ${config.falsePositivePenalty} ML`
    });
  }

  breakdown.totalBeforeCap = score;

  // Aplicar límites máximo y mínimo
  score = Math.max(config.minimumScore, Math.min(config.maximumScore, score));
  breakdown.finalScore = score;

  return { score, breakdown };
}
```

### Sistema de Logros

```typescript
interface Achievement {
  id: string;
  name: string;
  description: string;
  icon: string;
  category: 'detection' | 'precision' | 'explanation' | 'mastery' | 'specialized';
  requirements: {
    metric: string; // ej: 'total_attempts', 'detection_rate', 'specific_fallacy_count'
    operator: '>=' | '>' | '==' | '<' | '<=';
    value: number;
    additionalConditions?: any; // Condiciones extra
  }[];
  rewards: {
    mlCoins: number;
    badge: string; // Tipo de badge (bronze, silver, gold, diamond, rainbow)
  };
  isSecret: boolean; // Si es logro oculto hasta desbloquearlo
  unlockedBy?: string[]; // IDs de estudiantes que lo han desbloqueado (para rareza)
}

const ACHIEVEMENTS: Achievement[] = [
  {
    id: 'detector_novato',
    name: 'Detector Novato',
    description: 'Completa 5 ejercicios con al menos 60% de precisión',
    icon: 'badge-bronze',
    category: 'detection',
    requirements: [
      { metric: 'total_attempts', operator: '>=', value: 5 },
      { metric: 'min_precision_rate', operator: '>=', value: 60 }
    ],
    rewards: { mlCoins: 50, badge: 'bronze' },
    isSecret: false
  },
  {
    id: 'cazador_falacias',
    name: 'Cazador de Falacias',
    description: 'Completa 15 ejercicios con al menos 70% de precisión',
    icon: 'badge-silver',
    category: 'detection',
    requirements: [
      { metric: 'total_attempts', operator: '>=', value: 15 },
      { metric: 'min_precision_rate', operator: '>=', value: 70 }
    ],
    rewards: { mlCoins: 100, badge: 'silver' },
    isSecret: false
  },
  {
    id: 'logico_curie',
    name: 'Lógico Curie',
    description: 'Detecta correctamente 50 falacias en total',
    icon: 'badge-gold',
    category: 'detection',
    requirements: [
      { metric: 'total_fallacies_detected', operator: '>=', value: 50 }
    ],
    rewards: { mlCoins: 150, badge: 'gold' },
    isSecret: false
  },
  {
    id: 'master_sesgos',
    name: 'Master de Sesgos',
    description: 'Detecta correctamente 30 sesgos cognitivos',
    icon: 'badge-special',
    category: 'mastery',
    requirements: [
      {
        metric: 'specific_type_detections',
        operator: '>=',
        value: 30,
        additionalConditions: { typeCategory: 'bias' }
      }
    ],
    rewards: { mlCoins: 150, badge: 'special' },
    isSecret: false
  },
  {
    id: 'perfeccionista_critico',
    name: 'Perfeccionista Crítico',
    description: 'Completa 10 ejercicios con 100% de detección',
    icon: 'badge-diamond',
    category: 'mastery',
    requirements: [
      {
        metric: 'perfect_detection_count',
        operator: '>=',
        value: 10
      }
    ],
    rewards: { mlCoins: 250, badge: 'diamond' },
    isSecret: false
  },
  {
    id: 'explicador_experto',
    name: 'Explicador Experto',
    description: 'Obtén 20 explicaciones con calidad superior a 90%',
    icon: 'badge-rainbow',
    category: 'explanation',
    requirements: [
      {
        metric: 'high_quality_explanations_count',
        operator: '>=',
        value: 20,
        additionalConditions: { minQuality: 90 }
      }
    ],
    rewards: { mlCoins: 200, badge: 'rainbow' },
    isSecret: false
  },
  {
    id: 'ad_hominem_hunter',
    name: 'Ad Hominem Hunter',
    description: 'Detecta correctamente 15 falacias ad hominem',
    icon: 'fallacy-ad-hominem',
    category: 'specialized',
    requirements: [
      {
        metric: 'specific_fallacy_detections',
        operator: '>=',
        value: 15,
        additionalConditions: { fallacyType: 'ad_hominem' }
      }
    ],
    rewards: { mlCoins: 75, badge: 'specialized' },
    isSecret: false
  },
  {
    id: 'sesgo_genero_vigilante',
    name: 'Sesgo de Género Vigilante',
    description: 'Detecta correctamente 10 sesgos de género',
    icon: 'bias-gender',
    category: 'specialized',
    requirements: [
      {
        metric: 'specific_bias_detections',
        operator: '>=',
        value: 10,
        additionalConditions: { biasType: 'gender_bias' }
      }
    ],
    rewards: { mlCoins: 75, badge: 'specialized' },
    isSecret: false
  },
  {
    id: 'racha_critica',
    name: 'Racha Crítica',
    description: 'Consigue una racha de 7 ejercicios consecutivos con ≥75% precisión',
    icon: 'badge-fire',
    category: 'mastery',
    requirements: [
      { metric: 'current_streak', operator: '>=', value: 7 }
    ],
    rewards: { mlCoins: 120, badge: 'special' },
    isSecret: true // Logro secreto
  }
];

// Función para verificar logros
async function checkAndUnlockAchievements(
  studentId: string,
  statistics: StudentFallacyStatistics
): Promise<Achievement[]> {

  const unlockedAchievements: Achievement[] = [];

  for (const achievement of ACHIEVEMENTS) {
    // Verificar si ya fue desbloqueado
    const alreadyUnlocked = statistics.achievementsUnlocked.some(
      a => a.achievementId === achievement.id
    );

    if (alreadyUnlocked) continue;

    // Verificar todos los requisitos
    const meetsRequirements = achievement.requirements.every(req => {
      const metricValue = getMetricValue(statistics, req.metric, req.additionalConditions);
      return evaluateCondition(metricValue, req.operator, req.value);
    });

    if (meetsRequirements) {
      // Desbloquear logro
      await unlockAchievement(studentId, achievement);
      unlockedAchievements.push(achievement);
    }
  }

  return unlockedAchievements;
}

function getMetricValue(
  statistics: StudentFallacyStatistics,
  metric: string,
  conditions?: any
): number {
  switch (metric) {
    case 'total_attempts':
      return statistics.totalAttempts;
    case 'min_precision_rate':
      return statistics.avgPrecisionRate;
    case 'total_fallacies_detected':
      return statistics.totalFallaciesDetected;
    case 'specific_type_detections':
      if (conditions?.typeCategory === 'bias') {
        return Object.values(statistics.biasTypeBreakdown)
          .reduce((sum, b) => sum + b.timesDetected, 0);
      }
      return 0;
    case 'perfect_detection_count':
      // Esto requeriría contar attempts con detectionRate === 100
      // Se implementaría con una query adicional
      return 0; // Placeholder
    case 'high_quality_explanations_count':
      // Similar, requiere contar explicaciones con alta calidad
      return 0; // Placeholder
    case 'specific_fallacy_detections':
      const fallacyType = conditions?.fallacyType;
      return statistics.fallacyTypeBreakdown[fallacyType]?.timesDetected || 0;
    case 'specific_bias_detections':
      const biasType = conditions?.biasType;
      return statistics.biasTypeBreakdown[biasType]?.timesDetected || 0;
    case 'current_streak':
      return statistics.currentStreak;
    default:
      return 0;
  }
}

function evaluateCondition(value: number, operator: string, target: number): boolean {
  switch (operator) {
    case '>=': return value >= target;
    case '>': return value > target;
    case '==': return value === target;
    case '<': return value < target;
    case '<=': return value <= target;
    default: return false;
  }
}
```

### Manejo de Errores y Edge Cases

```typescript
// Manejo robusto de errores de OpenAI
class OpenAIFallacyService {
  private maxRetries = 3;
  private retryDelayMs = 1000;

  async generateExercise(fallacyTypes: string[], count: number): Promise<FallacyExercise> {
    let lastError: Error | null = null;

    for (let attempt = 0; attempt < this.maxRetries; attempt++) {
      try {
        const response = await this.callOpenAIWithTimeout(
          this.buildGenerationPrompt(fallacyTypes, count),
          10000 // 10 segundo timeout
        );

        const parsed = this.parseAndValidateExercise(response);

        // Verificar calidad de las falacias generadas
        if (!this.validateFallacyQuality(parsed)) {
          throw new Error('Generated fallacies are too obvious or poorly constructed');
        }

        return parsed;

      } catch (error) {
        lastError = error as Error;
        logger.warn(`OpenAI generation attempt ${attempt + 1} failed:`, error);

        // Exponential backoff
        if (attempt < this.maxRetries - 1) {
          await this.sleep(this.retryDelayMs * Math.pow(2, attempt));
        }
      }
    }

    // Si todos los reintentos fallan, usar ejercicio pre-generado de fallback
    logger.error('All OpenAI generation attempts failed, using fallback exercise', lastError);
    return this.getFallbackExercise(fallacyTypes, count);
  }

  async validateDetection(
    exerciseText: string,
    actualFallacies: any[],
    studentMarker: StudentMarker
  ): Promise<AIValidationResult> {
    try {
      const response = await this.callOpenAIWithTimeout(
        this.buildValidationPrompt(exerciseText, actualFallacies, studentMarker),
        8000 // 8 segundos timeout
      );

      return this.parseAndValidateValidationResult(response);

    } catch (error) {
      logger.error('OpenAI validation failed, using rule-based fallback', error);

      // Fallback a validación basada en reglas
      return this.ruleBasedValidation(actualFallacies, studentMarker);
    }
  }

  private validateFallacyQuality(exercise: FallacyExercise): boolean {
    // Verificar que las falacias no sean demasiado evidentes
    const obviousPhrases = [
      'todos saben que',
      'siempre ha sido así',
      'nunca funciona',
      'es obvio que',
      'claramente'
    ];

    for (const fallacy of exercise.fallaciesMetadata) {
      const fragment = fallacy.fragmentText.toLowerCase();

      if (obviousPhrases.some(phrase => fragment.includes(phrase))) {
        logger.warn('Generated fallacy contains obvious phrase:', fragment);
        return false;
      }

      // Verificar longitud razonable
      if (fragment.length < 20 || fragment.length > 200) {
        logger.warn('Generated fallacy has unreasonable length:', fragment.length);
        return false;
      }
    }

    return true;
  }

  private ruleBasedValidation(
    actualFallacies: any[],
    studentMarker: StudentMarker
  ): AIValidationResult {
    // Validación simple basada en superposición de posiciones
    const overlaps = actualFallacies.filter(af =>
      this.checkOverlap(
        af.startPosition, af.endPosition,
        studentMarker.startPosition, studentMarker.endPosition
      )
    );

    if (overlaps.length === 0) {
      // Falso positivo
      return {
        marker_id: studentMarker.id,
        fragmentValidation: {
          isCorrectFragment: false,
          fragmentAccuracy: 0,
          feedback: 'El fragmento marcado no contiene ninguna falacia identificada en el ejercicio.'
        },
        classificationValidation: {
          isCorrectType: false,
          suggestedTypes: [],
          feedback: 'No hay falacia en este fragmento para clasificar.'
        },
        explanationValidation: {
          qualityScore: 0,
          depth: 'superficial',
          mentionsKeyElements: false,
          feedback: 'La explicación no aplica porque el fragmento no contiene una falacia.',
          strengths: [],
          improvements: ['Revisa el catálogo de falacias y busca fragmentos que cumplan con las definiciones']
        },
        overallAssessment: 'incorrect',
        overallScore: 0,
        educationalFeedback: 'Este fragmento no contiene una falacia. Intenta buscar argumentos que usen técnicas de razonamiento inválido según el catálogo.'
      };
    }

    // Encontrar la falacia con mayor superposición
    const bestMatch = overlaps.reduce((best, current) => {
      const currentOverlap = this.calculateOverlap(
        current.startPosition, current.endPosition,
        studentMarker.startPosition, studentMarker.endPosition
      );
      const bestOverlap = this.calculateOverlap(
        best.startPosition, best.endPosition,
        studentMarker.startPosition, studentMarker.endPosition
      );
      return currentOverlap > bestOverlap ? current : best;
    });

    const overlapPercentage = this.calculateOverlapPercentage(
      bestMatch.startPosition, bestMatch.endPosition,
      studentMarker.startPosition, studentMarker.endPosition
    );

    const typeMatches = studentMarker.classifications.some(
      c => c.type === bestMatch.type
    );

    // Generar validación básica
    return {
      marker_id: studentMarker.id,
      fragmentValidation: {
        isCorrectFragment: overlapPercentage >= 0.7,
        fragmentAccuracy: overlapPercentage * 100,
        feedback: `El fragmento tiene un ${(overlapPercentage * 100).toFixed(0)}% de superposición con una falacia identificada.`
      },
      classificationValidation: {
        isCorrectType: typeMatches,
        suggestedTypes: [bestMatch.type],
        feedback: typeMatches
          ? 'La clasificación del tipo de falacia es correcta.'
          : `La clasificación debería ser: ${bestMatch.type}`
      },
      explanationValidation: {
        qualityScore: studentMarker.explanation.length >= 50 ? 60 : 30,
        depth: 'adequate',
        mentionsKeyElements: studentMarker.explanation.toLowerCase().includes(bestMatch.type.replace('_', ' ')),
        feedback: 'Explicación evaluada mediante reglas básicas debido a fallo del sistema de IA.',
        strengths: ['Proporcionaste una explicación'],
        improvements: ['Intenta profundizar en por qué el razonamiento es inválido']
      },
      overallAssessment: (overlapPercentage >= 0.7 && typeMatches) ? 'correct' : 'partial',
      overallScore: (overlapPercentage * 50) + (typeMatches ? 30 : 0) + 20,
      educationalFeedback: 'Evaluación realizada mediante sistema de respaldo. Por favor, consulta con tu profesor para feedback más detallado.'
    };
  }

  private checkOverlap(start1: number, end1: number, start2: number, end2: number): boolean {
    return start1 <= end2 && start2 <= end1;
  }

  private calculateOverlap(start1: number, end1: number, start2: number, end2: number): number {
    if (!this.checkOverlap(start1, end1, start2, end2)) return 0;
    const overlapStart = Math.max(start1, start2);
    const overlapEnd = Math.min(end1, end2);
    return overlapEnd - overlapStart;
  }

  private calculateOverlapPercentage(start1: number, end1: number, start2: number, end2: number): number {
    const overlap = this.calculateOverlap(start1, end1, start2, end2);
    const length1 = end1 - start1;
    const length2 = end2 - start2;
    const minLength = Math.min(length1, length2);
    return overlap / minLength;
  }

  private async getFallbackExercise(fallacyTypes: string[], count: number): Promise<FallacyExercise> {
    // Obtener ejercicio pre-generado de la base de datos
    const fallbackExercise = await this.database.query(
      `SELECT * FROM fallacy_detection_exercises
       WHERE source = 'curated'
       AND difficulty = 'medium'
       ORDER BY RANDOM()
       LIMIT 1`
    );

    if (fallbackExercise.length > 0) {
      return fallbackExercise[0];
    }

    // Si no hay ejercicios de fallback, lanzar error
    throw new Error('No fallback exercises available and OpenAI generation failed');
  }
}
```

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| **Costos elevados de OpenAI** | Media | Alto | - Cachear ejercicios generados (Redis)<br>- Limitar a 30 requests/min por usuario<br>- Usar ejercicios pre-generados cuando sea posible<br>- Monitoreo de costos con alertas a $500/mes |
| **Calidad inconsistente de falacias generadas** | Media | Medio | - Validación automática de calidad de falacias<br>- Regeneración si son demasiado evidentes<br>- Revisión manual periódica de ejercicios generados<br>- Feedback loop para mejorar prompts |
| **Fallos de validación por IA** | Media | Medio | - Sistema de respaldo con validación basada en reglas<br>- Retry con exponential backoff<br>- Ejercicios pre-validados como fallback<br>- Logging detallado para análisis post-mortem |
| **Complejidad excesiva para estudiantes** | Baja | Medio | - Modo práctica por tipo de falacia<br>- Tutoriales interactivos antes del primer ejercicio<br>- Catálogos con definiciones y ejemplos siempre visibles<br>- Dificultad adaptativa basada en desempeño |
| **Tiempo de respuesta de IA lento** | Media | Medio | - Timeout de 10 segundos con fallback<br>- Indicadores de carga claros<br>- Procesamiento asíncrono con notificación<br>- Cache de validaciones similares |
| **Sesgos en validación de IA** | Baja | Alto | - Revisión manual periódica de validaciones<br>- Métricas de consistencia de evaluación<br>- Prompts cuidadosamente diseñados para objetividad<br>- Opción de apelación a docente |
| **Desmotivación por ejercicios difíciles** | Media | Medio | - Puntuación mínima garantizada (30 ML)<br>- Feedback constructivo y motivador<br>- Logros incrementales para mantener engagement<br>- Modo práctica para mejorar gradualmente |

---

## Métricas de Éxito

### Métricas Técnicas
- **Disponibilidad del servicio**: >99.5% uptime
- **Tiempo de carga de ejercicio**: <1 segundo (p95)
- **Tiempo de validación con IA**: <5 segundos (p95)
- **Tasa de error de API**: <1%
- **Cobertura de tests**: ≥85%
- **Performance Lighthouse**: >90 en mobile
- **Costos OpenAI**: <$800/mes con 1000 usuarios activos

### Métricas Pedagógicas
- **Tasa de completación**: ≥70% de ejercicios iniciados son completados
- **Mejora en detección**: +25% en tasa de detección tras 10 ejercicios
- **Engagement**: Promedio de 3+ ejercicios por semana por estudiante activo
- **Satisfacción**: ≥4.2/5 en encuesta de utilidad percibida
- **Transferencia de habilidades**: ≥60% de estudiantes aplican detección en otros contextos (medido por encuesta)

### Métricas de Gamificación
- **Tasa de desbloqueo de logros**: ≥40% de estudiantes desbloquean al menos 3 logros
- **Retención**: ≥60% de estudiantes regresan en semana siguiente
- **Racha promedio**: ≥3 ejercicios consecutivos con buena puntuación
- **Uso de modo práctica**: ≥30% de estudiantes usan modo práctica al menos 1 vez

---

## Dependencias

### Dependencias Técnicas
- **US-001-01**: Sistema de autenticación (JWT, roles)
- **US-001-02**: Perfil de usuario (visualización de logros, estadísticas)
- **US-001-03**: Dashboard principal (integración de módulo 3)
- **US-002-01**: Sistema de gamificación (ML Coins, rangos Maya)
- **US-002-03**: Sistema de logros (badges, notificaciones)
- **US-003-28**: Motor de validación de respuestas (infraestructura compartida)

### Dependencias Externas
- **OpenAI GPT-4 API**: Generación y validación
- **PostgreSQL 16+**: Base de datos
- **Redis**: Cache de ejercicios y validaciones
- **React 19.2.0**: Frontend framework
- **Node.js 20+**: Backend runtime

### Dependencias de Contenido
- **Biografía de Marie Curie**: Información histórica precisa para contexto
- **Catálogo de falacias**: Definiciones académicas validadas
- **Catálogo de sesgos**: Definiciones psicológicas validadas
- **Ejemplos contextualizados**: Mínimo 20 ejercicios pre-generados de fallback

---

## Plan de Implementación

### Sprint 7 - Semana 1 (Días 1-5)
- [ ] **Día 1-2**: Setup de infraestructura
  - Crear tablas de base de datos
  - Configurar integración OpenAI
  - Implementar sistema de cache con Redis
- [ ] **Día 3-4**: Backend core
  - Implementar service de generación de ejercicios
  - Implementar service de validación con IA
  - Crear API endpoints
- [ ] **Día 5**: Testing backend
  - Tests unitarios de servicios
  - Tests de integración con mocks de OpenAI

### Sprint 7 - Semana 2 (Días 6-10)
- [ ] **Día 6-7**: Frontend core
  - Componente principal de detector
  - Sistema de text highlighting
  - Menú contextual de clasificación
- [ ] **Día 8-9**: Frontend features
  - Paneles de catálogos
  - Editor de explicaciones
  - Interfaz de feedback
- [ ] **Día 10**: Testing frontend
  - Tests unitarios de componentes
  - Tests E2E básicos

### Sprint 7 - Semana 3 (Días 11-14)
- [ ] **Día 11**: Gamificación
  - Sistema de scoring
  - Sistema de logros
  - Integración con ML Coins
- [ ] **Día 12**: Estadísticas y analytics
  - Panel de estadísticas del estudiante
  - Agregación de métricas
  - Recomendaciones adaptativas
- [ ] **Día 13**: Modo práctica y polish
  - Implementar modo práctica por tipo
  - Optimización de performance
  - Responsive design
- [ ] **Día 14**: QA y deployment
  - Testing exhaustivo
  - Corrección de bugs
  - Deploy a staging
  - Documentación final

---

## Apéndices

### Apéndice A: Catálogo Completo de Falacias

#### 1. Ad Hominem
**Definición**: Atacar a la persona que presenta el argumento en lugar de refutar el argumento mismo.

**Ejemplo con Marie Curie**: "No deberíamos creer en los descubrimientos de Marie Curie porque era una mujer inmigrante sin conexiones académicas establecidas en Francia."

**Por qué es falaz**: La validez de un argumento o descubrimiento científico no depende de las características personales de quien lo presenta, sino de la evidencia y el razonamiento que lo respaldan.

#### 2. Hombre de Paja
**Definición**: Distorsionar o simplificar excesivamente el argumento del oponente para refutarlo más fácilmente.

**Ejemplo con Marie Curie**: "Los defensores de Marie Curie dicen que debemos ignorar todos los logros de los hombres científicos. Claramente, eso es absurdo."

**Por qué es falaz**: Nadie argumenta que se deban ignorar los logros de otros científicos; se distorsiona la posición para crear un argumento débil que es fácil de refutar.

#### 3. Falsa Dicotomía
**Definición**: Presentar solo dos opciones como las únicas posibles cuando existen otras alternativas.

**Ejemplo con Marie Curie**: "O crees que Marie Curie fue la mejor científica de la historia, o piensas que no hizo ninguna contribución importante."

**Por qué es falaz**: Existen múltiples posiciones intermedias: se puede reconocer sus contribuciones significativas sin necesariamente considerarla "la mejor de la historia".

#### 4. Apelación a la Autoridad
**Definición**: Argumentar que algo es verdadero simplemente porque una figura de autoridad lo dice, sin evidencia adicional.

**Ejemplo con Marie Curie**: "El profesor renombrado X dijo que el trabajo de Marie Curie no fue tan importante, por lo tanto debe ser cierto."

**Por qué es falaz**: Incluso las autoridades pueden equivocarse; un argumento debe evaluarse por su evidencia, no solo por quién lo dice.

#### 5. Causa Falsa (Post Hoc)
**Definición**: Asumir que porque un evento ocurrió después de otro, el primero causó el segundo (correlación no implica causalidad).

**Ejemplo con Marie Curie**: "Marie Curie ganó el Nobel en 1903, y poco después hubo grandes avances en física nuclear, claramente su trabajo causó todos esos avances."

**Por qué es falaz**: La secuencia temporal no prueba causalidad; múltiples factores contribuyeron a los avances en física nuclear.

#### 6. Pendiente Resbaladiza
**Definición**: Argumentar que una acción llevará inevitablemente a una cadena de consecuencias negativas extremas sin evidencia de esa progresión.

**Ejemplo con Marie Curie**: "Si celebramos tanto a Marie Curie, pronto empezaremos a ignorar los riesgos de la radiación completamente y la gente morirá por exposición."

**Por qué es falaz**: No hay evidencia de que reconocer los logros de Curie lleve inevitablemente a ignorar riesgos de seguridad.

#### 7. Composición
**Definición**: Asumir que lo que es verdad para las partes es verdad para el todo.

**Ejemplo con Marie Curie**: "Los átomos individuales de radio no son peligrosos en cantidades minúsculas, por lo tanto trabajar con grandes cantidades de radio tampoco es peligroso."

**Por qué es falaz**: Las propiedades de elementos individuales no necesariamente se mantienen cuando se agregan en grandes cantidades.

#### 8. División
**Definición**: Asumir que lo que es verdad para el todo es verdad para cada parte.

**Ejemplo con Marie Curie**: "El laboratorio de Curie produjo descubrimientos revolucionarios, por lo tanto cada experimento que realizó fue revolucionario."

**Por qué es falaz**: Un conjunto exitoso no garantiza que cada elemento individual sea igualmente exitoso.

#### 9. Equivocación
**Definición**: Usar la misma palabra con diferentes significados en un argumento para crear confusión.

**Ejemplo con Marie Curie**: "Marie Curie trabajó con elementos radiactivos, y los elementos son componentes básicos. Por lo tanto, trabajó con componentes básicos de todo."

**Por qué es falaz**: "Elementos" tiene significados diferentes (elementos químicos vs. componentes básicos) y se usa ambiguamente.

#### 10. Ambigüedad
**Definición**: Usar lenguaje deliberadamente vago o confuso para ocultar la debilidad de un argumento.

**Ejemplo con Marie Curie**: "Algunos dicen que Marie Curie hizo cosas importantes, pero otros no están tan seguros, así que realmente no sabemos si fue significativa."

**Por qué es falaz**: "Algunos" y "otros" son términos vagos; no especifica quiénes ni proporciona evidencia real.

#### 11. Apelación a la Emoción
**Definición**: Manipular emociones en lugar de usar lógica y evidencia para respaldar un argumento.

**Ejemplo con Marie Curie**: "Marie Curie murió trágicamente debido a su dedicación a la ciencia, con su cuerpo devastado por la radiación. ¡Cómo puedes cuestionar sus logros después de semejante sacrificio!"

**Por qué es falaz**: La tragedia personal no valida o invalida la calidad de su trabajo científico; se manipula la emoción en lugar de presentar evidencia.

#### 12. Apelación a la Ignorancia
**Definición**: Argumentar que algo es verdadero porque no se ha probado falso, o viceversa.

**Ejemplo con Marie Curie**: "Nadie ha demostrado que Marie Curie no hubiera podido hacer descubrimientos aún más grandes si hubiera vivido más tiempo, por lo tanto definitivamente lo habría hecho."

**Por qué es falaz**: La falta de evidencia en contra no prueba una afirmación; se requiere evidencia positiva.

### Apéndice B: Catálogo Completo de Sesgos Cognitivos

#### 1. Sesgo de Confirmación
**Definición**: Tendencia a buscar, interpretar y recordar información que confirma creencias previas, ignorando evidencia contraria.

**Ejemplo con Marie Curie**: "Siempre supe que las mujeres son tan capaces como los hombres en ciencia. Marie Curie ganó dos Nobeles, lo cual confirma mi creencia. No necesito considerar los desafíos sistémicos que enfrentó."

**Por qué es problemático**: Ignora información contextual importante y solo selecciona evidencia que confirma la creencia preexistente.

#### 2. Sesgo de Disponibilidad
**Definición**: Sobrevalorar información que es fácilmente recordable o reciente, en lugar de considerar toda la evidencia.

**Ejemplo con Marie Curie**: "Vi una película sobre Marie Curie la semana pasada, así que claramente es la científica más importante de la historia."

**Por qué es problemático**: La información reciente o memorable no es necesariamente la más representativa o precisa.

#### 3. Sesgo de Anclaje
**Definición**: Basar juicios excesivamente en la primera información recibida (el "ancla").

**Ejemplo con Marie Curie**: "Leí primero que Marie Curie descubrió el radio, y ahora cuando pienso en su carrera, solo recuerdo ese logro e ignoro sus contribuciones a la teoría atómica."

**Por qué es problemático**: La primera información recibida influye desproporcionadamente en la percepción, ignorando información posterior igualmente importante.

#### 4. Sesgo de Autoridad
**Definición**: Sobrevalorar opiniones de figuras autoritarias sin evaluar críticamente la evidencia.

**Ejemplo con Marie Curie**: "Mi profesor de física dijo que Marie Curie no enfrentó mucha discriminación de género porque ganó premios Nobel, así que debe ser cierto."

**Por qué es problemático**: Incluso expertos pueden tener sesgos o información incompleta; sus afirmaciones deben evaluarse con evidencia.

#### 5. Aversión a la Pérdida
**Definición**: Temer más las pérdidas que valorar ganancias equivalentes.

**Ejemplo con Marie Curie**: "Si reconocemos plenamente los logros de Marie Curie, perderemos el reconocimiento tradicional de científicos masculinos, por lo tanto deberíamos minimizar su importancia."

**Por qué es problemático**: Reconocer logros de unos no implica pérdida de reconocimiento de otros; es pensamiento de suma cero irracional.

#### 6. Sesgo de Status Quo
**Definición**: Preferir que las cosas permanezcan como están, resistiendo cambios.

**Ejemplo con Marie Curie**: "La historia siempre ha enfatizado científicos masculinos en los libros de texto, no tiene sentido cambiar eso ahora agregando más sobre Marie Curie."

**Por qué es problemático**: Mantener el status quo no es inherentemente correcto; los cambios pueden ser mejoras necesarias.

#### 7. Efecto Halo
**Definición**: Juzgar todo sobre algo o alguien basándose en una característica positiva o negativa.

**Ejemplo con Marie Curie**: "Marie Curie ganó dos premios Nobel, por lo tanto todo lo que hizo en su vida fue perfecto y no cometió errores científicos."

**Por qué es problemático**: Una característica positiva no garantiza excelencia en todos los aspectos; las personas son multidimensionales.

#### 8. Sesgo de Género
**Definición**: Estereotipos y suposiciones que distorsionan la evaluación basándose en el género.

**Ejemplo con Marie Curie**: "Marie Curie fue exitosa porque probablemente tenía ayuda significativa de su esposo Pierre; las mujeres no suelen tener la mente analítica para física avanzada."

**Por qué es problemático**: Los estereotipos de género no reflejan capacidades reales individuales y distorsionan la evaluación objetiva de logros.

---

**Fin del Documento**
**Versión**: 1.0
**Fecha**: 2025-10-28
**Autor**: Equipo de Desarrollo GAMILIT
**Revisores**: Product Owner, Tech Lead, Pedagogo Especialista
