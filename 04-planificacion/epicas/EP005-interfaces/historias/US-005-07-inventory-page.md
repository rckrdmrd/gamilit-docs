# US-005-07: InventoryPage - Student Inventory Management

## Información Básica

- **ID**: US-005-07
- **Título**: InventoryPage - Gestión de Inventario de Estudiante
- **Epic**: EPIC-005 - Differentiated Interfaces
- **Fase**: Fase 2 - Economy Pages
- **Sprint**: TBD
- **Estimación**: 8 Story Points
- **Complejidad**: Media
- **Prioridad**: Alta
- **Estado**: Pendiente
- **Rol**: Student

---

## Historia de Usuario

**Como** estudiante de la plataforma Gamilit
**Quiero** acceder a mi inventario personal donde pueda ver, gestionar y usar todos mis items, power-ups y cosméticos adquiridos
**Para** administrar mis recursos educativos, activar mejoras cuando las necesite y personalizar mi experiencia de aprendizaje

---

## Valor de Negocio

### Impacto Pedagógico
- **Gestión de Recursos**: Desarrolla habilidades de planificación y organización personal
- **Autonomía de Aprendizaje**: Empodera al estudiante para tomar decisiones sobre cuándo usar sus recursos
- **Visibilidad de Progreso**: Muestra tangiblemente las recompensas del esfuerzo académico
- **Estrategia Educativa**: Enseña a usar recursos limitados de forma óptima
- **Engagement**: Mantiene interés al visualizar colección de items desbloqueados

### Métricas de Éxito
- **Tasa de Uso**: >50% de items adquiridos son efectivamente utilizados
- **Frecuencia de Visita**: >40% de estudiantes revisan inventario semanalmente
- **Activación de Power-Ups**: >70% usan power-ups dentro de las 48h de adquirirlos
- **Satisfacción**: Rating >4.4/5 en gestión de inventario
- **Engagement**: Tiempo promedio en inventario >2.5 minutos

---

## Criterios de Aceptación

### CA-01: Vista Principal de Inventario
**Dado** que un estudiante autenticado accede a /inventory
**Cuando** la página se carga
**Entonces** debe visualizar:
- Header con estadísticas generales: Total de items, Items activos, Valor total en Cacao
- Tabs de categorización: Todos, Power-Ups, Educativos, Cosméticos, Consumibles
- Grid de items con cards visuales mostrando: icono, nombre, cantidad, estado
- Indicadores visuales de estado: Activo (pulsando), Disponible (normal), Agotado (gris)
- Filtros: Por estado (activo/disponible/usado), por tipo, por fecha de adquisición
- Buscador de items con autocompletado
- Opción de ordenamiento: Por fecha, por nombre, por rareza, por cantidad
- Diseño responsive adaptado a todos los dispositivos

### CA-02: Tarjeta de Item Detallada
**Dado** que el estudiante visualiza un item en su inventario
**Cuando** hace clic en la tarjeta del item
**Entonces** debe ver modal/página con:
- Imagen en alta resolución del item
- Nombre, categoría, rareza (common/rare/epic/legendary)
- Descripción completa del efecto
- Estadísticas de uso: Veces usado, Efectividad promedio
- Estado actual: Activo, Disponible para usar, Agotado, Expirado
- Duración restante (si está activo o tiene tiempo limitado)
- Fecha y hora de adquisición
- Opciones de acción:
  - [Usar Ahora] (si es consumible disponible)
  - [Activar] (si es power-up disponible)
  - [Equipar] (si es cosmético)
  - [Detalles de Uso] (historial)
  - [Desechar] (si aplica, con confirmación)
- Items relacionados o similares

### CA-03: Power-Ups Activos
**Dado** que el estudiante tiene power-ups activos
**Cuando** accede a la sección "Activos"
**Entonces** debe ver:
- Lista destacada de power-ups actualmente en efecto
- Por cada power-up activo:
  - Icono animado (efecto visual de "activo")
  - Nombre y descripción breve
  - Barra de progreso de duración (tiempo restante)
  - Countdown timer preciso (HH:MM:SS)
  - Indicador de efectividad (stats mejorados)
  - Botón [Desactivar] (si es cancelable, con penalización)
- Límite de power-ups simultáneos claramente indicado (ej: "2/3 slots activos")
- Notificación cuando un power-up está por expirar (últimos 5 minutos)
- Historial de efectos: XP ganado, Coins extra obtenidos, etc.

### CA-04: Items Consumibles
**Dado** que el estudiante tiene items consumibles (hints, ayudas)
**Cuando** visualiza la sección "Consumibles"
**Entonces** debe ver:
- Grid de items consumibles con contador de cantidad (ej: "Hints x5")
- Indicador de disponibilidad para uso inmediato
- Descripción de en qué mecánicas/actividades se pueden usar
- Opciones:
  - [Usar en Actividad] → Redirige a actividad compatible
  - [Reservar para...] → Marca para uso automático futuro
