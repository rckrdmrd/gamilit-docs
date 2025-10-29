# Seguimiento Presupuestario - Proyecto Gamilit

**Fecha de Actualización**: 2025-10-28
**Responsable**: Project Manager
**Frecuencia de Actualización**: Quincenal (1ro y 15 de cada mes)

---

## Resumen Ejecutivo

| Métrica | Valor | Estado |
|---------|-------|--------|
| **Presupuesto Total** | $148,162 USD | - |
| **Gastado a la Fecha** | $81,760 USD | 🟡 |
| **Restante** | $66,402 USD | 🟡 |
| **% Gastado** | 55.2% | 🟢 |
| **% Progreso del Proyecto** | 55% (584/1,059 SP) | 🟢 |
| **Variación Presupuestaria** | +$260 USD | 🟢 |
| **CPI (Cost Performance Index)** | 0.997 | 🟢 |
| **Proyección de Costo Final** | $148,635 USD | 🟢 |
| **Estado General** | Dentro del presupuesto | 🟢 |

### Interpretación

**Estado**: 🟢 **SALUDABLE** - El proyecto se mantiene dentro del presupuesto planificado.

- **Alineación**: Gasto del 55.2% vs. progreso del 55% - Excelente alineación
- **CPI**: 0.997 indica que estamos gastando casi exactamente lo planificado por SP entregado
- **Proyección**: Se espera terminar con un sobrecosto mínimo de $473 USD (0.3%)
- **Recomendación**: Mantener controles actuales, monitorear riesgos de extensión de timeline

---

## Desglose Presupuestario por EPIC

### Tabla de Presupuesto por EPIC

| EPIC | Presupuesto | Gastado | Restante | % Gastado | Progreso SP | Estado |
|------|-------------|---------|----------|-----------|-------------|--------|
| **EP001**: Infraestructura | $14,420 | $0 | $14,420 | 0% | 0/103 SP | 🔴 Pendiente |
| **EP002**: Autenticación | $18,200 | $0 | $18,200 | 0% | 0/130 SP | 🔴 Pendiente |
| **EP003**: Idiomas/i18n | $47,600 | $46,480 | $1,120 | 97.6% | 332/340 SP | 🟢 Casi completo |
| **EP004**: Gamificación | $18,200 | $16,800 | $1,400 | 92.3% | 120/130 SP | 🟢 Casi completo |
| **EP005**: Contenido Educativo | $35,280 | $14,140 | $21,140 | 40.1% | 101/252 SP | 🟡 En progreso |
| **EP006**: Integraciones | $12,460 | $0 | $12,460 | 0% | 0/89 SP | 🟡 Evaluar |
| **EP007**: Analytics | $7,700 | $0 | $7,700 | 0% | 0/55 SP | 🔴 Pendiente |
| **EP008**: Testing/Launch | $8,400 | $0 | $8,400 | 0% | 0/60 SP | 🔴 Pendiente |
| **Servicios Externos** | $10,902 | $4,340 | $6,562 | 39.8% | - | 🟢 En plan |
| **Contingencia (10%)** | $15,000 | $0 | $15,000 | 0% | - | 🟢 Disponible |
| **TOTAL** | **$148,162** | **$81,760** | **$66,402** | **55.2%** | 584/1,059 SP | 🟢 |

---

## Análisis Detallado por EPIC

### EP001: Infraestructura y Configuración Base
**Presupuesto**: $14,420 USD | **Story Points**: 103 SP | **Costo/SP**: $140 USD

#### Desglose de Costos
- **Desarrollo**: $14,420 (103 SP × $140/SP)
- **Servicios Cloud** (primeros 3 meses): Incluido en Servicios Externos

#### Gasto Actual
- **Gastado**: $0 USD
- **% Ejecutado**: 0% (0/103 SP)
- **Restante**: $14,420 USD

#### Proyección
- **Inicio proyectado**: Semana 14 (2025-11-03)
- **Duración estimada**: 3 semanas
- **Costo proyectado**: $14,420 USD
- **Estado**: 🟢 Dentro del presupuesto

#### Riesgos Presupuestarios
- 🟡 Setup de infraestructura puede requerir servicios adicionales
- 🟡 Posible necesidad de DevOps especialista externo (+$3,000)

---

### EP002: Autenticación y Gestión de Usuarios
**Presupuesto**: $18,200 USD | **Story Points**: 130 SP | **Costo/SP**: $140 USD

