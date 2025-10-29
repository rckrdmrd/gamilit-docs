# US-005-16: AnalyticsPage - Platform Analytics

## Información Básica

- **ID**: US-005-16
- **Título**: AnalyticsPage - Analytics de Plataforma
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 4 - Admin Suite
- **Sprint**: TBD
- **Estimación**: 3 Story Points
- **Complejidad**: Baja-Media
- **Prioridad**: Media
- **Estado**: Pendiente
- **Rol**: Administrator

---

## Historia de Usuario

**Como** administrador de la plataforma Gamilit
**Quiero** acceder a analíticas avanzadas de uso, rendimiento y comportamiento de la plataforma completa
**Para** tomar decisiones estratégicas, identificar tendencias, optimizar recursos y reportar a stakeholders

---

## Criterios de Aceptación

### CA-01: Dashboard de Analytics
**Dado** que un admin accede a /admin/analytics
**Cuando** la página se carga
**Entonces** debe ver:
- Selector de período: Último día, 7 días, 30 días, Trimestre, Año, Personalizado
- Selector de alcance: Toda la plataforma, Institución específica
- Gráficos principales con métricas clave
- Opción de export: PDF, PNG, CSV
- Comparación con período anterior
- Actualización automática cada 5 minutos

### CA-02: Métricas de Usuarios
**Dado** que el admin visualiza analytics de usuarios
**Cuando** accede a la sección
**Entonces** debe ver:
- **Crecimiento**:
  - Gráfico de línea de registros diarios
  - Nuevos usuarios por período
  - Tasa de crecimiento (%)
  - Proyección de crecimiento
- **Engagement**:
  - Usuarios activos diarios (DAU)
  - Usuarios activos mensuales (MAU)
  - Ratio DAU/MAU (engagement)
  - Usuarios que retornan vs nuevos
- **Distribución**:
  - Por rol (pie chart)
  - Por institución (bar chart)
  - Por grado académico
  - Geográfica (mapa, si aplica)

### CA-03: Análisis de Uso
**Dado** que el admin analiza patrones de uso
**Cuando** visualiza analytics de uso
**Entonces** debe ver:
- **Sesiones**:
  - Total de sesiones por período
  - Duración promedio de sesión
  - Páginas vistas por sesión
  - Tasa de rebote
- **Horarios Pico**:
  - Mapa de calor de actividad (día/hora)
  - Horarios de mayor/menor uso
  - Días con más actividad
- **Dispositivos**:
  - Desktop vs Mobile vs Tablet
  - Sistemas operativos
  - Navegadores más usados
- **Páginas Más Visitadas**:
  - Top 10 páginas
  - Tiempo promedio por página
  - Tasa de salida por página

### CA-04: Analytics Académicos
**Dado** que el admin analiza rendimiento académico
**Cuando** visualiza métricas educativas
**Entonces** debe ver:
- **Rendimiento Global**:
  - Promedio general de plataforma
  - Tendencia temporal (mejorando/declinando)
  - Comparativa entre instituciones
- **Actividades**:
  - Total completadas por período
  - Tasa de completación promedio
  - Actividades más/menos completadas
  - Tiempo promedio por tipo de actividad
- **Mecánicas Educativas**:
  - Uso por tipo de mecánica
  - Tasa de éxito por mecánica
  - Preferencias de estudiantes
- **Contenido**:
  - Módulos más populares
  - Tasas de abandono por módulo
  - Contenido con mejor rendimiento

### CA-05: Economía y Transacciones
**Dado** que la plataforma tiene economía virtual
**Cuando** el admin visualiza analytics económicos
**Entonces** debe ver:
- **Cacao Coins**:
  - Total en circulación
  - Promedio por estudiante
  - Coins ganados vs gastados (flujo)
  - Inflación/deflación (tendencia)
- **Tienda**:
  - Productos más vendidos
  - Ingresos en Cacao por categoría
  - Tasa de conversión (visitas a compras)
  - Carritos abandonados
- **Power-Ups**:
  - Más usados
  - Efectividad (impacto en rendimiento)
  - Frecuencia de uso

### CA-06: Performance Técnico
**Dado** que el admin monitorea performance
**Cuando** visualiza métricas técnicas
**Entonces** debe ver:
- **Tiempos de Respuesta**:
  - Latencia promedio de APIs (ms)
  - P50, P95, P99 percentiles
  - Endpoints más lentos
  - Tendencia temporal
- **Errores**:
  - Tasa de error (%)
  - Tipos de errores más comunes
  - Endpoints con más errores
  - Gráfico de errores por día
- **Disponibilidad**:
  - Uptime total (%)
  - Incidentes en período
  - Tiempo de downtime
  - Tiempo de resolución promedio

### CA-07: Reportes Personalizados
**Dado** que el admin necesita reportes específicos
**Cuando** crea un reporte custom
**Entonces** puede:
- Seleccionar métricas a incluir
- Definir período de análisis
- Agregar filtros (institución, rol, etc.)
- Elegir visualizaciones (gráficos)
- Guardar como template reutilizable
- Programar generación automática (diaria, semanal, mensual)
- Envío automático por email a stakeholders
- Export en múltiples formatos