- Historial de consumo: cuándo y dónde se usaron
- Notificación de items por agotarse (cantidad < 3)
- Botón rápido [Comprar Más] que lleva a ShopPage

### CA-05: Cosméticos y Personalizaciones
**Dado** que el estudiante tiene items cosméticos
**Cuando** accede a la sección "Cosméticos"
**Entonces** debe ver:
- Galería visual de todos los cosméticos desbloqueados
- Categorías: Avatares, Bordes de perfil, Fondos, Efectos, Títulos
- Sistema de equipamiento:
  - Visualización en tiempo real de cambios
  - Slots de equipamiento (ej: 1 avatar + 1 borde + 1 fondo)
  - Botones [Equipar] / [Desequipar]
  - Preview en vivo de cómo se ve el perfil
- Indicadores de rareza (colores distintivos)
- Progreso de colección (ej: "8/15 avatares desbloqueados")
- Badges de logro asociados (si desbloquear todos da recompensa)
- Modo "Showcase" para compartir colección con otros estudiantes

### CA-06: Items Educativos
**Dado** que el estudiante tiene items educativos (guías, accesos, revisiones)
**Cuando** visualiza la sección "Educativos"
**Entonces** debe ver:
- Lista de materiales educativos adquiridos:
  - Guías de estudio (con botón [Descargar PDF])
  - Accesos a contenido premium (estado de activación)
  - Revisiones de errores (con link a análisis)
  - Sesiones de práctica extra (contador de usos disponibles)
- Estado de cada item: Disponible, En uso, Agotado, Expirado
- Fechas de expiración (si aplica)
- Opciones de acción:
  - [Usar Ahora] → Inicia actividad o descarga
  - [Ver Detalles] → Información completa
  - [Compartir] → Permite compartir con compañeros (si es permitido)
- Sugerencias de uso: "Recomendado para Módulo 2"

### CA-07: Historial de Uso
**Dado** que el estudiante accede al historial
**Cuando** hace clic en "Ver Historial"
**Entonces** debe visualizar:
- Timeline cronológico de todos los items usados
- Por cada entrada:
  - Fecha y hora de uso
  - Item utilizado (icono + nombre)
  - Contexto de uso (ej: "Usado en Crucigrama Marie Curie")
  - Resultado obtenido (XP ganado, ayuda recibida, etc.)
  - Efectividad del item (si aplica)
- Filtros: Por tipo de item, por fecha, por actividad
- Estadísticas agregadas:
  - Item más usado
  - Categoría preferida
  - Efectividad promedio
- Exportar historial como CSV/PDF

### CA-08: Gestión de Espacio de Inventario
**Dado** que el sistema tiene límite de espacio de inventario
**Cuando** el estudiante alcanza el límite
**Entonces** debe:
- Mostrar indicador de capacidad: "45/50 items" con barra de progreso
- Notificar cuando se acerca al límite (>90% capacidad)
- Permitir desechar items no deseados con confirmación:
  - Modal: "¿Seguro que deseas desechar [Item]? No se reembolsará"
  - Confirmación con botón de doble verificación
  - Registro en historial de items desechados
- Ofrecer opción de expansión de inventario:
  - "Expandir +10 slots por 200 Cacao Coins"
  - Compra directa desde inventario
- Sugerir items candidatos para desechar (viejos, poco usados)

### CA-09: Búsqueda y Filtrado Avanzado
**Dado** que el estudiante tiene muchos items en inventario
**Cuando** usa el buscador o filtros
**Entonces** el sistema debe:
- Buscador con autocompletado inteligente:
  - Busca por nombre, categoría, descripción
  - Muestra resultados en tiempo real
  - Resalta coincidencias
- Filtros combinables:
  - Por categoría (múltiple selección)
  - Por estado (activo/disponible/usado/expirado)
  - Por rareza (common/rare/epic/legendary)
  - Por fecha de adquisición (rango de fechas)
  - Por fuente (comprado/regalo/logro/evento)
- Ordenamiento flexible:
  - Por fecha (más reciente primero)
  - Por nombre (alfabético)
  - Por rareza (legendarios primero)
  - Por cantidad (más a menos)
  - Por valor (mayor valor en Cacao)
- Guardar configuraciones de filtros favoritas

### CA-10: Notificaciones y Recordatorios
**Dado** que el estudiante tiene items con estados importantes
**Cuando** ocurren eventos relevantes
**Entonces** debe recibir notificaciones de:
- Power-up por expirar (5 minutos antes)
- Item consumible agotado (cantidad = 0)
- Nuevo item adquirido (compra, regalo, logro)
- Item expirado sin usar (pérdida de oportunidad)
- Sugerencia de uso: "Tienes Doble XP disponible, úsalo antes del examen de mañana"
- Promociones de reposición: "Reponer Hints con 20% descuento"
- Centro de notificaciones accesible desde inventario
- Configuración de preferencias de notificaciones (silenciar categorías)

---

## Notas Técnicas

### Frontend Components

