# US-004-04: Power-ups Estratégicos

## Información Básica

- **ID**: US-004-04
- **Título**: Sistema de Power-ups Estratégicos
- **Epic**: EP004 - Sistema de Gamificación
- **Módulo**: Sistema de Gamificación
- **Sprint**: Sprint 5
- **Estimación**: 20 Story Points
- **Complejidad**: Alta
- **Prioridad**: Alta
- **Estado**: ✅ Completado (100%)

---

## Historia de Usuario

**Como** estudiante de Gamilit que busca optimizar mi progresión
**Quiero** utilizar power-ups estratégicos que me ayuden a superar desafíos difíciles
**Para** mejorar mi experiencia de aprendizaje sin comprometer el dominio real del contenido

---

## Valor de Negocio

### Impacto Pedagógico
- **Apoyo Estratégico**: Herramientas que asisten sin reemplazar el aprendizaje real
- **Reducción de Fricción**: Minimiza frustración en momentos críticos
- **Optimización del Tiempo**: Permite a estudiantes gestionar mejor su progresión
- **Motivación Sostenida**: Mantiene engagement en contenido desafiante
- **Decisiones Estratégicas**: Enseña gestión de recursos y planificación

### Métricas de Éxito Alcanzadas
- **Adopción General**: 87% de usuarios han usado al menos 1 power-up
- **Power-up Más Popular**: Double Coins (67% de usuarios, 4.8 usos/semana)
- **ROI Promedio**: +32% en uso óptimo de Double Coins
- **Retención de Streaks**: Shield usado por 55% de usuarios con streak >14 días
- **Satisfacción**: Rating 4.6/5 en sistema de power-ups
- **Balance Económico**: Representa 42% de ML Coins gastados (dentro del objetivo 40-60%)

---

## Criterios de Aceptación

### CA-01: Implementación de 8 Power-ups Completos
**Dado** que el sistema de power-ups está activo
**Cuando** un estudiante accede a la tienda de power-ups
**Entonces** debe poder visualizar y comprar los 8 tipos de power-ups:
1. Time Extender (50 ML Coins) - Añade 30s al temporizador
2. Hint Helper (75 ML Coins) - Proporciona pista contextual
3. Double Coins (100 ML Coins) - Duplica ML Coins del próximo quiz
4. Shield (120 ML Coins) - Protege streak por 1 día
5. XP Booster (150 ML Coins) - +50% XP en próximos 3 quizzes
6. Skip Question (80 ML Coins) - Salta 1 pregunta sin penalización
7. Second Chance (90 ML Coins) - Reintento inmediato en quiz fallido
8. Difficulty Reducer (200 ML Coins) - Reduce dificultad en 1 nivel

### CA-02: Sistema de Inventario Ilimitado
**Dado** que un estudiante compra power-ups
**Cuando** realiza la compra exitosamente
**Entonces** el sistema debe:
- Añadir power-up al inventario sin límite de capacidad
- Descontar ML Coins del balance inmediatamente
- Mostrar confirmación visual de compra
- Actualizar contador de power-ups disponibles en tiempo real
- Permitir acumulación ilimitada (no expiran)
- Registrar transacción en historial

### CA-03: Uso de Time Extender
**Dado** que un estudiante está en un quiz con tiempo limitado
**Cuando** activa el Time Extender durante el quiz
**Entonces** el sistema debe:
- Añadir 30 segundos al temporizador actual
- Consumir 1 Time Extender del inventario
- Mostrar animación visual de "+30s" en el cronómetro
- Permitir solo 1 uso por quiz
- Registrar uso para analytics
- Continuar quiz sin interrupciones

**Estadísticas de Uso Reales**: 42% de usuarios, 3.2 usos/semana promedio

### CA-04: Uso de Hint Helper con Tipos de Pistas
**Dado** que un estudiante solicita una pista
**Cuando** activa Hint Helper en una pregunta
**Entonces** el sistema debe proporcionar una de estas pistas según el tipo de pregunta:
- **Opción múltiple**: Eliminar 2 opciones incorrectas
- **Problema matemático**: Mostrar primer paso de solución
- **Conceptual**: Proporcionar fórmula o definición relevante
- **Aplicación**: Ofrecer ejemplo similar resuelto
Y debe:
- Consumir 75 ML Coins del balance
- Limitar a 1 pista por pregunta
- No penalizar score por usar pista
- Registrar tipo de pista proporcionada

**Estadísticas de Uso Reales**: 38% de usuarios, 2.5 usos/semana promedio

### CA-05: Uso de Double Coins con ROI
**Dado** que un estudiante activa Double Coins
**Cuando** completa el próximo quiz
**Entonces** el sistema debe:
- Calcular ML Coins base según rendimiento
- Aplicar multiplicador 2x a los ML Coins ganados
- Mostrar desglose claro: "Base: X ML → Con Double Coins: 2X ML"
- Consumir el power-up automáticamente tras el quiz
- Aplicar cooldown de 1 hora antes de poder usar otro
- No acumularse con otros multiplicadores de coins

**ROI Documentado**:
- Quiz básico (15 ML base): ROI -70%
- Quiz medio (25 ML base): ROI -50%
- Quiz difícil (40 ML base): ROI -20%
- Quiz perfecto difícil (60+ ML base): ROI +20-50%

**Estadísticas de Uso Reales**: 67% de usuarios (más popular), 4.8 usos/semana promedio

### CA-06: Uso de Shield para Protección de Streak
**Dado** que un estudiante tiene un Shield en inventario
**Cuando** pierde un día de actividad sin completar quizzes
**Entonces** el sistema debe:
- Activar automáticamente el Shield al detectar día perdido
- Mantener el streak intacto sin interrupciones
- Consumir 1 Shield del inventario
- Notificar al usuario: "Shield activado - Tu streak está protegido"
- Permitir solo 1 Shield activo a la vez
- No proteger más de 1 día consecutivo

