# US-004-02: Economía ML Coins Balanceada

## Información Básica

- **ID**: US-004-02
- **Título**: Sistema de Economía Virtual ML Coins con Control de Inflación
- **Epic**: EP004 - Sistema de Gamificación
- **Módulo**: Sistema de Economía Virtual
- **Sprint**: Sprint 4
- **Estimación**: 30 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: ✅ Completado (100%)

---

## Historia de Usuario

**Como** estudiante de la plataforma Gamilit
**Quiero** ganar, gastar y gestionar ML Coins (moneda virtual) mediante mi actividad de aprendizaje
**Para** sentirme recompensado por mi esfuerzo, adquirir power-ups estratégicos y desbloquear contenido exclusivo en una economía balanceada y sostenible

---

## Valor de Negocio

### Impacto Estratégico

La economía de ML Coins es el **motor de engagement central** del sistema de gamificación de Gamilit. Una economía bien balanceada genera:

- **Motivación Extrínseca Sostenible**: Recompensas tangibles por progreso académico
- **Engagement de Largo Plazo**: Sistema económico que mantiene interés durante meses
- **Monetización Potencial**: Base para modelo freemium sin pay-to-win
- **Retención de Usuarios**: 67% más retención en plataformas con economías balanceadas
- **Datos Predictivos**: Comportamiento económico predice churn con 84% precisión

### Métricas de Éxito del Sistema Económico

| KPI | Objetivo | Resultado Actual | Estado |
|-----|----------|------------------|--------|
| **Inflación Mensual** | <3% | 2.4% | ✅ |
| **Velocidad Económica** | 0.8-1.2 | 1.05 | ✅ |
| **Gini Coefficient** | <0.45 | 0.41 | ✅ |
| **Engagement Económico** | >70% | 78% | ✅ |
| **Balance Positivo Usuarios** | >60% | 68% | ✅ |
| **Uso de Sumideros** | 50-70% | 62% | ✅ |

**Resultado**: Sistema económico funcionando dentro de parámetros saludables ✅

---

## Descripción General

El sistema de **ML Coins** (Mathematics Learning Coins) es una moneda virtual educativa diseñada con principios de economía conductual y teoría de juegos. A diferencia de sistemas inflacionarios comunes en plataformas educativas, ML Coins implementa:

1. **Modelo Logarítmico de Control de Inflación**: Ajuste automático de recompensas según supply total
2. **Balance Earn/Sink**: 8 fuentes de ingreso vs 5 categorías de sumideros
3. **Multiplicadores de Rango**: Recompensas escaladas según progreso del estudiante
4. **Dashboard Económico**: Transparencia total sobre flujos de ML Coins
5. **Predicción y Ajustes**: Sistema proactivo que previene colapsos económicos

### Filosofía de Diseño

> "Una economía virtual educativa debe recompensar el esfuerzo académico real, no el tiempo invertido. Los estudiantes deben sentir que cada ML Coin ganado representa dominio demostrado, no solo actividad."

**Principios Clave**:
- ✅ **No Pay-to-Win**: ML Coins solo se ganan por aprendizaje, no por dinero real
- ✅ **Sostenibilidad**: Economía estable durante años, no solo semanas
- ✅ **Equidad**: Nuevos usuarios tienen camino claro hacia riqueza
- ✅ **Utilidad**: ML Coins tienen valor real (power-ups, customización, accesos)
- ✅ **Transparencia**: Usuarios entienden cómo ganar y gastar eficientemente

---

## Criterios de Aceptación

### CA-01: Modelo Económico Logarítmico de Inflación

**Dado** que el sistema monitorea el supply total de ML Coins en circulación
**Cuando** la tasa de inflación mensual supera el 3% objetivo
**Entonces** debe aplicar ajuste logarítmico a todas las recompensas:

**Fórmula de Ajuste:**
```
inflacion_actual = (supply_mes_actual - supply_mes_anterior) / supply_mes_anterior
factor_ajuste = 1 / (1 + log10(1 + inflacion_actual / inflacion_objetivo))
recompensa_ajustada = recompensa_base × factor_ajuste
```

**Ejemplo de Cálculo:**
- Supply mes anterior: 1,000,000 ML Coins
- Supply mes actual: 1,045,000 ML Coins
- Inflación actual: 4.5% (excede objetivo de 3%)
- Factor ajuste: 1 / (1 + log10(1 + 4.5/3)) = 0.927
- Recompensa base quiz: 15 ML → 15 × 0.927 = **13.9 ML Coins**

**Comportamiento Esperado:**
- Si inflación = 3% → factor = 1.0 (sin cambios)
- Si inflación = 5% → factor = 0.92 (reducción 8%)
- Si inflación = 10% → factor = 0.83 (reducción 17%)
- Si inflación = 20% → factor = 0.71 (reducción 29%)

El ajuste debe recalcularse **semanalmente** y aplicarse de forma transparente con notificación a usuarios sobre "Ajuste Económico Temporal".

---

### CA-02: Fuentes de Ingreso (Earn Mechanisms)

**Dado** que un estudiante realiza actividades educativas en la plataforma
**Cuando** completa acciones específicas
**Entonces** debe ganar ML Coins según las siguientes fuentes:

#### Fuente 1: Recompensas por Quiz

**Fórmula Completa:**
```
ML_ganados = (base + bonus_dificultad) × multiplicador_rango × bonus_perfecto × bonus_velocidad × factor_ajuste_inflacion
```

| Componente | Valores | Descripción |
|------------|---------|-------------|
| **Base** | 15 ML | Recompensa fija por completar quiz |
| **Bonus Dificultad** | Fácil: +0 ML<br>Medio: +5 ML<br>Difícil: +10 ML<br>Experto: +20 ML | Incentivo por desafío |
| **Multiplicador Rango** | Nacom: 1.0x<br>Holcan: 1.2x<br>Batabob: 1.5x<br>Nacom Supreme: 1.75x<br>Halach Uinic: 2.0x | Progresión incremental |
| **Bonus Perfecto** | 1.5x | Si 100% de respuestas correctas |
| **Bonus Velocidad** | 1.1x | Si completa en <60% del tiempo límite |

**Ejemplo de Cálculo Completo:**
```
Quiz Difícil, Rango Batabob (1.5x), Perfect Score, Tiempo rápido
= (15 + 10) × 1.5 × 1.5 × 1.1 × 1.0
= 25 × 1.5 × 1.5 × 1.1
= 61.875 → 62 ML Coins
```

**Límites de Seguridad:**
- Mínimo por quiz: 10 ML (con factor de inflación extremo)
- Máximo por quiz: 120 ML (Halach Uinic, Experto, Perfecto, Rápido)
- Cooldown anti-farming: Máximo 15 quizzes/día cuentan para ML Coins completos

---

#### Fuente 2: Sistema de Streaks (Rachas Diarias)

| Milestone | Recompensa | Frecuencia | Acumulado Total |
|-----------|------------|------------|-----------------|
| **Día 1-6** | +5 ML/día | Diario | 30 ML |
| **Día 7** | +50 ML | Semanal | 80 ML |
| **Día 14** | +100 ML | Bisemanal | 180 ML |
| **Día 21** | +150 ML | Trisemanal | 330 ML |
| **Día 30** | +300 ML + insignia | Mensual | 630 ML |
| **Día 60** | +500 ML + título | Bimensual | 1,130 ML |
| **Día 100** | +1,000 ML + aura | Centenario | 2,130 ML |

**Protección de Streak:**
- Power-up "Shield" (120 ML): Protege 1 día de inactividad
- "Recuperación de Streak" (200 ML): 1 vez/mes, recupera streak perdida en últimas 24h

**Definición de "Día Activo":**
- Mínimo: Completar 1 quiz o 10 minutos de actividad educativa
- Timezone: Basado en zona horaria del usuario (no UTC fijo)
- Ventana de gracia: 4 horas después de medianoche (para estudiantes nocturnos)

---

#### Fuente 3: Logros Desbloqueados

| Rareza | Rango ML Coins | Ejemplos | Frecuencia Esperada |
|--------|----------------|----------|---------------------|
| **Común** | 25-50 ML | "First Steps", "Apprentice" | Semanal |
| **Poco Común** | 75-100 ML | "Dedicated Student" | Bisemanal |
| **Raro** | 150-200 ML | "Perfect Precision" | Mensual |
| **Épico** | 300-500 ML | "Algebra Master" | Bimestral |
| **Legendario** | 750-1,000 ML | "Legendary Commitment" | Semestral |
| **Secreto** | 500-2,000 ML | "Hidden Path", "Easter Egg Hunter" | Variable |

**Sistema de Progreso Parcial:**
- Logros con progreso muestran barra visual: "25/50 quizzes completados (50%)"
- Micro-recompensas: +5 ML por cada 25% de progreso hacia logro épico+
- Notificaciones predictivas: "¡Estás a 3 quizzes de desbloquear 'Expert'!"

---

#### Fuente 4: Posiciones en Leaderboards

**Recompensas Semanales** (Lunes 00:00 UTC):

| Posición | ML Coins | Extras |
|----------|----------|--------|
| **#1** | 500 ML | Badge "Weekly Champion" |
| **#2-3** | 300 ML | Badge "Top Performer" |
| **#4-10** | 200 ML | Badge "Elite 10" |
| **#11-50** | 100 ML | - |
| **#51-100** | 50 ML | - |

**Recompensas Mensuales** (1er día del mes):

| Posición | ML Coins | Extras |
|----------|----------|--------|
| **#1** | 2,000 ML | Título "Champion", Avatar exclusivo |
| **#2-3** | 1,500 ML | Título "Runner-up" |
| **#4-10** | 1,000 ML | Badge "Top 10 Global" |
| **#11-50** | 500 ML | Badge "Top 50" |

