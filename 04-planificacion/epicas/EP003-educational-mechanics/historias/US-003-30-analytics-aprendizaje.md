# US-003-30: Analytics de Aprendizaje y Tracking de Progreso

**ID**: US-003-30
**Título**: Analytics de Aprendizaje - Sistema de Métricas y Dashboards
**Épica**: EP003 - Mecánicas Educativas
**Categoría**: Servicios Base - Infraestructura Común
**Sprint**: Sprint 12-13
**Story Points**: 12
**Prioridad**: Alta
**Estado**: ⏸️ PENDIENTE

---

## Historia de Usuario

**Como** sistema educativo que genera grandes volúmenes de datos de interacción y aprendizaje
**Quiero** un sistema robusto de analytics que capture, procese y visualice métricas de progreso estudiantil
**Para** proporcionar insights accionables a estudiantes, profesores y administradores que mejoren resultados de aprendizaje

---

## Valor de Negocio

El Sistema de Analytics es el **cerebro de inteligencia** de GAMILIT:

- **Visibilidad Total**: Transparencia completa del progreso estudiantil en las 27 mecánicas educativas
- **Intervención Temprana**: Identificación proactiva de estudiantes en riesgo antes de que fallen
- **Personalización Basada en Datos**: Recomendaciones adaptativas basadas en patrones de aprendizaje reales
- **Accountability**: Métricas objetivas para estudiantes, padres, profesores y administradores
- **ROI Demostrable**: Evidencia cuantificable del impacto educativo de la plataforma
- **Producto Premium**: Dashboards avanzados como feature diferenciador para tier premium
- **Research Insights**: Datos anonimizados valiosos para investigación educativa y mejora continua

**ROI Estimado**:
- Incremento de 32% en retención estudiantil mediante intervención temprana
- Mejora de 25% en completion rates al identificar y resolver blockers
- Reducción de 40% en tiempo de profesores para tracking manual de progreso
- Potencial de $50k/año en revenue adicional de analytics premium tier

**Dependencias Críticas**:
- **Requiere**: US-003-28 (Motor de Validación) - datos de validaciones
- **Requiere**: US-003-29 (Sistema de Hints) - datos de uso de hints
- **Consume**: Todas las 27 mecánicas - eventos de progreso
- **Integra con**: Sistema de ML Coins, Achievements, Ranking

---

## Criterios de Aceptación

### CA-01: Captura de Eventos de Aprendizaje
```gherkin
Given que un estudiante interactúa con cualquier mecánica educativa
When ocurre un evento significativo de aprendizaje
Then el sistema debe capturar automáticamente:
  - **Eventos de inicio**:
    * mechanic_started: inicio de mecánica
    * attempt_started: inicio de intento específico
  - **Eventos de interacción**:
    * answer_submitted: respuesta enviada
    * answer_validated: respuesta validada
    * hint_requested: hint solicitado
    * hint_used: hint visualizado
  - **Eventos de finalización**:
    * attempt_completed: intento completado
    * mechanic_completed: mecánica completada
    * module_completed: módulo completo finalizado
  - **Eventos de abandono**:
    * attempt_abandoned: inactividad > 5 min
    * mechanic_skipped: mecánica omitida
And cada evento debe incluir:
  - Timestamp preciso (microsegundos)
  - user_id, mechanic_id, attempt_id
  - Contexto relevante (score, time_spent, etc)
  - Metadata adicional (device, browser, location)
And debe usar batching para eficiencia:
  - Buffer de 100 eventos o 5 segundos (lo que ocurra primero)
  - Escritura asíncrona a PostgreSQL
  - Fallback a queue si DB no disponible
```

### CA-02: Cálculo de Métricas de Progreso Individual
```gherkin
Given que un estudiante completa attempts en mecánicas
When el AnalyticsEngine calcula métricas de progreso
Then debe generar para cada estudiante:
  - **Métricas de Completion**:
    * mechanics_completed: número total (0-27)
    * modules_completed: número de módulos (0-5)
    * completion_rate: % de mecánicas asignadas completadas
    * avg_completion_time: tiempo promedio por mecánica (minutos)
  - **Métricas de Performance**:
    * overall_score: promedio ponderado de scores (0-100)
    * score_by_module: {module1: 85, module2: 78, ...}
    * score_by_mechanic_type: {text-analysis: 82, writing: 75, ...}
    * accuracy_rate: % de respuestas correctas primer intento
  - **Métricas de Comportamiento**:
    * total_time_spent: minutos acumulados en plataforma
    * avg_session_duration: duración promedio de sesión
    * hints_used_total: hints solicitados acumulados
    * hints_per_mechanic: promedio de hints por mecánica
    * retry_rate: % de mecánicas que requirieron múltiples intentos
  - **Métricas de Engagement**:
    * login_streak: días consecutivos de login
    * last_activity: timestamp de última actividad
    * activities_per_week: promedio semanal de actividades
    * ml_coins_earned: total de monedas ganadas
    * achievements_unlocked: número de logros desbloqueados
  - **Métricas de Tendencia**:
    * score_trend: mejora/declive en últimas 10 mecánicas
    * velocity: mecánicas por semana
    * difficulty_comfort_zone: nivel de dificultad preferido
And debe actualizarse en tiempo real (< 5 seg latency)
And debe tener cache de 60 segundos para dashboards
```

### CA-03: Dashboard de Estudiante
```gherkin
Given que un estudiante accede a su dashboard personal
When visualiza su progreso
Then debe ver un dashboard interactivo con:

  **Sección de Resumen (Hero)**:
  - Avatar y nombre personalizado
  - Nivel actual y experiencia (ej: "Nivel 8 - Explorador Científico")
  - Progress bar visual de completion general (0-100%)
  - ML Coins balance con animación
  - Streak counter con fuego visual si activo

  **Sección de Progreso por Módulo**:
  - 5 cards (uno por módulo) con:
    * Nombre del módulo e ícono temático
    * Progress ring: mecánicas completadas / total
    * Score promedio del módulo (0-100)
    * Estado: No iniciado / En progreso / Completado
    * Botón "Continuar" o "Iniciar"
  - Módulos bloqueados con candado si prerrequisitos no cumplidos

  **Sección de Performance**:
  - Chart de líneas: Score progression últimas 20 mecánicas
  - Barchart: Performance por tipo de competencia
    * Comprensión literal: 85%
    * Comprensión inferencial: 78%
    * Pensamiento crítico: 82%
    * Habilidades digitales: 90%
    * Producción textual: 75%
  - Medalla destacada: área más fuerte

  **Sección de Actividad Reciente**:
  - Timeline de últimas 10 actividades:
    * "Completaste Detective Textual con 85 puntos - hace 2 horas"
    * "Desbloqueaste logro: Sherlock Científico - hace 1 día"
    * "Usaste 2 hints en Construcción de Hipótesis - hace 3 días"
  - Filtros: Todas / Completadas / En progreso

  **Sección de Recomendaciones Inteligentes**:
  - "Sugerencias para ti" basadas en análisis:
    * "Practica más Escritura Argumentativa para fortalecer esta área"
    * "Estás cerca de completar Módulo 2. ¡Solo 2 mecánicas más!"
    * "Tu racha de 7 días es impresionante. ¡Sigue así!"
  - Máximo 3 recomendaciones personalizadas

And el dashboard debe:
  - Cargar en < 2 segundos
  - Ser responsive (mobile/tablet/desktop)
  - Actualizar métricas en real-time
  - Tener animaciones smooth (Framer Motion)
  - Ser accesible (WCAG 2.1 AA)
```

