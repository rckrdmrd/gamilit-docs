# Burndown Chart - Proyecto Gamilit

**Fecha de Actualización**: 2025-10-28
**Responsable**: Scrum Master
**Frecuencia de Actualización**: Semanal (cada viernes)

---

## Resumen Ejecutivo

| Métrica | Valor |
|---------|-------|
| **Story Points Totales** | 1,059 SP |
| **Story Points Completados** | 584 SP |
| **Story Points Restantes** | 475 SP |
| **Progreso** | 55% |
| **Semanas Transcurridas** | 13 semanas |
| **Semanas Planificadas Total** | 18 semanas |
| **Semanas Restantes Planificadas** | 5 semanas |
| **Velocidad Promedio Real** | 44.9 SP/semana |
| **Velocidad Requerida (restante)** | 95.0 SP/semana |
| **Estado** | 🔴 Retrasado |

---

## Gráfica de Burndown

### Línea Ideal vs. Línea Real

```
Story Points Restantes

1059 │ ●
     │  ╲
 950 │   ╲
     │    ╲
 850 │     ╲
     │      ╲
 750 │       ●───╮
     │       │    ╲
 650 │       │     ╲
     │       │      ╲
 550 │       │       ╲
     │       ●        ╲
 475 │───────●─────────●  ← Actual
     │       │          ╲
 350 │       │           ╲
     │       │            ╲
 250 │       │             ╲
     │       │              ╲
 150 │       │               ╲
     │       │                ╲
  50 │       │                 ╲
     │       │                  ●  ← Ideal
   0 └───────┴───────────────────●────────
     0   3   6   9   12  15  18  semanas

Legend:
● ── Línea Real (Actual)
╲    Línea Ideal (Planificada)
```

### Interpretación

**Status**: 🔴 **RETRASADO** - El proyecto está significativamente por encima de la línea ideal.

- **Brecha actual**: 475 SP reales vs. 295 SP ideal = **180 SP de retraso**
- **Porcentaje de retraso**: 61% más trabajo restante que lo ideal
- **Impacto**: Requiere acción correctiva inmediata

---

## Datos de Burndown

### Tabla de Progreso Semanal

| Semana | Fecha | SP Inicio | SP Completados | SP Restantes | SP Ideal Restantes | Variación | Velocidad |
|--------|-------|-----------|----------------|--------------|-------------------|-----------|-----------|
| 0 | 2025-07-28 | 1,059 | 0 | 1,059 | 1,059 | 0 | - |
| 1 | 2025-08-04 | 1,059 | 55 | 1,004 | 1,000 | -4 | 55 SP |
| 2 | 2025-08-11 | 1,004 | 58 | 946 | 941 | -5 | 58 SP |
| 3 | 2025-08-18 | 946 | 52 | 894 | 882 | -12 | 52 SP |
| 4 | 2025-08-25 | 894 | 57 | 837 | 824 | -13 | 57 SP |
| 5 | 2025-09-01 | 837 | 54 | 783 | 765 | -18 | 54 SP |
| 6 | 2025-09-08 | 783 | 56 | 727 | 706 | -21 | 56 SP |
| 7 | 2025-09-15 | 727 | 42 | 685 | 647 | -38 | 42 SP |
| 8 | 2025-09-22 | 685 | 38 | 647 | 588 | -59 | 38 SP |
| 9 | 2025-09-29 | 647 | 40 | 607 | 529 | -78 | 40 SP |
| 10 | 2025-10-06 | 607 | 35 | 572 | 471 | -101 | 35 SP |
| 11 | 2025-10-13 | 572 | 32 | 540 | 412 | -128 | 32 SP |
| 12 | 2025-10-20 | 540 | 33 | 507 | 353 | -154 | 33 SP |
| **13** | **2025-10-27** | 507 | 32 | **475** | **294** | **-181** | **32 SP** |
| 14 | 2025-11-03 | 475 | ? | ? | 235 | ? | ? |
| 15 | 2025-11-10 | ? | ? | ? | 176 | ? | ? |
| 16 | 2025-11-17 | ? | ? | ? | 118 | ? | ? |
| 17 | 2025-11-24 | ? | ? | ? | 59 | ? | ? |
| 18 | 2025-12-01 | ? | ? | ? | 0 | ? | ? |

### Notas sobre Datos
- **Semanas 1-6**: Velocidad alta y consistente (~55 SP/semana), ligeramente por debajo del ideal
- **Semanas 7-9**: Caída significativa en velocidad (~40 SP/semana), brecha empieza a crecer
- **Semanas 10-13**: Velocidad más baja (~33 SP/semana), brecha se amplía drásticamente
- **Tendencia**: 📉 Decreciente - Señal de alerta