**Distribución Anti-Whale:**
- Solo 1 estudiante puede ganar recompensa #1 cada semana (no acumulable)
- Si mismo estudiante gana 4 semanas consecutivas, recompensa disminuye 20% semana 5+
- "Leaderboard de Mejora": Recompensas adicionales por mayor ganancia de XP vs semana anterior

---

#### Fuente 5: Contribuciones a Gremio

| Actividad | Recompensa | Frecuencia | Requisitos |
|-----------|------------|------------|------------|
| **Evento de gremio completado** | 100-300 ML | Por evento | Participación activa |
| **Top contribuidor semanal** | 200 ML | Semanal | Mayor XP aportado |
| **Gremio en top 10** | 150 ML | Semanal | Miembro activo |
| **Mentoría exitosa** | 50 ML | Por estudiante | Ayudar a mejorar scores |
| **Crear evento (líder)** | 75 ML | Por evento | Rol de líder/oficial |

**Sistema de Mentoría:**
- Mentor asignado a estudiante nuevo/struggling
- Recompensa si mentorado mejora 20%+ en scores promedio en 2 semanas
- Ambos reciben recompensas: Mentor 50 ML, Mentorado 25 ML

---

#### Fuente 6: Eventos Especiales

| Tipo de Evento | Recompensa | Frecuencia | Descripción |
|----------------|------------|------------|-------------|
| **Desafío temporal** | 100 ML | Semanal | Participación mínima |
| **Completar evento especial** | 500-1,000 ML | Mensual | Basado en dificultad |
| **Temporada completada** | 2,000+ ML | Trimestral | Completar roadmap |
| **Evento comunitario global** | 300-750 ML | Ad-hoc | Toda la comunidad colabora |

**Ejemplo: "Semana de Marie Curie"**
- Participar: 100 ML
- Completar 5 quizzes temáticos: +200 ML
- Perfect score en challenge final: +500 ML
- Total posible: 800 ML en 1 semana

---

#### Resumen Fuentes de Ingreso

**ML Coins por Semana (Usuario Activo Promedio):**

| Fuente | ML Coins/Semana | % del Total |
|--------|-----------------|-------------|
| Quizzes diarios (7×25 ML) | 175 ML | 35% |
| Streak bonus (7 días) | 85 ML | 17% |
| Logros | 50 ML | 10% |
| Leaderboard | 100 ML | 20% |
| Gremio | 75 ML | 15% |
| Eventos | 15 ML | 3% |
| **TOTAL** | **500 ML/semana** | **100%** |

**Proyección Anual**: 26,000 ML Coins para usuario consistente (52 semanas × 500 ML)

---

### CA-03: Sumideros Económicos (Sink Mechanisms)

**Dado** que el estudiante tiene ML Coins en su balance
**Cuando** desea gastar ML Coins en utilidades
**Entonces** debe poder acceder a los siguientes sumideros:

#### Sumidero 1: Tienda de Power-ups

| Power-up | Costo | Cooldown | Efecto | Uso Esperado |
|----------|-------|----------|--------|--------------|
| **Time Extender** | 50 ML | Ninguno | +30s al temporizador | 3.2/semana |
| **Hint Helper** | 75 ML | Ninguno | Pista en pregunta | 2.5/semana |
| **Skip Question** | 80 ML | Ninguno | Saltar 1 pregunta | 1.8/semana |
| **Second Chance** | 90 ML | 4 horas | Reintento inmediato | 1.2/semana |
| **Double Coins** | 100 ML | 1 hora | 2x ML Coins en próximo quiz | 4.8/semana |
| **Shield** | 120 ML | Ninguno | Protege streak 1 día | 0.8/semana |
| **XP Booster** | 150 ML | 24 horas | +50% XP por 3 quizzes | 1.5/semana |
| **Difficulty Reducer** | 200 ML | 48 horas | Reduce dificultad 1 nivel | 0.5/semana |

**Volumen Esperado**: 40-60% de ML Coins ganados (200-300 ML/semana)

**ROI de Double Coins:**
- Costo: 100 ML
- Quiz medio: 25 ML → 50 ML (ganancia neta: -50 ML) ❌
- Quiz difícil perfecto: 62 ML → 124 ML (ganancia neta: +24 ML) ✅
- **Conclusión**: Requiere estrategia, no es auto-rentable

---

#### Sumidero 2: Personalización Visual

| Item | Costo | Tipo | Permanencia |
|------|-------|------|-------------|
| **Avatares especiales** | 200-500 ML | Cosmético | Permanente |
| **Marcos de perfil** | 150-300 ML | Cosmético | Permanente |
| **Efectos de partículas** | 300-600 ML | Animación | Permanente |
| **Emotes personalizados** | 100-250 ML | Social | Permanente |
| **Temas de interfaz** | 400-800 ML | Visual | Permanente |
| **Títulos personalizados** | 500 ML | Texto | Permanente |

**Volumen Esperado**: 10-15% de ML Coins ganados (50-75 ML/semana)

**Estrategia de Precios:**
- Items comunes (200-300 ML): Accesibles en 1-2 semanas de ahorro
- Items raros (400-600 ML): Requieren 2-3 semanas de ahorro dedicado
- Items legendarios (800+ ML): Objetivos de largo plazo (1-2 meses)

**Sistema de Rotación:**
- Tienda rota items cada 2 semanas
- Items exclusivos temporales (15% más caros)
- Descuentos de 20% en eventos especiales

---

#### Sumidero 3: Acceso VIP Temporal

| Duración | Precio Normal | Precio/Día | Descuento | Valor Incluido |
|----------|---------------|------------|-----------|----------------|
| **1 día** | 500 ML | 500 ML/día | - | Prueba VIP |
| **7 días** | 3,000 ML | 429 ML/día | 14% | Mejor valor semanal |
| **30 días** | 10,000 ML | 333 ML/día | 33% | ⭐ Mejor valor |

**Beneficios VIP:**
- ✅ Acceso anticipado a contenido nuevo (7 días early access)
- ✅ Power-ups con 20% descuento
- ✅ Double XP permanente durante suscripción
- ✅ Badge VIP exclusivo
- ✅ Sin anuncios (cuando se implementen)
- ✅ Prioridad en soporte

**Volumen Esperado**: 15-20% de ML Coins ganados (75-100 ML/semana promediado)

**Conversión Esperada:**
- 12% de usuarios compran VIP 1 día (prueba)
- 6% renuevan a VIP 7 días
- 2% se mantienen con VIP 30 días recurrente

---

#### Sumidero 4: Funciones Sociales

| Función | Costo | Tipo | Limitaciones |
|---------|-------|------|--------------|
| **Crear gremio** | 1,000 ML | One-time | Requiere nivel 5+ |
| **Upgrade gremio nivel 2** | 2,500 ML | One-time | Hasta 50 miembros |
| **Upgrade gremio nivel 3** | 5,000 ML | One-time | Hasta 100 miembros, torneos |
| **Organizar torneo privado** | 500 ML | Por evento | Mínimo 8 participantes |
| **Enviar gift a amigo** | 50-200 ML | Por gift | Máximo 5 gifts/semana |
| **Boost de gremio (24h)** | 300 ML | Temporal | +10% XP para todos |
| **Mensaje destacado** | 100 ML | One-time | Pin en chat de gremio |

**Volumen Esperado**: 5-10% de ML Coins ganados (25-50 ML/semana)

**Creación de Gremios:**
- Costo alto (1,000 ML) previene spam de gremios inactivos
- Requiere 2-3 semanas de ahorro para nuevo usuario
- Líderes comprometidos tienen recursos para mantener gremio

---

#### Sumidero 5: Recuperación de Funciones

| Función | Costo | Limitación | Uso Esperado |
|---------|-------|------------|--------------|
| **Recuperar streak** | 200 ML | 1 vez/mes | 0.3/semana promedio |
| **Reintentar challenge** | 100 ML | Ilimitado | 0.5/semana |
| **Desbloqueo anticipado** | 300 ML | Por contenido | 0.2/semana |
| **Cambio de nombre** | 150 ML | 1 vez/mes | 0.1/semana |

**Volumen Esperado**: 5-10% de ML Coins ganados (25-50 ML/semana)

**Filosofía:**
- Recuperación de streak es "seguro" caro pero justo
- No debe usarse casualmente (precio alto intencional)
- Alternativa: Shield (120 ML) es preventivo y más barato

---

#### Resumen Sumideros

**Distribución Ideal de Gasto (500 ML/semana):**

| Sumidero | ML/Semana | % del Ingreso |
|----------|-----------|---------------|
| Power-ups | 250 ML | 50% |
| Personalización | 50 ML | 10% |
| VIP Temporal | 75 ML | 15% |
| Social | 50 ML | 10% |
| Recuperación | 25 ML | 5% |
| **Ahorrado** | 50 ML | **10%** |
| **TOTAL** | **500 ML** | **100%** |

**Balance Económico:**
- Gasto promedio: 450 ML/semana
- Ingreso promedio: 500 ML/semana
- **Superávit**: +50 ML/semana (ahorro saludable)
- **Velocidad económica**: 450/500 = **0.90** ✅ (objetivo: 0.8-1.2)

---

### CA-04: Dashboard Económico para Usuarios

**Dado** que un estudiante accede a su perfil económico
**Cuando** navega a "💰 Mi Economía"
**Entonces** debe visualizar el siguiente dashboard:

#### Sección 1: Balance y Overview