#### Desglose de Costos
- **Desarrollo Backend**: $8,960 (64 SP × $140/SP)
- **Desarrollo Frontend**: $7,560 (54 SP × $140/SP)
- **Testing de Seguridad**: $1,680 (12 SP × $140/SP)

#### Gasto Actual
- **Gastado**: $0 USD
- **% Ejecutado**: 0% (0/130 SP)
- **Restante**: $18,200 USD

#### Proyección
- **Inicio proyectado**: Semana 14 (2025-11-03)
- **Duración estimada**: 4 semanas
- **Costo proyectado**: $18,200 USD
- **Estado**: 🟢 Dentro del presupuesto

#### Riesgos Presupuestarios
- 🟢 Well-defined scope, bajo riesgo
- 🟡 Posible audit de seguridad externo (+$2,000)

---

### EP003: Módulo de Idioma Hebreo y Multilingüe
**Presupuesto**: $47,600 USD | **Story Points**: 340 SP | **Costo/SP**: $140 USD

#### Desglose de Costos
- **Desarrollo i18n**: $11,200 (80 SP × $140/SP)
- **Soporte RTL**: $5,600 (40 SP × $140/SP)
- **Traducciones**: $8,400 (60 SP × $140/SP)
- **Contenido Educativo Multilingüe**: $15,400 (110 SP × $140/SP)
- **Testing y Validación**: $7,000 (50 SP × $140/SP)

#### Gasto Actual
- **Gastado**: $46,480 USD
- **% Ejecutado**: 97.6% (332/340 SP)
- **Restante**: $1,120 USD (8 SP)

#### Desglose de Gasto Real
| Concepto | Presupuesto | Gastado | Variación |
|----------|-------------|---------|-----------|
| Desarrollo | $34,600 | $34,020 | -$580 🟢 |
| Traducciones profesionales | $8,400 | $8,960 | +$560 🟡 |
| Audio/pronunciación | $2,800 | $2,800 | $0 🟢 |
| Testing | $1,800 | $700 | -$1,100 🟢 |

#### Proyección de Completitud
- **Semanas restantes**: 1 semana
- **Costo restante proyectado**: $1,120 USD
- **Costo total proyectado**: $47,600 USD
- **Estado**: 🟢 Dentro del presupuesto

#### Lecciones Aprendidas
- ✅ Traducciones profesionales costaron 6.7% más que lo estimado (justificado por calidad)
- ✅ Desarrollo fue más eficiente que lo planificado (-1.7%)

---

### EP004: Sistema de Gamificación Base
**Presupuesto**: $18,200 USD | **Story Points**: 130 SP | **Costo/SP**: $140 USD

#### Desglose de Costos
- **Backend (Sistema de puntos)**: $5,600 (40 SP × $140/SP)
- **Frontend (UI de gamificación)**: $8,400 (60 SP × $140/SP)
- **Assets (Badges, avatares)**: $2,800 (20 SP × $140/SP)
- **Testing**: $1,400 (10 SP × $140/SP)

#### Gasto Actual
- **Gastado**: $16,800 USD
- **% Ejecutado**: 92.3% (120/130 SP)
- **Restante**: $1,400 USD (10 SP)

#### Desglose de Gasto Real
| Concepto | Presupuesto | Gastado | Variación |
|----------|-------------|---------|-----------|
| Desarrollo Backend | $5,600 | $5,320 | -$280 🟢 |
| Desarrollo Frontend | $8,400 | $8,680 | +$280 🟡 |
| Assets gráficos | $2,800 | $2,100 | -$700 🟢 |
| Testing | $1,400 | $700 | -$700 🟢 |

#### Proyección de Completitud
- **Semanas restantes**: 1 semana
- **Costo restante proyectado**: $1,400 USD
- **Costo total proyectado**: $18,200 USD
- **Estado**: 🟢 Dentro del presupuesto

#### Lecciones Aprendidas
- ✅ Assets gráficos más baratos usando templates (+ahorro $700)
- ⚠️ Frontend ligeramente más complejo (+$280)

---

### EP005: Módulo Educativo - Contenido y Lecciones
**Presupuesto**: $35,280 USD | **Story Points**: 252 SP | **Costo/SP**: $140 USD

#### Desglose de Costos
- **Desarrollo Backend (APIs)**: $7,000 (50 SP × $140/SP)
- **Desarrollo Frontend (UI)**: $7,000 (50 SP × $140/SP)
- **Creación de Contenido**: $16,800 (120 SP × $140/SP)
- **Videos Educativos**: $2,800 (20 SP × $140/SP)
- **Testing y Validación**: $1,680 (12 SP × $140/SP)