#### Estructura de Archivos
```
src/pages/student/economy/
├── InventoryPage.tsx             # Main inventory container
├── components/
│   ├── InventoryHeader.tsx       # Stats and filters header
│   ├── InventoryTabs.tsx         # Category tabs
│   ├── ItemGrid.tsx              # Items display grid
│   ├── ItemCard.tsx              # Individual item card
│   ├── ItemDetailModal.tsx       # Full item details
│   ├── ActivePowerUps.tsx        # Active power-ups section
│   ├── ConsumablesSection.tsx    # Consumables management
│   ├── CosmeticsGallery.tsx      # Cosmetics showcase
│   ├── EducationalItems.tsx      # Educational materials
│   ├── UsageHistoryTimeline.tsx  # Usage history
│   ├── InventoryFilters.tsx      # Advanced filters
│   └── ItemActionMenu.tsx        # Use/Activate/Discard actions
```

#### TypeScript Interfaces
```typescript
interface InventoryItem {
  id: string;
  productId: string;
  userId: string;
  name: string;
  description: string;
  category: 'power-up' | 'consumable' | 'cosmetic' | 'educational';
  type: string;                      // Specific type within category
  rarity: 'common' | 'rare' | 'epic' | 'legendary';
  quantity: number;
  maxStack: number;                  // Max stackable quantity
  iconUrl: string;
  imageUrl: string;

  // Status
  status: 'active' | 'available' | 'used' | 'expired';
  isEquipped: boolean;               // For cosmetics

  // Time-based
  acquiredAt: Date;
  expiresAt?: Date;                  // For time-limited items
  activatedAt?: Date;                // When power-up was activated
  duration?: number;                 // Effect duration in seconds
  remainingTime?: number;            // Seconds left if active

  // Effects
  effects: ItemEffect[];

  // Usage stats
  timesUsed: number;
  lastUsedAt?: Date;
  effectiveness?: number;            // 0-100 score

  // Metadata
  source: 'shop' | 'gift' | 'achievement' | 'event';
  value: number;                     // Cacao Coins value
  canDiscard: boolean;
  canTrade: boolean;
  metadata?: Record<string, any>;
}

interface ItemEffect {
  type: 'xp_multiplier' | 'coin_multiplier' | 'hint_grant' | 'time_extension' | 'cosmetic';
  value: number;
  description: string;
  isActive: boolean;
}

interface InventoryStats {
  totalItems: number;
  activeItems: number;
  totalValue: number;                // Sum of all items value
  categoryBreakdown: {
    powerUps: number;
    consumables: number;
    cosmetics: number;
    educational: number;
  };
  usageStats: {
    mostUsedItem: InventoryItem;
    mostEffectiveItem: InventoryItem;
    preferredCategory: string;
  };
}

interface UsageHistory {
  id: string;
  itemId: string;
  itemName: string;
  usedAt: Date;
  context: string;                   // Where/when used
  result: UsageResult;
  effectiveness: number;
}

interface UsageResult {
  xpGained?: number;
  coinsGained?: number;
  hintsProvided?: number;
  activityCompleted?: boolean;
  performanceImprovement?: number;   // Percentage
}
```

#### State Management (Zustand)
```typescript
interface InventoryStore {
  // State
  items: InventoryItem[];
  activeItems: InventoryItem[];
  stats: InventoryStats;
  usageHistory: UsageHistory[];
  filters: InventoryFilters;
  selectedItem: InventoryItem | null;

  // Inventory capacity
  currentCapacity: number;
  maxCapacity: number;

  // Actions
  fetchInventory: (userId: string) => Promise<void>;
  useItem: (itemId: string, context?: string) => Promise<void>;
  activatePowerUp: (itemId: string) => Promise<void>;
  deactivatePowerUp: (itemId: string) => Promise<void>;
  equipCosmetic: (itemId: string, slot: string) => Promise<void>;
  discardItem: (itemId: string) => Promise<void>;
  expandInventory: (slotsToAdd: number) => Promise<void>;
  applyFilters: (filters: InventoryFilters) => void;
  sortItems: (sortBy: SortOption) => void;
  selectItem: (item: InventoryItem) => void;

  // Real-time updates
  updateItemStatus: (itemId: string, status: ItemStatus) => void;
  decrementDurations: () => void;    // Called every second for active items
}
```

#### Real-Time Duration Tracker
```typescript
const usePowerUpTimer = (activeItems: InventoryItem[]) => {
  useEffect(() => {
    // Update remaining time every second
    const interval = setInterval(() => {
      activeItems.forEach(item => {
        if (item.status === 'active' && item.remainingTime) {
          const newRemaining = item.remainingTime - 1;

          if (newRemaining <= 0) {
            // Power-up expired
            deactivatePowerUp(item.id);
            showNotification(`${item.name} ha expirado`);
          } else if (newRemaining === 300) {
            // 5 minutes left warning
            showNotification(`${item.name} expira en 5 minutos`);
          } else {
            // Update remaining time
            updateItemStatus(item.id, { remainingTime: newRemaining });
          }
        }
      });
    }, 1000);

    return () => clearInterval(interval);
  }, [activeItems]);
};
```