### CA-08: Comparativas y Benchmarks
**Dado** que existen múltiples instituciones
**Cuando** el admin compara performance
**Entonces** puede:
- Comparar hasta 5 instituciones lado a lado
- Métricas comparadas: Rendimiento, engagement, crecimiento
- Identificar best performers
- Análisis de brechas (gap analysis)
- Recomendaciones de mejora

### CA-09: Predicciones y Tendencias
**Dado** que hay datos históricos
**Cuando** el admin visualiza predicciones
**Entonces** debe ver:
- Proyección de crecimiento de usuarios
- Predicción de carga del sistema
- Tendencias de rendimiento académico
- Alertas de anomalías detectadas
- Nivel de confianza de predicciones

### CA-10: Export y Sharing
**Dado** que el admin genera reportes
**Cuando** exporta o comparte
**Entonces** puede:
- Export a PDF (visual, para presentaciones)
- Export a Excel/CSV (datos, para análisis)
- Generar link público con permisos limitados
- Enviar por email a lista de contactos
- Integración con BI tools (Tableau, Power BI)
- API para extraer datos programáticamente

---

## Notas Técnicas

### Frontend Components
```
src/pages/admin/analytics/
├── AnalyticsPage.tsx
├── UserMetrics.tsx
├── UsageAnalytics.tsx
├── AcademicAnalytics.tsx
├── EconomyAnalytics.tsx
├── PerformanceMetrics.tsx
├── CustomReports.tsx
└── ExportTools.tsx
```

### TypeScript Interfaces
```typescript
interface PlatformAnalytics {
  period: DateRange;
  users: UserMetrics;
  usage: UsageMetrics;
  academic: AcademicMetrics;
  economy: EconomyMetrics;
  performance: PerformanceMetrics;
}

interface UserMetrics {
  total: number;
  newUsers: number;
  activeUsers: {
    daily: number;
    weekly: number;
    monthly: number;
  };
  growthRate: number;
  churnRate: number;
  engagement: number;        // DAU/MAU ratio
}

interface UsageMetrics {
  totalSessions: number;
  avgSessionDuration: number;
  pageViewsPerSession: number;
  bounceRate: number;
  deviceBreakdown: {
    desktop: number;
    mobile: number;
    tablet: number;
  };
  peakHours: HeatmapData;
}

interface CustomReport {
  id: string;
  name: string;
  metrics: string[];
  filters: ReportFilter[];
  schedule?: ReportSchedule;
  recipients?: string[];
}
```

### Backend API Endpoints
```typescript
// GET /api/admin/analytics/users?period=30d
// GET /api/admin/analytics/usage?period=7d
// GET /api/admin/analytics/academic?period=1m
// GET /api/admin/analytics/economy?period=30d
// GET /api/admin/analytics/performance?period=24h
// POST /api/admin/analytics/custom-report
// GET /api/admin/analytics/reports/:reportId
// POST /api/admin/analytics/export
```

### Data Aggregation
```sql
-- Pre-aggregated analytics tables for performance
CREATE TABLE analytics_daily_summary (
  date DATE PRIMARY KEY,
  total_users INTEGER,
  active_users INTEGER,
  new_users INTEGER,
  total_sessions INTEGER,
  avg_session_duration INTEGER,
  activities_completed INTEGER,
  average_score DECIMAL(5,2),
  cacao_earned BIGINT,
  cacao_spent BIGINT,
  error_rate DECIMAL(5,4),
  avg_latency INTEGER,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Materialized view refreshed hourly
CREATE MATERIALIZED VIEW analytics_realtime AS
SELECT
  COUNT(DISTINCT user_id) as concurrent_users,
  COUNT(*) as active_sessions,
  AVG(EXTRACT(EPOCH FROM (NOW() - started_at))) as avg_session_age
FROM user_sessions
WHERE ended_at IS NULL;
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Página de analytics implementada
- [ ] Gráficos interactivos (Recharts/Chart.js)
- [ ] Métricas de usuarios
- [ ] Analytics de uso
- [ ] Analytics académicos
- [ ] Analytics económicos
- [ ] Performance metrics
- [ ] Reportes personalizados
- [ ] Sistema de export
- [ ] Diseño responsive

### Backend
- [ ] API endpoints de analytics
- [ ] Agregación de datos
- [ ] Queries optimizadas
- [ ] Caching de métricas
- [ ] Generación de reportes PDF/Excel
- [ ] Sistema de programación de reportes

### Testing
- [ ] Tests unitarios
- [ ] Tests de integración
- [ ] Tests de performance (queries)

### Documentación
- [ ] API documentation
- [ ] Guía de interpretación de métricas
- [ ] Manual de reportes personalizados

---

## Dependencias

### Depende de
- **US-005-13**: AdminDashboardPage - Navegación
- Datos de todas las funcionalidades de la plataforma

---

## Estimación Detallada (3 SP = 0.5 días)

| Tarea | Horas |
|-------|-------|
| Diseño UX/UI | 4h |
| Componentes de gráficos | 8h |
| API de analytics | 8h |
| Agregación de datos | 6h |
| Sistema de export | 4h |
| Testing | 4h |
| **TOTAL** | **34h** |

---

## Tags

#admin-interface #analytics #metrics #reports #data-visualization #business-intelligence #pending #phase4

---

**Creado**: 2025-10-28
**Estado**: Pendiente
**Versión**: 1.0