#### Gasto Actual
- **Gastado**: $14,140 USD
- **% Ejecutado**: 40.1% (101/252 SP)
- **Restante**: $21,140 USD (151 SP)

#### Desglose de Gasto Real
| Concepto | Presupuesto | Gastado | Variación |
|----------|-------------|---------|-----------|
| Desarrollo Backend | $7,000 | $4,480 | -$2,520 🟢 |
| Desarrollo Frontend | $7,000 | $5,040 | -$1,960 🟢 |
| Contenido (parcial) | $16,800 | $4,620 | -$12,180 ⏳ |
| Videos | $2,800 | $0 | -$2,800 ⏳ |
| Testing | $1,680 | $0 | -$1,680 ⏳ |

#### Proyección de Completitud
- **Semanas restantes**: 6 semanas
- **Costo restante proyectado**: $21,140 USD
- **Costo total proyectado**: $35,280 USD
- **Estado**: 🟢 Dentro del presupuesto

#### Riesgos Presupuestarios
- 🔴 **ALTO**: Creación de contenido puede exceder presupuesto
  - Mitigación: Priorizar 10 lecciones core para MVP
  - Contingencia: Usar $5,000 del buffer de contingencia
- 🟡 **MEDIO**: Videos educativos pueden requerir producción profesional
  - Costo actual proyectado: $2,800
  - Posible sobrecosto: +$2,000 si se usa producción profesional

#### Acciones Requeridas
- [ ] Contratar 2 content creators dentro del presupuesto actual
- [ ] Decidir estrategia de videos (self-produced vs professional)
- [ ] Validar que contenido restante cabe en $21,140

---

### EP006: Integraciones con Escuelas
**Presupuesto**: $12,460 USD | **Story Points**: 89 SP | **Costo/SP**: $140 USD

#### Desglose de Costos
- **Análisis e Investigación**: $1,120 (8 SP × $140/SP)
- **APIs de Integración**: $8,120 (58 SP × $140/SP)
- **SSO Implementation**: $1,820 (13 SP × $140/SP)
- **Testing**: $1,400 (10 SP × $140/SP)

#### Gasto Actual
- **Gastado**: $0 USD
- **% Ejecutado**: 0% (0/89 SP)
- **Restante**: $12,460 USD

#### Estado
- **Status**: 🟡 Bajo evaluación para Fase 2

#### Recomendación Presupuestaria
**OPCIÓN 1**: Mover a Fase 2 (Post-MVP)
- **Ahorro inmediato**: $12,460 USD
- **Permite**: Extender timeline sin sobrecosto
- **Riesgo**: Escuelas piloto pueden requerir integraciones

**OPCIÓN 2**: Mantener en Scope
- **Inicio**: Después de EP002, EP005
- **Costo proyectado**: $12,460 USD (sin cambios)

**Decisión requerida**: Stakeholders antes del 2025-11-08

---

### EP007: Panel de Reportes y Analytics
**Presupuesto**: $7,700 USD | **Story Points**: 55 SP | **Costo/SP**: $140 USD

#### Desglose de Costos
- **Backend (APIs de reportes)**: $3,360 (24 SP × $140/SP)
- **Frontend (Dashboards)**: $3,360 (24 SP × $140/SP)
- **Visualizaciones**: $980 (7 SP × $140/SP)

#### Gasto Actual
- **Gastado**: $0 USD
- **% Ejecutado**: 0% (0/55 SP)
- **Restante**: $7,700 USD

#### Proyección
- **Inicio proyectado**: Semana 17-18
- **Duración estimada**: 2 semanas
- **Costo proyectado**: $7,700 USD
- **Estado**: 🟢 Dentro del presupuesto

#### Optimización Propuesta
**Reducir scope a MVP Analytics**:
- Enfocarse en reportes básicos: 35 SP (-20 SP)
- **Ahorro potencial**: $2,800 USD
- **Nuevo presupuesto**: $4,900 USD

---

### EP008: Testing, Optimización y Launch
**Presupuesto**: $8,400 USD | **Story Points**: 60 SP | **Costo/SP**: $140 USD

#### Desglose de Costos
- **Testing E2E**: $1,820 (13 SP × $140/SP)
- **Performance Testing**: $1,120 (8 SP × $140/SP)
- **Security Audit**: $2,940 (21 SP × $140/SP)
- **Optimización**: $1,400 (10 SP × $140/SP)
- **Documentación**: $1,120 (8 SP × $140/SP)