---

## Análisis de Velocidad

### Velocidad por Fase del Proyecto

```
Velocidad (SP/semana)

60 │ ╭─●─●─●─●─●─●─╮
   │ │              │
50 │ │              │
   │ │              │  Fase 1: Setup
40 │ │              ●───●───●  Fase 2: Development
   │ │
30 │ │                        ●───●───●───●  Fase 3: Content
   │ │
20 │ │
   │ │
10 │ │
   │ │
 0 └─┴────────────────────────────────────────────────
   0  1  2  3  4  5  6  7  8  9 10 11 12 13 (semanas)

Fase 1 (Sem 1-6): 55.3 SP/semana promedio
Fase 2 (Sem 7-9): 40.0 SP/semana promedio (-28%)
Fase 3 (Sem 10-13): 33.0 SP/semana promedio (-40% vs Fase 1)
```

### Estadísticas de Velocidad

| Métrica | Valor |
|---------|-------|
| **Velocidad Promedio Global** | 44.9 SP/semana |
| **Velocidad Máxima** | 58 SP/semana (Sem 2) |
| **Velocidad Mínima** | 32 SP/semana (Sem 11, 13) |
| **Desviación Estándar (σ)** | 9.7 SP |
| **Coeficiente de Variación** | 21.6% |
| **Tendencia** | Decreciente (-23 SP desde máximo) |

### Interpretación de Velocidad

**Variabilidad**: 🔴 Alta - σ=9.7 SP es superior al objetivo de σ<3 SP

**Causas Potenciales de Caída**:
1. **Complejidad Creciente**: Las stories recientes (EP005) son más complejas
2. **Deuda Técnica**: Acumulación ralentiza desarrollo
3. **Fatiga del Equipo**: 13 semanas continuas sin descanso
4. **Context Switching**: Múltiples EPICs en paralelo
5. **Blockers**: Falta de contenido pedagógico (EP005)

**Acción Requerida**: Retrospectiva profunda para identificar causa raíz exacta

---

## Proyecciones de Completitud

### Escenarios de Finalización

#### Escenario 1: Optimista (Velocidad Máxima Histórica)
- **Velocidad**: 58 SP/semana
- **Semanas adicionales**: 8.2 semanas
- **Fecha de completitud**: **2025-12-23**
- **Probabilidad**: 🟡 Baja (25%) - Requiere recuperación dramática

#### Escenario 2: Promedio Histórico
- **Velocidad**: 44.9 SP/semana
- **Semanas adicionales**: 10.6 semanas
- **Fecha de completitud**: **2026-01-06**
- **Probabilidad**: 🟢 Alta (70%) - Basado en datos reales

#### Escenario 3: Tendencia Actual (Últimas 4 Semanas)
- **Velocidad**: 33 SP/semana
- **Semanas adicionales**: 14.4 semanas
- **Fecha de completitud**: **2026-02-03**
- **Probabilidad**: 🟡 Media (40%) - Si la tendencia continúa

#### Escenario 4: Plan Original
- **Velocidad requerida**: 95 SP/semana
- **Semanas adicionales**: 5 semanas
- **Fecha de completitud**: **2025-12-01**
- **Probabilidad**: 🔴 Muy Baja (<5%) - No realista

### Proyección Recomendada

**Fecha Realista de Completitud**: **2026-01-06** (Escenario 2)

**Justificación**:
- Basada en velocidad promedio histórica (44.9 SP/semana)
- Considera variabilidad natural del equipo
- Incluye buffer implícito de 1 semana
- No asume mejoras no probadas

**Recomendación**: Comunicar esta fecha a stakeholders como el nuevo target realista

---

## Burndown por EPIC

### EP001: Infraestructura y Configuración Base
```
103 SP │ ●──────────────────────────────────────────── No iniciado
       │
     0 └─────────────────────────────────────────────
       0        5        10       15       18 (semanas)
```
**Progreso**: 0/103 SP (0%)
**Status**: 🔴 No iniciado - Crítico

---

### EP002: Autenticación y Gestión de Usuarios
```
130 SP │ ●──────────────────────────────────────────── No iniciado
       │
     0 └─────────────────────────────────────────────
       0        5        10       15       18 (semanas)
```
**Progreso**: 0/130 SP (0%)
**Status**: 🔴 No iniciado - Crítico

---

