# Economía ML Coins - Documentación Técnica

**Versión:** 1.0
**Estado:** Implementado (100%)
**Última Actualización:** 2025-10-28

---

## Tabla de Contenidos

1. [Visión General](#visión-general)
2. [Principios Económicos](#principios-económicos)
3. [Mecanismos de Ingreso](#mecanismos-de-ingreso)
4. [Mecanismos de Sumidero](#mecanismos-de-sumidero)
5. [Control de Inflación](#control-de-inflación)
6. [Velocidad Económica](#velocidad-económica)
7. [Dashboard de Monitoreo](#dashboard-de-monitoreo)
8. [Especificaciones Técnicas](#especificaciones-técnicas)
9. [Analytics y Métricas](#analytics-y-métricas)
10. [Balanceo y Ajustes](#balanceo-y-ajustes)

---

## Visión General

El sistema de **ML Coins (Math Learning Coins)** es la economía virtual de Gamilit, diseñada para motivar el aprendizaje matemático a través de recompensas tangibles y opciones de personalización. A diferencia de monedas inflacionarias típicas de juegos free-to-play, ML Coins utiliza un modelo económico logarítmico sostenible que mantiene valor a largo plazo.

### Objetivos del Sistema Económico

1. **Motivación Extrínseca Balanceada:** Recompensar el aprendizaje sin eclipsar la motivación intrínseca
2. **Economía Sostenible:** Inflación controlada <3% mensual para mantener valor
3. **Engagement Continuo:** Ciclos de ganancias/gastos que fomentan actividad regular
4. **Opcionalidad Significativa:** Múltiples formas de ganar y gastar que se adaptan a diferentes estilos
5. **Equidad:** Distribución justa que previene desigualdad excesiva (Gini <0.45)

### Filosofía de Diseño

**"Earn Through Learning, Spend Strategically"**

Los ML Coins se ganan exclusivamente mediante actividades de aprendizaje genuino (no farming sin sentido) y se gastan en herramientas que mejoran la experiencia educativa o permiten expresión personal. No hay conversión real de dinero a ML Coins (no pay-to-win), manteniendo equidad competitiva.

---

## Principios Económicos

### 1. Control de Inflación Logarítmico

**Problema Común:**
Las economías virtuales típicas sufren inflación descontrolada cuando se introducen ML Coins sin límite, devaluando las recompensas y desmotivando a jugadores veteranos.

**Nuestra Solución:**
Sistema de ajuste logarítmico que reduce recompensas automáticamente cuando la inflación supera el objetivo.

**Fórmula de Ajuste:**
```javascript
factor_ajuste = 1 / (1 + log10(1 + inflacion_actual / inflacion_objetivo))
recompensa_ajustada = recompensa_base × factor_ajuste
```

**Ejemplo de Aplicación:**
```
Inflación Objetivo: 3% mensual
Inflación Actual: 5% mensual

factor_ajuste = 1 / (1 + log10(1 + 5/3))
               = 1 / (1 + log10(2.67))
               = 1 / (1 + 0.426)
               = 1 / 1.426
               = 0.701

Si recompensa base = 15 ML Coins
Recompensa ajustada = 15 × 0.701 = 10.5 ML Coins (redondeado a 11)
```

**Efectos:**
- Inflación 3%: Factor = 1.0 (sin ajuste)
- Inflación 5%: Factor = 0.7 (-30% recompensas)
- Inflación 10%: Factor = 0.5 (-50% recompensas)

Este sistema auto-corrige la economía sin intervención manual.

---

### 2. Velocidad Económica Saludable

**Definición:**
Velocidad económica = ML Coins gastados / ML Coins ganados (período de 7 días)

**Rango Saludable:** 0.8 - 1.2
- **<0.8:** Usuarios acumulan sin gastar (economía estancada, tienda poco atractiva)
- **0.8-1.2:** Balance ideal, ciclo económico activo
- **>1.2:** Usuarios gastan más de lo que ganan (insostenible, frustración)

**Acciones Correctivas Automáticas:**
```javascript
if (velocity < 0.8) {
  // Economía estancada
  increaseSinkAttractiveness(); // Ofertas especiales, nuevos items
  decreaseSourceVolume(0.95);   // Reducir ligeramente recompensas
}

if (velocity > 1.2) {
  // Economía acelerada
  increaseSourceVolume(1.05);   // Aumentar ligeramente recompensas
  decreaseSinkPrices(0.95);     // Descuentos temporales
}
```

---

### 3. Distribución Equitativa (Gini Coefficient)

**Gini Coefficient:** Medida de desigualdad económica (0 = perfecta igualdad, 1 = máxima desigualdad)

**Objetivo:** <0.45
- **<0.30:** Igualdad excesiva (poco incentivo para destacar)
- **0.30-0.45:** Balance saludable (recompensa esfuerzo sin crear abismo)
- **>0.45:** Desigualdad excesiva (nuevos usuarios desalentados)

**Estrategias para Mantener Equidad:**
1. **Multiplicadores progresivos:** Usuarios avanzados ganan más, pero no exponencialmente
2. **Bonificaciones para nuevos usuarios:** 100 ML Coins iniciales + power-up gratis
3. **Límites de acumulación suave:** Decreasing marginal value (ej: 10,000+ ML tiene poco uso adicional)
4. **Leaderboard resets:** Premios semanales/mensuales permiten recuperación

**Monitoreo:**
```sql
-- Cálculo de Gini Coefficient
WITH balances AS (
  SELECT user_id, ml_balance,
         ROW_NUMBER() OVER (ORDER BY ml_balance) as rank,
         COUNT(*) OVER () as total_users
  FROM users
  WHERE last_active > NOW() - INTERVAL '30 days'
)
SELECT
  (SUM((2 * rank - total_users - 1) * ml_balance) /
   (total_users * SUM(ml_balance))) AS gini_coefficient
FROM balances;
```

---

### 4. Múltiples Fuentes y Sumideros

**Principio de Diversidad:**
- Mínimo 5 fuentes de ingreso diferentes
- Mínimo 5 sumideros diferentes
- Ninguna fuente/sumidero >40% del volumen total

**Beneficios:**
- Resiliencia económica (no depende de un solo mecanismo)
- Atracción a diferentes estilos de juego
- Flexibilidad para balancear sin romper economía

---

## Mecanismos de Ingreso

### 1. Recompensas por Quiz

**Fuente Principal de ML Coins (60-70% del volumen total)**

#### Recompensa Base
```javascript
const BASE_QUIZ_REWARD = 15; // ML Coins
```

#### Modificadores Aplicables

**A. Multiplicador de Rango**
```javascript
const RANK_MULTIPLIERS = {
  NACOM: 1.0,
  HOLCAN: 1.2,
  BATABOB: 1.5,
  NACOM_SUPREME: 1.75,
  HALACH_UINIC: 2.0
};
```

**B. Bonificación de Dificultad**
```javascript
const DIFFICULTY_BONUS = {
  EASY: 0,      // +0 ML
  MEDIUM: 5,    // +5 ML
  HARD: 10,     // +10 ML
  EXPERT: 20    // +20 ML
};
```

**C. Perfect Score Bonus**
```javascript
if (accuracy === 100) {
  reward *= 1.5; // +50%
}
```

**D. Speed Bonus**
```javascript
const timeUsed = quizTimeUsed;
const timeLimit = quizTimeLimit;
const timePercentage = timeUsed / timeLimit;

if (timePercentage < 0.6) {
  reward *= 1.1; // +10% si completa en <60% del tiempo
}
```

**E. Streak Multiplier**
```javascript
const streakDays = user.currentStreak;
const streakMultiplier = 1 + Math.min(streakDays, 30) * 0.01; // Max 1.3x
```

#### Fórmula Completa

```javascript
function calculateQuizReward(quiz, user) {
  let reward = BASE_QUIZ_REWARD;

  // Agregar bonus de dificultad
  reward += DIFFICULTY_BONUS[quiz.difficulty];

  // Aplicar multiplicadores
  reward *= RANK_MULTIPLIERS[user.rank];

  if (quiz.accuracy === 100) {
    reward *= 1.5; // Perfect score
  }

  if (quiz.timeUsed / quiz.timeLimit < 0.6) {
    reward *= 1.1; // Speed bonus
  }

  const streakMultiplier = 1 + Math.min(user.streak, 30) * 0.01;
  reward *= streakMultiplier;

  // Aplicar ajuste de inflación
  reward *= getInflationAdjustmentFactor();

  return Math.round(reward);
}
```

#### Ejemplos de Cálculo

**Ejemplo 1: Usuario Nuevo**
- Rango: Nacom (1.0x)
- Dificultad: Fácil (+0 ML)
- Accuracy: 80%
- Tiempo: 100% usado
- Streak: 1 día (1.01x)

```
Reward = (15 + 0) × 1.0 × 1.01 = 15.15 ≈ 15 ML Coins
```

**Ejemplo 2: Usuario Intermedio**
- Rango: Batabob (1.5x)
- Dificultad: Difícil (+10 ML)
- Accuracy: 100% (1.5x)
- Tiempo: 50% usado (1.1x)
- Streak: 20 días (1.2x)

```
Reward = (15 + 10) × 1.5 × 1.5 × 1.1 × 1.2 × 1.0
       = 25 × 2.97
       = 74.25 ≈ 74 ML Coins
```

**Ejemplo 3: Usuario Élite**
- Rango: Halach Uinic (2.0x)
- Dificultad: Experto (+20 ML)
- Accuracy: 100% (1.5x)
- Tiempo: 40% usado (1.1x)
- Streak: 45 días (1.3x - capped at 30)

```
Reward = (15 + 20) × 2.0 × 1.5 × 1.1 × 1.3 × 1.0
       = 35 × 4.29
       = 150.15 ≈ 150 ML Coins
```

---

### 2. Sistema de Streaks

**Fuente Secundaria de ML Coins (10-15% del volumen)**

#### Bonificaciones por Milestones

```javascript
const STREAK_BONUSES = {
  7: 50,     // Completar semana
  14: 100,   // Dos semanas
  30: 300,   // Un mes + insignia especial
  60: 500,   // Dos meses + título permanente
  100: 1000, // 100 días + logro legendario
  365: 5000  // Un año + reconocimiento global
};
```

#### Mecánica

```javascript
function checkStreakBonus(user) {
  const streak = user.currentStreak;

  if (STREAK_BONUSES[streak]) {
    const bonus = STREAK_BONUSES[streak];
    awardMLCoins(user, bonus);
    unlockAchievement(user, `STREAK_${streak}`);

    // Notificación especial
    notify(user, {
      type: 'STREAK_MILESTONE',
      streak: streak,
      bonus: bonus,
      message: `¡${streak} días consecutivos! +${bonus} ML Coins`
    });
  }
}
```

#### Protección de Streak

**Shield Power-up:**
- Costo: 120 ML Coins
- Efecto: Protege streak por 1 día de inactividad
- Activación: Automática cuando se pierde día
- Límite: 1 shield activo a la vez

**Recuperación de Streak:**
- Disponible: 1 vez por mes
- Costo: 200 ML Coins
- Restricción: Solo si streak >20 días
- Ventana: Debe usarse dentro de 24h de perder streak

---

### 3. Logros Desbloqueados

**Fuente Terciaria de ML Coins (10-15% del volumen)**

#### Recompensas por Rareza

```javascript
const ACHIEVEMENT_REWARDS = {
  COMMON: {
    mlCoins: [25, 50],
    probability: 0.50
  },
  UNCOMMON: {
    mlCoins: [75, 100],
    probability: 0.30
  },
  RARE: {
    mlCoins: [150, 200],
    probability: 0.12
  },
  EPIC: {
    mlCoins: [300, 500],
    probability: 0.05
  },
  LEGENDARY: {
    mlCoins: [750, 1000],
    probability: 0.02
  },
  SECRET: {
    mlCoins: [500, 2000], // Varía según dificultad
    probability: 0.01
  }
};
```

#### Ejemplos de Logros con Recompensas

**Progreso:**
- First Steps (Común): 25 ML
- Apprentice - 10 quizzes (Común): 50 ML
- Journeyman - 50 quizzes (Poco Común): 100 ML
- Expert - 200 quizzes (Raro): 200 ML
- Master - 500 quizzes (Épico): 500 ML

**Maestría:**
- Perfect Precision - 10 perfect scores (Poco Común): 100 ML
- Speed Demon (Raro): 150 ML
- Flawless Victory - Perfect en Experto (Épico): 500 ML
- Challenge Champion (Legendario): 1000 ML

**Social:**
- Team Player - Unirse a gremio (Común): 50 ML
- Guild Contributor (Poco Común): 100 ML
- Leader - Top 100 (Raro): 200 ML
- Champion - #1 semanal (Legendario): 1000 ML

**Secreto:**
- Easter Egg Hunter (Secreto): 750 ML
- Completionist (Secreto Legendario): 2000 ML

---

### 4. Leaderboards

**Fuente Cuaternaria de ML Coins (5-10% del volumen)**

#### Recompensas Semanales

```javascript
const WEEKLY_LEADERBOARD_REWARDS = {
  1: 500,      // Top 1
  2: 350,      // Top 2
  3: 300,      // Top 3
  4-10: 200,   // Top 4-10
  11-50: 100,  // Top 11-50
  51-100: 50   // Top 51-100
};

// Distribución automática cada lunes 00:00 UTC
```

#### Recompensas Mensuales

```javascript
const MONTHLY_LEADERBOARD_REWARDS = {
  1: {
    mlCoins: 2000,
    title: 'Monthly Champion',
    badge: 'champion_badge_gold'
  },
  2: {
    mlCoins: 1500,
    badge: 'champion_badge_silver'
  },
  3: {
    mlCoins: 1200,
    badge: 'champion_badge_bronze'
  },
  4-10: 1000,
  11-50: 500,
  51-100: 250
};

// Distribución primer día del mes
```

#### Categorías Múltiples

Cada usuario puede recibir recompensas de múltiples categorías simultáneamente:

- **Global XP:** Ranking principal
- **Weekly XP:** XP ganado esta semana
- **Guild Contribution:** Puntos aportados al gremio
- **Perfect Scores:** Cantidad de quizzes perfectos

Máximo: 4 recompensas de leaderboard por semana (si top en cada categoría)

---

### 5. Contribuciones a Gremio

**Fuente Adicional de ML Coins (5-10% del volumen)**

#### Eventos de Gremio

```javascript
const GUILD_EVENT_REWARDS = {
  PARTICIPATED: 100,           // Participar en evento
  TOP_CONTRIBUTOR: 200,        // Top contribuidor del evento
  EVENT_COMPLETED: 300,        // Gremio completa objetivo
  TOURNAMENT_WIN: 500          // Ganar torneo inter-gremios
};
```

#### Bonificaciones por Ranking de Gremio

```javascript
// Distribución semanal si gremio está en top rankings
const GUILD_RANK_BONUS = {
  1-5: 300,    // Top 5 gremios
  6-10: 200,   // Top 6-10
  11-25: 150,  // Top 11-25
  26-50: 100   // Top 26-50
};

// Distribuido equitativamente entre miembros activos
```

#### Mentoría

```javascript
function awardMentorshipBonus(mentor, mentee) {
  // Cuando mentee completa 10 quizzes con >80% accuracy
  if (mentee.recentQuizzes >= 10 && mentee.avgAccuracy >= 80) {
    awardMLCoins(mentor, 50);
    notify(mentor, {
      type: 'MENTORSHIP_SUCCESS',
      mentee: mentee.username,
      bonus: 50
    });
  }
}
```

---

### 6. Eventos Especiales

**Fuente Ocasional de ML Coins (Variable, <5% del volumen anual)**

#### Eventos Temporales

```javascript
const SPECIAL_EVENTS = {
  DAILY_CHALLENGE: {
    participation: 50,
    completion: 100,
    perfect: 200
  },
  WEEKLY_TOURNAMENT: {
    participation: 100,
    top10: 500,
    winner: 1000
  },
  SEASONAL_EVENT: {
    participation: 200,
    milestones: [300, 500, 1000],
    completion: 2000
  },
  HOLIDAY_BONUS: {
    login: 100,        // Login durante holiday especial
    quiz: 150          // Completar quiz en holiday
  }
};
```

#### Temporadas (Seasons)

**Concepto Futuro:**
- Duración: 3 meses
- Tema rotativo (ej: "Temporada del Calendario Maya")
- Recompensas exclusivas de temporada
- Pass de temporada con track de recompensas
- Bonus final: 500-2000 ML Coins según progreso

---

## Mecanismos de Sumidero

### 1. Tienda de Power-ups

**Sumidero Principal (40-60% del gasto total)**

#### Catálogo de Power-ups

```javascript
const POWERUP_PRICES = {
  TIME_EXTENDER: {
    price: 50,
    description: '+30s tiempo en quiz',
    usage: 'SINGLE_USE'
  },
  HINT_HELPER: {
    price: 75,
    description: '1 pista gratis',
    usage: 'SINGLE_USE'
  },
  SKIP_QUESTION: {
    price: 80,
    description: 'Saltar 1 pregunta difícil',
    usage: 'SINGLE_USE'
  },
  SECOND_CHANCE: {
    price: 90,
    description: '2do intento en quiz fallido',
    usage: 'SINGLE_USE'
  },
  DOUBLE_COINS: {
    price: 100,
    description: '2x ML Coins en 1 quiz',
    usage: 'SINGLE_USE'
  },
  SHIELD: {
    price: 120,
    description: 'Proteger streak 1 día',
    usage: 'CONSUMABLE'
  },
  XP_BOOSTER: {
    price: 150,
    description: '+50% XP por 3 quizzes',
    usage: 'DURATION_BASED'
  },
  DIFFICULTY_REDUCER: {
    price: 200,
    description: 'Reducir dificultad 1 nivel',
    usage: 'SINGLE_USE'
  }
};
```

#### Descuentos por Rango

```javascript
function getPowerupPrice(powerupType, userRank) {
  const basePrice = POWERUP_PRICES[powerupType].price;
  const discount = RANK_DISCOUNTS[userRank] || 0;

  return Math.round(basePrice * (1 - discount));
}

const RANK_DISCOUNTS = {
  NACOM: 0,
  HOLCAN: 0,
  BATABOB: 0.10,       // 10% descuento
  NACOM_SUPREME: 0.20, // 20% descuento
  HALACH_UINIC: 0.30   // 30% descuento
};
```

#### Bundles y Ofertas

```javascript
const POWERUP_BUNDLES = {
  STARTER_PACK: {
    items: [
      {type: 'HINT_HELPER', quantity: 3},
      {type: 'TIME_EXTENDER', quantity: 3}
    ],
    individualPrice: 375, // (75 × 3) + (50 × 3)
    bundlePrice: 300,     // 20% descuento
    savings: 75
  },
  STREAK_PROTECTION_PACK: {
    items: [
      {type: 'SHIELD', quantity: 5},
      {type: 'SECOND_CHANCE', quantity: 3}
    ],
    individualPrice: 870,
    bundlePrice: 700,
    savings: 170
  },
  ELITE_PACK: {
    items: [
      {type: 'DOUBLE_COINS', quantity: 5},
      {type: 'XP_BOOSTER', quantity: 3},
      {type: 'DIFFICULTY_REDUCER', quantity: 2}
    ],
    individualPrice: 1350,
    bundlePrice: 1080, // 20% descuento
    savings: 270
  }
};
```

---

### 2. Personalización Visual

**Sumidero Secundario (10-15% del gasto total)**

#### Avatares

```javascript
const AVATAR_SHOP = {
  BASIC: {
    price: 200,
    rarity: 'COMMON',
    examples: ['Estudiante Maya', 'Escriba', 'Agricultor']
  },
  PREMIUM: {
    price: 500,
    rarity: 'UNCOMMON',
    examples: ['Guerrero Holcan', 'Sacerdote', 'Comerciante']
  },
  ELITE: {
    price: 1000,
    rarity: 'RARE',
    examples: ['Noble Batabob', 'Astrónomo', 'Arquitecto']
  },
  LEGENDARY: {
    price: 2500,
    rarity: 'LEGENDARY',
    examples: ['Halach Uinic', 'Kukulkán', 'Ix Chel']
  }
};
```

#### Marcos de Perfil

```javascript
const PROFILE_FRAMES = {
  SIMPLE: 150,          // Bordes geométricos simples
  GEOMETRIC: 300,       // Patrones geométricos Maya
  ORNATE: 500,          // Marcos elaborados con glifos
  ANIMATED: 800,        // Marcos con animaciones
  LEGENDARY: 1500       // Marcos únicos con efectos especiales
};
```

#### Efectos de Partículas

```javascript
const PARTICLE_EFFECTS = {
  SPARKLE: 300,         // Destellos básicos
  MAYA_GLYPHS: 600,     // Glifos flotantes
  STARS: 400,           // Estrellas Maya
  FIREFLIES: 500,       // Luciérnagas
  COSMIC: 1000          // Efectos cósmicos (calendario)
};
```

#### Temas de Interfaz

```javascript
const UI_THEMES = {
  CLASSIC: 0,           // Tema por defecto (gratis)
  NIGHT_MODE: 400,      // Modo oscuro
  JADE_GREEN: 600,      // Verde jade Maya
  SUNSET: 500,          // Atardecer en Tikal
  STARRY_NIGHT: 800,    // Noche estrellada (astronomía Maya)
  CUSTOM: 1200          // Customización completa de colores
};
```

---

### 3. Funciones Premium Temporales

**Sumidero Terciario (15-20% del gasto total)**

#### Acceso VIP

```javascript
const VIP_ACCESS = {
  ONE_DAY: {
    price: 500,
    duration: '1 day',
    benefits: [
      'Acceso anticipado a contenido nuevo',
      'Sin anuncios (si aplicable)',
      'Doble XP permanente durante duración',
      'Prioridad en matchmaking de torneos',
      'Badge VIP temporal'
    ]
  },
  SEVEN_DAYS: {
    price: 3000,       // ~14% descuento vs 7× daily
    duration: '7 days',
    savings: 500
  },
  THIRTY_DAYS: {
    price: 10000,      // ~33% descuento vs 30× daily
    duration: '30 days',
    savings: 5000
  }
};
```

#### Desbloqueo de Contenido

```javascript
const CONTENT_UNLOCKS = {
  EARLY_ACCESS_CHAPTER: 1000,  // Desbloquear capítulo antes de requisito
  ELITE_CHALLENGE_UNLOCK: 1500, // Acceso a challenge sin cumplir rango
  SECRET_LEVEL: 2000,           // Niveles secretos especiales
  BONUS_PRACTICE_MODE: 800      // Modo práctica sin límite
};
```

---

### 4. Funciones Sociales

**Sumidero Cuaternario (5-10% del gasto total)**

#### Gremios

```javascript
const GUILD_COSTS = {
  CREATE_GUILD: 1000,
  UPGRADE_TO_LEVEL_2: {
    price: 2500,
    benefits: [
      'Capacidad: 20 → 50 miembros',
      'Rol adicional: 2 líderes',
      'Eventos básicos desbloqueados'
    ]
  },
  UPGRADE_TO_LEVEL_3: {
    price: 5000,
    benefits: [
      'Capacidad: 50 → 100 miembros',
      'Roles: 5 líderes, 10 oficiales',
      'Eventos avanzados + torneos propios',
      'Sala de chat mejorada'
    ]
  },
  CUSTOM_GUILD_BANNER: 800,
  GUILD_ANNOUNCEMENT: 100  // Broadcast a todos los miembros
};
```

#### Social Gifting

```javascript
const GIFT_SYSTEM = {
  SMALL_GIFT: {
    price: 50,
    contains: '25 ML Coins para amigo'
  },
  MEDIUM_GIFT: {
    price: 100,
    contains: '1 random power-up para amigo'
  },
  LARGE_GIFT: {
    price: 200,
    contains: '100 ML Coins + 1 power-up para amigo'
  },
  EMOTE: {
    price: 75,
    description: 'Enviar emote especial a amigo'
  }
};
```

#### Torneos Privados

```javascript
const PRIVATE_TOURNAMENT = {
  SMALL: {
    price: 500,
    capacity: '5-10 jugadores',
    duration: '1 hora'
  },
  MEDIUM: {
    price: 1000,
    capacity: '11-25 jugadores',
    duration: '3 horas'
  },
  LARGE: {
    price: 2000,
    capacity: '26-50 jugadores',
    duration: '6 horas'
  }
};
```

---

### 5. Recuperación de Funciones

**Sumidero Adicional (5-10% del gasto total)**

#### Streak Recovery

```javascript
const STREAK_RECOVERY = {
  price: 200,
  restrictions: {
    minimumStreak: 20,        // Solo para streaks >20 días
    frequency: '1x per month',
    timeWindow: '24 hours'    // Debe usarse dentro de 24h de perder
  },
  effect: 'Restaurar streak al valor anterior'
};
```

#### Challenge Retry

```javascript
const CHALLENGE_RETRY = {
  price: 100,
  description: 'Reintentar challenge fallido inmediatamente',
  normalCooldown: '24 hours',
  withRetry: 'Instant retry'
};
```

#### Early Unlock

```javascript
const EARLY_UNLOCK = {
  QUIZ_UNLOCK: {
    price: 300,
    description: 'Desbloquear quiz sin cumplir requisito de rango'
  },
  ACHIEVEMENT_HINT: {
    price: 150,
    description: 'Revelar pista para logro secreto'
  }
};
```

---

## Control de Inflación

### Monitoreo Continuo

#### Métricas Clave

```javascript
const INFLATION_METRICS = {
  // Calculado diariamente
  DAILY_INFLATION: {
    formula: '(supply_today - supply_yesterday) / supply_yesterday',
    threshold: 0.15,  // 0.15% diario ≈ 4.5% mensual
    action: 'ALERT_IF_EXCEEDED'
  },

  // Calculado semanalmente
  WEEKLY_INFLATION: {
    formula: '(supply_week_end - supply_week_start) / supply_week_start',
    threshold: 0.8,   // 0.8% semanal ≈ 3.5% mensual
    action: 'ADJUST_IF_EXCEEDED'
  },

  // Calculado mensualmente
  MONTHLY_INFLATION: {
    formula: '(supply_month_end - supply_month_start) / supply_month_start',
    target: 3.0,      // 3% objetivo
    maxAllowed: 5.0,  // 5% máximo antes de intervención agresiva
    action: 'REBALANCE_IF_EXCEEDED'
  }
};
```

#### Cálculo de Supply

```sql
-- ML Coins Supply (total en circulación)
SELECT SUM(ml_balance) as total_supply
FROM users
WHERE account_status = 'ACTIVE';

-- Velocity (últimos 7 días)
SELECT
  SUM(amount) FILTER (WHERE type = 'SPEND') as total_spent,
  SUM(amount) FILTER (WHERE type = 'EARN') as total_earned,
  (SUM(amount) FILTER (WHERE type = 'SPEND') /
   NULLIF(SUM(amount) FILTER (WHERE type = 'EARN'), 0)) as velocity
FROM ml_transactions
WHERE created_at > NOW() - INTERVAL '7 days';
```

---

### Sistema de Ajuste Automático

#### Ajuste Logarítmico de Recompensas

```javascript
function getInflationAdjustmentFactor() {
  const currentInflation = calculateMonthlyInflation();
  const targetInflation = 3.0; // 3%

  if (currentInflation <= targetInflation) {
    return 1.0; // Sin ajuste
  }

  // Ajuste logarítmico
  const factor = 1 / (1 + Math.log10(1 + currentInflation / targetInflation));

  // Limitar factor entre 0.5 y 1.0 (máximo -50% reducción)
  return Math.max(0.5, Math.min(1.0, factor));
}

// Aplicado a todas las fuentes de ingreso
function awardMLCoins(user, baseAmount, source) {
  const adjustedAmount = Math.round(baseAmount * getInflationAdjustmentFactor());

  // Log para analytics
  logTransaction({
    user: user.id,
    baseAmount: baseAmount,
    adjustedAmount: adjustedAmount,
    adjustmentFactor: getInflationAdjustmentFactor(),
    source: source,
    timestamp: new Date()
  });

  user.mlBalance += adjustedAmount;
  return adjustedAmount;
}
```

#### Ajuste de Precios de Sumideros

```javascript
function adjustSinkPrices(velocityData) {
  const velocity = velocityData.current;

  if (velocity < 0.8) {
    // Economía estancada - hacer sumideros más atractivos
    return {
      discount: 0.10,  // 10% descuento temporal en tienda
      duration: '7 days',
      featuredItems: selectLowUsageItems(),
      announcement: 'Special Sale: 10% off all power-ups!'
    };
  }

  if (velocity > 1.2) {
    // Economía acelerada - aumentar precios sutilmente
    // (Raramente usado, preferimos aumentar fuentes)
    return {
      priceIncrease: 1.05,  // 5% aumento
      duration: '7 days',
      targetItems: selectHighDemandItems()
    };
  }

  return null; // Sin ajuste
}
```

---

### Alertas y Notificaciones

#### Sistema de Alertas para Administradores

```javascript
const ALERT_THRESHOLDS = {
  INFLATION_HIGH: {
    condition: 'monthlyInflation > 4.0',
    severity: 'WARNING',
    action: 'Review and prepare manual adjustments',
    recipients: ['game-designer', 'product-owner']
  },
  INFLATION_CRITICAL: {
    condition: 'monthlyInflation > 6.0',
    severity: 'CRITICAL',
    action: 'Emergency rebalancing required',
    recipients: ['game-designer', 'product-owner', 'cto']
  },
  VELOCITY_LOW: {
    condition: 'velocity < 0.6',
    severity: 'WARNING',
    action: 'Consider promotions or new sink items',
    recipients: ['game-designer', 'marketing']
  },
  VELOCITY_HIGH: {
    condition: 'velocity > 1.4',
    severity: 'WARNING',
    action: 'Consider increasing earning rates',
    recipients: ['game-designer']
  },
  GINI_HIGH: {
    condition: 'giniCoefficient > 0.50',
    severity: 'WARNING',
    action: 'Wealth inequality increasing, review new user bonuses',
    recipients: ['game-designer', 'product-owner']
  }
};
```

---

## Velocidad Económica

### Definición y Objetivos

**Velocidad Económica:**
```
V = ML_gastado / ML_ganado (período de 7 días)
```

**Interpretación:**
- **V = 0.8-1.2:** Ideal - Balance saludable
- **V < 0.8:** Acumulación excesiva - Tienda poco atractiva
- **V > 1.2:** Gasto excesivo - Usuarios quedando sin fondos

### Tracking por Segmentos

```javascript
function calculateVelocityBySegment() {
  const segments = ['NACOM', 'HOLCAN', 'BATABOB', 'NACOM_SUPREME', 'HALACH_UINIC'];

  segments.forEach(segment => {
    const users = getUsersByRank(segment);
    const earned = sumMLEarned(users, '7 days');
    const spent = sumMLSpent(users, '7 days');
    const velocity = spent / earned;

    logMetric({
      segment: segment,
      velocity: velocity,
      earned: earned,
      spent: spent,
      userCount: users.length,
      timestamp: new Date()
    });

    // Alertar si segmento fuera de rango
    if (velocity < 0.7 || velocity > 1.3) {
      alertSegmentVelocityAnomaly(segment, velocity);
    }
  });
}
```

### Análisis de Tendencias

```sql
-- Velocidad histórica (últimos 30 días)
WITH daily_metrics AS (
  SELECT
    DATE(created_at) as date,
    SUM(CASE WHEN type = 'EARN' THEN amount ELSE 0 END) as earned,
    SUM(CASE WHEN type = 'SPEND' THEN amount ELSE 0 END) as spent
  FROM ml_transactions
  WHERE created_at > NOW() - INTERVAL '30 days'
  GROUP BY DATE(created_at)
),
rolling_velocity AS (
  SELECT
    date,
    SUM(spent) OVER (ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) as spent_7d,
    SUM(earned) OVER (ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) as earned_7d,
    (SUM(spent) OVER (ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) /
     NULLIF(SUM(earned) OVER (ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 0)) as velocity
  FROM daily_metrics
)
SELECT * FROM rolling_velocity
ORDER BY date DESC;
```

---

## Dashboard de Monitoreo

### Dashboard Administrativo

#### Sección 1: Métricas de Inflación

**Visualizaciones:**
- Gráfica de línea: Inflación mensual (últimos 12 meses)
- Gauge: Inflación actual vs objetivo (3%)
- Alerta: Color coding (verde <3%, amarillo 3-5%, rojo >5%)

**Datos Mostrados:**
```
Inflación Actual: 2.1% ✓
Target: <3.0%
Tendencia: -0.3% vs mes anterior
Ajuste Activo: Ninguno (factor 1.0x)
```

#### Sección 2: Velocidad Económica

**Visualizaciones:**
- Gráfica de línea: Velocidad últimos 30 días
- Gauge: Velocidad actual (0.8-1.2 rango ideal)
- Breakdown: Velocidad por segmento de rango

**Datos Mostrados:**
```
Velocidad Global: 1.05 ✓
Rango Saludable: 0.8 - 1.2
ML Ganados (7d): 2,450,000
ML Gastados (7d): 2,572,500

Por Segmento:
- Nacom: 0.92
- Holcan: 1.08
- Batabob: 1.15
- Nacom Supreme: 1.02
- Halach Uinic: 0.88
```

#### Sección 3: Distribución de Riqueza

**Visualizaciones:**
- Curva de Lorenz (distribución de ML Coins)
- Gini Coefficient: 0.38 ✓
- Percentiles: P10, P25, P50, P75, P90, P99

**Datos Mostrados:**
```
Gini Coefficient: 0.38 ✓
Target: <0.45

Balance por Percentil:
- P10: 50 ML
- P25: 350 ML
- P50: 1,200 ML (mediana)
- P75: 3,500 ML
- P90: 8,200 ML
- P99: 25,000 ML
```

#### Sección 4: Fuentes y Sumideros

**Visualizaciones:**
- Pie chart: Distribución de fuentes de ingreso
- Pie chart: Distribución de gastos
- Bar chart: Top 10 items más comprados

**Datos Mostrados:**
```
Fuentes (últimos 7 días):
- Quizzes: 68% (1,666,000 ML)
- Streaks: 12% (294,000 ML)
- Logros: 11% (269,500 ML)
- Leaderboards: 6% (147,000 ML)
- Gremios: 3% (73,500 ML)

Sumideros (últimos 7 días):
- Power-ups: 52% (1,337,700 ML)
- Personalización: 13% (334,425 ML)
- Premium VIP: 18% (463,050 ML)
- Funciones Sociales: 9% (231,525 ML)
- Recuperación: 8% (205,800 ML)
```

#### Sección 5: Alertas y Acciones

**Panel de Alertas:**
```
No active alerts ✓

Últimas Acciones Automáticas:
- 2025-10-25: Velocity adjustment - 10% discount on low-usage power-ups
- 2025-10-20: Inflation adjustment factor: 1.0x → 0.95x
- 2025-10-15: New user bonus increased to 150 ML (Gini mitigation)
```

---

### Dashboard de Usuario

#### Balance y Transacciones

**Visualización Principal:**
```
ML Coins Balance: 2,450 ML

Histórico (últimos 30 días):
Ganados: 3,200 ML
Gastados: 2,100 ML
Neto: +1,100 ML
```

**Gráfica:** Balance histórico (línea temporal)

#### Comparación con Promedio

```
Tu Velocidad: 0.95
Promedio Plataforma: 1.05
Análisis: Estás ahorrando más que el promedio (+10%)

Tu Balance: 2,450 ML
Mediana Plataforma: 1,200 ML
Percentil: 72nd (top 28%)
```

#### Fuentes de Ingreso Personales

**Desglose (últimos 7 días):**
```
Quizzes: 450 ML (64%)
Streaks: 100 ML (14%)
Logros: 100 ML (14%)
Leaderboards: 50 ML (7%)
Total: 700 ML
```

#### Gastos Personales

**Desglose (últimos 7 días):**
```
Power-ups: 350 ML (70%)
- Double Coins: 200 ML
- Hint Helper: 150 ML

Personalización: 100 ML (20%)
- Avatar: 100 ML

Gremio: 50 ML (10%)
Total: 500 ML
```

#### Proyecciones

```
A tu ritmo actual:
- Ganas ~700 ML/semana
- Gastas ~500 ML/semana
- Ahorro neto: ~200 ML/semana

Proyección 30 días:
Balance estimado: 3,250 ML

Suficiente para:
- 65× Hint Helper
- 32× Double Coins
- 21× XP Booster
- 1× Avatar Premium
```

---

## Especificaciones Técnicas

### Modelo de Datos

```typescript
interface MLTransaction {
  id: string;
  userId: string;
  type: 'EARN' | 'SPEND';
  amount: number;
  source: string; // 'QUIZ', 'ACHIEVEMENT', 'POWERUP_PURCHASE', etc.
  metadata: {
    quizId?: string;
    achievementId?: string;
    itemPurchased?: string;
    adjustmentFactor?: number; // Para tracking de inflación
  };
  balanceBefore: number;
  balanceAfter: number;
  createdAt: Date;
}

interface UserEconomy {
  userId: string;
  mlBalance: number;
  totalEarned: number; // Lifetime
  totalSpent: number;  // Lifetime
  velocityPersonal: number; // Calculado 7 días
  percentile: number; // Posición en distribución de riqueza
  lastTransaction: Date;
}

interface EconomyMetrics {
  date: Date;
  totalSupply: number;
  dailyInflation: number;
  weeklyInflation: number;
  monthlyInflation: number;
  velocity: number;
  giniCoefficient: number;
  adjustmentFactor: number; // Factor de ajuste activo
  alertsActive: string[];
}
```

### API Endpoints

#### POST /api/coins/earn

Registrar ganancia de ML Coins.

**Request:**
```json
{
  "userId": "user123",
  "amount": 45,
  "source": "QUIZ",
  "metadata": {
    "quizId": "quiz789",
    "difficulty": "HARD",
    "accuracy": 100,
    "rankMultiplier": 1.5
  }
}
```

**Response:**
```json
{
  "success": true,
  "transaction": {
    "id": "txn_abc123",
    "amountEarned": 45,
    "adjustmentFactor": 1.0,
    "balanceBefore": 1200,
    "balanceAfter": 1245
  },
  "animation": {
    "type": "COIN_GAIN",
    "amount": 45,
    "source": "Perfect quiz!"
  }
}
```

#### POST /api/coins/spend

Registrar gasto de ML Coins.

**Request:**
```json
{
  "userId": "user123",
  "amount": 100,
  "item": "DOUBLE_COINS_POWERUP",
  "quantity": 1
}
```

**Response:**
```json
{
  "success": true,
  "transaction": {
    "id": "txn_def456",
    "amountSpent": 100,
    "balanceBefore": 1245,
    "balanceAfter": 1145
  },
  "itemGranted": {
    "type": "DOUBLE_COINS",
    "quantity": 1,
    "expiresAt": null
  }
}
```

#### GET /api/coins/balance

Obtener balance actual.

**Response:**
```json
{
  "userId": "user123",
  "mlBalance": 1145,
  "totalEarned": 12450,
  "totalSpent": 11305,
  "velocityPersonal": 0.95,
  "percentile": 72,
  "lastUpdated": "2025-10-28T15:30:00Z"
}
```

#### GET /api/coins/transactions

Historial de transacciones.

**Query Params:**
- `limit`: Number (default 50, max 200)
- `offset`: Number
- `type`: 'EARN' | 'SPEND' | 'ALL' (default ALL)
- `dateFrom`: ISO Date
- `dateTo`: ISO Date

**Response:**
```json
{
  "transactions": [
    {
      "id": "txn_def456",
      "type": "SPEND",
      "amount": 100,
      "source": "POWERUP_PURCHASE",
      "item": "DOUBLE_COINS",
      "balanceAfter": 1145,
      "createdAt": "2025-10-28T15:00:00Z"
    },
    {
      "id": "txn_abc123",
      "type": "EARN",
      "amount": 45,
      "source": "QUIZ",
      "balanceAfter": 1245,
      "createdAt": "2025-10-28T14:30:00Z"
    }
    // ... more transactions
  ],
  "pagination": {
    "total": 342,
    "limit": 50,
    "offset": 0,
    "hasMore": true
  }
}
```

#### GET /api/coins/analytics

Métricas personales y comparaciones.

**Response:**
```json
{
  "personal": {
    "velocityLast7Days": 0.95,
    "earnedLast7Days": 700,
    "spentLast7Days": 665,
    "topSources": [
      {"source": "QUIZ", "amount": 450, "percentage": 64},
      {"source": "STREAK", "amount": 100, "percentage": 14}
    ],
    "topSpends": [
      {"item": "DOUBLE_COINS", "amount": 200, "percentage": 30},
      {"item": "HINT_HELPER", "amount": 150, "percentage": 23}
    ]
  },
  "comparison": {
    "platformVelocity": 1.05,
    "yourVelocity": 0.95,
    "medianBalance": 1200,
    "yourBalance": 1145,
    "percentile": 72
  },
  "projection": {
    "weeklyEarnings": 700,
    "weeklySpending": 665,
    "weeklyNet": 35,
    "balanceIn30Days": 1285
  }
}
```

#### GET /api/admin/economy/metrics

Métricas económicas globales (admin only).

**Response:**
```json
{
  "snapshot": {
    "totalSupply": 45250000,
    "activeUsers": 12500,
    "avgBalance": 3620,
    "medianBalance": 1200
  },
  "inflation": {
    "daily": 0.12,
    "weekly": 0.76,
    "monthly": 2.1,
    "target": 3.0,
    "adjustmentFactor": 1.0
  },
  "velocity": {
    "global": 1.05,
    "byRank": {
      "NACOM": 0.92,
      "HOLCAN": 1.08,
      "BATABOB": 1.15,
      "NACOM_SUPREME": 1.02,
      "HALACH_UINIC": 0.88
    }
  },
  "distribution": {
    "giniCoefficient": 0.38,
    "percentiles": {
      "p10": 50,
      "p25": 350,
      "p50": 1200,
      "p75": 3500,
      "p90": 8200,
      "p99": 25000
    }
  },
  "sources": {
    "QUIZ": {"amount": 1666000, "percentage": 68},
    "STREAK": {"amount": 294000, "percentage": 12},
    "ACHIEVEMENT": {"amount": 269500, "percentage": 11}
  },
  "sinks": {
    "POWERUP": {"amount": 1337700, "percentage": 52},
    "VIP": {"amount": 463050, "percentage": 18},
    "CUSTOMIZATION": {"amount": 334425, "percentage": 13}
  },
  "alerts": []
}
```

---

## Analytics y Métricas

### KPIs Económicos (Actual vs Objetivo)

```
OBJETIVO          ACTUAL (4 semanas)    STATUS
-------------------------------------------------
Inflación:        <3%/mes → 2.1%/mes      ✓
Velocity:         0.8-1.2 → 1.05          ✓
Gini:             <0.45   → 0.38          ✓
Engagement:       >70%    → 76%           ✓
Supply Estable:   Sí      → Sí            ✓
```

### Cohort Analysis

**ML Coins Earned by User Cohort:**

```
Cohort         Week 1   Week 2   Week 3   Week 4
----------------------------------------------------
New Users      450      620      780      850
Week 2 Users   -        580      750      820
Week 3 Users   -        -        700      800
Week 4 Users   -        -        -        750

Patrón: Incremento ~15-20% en earning por semana de experiencia
```

### Conversion Funnel (Earning → Spending)

```
Total ML Earned: 2,450,000
├─ Spent on Power-ups: 1,337,700 (54.6%)
├─ Spent on Premium: 463,050 (18.9%)
├─ Spent on Customization: 334,425 (13.7%)
├─ Spent on Social: 231,525 (9.5%)
├─ Spent on Recovery: 205,800 (8.4%)
└─ Saved/Unspent: 122,500 (5.0%)

Conclusion: 95% de ML ganados se reinvierten en la economía ✓
```

### Item Popularity

**Top 10 Power-ups por Volumen de Compra:**

```
1. Double Coins: 43% de compras (más popular)
2. XP Booster: 18%
3. Hint Helper: 12%
4. Shield: 9%
5. Second Chance: 7%
6. Time Extender: 5%
7. Skip Question: 4%
8. Difficulty Reducer: 2%
```

**ROI Percibido por Usuarios:**
- Double Coins: 92% lo consideran "worth it"
- XP Booster: 88%
- Shield: 95% (highest satisfaction)
- Difficulty Reducer: 65% (lowest, rebalanceo considerado)

---

## Balanceo y Ajustes

### Historial de Cambios

**v1.0 (Launch - 2025-10-01):**
- Recompensa base quiz: 15 ML
- Precios power-ups: Como especificado
- Sin ajuste de inflación activo

**v1.1 (2025-10-15):**
- Ajuste: New user bonus 100 → 150 ML
- Razón: Gini coefficient 0.42 → 0.38 (mejorado)

**v1.2 (2025-10-22):**
- Ajuste: Shield power-up 150 → 120 ML (-20%)
- Razón: Baja adopción, aumentar accessibility

**v1.3 (2025-10-25):**
- Ajuste: 10% discount on low-usage power-ups (temporal)
- Razón: Velocity 0.92 → 1.05 (corregido)

### Ajustes Futuros Planificados

**Corto Plazo (próximas 2 semanas):**
- Revisar pricing de Difficulty Reducer (low satisfaction)
- Considerar nuevo bundle de power-ups sociales
- A/B test: Aumentar perfect score bonus 50% → 75%

**Medio Plazo (1-2 meses):**
- Introducir "Daily Deals" rotativas (random power-ups -20%)
- Lanzar sistema de temporadas con track de recompensas
- Expandir opciones de personalización (más avatares)

**Largo Plazo (3-6 meses):**
- Mercado secundario de items cosméticos (user-to-user trading)
- Premium currency alternativa (solo comprable con dinero real)
- Sistema de "Heirloom" items (transferibles entre prestigios)

---

## Apéndices

### Glosario Económico

| Término | Definición |
|---------|------------|
| **Inflación** | Incremento porcentual en supply de ML Coins en período |
| **Velocity** | Ratio de ML gastados vs ganados |
| **Gini Coefficient** | Medida de desigualdad económica (0-1) |
| **Source** | Mecanismo que introduce ML Coins en economía |
| **Sink** | Mecanismo que remueve ML Coins de circulación |
| **Supply** | Total de ML Coins existentes en cuentas activas |
| **Adjustment Factor** | Multiplicador aplicado a rewards para controlar inflación |

### Fórmulas de Referencia

**Inflación Mensual:**
```
I = ((S_end - S_start) / S_start) × 100
Donde:
  I = Inflación (%)
  S_end = Supply al final del mes
  S_start = Supply al inicio del mes
```

**Velocidad Económica:**
```
V = Spent / Earned (período 7 días)
```

**Gini Coefficient:**
```
G = (Σ(2i - n - 1) × x_i) / (n × Σx_i)
Donde:
  i = rank del usuario (1 a n)
  n = total usuarios
  x_i = balance de usuario i
```

**Adjustment Factor:**
```
A = 1 / (1 + log10(1 + I_current / I_target))
Donde:
  I_current = Inflación actual
  I_target = Inflación objetivo (3%)
```

---

**Mantenido por:** Game Designer + Economy Analyst
**Próxima revisión:** 2025-11-05 (semanal)
**Contacto:** economy@gamilit.com