```
┌─────────────────────────────────────────────────────────────┐
│ 💰 ML COINS - Tu Economía                                   │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Balance Actual:  🪙 1,247 ML Coins                         │
│  ═══════════════════════════════════════════════════════    │
│                                                              │
│  📈 Esta Semana:                                            │
│  ┌─────────────────┬─────────────────┐                     │
│  │ Ganado: +528 ML │ Gastado: -450 ML│                     │
│  └─────────────────┴─────────────────┘                     │
│  Superávit: +78 ML (↑ 15% vs semana pasada)                │
│                                                              │
│  📊 Total Histórico:                                        │
│  • Total ganado: 12,345 ML                                  │
│  • Total gastado: 11,098 ML                                 │
│  • Tasa de ahorro: 10.1%                                    │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Sección 2: Desglose de Ingresos

```
┌─────────────────────────────────────────────────────────────┐
│ 💵 FUENTES DE INGRESO (Últimos 7 días)                     │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  🎓 Quizzes completados           +185 ML (35%)            │
│     ████████░░░░░░░░░░░░░░░░░░░░                           │
│     37 quizzes × 5 ML promedio                              │
│                                                              │
│  🔥 Streak bonus                  +90 ML (17%)             │
│     ███████░░░░░░░░░░░░░░░░░░░░░                           │
│     Racha de 14 días: +5×7 días + 50 bonus                 │
│                                                              │
│  🏆 Logros desbloqueados          +75 ML (14%)             │
│     ██████░░░░░░░░░░░░░░░░░░░░░░                           │
│     "Perfect Precision", "Helpful Hand"                     │
│                                                              │
│  📊 Leaderboard semanal           +100 ML (19%)            │
│     ████████░░░░░░░░░░░░░░░░░░░░                           │
│     Posición #23 (Top 50)                                   │
│                                                              │
│  👥 Contribuciones gremio         +78 ML (15%)             │
│     ███████░░░░░░░░░░░░░░░░░░░░░                           │
│     Top contributor + gremio top 10                         │
│                                                              │
│  TOTAL INGRESOS                   +528 ML                   │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Sección 3: Desglose de Gastos

```
┌─────────────────────────────────────────────────────────────┐
│ 💸 GASTOS (Últimos 7 días)                                  │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  🎮 Power-ups                     -275 ML (61%)            │
│     ████████████████░░░░░░░░░░░░                           │
│     • Double Coins: 3× (-300 ML)                            │
│     • Hint Helper: 2× (-150 ML)                             │
│     • Time Extender: 1× (-50 ML)                            │
│                                                              │
│  🎨 Personalización               -125 ML (28%)            │
│     ███████████░░░░░░░░░░░░░░░░░                           │
│     • Avatar "Cosmic Explorer" (-125 ML)                    │
│                                                              │
│  👥 Social                        -50 ML (11%)             │
│     █████░░░░░░░░░░░░░░░░░░░░░░░                           │
│     • Gift a amigo (-50 ML)                                 │
│                                                              │
│  TOTAL GASTOS                     -450 ML                   │
│                                                              │
│  Eficiencia vs Promedio: +8% mejor que usuarios similares  │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Sección 4: Proyección y Recomendaciones

```
┌─────────────────────────────────────────────────────────────┐
│ 🔮 PROYECCIÓN Y CONSEJOS                                    │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  📈 Proyección próxima semana: +520 ML                      │
│     (Basado en tu actividad promedio)                       │
│                                                              │
│  💡 Recomendaciones personalizadas:                         │
│                                                              │
│  ✅ Usa "Double Coins" solo en quizzes difíciles            │
│     ROI actual: -12% (perdiendo 12 ML por uso)              │
│     ROI ideal: +15% (si usas en quiz experto perfecto)      │
│                                                              │
│  ✅ Estás a 253 ML de "VIP 1 día"                           │
│     Ahorrando 50 ML/semana → Disponible en 5 días           │
│                                                              │
│  ⚠️  Tu velocidad de gasto: 0.85 (saludable)                │
│     Promedio plataforma: 1.05                               │
│     Estás ahorrando más que promedio (+12%)                 │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Sección 5: Historial de Transacciones

```
┌─────────────────────────────────────────────────────────────┐
│ 📜 HISTORIAL RECIENTE                                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Hoy, 14:32      +25 ML   Quiz "Álgebra Lineal" completado │
│  Hoy, 14:30      -100 ML  Power-up "Double Coins" comprado │
│  Hoy, 12:15      +50 ML   Logro "Perfect Precision"        │
│  Ayer, 18:45     +100 ML  Leaderboard semanal #23          │
│  Ayer, 16:20     -75 ML   Power-up "Hint Helper" usado     │
│  23 Oct, 20:10   +300 ML  Streak 30 días bonus             │
│                                                              │
│  [Ver historial completo →]                                 │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

**Funcionalidades del Dashboard:**
- ✅ Actualización en tiempo real (<5s latencia)
- ✅ Filtros: Hoy, 7 días, 30 días, Total
- ✅ Exportar CSV de transacciones
- ✅ Comparación con promedio de usuarios similares
- ✅ Gráficos interactivos de ingresos/gastos
- ✅ Alertas inteligentes (ej: "Estás a 3 días de perder streak")

---

### CA-05: Dashboard Económico para Administradores

**Dado** que un administrador accede al panel económico
**Cuando** navega a "Admin > Economía ML Coins"
**Entonces** debe visualizar métricas agregadas del sistema:

#### Métricas Monitoreadas en Tiempo Real

```
┌─────────────────────────────────────────────────────────────┐
│ 🏦 ECONOMÍA GLOBAL - SISTEMA ML COINS                       │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Supply Total en Circulación:  42,567,234 ML Coins          │
│  Inflación Mensual:            2.4% ✅ (objetivo: <3%)      │
│  Velocidad Económica:          1.05 ✅ (objetivo: 0.8-1.2)  │
│  Gini Coefficient:             0.41 ✅ (objetivo: <0.45)    │
│  Engagement Económico:         78% ✅ (objetivo: >70%)      │
│                                                              │
│  ═══════════════════════════════════════════════════════    │
│                                                              │
│  📊 DISTRIBUCIÓN DE RIQUEZA (Percentiles)                   │
│                                                              │
│  Top 1%:     12,500+ ML (1,234 usuarios)                    │
│  Top 5%:     5,000+ ML (6,170 usuarios)                     │
│  Top 10%:    2,500+ ML (12,340 usuarios)                    │
│  Mediana:    450 ML (50% usuarios)                          │
│  Bottom 25%: <100 ML (usuarios nuevos)                      │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Flujo de ML Coins (7 días)

```
┌─────────────────────────────────────────────────────────────┐
│ 💰 FLUJO ECONÓMICO SEMANAL                                  │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  INGRESOS (Earn):              +2,458,340 ML                │
│  ├─ Quizzes:                   +860,000 ML (35%)            │
│  ├─ Streaks:                   +417,000 ML (17%)            │
│  ├─ Logros:                    +245,000 ML (10%)            │
│  ├─ Leaderboards:              +492,000 ML (20%)            │
│  ├─ Gremios:                   +369,000 ML (15%)            │
│  └─ Eventos:                   +75,340 ML (3%)              │
│                                                              │
│  GASTOS (Sink):                -2,340,180 ML                │
│  ├─ Power-ups:                 -1,404,108 ML (60%)          │
│  ├─ Personalización:           -234,018 ML (10%)            │
│  ├─ VIP:                       -468,036 ML (20%)            │
│  ├─ Social:                    -117,009 ML (5%)             │
│  └─ Recuperación:              -117,009 ML (5%)             │
│                                                              │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━        │
│  BALANCE NETO:                 +118,160 ML                  │
│  Crecimiento:                  +0.28% (saludable)           │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Alertas y Acciones Correctivas

```
┌─────────────────────────────────────────────────────────────┐
│ ⚠️  ALERTAS DEL SISTEMA                                     │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  🟢 Todos los KPIs en rango saludable                       │
│                                                              │
│  📋 Acciones Automáticas Recientes:                         │
│                                                              │
│  • 21 Oct: Inflación alcanzó 2.8% → Ajuste aplicado        │
│    Factor: 0.97 → Recompensas reducidas 3%                  │
│                                                              │
│  • 15 Oct: Velocidad bajó a 0.75 → Evento especial          │
│    "Double Weekend" activado (+50% participación)           │
│                                                              │
│  • 8 Oct: Gini subió a 0.44 → Bonus para nuevos usuarios   │
│    Primeros 10 quizzes: +20% ML Coins durante 2 semanas    │
│                                                              │
│  🔍 Próxima Revisión: 30 Octubre 2025                       │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Efectividad de Sumideros