### CA-04: Dashboard de Profesor
```gherkin
Given que un profesor accede al dashboard de su clase
When visualiza el progreso grupal
Then debe ver un dashboard completo con:

  **Sección de Resumen de Clase**:
  - Número total de estudiantes activos / total
  - Completion rate promedio de la clase
  - Score promedio general de la clase
  - Estudiantes en riesgo (alerta roja si score < 60 o inactividad > 7 días)

  **Tabla de Estudiantes**:
  - Lista con columnas:
    * Nombre
    * Completion % (visual progress bar)
    * Score promedio (color-coded: verde ≥80, amarillo 60-79, rojo <60)
    * Última actividad (hace X días)
    * Módulo actual
    * Hints usados (flag si > 20)
    * Estado (ícono: activo / en riesgo / inactivo)
  - Ordenable por cada columna
  - Filtros: Todos / Activos / En riesgo / Inactivos
  - Búsqueda por nombre

  **Vista Detallada por Estudiante**:
  - Click en estudiante abre modal con:
    * Métricas individuales completas
    * Chart de progresión de scores
    * Mecánicas completadas vs pendientes
    * Áreas de fortaleza y debilidad
    * Historial de hints utilizados
    * Botón "Enviar mensaje motivador"
    * Botón "Asignar mecánica específica"

  **Análisis de Mecánicas**:
  - Heatmap: dificultad percibida de cada mecánica
    * Rows: mecánicas (27)
    * Columns: métricas (avg score, completion rate, avg hints)
    * Color intensity: rojo (difícil) a verde (fácil)
  - Identifica mecánicas problemáticas automáticamente

  **Comparación por Módulo**:
  - Stacked bar chart: distribución de estudiantes por módulo
  - Line chart: evolución de scores promedio por módulo a lo largo del tiempo

  **Alertas y Notificaciones**:
  - Lista de alertas automáticas:
    * "3 estudiantes sin actividad en 7+ días"
    * "Mecánica MC-08 tiene 45% failure rate"
    * "Juan Pérez mejoró 20 puntos esta semana"
  - Notificaciones en tiempo real (WebSocket)

And el dashboard debe:
  - Soportar clases de hasta 500 estudiantes
  - Actualizar cada 30 segundos (polling o WebSocket)
  - Permitir exportar datos a CSV/Excel
  - Incluir ayuda contextual (tooltips)
```

### CA-05: Analytics de Mecánicas (Insights del Sistema)
```gherkin
Given que los administradores necesitan insights del sistema
When acceden al dashboard de analytics global
Then deben ver análisis agregado de:

  **Performance de Mecánicas**:
  - Para cada mecánica (1-27):
    * Total attempts: número total de intentos
    * Completion rate: % de completados
    * Average score: score promedio
    * Average time: tiempo promedio de completion
    * Retry rate: % que requirió múltiples intentos
    * Hint usage rate: % de attempts con hints
    * Drop-off rate: % de abandonos
  - Ordenable por cualquier métrica
  - Identificación automática de "mecánicas problemáticas"

  **Funnel de Conversión por Módulo**:
  - Visualización de funnel:
    * Módulo 1: 1000 iniciados → 850 completados (85%)
    * Módulo 2: 850 iniciados → 680 completados (80%)
    * Módulo 3: 680 iniciados → 510 completados (75%)
    * Módulo 4: 510 iniciados → 380 completados (74%)
    * Módulo 5: 380 iniciados → 285 completados (75%)
  - Identifica dónde ocurren mayores drop-offs

  **Análisis de Hints**:
  - Total hints solicitados
  - Hints por mecánica (top 10)
  - Effectiveness rate: % hints que llevan a respuesta correcta
  - Cost/benefit analysis: mejora en score vs costo ML Coins
  - Hints más comunes (por contenido/hash)

  **Análisis de IA**:
  - Total validaciones con IA
  - Costo acumulado ($USD)
  - Latencia promedio (ms)
  - Cache hit rate (%)
  - Error rate (%)

  **Cohorte Analysis**:
  - Comparar cohortes por fecha de inicio
  - Retention curve: % activos después de 1, 7, 30, 90 días
  - Performance promedio por cohorte
  - Time to completion por cohorte

And debe incluir:
  - Filtros temporales: hoy / semana / mes / trimestre / año / custom
  - Exportación a PDF/CSV para reportes
  - Scheduled reports por email
  - Alertas configurables
```

### CA-06: Sistema de Recomendaciones Personalizadas
```gherkin
Given que el sistema tiene suficientes datos de comportamiento del estudiante
When el RecommendationEngine analiza el perfil del estudiante
Then debe generar recomendaciones personalizadas basadas en:

  **Análisis de Gaps de Conocimiento**:
  - Identificar módulos/mecánicas con scores bajos
  - Recomendar: "Practica más [mecánica X] para fortalecer [competencia Y]"

  **Análisis de Progresión**:
  - Si está cerca de completar módulo: "¡Solo 2 mecánicas más para completar Módulo 2!"
  - Si lleva tiempo sin avanzar: "Hace 5 días que no practicas. ¿Continuamos?"

  **Análisis de Patrones**:
  - Si usa muchos hints: "Considera revisar recursos adicionales antes de intentar"
  - Si muchos retries: "Esta mecánica parece desafiante. ¿Quieres ver un tutorial?"

  **Análisis de Engagement**:
  - Si streak en riesgo: "Tu racha de 10 días está en riesgo. ¡Practica hoy!"
  - Si alto engagement: "¡Increíble! Estás en el top 10% de estudiantes activos"

  **Análisis Comparativo** (opcional, con privacidad):
  - "Estudiantes similares disfrutaron [mecánica X]. ¿La intentas?"

And las recomendaciones deben:
  - Ser accionables (con botón para ejecutar)
  - Actualizarse diariamente
  - Respetar privacidad (no comparar directamente con otros)
  - Ser positivas y motivadoras
  - Máximo 3 recomendaciones simultáneas
```

### CA-07: Exportación y Reportes
```gherkin
Given que profesores/administradores necesitan reportes formales
When solicitan exportación de datos
Then el sistema debe permitir:

  **Exportación de Datos Individuales**:
  - Perfil completo de estudiante en PDF
    * Información personal
    * Métricas de progreso
    * Charts de performance
    * Historial de actividades
    * Logros desbloqueados
  - Formato profesional con branding GAMILIT

  **Exportación de Datos de Clase**:
  - Excel/CSV con tabla de estudiantes
    * Columnas configurables
    * Filtros aplicados respetados
  - Incluye estadísticas de resumen

  **Reportes Programados**:
  - Configurar envío automático por email:
    * Diario / Semanal / Mensual
    * Recipientes configurables
    * Formato: PDF o email HTML
  - Contenido:
    * Resumen de actividad del período
    * Highlights: mejores estudiantes, mayores mejoras
    * Alertas: estudiantes en riesgo

  **Reportes para Padres**:
  - Vista simplificada del progreso del estudiante
  - Lenguaje no técnico
  - Enfoque en logros y áreas de mejora
  - Enviable por email con un click

And todas las exportaciones deben:
  - Generarse en < 30 segundos
  - Respetar permisos y privacidad
  - Incluir timestamp y metadata
  - Ser accesibles (PDF accesibles)
```

### CA-08: Data Warehouse y ETL
```gherkin
Given que el sistema genera grandes volúmenes de datos transaccionales
When se requiere análisis histórico y agregaciones complejas
Then debe haber un pipeline ETL que:

  **Extracción (Extract)**:
  - Cada hora, extraer eventos de PostgreSQL transaccional
  - Filtrar eventos irrelevantes para analytics
  - Validar integridad de datos

  **Transformación (Transform)**:
  - Agregar eventos por:
    * Usuario + día
    * Mecánica + día
    * Clase + día
  - Calcular métricas derivadas:
    * Scores promedios
    * Completion rates
    * Time spent aggregates
  - Desnormalizar para queries eficientes

  **Carga (Load)**:
  - Escribir a tablas de analytics (separadas de transaccionales)
  - Particionar por fecha (monthly partitions)
  - Crear/actualizar índices optimizados
  - Refresh materialized views

And el data warehouse debe:
  - Retener datos históricos por 3 años
  - Soportar queries analíticos complejos (< 5 seg)
  - No impactar performance de DB transaccional
  - Incluir datos anonimizados para research
```