### Backend API Endpoints

```typescript
// GET /api/inventory/:userId
// Get user's inventory
Response: {
  items: InventoryItem[];
  stats: InventoryStats;
  capacity: {
    current: number;
    max: number;
  };
}

// GET /api/inventory/:userId/active
// Get only active items
Response: {
  activeItems: InventoryItem[];
  activePowerUps: InventoryItem[];
  equippedCosmetics: InventoryItem[];
}

// POST /api/inventory/use
// Use/consume an item
Request: {
  userId: string;
  itemId: string;
  context?: string;           // Activity/mechanic where used
}
Response: {
  success: boolean;
  result: UsageResult;
  updatedItem: InventoryItem;
  effects: ItemEffect[];
}

// POST /api/inventory/activate
// Activate a power-up
Request: {
  userId: string;
  itemId: string;
}
Response: {
  success: boolean;
  activatedItem: InventoryItem;
  expiresAt: Date;
  activeSlots: number;
  maxSlots: number;
}

// POST /api/inventory/deactivate
// Deactivate a power-up (if cancellable)
Request: {
  userId: string;
  itemId: string;
  reason?: string;
}
Response: {
  success: boolean;
  penalty?: number;           // Cacao refund penalty
  refundedCacao?: number;
}

// POST /api/inventory/equip
// Equip cosmetic item
Request: {
  userId: string;
  itemId: string;
  slot: string;               // avatar, border, background, etc.
}
Response: {
  success: boolean;
  equippedItem: InventoryItem;
  previousItem?: InventoryItem;
}

// DELETE /api/inventory/:itemId
// Discard an item
Request: {
  userId: string;
  confirmed: boolean;
}
Response: {
  success: boolean;
  freedSlots: number;
}

// POST /api/inventory/expand
// Expand inventory capacity
Request: {
  userId: string;
  slotsToAdd: number;
  price: number;
}
Response: {
  success: boolean;
  newCapacity: number;
  newBalance: number;
}

// GET /api/inventory/:userId/history
// Get usage history
Query: {
  limit?: number;
  offset?: number;
  category?: string;
  startDate?: string;
  endDate?: string;
}
Response: {
  history: UsageHistory[];
  total: number;
  aggregateStats: UsageStats;
}

// GET /api/inventory/:userId/stats
// Get inventory statistics
Response: {
  stats: InventoryStats;
  insights: {
    mostEffective: InventoryItem;
    recommendedUse: string[];
    unusedItems: InventoryItem[];
  };
}
```

### Database Schema

```sql
-- User inventory
CREATE TABLE user_inventory (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  product_id UUID REFERENCES shop_products(id),

  -- Quantity and stacking
  quantity INTEGER DEFAULT 1 CHECK (quantity >= 0),
  max_stack INTEGER DEFAULT 1,

  -- Status
  status VARCHAR(20) CHECK (status IN ('active', 'available', 'used', 'expired')),
  is_equipped BOOLEAN DEFAULT FALSE,

  -- Time tracking
  acquired_at TIMESTAMP DEFAULT NOW(),
  expires_at TIMESTAMP,
  activated_at TIMESTAMP,
  duration INTEGER,                  -- seconds
  remaining_time INTEGER,            -- seconds

  -- Usage stats
  times_used INTEGER DEFAULT 0,
  last_used_at TIMESTAMP,
  effectiveness_score INTEGER,       -- 0-100

  -- Metadata
  source VARCHAR(50) CHECK (source IN ('shop', 'gift', 'achievement', 'event')),
  acquisition_price INTEGER,
  can_discard BOOLEAN DEFAULT TRUE,
  can_trade BOOLEAN DEFAULT FALSE,
  metadata JSONB,

  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),

  UNIQUE(user_id, product_id)
);

-- Item usage history
CREATE TABLE item_usage_history (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  item_id UUID REFERENCES user_inventory(id) ON DELETE CASCADE,

  used_at TIMESTAMP DEFAULT NOW(),
  context VARCHAR(500),              -- Where/when used

  -- Results
  xp_gained INTEGER DEFAULT 0,
  coins_gained INTEGER DEFAULT 0,
  hints_provided INTEGER DEFAULT 0,
  activity_completed BOOLEAN,
  performance_improvement INTEGER,   -- Percentage
  effectiveness_score INTEGER,       -- 0-100

  metadata JSONB
);

-- Active power-ups (materialized view for performance)
CREATE MATERIALIZED VIEW active_power_ups AS
SELECT
  ui.*,
  sp.name,
  sp.description,
  sp.effects,
  sp.icon_url
FROM user_inventory ui
JOIN shop_products sp ON ui.product_id = sp.id
WHERE ui.status = 'active'
  AND ui.remaining_time > 0
  AND ui.expires_at > NOW();

-- Equipped cosmetics
CREATE TABLE equipped_cosmetics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  slot VARCHAR(50) NOT NULL,         -- avatar, border, background, effect, title
  item_id UUID REFERENCES user_inventory(id) ON DELETE CASCADE,
  equipped_at TIMESTAMP DEFAULT NOW(),
  UNIQUE(user_id, slot)
);

-- Inventory capacity upgrades
CREATE TABLE inventory_capacity (
  user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  base_capacity INTEGER DEFAULT 50,
  purchased_capacity INTEGER DEFAULT 0,
  total_capacity INTEGER GENERATED ALWAYS AS (base_capacity + purchased_capacity) STORED,
  last_expansion TIMESTAMP,
  total_spent_on_expansions INTEGER DEFAULT 0
);

-- Indexes
CREATE INDEX idx_inventory_user_status ON user_inventory(user_id, status);
CREATE INDEX idx_inventory_active ON user_inventory(user_id, status, expires_at) WHERE status = 'active';
CREATE INDEX idx_inventory_category ON user_inventory(user_id, product_id);
CREATE INDEX idx_usage_history_user ON item_usage_history(user_id, used_at DESC);
CREATE INDEX idx_usage_history_item ON item_usage_history(item_id, used_at DESC);
CREATE INDEX idx_equipped_cosmetics_user ON equipped_cosmetics(user_id);

-- Refresh materialized view periodically (cron job)
CREATE OR REPLACE FUNCTION refresh_active_power_ups()
RETURNS void AS $$
BEGIN
  REFRESH MATERIALIZED VIEW active_power_ups;
END;
$$ LANGUAGE plpgsql;
```