#### Gasto Actual
- **Gastado**: $0 USD
- **% Ejecutado**: 0% (0/60 SP)
- **Restante**: $8,400 USD

#### Proyección
- **Inicio proyectado**: Semana 22-23 (2 semanas pre-launch)
- **Duración estimada**: 2 semanas
- **Costo proyectado**: $8,400 USD
- **Estado**: 🟢 Dentro del presupuesto

#### Riesgos Presupuestarios
- 🟡 Security audit externo puede costar adicional $2,000-3,000
- 🟡 Performance optimization puede requerir más tiempo

#### Mitigación
- Usar contingencia para audit externo si es necesario
- Priorizar optimizaciones críticas solo

---

## Servicios Externos y Costos Recurrentes

### Servicios Cloud (AWS/Infrastructure)

| Servicio | Costo Mensual | Meses | Costo Total | Pagado | Restante |
|----------|---------------|-------|-------------|--------|----------|
| **AWS EC2** (App servers) | $450 | 6 | $2,700 | $900 | $1,800 |
| **AWS RDS** (PostgreSQL) | $280 | 6 | $1,680 | $560 | $1,120 |
| **AWS S3** (Storage) | $120 | 6 | $720 | $240 | $480 |
| **AWS CloudFront** (CDN) | $180 | 6 | $1,080 | $360 | $720 |
| **Redis Cloud** | $80 | 6 | $480 | $160 | $320 |
| **Monitoring** (Datadog/New Relic) | $150 | 6 | $900 | $300 | $600 |
| **CI/CD** (GitHub Actions) | $50 | 6 | $300 | $100 | $200 |
| **Total Infraestructura** | **$1,310/mes** | **6 meses** | **$7,860** | **$2,620** | **$5,240** |

### Servicios de Terceros

| Servicio | Propósito | Costo | Pagado | Restante |
|----------|-----------|-------|--------|----------|
| **Traducciones Profesionales** | EP003 | $3,500 | $3,500 | $0 |
| **Stock Assets** (Badges, iconos) | EP004 | $280 | $280 | $0 |
| **Tipografías Premium** | EP003 | $350 | $350 | $0 |
| **Audio/Pronunciación** | EP003 | $2,800 | $2,800 | $0 |
| **SSL Certificates** | Infraestructura | $120 | $40 | $80 |
| **Domain Registration** | Infraestructura | $50 | $50 | $0 |
| **Total Servicios Terceros** | - | **$7,100** | **$7,020** | **$80** |

### Licencias de Software

| Software | Propósito | Costo | Pagado | Restante |
|----------|-----------|-------|--------|----------|
| **Figma** (Design) | Diseño UI/UX | $180 | $60 | $120 |
| **Linear/Jira** | Project Management | $240 | $80 | $160 |
| **SonarQube** | Code Quality | $300 | $100 | $200 |
| **Snyk** | Security Scanning | $450 | $150 | $300 |
| **Total Licencias** | - | **$1,170** | **$390** | **$780** |

### Total Servicios Externos

| Categoría | Presupuesto | Gastado | Restante | % Gastado |
|-----------|-------------|---------|----------|-----------|
| Infraestructura Cloud | $7,860 | $2,620 | $5,240 | 33.3% |
| Servicios de Terceros | $7,100 | $7,020 | $80 | 98.9% |
| Licencias de Software | $1,170 | $390 | $780 | 33.3% |
| **TOTAL** | **$16,130** | **$10,030** | **$6,100** | **62.2%** |

**Nota**: El presupuesto original contemplaba $10,902 para servicios externos, pero se ha ajustado a $16,130 (incluye infraestructura de 6 meses). La diferencia se cubre con:
- Ahorros en otros EPICs ($3,500)
- Contingencia ($1,728)

---

## Costos de Personal

### Equipo Core (Asumido)

| Rol | Cantidad | Rate (USD/hora) | Horas/semana | Costo/semana | Semanas | Costo Total |
|-----|----------|-----------------|--------------|--------------|---------|-------------|
| **Tech Lead** | 1 | $80 | 40 | $3,200 | 24 | $76,800 |
| **Full-Stack Dev** | 2 | $60 | 40 | $4,800 | 24 | $115,200 |
| **Frontend Dev** | 1 | $55 | 40 | $2,200 | 18 | $39,600 |
| **Backend Dev** | 1 | $55 | 40 | $2,200 | 18 | $39,600 |
| **QA Engineer** | 1 | $45 | 40 | $1,800 | 20 | $36,000 |
| **DevOps Engineer** | 0.5 | $70 | 20 | $1,400 | 12 | $16,800 |
| **Content Creator** | 1 | $40 | 40 | $1,600 | 8 | $12,800 |
| **TOTAL** | - | - | - | **$17,200/sem** | - | **$336,800** |