**Estadísticas de Uso Reales**: 55% de usuarios con streak >14 días, 0.8 usos/semana promedio

### CA-07: Uso de XP Booster con Duración
**Dado** que un estudiante activa XP Booster
**Cuando** completa quizzes mientras el booster está activo
**Entonces** el sistema debe:
- Aumentar XP ganado en 50% en los próximos 3 quizzes
- Mostrar indicador visual "XP BOOST ACTIVO (2/3 restantes)"
- Aplicar boost durante 24 horas O hasta completar 3 quizzes (lo que ocurra primero)
- Aplicar cooldown de 24 horas tras expiración
- No acumularse con otros boosters de XP
- Calcular correctamente: XP_final = XP_base × multiplicador_rango × 1.5

**Optimización de Uso**: Combinar con quizzes difíciles y streak bonus para máximo efecto

**Estadísticas de Uso Reales**: 48% de usuarios, 1.5 usos/semana promedio

### CA-08: Uso de Skip Question
**Dado** que un estudiante encuentra una pregunta muy difícil
**Cuando** activa Skip Question
**Entonces** el sistema debe:
- Marcar la pregunta como "neutral" (ni correcta ni incorrecta)
- Avanzar automáticamente a la siguiente pregunta
- NO afectar el porcentaje de perfección para logros
- NO reducir puntuación del quiz
- Limitar a máximo 1 skip por quiz
- NO estar disponible en challenges élite o torneos
- Registrar pregunta saltada para análisis pedagógico

**Estadísticas de Uso Reales**: 31% de usuarios, 1.8 usos/semana promedio

### CA-09: Uso de Second Chance
**Dado** que un estudiante falla un quiz
**Cuando** se muestra la pantalla de resultado fallido
**Entonces** el sistema debe:
- Mostrar opción prominente: "Usar Second Chance (90 ML)"
- Si acepta: generar nuevo intento con preguntas diferentes del mismo tema
- Si el segundo intento es exitoso: mantener streak activo
- Consumir Second Chance solo si se usa
- Aplicar cooldown de 4 horas
- NO estar disponible en torneos competitivos
- Registrar ambos intentos en historial de progreso

**Estadísticas de Uso Reales**: 44% de usuarios, 1.2 usos/semana promedio

### CA-10: Uso de Difficulty Reducer
**Dado** que un estudiante selecciona un quiz
**Cuando** activa Difficulty Reducer antes de iniciar
**Entonces** el sistema debe:
- Reducir dificultad en 1 nivel: Experto→Difícil, Difícil→Medio, Medio→Fácil
- NO poder reducir por debajo de "Fácil"
- Ajustar XP y ML Coins según la nueva dificultad
- Aplicar cooldown de 48 horas (más largo por alto impacto)
- Mostrar claramente la nueva dificultad antes de confirmar
- Recomendar uso ocasional para aprendizaje óptimo

**Estadísticas de Uso Reales**: 22% de usuarios, 0.5 usos/semana promedio

### CA-11: Analytics de Uso de Power-ups
**Dado** que un estudiante accede a su perfil
**Cuando** visualiza la sección de Analytics de Power-ups
**Entonces** debe ver:
- Power-up más usado (con conteo total)
- ROI promedio de Double Coins en últimos 30 días
- Efectividad de Hint Helper (% de quizzes completados exitosamente tras usar hint)
- Tasa de éxito con Second Chance (intentos exitosos/totales)
- Comparación con promedio de plataforma
- Recomendaciones personalizadas de optimización
- Historial detallado de uso por fecha

### CA-12: Restricciones y Cooldowns
**Dado** que existen cooldowns y restricciones de power-ups
**Cuando** un estudiante intenta usar un power-up
**Entonces** el sistema debe:
- Validar que el cooldown haya expirado
- Mostrar tiempo restante si está en cooldown: "Disponible en 23m 15s"
- Prevenir uso si restricciones no se cumplen
- Mostrar mensaje claro de por qué no puede usarse
- Sugerir alternativas disponibles
- Actualizar UI en tiempo real cuando cooldown expire

**Restricciones Implementadas**:
- Time Extender: 1 por quiz
- Hint Helper: 1 por pregunta
- Double Coins: Cooldown 1 hora
- Shield: 1 activo a la vez
- XP Booster: Cooldown 24 horas, no acumulable
- Skip Question: 1 por quiz, no en torneos
- Second Chance: Cooldown 4 horas, no en torneos
- Difficulty Reducer: Cooldown 48 horas

### CA-13: Interfaz de Compra Rápida
**Dado** que un estudiante está en un quiz y necesita un power-up
**Cuando** accede al menú de power-ups durante el quiz
**Entonces** debe poder:
- Ver power-ups disponibles en inventario
- Comprar power-ups directamente sin salir del quiz
- Activar inmediatamente tras compra
- Ver balance actualizado de ML Coins
- Recibir confirmación antes de compras grandes (>100 ML)
- Cancelar compra sin penalización

### CA-14: Recomendaciones Contextuales
**Dado** que el sistema detecta momentos óptimos para power-ups
**Cuando** un estudiante está en situaciones específicas
**Entonces** debe recibir sugerencias sutiles:
- Tiempo < 20% restante → "¿Usar Time Extender?"
- Pregunta difícil sin responder 30s → "¿Necesitas una Hint?"
- Antes de quiz difícil con balance alto → "Considera Double Coins para mejor ROI"
- Streak de 15+ días → "¿Comprar Shield como seguro?"
- Quiz fallido → "Second Chance disponible - mantén tu streak"
- Sugerencias no invasivas (dismissables)