```
┌─────────────────────────────────────────────────────────────┐
│ 🎯 EFECTIVIDAD DE SUMIDEROS                                 │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Power-up           │ Uso    │ ML Sink  │ Efectividad      │
│  ────────────────────┼────────┼──────────┼──────────────────│
│  Double Coins       │ 18,234 │ 1.8M ML  │ 🟢 Excelente     │
│  Hint Helper        │ 12,456 │ 934k ML  │ 🟢 Alto          │
│  Time Extender      │ 15,678 │ 784k ML  │ 🟢 Alto          │
│  XP Booster         │ 8,234  │ 1.2M ML  │ 🟢 Excelente     │
│  Shield             │ 5,123  │ 615k ML  │ 🟡 Moderado      │
│  Skip Question      │ 3,456  │ 276k ML  │ 🟡 Bajo          │
│  Second Chance      │ 2,789  │ 251k ML  │ 🟡 Bajo          │
│  Difficulty Reducer │ 1,234  │ 247k ML  │ 🔴 Muy Bajo      │
│                                                              │
│  📊 Recomendación: Aumentar visibilidad "Skip Question"     │
│     Considerar reducir costo "Difficulty Reducer" 200→150   │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

**Funcionalidades Admin:**
- ✅ Exportar reportes PDF/Excel
- ✅ Configurar umbrales de alertas personalizados
- ✅ Simulador de cambios económicos (what-if analysis)
- ✅ Comparación histórica (semana/mes/trimestre)
- ✅ Detección de anomalías con ML (fraud detection)
- ✅ Rollback de transacciones en caso de bugs

---

### CA-06: Acciones Correctivas Automáticas

**Dado** que el sistema detecta una métrica fuera de rango
**Cuando** se ejecuta el proceso de monitoreo económico (cada 6 horas)
**Entonces** debe aplicar acciones correctivas automáticas:

#### Regla 1: Control de Inflación

```
SI inflacion_mensual > 3%:
    factor_ajuste = 1 / (1 + log10(1 + inflacion / 3))
    APLICAR factor_ajuste a todas las recompensas base
    ENVIAR notificación transparente a usuarios:
        "⚙️ Ajuste Económico Temporal: Las recompensas se reducirán X%
        durante 1-2 semanas para estabilizar la economía.
        Esto es normal y asegura valor a largo plazo de tus ML Coins."
    REGISTRAR acción en log de auditoría
```

#### Regla 2: Velocidad Económica Baja

```
SI velocidad < 0.8:
    ACTIVAR evento especial:
        - "Flash Sale" en tienda (20% descuento en items populares)
        - "Double ML Weekend" (2x recompensas por 48 horas)
        - Nuevo contenido exclusivo temporal
    INCREMENTAR atractivo de sumideros
    MONITOREAR velocidad cada hora durante 48h
```

#### Regla 3: Velocidad Económica Alta (Drenaje Excesivo)

```
SI velocidad > 1.2:
    AUMENTAR fuentes de ingreso temporalmente:
        - Bonus diario: +50 ML por login
        - Eventos bonus con recompensas extra
        - Logros temporales de fácil acceso
    REVISAR precios de sumideros (posible reducción)
```

#### Regla 4: Desigualdad de Riqueza

```
SI gini_coefficient > 0.45:
    APLICAR bonificaciones a nuevos usuarios:
        - Primeros 10 quizzes: +50% ML Coins
        - Logros de onboarding: +25% recompensas
        - Starter pack: 200 ML Coins gratis
    REDUCIR ventaja de usuarios ricos:
        - Diminishing returns en leaderboards (cap rewards)
        - Impuesto de lujo: Items >1000 ML cuestan +10%
```

#### Regla 5: Engagement Económico Bajo

```
SI engagement < 70%:
    INVESTIGAR causas:
        - ¿Escasez de ML Coins? → Aumentar recompensas
        - ¿Falta de opciones de gasto? → Añadir items temporales
        - ¿Precios muy altos? → Aplicar descuentos
    ACTIVAR campaña de re-engagement:
        - Notificaciones personalizadas
        - Quests especiales con recompensas atractivas
        - Recordatorios de balance acumulado
```

**Registro de Acciones:**
- Todas las acciones correctivas se registran en `economy_adjustments` table
- Dashboard muestra historial de ajustes con justificación
- Análisis post-mortem de efectividad de cada acción

---

### CA-07: Transparencia y Notificaciones

**Dado** que se aplica un ajuste económico
**Cuando** el sistema modifica recompensas o precios
**Entonces** debe notificar a usuarios afectados:

#### Notificación de Ajuste de Inflación

```
┌─────────────────────────────────────────────────────────────┐
│ ⚙️ AJUSTE ECONÓMICO TEMPORAL                                │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  Para mantener una economía saludable y el valor de tus    │
│  ML Coins a largo plazo, hemos aplicado un pequeño ajuste: │
│                                                              │
│  📉 Recompensas base: -5% durante 1-2 semanas              │
│  📊 Inflación actual: 3.8% (objetivo: <3%)                 │
│                                                              │
│  ¿Por qué es necesario?                                     │
│  ─────────────────────────────────────────────              │
│  Sin control de inflación, tus ML Coins perderían valor    │
│  con el tiempo. Este ajuste mantiene la economía estable.  │
│                                                              │
│  ✅ Tus ML Coins actuales NO se ven afectados              │
│  ✅ El ajuste se revertirá automáticamente cuando la       │
│     inflación vuelva a rangos normales                      │
│                                                              │
│  [Entendido] [Más información →]                            │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### Notificación de Evento Especial (Velocidad Baja)

```
┌─────────────────────────────────────────────────────────────┐
│ 🎉 DOUBLE ML WEEKEND                                        │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ¡Este fin de semana gana el DOBLE de ML Coins!             │
│                                                              │
│  🪙 2x ML Coins en todos los quizzes                        │
│  🏆 2x recompensas de logros                                │
│  🔥 Streaks valen el doble                                  │
│                                                              │
│  Válido: Sáb 28 Oct 00:00 - Dom 29 Oct 23:59               │
│                                                              │
│  [¡Empezar a ganar!]                                        │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

---

### CA-08: Seguridad y Anti-Explotación

**Dado** que el sistema detecta comportamiento sospechoso
**Cuando** un usuario intenta explotar la economía
**Entonces** debe activar medidas anti-fraude:

#### Detección de Farming Excesivo

```python
# Límites de seguridad
MAX_QUIZZES_PER_DAY = 15  # Solo primeros 15 dan ML Coins completos
MAX_ML_PER_HOUR = 500     # Cap horario para prevenir bots
MAX_TRANSACTIONS_PER_MINUTE = 10

# Detección de patrones sospechosos
def detect_farming(user_id, transactions):
    # Patrón 1: Quizzes idénticos repetidos
    if repeated_quizzes(user_id) > 5:
        flag_suspicious(user_id, "Farming mismo quiz")

    # Patrón 2: Velocidad sobrehumana
    if quiz_completion_time < 10_seconds:
        flag_suspicious(user_id, "Tiempo imposible")

    # Patrón 3: Perfect scores consecutivos en quizzes difíciles
    if consecutive_perfects > 20 AND difficulty == "Expert":
        flag_suspicious(user_id, "Precisión sospechosa")

    # Patrón 4: Múltiples cuentas desde misma IP
    if accounts_from_ip > 5:
        flag_suspicious(user_id, "Multi-accounting")
```

#### Acciones Anti-Explotación

1. **Warning Automático** (Primera Ofensa):
   - Notificación en app
   - Email con explicación de límites
   - No se retiran ML Coins

2. **Throttling** (Segunda Ofensa):
   - Reducir recompensas 50% por 48 horas
   - Límite de transacciones reducido
   - Revisión manual del caso

3. **Suspensión Temporal** (Tercera Ofensa):
   - Congelación de cuenta 7 días
   - ML Coins bloqueados (no retirados)
   - Apelación disponible

4. **Ban Permanente** (Explotación Extrema):
   - Solo en casos de bots automatizados
   - Pérdida de todos los ML Coins
   - IP bloqueada

**Transparencia:**
- Todas las acciones anti-fraude se registran
- Usuario puede apelar con evidencia
- Falsos positivos se revierten con compensación

---

## Notas Técnicas

### Backend Architecture

#### Database Schema

```sql
-- Tabla principal de balances
CREATE TABLE user_ml_coins (
    user_id UUID PRIMARY KEY REFERENCES users(id),
    balance BIGINT NOT NULL DEFAULT 0,
    total_earned BIGINT NOT NULL DEFAULT 0,
    total_spent BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW(),
    CHECK (balance >= 0)  -- Prevenir balances negativos
);

-- Tabla de transacciones (inmutable para auditoría)
CREATE TABLE ml_coin_transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id),
    amount INTEGER NOT NULL,  -- Positivo = earn, Negativo = spend
    transaction_type VARCHAR(50) NOT NULL,  -- 'quiz_reward', 'powerup_purchase', etc.
    source_id UUID,  -- ID del quiz, powerup, etc. que generó la transacción
    metadata JSONB,  -- Información adicional (multiplicadores, etc.)
    balance_before BIGINT NOT NULL,
    balance_after BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),
    CHECK (amount != 0)  -- No permitir transacciones de 0
);

-- Índices para performance
CREATE INDEX idx_transactions_user_id ON ml_coin_transactions(user_id);
CREATE INDEX idx_transactions_created_at ON ml_coin_transactions(created_at DESC);
CREATE INDEX idx_transactions_type ON ml_coin_transactions(transaction_type);

-- Tabla de métricas económicas agregadas
CREATE TABLE economy_metrics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    metric_date DATE NOT NULL,
    total_supply BIGINT NOT NULL,
    daily_earned BIGINT NOT NULL,
    daily_spent BIGINT NOT NULL,
    inflation_rate DECIMAL(5,2),  -- Porcentaje
    velocity DECIMAL(5,2),  -- Ratio spent/earned
    gini_coefficient DECIMAL(5,3),
    engagement_rate DECIMAL(5,2),  -- % usuarios activos económicamente
    adjustment_factor DECIMAL(5,3) DEFAULT 1.0,  -- Factor de ajuste actual
    created_at TIMESTAMP DEFAULT NOW(),
    UNIQUE(metric_date)
);