### Business Logic

```typescript
class InventoryService {
  /**
   * Activate a power-up item
   */
  async activatePowerUp(userId: string, itemId: string): Promise<ActivationResult> {
    // 1. Validate item exists and is available
    const item = await this.getInventoryItem(userId, itemId);
    if (!item || item.status !== 'available') {
      throw new Error('Item not available for activation');
    }

    // 2. Check power-up slots limit
    const activeCount = await this.getActivePowerUpsCount(userId);
    const maxSlots = await this.getMaxPowerUpSlots(userId);
    if (activeCount >= maxSlots) {
      throw new Error(`Maximum ${maxSlots} power-ups can be active simultaneously`);
    }

    // 3. Check if same power-up already active (no stacking)
    const existingActive = await this.checkDuplicateActivePowerUp(userId, item.productId);
    if (existingActive) {
      throw new Error('This power-up is already active');
    }

    // 4. Activate power-up
    const now = new Date();
    const expiresAt = new Date(now.getTime() + item.duration * 1000);

    await db.query(`
      UPDATE user_inventory
      SET status = 'active',
          activated_at = $1,
          expires_at = $2,
          remaining_time = $3,
          updated_at = $1
      WHERE id = $4
    `, [now, expiresAt, item.duration, itemId]);

    // 5. Apply effects to user stats
    await this.applyPowerUpEffects(userId, item.effects);

    // 6. Schedule auto-deactivation
    await this.scheduleDeactivation(itemId, expiresAt);

    // 7. Log activation
    await this.logItemUsage(userId, itemId, 'activated', {});

    return {
      success: true,
      activatedItem: item,
      expiresAt,
      effects: item.effects
    };
  }

  /**
   * Use a consumable item
   */
  async useConsumableItem(
    userId: string,
    itemId: string,
    context?: string
  ): Promise<UsageResult> {
    // 1. Validate item
    const item = await this.getInventoryItem(userId, itemId);
    if (!item || item.quantity <= 0) {
      throw new Error('Item not available');
    }

    // 2. Decrement quantity
    const newQuantity = item.quantity - 1;
    const newStatus = newQuantity === 0 ? 'used' : 'available';

    await db.query(`
      UPDATE user_inventory
      SET quantity = $1,
          status = $2,
          times_used = times_used + 1,
          last_used_at = NOW(),
          updated_at = NOW()
      WHERE id = $3
    `, [newQuantity, newStatus, itemId]);

    // 3. Apply item effects
    const result = await this.applyItemEffects(userId, item, context);

    // 4. Log usage
    await this.logItemUsage(userId, itemId, context || 'manual_use', result);

    // 5. Notify if depleted
    if (newQuantity === 0) {
      await this.notifyItemDepleted(userId, item);
    }

    return result;
  }

  /**
   * Equip cosmetic item
   */
  async equipCosmetic(userId: string, itemId: string, slot: string): Promise<void> {
    // 1. Validate item is cosmetic
    const item = await this.getInventoryItem(userId, itemId);
    if (item.category !== 'cosmetic') {
      throw new Error('Only cosmetic items can be equipped');
    }

    // 2. Unequip current item in slot (if any)
    await db.query(`
      UPDATE user_inventory
      SET is_equipped = FALSE
      WHERE user_id = $1
        AND id IN (
          SELECT item_id FROM equipped_cosmetics WHERE user_id = $1 AND slot = $2
        )
    `, [userId, slot]);

    // 3. Equip new item
    await db.query(`
      INSERT INTO equipped_cosmetics (user_id, slot, item_id)
      VALUES ($1, $2, $3)
      ON CONFLICT (user_id, slot)
      DO UPDATE SET item_id = $3, equipped_at = NOW()
    `, [userId, slot, itemId]);

    await db.query(`
      UPDATE user_inventory
      SET is_equipped = TRUE, updated_at = NOW()
      WHERE id = $1
    `, [itemId]);

    // 4. Update user profile appearance
    await this.updateUserAppearance(userId);
  }

  /**
   * Monitor and expire power-ups (background job)
   */
  async monitorActivePowerUps(): Promise<void> {
    const expiredPowerUps = await db.query(`
      SELECT id, user_id, product_id
      FROM user_inventory
      WHERE status = 'active'
        AND expires_at <= NOW()
    `);

    for (const powerUp of expiredPowerUps) {
      await this.deactivatePowerUp(powerUp.user_id, powerUp.id, 'expired');
    }
  }

  /**
   * Calculate inventory statistics
   */
  async calculateInventoryStats(userId: string): Promise<InventoryStats> {
    const stats = await db.query(`
      SELECT
        COUNT(*) as total_items,
        COUNT(*) FILTER (WHERE status = 'active') as active_items,
        SUM(acquisition_price * quantity) as total_value,
        COUNT(*) FILTER (WHERE sp.category = 'power-up') as power_ups,
        COUNT(*) FILTER (WHERE sp.category = 'consumable') as consumables,
        COUNT(*) FILTER (WHERE sp.category = 'cosmetic') as cosmetics,
        COUNT(*) FILTER (WHERE sp.category = 'educational') as educational
      FROM user_inventory ui
      JOIN shop_products sp ON ui.product_id = sp.id
      WHERE ui.user_id = $1
    `, [userId]);

    // Most used item
    const mostUsed = await db.query(`
      SELECT ui.*, sp.name
      FROM user_inventory ui
      JOIN shop_products sp ON ui.product_id = sp.id
      WHERE ui.user_id = $1
      ORDER BY ui.times_used DESC
      LIMIT 1
    `, [userId]);

    return {
      totalItems: stats.total_items,
      activeItems: stats.active_items,
      totalValue: stats.total_value,
      categoryBreakdown: {
        powerUps: stats.power_ups,
        consumables: stats.consumables,
        cosmetics: stats.cosmetics,
        educational: stats.educational
      },
      usageStats: {
        mostUsedItem: mostUsed[0],
        // ... more stats
      }
    };
  }
}
```