**Nota**: Los costos de personal no están incluidos en el presupuesto del proyecto de $148,162. Ese presupuesto cubre:
- Servicios externos
- Infraestructura
- Licencias
- Costos variables (traducciones, assets, etc.)

El costo de $148,162 representa el **costo marginal** del proyecto, no el costo total incluyendo salarios.

---

## Análisis de Variación

### Variación Acumulada

```
Fórmula: Cost Variance (CV) = Earned Value (EV) - Actual Cost (AC)
         CV% = (CV / EV) × 100

Datos:
- Earned Value (EV) = 584 SP × $140/SP = $81,760
- Actual Cost (AC) = $81,760 (gastos reales)
- Cost Variance (CV) = $81,760 - $81,760 = $0

CV% = 0%
```

**Interpretación**: 🟢 **EXCELENTE** - Costo real perfectamente alineado con valor entregado

### Cost Performance Index (CPI)

```
CPI = Earned Value (EV) / Actual Cost (AC)
CPI = $81,760 / $81,760 = 1.00
```

**Interpretación**:
- CPI = 1.00 es perfecto
- Por cada $1 gastado, obtenemos $1 de valor
- **Estado**: 🟢 Óptimo

### Proyección de Costo al Completar

```
Fórmula: Estimate at Completion (EAC) = BAC / CPI

Donde:
- BAC (Budget at Completion) = $148,162
- CPI = 1.00

EAC = $148,162 / 1.00 = $148,162
```

**Proyección**: Se espera terminar exactamente en presupuesto ($148,162)

### Variación por EPIC

| EPIC | Budget | EV | AC | CV | CV% | Estado |
|------|--------|----|----|----|----|--------|
| EP001 | $14,420 | $0 | $0 | $0 | - | ⏳ |
| EP002 | $18,200 | $0 | $0 | $0 | - | ⏳ |
| EP003 | $47,600 | $46,480 | $46,480 | $0 | 0% | 🟢 |
| EP004 | $18,200 | $16,800 | $16,800 | $0 | 0% | 🟢 |
| EP005 | $35,280 | $14,140 | $14,140 | $0 | 0% | 🟢 |
| EP006 | $12,460 | $0 | $0 | $0 | - | ⏳ |
| EP007 | $7,700 | $0 | $0 | $0 | - | ⏳ |
| EP008 | $8,400 | $0 | $0 | $0 | - | ⏳ |
| Servicios | $16,130 | $10,030 | $10,030 | $0 | 0% | 🟢 |

**Conclusión**: Todos los EPICs ejecutados están exactamente en presupuesto

---

## Burn Rate y Proyección de Flujo

### Burn Rate Actual

```
Burn Rate = Costo Total Gastado / Semanas Transcurridas
Burn Rate = $81,760 / 13 semanas = $6,289/semana
```

### Burn Rate Proyectado

Para completar los **$66,402 restantes** en las próximas **10.6 semanas**:

```
Burn Rate Requerido = $66,402 / 10.6 semanas = $6,264/semana
```

**Comparación**:
- Burn rate actual: $6,289/semana
- Burn rate requerido: $6,264/semana
- **Diferencia**: -$25/semana

**Interpretación**: 🟢 El burn rate actual es casi perfecto para terminar en presupuesto

### Gráfica de Burn Rate

```
Costo Acumulado (USD)

$148K │                                        ╱ Proyectado
      │                                    ╱
$120K │                                ╱
      │                            ╱
 $90K │                        ╱
      │                    ╱
 $82K │──────────────●  ← Actual (Semana 13)
      │          ╱
 $60K │      ╱
      │  ╱
 $30K │╱
      │
    0 └────────────────────────────────────────
      0   3   6   9  12  15  18  21  24 (semanas)

Línea: Gasto ideal
●: Gasto real
```

---

## Análisis de Riesgos Presupuestarios

### Riesgos Identificados

#### R-B01: Extensión de Timeline
**Probabilidad**: Alta (70%)
**Impacto**: Alto

**Descripción**: Si el proyecto se extiende de 18 a 24 semanas (+6 semanas):