### CA-09: Monitoreo y Alertas Automáticas
```gherkin
Given que el sistema debe identificar problemas proactivamente
When se detectan anomalías o umbrales críticos
Then debe generar alertas automáticas:

  **Alertas de Estudiantes**:
  - Estudiante inactivo > 7 días → notificar profesor
  - Score cae > 20 puntos en 5 mecánicas → alerta estudiante y profesor
  - Hints usados > 30 en 1 semana → sugerir recursos adicionales
  - No completa mecánicas asignadas en deadline → reminder

  **Alertas de Mecánicas**:
  - Completion rate < 50% → review mecánica (puede ser muy difícil)
  - Average score < 60 → considerar ajustar dificultad
  - Hints usage > 80% → indicador de mecánica confusa
  - Drop-off rate > 40% → investigar qué causa abandono

  **Alertas de Sistema**:
  - AI cost > $180/día → warning (90% de budget)
  - Query latency > 5 seg → performance issue
  - Error rate > 2% → technical problem
  - Data pipeline failure → critical alert

And las alertas deben:
  - Ser configurables (umbrales ajustables)
  - Tener niveles: info / warning / critical
  - Enviarse por múltiples canales:
    * In-app notifications
    * Email
    * Slack webhook (para equipo técnico)
  - Incluir sugerencias de acción
  - Evitar spam (rate limiting de alertas)
```

### CA-10: Privacy y Compliance
```gherkin
Given que el sistema maneja datos sensibles de estudiantes
When se almacenan y procesan datos de analytics
Then debe cumplir con regulaciones:

  **GDPR / Privacy Compliance**:
  - Consentimiento explícito para tracking
  - Derecho a acceder datos personales (export tool)
  - Derecho a ser olvidado (data deletion)
  - Anonimización para analytics agregados
  - No compartir datos con terceros sin consentimiento

  **FERPA Compliance** (USA):
  - Datos educativos protegidos
  - Acceso restringido por roles
  - Audit log de accesos a datos sensibles

  **Data Security**:
  - Encriptación en reposo (PostgreSQL)
  - Encriptación en tránsito (TLS)
  - PII (Personally Identifiable Information) separado de analytics
  - Backups encriptados

  **Anonymization para Research**:
  - Dataset anonimizado disponible para investigación
  - IDs hasheados
  - Nombres/emails removidos
  - Fechas generalizadas (semana/mes, no día exacto)

And debe haber:
  - Privacy policy clara y accesible
  - Configuración de privacidad por usuario
  - Opt-out de analytics no esenciales
  - Documentación de compliance
```

---

## Definition of Done

- [ ] **Servicio AnalyticsEngine Implementado**: `analytics-engine.service.ts` con captura de eventos, cálculo de métricas, generación de recomendaciones
- [ ] **Event Tracking System**:
  - [ ] EventEmitter para captura de eventos
  - [ ] Batching y buffering de eventos
  - [ ] Escritura asíncrona a PostgreSQL
  - [ ] Fallback queue (Redis) si DB down
- [ ] **Métricas Calculation Engine**:
  - [ ] Métricas individuales (10+ métricas por estudiante)
  - [ ] Métricas agregadas (clase, mecánica, sistema)
  - [ ] Materialized views para queries rápidas
  - [ ] Cache layer (Redis) con TTL 60s
- [ ] **Dashboards UI Implementados**:
  - [ ] StudentDashboard.tsx - dashboard personalizado
  - [ ] TeacherDashboard.tsx - vista de clase
  - [ ] AdminAnalyticsDashboard.tsx - insights globales
- [ ] **Visualizaciones con Chart.js/Recharts**:
  - [ ] LineChart - score progression
  - [ ] BarChart - performance por módulo
  - [ ] PieChart - distribución de tiempo
  - [ ] Heatmap - dificultad de mecánicas
  - [ ] ProgressRing - completion visual
- [ ] **Recommendation Engine**:
  - [ ] Análisis de gaps
  - [ ] Pattern detection
  - [ ] Sugerencias personalizadas
  - [ ] Ranking de recomendaciones por relevancia
- [ ] **Exportación y Reportes**:
  - [ ] PDF individual student reports
  - [ ] CSV/Excel class exports
  - [ ] Scheduled reports (email)
  - [ ] Parent-friendly reports
- [ ] **ETL Pipeline**:
  - [ ] Hourly extraction job
  - [ ] Transformation logic
  - [ ] Data warehouse tables
  - [ ] Partitioning strategy
- [ ] **Alerting System**:
  - [ ] Alert rules configurables
  - [ ] Multi-channel delivery (in-app, email, Slack)
  - [ ] Alert history y audit log
- [ ] **Database Schema**:
  - [ ] learning_events table
  - [ ] user_metrics (materialized view)
  - [ ] mechanic_analytics (materialized view)
  - [ ] data_warehouse tables
  - [ ] Índices optimizados
- [ ] **API Endpoints**:
  - [ ] GET /api/analytics/student/:userId
  - [ ] GET /api/analytics/class/:classId
  - [ ] GET /api/analytics/mechanics
  - [ ] POST /api/analytics/export
  - [ ] GET /api/analytics/recommendations/:userId
- [ ] **Tests Completos**:
  - [ ] Unit tests (≥85% coverage)
  - [ ] Integration tests de ETL
  - [ ] Performance tests de queries
  - [ ] E2E tests de dashboards
- [ ] **Documentación**:
  - [ ] Guía de métricas (qué significa cada métrica)
  - [ ] API documentation
  - [ ] Dashboard user guide
  - [ ] Data dictionary
- [ ] **Performance**:
  - [ ] Dashboard load < 2s
  - [ ] Analytical queries < 5s
  - [ ] Event capture latency < 100ms
  - [ ] ETL completion < 15min
- [ ] **Compliance**:
  - [ ] Privacy policy actualizada
  - [ ] GDPR compliance verificado
  - [ ] Data deletion tools
  - [ ] Anonymization pipeline

---

## Notas Técnicas

### Arquitectura del Sistema de Analytics

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        APPLICATION LAYER                                │
│  ┌───────────────────────────────────────────────────────────────────┐ │
│  │  27 Mecánicas Educativas + Validation Engine + Hint Engine       │ │
│  │  - Emiten eventos de aprendizaje                                  │ │
│  └─────────────────────────────┬─────────────────────────────────────┘ │
└─────────────────────────────────┼───────────────────────────────────────┘
                                  │ Event Emission
                                  ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                         ANALYTICS ENGINE                                │
│  ┌───────────────────────────────────────────────────────────────────┐ │
│  │                    EventCollector                                 │ │
│  │  - Buffer events (100 events or 5s)                              │ │
│  │  - Batch write to PostgreSQL                                     │ │
│  │  - Fallback to Redis queue if DB down                           │ │
│  └───────────────────────────────────────────────────────────────────┘ │
│                                                                         │
│  ┌────────────────┐  ┌────────────────┐  ┌──────────────────────────┐ │
│  │ MetricsCalcul  │  │ Recommendation │  │ AlertingEngine           │ │
│  │ ator           │  │ Engine         │  │ - Detect anomalies       │ │
│  │ - Individual   │  │ - Gap analysis │  │ - Threshold monitoring   │ │
│  │ - Aggregated   │  │ - Personalize  │  │ - Multi-channel alerts   │ │
│  │ - Materialized │  │ - Rank recs    │  │                          │ │
│  └────────────────┘  └────────────────┘  └──────────────────────────┘ │
└──────────────┬────────────────────┬────────────────────┬───────────────┘
               │                    │                    │
               ▼                    ▼                    ▼
    ┌─────────────────┐  ┌──────────────────┐  ┌──────────────────────┐
    │  PostgreSQL     │  │  Redis Cache     │  │  Data Warehouse      │
    │  - Transactional│  │  - Metrics cache │  │  - Historical data   │
    │  - learning_eve │  │  - TTL 60s       │  │  - Aggregates        │
    │  - attempts     │  │  - Dashboard     │  │  - Partitioned       │
    │  - validations  │  │    queries       │  │  - Optimized for     │
    │                 │  │                  │  │    analytics         │
    └─────────────────┘  └──────────────────┘  └──────────────────────┘
               │                                           ▲
               │ ETL Pipeline (Hourly)                     │
               └───────────────────────────────────────────┘
                         Extract → Transform → Load