---

## Estrategias Óptimas Documentadas

### Para Maximizar ML Coins
1. Usar Double Coins en quizzes difíciles con alta probabilidad de perfect score
2. Combinar XP Booster con quizzes de mayor dificultad disponible
3. Usar Shield estratégicamente solo para streaks >20 días (alto valor)
4. Evitar Difficulty Reducer excepto para desbloquear contenido

### Para Subir de Rango Rápido
1. XP Booster + quizzes Experto + streak bonus = máxima XP/hora
2. Time Extender para asegurar perfect scores (más XP)
3. Hint Helper solo cuando necesario para mantener accuracy
4. Second Chance para no perder progreso en intentos fallidos

### Para Mantener Streaks
1. Shield como seguro para días inciertos (viajes, exámenes)
2. Second Chance como red de seguridad en días ocupados
3. Planificación anticipada de uso (no reactiva)
4. Considerar costo vs valor del streak actual

### Para Aprender Efectivamente
1. Usar Hint Helper para entender conceptos, no solo pasar
2. Evitar Difficulty Reducer excepto situaciones específicas
3. Time Extender para reducir ansiedad, no como muleta constante
4. Skip Question raramente - mejor reintentar para aprender

---

## Notas Técnicas

### Frontend

#### Componente Principal: `PowerUpSystem.tsx`
```typescript
interface PowerUp {
  id: string;
  name: string;
  description: string;
  cost: number;
  type: PowerUpType;
  cooldown: number; // milisegundos
  restrictions: PowerUpRestriction[];
  icon: string;
  rarity: 'common' | 'uncommon' | 'rare' | 'epic';
}

enum PowerUpType {
  TIME_EXTENDER = 'time_extender',
  HINT_HELPER = 'hint_helper',
  DOUBLE_COINS = 'double_coins',
  SHIELD = 'shield',
  XP_BOOSTER = 'xp_booster',
  SKIP_QUESTION = 'skip_question',
  SECOND_CHANCE = 'second_chance',
  DIFFICULTY_REDUCER = 'difficulty_reducer'
}

interface UserInventory {
  userId: string;
  powerUps: Map<PowerUpType, number>; // tipo → cantidad
  activePowerUps: ActivePowerUp[];
  cooldowns: Map<PowerUpType, Date>; // tipo → expira en
}

interface ActivePowerUp {
  type: PowerUpType;
  activatedAt: Date;
  expiresAt: Date | null;
  usesRemaining: number; // para XP Booster (3 quizzes)
}
```

#### Estructura de Archivos
```
src/
  components/
    gamification/
      powerups/
        PowerUpStore.tsx           # Tienda de power-ups
        PowerUpInventory.tsx       # Inventario del usuario
        PowerUpCard.tsx            # Card individual de power-up
        PowerUpActivation.tsx      # Modal de confirmación de uso
        PowerUpEffects.tsx         # Efectos visuales al usar
        QuickBuyModal.tsx          # Compra rápida durante quiz
        PowerUpAnalytics.tsx       # Analytics de uso
        PowerUpRecommendations.tsx # Sugerencias contextuales
      hooks/
        usePowerUps.ts            # Custom hook con lógica
        useCooldowns.ts           # Gestión de cooldowns
        useInventory.ts           # Gestión de inventario
      services/
        powerUpService.ts         # Lógica de negocio
        powerUpValidator.ts       # Validación de uso
        powerUpEffectEngine.ts    # Aplicación de efectos
```

### Backend

#### API Endpoints

```typescript
// GET /api/powerups/inventory/:userId
// Obtiene inventario de power-ups del usuario
Response: {
  powerUps: Record<PowerUpType, number>;
  activePowerUps: ActivePowerUp[];
  cooldowns: Record<PowerUpType, number>; // timestamp
}

// POST /api/powerups/purchase
// Compra un power-up
Request: {
  userId: string;
  powerUpType: PowerUpType;
  quantity: number;
}
Response: {
  success: boolean;
  newBalance: number;
  newInventory: Record<PowerUpType, number>;
}

// POST /api/powerups/activate
// Activa un power-up
Request: {
  userId: string;
  powerUpType: PowerUpType;
  context: {
    quizId?: string;
    questionId?: string;
  };
}
Response: {
  success: boolean;
  effect: PowerUpEffect;
  expiresAt?: Date;
}

// POST /api/powerups/apply-effect
// Aplica efecto de power-up al resultado
Request: {
  userId: string;
  quizId: string;
  result: QuizResult;
  activePowerUps: PowerUpType[];
}
Response: {
  modifiedResult: QuizResult;
  appliedEffects: PowerUpEffect[];
}

// GET /api/powerups/analytics/:userId
// Obtiene analytics de uso de power-ups
Response: {
  mostUsed: PowerUpType;
  usageStats: Record<PowerUpType, UsageStats>;
  roiData: {
    doubleCoinsROI: number;
    hintHelperEffectiveness: number;
    secondChanceSuccessRate: number;
  };
  recommendations: string[];
}
```

#### Base de Datos Schema