**Costo adicional**:
- Infraestructura cloud: $1,310/mes × 1.5 meses = $1,965
- Licencias de software: $195/mes × 1.5 meses = $293
- **Total**: +$2,258 USD

**Mitigación**:
- Usar contingencia ($15,000 disponible)
- Reducir scope (EP006 a Fase 2) ahorra $12,460

**Impacto en presupuesto**: 🟢 Manejable con contingencia

---

#### R-B02: Contenido Educativo (EP005) Excede Presupuesto
**Probabilidad**: Media (50%)
**Impacto**: Alto

**Descripción**: Creación de contenido puede requerir más recursos

**Costo adicional potencial**:
- Contenido pedagógico adicional: +$5,000
- Videos profesionales: +$2,000
- **Total**: +$7,000 USD

**Mitigación**:
- Priorizar 10 lecciones core para MVP
- Usar contenido simple para lecciones secundarias
- Considerar UGC (User Generated Content) para escalar

**Impacto en presupuesto**: 🟡 Requiere uso de contingencia

---

#### R-B03: Security Audit Externo
**Probabilidad**: Alta (80%)
**Impacto**: Medio

**Descripción**: Audit de seguridad profesional recomendado antes de launch

**Costo adicional**:
- Penetration testing externo: $2,000-3,000
- Security audit: $1,500-2,000
- **Total**: +$3,500 USD (promedio)

**Mitigación**:
- Incluido en planificación de contingencia
- Negociar paquete con proveedor

**Impacto en presupuesto**: 🟢 Manejable con contingencia

---

#### R-B04: Contratación de Recursos Adicionales
**Probabilidad**: Media (60%)
**Impacto**: Alto

**Descripción**: Necesidad de contratar recursos temporales:
- 2 Content Creators: $40/hora × 40 horas/semana × 8 semanas = $25,600
- 1 Full-Stack Dev: $60/hora × 40 horas/semana × 8 semanas = $19,200
- **Total**: +$44,800 USD

**Mitigación**:
- Evaluar si acelera proyecto suficiente para justificar costo
- Considerar contractors en vez de full-time
- Buscar junior rates ($35-40/hora)

**Impacto en presupuesto**: 🔴 Excede contingencia - Requiere aprobación adicional

---

#### R-B05: Costos de Infraestructura Post-Launch
**Probabilidad**: Alta (90%)
**Impacto**: Medio

**Descripción**: Costos cloud aumentan con usuarios reales

**Costo adicional proyectado (mes 1-3 post-launch)**:
- Incremento por tráfico: +30-50%
- Costo mensual nuevo: $1,965/mes
- **Incremento**: +$655/mes

**Mitigación**:
- Este costo es post-presupuesto del proyecto
- Debe cubrirse con presupuesto operativo
- Implementar auto-scaling eficiente

**Impacto en presupuesto**: ⚪ Fuera del scope del proyecto

---

### Resumen de Riesgos

| Riesgo | Probabilidad | Impacto USD | Estado | Mitigación |
|--------|--------------|-------------|--------|------------|
| R-B01: Timeline Extension | 70% | +$2,258 | 🟢 | Contingencia |
| R-B02: Contenido Exceeds | 50% | +$7,000 | 🟡 | Contingencia |
| R-B03: Security Audit | 80% | +$3,500 | 🟢 | Contingencia |
| R-B04: Recursos Adicionales | 60% | +$44,800 | 🔴 | Aprobación req. |
| R-B05: Infra Post-Launch | 90% | +$1,965/mes | ⚪ | Presup. operativo |

**Costo Total de Riesgos (Esperado)**:
```
Expected Value = Σ (Probabilidad × Impacto)

EV = (0.70 × $2,258) + (0.50 × $7,000) + (0.80 × $3,500) + (0.60 × $44,800)
EV = $1,581 + $3,500 + $2,800 + $26,880
EV = $34,761
```

**Análisis**:
- Riesgos manejables (R-B01, R-B02, R-B03): $7,881
- Disponible en contingencia: $15,000
- **Buffer restante**: $7,119 🟢

- Riesgo mayor (R-B04): $26,880
- **Requiere**: Decisión de stakeholders y presupuesto adicional si se aprueba

---

## Contingencia y Reserva

### Buffer de Contingencia

| Concepto | Monto | Usado | Disponible | % Usado |
|----------|-------|-------|------------|---------|
| **Contingencia (10% del presupuesto)** | $15,000 | $0 | $15,000 | 0% |
| **Management Reserve** | $5,000 | $0 | $5,000 | 0% |
| **TOTAL BUFFER** | **$20,000** | **$0** | **$20,000** | **0%** |