┌─────────────────────────────────────────────────────────────────────────┐
│                       VISUALIZATION LAYER                               │
│  ┌───────────────────────────────────────────────────────────────────┐ │
│  │  StudentDashboard    TeacherDashboard    AdminAnalytics          │ │
│  │  - Personal metrics  - Class overview    - System insights       │ │
│  │  - Progress charts   - Student table     - Mechanic performance  │ │
│  │  - Recommendations   - Detailed views    - Cohorte analysis      │ │
│  └───────────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────────────┘
```

### Modelo de Datos

#### Schema PostgreSQL

```sql
-- =====================================================================
-- TRANSACTIONAL TABLES (Eventos en tiempo real)
-- =====================================================================

-- Tabla principal de eventos de aprendizaje
CREATE TABLE learning_events (
  id BIGSERIAL PRIMARY KEY,
  event_type VARCHAR(50) NOT NULL,
  user_id UUID NOT NULL REFERENCES users(id),
  mechanic_id UUID REFERENCES mechanics(id),
  attempt_id UUID REFERENCES mechanic_attempts(id),

  -- Payload del evento (flexible JSONB)
  event_data JSONB NOT NULL,

  -- Contexto
  session_id VARCHAR(100),
  device_type VARCHAR(20), -- desktop/tablet/mobile
  browser VARCHAR(50),
  ip_address INET,

  -- Timestamp
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

  -- Índices para queries comunes
  CHECK (event_type IN (
    'mechanic_started', 'mechanic_completed', 'mechanic_abandoned',
    'attempt_started', 'attempt_completed', 'attempt_abandoned',
    'answer_submitted', 'answer_validated',
    'hint_requested', 'hint_used',
    'achievement_unlocked', 'level_up',
    'module_completed'
  ))
);

-- Índices para performance
CREATE INDEX idx_learning_events_user_time ON learning_events(user_id, created_at DESC);
CREATE INDEX idx_learning_events_mechanic ON learning_events(mechanic_id, created_at DESC);
CREATE INDEX idx_learning_events_type ON learning_events(event_type, created_at DESC);
CREATE INDEX idx_learning_events_attempt ON learning_events(attempt_id) WHERE attempt_id IS NOT NULL;

-- Particionamiento por mes (automático)
CREATE TABLE learning_events_2025_01 PARTITION OF learning_events
  FOR VALUES FROM ('2025-01-01') TO ('2025-02-01');
CREATE TABLE learning_events_2025_02 PARTITION OF learning_events
  FOR VALUES FROM ('2025-02-01') TO ('2025-03-01');
-- ... más particiones

-- =====================================================================
-- ANALYTICS TABLES (Agregados y métricas calculadas)
-- =====================================================================

-- Métricas diarias por usuario (materializada)
CREATE MATERIALIZED VIEW user_daily_metrics AS
SELECT
  user_id,
  DATE(created_at) as metric_date,

  -- Actividad
  COUNT(DISTINCT attempt_id) as attempts_count,
  COUNT(DISTINCT CASE WHEN event_type = 'mechanic_completed' THEN mechanic_id END) as mechanics_completed,
  SUM(CASE WHEN event_type = 'hint_used' THEN 1 ELSE 0 END) as hints_used,

  -- Tiempo (extrayendo de event_data)
  SUM((event_data->>'time_spent')::INTEGER) as total_time_spent_seconds,

  -- Performance (promediando scores)
  AVG(CASE WHEN event_type = 'answer_validated' THEN (event_data->>'score')::INTEGER END) as avg_score,

  -- Engagement
  COUNT(DISTINCT session_id) as sessions_count,
  MIN(created_at) as first_activity,
  MAX(created_at) as last_activity

FROM learning_events
WHERE created_at >= CURRENT_DATE - INTERVAL '90 days' -- últimos 3 meses
GROUP BY user_id, DATE(created_at);

-- Índice en materialized view
CREATE UNIQUE INDEX idx_user_daily_metrics_user_date ON user_daily_metrics(user_id, metric_date DESC);

-- Refresh schedule (cada hora)
-- REFRESH MATERIALIZED VIEW CONCURRENTLY user_daily_metrics;

-- Métricas agregadas por mecánica
CREATE MATERIALIZED VIEW mechanic_analytics AS
SELECT
  mechanic_id,

  -- Volumen
  COUNT(DISTINCT user_id) as unique_users,
  COUNT(DISTINCT attempt_id) as total_attempts,

  -- Completion
  COUNT(DISTINCT CASE WHEN event_type = 'mechanic_completed' THEN attempt_id END) as completed_attempts,
  ROUND(
    COUNT(DISTINCT CASE WHEN event_type = 'mechanic_completed' THEN attempt_id END)::NUMERIC /
    NULLIF(COUNT(DISTINCT attempt_id), 0) * 100,
    2
  ) as completion_rate_pct,

  -- Performance
  AVG(CASE WHEN event_type = 'answer_validated' THEN (event_data->>'score')::INTEGER END) as avg_score,
  PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY (event_data->>'score')::INTEGER)
    FILTER (WHERE event_type = 'answer_validated') as median_score,

  -- Tiempo
  AVG(CASE WHEN event_type = 'mechanic_completed' THEN (event_data->>'time_spent')::INTEGER END) as avg_time_seconds,

  -- Hints
  AVG(CASE WHEN event_type = 'mechanic_completed'
    THEN (event_data->>'hints_used')::INTEGER END) as avg_hints_per_attempt,
  COUNT(*) FILTER (WHERE event_type = 'hint_used') as total_hints_used,

  -- Retry rate
  COUNT(DISTINCT user_id) FILTER (WHERE event_type = 'attempt_started') as users_with_multiple_attempts,

  -- Drop-off
  COUNT(DISTINCT attempt_id) FILTER (WHERE event_type = 'mechanic_abandoned') as abandoned_attempts,
  ROUND(
    COUNT(DISTINCT attempt_id) FILTER (WHERE event_type = 'mechanic_abandoned')::NUMERIC /
    NULLIF(COUNT(DISTINCT attempt_id), 0) * 100,
    2
  ) as abandonment_rate_pct,

  -- Actualización
  MAX(created_at) as last_updated

FROM learning_events
WHERE created_at >= CURRENT_DATE - INTERVAL '30 days' -- último mes
GROUP BY mechanic_id;

CREATE UNIQUE INDEX idx_mechanic_analytics_mechanic ON mechanic_analytics(mechanic_id);