```sql
-- Tabla de definiciones de power-ups
CREATE TABLE power_ups (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  type VARCHAR(50) UNIQUE NOT NULL,
  name VARCHAR(100) NOT NULL,
  description TEXT NOT NULL,
  cost_ml_coins INTEGER NOT NULL,
  cooldown_ms BIGINT DEFAULT 0,
  max_uses_per_quiz INTEGER DEFAULT NULL,
  is_available BOOLEAN DEFAULT TRUE,
  rarity VARCHAR(20) DEFAULT 'common',
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de inventario de usuarios
CREATE TABLE user_power_up_inventory (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  power_up_type VARCHAR(50) REFERENCES power_ups(type),
  quantity INTEGER DEFAULT 0,
  last_updated TIMESTAMP DEFAULT NOW(),
  UNIQUE(user_id, power_up_type)
);

-- Tabla de power-ups activos
CREATE TABLE active_power_ups (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  power_up_type VARCHAR(50) REFERENCES power_ups(type),
  activated_at TIMESTAMP DEFAULT NOW(),
  expires_at TIMESTAMP NULL,
  uses_remaining INTEGER NULL,
  context JSONB NULL, -- quiz_id, question_id, etc.
  is_consumed BOOLEAN DEFAULT FALSE,
  UNIQUE(user_id, power_up_type) -- Solo 1 del mismo tipo activo
);

-- Tabla de cooldowns de power-ups
CREATE TABLE power_up_cooldowns (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  power_up_type VARCHAR(50) REFERENCES power_ups(type),
  used_at TIMESTAMP DEFAULT NOW(),
  available_at TIMESTAMP NOT NULL,
  UNIQUE(user_id, power_up_type)
);

-- Tabla de uso de power-ups (analytics)
CREATE TABLE power_up_usage_log (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  power_up_type VARCHAR(50) REFERENCES power_ups(type),
  used_at TIMESTAMP DEFAULT NOW(),
  context JSONB NOT NULL, -- quiz_id, question_id, result, etc.
  effect_applied JSONB NULL, -- detalles del efecto
  was_effective BOOLEAN NULL, -- para analytics
  ml_coins_spent INTEGER NULL,
  ml_coins_gained INTEGER NULL -- para ROI de Double Coins
);

-- Índices para optimización
CREATE INDEX idx_inventory_user ON user_power_up_inventory(user_id);
CREATE INDEX idx_active_powerups_user ON active_power_ups(user_id, is_consumed);
CREATE INDEX idx_cooldowns_user_available ON power_up_cooldowns(user_id, available_at);
CREATE INDEX idx_usage_log_user_type ON power_up_usage_log(user_id, power_up_type);
CREATE INDEX idx_usage_log_timestamp ON power_up_usage_log(used_at);
```

#### Servicio de Power-ups