### Background Jobs

```typescript
// Cron job to expire power-ups
cron.schedule('*/30 * * * * *', async () => {
  // Every 30 seconds, check for expired power-ups
  await inventoryService.monitorActivePowerUps();
});

// Cron job to send expiration warnings
cron.schedule('* * * * *', async () => {
  // Every minute, check for power-ups expiring soon
  const soonToExpire = await db.query(`
    SELECT ui.id, ui.user_id, sp.name, ui.remaining_time
    FROM user_inventory ui
    JOIN shop_products sp ON ui.product_id = sp.id
    WHERE ui.status = 'active'
      AND ui.remaining_time BETWEEN 240 AND 360
  `);

  for (const item of soonToExpire) {
    await notificationService.send(item.user_id, {
      type: 'power_up_expiring',
      title: `${item.name} está por expirar`,
      body: `Te quedan ${Math.floor(item.remaining_time / 60)} minutos`,
      priority: 'high'
    });
  }
});

// Refresh materialized view
cron.schedule('*/5 * * * *', async () => {
  // Every 5 minutes, refresh active power-ups view
  await db.query('REFRESH MATERIALIZED VIEW active_power_ups');
});
```

---

## Mockups y Diseño

### Vista Principal - Desktop
```
┌───────────────────────────────────────────────────────────────────────┐
│  [≡] Gamilit            INVENTARIO                    🪙 450 Cacao    │
├───────────────────────────────────────────────────────────────────────┤
│                                                                         │
│  📦 MI INVENTARIO                                                       │
│  ┌─────────────────────────────────────────────────────────────────┐  │
│  │  Total: 28 items  │  Activos: 2  │  Valor: 1,240 🪙  │  23/50   │  │
│  └─────────────────────────────────────────────────────────────────┘  │
│                                                                         │
│  [🔥 Activos] [⚡ Power-Ups] [📦 Consumibles] [🎨 Cosméticos]         │
│  [📚 Educativos] [📜 Historial]                                        │
│                                                                         │
│  🔍 [Buscar items...]         [Filtros ▼] [Ordenar: Fecha ▼]         │
│                                                                         │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│  ⚡ POWER-UPS ACTIVOS (2/3 slots)                                      │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│                                                                         │
│  ┌─────────────────────────────────┐ ┌─────────────────────────────┐ │
│  │ 🔥 Doble XP [ACTIVO]            │ │ 💰 +50% Coins [ACTIVO]      │ │
│  │ Duplica XP ganado               │ │ Bonificación de Cacao       │ │
│  │ ████████████░░░░ 24:15 restante │ │ ████████████████ 48:32 rest.│ │
│  │ XP Ganado: +180 XP              │ │ Coins Extra: +75 🪙         │ │
│  │ [Desactivar]                    │ │ [Desactivar]                │ │
│  └─────────────────────────────────┘ └─────────────────────────────┘ │
│                                                                         │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│  📦 ITEMS DISPONIBLES                                                  │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│                                                                         │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐        │
│  │ 💡      │ │ ⏱️       │ │ 🛡️       │ │ 📚      │ │ 🎨      │        │
│  │ Hints   │ │ Tiempo  │ │ Protect │ │ Guía M2 │ │ Avatar  │        │
│  │ x5      │ │ Extra   │ │ Racha   │ │         │ │ Maya    │        │
│  │         │ │         │ │ x1      │ │         │ │ [EPIC]  │        │
│  │ [USAR]  │ │ [ACTIVAR]│ │ [ACTIVAR]│ │[DESCAR]│ │ [EQUIPAR]│        │
│  └─────────┘ └─────────┘ └─────────┘ └─────────┘ └─────────┘        │
│                                                                         │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐                    │
│  │ 📝      │ │ 🎯      │ │ 🏆      │ │ ✨      │                    │
│  │ Revisión│ │ Práctica│ │ Badge   │ │ Efecto  │                    │
│  │ Errores │ │ Extra   │ │ Oro     │ │ Sparkle │                    │
│  │ x2      │ │ x3      │ │ [RARE]  │ │         │                    │
│  │ [USAR]  │ │ [USAR]  │ │ [INFO]  │ │ [EQUIPAR]│                    │
│  └─────────┘ └─────────┘ └─────────┘ └─────────┘                    │
│                                                                         │
└───────────────────────────────────────────────────────────────────────┘
```