### EP003: Módulo de Idioma Hebreo y Multilingüe
```
340 SP │ ●
       │  ╲
       │   ╲──●────●────●────●────●────●────●────●────●────●────●
       │                                                          ╲
   8 SP│                                                           ●
       │
     0 └─────────────────────────────────────────────────────────
       0   1   2   3   4   5   6   7   8   9  10  11  12  13 (semanas)
```
**Progreso**: 332/340 SP (98%)
**Status**: 🟢 Casi completo - En tiempo

---

### EP004: Sistema de Gamificación Base
```
130 SP │ ●
       │  ╲
       │   ╲───●────●────●────●────●────●────●
       │                                      ╲
  10 SP│                                       ●
       │
     0 └─────────────────────────────────────
       0   1   2   3   4   5   6   7   8 (semanas)
```
**Progreso**: 120/130 SP (92%)
**Status**: 🟢 Casi completo - En tiempo

---

### EP005: Módulo Educativo - Contenido y Lecciones
```
252 SP │ ●
       │  ╲
       │   ╲──●────●────●────●
       │                     │
151 SP│                     ● ← Actual (40%)
       │                     ╲
       │                      ╲
       │                       ╲
       │                        ╲
     0 │                         ●
       └─────────────────────────────
       0   2   4   6   8  10  12 (semanas proyectadas)
```
**Progreso**: 101/252 SP (40%)
**Status**: 🟡 En progreso - Retrasado

---

### EP006: Integraciones con Escuelas
```
89 SP │ ●──────────────────────────────────────────── No iniciado
      │                                               (Candidato a Fase 2)
    0 └─────────────────────────────────────────────
      0        5        10       15       18 (semanas)
```
**Progreso**: 0/89 SP (0%)
**Status**: 🔴 No iniciado - Evaluar prioridad

---

### EP007: Panel de Reportes y Analytics
```
55 SP │ ●──────────────────────────────────────────── No iniciado
      │
    0 └─────────────────────────────────────────────
      0        5        10       15       18 (semanas)
```
**Progreso**: 0/55 SP (0%)
**Status**: 🔴 No iniciado

---

### EP008: Testing, Optimización y Launch
```
60 SP │ ●──────────────────────────────────────────── No iniciado
      │                                               (Pre-Launch)
    0 └─────────────────────────────────────────────
      0        5        10       15       18 (semanas)
```
**Progreso**: 0/60 SP (0%)
**Status**: 🔴 No iniciado - Depende de otros EPICs

---

## Análisis de Desviación

### Schedule Variance (SV)

```
Fórmula: SV = Earned Value - Planned Value
         SV% = (SV / PV) × 100

Semana 13:
- Planned Value (PV) = 765 SP (72% del total)
- Earned Value (EV) = 584 SP (55% del total)
- Schedule Variance (SV) = 584 - 765 = -181 SP
- SV% = (-181 / 765) × 100 = -23.7%
```

**Interpretación**: 🔴 **Proyecto retrasado en 23.7%**

El proyecto está aproximadamente **3 semanas detrás del plan** en términos de valor entregado.

### Performance Index

```
Schedule Performance Index (SPI) = EV / PV
SPI = 584 / 765 = 0.763
```

**Interpretación**:
- SPI < 1.0 indica retraso
- SPI = 0.763 significa que el proyecto avanza al 76.3% de la velocidad planificada
- **Estado**: 🔴 Crítico - Requiere intervención

---

## Indicadores de Riesgo

### Semáforo de Riesgo

| Indicador | Valor | Umbral | Estado |
|-----------|-------|--------|--------|
| **Variación vs Ideal** | -181 SP | ±30 SP | 🔴 |
| **SPI (Schedule Performance)** | 0.763 | ≥0.95 | 🔴 |
| **Velocidad Consistencia** | σ=9.7 SP | σ<3 SP | 🔴 |
| **Tendencia de Velocidad** | Decreciente | Estable/Creciente | 🔴 |
| **% Completitud vs Timeline** | 55% vs 72% | ±5% | 🔴 |
| **EPICs Críticos sin Iniciar** | 2 (EP001, EP002) | 0 | 🔴 |
| **Burndown Gap** | +61% | <15% | 🔴 |

**Nivel de Riesgo General**: 🔴 **CRÍTICO**

---

## Proyección de Burndown (Próximas Semanas)

### Escenario Realista (Velocidad Promedio: 45 SP/semana)