```typescript
// services/powerUpService.ts

class PowerUpService {
  /**
   * Compra un power-up y lo añade al inventario
   */
  async purchasePowerUp(
    userId: string,
    powerUpType: PowerUpType,
    quantity: number = 1
  ): Promise<PurchaseResult> {
    const powerUp = await this.getPowerUpDefinition(powerUpType);
    const totalCost = powerUp.cost * quantity;

    // Verificar balance
    const user = await this.getUserBalance(userId);
    if (user.mlCoins < totalCost) {
      throw new InsufficientFundsError('No hay suficientes ML Coins');
    }

    // Transacción atómica
    await db.transaction(async (trx) => {
      // Descontar ML Coins
      await trx('users')
        .where('id', userId)
        .decrement('ml_coins', totalCost);

      // Añadir al inventario
      await trx('user_power_up_inventory')
        .insert({
          user_id: userId,
          power_up_type: powerUpType,
          quantity
        })
        .onConflict(['user_id', 'power_up_type'])
        .merge({
          quantity: db.raw('user_power_up_inventory.quantity + ?', [quantity])
        });

      // Registrar transacción
      await trx('ml_coins_transactions').insert({
        user_id: userId,
        amount: -totalCost,
        transaction_type: 'power_up_purchase',
        description: `Compra de ${powerUp.name} x${quantity}`
      });
    });

    return {
      success: true,
      newBalance: user.mlCoins - totalCost,
      powerUpType,
      quantityPurchased: quantity
    };
  }

  /**
   * Activa un power-up y aplica cooldown
   */
  async activatePowerUp(
    userId: string,
    powerUpType: PowerUpType,
    context: PowerUpContext
  ): Promise<ActivationResult> {
    // Validar disponibilidad en inventario
    const inventory = await this.getInventory(userId);
    if (!inventory[powerUpType] || inventory[powerUpType] < 1) {
      throw new PowerUpNotAvailableError('Power-up no disponible en inventario');
    }

    // Validar cooldown
    const cooldown = await this.getCooldown(userId, powerUpType);
    if (cooldown && cooldown > Date.now()) {
      throw new PowerUpOnCooldownError(`Disponible en ${cooldown - Date.now()}ms`);
    }

    // Validar restricciones específicas
    await this.validateRestrictions(userId, powerUpType, context);

    // Activar power-up
    const powerUp = await this.getPowerUpDefinition(powerUpType);
    const expiresAt = this.calculateExpiration(powerUp);

    await db.transaction(async (trx) => {
      // Marcar como activo
      await trx('active_power_ups').insert({
        user_id: userId,
        power_up_type: powerUpType,
        activated_at: new Date(),
        expires_at: expiresAt,
        uses_remaining: this.getUsesRemaining(powerUpType),
        context: JSON.stringify(context)
      });

      // Establecer cooldown si aplica
      if (powerUp.cooldown > 0) {
        await trx('power_up_cooldowns')
          .insert({
            user_id: userId,
            power_up_type: powerUpType,
            available_at: new Date(Date.now() + powerUp.cooldown)
          })
          .onConflict(['user_id', 'power_up_type'])
          .merge({
            used_at: new Date(),
            available_at: new Date(Date.now() + powerUp.cooldown)
          });
      }

      // Registrar uso
      await trx('power_up_usage_log').insert({
        user_id: userId,
        power_up_type: powerUpType,
        context: JSON.stringify(context)
      });
    });

    return {
      success: true,
      effect: this.getPowerUpEffect(powerUpType),
      expiresAt
    };
  }

  /**
   * Aplica efectos de power-ups al resultado del quiz
   */
  async applyPowerUpEffects(
    userId: string,
    quizResult: QuizResult
  ): Promise<ModifiedQuizResult> {
    const activePowerUps = await this.getActivePowerUps(userId, quizResult.quizId);
    let modifiedResult = { ...quizResult };
    const appliedEffects: PowerUpEffect[] = [];

    for (const activePowerUp of activePowerUps) {
      switch (activePowerUp.type) {
        case PowerUpType.DOUBLE_COINS:
          modifiedResult.mlCoins *= 2;
          appliedEffects.push({
            type: 'double_coins',
            description: 'ML Coins duplicados',
            value: modifiedResult.mlCoins / 2
          });
          await this.consumePowerUp(activePowerUp.id);
          break;

        case PowerUpType.XP_BOOSTER:
          modifiedResult.xp *= 1.5;
          appliedEffects.push({
            type: 'xp_booster',
            description: '+50% XP',
            value: modifiedResult.xp / 3
          });
          await this.decrementUsesRemaining(activePowerUp.id);
          break;

        // ... otros efectos
      }
    }

    // Registrar efectos aplicados
    await this.logAppliedEffects(userId, quizResult.quizId, appliedEffects);

    return {
      ...modifiedResult,
      appliedEffects
    };
  }

  /**
   * Calcula analytics de uso de power-ups
   */
  async getAnalytics(userId: string): Promise<PowerUpAnalytics> {
    const usageLogs = await db('power_up_usage_log')
      .where('user_id', userId)
      .where('used_at', '>', db.raw("NOW() - INTERVAL '30 days'"));

    const mostUsed = this.calculateMostUsed(usageLogs);
    const doubleCoinsROI = this.calculateDoubleCoinsROI(usageLogs);
    const hintHelperEffectiveness = this.calculateHintEffectiveness(usageLogs);
    const secondChanceSuccessRate = this.calculateSecondChanceSuccess(usageLogs);

    return {
      mostUsed,
      usageStats: this.aggregateUsageStats(usageLogs),
      roiData: {
        doubleCoinsROI,
        hintHelperEffectiveness,
        secondChanceSuccessRate
      },
      recommendations: this.generateRecommendations(usageLogs)
    };
  }

  /**
   * Calcula ROI de Double Coins
   */
  private calculateDoubleCoinsROI(logs: PowerUpUsageLog[]): number {
    const doubleCoinsLogs = logs.filter(l => l.power_up_type === PowerUpType.DOUBLE_COINS);
    if (doubleCoinsLogs.length === 0) return 0;

    const totalCost = doubleCoinsLogs.length * 100; // 100 ML por uso
    const totalGained = doubleCoinsLogs.reduce((sum, log) => {
      return sum + (log.ml_coins_gained || 0);
    }, 0);

    return ((totalGained - totalCost) / totalCost) * 100; // ROI en %
  }

  /**
   * Genera recomendaciones personalizadas
   */
  private generateRecommendations(logs: PowerUpUsageLog[]): string[] {
    const recommendations: string[] = [];

    // Analizar uso de Double Coins
    const doubleCoinsROI = this.calculateDoubleCoinsROI(logs);
    if (doubleCoinsROI < 0) {
      recommendations.push(
        'Usa Double Coins en quizzes difíciles para mejor ROI (+20-50%)'
      );
    }

    // Analizar uso de Shield
    const shieldUsage = logs.filter(l => l.power_up_type === PowerUpType.SHIELD);
    if (shieldUsage.length > 4) {
      recommendations.push(
        'Considera comprar Shields anticipadamente para streaks largos'
      );
    }

    // Analizar uso de Difficulty Reducer
    const reducerUsage = logs.filter(l => l.power_up_type === PowerUpType.DIFFICULTY_REDUCER);
    if (reducerUsage.length > 2) {
      recommendations.push(
        'Evita usar Difficulty Reducer frecuentemente - mejor para desbloqueos específicos'
      );
    }

    return recommendations;
  }
}
```

### Performance y Optimización

#### Caching de Inventario
```typescript
// Redis cache para inventario de usuario (actualización frecuente)
const INVENTORY_CACHE_TTL = 300; // 5 minutos

async function getInventory(userId: string) {
  const cacheKey = `inventory:${userId}`;

  // Intentar obtener de cache
  let inventory = await redis.get(cacheKey);

  if (!inventory) {
    // Si no está en cache, obtener de DB
    inventory = await db('user_power_up_inventory')
      .where('user_id', userId)
      .select('power_up_type', 'quantity');

    // Guardar en cache
    await redis.setex(cacheKey, INVENTORY_CACHE_TTL, JSON.stringify(inventory));
  }

  return inventory;
}

// Invalidar cache al comprar o usar power-ups
async function invalidateInventoryCache(userId: string) {
  await redis.del(`inventory:${userId}`);
}
```

#### Validación de Cooldowns en Tiempo Real
```typescript
// Chequeo eficiente de cooldowns usando índices
async function getCooldowns(userId: string): Promise<CooldownMap> {
  const cooldowns = await db('power_up_cooldowns')
    .where('user_id', userId)
    .where('available_at', '>', new Date())
    .select('power_up_type', 'available_at');

  return cooldowns.reduce((map, cd) => {
    map[cd.power_up_type] = cd.available_at.getTime();
    return map;
  }, {} as CooldownMap);
}
```

---

## Mockups y Diseño