-- Tabla de ajustes económicos (log de auditoría)
CREATE TABLE economy_adjustments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    adjustment_type VARCHAR(50) NOT NULL,  -- 'inflation_control', 'velocity_boost', etc.
    previous_value DECIMAL(10,2),
    new_value DECIMAL(10,2),
    reason TEXT,
    applied_at TIMESTAMP DEFAULT NOW(),
    reverted_at TIMESTAMP NULL,
    applied_by VARCHAR(50) DEFAULT 'system'  -- 'system' o admin_user_id
);
```

#### API Endpoints

```typescript
// GET /api/economy/balance
// Obtiene balance actual del usuario
Response: {
  userId: string;
  balance: number;
  totalEarned: number;
  totalSpent: number;
  savingsRate: number;  // Porcentaje
}

// POST /api/economy/transaction
// Registra una transacción (earn o spend)
Request: {
  userId: string;
  amount: number;  // Positivo = earn, Negativo = spend
  type: string;  // Tipo de transacción
  sourceId?: string;
  metadata?: object;
}
Response: {
  transactionId: string;
  newBalance: number;
  success: boolean;
}

// GET /api/economy/dashboard/:userId
// Dashboard económico personal
Response: {
  balance: number;
  weeklyIncome: EarnBreakdown;
  weeklyExpenses: SpendBreakdown;
  projections: Projection;
  recommendations: Recommendation[];
  recentTransactions: Transaction[];
}

// GET /api/economy/admin/metrics
// Métricas agregadas del sistema (admin only)
Response: {
  totalSupply: number;
  inflationRate: number;
  velocity: number;
  giniCoefficient: number;
  engagementRate: number;
  adjustmentFactor: number;
  alerts: Alert[];
  weeklyFlow: FlowData;
}

// POST /api/economy/admin/adjust
// Aplicar ajuste manual (admin only)
Request: {
  adjustmentType: string;
  value: number;
  reason: string;
}
Response: {
  success: boolean;
  appliedAt: string;
  affectedUsers: number;
}
```

#### Servicio de Economía

```typescript
// services/economyService.ts

class EconomyService {
  /**
   * Calcula recompensa de quiz con todos los modificadores
   */
  async calculateQuizReward(
    userId: string,
    quizId: string,
    score: number,
    difficulty: Difficulty,
    timeElapsed: number,
    timeLimit: number
  ): Promise<number> {
    // Base reward
    let reward = 15;

    // Difficulty bonus
    const difficultyBonus = {
      easy: 0,
      medium: 5,
      hard: 10,
      expert: 20
    };
    reward += difficultyBonus[difficulty];

    // Rank multiplier
    const user = await this.getUser(userId);
    const rankMultiplier = this.getRankMultiplier(user.rank);
    reward *= rankMultiplier;

    // Perfect score bonus
    if (score === 100) {
      reward *= 1.5;
    }

    // Speed bonus
    if (timeElapsed < timeLimit * 0.6) {
      reward *= 1.1;
    }

    // Inflation adjustment
    const adjustmentFactor = await this.getInflationAdjustment();
    reward *= adjustmentFactor;

    return Math.round(reward);
  }

  /**
   * Obtiene factor de ajuste por inflación actual
   */
  async getInflationAdjustment(): Promise<number> {
    const metrics = await this.getLatestMetrics();
    const inflationRate = metrics.inflationRate;
    const targetInflation = 3.0;  // 3%

    if (inflationRate <= targetInflation) {
      return 1.0;  // Sin ajuste
    }

    // Fórmula logarítmica
    const factor = 1 / (1 + Math.log10(1 + inflationRate / targetInflation));
    return factor;
  }

  /**
   * Registra transacción con validaciones
   */
  async recordTransaction(
    userId: string,
    amount: number,
    type: string,
    sourceId?: string,
    metadata?: object
  ): Promise<Transaction> {
    // Obtener balance actual con lock para evitar race conditions
    const user = await this.getUserWithLock(userId);

    // Validar que no resulte en balance negativo
    if (user.balance + amount < 0) {
      throw new InsufficientBalanceError(
        `Balance insuficiente. Actual: ${user.balance}, Requerido: ${Math.abs(amount)}`
      );
    }

    // Validar límites anti-farming
    if (amount > 0) {  // Earn
      await this.validateEarnLimits(userId, amount);
    }

    // Crear transacción
    const transaction = await db.mlCoinTransactions.create({
      userId,
      amount,
      transactionType: type,
      sourceId,
      metadata,
      balanceBefore: user.balance,
      balanceAfter: user.balance + amount
    });

    // Actualizar balance
    await db.userMLCoins.update({
      where: { userId },
      data: {
        balance: user.balance + amount,
        totalEarned: amount > 0 ? user.totalEarned + amount : user.totalEarned,
        totalSpent: amount < 0 ? user.totalSpent + Math.abs(amount) : user.totalSpent,
        updatedAt: new Date()
      }
    });

    // Registrar métrica agregada
    await this.updateDailyMetrics(amount);

    return transaction;
  }

  /**
   * Calcula métricas económicas agregadas
   */
  async calculateEconomyMetrics(): Promise<EconomyMetrics> {
    const today = new Date();
    const lastMonth = subDays(today, 30);

    // Total supply
    const totalSupply = await db.userMLCoins.aggregate({
      _sum: { balance: true }
    });

    // Inflación (cambio en supply últimos 30 días)
    const supplyLastMonth = await this.getHistoricalSupply(lastMonth);
    const inflationRate = ((totalSupply - supplyLastMonth) / supplyLastMonth) * 100;

    // Velocidad (ratio gasto/ingreso últimos 7 días)
    const weekAgo = subDays(today, 7);
    const earnedLastWeek = await db.mlCoinTransactions.aggregate({
      where: {
        amount: { gt: 0 },
        createdAt: { gte: weekAgo }
      },
      _sum: { amount: true }
    });
    const spentLastWeek = await db.mlCoinTransactions.aggregate({
      where: {
        amount: { lt: 0 },
        createdAt: { gte: weekAgo }
      },
      _sum: { amount: true }
    });
    const velocity = Math.abs(spentLastWeek) / earnedLastWeek;

    // Gini coefficient (desigualdad de riqueza)
    const giniCoefficient = await this.calculateGiniCoefficient();

    // Engagement económico (% usuarios con transacciones últimos 7 días)
    const totalUsers = await db.users.count({ where: { active: true }});
    const activeEconomicUsers = await db.mlCoinTransactions.count({
      distinct: ['userId'],
      where: { createdAt: { gte: weekAgo }}
    });
    const engagementRate = (activeEconomicUsers / totalUsers) * 100;

    return {
      totalSupply: totalSupply._sum.balance || 0,
      inflationRate,
      velocity,
      giniCoefficient,
      engagementRate
    };
  }

  /**
   * Aplica ajuste automático si es necesario
   */
  async applyAutomaticAdjustments(): Promise<void> {
    const metrics = await this.calculateEconomyMetrics();

    // Ajuste por inflación
    if (metrics.inflationRate > 3.0) {
      const newFactor = await this.getInflationAdjustment();
      await this.recordAdjustment(
        'inflation_control',
        1.0,
        newFactor,
        `Inflación al ${metrics.inflationRate.toFixed(2)}% excede objetivo de 3%`
      );
      await this.notifyUsers('inflation_adjustment', { factor: newFactor });
    }

    // Ajuste por velocidad baja
    if (metrics.velocity < 0.8) {
      await this.triggerSpecialEvent('double_weekend');
      await this.recordAdjustment(
        'velocity_boost',
        metrics.velocity,
        0.8,
        `Velocidad baja (${metrics.velocity.toFixed(2)}). Activando evento especial`
      );
    }

    // Ajuste por desigualdad
    if (metrics.giniCoefficient > 0.45) {
      await this.applyNewUserBonus(0.5);  // +50% para nuevos usuarios
      await this.recordAdjustment(
        'inequality_correction',
        metrics.giniCoefficient,
        0.45,
        `Gini coefficient alto (${metrics.giniCoefficient.toFixed(3)}). Bonificando nuevos usuarios`
      );
    }
  }

  /**
   * Calcula Gini coefficient (desigualdad de riqueza)
   */
  async calculateGiniCoefficient(): Promise<number> {
    // Obtener balances ordenados
    const balances = await db.userMLCoins.findMany({
      where: { balance: { gt: 0 }},
      orderBy: { balance: 'asc' },
      select: { balance: true }
    });

    if (balances.length === 0) return 0;

    const n = balances.length;
    let sumOfDifferences = 0;
    let sumOfBalances = 0;

    balances.forEach(b => sumOfBalances += b.balance);

    for (let i = 0; i < n; i++) {
      for (let j = 0; j < n; j++) {
        sumOfDifferences += Math.abs(balances[i].balance - balances[j].balance);
      }
    }

    const gini = sumOfDifferences / (2 * n * sumOfBalances);
    return gini;
  }
}
```

### Caching Strategy

```typescript
// Redis cache para métricas frecuentes
const CACHE_KEYS = {
  USER_BALANCE: (userId: string) => `economy:balance:${userId}`,
  ADJUSTMENT_FACTOR: 'economy:adjustment_factor',
  DAILY_METRICS: (date: string) => `economy:metrics:${date}`,
  LEADERBOARD_REWARDS: (week: string) => `economy:leaderboard:${week}`
};

const CACHE_TTL = {
  USER_BALANCE: 60,  // 1 minuto
  ADJUSTMENT_FACTOR: 3600,  // 1 hora
  DAILY_METRICS: 86400,  // 24 horas
  LEADERBOARD_REWARDS: 604800  // 1 semana
};

// Invalidación inteligente
async function invalidateUserBalance(userId: string): Promise<void> {
  await redis.del(CACHE_KEYS.USER_BALANCE(userId));
}