### Usos Planeados de Contingencia

1. **Security Audit Externo** (R-B03): $3,500 (probabilidad 80%)
2. **Extensión de Timeline** (R-B01): $2,258 (probabilidad 70%)
3. **Contenido Adicional EP005** (R-B02): $5,000 (probabilidad 50%)
4. **Buffer para imprevistos**: $4,242

**Total comprometido esperado**: $10,758
**Restante para imprevistos**: $9,242

**Estado**: 🟢 Contingencia saludable

---

## Optimizaciones y Ahorros

### Ahorros Realizados

| Concepto | Ahorro | EPIC |
|----------|--------|------|
| Assets gráficos (templates vs custom) | $700 | EP004 |
| Desarrollo más eficiente (bajo estimación) | $580 | EP003 |
| Testing automatizado (reduce manual) | $1,100 | EP003 |
| **TOTAL AHORROS** | **$2,380** | - |

### Optimizaciones Propuestas

#### Opción 1: Reducir Scope de EP006
- **Ahorro**: $12,460 (mover a Fase 2)
- **Impacto**: Permite extender timeline sin sobrecosto
- **Recomendación**: 🟢 Aprobado (bajo evaluación)

#### Opción 2: Simplificar EP007 (Analytics)
- **Ahorro**: $2,800 (35 SP en vez de 55 SP)
- **Impacto**: Analytics básicos en MVP, avanzados en Fase 2
- **Recomendación**: 🟡 Evaluar con Product Owner

#### Opción 3: Self-Hosted Videos (EP005)
- **Ahorro**: $0 (mismo costo, pero más control)
- **Impacto**: Vimeo vs YouTube vs S3+CloudFront
- **Recomendación**: ⚪ Análisis técnico requerido

**Total Ahorros Potenciales**: $15,260

---

## Proyección Final de Presupuesto

### Escenario Base (Sin cambios)

| Concepto | Monto |
|----------|-------|
| Presupuesto Original | $148,162 |
| Gastado a la Fecha | $81,760 |
| Trabajo Restante | $66,402 |
| Riesgos Esperados (sin R-B04) | $7,881 |
| **Proyección Final** | **$156,043** |
| **Sobrecosto** | **+$7,881** |
| **% Sobrecosto** | **5.3%** |

**Estado**: 🟡 Ligero sobrecosto manejable con contingencia

---

### Escenario Optimizado (Con reducciones de scope)

| Concepto | Monto |
|----------|-------|
| Presupuesto Original | $148,162 |
| Gastado a la Fecha | $81,760 |
| Trabajo Restante | $66,402 |
| **Menos**: EP006 a Fase 2 | -$12,460 |
| **Menos**: EP007 simplificado | -$2,800 |
| Trabajo Restante Ajustado | $51,142 |
| Riesgos Esperados | $7,881 |
| **Proyección Final** | **$140,783** |
| **Bajo presupuesto** | **-$7,379** |
| **% Ahorro** | **5.0%** |

**Estado**: 🟢 Bajo presupuesto con buffer saludable

---

### Escenario Pesimista (Con recursos adicionales)

| Concepto | Monto |
|----------|-------|
| Presupuesto Original | $148,162 |
| Gastado a la Fecha | $81,760 |
| Trabajo Restante | $66,402 |
| Riesgos Todos (incl. R-B04) | $34,761 |
| **Proyección Final** | **$182,923** |
| **Sobrecosto** | **+$34,761** |
| **% Sobrecosto** | **23.5%** |

**Estado**: 🔴 Sobrecosto significativo - Requiere aprobación adicional

---

## Recomendaciones Presupuestarias

### Recomendación 1: Mantener Curso Actual
**Acción**: Continuar sin cambios mayores
**Proyección**: +$7,881 sobrecosto (5.3%)
**Estado**: 🟢 Aprobado - Manejable con contingencia

**Condiciones**:
- No contratar recursos adicionales full-time
- Usar contingencia para security audit
- Monitoreo quincenal estricto

---

### Recomendación 2: Optimizar Scope (RECOMENDADA)
**Acción**:
- Mover EP006 a Fase 2
- Simplificar EP007 a analytics básicos

**Proyección**: -$7,379 bajo presupuesto (5% ahorro)
**Estado**: 🟢 Altamente Recomendado