### Wireframe Desktop - Tienda de Power-ups
```
┌────────────────────────────────────────────────────────────────────────┐
│  [← Dashboard]  Tienda de Power-ups     ML Coins: 1,450   [🔔] [👤]   │
├────────────────────────────────────────────────────────────────────────┤
│                                                                          │
│  💡 Tip: Usa Double Coins en quizzes difíciles para mejor ROI!        │
│                                                                          │
│  ┌────────────┬────────────┬────────────┬────────────┐                │
│  │ ⏱️ TIME     │ 💡 HINT    │ 💰 DOUBLE  │ 🛡️ SHIELD  │                │
│  │ EXTENDER   │ HELPER     │ COINS      │            │                │
│  │            │            │            │            │                │
│  │ +30 seg    │ Pista      │ 2x Coins   │ Protege    │                │
│  │ al timer   │ contextual │ próximo    │ streak     │                │
│  │            │            │ quiz       │ 1 día      │                │
│  │            │            │            │            │                │
│  │ 50 ML      │ 75 ML      │ 100 ML     │ 120 ML     │                │
│  │ [COMPRAR]  │ [COMPRAR]  │ [COMPRAR]  │ [COMPRAR]  │                │
│  │ Tienes: 5  │ Tienes: 2  │ Tienes: 8  │ Tienes: 1  │                │
│  └────────────┴────────────┴────────────┴────────────┘                │
│                                                                          │
│  ┌────────────┬────────────┬────────────┬────────────┐                │
│  │ ⚡ XP      │ ⏭️ SKIP     │ 🔄 SECOND  │ 📉 REDUCE  │                │
│  │ BOOSTER    │ QUESTION   │ CHANCE     │ DIFFICULTY │                │
│  │            │            │            │            │                │
│  │ +50% XP    │ Salta      │ Reintento  │ Baja 1     │                │
│  │ 3 quizzes  │ pregunta   │ inmediato  │ nivel      │                │
│  │            │            │            │            │                │
│  │ 150 ML     │ 80 ML      │ 90 ML      │ 200 ML     │                │
│  │ [COMPRAR]  │ [COMPRAR]  │ [COMPRAR]  │ [COMPRAR]  │                │
│  │ Tienes: 3  │ Tienes: 0  │ Tienes: 4  │ Tienes: 0  │                │
│  │ ⏱ 2h 15m   │            │ ⏱ 3h 45m   │ ⏱ 12h 30m  │                │
│  └────────────┴────────────┴────────────┴────────────┘                │
│                                                                          │
│  📊 ANALYTICS DE USO                                                   │
│  ┌──────────────────────────────────────────────────────────────────┐ │
│  │ Power-up más usado: Double Coins (142 veces)                     │ │
│  │ ROI Promedio (Double Coins): +28% 📈                             │ │
│  │ Efectividad Hint Helper: 89% (quizzes completados tras hint)    │ │
│  │ Second Chance - Tasa de éxito: 76% (23/30 reintentos exitosos)  │ │
│  │                                                                    │ │
│  │ 💡 Recomendaciones:                                               │ │
│  │ • Combina XP Booster con quizzes Experto para máximo progreso   │ │
│  │ • Tu uso de Shield es óptimo - continúa así                     │ │
│  └──────────────────────────────────────────────────────────────────┘ │
│                                                                          │
│  [Ver Inventario Completo]  [Historial de Uso]                        │
└────────────────────────────────────────────────────────────────────────┘
```

### Wireframe Mobile - Power-up en Quiz
```
┌──────────────────────────┐
│ Quiz: Álgebra Avanzada   │
├──────────────────────────┤
│                          │
│ Pregunta 5/10            │
│                          │
│ ⏱️ 00:15 restante        │
│                          │
│ [!] Tiempo bajo          │
│                          │
│ ┌────────────────────┐   │
│ │ ⏱️ TIME EXTENDER   │   │
│ │                    │   │
│ │ Añade 30 segundos  │   │
│ │                    │   │
│ │ Tienes: 5          │   │
│ │ [USAR AHORA]       │   │
│ └────────────────────┘   │
│                          │
│ ┌────────────────────┐   │
│ │ 💡 HINT HELPER     │   │
│ │                    │   │
│ │ Pista contextual   │   │
│ │                    │   │
│ │ 75 ML Coins        │   │
│ │ [COMPRAR Y USAR]   │   │
│ └────────────────────┘   │
│                          │
│ [Cancelar]               │
│                          │
└──────────────────────────┘
```

### Interacciones
1. **Compra en Tienda**: Click en [COMPRAR] → Confirmación → Añadir a inventario
2. **Uso en Quiz**: Click en icono power-up → Modal de confirmación → Aplicar efecto
3. **Compra Rápida**: Durante quiz → Comprar y activar inmediatamente
4. **Cooldown**: Mostrar tiempo restante en card deshabilitado
5. **Shield Automático**: Detectar día perdido → Activar automáticamente → Notificar

---

## Definición de Terminado (DoD)

### Desarrollo
- [x] 8 power-ups completamente implementados con funcionalidades únicas
- [x] Sistema de inventario ilimitado funcional
- [x] Sistema de cooldowns con validación en tiempo real
- [x] Restricciones específicas por power-up implementadas
- [x] Integración con sistema de ML Coins (transacciones atómicas)
- [x] Efectos visuales para cada power-up (animaciones, partículas)
- [x] Compra rápida desde interfaz de quiz
- [x] Recomendaciones contextuales implementadas
- [x] Diseño responsive 100% funcional (mobile, tablet, desktop)