-- Tabla de métricas de usuario (snapshot actual)
CREATE TABLE user_metrics (
  user_id UUID PRIMARY KEY REFERENCES users(id),

  -- Completion metrics
  mechanics_completed INTEGER DEFAULT 0,
  modules_completed INTEGER DEFAULT 0,
  completion_rate DECIMAL(5,2) DEFAULT 0.00,
  avg_completion_time_minutes INTEGER DEFAULT 0,

  -- Performance metrics
  overall_score DECIMAL(5,2) DEFAULT 0.00,
  score_by_module JSONB DEFAULT '{}', -- { "module_1": 85, "module_2": 78, ... }
  accuracy_rate DECIMAL(5,2) DEFAULT 0.00,

  -- Behavior metrics
  total_time_spent_minutes INTEGER DEFAULT 0,
  avg_session_duration_minutes INTEGER DEFAULT 0,
  hints_used_total INTEGER DEFAULT 0,
  hints_per_mechanic DECIMAL(5,2) DEFAULT 0.00,
  retry_rate DECIMAL(5,2) DEFAULT 0.00,

  -- Engagement metrics
  login_streak INTEGER DEFAULT 0,
  last_activity TIMESTAMP WITH TIME ZONE,
  activities_per_week DECIMAL(5,2) DEFAULT 0.00,
  ml_coins_earned INTEGER DEFAULT 0,
  achievements_unlocked INTEGER DEFAULT 0,

  -- Trend metrics
  score_trend VARCHAR(20), -- 'improving', 'stable', 'declining'
  velocity DECIMAL(5,2) DEFAULT 0.00, -- mecánicas por semana

  -- Actualización
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_user_metrics_score ON user_metrics(overall_score DESC);
CREATE INDEX idx_user_metrics_completion ON user_metrics(completion_rate DESC);
CREATE INDEX idx_user_metrics_last_activity ON user_metrics(last_activity DESC);

-- Trigger para actualizar user_metrics después de eventos
CREATE OR REPLACE FUNCTION update_user_metrics_trigger()
RETURNS TRIGGER AS $$
BEGIN
  -- Actualización asíncrona (llamar a función de recalculate)
  PERFORM pg_notify('user_metrics_update', NEW.user_id::TEXT);
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_user_metrics
  AFTER INSERT ON learning_events
  FOR EACH ROW
  WHEN (NEW.event_type IN ('mechanic_completed', 'answer_validated', 'module_completed'))
  EXECUTE FUNCTION update_user_metrics_trigger();

-- =====================================================================
-- DATA WAREHOUSE (Datos históricos optimizados para analytics)
-- =====================================================================

-- Agregados diarios (ETL hourly → load here)
CREATE TABLE dw_daily_user_activity (
  date DATE NOT NULL,
  user_id UUID NOT NULL,
  class_id UUID,

  -- Métricas del día
  attempts_count INTEGER DEFAULT 0,
  mechanics_completed INTEGER DEFAULT 0,
  avg_score DECIMAL(5,2),
  total_time_minutes INTEGER DEFAULT 0,
  hints_used INTEGER DEFAULT 0,
  ml_coins_earned INTEGER DEFAULT 0,

  -- Engagement
  sessions_count INTEGER DEFAULT 0,
  first_activity_time TIMESTAMP WITH TIME ZONE,
  last_activity_time TIMESTAMP WITH TIME ZONE,

  PRIMARY KEY (date, user_id)
) PARTITION BY RANGE (date);

-- Particiones mensuales
CREATE TABLE dw_daily_user_activity_2025_01 PARTITION OF dw_daily_user_activity
  FOR VALUES FROM ('2025-01-01') TO ('2025-02-01');
-- ... más particiones

CREATE INDEX idx_dw_daily_user_class ON dw_daily_user_activity(class_id, date DESC);

-- Agregados diarios por mecánica
CREATE TABLE dw_daily_mechanic_stats (
  date DATE NOT NULL,
  mechanic_id UUID NOT NULL,

  unique_users INTEGER DEFAULT 0,
  total_attempts INTEGER DEFAULT 0,
  completed_attempts INTEGER DEFAULT 0,
  completion_rate DECIMAL(5,2),
  avg_score DECIMAL(5,2),
  avg_time_seconds INTEGER,
  hints_used INTEGER DEFAULT 0,
  abandoned_attempts INTEGER DEFAULT 0,

  PRIMARY KEY (date, mechanic_id)
) PARTITION BY RANGE (date);

CREATE INDEX idx_dw_daily_mechanic_date ON dw_daily_mechanic_stats(date DESC);

-- =====================================================================
-- RECOMENDACIONES Y ALERTAS
-- =====================================================================

-- Tabla de recomendaciones generadas
CREATE TABLE user_recommendations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES users(id),

  recommendation_type VARCHAR(50) NOT NULL, -- 'knowledge_gap', 'completion_nudge', 'streak_reminder', etc
  recommendation_text TEXT NOT NULL,
  action_url VARCHAR(200), -- Link a donde dirigir al usuario
  priority INTEGER DEFAULT 5, -- 1-10, mayor = más importante

  -- Metadata
  generated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  expires_at TIMESTAMP WITH TIME ZONE,
  viewed_at TIMESTAMP WITH TIME ZONE,
  acted_on_at TIMESTAMP WITH TIME ZONE,

  is_active BOOLEAN DEFAULT true
);

CREATE INDEX idx_user_recommendations_user ON user_recommendations(user_id, is_active, priority DESC);
CREATE INDEX idx_user_recommendations_expires ON user_recommendations(expires_at) WHERE is_active = true;

-- Tabla de alertas del sistema
CREATE TABLE system_alerts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  alert_type VARCHAR(50) NOT NULL, -- 'student_at_risk', 'mechanic_problem', 'system_issue'
  severity VARCHAR(20) NOT NULL CHECK (severity IN ('info', 'warning', 'critical')),

  title VARCHAR(200) NOT NULL,
  description TEXT NOT NULL,
  affected_entity_type VARCHAR(50), -- 'user', 'mechanic', 'class', 'system'
  affected_entity_id UUID,

  -- Acción sugerida
  suggested_action TEXT,
  action_url VARCHAR(200),

  -- Estado
  status VARCHAR(20) DEFAULT 'open' CHECK (status IN ('open', 'acknowledged', 'resolved', 'dismissed')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  acknowledged_at TIMESTAMP WITH TIME ZONE,
  resolved_at TIMESTAMP WITH TIME ZONE,
  acknowledged_by UUID REFERENCES users(id),

  -- Notificaciones
  notification_channels VARCHAR(100)[], -- ['in_app', 'email', 'slack']
  notifications_sent BOOLEAN DEFAULT false
);

CREATE INDEX idx_system_alerts_status ON system_alerts(status, severity, created_at DESC);
CREATE INDEX idx_system_alerts_entity ON system_alerts(affected_entity_type, affected_entity_id);

-- =====================================================================
-- FUNCIONES HELPER
-- =====================================================================

-- Función para calcular métricas de usuario (llamada por workers)
CREATE OR REPLACE FUNCTION calculate_user_metrics(p_user_id UUID)
RETURNS void AS $$
BEGIN
  INSERT INTO user_metrics (user_id)
  VALUES (p_user_id)
  ON CONFLICT (user_id) DO UPDATE SET
    mechanics_completed = (
      SELECT COUNT(DISTINCT mechanic_id)
      FROM learning_events
      WHERE user_id = p_user_id AND event_type = 'mechanic_completed'
    ),
    overall_score = (
      SELECT AVG((event_data->>'score')::INTEGER)
      FROM learning_events
      WHERE user_id = p_user_id AND event_type = 'answer_validated'
    ),
    total_time_spent_minutes = (
      SELECT SUM((event_data->>'time_spent')::INTEGER) / 60
      FROM learning_events
      WHERE user_id = p_user_id AND event_type IN ('mechanic_completed', 'attempt_completed')
    ),
    hints_used_total = (
      SELECT COUNT(*)
      FROM learning_events
      WHERE user_id = p_user_id AND event_type = 'hint_used'
    ),
    last_activity = (
      SELECT MAX(created_at)
      FROM learning_events
      WHERE user_id = p_user_id
    ),
    updated_at = NOW();
END;
$$ LANGUAGE plpgsql;

-- Función para detectar estudiantes en riesgo
CREATE OR REPLACE FUNCTION detect_at_risk_students()
RETURNS TABLE (
  user_id UUID,
  risk_factors TEXT[],
  risk_score INTEGER
) AS $$
BEGIN
  RETURN QUERY
  SELECT
    um.user_id,
    ARRAY_AGG(DISTINCT risk_factor) as risk_factors,
    COUNT(DISTINCT risk_factor)::INTEGER as risk_score
  FROM user_metrics um
  CROSS JOIN LATERAL (
    VALUES
      (CASE WHEN um.overall_score < 60 THEN 'low_performance' END),
      (CASE WHEN um.last_activity < NOW() - INTERVAL '7 days' THEN 'inactive' END),
      (CASE WHEN um.completion_rate < 30 THEN 'low_completion' END),
      (CASE WHEN um.hints_per_mechanic > 2.5 THEN 'high_hint_usage' END),
      (CASE WHEN um.score_trend = 'declining' THEN 'declining_performance' END)
  ) AS risks(risk_factor)
  WHERE risk_factor IS NOT NULL
  GROUP BY um.user_id
  HAVING COUNT(DISTINCT risk_factor) >= 2 -- 2+ factores de riesgo
  ORDER BY risk_score DESC;
END;
$$ LANGUAGE plpgsql;
```

#### TypeScript Interfaces

```typescript
// types/analytics.types.ts

/**
 * Tipos de eventos de aprendizaje
 */