### Item Detail Modal
```
┌─────────────────────────────────────────────────────────────┐
│  💡 DETALLES DEL ITEM                                  [✕]  │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌──────────────┐                                           │
│  │              │   💡 Pack de Hints                        │
│  │      💡      │   [CONSUMABLE] [COMMON]                   │
│  │    HINTS     │                                           │
│  │              │   Cantidad: 5 usos disponibles            │
│  └──────────────┘                                           │
│                    Valor: 30 🪙 Cacao                       │
│  DESCRIPCIÓN                                                │
│  ────────────────────────────────────────────────────────  │
│  Proporciona 5 pistas (hints) que puedes usar en           │
│  cualquier mecánica educativa para revelar respuestas       │
│  o recibir ayuda contextual.                                │
│                                                              │
│  USO RECOMENDADO                                            │
│  ────────────────────────────────────────────────────────  │
│  ✓ Crucigramas científicos                                  │
│  ✓ Sopas de letras                                          │
│  ✓ Mapas conceptuales                                       │
│  ✓ Líneas de tiempo                                         │
│                                                              │
│  ESTADÍSTICAS                                               │
│  ────────────────────────────────────────────────────────  │
│  Veces usado: 12                                            │
│  Última vez: Hace 2 días                                    │
│  Efectividad: 85% (Te ayudó a completar actividades)       │
│  Contexto más común: Crucigramas                            │
│                                                              │
│  INFORMACIÓN ADICIONAL                                      │
│  ────────────────────────────────────────────────────────  │
│  Adquirido: 15 Oct 2025, 14:30                             │
│  Fuente: Compra en Tienda                                   │
│  Expira: Nunca                                              │
│                                                              │
│  [USAR AHORA]  [VER HISTORIAL]  [COMPRAR MÁS]  [CERRAR]   │
└─────────────────────────────────────────────────────────────┘
```