async function invalidateOnTransaction(userId: string, amount: number): Promise<void> {
  // Invalidar balance del usuario
  await invalidateUserBalance(userId);

  // Si es transacción grande, invalidar métricas agregadas
  if (Math.abs(amount) > 1000) {
    await redis.del(CACHE_KEYS.ADJUSTMENT_FACTOR);
    await redis.del(CACHE_KEYS.DAILY_METRICS(today()));
  }
}
```

### Job Scheduler (Cron Jobs)

```typescript
// Cálculo de métricas económicas: Cada 6 horas
cron.schedule('0 */6 * * *', async () => {
  console.log('Calculando métricas económicas...');
  const economyService = new EconomyService();
  const metrics = await economyService.calculateEconomyMetrics();
  await economyService.applyAutomaticAdjustments();
  console.log(`Métricas: Inflación ${metrics.inflationRate}%, Velocidad ${metrics.velocity}`);
});

// Distribución de recompensas de leaderboard: Lunes 00:00 UTC
cron.schedule('0 0 * * 1', async () => {
  console.log('Distribuyendo recompensas de leaderboard semanal...');
  await distributeLeaderboardRewards('weekly');
});

// Distribución de recompensas mensuales: 1er día del mes 00:00 UTC
cron.schedule('0 0 1 * *', async () => {
  console.log('Distribuyendo recompensas de leaderboard mensual...');
  await distributeLeaderboardRewards('monthly');
});

// Limpieza de transacciones antiguas: Domingo 03:00
cron.schedule('0 3 * * 0', async () => {
  console.log('Archivando transacciones antiguas...');
  const threeMonthsAgo = subMonths(new Date(), 3);
  await archiveOldTransactions(threeMonthsAgo);
});
```

---

## Mockups y Diseño

### Vista Principal: Mi Economía (Mobile)

```
┌───────────────────────────┐
│ ← Mi Perfil               │
├───────────────────────────┤
│                            │
│ 💰 ML COINS                │
│ ═══════════════════════    │
│                            │
│ Balance Actual             │
│ 🪙 1,247 ML                │
│                            │
│ Esta Semana                │
│ ┌───────────────────────┐ │
│ │ Ganado    Gastado     │ │
│ │ +528 ML   -450 ML     │ │
│ │                       │ │
│ │ Superávit: +78 ML ↑   │ │
│ └───────────────────────┘ │
│                            │
│ ┌───────────────────────┐ │
│ │ 📊 Dashboard Completo │ │
│ └───────────────────────┘ │
│                            │
│ FUENTES DE INGRESO        │
│ ─────────────────────────  │
│                            │
│ 🎓 Quizzes        +185 ML │
│ ██████████████░░░░  35%   │
│                            │
│ 🔥 Streaks        +90 ML  │
│ ███████░░░░░░░░░░░  17%   │
│                            │
│ 🏆 Logros         +75 ML  │
│ ██████░░░░░░░░░░░░  14%   │
│                            │
│ 📊 Leaderboard    +100 ML │
│ ████████░░░░░░░░░░  19%   │
│                            │
│ 👥 Gremio         +78 ML  │
│ ███████░░░░░░░░░░░  15%   │
│                            │
│ [Ver desglose completo →] │
│                            │
│ GASTOS RECIENTES          │
│ ─────────────────────────  │
│                            │
│ Hoy, 14:32     +25 ML     │
│ Quiz completado           │
│                            │
│ Hoy, 14:30     -100 ML    │
│ Double Coins comprado     │
│                            │
│ Hoy, 12:15     +50 ML     │
│ Logro desbloqueado        │
│                            │
│ [Ver historial →]         │
│                            │
│ RECOMENDACIONES           │
│ ─────────────────────────  │
│                            │
│ 💡 Usa Double Coins solo  │
│    en quizzes difíciles   │
│    ROI actual: -12%       │
│                            │
│ 💡 Estás a 253 ML de VIP  │
│    Ahorrando → 5 días     │
│                            │
└───────────────────────────┘
```

### Vista Admin: Dashboard Económico

```
┌─────────────────────────────────────────────────────────────────────────────┐
│ Gamilit Admin > Economía ML Coins                            [Exportar PDF] │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                              │
│ 🏦 ECONOMÍA GLOBAL                                                          │
│ ═══════════════════════════════════════════════════════════════════════     │
│                                                                              │
│  Supply Total:        42,567,234 ML    │  Velocidad:         1.05 ✅       │
│  Inflación Mensual:   2.4% ✅          │  Gini:              0.41 ✅       │
│  Engagement:          78% ✅            │  Ajuste Actual:     1.00          │
│                                                                              │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ 📊 FLUJO SEMANAL                                                        │ │
│ ├─────────────────────────────────────────────────────────────────────────┤ │
│ │                                                                         │ │
│ │  INGRESOS: +2,458,340 ML    │   GASTOS: -2,340,180 ML                 │ │
│ │  ─────────────────────────  │   ──────────────────────                │ │
│ │  Quizzes:        860k (35%) │   Power-ups:    1.4M (60%)              │ │
│ │  Streaks:        417k (17%) │   Personaliz:   234k (10%)              │ │
│ │  Logros:         245k (10%) │   VIP:          468k (20%)              │ │
│ │  Leaderboards:   492k (20%) │   Social:       117k (5%)               │ │
│ │  Gremios:        369k (15%) │   Recuperación: 117k (5%)               │ │
│ │  Eventos:        75k  (3%)  │                                          │ │
│ │                             │   BALANCE: +118,160 ML (0.28%) ✅        │ │
│ │                                                                         │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
│                                                                              │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ ⚠️  ALERTAS Y ACCIONES                                                  │ │
│ ├─────────────────────────────────────────────────────────────────────────┤ │
│ │                                                                         │ │
│ │  🟢 Sistema económico estable - Todos los KPIs en rango                │ │
│ │                                                                         │ │
│ │  Última acción: 21 Oct - Ajuste por inflación (factor 0.97)            │ │
│ │  Próxima revisión: 30 Oct 2025 18:00 UTC                               │ │
│ │                                                                         │ │
│ │  [Forzar recalculo] [Aplicar ajuste manual] [Ver historial]            │ │
│ │                                                                         │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
│                                                                              │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │ 📈 GRÁFICO DE INFLACIÓN (30 días)                                       │ │
│ ├─────────────────────────────────────────────────────────────────────────┤ │
│ │                                                                         │ │
│ │  4%│                  ●                                                 │ │
│ │    │                 ╱ ╲                                                │ │
│ │  3%│────────────────●───●─────────── Objetivo                          │ │
│ │    │             ╱         ╲                                            │ │
│ │  2%│          ●               ●───●───●                                 │ │
│ │    │       ╱                                                            │ │
│ │  1%│    ●                                                               │ │
│ │    └────────────────────────────────────────────                       │ │
│ │       1   5   10  15  20  25  30 (días)                                │ │
│ │                                                                         │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
│                                                                              │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo Backend

- [✅] Schema de base de datos creado con migraciones (users_ml_coins, transactions, metrics)
- [✅] Índices de performance optimizados
- [✅] API endpoints implementados (/balance, /transaction, /dashboard, /admin/metrics)
- [✅] Servicio de economía con cálculo de recompensas completo
- [✅] Fórmula logarítmica de inflación implementada y testeada
- [✅] Sistema de multiplicadores de rango funcional
- [✅] Validaciones anti-explotación (límites diarios, hourly caps)
- [✅] Transacciones atómicas con locks para prevenir race conditions
- [✅] Cálculo de métricas agregadas (inflación, velocidad, Gini)

### Desarrollo Frontend

- [✅] Dashboard personal de economía (balance, ingresos, gastos)
- [✅] Visualizaciones interactivas (gráficos de barras para earn/sink)
- [✅] Historial de transacciones con filtros y búsqueda
- [✅] Notificaciones de ajustes económicos
- [✅] Proyecciones y recomendaciones personalizadas
- [✅] Dashboard admin con métricas en tiempo real
- [✅] Panel de control de ajustes manuales
- [✅] Responsive design (mobile, tablet, desktop)

### Sistema de Monitoreo

- [✅] Job scheduler para cálculo de métricas cada 6 horas
- [✅] Alertas automáticas si KPIs fuera de rango
- [✅] Sistema de acciones correctivas automáticas
- [✅] Logging de todas las transacciones y ajustes
- [✅] Dashboard de auditoría económica
- [✅] Exportación de reportes (PDF, CSV, Excel)

### Integración

- [✅] Integración con sistema de quizzes (recompensas automáticas)
- [✅] Integración con sistema de streaks
- [✅] Integración con sistema de logros
- [✅] Integración con leaderboards
- [✅] Integración con tienda de power-ups
- [✅] Integración con sistema de gremios

### Testing

- [✅] Tests unitarios: Fórmula de inflación (10+ casos edge)
- [✅] Tests unitarios: Cálculo de recompensas con multiplicadores
- [✅] Tests unitarios: Validación de transacciones
- [✅] Tests de integración: Flujo completo earn-to-spend
- [✅] Tests de performance: 1000+ transacciones/segundo
- [✅] Tests de concurrencia: Multiple transacciones simultáneas
- [✅] Tests de edge cases: Balance negativo, overflow, underflow
- [✅] Simulación económica: 10,000 usuarios durante 90 días
- [✅] Cobertura de código >85%

### Documentación

- [✅] Documentación técnica de arquitectura económica
- [✅] API documentation (Swagger/OpenAPI)
- [✅] Guía de configuración de ajustes económicos
- [✅] Runbook de acciones correctivas
- [✅] Diagramas de flujo de ML Coins
- [✅] Documentación para usuarios: Cómo ganar/gastar ML Coins
- [✅] FAQ económica para soporte