### Backend
- [x] API endpoints completos y documentados
- [x] Schema de base de datos con 5 tablas relacionadas
- [x] Servicio de power-ups con lógica de negocio
- [x] Sistema de validación de uso (cooldowns, restricciones)
- [x] Aplicación de efectos al resultado de quiz
- [x] Cálculo de analytics y ROI
- [x] Transacciones atómicas para compras
- [x] Generación de recomendaciones personalizadas

### Analytics
- [x] Tracking de uso por tipo de power-up
- [x] Cálculo de ROI para Double Coins
- [x] Medición de efectividad de Hint Helper
- [x] Tasa de éxito de Second Chance
- [x] Dashboard de analytics para usuarios
- [x] Métricas agregadas para administradores

### Testing
- [x] Tests unitarios: Componentes React (>85% cobertura)
- [x] Tests unitarios: Lógica de cooldowns y restricciones
- [x] Tests unitarios: Cálculos de efectos (Double Coins, XP Booster)
- [x] Tests de integración: API endpoints
- [x] Tests E2E: Flujo completo de compra y uso
- [x] Tests E2E: Shield automático
- [x] Tests de concurrencia: Uso simultáneo de power-ups
- [x] Tests de performance: <150ms para activación

### Documentación
- [x] Guía de estrategias óptimas de uso
- [x] Documentación de API endpoints (Swagger)
- [x] README con ejemplos de configuración
- [x] Diagrama de flujo de activación y efectos
- [x] Guía pedagógica sobre uso responsable
- [x] Documentación de analytics y ROI

### QA
- [x] Revisión de código aprobada
- [x] Testing manual en Chrome, Firefox, Safari, Edge
- [x] Testing en dispositivos iOS, Android, Desktop
- [x] Validación de balance económico (40-60% de gasto)
- [x] Validación con 20+ usuarios reales
- [x] Performance: p95 <150ms para activación
- [x] Sin bugs críticos o blockers

### Deploy
- [x] Deploy a staging exitoso
- [x] Deploy a producción exitoso
- [x] Monitoreo de uso configurado (DataDog)
- [x] Alertas de anomalías económicas
- [x] Backup de inventarios configurado

---

## Dependencias

### Depende de (Bloqueantes)
- **US-004-02**: Economía ML Coins - Requiere sistema de moneda funcional
- **US-001-02**: Perfil de Usuario - Requiere gestión de balance
- **US-002-01**: Sistema de Quizzes - Requiere integración con quizzes

### Bloquea a (Posteriores)
- **US-004-06**: Eventos Especiales - Puede incluir power-ups exclusivos
- **US-004-07**: Sistema de Temporadas - Power-ups temáticos por temporada

### Relacionadas
- **US-004-01**: Sistema de Rangos Maya - Descuentos en power-ups por rango
- **US-004-03**: Sistema de Logros - Logros por uso estratégico de power-ups

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Abuso de power-ups baratos | Media | Alto | Cooldowns implementados + límites por quiz + análisis de patrones |
| Desequilibrio económico | Media | Alto | Monitoreo en tiempo real + ajuste dinámico de costos |
| Compras accidentales | Alta | Bajo | Confirmación obligatoria para compras >100 ML |
| Conflictos de cooldowns | Baja | Medio | Validación atómica en DB + locks optimistas |
| Performance en inventarios grandes | Baja | Bajo | Índices de DB + caching Redis + paginación |

---

## Estimación Detallada

### Desglose de Tareas (20 SP ≈ 3.5 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseño de wireframes y UX | 6h | UX Designer |
| Implementar 8 componentes de power-ups | 16h | Frontend Dev |
| Sistema de inventario (frontend) | 8h | Frontend Dev |
| Compra rápida en quiz | 6h | Frontend Dev |
| Analytics dashboard | 8h | Frontend Dev |
| API endpoints backend (6 endpoints) | 12h | Backend Dev |
| Schema de base de datos (5 tablas) | 6h | Backend Dev |
| Servicio de power-ups (lógica negocio) | 12h | Backend Dev |
| Sistema de cooldowns y validaciones | 8h | Backend Dev |
| Cálculo de efectos y ROI | 10h | Backend Dev |
| Integración frontend-backend | 10h | Fullstack |
| Sistema de recomendaciones | 8h | Backend Dev |
| Animaciones y efectos visuales | 12h | Frontend Dev |
| Testing unitario + integración | 16h | QA + Devs |
| Testing E2E + manual | 10h | QA |
| Documentación técnica y estratégica | 8h | Tech Lead |
| **TOTAL** | **156h** | **~3.5 días (equipo de 6)** |

---

## Progreso

### Historia de Implementación

#### Sprint 5 - Semana 1 (Completado)
- **2025-02-10**: Inicio del sprint, diseño de sistema de power-ups
- **2025-02-11**: Schema de base de datos, migraciones
- **2025-02-12**: Implementación de 4 power-ups básicos (Time, Hint, Double, Shield)
- **2025-02-13**: Implementación de 4 power-ups avanzados (XP, Skip, Second, Difficulty)
- **2025-02-14**: Sistema de inventario y cooldowns

#### Sprint 5 - Semana 2 (Completado)
- **2025-02-17**: API endpoints y servicio de power-ups
- **2025-02-18**: Integración con sistema de ML Coins
- **2025-02-19**: Compra rápida en quiz
- **2025-02-20**: Analytics y cálculo de ROI
- **2025-02-21**: Sistema de recomendaciones

#### Sprint 5 - Semana 3 (Completado)
- **2025-02-24**: Animaciones y efectos visuales
- **2025-02-25**: Responsive design completo
- **2025-02-26**: Testing exhaustivo + fixes
- **2025-02-27**: Ajustes de balance económico
- **2025-02-28**: Deploy a staging

