# Sistema de Métricas y Seguimiento - Proyecto Gamilit

## Propósito

Este directorio contiene la documentación completa del sistema de métricas y seguimiento del progreso del proyecto Gamilit. El objetivo es proporcionar visibilidad en tiempo real sobre el estado del proyecto, identificar desviaciones tempranamente y facilitar la toma de decisiones basada en datos.

## Estructura de Documentación

### 1. KPIs del Proyecto (`kpis-proyecto.md`)
Define los indicadores clave de rendimiento (KPIs) que medimos para evaluar el éxito del proyecto:
- **KPIs Técnicos**: Rendimiento, calidad de código, seguridad
- **KPIs de Negocio**: Adopción, engagement, retención de usuarios
- **KPIs de Desarrollo**: Velocidad, burndown, calidad de entrega

**Cómo leer**: Cada KPI incluye su definición, fórmula de cálculo, meta objetivo, frecuencia de medición y umbrales de alerta.

### 2. Avance Actual (`avance-actual.md`)
Snapshot del estado actual del proyecto con desglose por EPIC:
- Porcentaje de completitud general
- Story Points ejecutados vs. planificados
- Estado detallado por EPIC
- Bloqueadores y riesgos actuales
- Próximas prioridades

**Cómo leer**: Consultar semanalmente para entender el progreso y ajustar el plan según sea necesario.

### 3. Gráfica de Burndown (`burndown.md`)
Visualización del progreso del proyecto a través del tiempo:
- Línea ideal de burndown
- Progreso real acumulado
- Velocidad por sprint
- Fecha proyectada de completitud
- Indicadores de riesgo

**Cómo leer**: Comparar la línea real vs. ideal. Si la línea real está por encima de la ideal, hay retraso.

### 4. Seguimiento Presupuestario (`presupuesto.md`)
Control detallado del presupuesto del proyecto:
- Presupuesto total y por EPIC
- Gasto actual vs. planificado
- Proyección de costos
- Análisis de variación (burn rate)
- Reserva de contingencia

**Cómo leer**: Revisar quincenalmente para asegurar que el proyecto se mantiene dentro del presupuesto.

## Frecuencia de Actualización

| Documento | Frecuencia | Responsable | Día de Actualización |
|-----------|-----------|-------------|---------------------|
| `kpis-proyecto.md` | Mensual | Tech Lead | Último viernes del mes |
| `avance-actual.md` | Semanal | Scrum Master | Viernes (fin de sprint) |
| `burndown.md` | Semanal | Scrum Master | Viernes (fin de sprint) |
| `presupuesto.md` | Quincenal | Project Manager | 1ro y 15 de cada mes |

## Roles y Responsabilidades

### Tech Lead
- Definir y actualizar KPIs técnicos
- Revisar métricas de calidad y rendimiento
- Proponer mejoras en base a métricas técnicas

### Scrum Master
- Actualizar avance semanal por EPIC
- Mantener gráfica de burndown actualizada
- Identificar y documentar bloqueadores
- Calcular velocidad del equipo

### Project Manager
- Supervisión general de todas las métricas
- Actualización de presupuesto
- Reportar a stakeholders
- Gestionar desviaciones y planes de mitigación

### Product Owner
- Revisar progreso vs. roadmap
- Priorizar backlog en base a métricas
- Validar que KPIs de negocio se cumplan

## Umbrales de Alerta

### Nivel Verde (Óptimo)
- Progreso ≥95% de lo planificado
- Presupuesto ±5% de lo proyectado
- Velocidad estable (variación <10%)
- 0 bloqueadores críticos

### Nivel Amarillo (Atención)
- Progreso 85-94% de lo planificado
- Presupuesto ±5-15% de lo proyectado
- Velocidad variable (variación 10-20%)
- 1-2 bloqueadores medianos
- **Acción**: Reunión de sincronización con equipo

### Nivel Rojo (Crítico)
- Progreso <85% de lo planificado
- Presupuesto >15% sobre proyección
- Velocidad inconsistente (variación >20%)
- 1+ bloqueadores críticos
- **Acción**: Escalamiento inmediato a stakeholders

## Proceso de Escalamiento

1. **Detección de Desviación**
   - Responsable identifica métrica fuera de umbral
   - Documenta en archivo correspondiente

2. **Análisis de Causa Raíz**
   - Equipo analiza causas en daily/retrospectiva
   - Documentar hallazgos en sección de riesgos

3. **Plan de Acción**
   - Definir acciones correctivas específicas
   - Asignar responsables y fechas
   - Documentar en `avance-actual.md`

4. **Seguimiento**
   - Monitorear evolución de métricas semanalmente
   - Ajustar plan si es necesario
   - Comunicar progreso a stakeholders

## Herramientas de Visualización

### Recomendadas
- **Jira/Linear**: Seguimiento de sprints y burndown
- **Google Sheets**: Dashboards personalizados
- **Grafana**: Métricas técnicas en tiempo real
- **Notion/Confluence**: Documentación viva

### Dashboards Sugeridos
1. **Dashboard Ejecutivo** (semanal)
   - Progreso general (%)
   - Burndown vs. ideal
   - Presupuesto gastado vs. planificado
   - Top 3 riesgos

2. **Dashboard Técnico** (diario)
   - Cobertura de tests
   - Performance (page load, API response)
   - Vulnerabilidades de seguridad
   - Deuda técnica

3. **Dashboard de Producto** (semanal)
   - Features completadas
   - User stories cerradas
   - Feedback de usuarios
   - Métricas de adopción

## Mejora Continua

### Retrospectivas de Métricas (Mensual)
- Revisar efectividad de KPIs actuales
- Proponer nuevos KPIs si es necesario
- Eliminar métricas que no aportan valor
- Ajustar umbrales en base a datos históricos

### Criterios para Nuevos KPIs
- Debe ser accionable (puede influir decisiones)
- Debe ser medible objetivamente
- Debe alinearse con objetivos del proyecto
- Debe ser costeable de mantener

## Referencias

- [Plan del Proyecto](../plan-proyecto.md)
- [Roadmap](../roadmap.md)
- [Estimación de Presupuesto](../estimacion-presupuesto.md)
- [Gestión de Riesgos](../riesgos/)

## Contacto

Para preguntas sobre métricas o reportes:
- **Métricas Técnicas**: Tech Lead
- **Métricas de Desarrollo**: Scrum Master
- **Métricas de Presupuesto**: Project Manager
- **Métricas de Producto**: Product Owner

---

**Última actualización**: 2025-10-28
**Versión**: 1.0