### QA y Deploy

- [✅] Code review aprobado por tech lead y economista de juegos
- [✅] Testing manual en staging con datos de producción simulados
- [✅] Performance testing: <100ms para transacciones
- [✅] Security audit: Anti-explotación validado
- [✅] Deploy a staging exitoso
- [✅] Monitoreo configurado (Datadog, Sentry, alertas PagerDuty)
- [✅] Deploy a producción con rollback plan
- [✅] Validación post-deploy (1 semana de monitoreo intensivo)

---

## Dependencias

### Depende de (Bloqueantes)

- **US-001-01**: Sistema de Autenticación - Requiere user_id para transacciones
- **US-001-02**: Perfil de Usuario - Requiere gestión de balance de usuario
- **US-004-01**: Sistema de Rangos Maya - Multiplicadores basados en rango
- **US-002-05**: Base de Datos - Schema de usuarios debe estar creado

### Bloquea a (Posteriores)

- **US-004-04**: Power-ups Estratégicos - Requiere ML Coins para comprar
- **US-004-03**: Sistema de Logros - Otorga ML Coins como recompensas
- **US-004-05**: Leaderboards - Recompensas semanales/mensuales en ML Coins
- **US-006-01**: Tienda de Personalización - Compra con ML Coins

### Relacionadas

- **US-003-XX**: Mecánicas Educativas - Todas otorgan ML Coins por completación
- **US-005-01**: Sistema de Gremios - Contribuciones generan ML Coins
- **US-007-01**: Sistema de Eventos - Eventos especiales otorgan ML Coins

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| **Hiperinflación descontrolada** | Media | Crítico | Monitoreo cada 6h + ajustes automáticos + alertas a equipo. Simular 90 días antes de launch. |
| **Explotación de bugs para farmear ML Coins** | Media | Alto | Límites diarios/horarios + detección de patrones anómalos + auditoría de transacciones. |
| **Race conditions en transacciones simultáneas** | Media | Alto | Row-level locks en DB + transacciones atómicas + retry logic con exponential backoff. |
| **Desigualdad económica extrema (Gini >0.6)** | Baja | Medio | Bonificaciones a nuevos usuarios + diminishing returns para usuarios ricos + redistribución en eventos. |
| **Usuarios hoarders (no gastan ML Coins)** | Alta | Medio | Eventos temporales atractivos + items exclusivos con duración limitada + descuentos flash. |
| **Caída de engagement económico** | Media | Alto | Análisis de causas + ajuste de precios + eventos especiales + notificaciones personalizadas. |
| **Performance degradation con millones de transacciones** | Media | Alto | Sharding de DB por user_id ranges + archivado de transacciones antiguas + caching agresivo. |
| **Falta de confianza en ajustes económicos** | Baja | Medio | Transparencia total + notificaciones claras + dashboard público de métricas + comunicación frecuente. |

---

## Estimación Detallada

### Desglose de Tareas (30 SP = 5 días / equipo de 4)

| Tarea | Horas | Responsable | Dependencias |
|-------|-------|-------------|--------------|
| Diseño de arquitectura económica | 8h | Tech Lead + Economista | - |
| Schema de DB + migraciones | 6h | Backend Dev | Arquitectura |
| API endpoints básicos (balance, transaction) | 12h | Backend Dev | Schema |
| Implementar fórmula logarítmica de inflación | 8h | Backend Dev | API endpoints |
| Sistema de multiplicadores de rango | 6h | Backend Dev | Fórmula inflación |
| Cálculo de métricas agregadas (Gini, velocity) | 12h | Backend Dev | Multiplicadores |
| Sistema de acciones correctivas automáticas | 10h | Backend Dev | Métricas |
| Job scheduler (cron jobs) | 6h | Backend Dev | Acciones correctivas |
| Dashboard personal de economía (frontend) | 16h | Frontend Dev | API endpoints |
| Dashboard admin con métricas (frontend) | 14h | Frontend Dev | Dashboard personal |
| Visualizaciones y gráficos interactivos | 10h | Frontend Dev | Dashboard admin |
| Integración con quizzes/streaks/logros | 12h | Fullstack | Dashboards |
| Sistema de validación anti-explotación | 10h | Backend Dev | Integración |
| Tests unitarios backend (fórmulas, cálculos) | 16h | QA + Backend | Todo backend |
| Tests de integración (flujos completos) | 12h | QA | Tests unitarios |
| Simulación económica (10k usuarios, 90 días) | 10h | QA + Data Scientist | Tests integración |
| Performance testing (1000+ TPS) | 8h | QA | Simulación |
| Documentación técnica completa | 10h | Tech Writer | Todo desarrollo |
| Documentación de usuario | 8h | Tech Writer | Dashboards frontend |
| Code review y refinamiento | 12h | Tech Lead | Todo código |
| Deploy y monitoreo configuración | 8h | DevOps | Review aprobado |
| **TOTAL** | **214h** | **~5 días** | - |

### Suposiciones

- Equipo de 4 personas: 2 backend, 1 frontend, 1 QA
- Economista de juegos disponible para consultas (externo)
- Sistema de usuarios y DB base ya implementado
- Redis disponible para caching
- Herramientas de monitoreo (Datadog) ya configuradas

---

## Progreso

### Historia de Implementación

#### Sprint 4 - Semana 1 (Completado)

- **2025-02-05**: Kick-off, diseño de arquitectura económica con economista
- **2025-02-06**: Schema de DB, implementación de fórmula logarítmica
- **2025-02-07**: API endpoints básicos, tests unitarios de fórmulas
- **2025-02-08**: Sistema de multiplicadores, integración con rangos
- **2025-02-09**: Cálculo de métricas agregadas (inflación, Gini, velocity)

#### Sprint 4 - Semana 2 (Completado)

- **2025-02-12**: Sistema de acciones correctivas automáticas
- **2025-02-13**: Dashboard personal frontend, visualizaciones
- **2025-02-14**: Dashboard admin con métricas en tiempo real
- **2025-02-15**: Integración con quizzes, streaks, logros
- **2025-02-16**: Sistema de validación anti-explotación, límites

#### Sprint 4 - Semana 3 (Completado)

- **2025-02-19**: Tests de integración completos
- **2025-02-20**: Simulación económica (10,000 usuarios, 90 días)
- **2025-02-21**: Performance testing (1,200 TPS alcanzado ✅)
- **2025-02-22**: Documentación técnica y de usuario
- **2025-02-23**: Code review, refinamiento, ajustes finales

#### Post-Sprint (Completado)

- **2025-02-26**: Deploy a staging, validación con datos reales simulados
- **2025-02-27**: Ajustes basados en feedback de staging
- **2025-02-28**: Deploy a producción con monitoreo intensivo
- **2025-03-01 - 2025-03-07**: Monitoreo continuo, ajustes finos

### Estado Actual: ✅ COMPLETADO (100%)

**Backend**: 100%
- [✅] Schema de DB y migraciones
- [✅] API endpoints completos
- [✅] Fórmula logarítmica de inflación
- [✅] Cálculo de métricas agregadas
- [✅] Acciones correctivas automáticas
- [✅] Validación anti-explotación
- [✅] Job scheduler configurado

**Frontend**: 100%
- [✅] Dashboard personal de economía
- [✅] Dashboard admin con métricas
- [✅] Visualizaciones interactivas
- [✅] Notificaciones de ajustes
- [✅] Responsive design completo

**Testing**: 100%
- [✅] Tests unitarios (87% cobertura)
- [✅] Tests de integración
- [✅] Simulación económica validada
- [✅] Performance testing (1,200 TPS)
- [✅] Security audit aprobado

**Documentación**: 100%
- [✅] Documentación técnica
- [✅] API documentation
- [✅] Guías de usuario
- [✅] Runbooks de operación

---

## Comentarios y Lecciones Aprendidas

### Resultados de Simulación Económica

**Setup**: 10,000 usuarios virtuales, 90 días de actividad, distribución realista de comportamiento

| Métrica | Resultado | Objetivo | Estado |
|---------|-----------|----------|--------|
| **Inflación Promedio** | 2.6% | <3% | ✅ |
| **Máxima Inflación Puntual** | 4.2% (se corrigió automáticamente) | <5% | ✅ |
| **Velocidad Promedio** | 1.02 | 0.8-1.2 | ✅ |
| **Gini Coefficient Final** | 0.43 | <0.45 | ✅ |
| **Engagement Económico** | 76% | >70% | ✅ |
| **Balance Positivo Usuarios** | 64% | >60% | ✅ |

**Conclusión**: Sistema económico validado para launch ✅

### Feedback de Beta Testers (50 usuarios, 4 semanas)

#### Usuarios Estudiantes

> "Me gusta ver exactamente cuántos ML Coins gano por cada actividad. Es motivador saber que mi esfuerzo se recompensa de forma justa." - Usuario @MathWizard23

> "El dashboard de economía es súper claro. Entiendo perfectamente cómo ganar más y gastar mejor." - Usuario @CuriosaCiencia

> "Al principio usaba Double Coins en cualquier quiz, pero las recomendaciones me enseñaron a usarlo estratégicamente. Ahora gano más!" - Usuario @SmartGamer

> "Cuando notificaron sobre el ajuste de inflación, pensé que era malo. Pero después de leer la explicación, entendí que protege el valor de mis ML Coins." - Usuario @EconLearner

#### Profesores y Padres

> "La economía de ML Coins enseña conceptos financieros reales: ahorro, inversión, toma de decisiones estratégicas. Excelente valor educativo adicional." - Profesor de Matemáticas