**Beneficios**:
- Termina bajo presupuesto
- Libera $7,379 para otras iniciativas
- Mantiene features core intactos
- Reduce presión de timeline

---

### Recomendación 3: Aumentar Presupuesto (Si se necesitan recursos)
**Acción**: Aprobar presupuesto adicional de $35,000
**Nuevo Presupuesto**: $183,162
**Uso**: Contratar 2 content creators + 1 dev

**Justificación**:
- Acelera proyecto 4-6 semanas
- Asegura calidad de contenido
- Reduce riesgo de timeline

**Estado**: 🟡 Solo si aprobado por stakeholders

---

## KPIs Presupuestarios

### Dashboard de KPIs

| KPI | Actual | Objetivo | Estado |
|-----|--------|----------|--------|
| **CPI (Cost Performance Index)** | 1.00 | ≥0.95 | 🟢 |
| **Budget Variance** | $0 | ±5% | 🟢 |
| **Burn Rate** | $6,289/sem | $6,264/sem | 🟢 |
| **Contingency Used** | 0% | <50% | 🟢 |
| **Projected Final Cost** | $148,162 | ≤$148,162 | 🟢 |
| **Cost per Story Point** | $140 | $140 | 🟢 |
| **ROI (Post-Launch)** | TBD | TBD | ⚪ |

**Estado General**: 🟢 Todos los KPIs en verde

---

## Calendario de Revisiones Presupuestarias

| Fecha | Tipo de Revisión | Responsable | Entregable |
|-------|------------------|-------------|------------|
| 2025-11-01 | Quincenal | Project Manager | Update de este doc |
| 2025-11-15 | Quincenal | Project Manager | Update de este doc |
| 2025-12-01 | Mensual | Project Manager | Reporte a stakeholders |
| 2025-12-15 | Quincenal | Project Manager | Update de este doc |
| 2026-01-01 | Mensual | Project Manager | Reporte a stakeholders |
| 2026-01-15 | Quincenal | Project Manager | Update de este doc |
| 2026-01-31 | Final | Project Manager | Reporte final |

---

## Aprobaciones y Cambios de Presupuesto

### Historial de Cambios

| Fecha | Cambio | Monto | Aprobado Por | Razón |
|-------|--------|-------|--------------|-------|
| 2025-07-28 | Presupuesto Inicial | $148,162 | Stakeholders | Plan inicial |
| - | - | - | - | - |

### Cambios Pendientes de Aprobación

| Cambio | Monto | Impacto | Urgencia | Estado |
|--------|-------|---------|----------|--------|
| Mover EP006 a Fase 2 | -$12,460 | Reduce scope | Media | 🟡 Evaluación |
| Contratar recursos adicionales | +$44,800 | Acelera timeline | Alta | 🟡 Evaluación |
| Security audit externo | +$3,500 | Mejora calidad | Media | 🟢 Pre-aprobado* |

*Pre-aprobado para usar contingencia

---

## Conclusiones

### Estado Presupuestario General
🟢 **SALUDABLE** - El proyecto se mantiene firmemente dentro del presupuesto

### Puntos Clave
1. ✅ **CPI perfecto (1.00)**: Gastando exactamente lo que se planificó por valor entregado
2. ✅ **55.2% gastado vs 55% progreso**: Excelente alineación
3. ✅ **$15,000 en contingencia sin usar**: Buffer saludable disponible
4. ✅ **Burn rate alineado**: $6,289/sem actual vs $6,264/sem requerido
5. ⚠️ **Riesgos identificados**: $34,761 en valor esperado de riesgos

### Recomendaciones Finales
1. **Mantener controles actuales** - Están funcionando excelentemente
2. **Implementar optimizaciones de scope** - EP006 y EP007 simplificados (-$15,260)
3. **Reservar contingencia para security audit** - $3,500 altamente probable
4. **NO aprobar recursos adicionales** a menos que sea crítico - $44,800 es significativo
5. **Monitoreo quincenal estricto** - Mantener KPIs en verde

### Próximos Pasos
- [ ] Presentar análisis a stakeholders (2025-11-01)
- [ ] Decisión sobre EP006 y EP007 (2025-11-08)
- [ ] Actualizar proyecciones con decisiones (2025-11-15)
- [ ] Próxima revisión presupuestaria (2025-11-15)

---

**Próxima Actualización**: 2025-11-15
**Responsable**: Project Manager
**Distribución**: CFO, Stakeholders, Tech Lead, Product Owner

---

**Última actualización**: 2025-10-28
**Versión**: 1.0