| Semana | Fecha | SP a Completar | SP Restantes | Acción Principal |
|--------|-------|----------------|--------------|------------------|
| 14 | 2025-11-03 | 45 SP | 430 SP | Iniciar EP001 y EP002 |
| 15 | 2025-11-10 | 45 SP | 385 SP | Continuar EP001, EP002, EP005 |
| 16 | 2025-11-17 | 45 SP | 340 SP | Finalizar EP001, continuar EP002 |
| 17 | 2025-11-24 | 45 SP | 295 SP | Finalizar EP002, avanzar EP005 |
| 18 | 2025-12-01 | 45 SP | 250 SP | Continuar EP005, iniciar EP007 |
| 19 | 2025-12-08 | 45 SP | 205 SP | EP005 y EP007 |
| 20 | 2025-12-15 | 45 SP | 160 SP | Finalizar EP005 |
| 21 | 2025-12-22 | 45 SP | 115 SP | Finalizar EP007 |
| 22 | 2025-12-29 | 45 SP | 70 SP | Iniciar EP008 (Testing) |
| 23 | 2026-01-05 | 45 SP | 25 SP | Continuar EP008 |
| 24 | 2026-01-12 | 25 SP | 0 SP | Finalizar EP008, Launch |

**Fecha Proyectada de Completitud**: **2026-01-12** (Semana 24)

---

## Burndown de Sprint (Ejemplo - Sprint Actual)

### Sprint 14 (Semana 14: 2025-10-28 a 2025-11-03)

```
Story Points

45 │ ●
   │  ╲
40 │   ╲
   │    ╲
35 │     ●  ← Ideal
   │      ╲
30 │       ╲
   │        ●  ← Real (día 2)
25 │         ╲
   │          ╲
20 │           ╲
   │            ╲
15 │             ╲
   │              ╲
10 │               ╲
   │                ╲
 5 │                 ╲
   │                  ●
 0 └───────────────────●
   L  M  M  J  V  L  M (días)
```

**Sprint Goal**: Iniciar EP001 y EP002, finalizar EP003 y EP004

**Story Points Planificados**: 45 SP
- US-001, US-002, US-003 (EP001): 26 SP
- US-016, US-017 (EP002): 16 SP
- US-070, US-071 (EP003): 8 SP
- US-088, US-089 (EP004): 10 SP

**Progreso Actual** (Día 2):
- Completados: 10 SP
- En Progreso: 15 SP
- Pendientes: 20 SP

---

## Factores que Afectan el Burndown

### Factores Negativos (Ralentizan)
1. **Complejidad de EP005** (Contenido Educativo)
   - Impacto: Alto
   - Requiere creación de contenido pedagógico
   - Depende de recursos externos (pedagogos)

2. **EPICs Críticos sin Iniciar** (EP001, EP002)
   - Impacto: Crítico
   - Bloquea trabajo de otros EPICs
   - Requiere setup de infraestructura

3. **Fatiga del Equipo**
   - Impacto: Medio
   - 13 semanas continuas sin descanso
   - Velocidad decreciente es un indicador

4. **Blockers en EP005**
   - Impacto: Alto
   - Falta de contenido validado
   - Decisión pendiente sobre proveedor de videos

### Factores Positivos (Aceleran)
1. **EP003 y EP004 Casi Completos**
   - Impacto: Medio
   - Libera recursos para otros EPICs
   - Expertise ganado es reutilizable

2. **Infraestructura Moderna**
   - Impacto: Medio
   - Una vez EP001 esté listo, desarrollo será más rápido
   - CI/CD acelera deploys

3. **Equipo Experimentado**
   - Impacto: Alto
   - Alta velocidad histórica (55 SP/semana en inicio)
   - Capacidad demostrada de entregar

4. **Scope Reducido Potencial**
   - Impacto: Alto
   - Mover EP006 a Fase 2 libera 89 SP
   - Permite focus en features críticas

---

## Acciones para Mejorar Burndown

### Acciones Inmediatas (Semana 14)

#### 1. Iniciar EPICs Críticos
- **Acción**: Comenzar EP001 y EP002 inmediatamente
- **Responsable**: Tech Lead
- **Impacto esperado**: +10 SP/semana
- **Deadline**: Iniciar lunes 2025-10-30

#### 2. Finalizar EPICs en Progreso
- **Acción**: Completar EP003 y EP004 esta semana
- **Responsable**: Frontend Lead
- **Impacto esperado**: Liberar 2 devs para otros EPICs
- **Deadline**: Viernes 2025-11-03

#### 3. Desbloquear EP005
- **Acción**: Contratar 2 content creators
- **Responsable**: Product Owner
- **Impacto esperado**: +15 SP/semana en EP005
- **Deadline**: Viernes 2025-11-03

### Acciones a Corto Plazo (Próximas 2 Semanas)