export enum LearningEventType {
  MECHANIC_STARTED = 'mechanic_started',
  MECHANIC_COMPLETED = 'mechanic_completed',
  MECHANIC_ABANDONED = 'mechanic_abandoned',
  ATTEMPT_STARTED = 'attempt_started',
  ATTEMPT_COMPLETED = 'attempt_completed',
  ATTEMPT_ABANDONED = 'attempt_abandoned',
  ANSWER_SUBMITTED = 'answer_submitted',
  ANSWER_VALIDATED = 'answer_validated',
  HINT_REQUESTED = 'hint_requested',
  HINT_USED = 'hint_used',
  ACHIEVEMENT_UNLOCKED = 'achievement_unlocked',
  LEVEL_UP = 'level_up',
  MODULE_COMPLETED = 'module_completed'
}

/**
 * Evento de aprendizaje
 */
export interface LearningEvent {
  eventType: LearningEventType;
  userId: string;
  mechanicId?: string;
  attemptId?: string;
  eventData: Record<string, any>;
  sessionId?: string;
  deviceType?: 'desktop' | 'tablet' | 'mobile';
  browser?: string;
  ipAddress?: string;
  timestamp?: Date;
}

/**
 * Métricas de usuario
 */
export interface UserMetrics {
  userId: string;

  // Completion
  mechanicsCompleted: number;
  modulesCompleted: number;
  completionRate: number; // 0-100
  avgCompletionTimeMinutes: number;

  // Performance
  overallScore: number; // 0-100
  scoreByModule: Record<string, number>;
  accuracyRate: number; // 0-100

  // Behavior
  totalTimeSpentMinutes: number;
  avgSessionDurationMinutes: number;
  hintsUsedTotal: number;
  hintsPerMechanic: number;
  retryRate: number; // 0-100

  // Engagement
  loginStreak: number;
  lastActivity: Date;
  activitiesPerWeek: number;
  mlCoinsEarned: number;
  achievementsUnlocked: number;

  // Trends
  scoreTrend: 'improving' | 'stable' | 'declining';
  velocity: number; // mecánicas por semana

  updatedAt: Date;
}

/**
 * Analytics de mecánica
 */
export interface MechanicAnalytics {
  mechanicId: string;

  // Volumen
  uniqueUsers: number;
  totalAttempts: number;

  // Completion
  completedAttempts: number;
  completionRate: number; // 0-100

  // Performance
  avgScore: number;
  medianScore: number;

  // Tiempo
  avgTimeSeconds: number;

  // Hints
  avgHintsPerAttempt: number;
  totalHintsUsed: number;

  // Retry & drop-off
  retryRate: number;
  abandonedAttempts: number;
  abandonmentRate: number;

  lastUpdated: Date;
}

/**
 * Dashboard data para estudiante
 */
export interface StudentDashboardData {
  user: {
    id: string;
    name: string;
    avatar: string;
    level: number;
    experiencePoints: number;
    mlCoinsBalance: number;
  };

  summary: {
    completionRate: number;
    overallScore: number;
    loginStreak: number;
    currentModule: number;
  };

  moduleProgress: Array<{
    moduleId: number;
    moduleName: string;
    mechanicsCompleted: number;
    totalMechanics: number;
    avgScore: number;
    status: 'not_started' | 'in_progress' | 'completed';
  }>;

  performanceCharts: {
    scoreProgression: Array<{
      mechanicName: string;
      score: number;
      timestamp: Date;
    }>;
    competencyScores: {
      literalComprehension: number;
      inferentialComprehension: number;
      criticalThinking: number;
      digitalSkills: number;
      textProduction: number;
    };
  };

  recentActivity: Array<{
    type: string;
    description: string;
    timestamp: Date;
    icon: string;
  }>;

  recommendations: Recommendation[];
}

/**
 * Dashboard data para profesor
 */
export interface TeacherDashboardData {
  classSummary: {
    totalStudents: number;
    activeStudents: number;
    avgCompletionRate: number;
    avgScore: number;
    studentsAtRisk: number;
  };

  students: Array<{
    userId: string;
    name: string;
    avatar: string;
    completionRate: number;
    avgScore: number;
    lastActivity: Date;
    currentModule: number;
    hintsUsed: number;
    status: 'active' | 'at_risk' | 'inactive';
  }>;

  mechanicHeatmap: Array<{
    mechanicId: string;
    mechanicName: string;
    avgScore: number;
    completionRate: number;
    avgHints: number;
    difficulty: 'easy' | 'medium' | 'hard';
  }>;

  alerts: SystemAlert[];
}

/**
 * Recomendación personalizada
 */
export interface Recommendation {
  id: string;
  type: 'knowledge_gap' | 'completion_nudge' | 'streak_reminder' | 'practice_suggestion';
  title: string;
  text: string;
  actionUrl?: string;
  actionLabel?: string;
  priority: number; // 1-10
  generatedAt: Date;
  expiresAt?: Date;
}

/**
 * Alerta del sistema
 */
export interface SystemAlert {
  id: string;
  type: 'student_at_risk' | 'mechanic_problem' | 'system_issue';
  severity: 'info' | 'warning' | 'critical';
  title: string;
  description: string;
  affectedEntity?: {
    type: string;
    id: string;
    name: string;
  };
  suggestedAction?: string;
  actionUrl?: string;
  status: 'open' | 'acknowledged' | 'resolved' | 'dismissed';
  createdAt: Date;
}

/**
 * Export request
 */
export interface ExportRequest {
  type: 'student_report' | 'class_data' | 'mechanic_analytics';
  format: 'pdf' | 'csv' | 'excel';
  filters?: {
    studentIds?: string[];
    classId?: string;
    dateRange?: {
      start: Date;
      end: Date;
    };
    mechanicIds?: string[];
  };
  includeCharts?: boolean;
}

/**
 * ETL job status
 */
export interface ETLJobStatus {
  jobId: string;
  status: 'running' | 'completed' | 'failed';
  startedAt: Date;
  completedAt?: Date;
  recordsProcessed: number;
  recordsFailed: number;
  errorMessage?: string;
}
```

### Implementación Core

#### AnalyticsEngine Service

```typescript
// services/analytics-engine.service.ts
import { EventEmitter } from 'events';
import { Redis } from 'ioredis';
import { Logger } from '../utils/logger';
import { MetricsCollector } from '../utils/metrics';
import {
  LearningEvent,
  LearningEventType,
  UserMetrics,
  MechanicAnalytics
} from '../types/analytics.types';

export class AnalyticsEngine extends EventEmitter {
  private redis: Redis;
  private logger: Logger;
  private metrics: MetricsCollector;

  private eventBuffer: LearningEvent[] = [];
  private readonly BUFFER_SIZE = 100;
  private readonly BUFFER_TIMEOUT_MS = 5000;
  private bufferTimer: NodeJS.Timeout;

  constructor() {
    super();
    this.initializeServices();
    this.startBufferTimer();
    this.logger.info('AnalyticsEngine initialized');
  }

  private initializeServices(): void {
    this.redis = new Redis({
      host: process.env.REDIS_HOST || 'localhost',
      port: parseInt(process.env.REDIS_PORT || '6379'),
      password: process.env.REDIS_PASSWORD,
      db: 4 // DB dedicado para analytics
    });

    this.logger = new Logger('AnalyticsEngine');
    this.metrics = new MetricsCollector('analytics_engine');
  }

  /**
   * Registrar evento de aprendizaje
   */
  public async trackEvent(event: LearningEvent): Promise<void> {
    // Validar evento
    this.validateEvent(event);

    // Agregar timestamp si no existe
    if (!event.timestamp) {
      event.timestamp = new Date();
    }

    // Agregar a buffer
    this.eventBuffer.push(event);

    // Métricas
    this.metrics.increment('events_tracked', {
      event_type: event.eventType
    });

    // Flush si buffer lleno
    if (this.eventBuffer.length >= this.BUFFER_SIZE) {
      await this.flushBuffer();
    }
  }