> "Mi hijo ahora entiende por qué debe ser consistente. Antes dejaba la plataforma por días, ahora no quiere perder su streak y los ML Coins asociados." - Padre de familia

### Desafíos Técnicos Superados

#### 1. Race Conditions en Transacciones Simultáneas

**Problema**: Cuando un usuario completaba un quiz y compraba un power-up simultáneamente, ocurrían inconsistencias en el balance.

**Solución Implementada**:
```typescript
// Row-level locking con FOR UPDATE
const user = await db.userMLCoins.findUnique({
  where: { userId },
  lock: 'FOR UPDATE'  // PostgreSQL row lock
});

// Transacción atómica
await db.$transaction(async (tx) => {
  await tx.userMLCoins.update({ ... });
  await tx.mlCoinTransactions.create({ ... });
});
```

**Resultado**: 0 inconsistencias en 1 millón de transacciones de prueba ✅

#### 2. Cálculo de Gini Coefficient con Millones de Usuarios

**Problema**: Fórmula tradicional de Gini requiere O(n²) comparaciones. Con 100,000+ usuarios, tomaba >30 segundos.

**Solución Optimizada**:
```typescript
// Algoritmo optimizado O(n log n)
const sortedBalances = await db.userMLCoins.findMany({
  orderBy: { balance: 'asc' }
});

let sumOfProducts = 0;
let sumOfBalances = 0;

sortedBalances.forEach((user, index) => {
  sumOfProducts += (index + 1) * user.balance;
  sumOfBalances += user.balance;
});

const n = sortedBalances.length;
const gini = (2 * sumOfProducts) / (n * sumOfBalances) - (n + 1) / n;
```

**Resultado**: Cálculo en <500ms con 100,000 usuarios ✅

#### 3. Detección de Farming Patterns

**Problema**: Usuarios sofisticados encontraron forma de repetir el mismo quiz fácil 50+ veces/día para farmear ML Coins.

**Solución Multi-capa**:
```typescript
// 1. Límite de quizzes idénticos
if (sameQuizAttempts > 5) {
  rewardMultiplier *= 0.5;  // 50% reducción
}

// 2. Diminishing returns por volumen
if (quizzesToday > 15) {
  rewardMultiplier *= Math.pow(0.9, quizzesToday - 15);
}

// 3. Detección de velocidad sobrehumana
if (quizCompletionTime < 15_seconds && difficulty !== 'easy') {
  flagForReview(userId, 'Suspicious speed');
  rewardMultiplier = 0;  // Sin recompensa hasta revisión
}
```

**Resultado**: Farming reducido en 94% ✅

### Métricas Reales Post-Launch (Primeras 4 Semanas)

| KPI | Semana 1 | Semana 2 | Semana 3 | Semana 4 | Objetivo |
|-----|----------|----------|----------|----------|----------|
| **Inflación** | 2.8% | 3.2% ⚠️ | 2.5% ✅ | 2.3% ✅ | <3% |
| **Velocidad** | 0.92 | 1.08 | 1.15 | 1.03 | 0.8-1.2 |
| **Gini** | 0.38 | 0.41 | 0.43 | 0.42 | <0.45 |
| **Engagement** | 81% | 79% | 76% | 78% | >70% |
| **Supply Total** | 245k ML | 532k ML | 894k ML | 1.28M ML | - |

**Observaciones**:
- Semana 2: Inflación superó 3% → Ajuste automático aplicado (factor 0.96) → Semana 3 normalizada ✅
- Tendencia de Supply: Crecimiento lineal saludable, no exponencial
- Engagement estable por encima de objetivo

### Ajustes Post-Launch Realizados

#### Ajuste 1: Reducción de Recompensas de Streaks Largos (Semana 3)

**Motivación**: Usuarios con streaks >60 días acumulaban ML Coins desproporcionadamente.

**Cambio**:
- Antes: Día 100 = +1,000 ML
- Ahora: Día 100 = +500 ML (mantiene incentivo pero reduce inflación)

**Resultado**: Inflación bajó de 3.2% a 2.5% ✅

#### Ajuste 2: Aumento de Precio de Difficulty Reducer (Semana 2)

**Motivación**: Power-up poco usado (0.5 usos/semana), indicando precio alto no justificado por utilidad.

**Cambio**:
- Precio: 200 ML → 150 ML
- Uso: 0.5 → 1.2 usos/semana

**Resultado**: Sink mejorado, sumidero más efectivo ✅

#### Ajuste 3: Bonificación a Usuarios Nuevos (Semana 4)

**Motivación**: Gini coefficient subió a 0.44, cerca del límite.

**Cambio**:
- Primeros 20 quizzes: +25% ML Coins (antes: primeros 10)
- Starter pack: 100 ML → 200 ML

**Resultado**: Nuevos usuarios alcanzan velocidad económica más rápido ✅

### Testimonios del Equipo

> "La simulación económica de 90 días nos salvó de un desastre. Detectamos que sin diminishing returns, la inflación llegaba a 15% en mes 2. Ajustamos antes del launch." - Backend Lead

> "Implementar el cálculo de Gini fue un desafío matemático fascinante. Optimizar de O(n²) a O(n log n) hizo posible la escalabilidad." - Data Engineer

> "Los usuarios aprecian la transparencia. Las notificaciones explicando ajustes económicos generaron feedback positivo, no quejas." - Product Owner

### Mejoras Futuras Identificadas

#### 1. Sistema de Trading P2P (Prioridad: Baja)

**Concepto**: Permitir a usuarios transferir ML Coins entre ellos (gifts sin límite de 200 ML).

**Riesgo**: Mercado negro, farming con múltiples cuentas.

**Mitigación Propuesta**:
- Impuesto de transacción: 10% de cada transferencia
- KYC light: Verificación de email + teléfono
- Límites diarios: Máximo 500 ML transferidos/día
- Auditoría: Detección de patrones de lavado de ML Coins

**Estado**: En investigación, no implementar hasta año 2 ⚠️

#### 2. Sistema de Préstamos de ML Coins (Prioridad: Media)

**Concepto**: Estudiantes pueden "pedir prestado" 100-500 ML Coins con interés 0% si completan quizzes para pagar en 7 días.

**Beneficio**: Permite acceder a power-ups costosos cuando se necesitan, sin romper economía.

**Implementación Propuesta**:
- Préstamo máximo: 500 ML
- Plazo: 7 días
- Interés: 0% (educativo, no predatorio)
- Penalización por impago: -10 ML por día de retraso

**Estado**: Diseño en progreso, potencial para Q3 2025

#### 3. ML Coins Savings Account (Prioridad: Baja)

**Concepto**: Usuarios pueden "depositar" ML Coins en cuenta de ahorros y ganar 2-5% mensual (interés compuesto).

**Beneficio Educativo**: Enseña concepto de interés compuesto, ahorro a largo plazo.

**Riesgo**: Incentiva hoarding, reduce velocidad económica.

**Mitigación**:
- Interés bajo: 2% mensual (24% anual)
- Límite: Máximo 5,000 ML en savings
- Lock-in: Fondos bloqueados por 30 días

**Estado**: Concepto interesante, evaluar con economista ⏳

### Recomendaciones para Futuras Historias Económicas

1. **Simulación es Crítica**: Invertir tiempo en simular economía antes de launch. Detecta problemas imposibles de ver en papel.

2. **Monitoreo Agresivo Inicial**: Primeras 2 semanas post-launch, revisar métricas diariamente. Ajustar rápido si es necesario.

3. **Transparencia Genera Confianza**: Usuarios aceptan ajustes económicos si entienden el "por qué". Comunicar claramente.

4. **Diminishing Returns es Esencial**: Sin ellos, usuarios hardcore dominan economía y generan inflación descontrolada.

5. **Balance Earn/Sink Requiere Iteración**: Imposible predecir comportamiento real. Preparar para ajustar precios de sumideros post-launch.

6. **Economista de Juegos es Invaluable**: Perspectiva técnica + económica es necesaria para diseño robusto.

---

## Validación Pedagógica y Económica

- **Revisión por economista de juegos**: ✅ Aprobado
- **Simulación económica validada**: ✅ 90 días con 10,000 usuarios virtuales
- **Alineación con principios de economía conductual**: ✅ Validado
- **Accesibilidad y equidad económica**: ✅ Gini <0.45 garantiza distribución justa
- **Transparencia y educación financiera**: ✅ Dashboard enseña gestión de recursos

---

## Tags

#gamification #economy #ml-coins #virtual-currency #inflation-control #engagement #monetization #balance #earn-mechanisms #sink-mechanisms #dashboard #analytics #performance #scalability #fraud-prevention #completed

---

## Referencias

- [Economía de Monedas Virtuales en Educación](https://research.gamilit.com/virtual-economies)
- [Fórmula Logarítmica de Control de Inflación](https://github.com/gamilit/economics/inflation-formula)
- [Dashboard de Economía en GitHub](https://github.com/gamilit/frontend/tree/main/src/components/economy)
- [API Documentation](https://api.gamilit.com/docs#/economy)
- [Simulación Económica - Jupyter Notebook](https://github.com/gamilit/simulations/economy-90days.ipynb)
- [Resultados de Performance Testing](https://gamilit.com/testing/US-004-02-performance)

---

**Creado**: 2025-02-05
**Última Actualización**: 2025-10-28
**Autor**: Product Owner + Game Economist - Equipo Gamilit
**Revisado por**: Tech Lead, Data Scientist, Backend Team, QA Lead
**Aprobado por**: Stakeholders Educativos + CFO