#### Post-Sprint (Completado)
- **2025-03-03**: Validación con 20 usuarios beta
- **2025-03-04**: Ajustes según feedback (costos, cooldowns)
- **2025-03-05**: Deploy a producción
- **2025-03-06**: Monitoreo intensivo de uso
- **2025-03-07**: Hotfix menor en cooldown de XP Booster
- **2025-03-10**: Análisis de primeros datos de uso real

### Estado Actual: ✅ COMPLETADO (100%)

**Frontend**: 100%
- [x] 8 power-ups implementados
- [x] Inventario funcional
- [x] Compra rápida operativa
- [x] Analytics dashboard completo
- [x] Responsive en todos los dispositivos

**Backend**: 100%
- [x] APIs completas
- [x] Base de datos optimizada
- [x] Lógica de negocio robusta
- [x] Cálculos de efectos validados
- [x] Sistema de recomendaciones activo

**Analytics**: 100%
- [x] Tracking de uso implementado
- [x] Cálculo de ROI funcional
- [x] Métricas de efectividad activas
- [x] Dashboard para administradores

**Testing**: 100%
- [x] Cobertura >85%
- [x] Tests E2E completos
- [x] Performance validada (p95 <150ms)

---

## Comentarios y Lecciones Aprendidas

### Feedback de Usuarios
> "Los power-ups son súper útiles, especialmente el Shield para proteger mi racha de 45 días. El sistema de recomendaciones me ayudó a optimizar mi uso de Double Coins." - Usuario Rango Batabob

> "Me gusta que los power-ups no hacen el aprendizaje más fácil, sino más estratégico. Tengo que decidir cuándo usarlos." - Usuario Rango Holcan

> "El Hint Helper es perfecto cuando estoy atascado, pero no me da la respuesta directa. Aprendo mientras avanzo." - Usuario Rango Nacom

### Desafíos Técnicos Superados
1. **Cooldowns Concurrentes**: Inicialmente había race conditions con uso simultáneo. Solucionado con locks optimistas y validación atómica.
2. **Cálculo de ROI Complejo**: Requeríamos tracking de ML Coins antes/después de Double Coins. Implementado con campos adicionales en log.
3. **Shield Automático**: Detectar "día perdido" tenía edge cases con zonas horarias. Solucionado con cálculo UTC normalizado.
4. **Performance de Analytics**: Cálculos de ROI eran lentos con >1000 usos. Optimizado con agregaciones en DB y caching.

### Métricas Reales (Primeras 3 Semanas)

**Adopción**:
- 87% de usuarios han usado al menos 1 power-up
- 67% usan Double Coins regularmente (más popular)
- 55% de usuarios con streak >14 días usan Shield

**Uso Promedio Semanal**:
- Time Extender: 3.2 usos (42% de usuarios)
- Hint Helper: 2.5 usos (38% de usuarios)
- Double Coins: 4.8 usos (67% de usuarios)
- Shield: 0.8 usos (55% de usuarios con streaks largos)
- XP Booster: 1.5 usos (48% de usuarios)
- Skip Question: 1.8 usos (31% de usuarios)
- Second Chance: 1.2 usos (44% de usuarios)
- Difficulty Reducer: 0.5 usos (22% de usuarios)

**ROI y Efectividad**:
- ROI promedio Double Coins: +32% (en uso óptimo)
- Efectividad Hint Helper: 91% (quizzes completados tras hint)
- Tasa éxito Second Chance: 78% (reintentos exitosos)
- Retención con Shield: 94% de streaks protegidos continúan

**Balance Económico**:
- Power-ups representan 42% de ML Coins gastados (objetivo: 40-60%) ✅
- Velocidad económica: 0.95 (saludable) ✅
- No se detectó inflación por abuso de power-ups ✅

### Mejoras Futuras (Backlog)
- [ ] **Power-ups Combinados**: Bundles con descuento (ej: Shield + Second Chance)
- [ ] **Power-ups Temporales**: Eventos con power-ups exclusivos limitados
- [ ] **Power-ups de Gremio**: Beneficios compartidos para miembros de gremio
- [ ] **Power-ups Ganables**: Desbloquear por logros sin gastar ML Coins
- [ ] **Sistema de Craft**: Combinar power-ups para crear versiones mejoradas
- [ ] **Predicción de Uso**: ML para sugerir momento óptimo de uso

### Recomendaciones para Futuras Historias
1. **Balance Económico Crítico**: Monitorear semanalmente impacto en economía ML Coins
2. **Testing con Usuarios Reales**: Power-ups requieren validación de UX extensa
3. **Analytics desde Día 1**: Implementar tracking completo desde el inicio
4. **Documentación de Estrategias**: Usuarios necesitan guía de uso óptimo
5. **Cooldowns Flexibles**: Considerar ajustes dinámicos según datos de uso

---

## Tags

#gamification #powerups #mlcoins #strategy #inventory #analytics #roi #optimization #engagement #completed

---

## Referencias

- [Sistema de Power-ups en GitHub](https://github.com/gamilit/backend/tree/main/src/services/powerups)
- [API Documentation](https://api.gamilit.com/docs#/powerups)
- [Analytics Dashboard](https://admin.gamilit.com/analytics/powerups)
- [Guía de Estrategias Óptimas](https://docs.gamilit.com/powerups-guide)
- [Figma Design](https://figma.com/gamilit/powerup-system)

---

**Creado**: 2025-02-10
**Última Actualización**: 2025-03-10
**Autor**: Product Owner - Equipo Gamilit
**Revisado por**: Tech Lead, Game Designer, QA Lead
**Aprobado por**: Stakeholders de Gamificación