  /**
   * Validar estructura del evento
   */
  private validateEvent(event: LearningEvent): void {
    if (!event.eventType || !Object.values(LearningEventType).includes(event.eventType)) {
      throw new Error(`Invalid event type: ${event.eventType}`);
    }

    if (!event.userId) {
      throw new Error('userId is required');
    }

    // Validaciones específicas por tipo
    if (event.eventType.includes('mechanic') && !event.mechanicId) {
      throw new Error('mechanicId required for mechanic events');
    }

    if (event.eventType.includes('attempt') && !event.attemptId) {
      throw new Error('attemptId required for attempt events');
    }
  }

  /**
   * Escribir eventos a PostgreSQL (batch)
   */
  private async flushBuffer(): Promise<void> {
    if (this.eventBuffer.length === 0) return;

    const events = [...this.eventBuffer];
    this.eventBuffer = [];

    try {
      const startTime = Date.now();

      // Construir query para inserción masiva
      const values = events.map((e, i) => {
        const idx = i * 8;
        return `($${idx + 1}, $${idx + 2}, $${idx + 3}, $${idx + 4}, $${idx + 5}, $${idx + 6}, $${idx + 7}, $${idx + 8})`;
      }).join(',');

      const params = events.flatMap(e => [
        e.eventType,
        e.userId,
        e.mechanicId || null,
        e.attemptId || null,
        e.eventData,
        e.sessionId || null,
        e.deviceType || null,
        e.timestamp || new Date()
      ]);

      await db.query(`
        INSERT INTO learning_events (
          event_type, user_id, mechanic_id, attempt_id,
          event_data, session_id, device_type, created_at
        )
        VALUES ${values}
      `, params);

      const duration = Date.now() - startTime;

      this.logger.info(`Flushed ${events.length} events in ${duration}ms`);
      this.metrics.histogram('buffer_flush_time_ms', duration);
      this.metrics.gauge('buffer_size', 0);

    } catch (error) {
      this.logger.error('Failed to flush events:', error);
      this.metrics.increment('buffer_flush_errors');

      // Fallback: guardar en Redis queue para retry
      try {
        await this.redis.lpush('failed_events', JSON.stringify(events));
        this.logger.info('Events saved to Redis queue for retry');
      } catch (redisError) {
        this.logger.error('Failed to save to Redis queue:', redisError);
        // Último recurso: escribir a archivo
        this.writeToFailedEventsFile(events);
      }
    }
  }

  /**
   * Timer para flush periódico
   */
  private startBufferTimer(): void {
    this.bufferTimer = setInterval(async () => {
      if (this.eventBuffer.length > 0) {
        await this.flushBuffer();
      }
    }, this.BUFFER_TIMEOUT_MS);
  }

  /**
   * Obtener métricas de usuario
   */
  public async getUserMetrics(userId: string, useCache = true): Promise<UserMetrics> {
    // Check cache
    if (useCache) {
      const cached = await this.redis.get(`user_metrics:${userId}`);
      if (cached) {
        this.metrics.increment('user_metrics_cache_hit');
        return JSON.parse(cached);
      }
      this.metrics.increment('user_metrics_cache_miss');
    }

    // Query desde DB
    const result = await db.query(`
      SELECT * FROM user_metrics WHERE user_id = $1
    `, [userId]);

    if (!result.rows[0]) {
      // Usuario nuevo, calcular métricas
      await db.query(`SELECT calculate_user_metrics($1)`, [userId]);
      return this.getUserMetrics(userId, false); // Retry sin cache
    }

    const metrics: UserMetrics = this.mapUserMetrics(result.rows[0]);

    // Cache por 60 segundos
    await this.redis.setex(`user_metrics:${userId}`, 60, JSON.stringify(metrics));

    return metrics;
  }

  /**
   * Obtener analytics de mecánica
   */
  public async getMechanicAnalytics(mechanicId: string): Promise<MechanicAnalytics> {
    const cached = await this.redis.get(`mechanic_analytics:${mechanicId}`);
    if (cached) {
      return JSON.parse(cached);
    }

    const result = await db.query(`
      SELECT * FROM mechanic_analytics WHERE mechanic_id = $1
    `, [mechanicId]);

    if (!result.rows[0]) {
      throw new Error(`No analytics found for mechanic: ${mechanicId}`);
    }

    const analytics: MechanicAnalytics = this.mapMechanicAnalytics(result.rows[0]);

    // Cache por 5 minutos
    await this.redis.setex(`mechanic_analytics:${mechanicId}`, 300, JSON.stringify(analytics));

    return analytics;
  }

  /**
   * Generar recomendaciones personalizadas
   */
  public async generateRecommendations(userId: string): Promise<Recommendation[]> {
    const metrics = await this.getUserMetrics(userId);
    const recommendations: Recommendation[] = [];

    // Análisis de gaps de conocimiento
    if (metrics.scoreByModule) {
      const weakModules = Object.entries(metrics.scoreByModule)
        .filter(([_, score]) => score < 70)
        .sort((a, b) => a[1] - b[1])
        .slice(0, 2);

      for (const [moduleKey, score] of weakModules) {
        recommendations.push({
          id: uuidv4(),
          type: 'knowledge_gap',
          title: 'Fortalece esta área',
          text: `Tu puntuación en ${this.getModuleName(moduleKey)} es ${score.toFixed(0)}%. Te recomendamos practicar más mecánicas de este módulo.`,
          actionUrl: `/modules/${moduleKey}`,
          actionLabel: 'Ir al módulo',
          priority: 8,
          generatedAt: new Date()
        });
      }
    }

    // Nudge de completion
    if (metrics.completionRate > 70 && metrics.completionRate < 95) {
      const remaining = Math.ceil((1 - metrics.completionRate / 100) * 27);
      recommendations.push({
        id: uuidv4(),
        type: 'completion_nudge',
        title: '¡Estás cerca de completar todo!',
        text: `Solo te faltan ${remaining} mecánicas para completar todos los módulos. ¡Tú puedes!`,
        actionUrl: '/dashboard/next',
        actionLabel: 'Continuar',
        priority: 7,
        generatedAt: new Date()
      });
    }

    // Streak reminder
    if (metrics.loginStreak >= 5) {
      const daysSince = Math.floor((Date.now() - metrics.lastActivity.getTime()) / (24 * 60 * 60 * 1000));
      if (daysSince >= 1) {
        recommendations.push({
          id: uuidv4(),
          type: 'streak_reminder',
          title: 'Tu racha está en riesgo',
          text: `Has mantenido una racha de ${metrics.loginStreak} días. ¡No la pierdas hoy!`,
          actionUrl: '/mechanics/next',
          actionLabel: 'Practicar ahora',
          priority: 9,
          generatedAt: new Date(),
          expiresAt: new Date(Date.now() + 24 * 60 * 60 * 1000) // 24h
        });
      }
    }

    // Ordenar por prioridad y limitar a top 3
    return recommendations
      .sort((a, b) => b.priority - a.priority)
      .slice(0, 3);
  }

  /**
   * Detectar estudiantes en riesgo
   */
  public async detectAtRiskStudents(classId: string): Promise<Array<{
    userId: string;
    riskFactors: string[];
    riskScore: number;
  }>> {
    const result = await db.query(`
      SELECT
        ars.user_id,
        ars.risk_factors,
        ars.risk_score,
        u.name
      FROM detect_at_risk_students() ars
      JOIN users u ON u.id = ars.user_id
      WHERE u.class_id = $1
      ORDER BY ars.risk_score DESC
      LIMIT 20
    `, [classId]);

    return result.rows.map(row => ({
      userId: row.user_id,
      name: row.name,
      riskFactors: row.risk_factors,
      riskScore: row.risk_score
    }));
  }

  /**
   * Generar alerta automática
   */
  public async createAlert(alert: Partial<SystemAlert>): Promise<string> {
    const result = await db.query(`
      INSERT INTO system_alerts (
        alert_type, severity, title, description,
        affected_entity_type, affected_entity_id,
        suggested_action, action_url,
        notification_channels
      )
      VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9)
      RETURNING id
    `, [
      alert.type,
      alert.severity || 'info',
      alert.title,
      alert.description,
      alert.affectedEntity?.type,
      alert.affectedEntity?.id,
      alert.suggestedAction,
      alert.actionUrl,
      ['in_app'] // Default channel
    ]);

    const alertId = result.rows[0].id;

    // Emitir evento para notificaciones
    this.emit('alert_created', { alertId, alert });

    return alertId;
  }