#### 4. Reducir Scope
- **Acción**: Mover EP006 a Fase 2
- **Responsable**: Project Manager + Stakeholders
- **Impacto esperado**: -89 SP del scope
- **Deadline**: Decisión antes del 2025-11-08

#### 5. Aumentar Equipo
- **Acción**: Contratar 1 Full-Stack Developer senior temporal
- **Responsable**: Project Manager
- **Impacto esperado**: +10-15 SP/semana
- **Deadline**: Onboarding antes del 2025-11-15

#### 6. Sprint Dedicado de Recuperación
- **Acción**: Sprint 15 enfocado 100% en EP001 y EP002
- **Responsable**: Scrum Master
- **Impacto esperado**: Completar 2 EPICs críticos
- **Deadline**: 2025-11-17

### Acciones a Medio Plazo (Próximas 4 Semanas)

#### 7. Simplificar EP007
- **Acción**: Reducir analytics a reportes básicos para MVP
- **Responsable**: Product Owner
- **Impacto esperado**: -20 SP del scope
- **Deadline**: Re-planning antes del 2025-11-22

#### 8. Paralelización de Trabajo
- **Acción**: Dividir equipo en 3 squads (Infra, Auth, Content)
- **Responsable**: Tech Lead + Scrum Master
- **Impacto esperado**: +10% velocidad
- **Deadline**: Implementar en Sprint 16

#### 9. Retrospectiva Profunda
- **Acción**: Sesión dedicada a identificar causas de desaceleración
- **Responsable**: Scrum Master
- **Impacto esperado**: Mejoras en proceso
- **Deadline**: 2025-11-08

---

## Métricas de Seguimiento Semanal

### Template de Actualización Semanal

```markdown
## Semana [N] - [Fecha]

### Story Points
- Planificados: [X] SP
- Completados: [Y] SP
- Restantes: [Z] SP
- Velocidad: [Y] SP/semana

### Variación
- vs Ideal: [±N] SP
- SPI: [0.XX]
- Estado: 🟢/🟡/🔴

### Highlights
- ✅ Completado: [User stories]
- 🔄 En progreso: [User stories]
- 🔴 Bloqueado: [User stories]

### Acciones Tomadas
1. [Acción 1]
2. [Acción 2]

### Próximos Pasos
1. [Paso 1]
2. [Paso 2]
```

---

## Gráficas Adicionales

### Cumulative Flow Diagram (CFD)

```
Story Points
1059 │
     │ ╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱ Done (584 SP)
 584 │─────────────────────────
     │ ░░░░░░░░░░░░░░░░░ In Progress (0 SP actualmente)
     │─────────────────────────
     │ ▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓ To Do (475 SP)
   0 └─────────────────────────
     0   3   6   9  12  15  18 (semanas)
```

**Interpretación**:
- Banda "Done" creciendo más lentamente de lo esperado
- Gap entre "Done" y línea ideal indica retraso

---

## Conclusiones y Recomendaciones

### Estado Actual
🔴 **CRÍTICO** - El proyecto está retrasado 23.7% respecto al plan

### Datos Clave
- **Velocidad**: 44.9 SP/semana (necesita ser 95 SP/semana)
- **Retraso**: 181 SP detrás del ideal
- **Proyección**: Completitud en 2026-01-12 (6 semanas de retraso)

### Recomendaciones Prioritarias

1. **Ajustar Expectativas** (Esta Semana)
   - Comunicar timeline realista: 2026-01-12
   - Obtener buy-in de stakeholders

2. **Reducir Scope** (Esta Semana)
   - Mover EP006 a Fase 2 (-89 SP)
   - Simplificar EP007 (-20 SP)
   - **Total ahorro**: ~109 SP (~2.5 semanas)

3. **Acelerar Trabajo** (Próximas 2 Semanas)
   - Contratar recursos adicionales
   - Iniciar EPICs críticos inmediatamente
   - Desbloquear EP005

4. **Optimizar Proceso** (Continuo)
   - Retrospectiva profunda
   - Reducir context switching
   - Mejorar estimación

### Impacto de Acciones

Si se implementan todas las recomendaciones:
- **Reducción de scope**: -109 SP
- **Aumento de velocidad**: +15 SP/semana (de 45 a 60)
- **Nueva proyección**: 2025-12-20 (3 semanas antes)
- **Estado resultante**: 🟡 Aceptable

---

**Próxima Actualización**: 2025-11-04
**Responsable**: Scrum Master
**Distribución**: Equipo completo, Stakeholders

---

**Última actualización**: 2025-10-28
**Versión**: 1.0