### Vista Mobile
```
┌─────────────────────────┐
│ [←] INVENTARIO  🪙 450  │
├─────────────────────────┤
│ 📦 28 items │ ⚡2 activ │
│ [23/50 slots]           │
│                         │
│ [Activos][Power][Consu] │
│ [Cosmet][Educa][Histor] │
│                         │
│ 🔍 [Buscar...] [⚙️]     │
│                         │
│ ━━━━ ACTIVOS (2/3) ━━━━│
│                         │
│ ┌─────────────────────┐ │
│ │ 🔥 Doble XP         │ │
│ │ [ACTIVO]            │ │
│ │ ████████░░ 24:15    │ │
│ │ XP: +180            │ │
│ │ [Desactivar]        │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 💰 +50% Coins       │ │
│ │ [ACTIVO]            │ │
│ │ ████████████ 48:32  │ │
│ │ Coins: +75 🪙       │ │
│ │ [Desactivar]        │ │
│ └─────────────────────┘ │
│                         │
│ ━━━━ DISPONIBLES ━━━━━━│
│                         │
│ ┌─────────┬─────────┐  │
│ │ 💡Hints │ ⏱️Extra │  │
│ │ x5      │ Time    │  │
│ │ [USAR]  │ [USAR]  │  │
│ └─────────┴─────────┘  │
│                         │
│ ┌─────────┬─────────┐  │
│ │ 🛡️Racha │ 📚Guía  │  │
│ │ x1      │ M2      │  │
│ │ [USAR]  │ [VER]   │  │
│ └─────────┴─────────┘  │
│                         │
│ [Ver Más Items ▼]      │
└─────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Componente `InventoryPage.tsx` implementado
- [ ] Tabs de categorización funcionales
- [ ] Sistema de power-ups activos con timers en tiempo real
- [ ] Gestión de consumibles con decremento de cantidad
- [ ] Sistema de equipamiento de cosméticos con preview
- [ ] Modal de detalles de item completo
- [ ] Historial de uso con timeline visual
- [ ] Búsqueda y filtrado avanzado
- [ ] Sistema de notificaciones de expiración
- [ ] Diseño responsive 100% funcional
- [ ] Animaciones con Framer Motion
- [ ] Gestión de capacidad de inventario

### Backend
- [ ] API endpoints implementados y documentados
- [ ] Schema de BD con todas las tablas
- [ ] Lógica de activación/desactivación de power-ups
- [ ] Sistema de expiración automática (background jobs)
- [ ] Tracking de estadísticas de uso
- [ ] Sistema de equipamiento de cosméticos
- [ ] Cálculo de stats de inventario
- [ ] Caching con Redis para items activos
- [ ] Materialized views para performance

### Testing
- [ ] Tests unitarios (>80% cobertura)
- [ ] Tests de integración API
- [ ] Tests E2E: flujos completos
- [ ] Tests de timers y expiración
- [ ] Tests de regresión visual
- [ ] Tests de performance
- [ ] Tests de accesibilidad WCAG 2.1 AA

### Documentación
- [ ] README de inventario
- [ ] API documentation (Swagger)
- [ ] Guía de uso para estudiantes
- [ ] Documentación de power-ups y efectos

### QA
- [ ] Code review aprobado
- [ ] Testing en múltiples navegadores
- [ ] Testing en dispositivos móviles
- [ ] Validación UX
- [ ] Performance: Lighthouse >90
- [ ] Sin bugs críticos

### Deploy
- [ ] Deploy a staging
- [ ] Testing en staging
- [ ] Deploy a producción
- [ ] Monitoreo configurado
- [ ] Alertas configuradas

---

## Dependencias

### Depende de (Bloqueantes)
- **US-005-06**: ShopPage - Items comprados aparecen en inventario
- **EPIC-001**: Sistema de Economía - Power-ups afectan Cacao Coins
- **US-001-01**: Autenticación - Usuario autenticado requerido

### Bloquea a (Posteriores)
- **US-005-03**: GamificationPage - Muestra power-ups activos
- **US-005-05**: AchievementsPage - Badges obtenidos aparecen aquí
- **US-005-08**: TeacherDashboardPage - Profesores ven uso de items de estudiantes

### Relacionadas
- **US-002-01**: Sistema de Gamificación - Power-ups afectan XP/Coins
- **US-003-XX**: Mecánicas Educativas - Consumibles se usan en mecánicas

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Timers de power-ups desincronizados | Media | Alto | Sincronización con servidor cada 30s, manejo de deriva temporal |
| Performance degradada con muchos items activos | Media | Medio | Materialized views, caching agresivo, paginación |
| Pérdida de items por errores de red | Baja | Alto | Transacciones atómicas, logs detallados, sistema de recuperación |
| Confusión de UI con muchas categorías | Alta | Medio | Tabs claros, filtros intuitivos, onboarding guiado |
| Expiración inesperada de power-ups | Media | Medio | Notificaciones múltiples, warnings claros, pausar cuando no esté activo |

---

## Estimación Detallada

### Desglose de Tareas (8 SP = 1.5 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseño UX/UI | 6h | UX Designer |
| Componentes de inventario | 10h | Frontend Dev |
| Sistema de power-ups activos con timers | 8h | Frontend + Backend |
| Gestión de consumibles | 6h | Frontend Dev |
| Sistema de cosméticos | 6h | Frontend Dev |
| API endpoints | 10h | Backend Dev |
| Background jobs (expiración) | 6h | Backend Dev |
| Schema BD + migraciones | 4h | Backend Dev |
| Sistema de notificaciones | 6h | Fullstack |
| Historial de uso | 6h | Frontend + Backend |
| Testing | 10h | QA + Devs |
| Documentación | 4h | Tech Lead |
| **TOTAL** | **82h** | **~1.5 días (equipo de 6)** |

---

## Tags

#inventory #economy #power-ups #consumables #cosmetics #student-interface #item-management #timers #notifications #react #typescript #pending #phase2

---

## Referencias

- [EPIC-001: Sistema de Economía Cacao](../../EP001-economy-cacao/README.md)
- [US-005-06: ShopPage](./US-005-06-shop-page.md)
- [Maya Design System](../documentacion/sistema-diseno-maya.md)
- [Economy Components](../../EP001-economy-cacao/componentes/)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente
**Versión**: 1.0