  /**
   * Cleanup y shutdown
   */
  public async shutdown(): Promise<void> {
    clearInterval(this.bufferTimer);
    await this.flushBuffer();
    await this.redis.quit();
    this.logger.info('AnalyticsEngine shutdown complete');
  }

  // Helper methods
  private mapUserMetrics(row: any): UserMetrics {
    return {
      userId: row.user_id,
      mechanicsCompleted: row.mechanics_completed,
      modulesCompleted: row.modules_completed,
      completionRate: parseFloat(row.completion_rate),
      avgCompletionTimeMinutes: row.avg_completion_time_minutes,
      overallScore: parseFloat(row.overall_score),
      scoreByModule: row.score_by_module || {},
      accuracyRate: parseFloat(row.accuracy_rate),
      totalTimeSpentMinutes: row.total_time_spent_minutes,
      avgSessionDurationMinutes: row.avg_session_duration_minutes,
      hintsUsedTotal: row.hints_used_total,
      hintsPerMechanic: parseFloat(row.hints_per_mechanic),
      retryRate: parseFloat(row.retry_rate),
      loginStreak: row.login_streak,
      lastActivity: new Date(row.last_activity),
      activitiesPerWeek: parseFloat(row.activities_per_week),
      mlCoinsEarned: row.ml_coins_earned,
      achievementsUnlocked: row.achievements_unlocked,
      scoreTrend: row.score_trend,
      velocity: parseFloat(row.velocity),
      updatedAt: new Date(row.updated_at)
    };
  }

  private mapMechanicAnalytics(row: any): MechanicAnalytics {
    return {
      mechanicId: row.mechanic_id,
      uniqueUsers: row.unique_users,
      totalAttempts: row.total_attempts,
      completedAttempts: row.completed_attempts,
      completionRate: parseFloat(row.completion_rate_pct),
      avgScore: parseFloat(row.avg_score),
      medianScore: parseFloat(row.median_score),
      avgTimeSeconds: row.avg_time_seconds,
      avgHintsPerAttempt: parseFloat(row.avg_hints_per_attempt),
      totalHintsUsed: row.total_hints_used,
      retryRate: parseFloat(row.retry_rate_pct || 0),
      abandonedAttempts: row.abandoned_attempts,
      abandonmentRate: parseFloat(row.abandonment_rate_pct),
      lastUpdated: new Date(row.last_updated)
    };
  }

  private getModuleName(moduleKey: string): string {
    const names = {
      'module_1': 'Comprensión Literal',
      'module_2': 'Comprensión Inferencial',
      'module_3': 'Pensamiento Crítico',
      'module_4': 'Habilidades Digitales',
      'module_5': 'Producción Textual'
    };
    return names[moduleKey] || moduleKey;
  }

  private writeToFailedEventsFile(events: LearningEvent[]): void {
    // Implementación para escribir a archivo como último recurso
    const fs = require('fs');
    const path = require('path');
    const filePath = path.join(__dirname, '../../logs/failed-events.log');

    fs.appendFile(filePath, JSON.stringify(events) + '\n', (err) => {
      if (err) {
        this.logger.error('Failed to write to failed events file:', err);
      }
    });
  }
}

// Singleton export
export const analyticsEngine = new AnalyticsEngine();

// Graceful shutdown
process.on('SIGTERM', async () => {
  await analyticsEngine.shutdown();
  process.exit(0);
});
```

### API Endpoints

```typescript
// routes/analytics.routes.ts
import express from 'express';
import { authMiddleware, requireRole } from '../middleware/auth';
import { analyticsEngine } from '../services/analytics-engine.service';

const router = express.Router();

/**
 * GET /api/analytics/student/:userId
 * Obtener analytics de estudiante individual
 */
router.get(
  '/student/:userId',
  authMiddleware,
  async (req, res) => {
    try {
      // Verificar permisos (solo mismo usuario o profesor/admin)
      if (req.user.id !== req.params.userId && !['teacher', 'admin'].includes(req.user.role)) {
        return res.status(403).json({ error: 'Acceso denegado' });
      }

      const metrics = await analyticsEngine.getUserMetrics(req.params.userId);
      const recommendations = await analyticsEngine.generateRecommendations(req.params.userId);

      res.json({
        success: true,
        data: {
          metrics,
          recommendations
        }
      });

    } catch (error) {
      res.status(500).json({ error: 'Error al obtener analytics' });
    }
  }
);

/**
 * GET /api/analytics/class/:classId
 * Analytics de clase completa (solo profesores)
 */
router.get(
  '/class/:classId',
  authMiddleware,
  requireRole(['teacher', 'admin']),
  async (req, res) => {
    try {
      // Verificar que el profesor pertenece a esta clase
      const hasAccess = await checkTeacherClassAccess(req.user.id, req.params.classId);
      if (!hasAccess) {
        return res.status(403).json({ error: 'No tienes acceso a esta clase' });
      }

      // Obtener lista de estudiantes
      const students = await db.query(`
        SELECT id FROM users
        WHERE class_id = $1 AND role = 'student'
      `, [req.params.classId]);

      // Obtener métricas de cada estudiante (en paralelo)
      const studentMetrics = await Promise.all(
        students.rows.map(s => analyticsEngine.getUserMetrics(s.id))
      );

      // Estudiantes en riesgo
      const atRiskStudents = await analyticsEngine.detectAtRiskStudents(req.params.classId);

      // Métricas agregadas de clase
      const classSummary = {
        totalStudents: studentMetrics.length,
        activeStudents: studentMetrics.filter(m =>
          (Date.now() - m.lastActivity.getTime()) < 7 * 24 * 60 * 60 * 1000
        ).length,
        avgCompletionRate: studentMetrics.reduce((sum, m) => sum + m.completionRate, 0) / studentMetrics.length,
        avgScore: studentMetrics.reduce((sum, m) => sum + m.overallScore, 0) / studentMetrics.length,
        studentsAtRisk: atRiskStudents.length
      };

      res.json({
        success: true,
        data: {
          classSummary,
          students: studentMetrics,
          atRiskStudents
        }
      });

    } catch (error) {
      res.status(500).json({ error: 'Error al obtener analytics de clase' });
    }
  }
);

/**
 * GET /api/analytics/mechanics
 * Analytics de todas las mecánicas (admin)
 */
router.get(
  '/mechanics',
  authMiddleware,
  requireRole(['admin']),
  async (req, res) => {
    try {
      const mechanics = await db.query(`SELECT id FROM mechanics ORDER BY id`);

      const mechanicsAnalytics = await Promise.all(
        mechanics.rows.map(m => analyticsEngine.getMechanicAnalytics(m.id))
      );

      res.json({
        success: true,
        data: mechanicsAnalytics
      });

    } catch (error) {
      res.status(500).json({ error: 'Error al obtener analytics de mecánicas' });
    }
  }
);

/**
 * POST /api/analytics/export
 * Exportar datos (PDF/CSV)
 */
router.post(
  '/export',
  authMiddleware,
  async (req, res) => {
    try {
      const exportRequest: ExportRequest = req.body;

      // Generar export (implementación depende del tipo)
      const exportResult = await generateExport(exportRequest, req.user);

      res.json({
        success: true,
        downloadUrl: exportResult.url,
        expiresAt: exportResult.expiresAt
      });

    } catch (error) {
      res.status(500).json({ error: 'Error al generar exportación' });
    }
  }
);

export default router;
```

---

**Versión**: 1.0.0
**Última Actualización**: 2025-10-28
**Estado**: ⏸️ PENDIENTE
**Próxima Revisión**: Sprint Planning Sprint 12 (2025-11-12)
**Owner**: Engineering Team - Data & Analytics
**Stakeholders**: Product, Education, Business Intelligence
