# US-005-06: ShopPage - Student Economy Interface

## Información Básica

- **ID**: US-005-06
- **Título**: ShopPage - Tienda de Power-Ups y Items Educativos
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
**Quiero** acceder a una tienda donde pueda comprar power-ups, items educativos y mejoras con mis Cacao Coins
**Para** potenciar mi experiencia de aprendizaje, desbloquear ventajas y personalizar mi progreso académico

---

## Valor de Negocio

### Impacto Pedagógico
- **Motivación Extrínseca**: Sistema de recompensas tangibles que incentiva el esfuerzo académico
- **Gestión de Recursos**: Enseña planificación financiera y priorización de inversiones
- **Personalización del Aprendizaje**: Permite a estudiantes elegir su camino de mejora
- **Engagement Sostenido**: Mantiene interés a largo plazo con objetivos de compra alcanzables
- **Gamificación Económica**: Transforma logros académicos en capital virtual útil

### Métricas de Éxito
- **Tasa de Visita**: >60% de estudiantes visitan la tienda semanalmente
- **Conversión de Compra**: >40% realizan al menos 1 compra mensual
- **Engagement**: Tiempo promedio en tienda >3 minutos
- **Satisfacción**: Rating >4.3/5 en encuestas
- **ROI Educativo**: Estudiantes que compran power-ups mejoran desempeño en 15%

---

## Criterios de Aceptación

### CA-01: Vista Principal de Tienda
**Dado** que un estudiante autenticado accede a /shop
**Cuando** la página se carga
**Entonces** debe visualizar:
- Banner principal con ofertas destacadas y promociones rotativas
- Balance actual de Cacao Coins en header (actualizado en tiempo real)
- Categorías de productos: Power-Ups, Items Educativos, Cosméticos, Ofertas Especiales
- Grid de productos con cards visuales (imagen, nombre, precio, descripción breve)
- Filtros laterales: Por precio, por categoría, por popularidad, por disponibilidad
- Buscador de productos con autocompletado
- Diseño responsive adaptado a mobile, tablet y desktop

### CA-02: Catálogo de Power-Ups
**Dado** que el estudiante navega la sección de Power-Ups
**Cuando** visualiza los productos disponibles
**Entonces** debe ver items como:
- **Doble XP (50 Cacao)**: Duplica XP ganado durante 30 minutos
- **Multiplicador de Coins (75 Cacao)**: +50% Cacao Coins por 1 hora
- **Revelador de Respuestas (100 Cacao)**: Muestra 3 hints gratuitos en próxima actividad
- **Protector de Racha (120 Cacao)**: Protege racha de días activos por 3 días
- **Tiempo Extra (60 Cacao)**: +10 minutos en exámenes con límite de tiempo
- Cada item con icono temático Maya, descripción detallada, duración/usos
- Indicador de "Activo" si el power-up ya está en uso
- Restricción de uso simultáneo (no acumular mismo power-up)

### CA-03: Items Educativos
**Dado** que el estudiante explora Items Educativos
**Cuando** visualiza el catálogo
**Entonces** debe ver productos como:
- **Pack de Ayudas (30 Cacao)**: 5 hints para usar en cualquier mecánica
- **Desbloqueo Anticipado (150 Cacao)**: Acceso a contenido del próximo nivel
- **Revisión de Errores (40 Cacao)**: Análisis detallado de respuestas incorrectas
- **Guía de Estudio (80 Cacao)**: Resumen PDF descargable del módulo
- **Sesión de Práctica Extra (50 Cacao)**: Intento adicional en ejercicios completados
- Badges que indican valor educativo (Recomendado por Profesores)
- Vista previa de contenido antes de comprar

### CA-04: Carrito de Compras
**Dado** que el estudiante selecciona productos
**Cuando** hace clic en "Agregar al Carrito"
**Entonces** el sistema debe:
- Añadir item al carrito con animación de confirmación
- Actualizar contador de carrito en navbar (icono + número)
- Permitir modificar cantidad de items (si aplicable)
- Calcular total de Cacao Coins requeridos en tiempo real
- Aplicar descuentos automáticos (packs, ofertas temporales)
- Mostrar resumen: subtotal, descuentos, total final
- Validar que el estudiante tenga suficiente balance antes de checkout
- Permitir eliminar items del carrito

### CA-05: Proceso de Checkout
**Dado** que el estudiante está en el carrito con items seleccionados
**Cuando** hace clic en "Confirmar Compra"
**Entonces** el sistema debe:
- Mostrar modal de confirmación con resumen final
- Validar balance de Cacao Coins actualizado
- Descontar Cacao Coins de la cuenta del estudiante
- Registrar transacción en historial con timestamp
- Activar power-ups automáticamente (si son de uso inmediato)
- Agregar items al inventario del estudiante
- Mostrar mensaje de éxito con animación celebratoria
- Enviar notificación de compra exitosa
- Ofrecer "Comprar Más" o "Ir a Inventario"
- Bloquear compras duplicadas si ya se posee el item (items únicos)

### CA-06: Ofertas y Promociones
**Dado** que existen ofertas especiales activas
**Cuando** el estudiante visita la tienda
**Entonces** debe visualizar:
- Sección destacada de "Ofertas del Día" con countdown timer
- Descuentos porcentuales claramente marcados (ej: -30% en badge rojo)
- Packs promocionales (3x2, bundles temáticos)
- Ofertas por tiempo limitado con barra de progreso temporal
- Ofertas desbloqueadas por logros (ej: "Completaste Módulo 1: 20% OFF")
- Historia de compras que bloquea ofertas de primera compra ya usadas
- Notificaciones push cuando aparecen nuevas ofertas relevantes

### CA-07: Sistema de Recomendaciones
**Dado** que el estudiante tiene historial de actividad
**Cuando** navega la tienda
**Entonces** el sistema debe:
- Mostrar sección "Recomendado Para Ti" basado en:
  - Módulos que está cursando actualmente
  - Power-ups que usa frecuentemente
  - Items que compraron estudiantes similares
  - Necesidades detectadas (ej: bajo XP → recomendar Doble XP)
- Ordenar productos por relevancia personalizada
- Explicar brevemente por qué se recomienda cada item
- Actualizar recomendaciones semanalmente

### CA-08: Detalles de Producto
**Dado** que el estudiante hace clic en un producto
**Cuando** accede a la vista detallada
**Entonces** debe visualizar:
- Imagen principal del item en alta resolución
- Nombre, precio en Cacao Coins, categoría
- Descripción completa del funcionamiento
- Estadísticas de efectividad (ej: "Usado por 4,520 estudiantes")
- Beneficios detallados (bullet points)
- Duración o usos disponibles
- Restricciones de uso (no acumulable, una vez por día, etc.)
- Reviews de otros estudiantes (rating de estrellas, comentarios)
- Productos relacionados (ej: "También te puede interesar...")
- Botón destacado "Comprar Ahora" o "Agregar al Carrito"
- Indicador de disponibilidad (En Stock, Agotado, Próximamente)

### CA-09: Historial de Compras
**Dado** que el estudiante accede a su historial de compras
**Cuando** navega a la sección "Mis Compras"
**Entonces** debe ver:
- Lista cronológica de todas las transacciones
- Por cada compra: fecha, items adquiridos, precio pagado, estado
- Filtros: por fecha, por categoría, por precio
- Total de Cacao Coins gastados (estadística)
- Opciones de re-compra rápida de items favoritos
- Descarga de recibo digital (PDF) de cada transacción
- Indicador de items actualmente activos vs. ya consumidos

### CA-10: Validación de Balance Insuficiente
**Dado** que el estudiante intenta comprar un producto
**Cuando** no tiene suficiente Cacao Coins
**Entonces** el sistema debe:
- Mostrar modal explicativo: "Balance insuficiente"
- Indicar cuántos Cacao Coins faltan para completar la compra
- Sugerir actividades para ganar más Cacao (links directos)
- Ofrecer "Agregar a Lista de Deseos" para comprar después
- Mostrar barra de progreso visual hacia la meta de compra
- Enviar notificación cuando alcance el balance necesario

---

## Notas Técnicas

### Frontend Components

#### Estructura de Archivos
```
src/pages/student/economy/
├── ShopPage.tsx                 # Main shop page container
├── components/
│   ├── ShopHeader.tsx           # Balance, search, filters
│   ├── ProductGrid.tsx          # Products display grid
│   ├── ProductCard.tsx          # Individual product card
│   ├── ProductDetail.tsx        # Product modal/page detail
│   ├── ShoppingCart.tsx         # Cart sidebar/modal
│   ├── CheckoutModal.tsx        # Purchase confirmation
│   ├── OffersCarousel.tsx       # Daily offers carousel
│   ├── RecommendationsSection.tsx # Personalized recommendations
│   └── PurchaseHistory.tsx      # Transaction history
```

#### TypeScript Interfaces
```typescript
interface ShopProduct {
  id: string;
  name: string;
  description: string;
  shortDescription: string;
  category: 'power-up' | 'educational' | 'cosmetic' | 'special';
  price: number;                    // Cacao Coins
  originalPrice?: number;            // For discounts
  imageUrl: string;
  iconUrl: string;
  rarity: 'common' | 'rare' | 'epic' | 'legendary';
  effects: ProductEffect[];
  duration?: number;                 // Minutes/hours
  usageLimit?: number;               // Max uses
  stackable: boolean;
  inStock: boolean;
  popularityScore: number;
  tags: string[];
  restrictions?: ProductRestriction[];
}

interface ProductEffect {
  type: 'xp_multiplier' | 'coin_multiplier' | 'hint_reveal' | 'time_extension';
  value: number;
  description: string;
}

interface ShoppingCartItem {
  product: ShopProduct;
  quantity: number;
  appliedDiscount?: number;
}

interface Transaction {
  id: string;
  userId: string;
  items: ShoppingCartItem[];
  totalPrice: number;
  cacaoBalance: number;           // Balance after purchase
  timestamp: Date;
  status: 'completed' | 'pending' | 'failed';
}
```

#### State Management (Zustand)
```typescript
interface ShopStore {
  // State
  products: ShopProduct[];
  cart: ShoppingCartItem[];
  userBalance: number;
  activeOffers: Offer[];
  purchaseHistory: Transaction[];
  filters: ShopFilters;

  // Actions
  addToCart: (product: ShopProduct) => void;
  removeFromCart: (productId: string) => void;
  updateQuantity: (productId: string, quantity: number) => void;
  clearCart: () => void;
  completePurchase: () => Promise<void>;
  fetchProducts: (filters?: ShopFilters) => Promise<void>;
  applyFilters: (filters: ShopFilters) => void;
}
```

### Backend API Endpoints

```typescript
// GET /api/shop/products
// Returns catalog with filters
Response: {
  products: ShopProduct[];
  total: number;
  page: number;
  filters: AvailableFilters;
}

// GET /api/shop/products/:id
// Product details
Response: ShopProduct

// POST /api/shop/cart/add
// Add item to cart
Request: {
  userId: string;
  productId: string;
  quantity: number;
}
Response: {
  cart: ShoppingCartItem[];
  total: number;
}

// POST /api/shop/purchase
// Complete purchase
Request: {
  userId: string;
  cartItems: ShoppingCartItem[];
}
Response: {
  success: boolean;
  transaction: Transaction;
  newBalance: number;
  activatedPowerUps: PowerUp[];
  errors?: string[];
}

// GET /api/shop/recommendations/:userId
// Personalized recommendations
Response: {
  recommended: ShopProduct[];
  reason: string;
}

// GET /api/shop/offers
// Current active offers
Response: {
  dailyOffers: Offer[];
  timedOffers: Offer[];
  achievementOffers: Offer[];
}

// GET /api/shop/history/:userId
// Purchase history
Response: {
  transactions: Transaction[];
  totalSpent: number;
  favoriteCategory: string;
}
```

### Database Schema

```sql
-- Shop products catalog
CREATE TABLE shop_products (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(200) NOT NULL,
  description TEXT,
  short_description VARCHAR(500),
  category VARCHAR(50) CHECK (category IN ('power-up', 'educational', 'cosmetic', 'special')),
  price INTEGER NOT NULL CHECK (price > 0),
  original_price INTEGER,
  image_url TEXT,
  icon_url TEXT,
  rarity VARCHAR(20) CHECK (rarity IN ('common', 'rare', 'epic', 'legendary')),
  effects JSONB NOT NULL,
  duration INTEGER,
  usage_limit INTEGER,
  stackable BOOLEAN DEFAULT FALSE,
  in_stock BOOLEAN DEFAULT TRUE,
  popularity_score INTEGER DEFAULT 0,
  tags TEXT[],
  restrictions JSONB,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Shopping cart (temporary)
CREATE TABLE shopping_carts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  items JSONB NOT NULL,
  total_price INTEGER NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  expires_at TIMESTAMP DEFAULT NOW() + INTERVAL '7 days',
  UNIQUE(user_id)
);

-- Purchase transactions
CREATE TABLE shop_transactions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  items JSONB NOT NULL,
  total_price INTEGER NOT NULL,
  cacao_balance_after INTEGER NOT NULL,
  status VARCHAR(20) CHECK (status IN ('completed', 'pending', 'failed')),
  transaction_type VARCHAR(50) DEFAULT 'shop_purchase',
  metadata JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Active offers
CREATE TABLE shop_offers (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id UUID REFERENCES shop_products(id),
  discount_percentage INTEGER CHECK (discount_percentage BETWEEN 0 AND 100),
  offer_type VARCHAR(50) CHECK (offer_type IN ('daily', 'timed', 'achievement', 'bundle')),
  requirements JSONB,
  starts_at TIMESTAMP NOT NULL,
  ends_at TIMESTAMP NOT NULL,
  active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- User wishlists
CREATE TABLE user_wishlists (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  product_id UUID REFERENCES shop_products(id) ON DELETE CASCADE,
  notify_when_affordable BOOLEAN DEFAULT TRUE,
  added_at TIMESTAMP DEFAULT NOW(),
  UNIQUE(user_id, product_id)
);

-- Indexes
CREATE INDEX idx_shop_products_category ON shop_products(category);
CREATE INDEX idx_shop_products_price ON shop_products(price);
CREATE INDEX idx_shop_products_popularity ON shop_products(popularity_score DESC);
CREATE INDEX idx_shop_transactions_user ON shop_transactions(user_id, created_at DESC);
CREATE INDEX idx_shop_offers_active ON shop_offers(active, ends_at);
```

### Business Logic

```typescript
class ShopService {
  /**
   * Validates purchase and processes transaction
   */
  async processPurchase(
    userId: string,
    cartItems: ShoppingCartItem[]
  ): Promise<TransactionResult> {
    // 1. Calculate total price with discounts
    const totalPrice = this.calculateTotal(cartItems);

    // 2. Validate user balance
    const userBalance = await this.getUserCacaoBalance(userId);
    if (userBalance < totalPrice) {
      throw new InsufficientBalanceError(totalPrice - userBalance);
    }

    // 3. Validate product availability
    await this.validateProductsInStock(cartItems);

    // 4. Check purchase restrictions (cooldowns, limits)
    await this.validatePurchaseRestrictions(userId, cartItems);

    // 5. Process transaction atomically
    const transaction = await db.transaction(async (trx) => {
      // Deduct Cacao Coins
      await this.deductCacaoCoins(userId, totalPrice, trx);

      // Create transaction record
      const txRecord = await this.createTransaction(userId, cartItems, totalPrice, trx);

      // Activate power-ups or add to inventory
      await this.activatePurchasedItems(userId, cartItems, trx);

      // Update product popularity
      await this.updatePopularityScores(cartItems, trx);

      return txRecord;
    });

    // 6. Send notifications
    await this.notifyPurchaseSuccess(userId, transaction);

    // 7. Clear shopping cart
    await this.clearUserCart(userId);

    return {
      success: true,
      transaction,
      newBalance: userBalance - totalPrice
    };
  }

  /**
   * Generate personalized recommendations
   */
  async getRecommendations(userId: string): Promise<ShopProduct[]> {
    // Get user profile and activity
    const userProfile = await this.getUserProfile(userId);

    // Recommendation algorithm
    const recommendations = [];

    // 1. Current module items
    const moduleItems = await this.getItemsForModule(userProfile.currentModule);
    recommendations.push(...moduleItems);

    // 2. Frequently used power-ups (re-purchase)
    const frequentItems = await this.getFrequentPurchases(userId);
    recommendations.push(...frequentItems);

    // 3. Collaborative filtering (similar users)
    const similarUsers = await this.findSimilarUsers(userId);
    const popularAmongSimilar = await this.getPopularItemsForUsers(similarUsers);
    recommendations.push(...popularAmongSimilar);

    // 4. Performance-based (struggling? recommend power-ups)
    if (userProfile.averageScore < 70) {
      const helpItems = await this.getHelpfulPowerUps();
      recommendations.push(...helpItems);
    }

    // Deduplicate and score
    return this.rankRecommendations(recommendations, userProfile);
  }

  /**
   * Apply time-limited offers
   */
  async applyActiveOffers(cartItems: ShoppingCartItem[]): Promise<ShoppingCartItem[]> {
    const now = new Date();
    const activeOffers = await db.query(`
      SELECT * FROM shop_offers
      WHERE active = TRUE
        AND starts_at <= $1
        AND ends_at > $1
    `, [now]);

    return cartItems.map(item => {
      const offer = activeOffers.find(o => o.product_id === item.product.id);
      if (offer) {
        const discountedPrice = item.product.price * (1 - offer.discount_percentage / 100);
        return {
          ...item,
          appliedDiscount: offer.discount_percentage,
          product: {
            ...item.product,
            price: discountedPrice
          }
        };
      }
      return item;
    });
  }
}
```

### Performance Optimization

```typescript
// Cache frequently accessed products
const CACHE_TTL = 3600; // 1 hour

async function getCachedProducts(category?: string) {
  const cacheKey = `shop:products:${category || 'all'}`;

  let products = await redis.get(cacheKey);

  if (!products) {
    products = await db.query(
      'SELECT * FROM shop_products WHERE category = $1 OR $1 IS NULL',
      [category]
    );

    await redis.setex(cacheKey, CACHE_TTL, JSON.stringify(products));
  }

  return JSON.parse(products);
}

// Optimistic UI updates
const addToCartOptimistic = (product: ShopProduct) => {
  // Update UI immediately
  setCart(prev => [...prev, { product, quantity: 1 }]);

  // Sync with backend asynchronously
  api.post('/shop/cart/add', { productId: product.id })
    .catch(error => {
      // Rollback on failure
      setCart(prev => prev.filter(item => item.product.id !== product.id));
      showError('Error al agregar al carrito');
    });
};
```

---

## Mockups y Diseño

### Vista Principal - Desktop
```
┌───────────────────────────────────────────────────────────────────────┐
│  [≡] Gamilit             TIENDA              🛒 Cart(2)  🪙 450 Cacao │
├───────────────────────────────────────────────────────────────────────┤
│                                                                         │
│  ╔═════════════════════════════════════════════════════════════════╗  │
│  ║  🎯 OFERTA DEL DÍA: Doble XP -30% OFF  [Termina en 05:32:18]   ║  │
│  ╚═════════════════════════════════════════════════════════════════╝  │
│                                                                         │
│  ┌──────────────┐                                                      │
│  │ FILTROS      │  🔍 [Buscar productos...]                            │
│  ├──────────────┤                                                      │
│  │ □ Power-Ups  │  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐  │
│  │ □ Educativos │  │ 🔥      │ │ 💰      │ │ 💡      │ │ 🛡️       │  │
│  │ □ Cosméticos │  │ Doble XP│ │ +50%    │ │ 3 Hints │ │ Protec  │  │
│  │ □ Ofertas    │  │         │ │ Coins   │ │ Gratis  │ │ Racha   │  │
│  ├──────────────┤  │ 35 🪙   │ │ 75 🪙   │ │ 100 🪙  │ │ 120 🪙  │  │
│  │ PRECIO       │  │ [-30%]  │ │         │ │         │ │         │  │
│  │ ▓▓▓▓░░ 0-200│  │ [+CARRO]│ │ [+CARRO]│ │ [+CARRO]│ │ [+CARRO]│  │
│  │              │  └─────────┘ └─────────┘ └─────────┘ └─────────┘  │
│  │ ORDEN        │                                                      │
│  │ ● Popular    │  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐  │
│  │ ○ Precio ↑   │  │ ⏱️       │ │ 📚      │ │ 🎨      │ │ 📊      │  │
│  │ ○ Precio ↓   │  │ Tiempo  │ │ Pack    │ │ Avatar  │ │ Análisis│  │
│  │ ○ Nuevo      │  │ Extra   │ │ Ayudas  │ │ Border  │ │ Errores │  │
│  └──────────────┘  │ 60 🪙   │ │ 30 🪙   │ │ 90 🪙   │ │ 40 🪙   │  │
│                     │         │ │ ⭐MEJOR │ │         │ │         │  │
│                     │ [+CARRO]│ │ [+CARRO]│ │ [+CARRO]│ │ [+CARRO]│  │
│                     └─────────┘ └─────────┘ └─────────┘ └─────────┘  │
│                                                                         │
│  💡 RECOMENDADO PARA TI                                                │
│  ┌─────────────────────────────────────────────────────────────────┐  │
│  │ Como estás en Módulo 2, te recomendamos: [Guía de Estudio M2]  │  │
│  └─────────────────────────────────────────────────────────────────┘  │
│                                                                         │
│  [Ver Más Productos]  [Historial de Compras]  [Lista de Deseos]       │
└───────────────────────────────────────────────────────────────────────┘
```

### Shopping Cart - Sidebar
```
┌───────────────────────────────────┐
│  🛒 CARRITO DE COMPRAS            │
├───────────────────────────────────┤
│                                   │
│  ┌─────────────────────────────┐ │
│  │ 🔥 Doble XP                 │ │
│  │ 30 minutos                  │ │
│  │ 35 🪙  [Qty: 1 ▼] [❌]      │ │
│  └─────────────────────────────┘ │
│                                   │
│  ┌─────────────────────────────┐ │
│  │ 💡 3 Hints Gratis           │ │
│  │ Próxima actividad           │ │
│  │ 100 🪙  [Qty: 1 ▼] [❌]     │ │
│  └─────────────────────────────┘ │
│                                   │
│  ────────────────────────────────│
│  Subtotal:        135 🪙         │
│  Descuento (-30%): -10 🪙        │
│  ────────────────────────────────│
│  TOTAL:           125 🪙         │
│                                   │
│  Tu balance: 450 🪙              │
│  Después de compra: 325 🪙       │
│                                   │
│  [CONFIRMAR COMPRA]              │
│  [Seguir Comprando]              │
└───────────────────────────────────┘
```

### Checkout Confirmation Modal
```
┌─────────────────────────────────────────┐
│  ✅ CONFIRMAR COMPRA                    │
├─────────────────────────────────────────┤
│                                         │
│  Estás por comprar:                     │
│                                         │
│  • Doble XP x1             35 🪙       │
│  • 3 Hints Gratis x1       100 🪙      │
│                                         │
│  ────────────────────────────────────  │
│  Total: 125 🪙                         │
│                                         │
│  Balance actual: 450 🪙                │
│  Después de compra: 325 🪙             │
│                                         │
│  Los power-ups se activarán            │
│  automáticamente después de la compra  │
│                                         │
│  [CANCELAR]    [CONFIRMAR COMPRA] ✓    │
└─────────────────────────────────────────┘
```

### Vista Mobile
```
┌─────────────────────────┐
│ [←] TIENDA  🛒(2) 🪙450 │
├─────────────────────────┤
│ 🔍 [Buscar...]          │
│                         │
│ 🎯 OFERTA DEL DÍA       │
│ ┌─────────────────────┐ │
│ │ 🔥 Doble XP         │ │
│ │ 35 🪙 [-30% OFF]    │ │
│ │ [Termina: 05:32:18] │ │
│ │ [COMPRAR AHORA]     │ │
│ └─────────────────────┘ │
│                         │
│ [Filtros ▼] [Orden ▼]  │
│                         │
│ ┌──────────┬──────────┐ │
│ │ 💰 +50%  │ 💡 Hints │ │
│ │ Coins    │ Gratis   │ │
│ │ 75 🪙    │ 100 🪙   │ │
│ │ [+]      │ [+]      │ │
│ └──────────┴──────────┘ │
│                         │
│ ┌──────────┬──────────┐ │
│ │ ⏱️ Extra │ 🛡️ Racha │ │
│ │ Time     │ Protect  │ │
│ │ 60 🪙    │ 120 🪙   │ │
│ │ [+]      │ [+]      │ │
│ └──────────┴──────────┘ │
│                         │
│ [Ver Más ▼]            │
└─────────────────────────┘
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Componente `ShopPage.tsx` implementado con TypeScript + React
- [ ] Sistema de filtros y búsqueda funcional
- [ ] Grid de productos con cards responsive
- [ ] Shopping cart con gestión de estado (Zustand)
- [ ] Proceso de checkout completo con validaciones
- [ ] Sistema de ofertas y descuentos automáticos
- [ ] Motor de recomendaciones personalizado implementado
- [ ] Historial de compras con filtros y exportación
- [ ] Diseño responsive 100% (mobile-first)
- [ ] Animaciones con Framer Motion (agregar al carrito, compra exitosa)
- [ ] Manejo de estados de carga y error

### Backend
- [ ] API endpoints implementados y documentados
- [ ] Schema de base de datos creado con migraciones
- [ ] Lógica de transacciones atómica (rollback en errores)
- [ ] Sistema de validación de balance y disponibilidad
- [ ] Motor de ofertas con expiración automática
- [ ] Algoritmo de recomendaciones implementado
- [ ] Caching de productos con Redis
- [ ] Registro de analytics de comportamiento de compra
- [ ] Webhooks para notificaciones de compra

### Testing
- [ ] Tests unitarios: Componentes React (>80% cobertura)
- [ ] Tests unitarios: Lógica de carrito y checkout
- [ ] Tests de integración: API endpoints
- [ ] Tests E2E: Flujo completo de compra
- [ ] Tests de regresión visual
- [ ] Tests de performance: <2s tiempo de carga
- [ ] Tests de accesibilidad: WCAG 2.1 AA
- [ ] Tests de seguridad: Validación de transacciones

### Documentación
- [ ] README con guía de uso de la tienda
- [ ] Documentación de API (Swagger/OpenAPI)
- [ ] Guía de configuración de productos
- [ ] Manual de gestión de ofertas
- [ ] Documentación de algoritmo de recomendaciones
- [ ] Guía pedagógica para profesores (qué recomendar comprar)

### QA
- [ ] Code review aprobado
- [ ] Testing manual en navegadores: Chrome, Firefox, Safari, Edge
- [ ] Testing en dispositivos: iOS, Android, Desktop
- [ ] Validación UX con 5+ estudiantes
- [ ] Performance: Lighthouse score >90
- [ ] Sin bugs críticos en Jira

### Deploy
- [ ] Deploy a staging exitoso
- [ ] Pruebas de transacciones en staging
- [ ] Deploy a producción con feature flag
- [ ] Monitoreo configurado (Sentry, DataDog)
- [ ] Alertas de transacciones fallidas configuradas
- [ ] Documentación de rollback preparada

---

## Dependencias

### Depende de (Bloqueantes)
- **EPIC-001**: Sistema de Economía Cacao - Requiere balance de Cacao Coins funcional
- **US-001-01**: Autenticación - Requiere usuario autenticado
- **US-001-02**: Dashboard - Requiere navegación desde dashboard
- **US-005-01**: DashboardPage - Integración de acceso a tienda

### Bloquea a (Posteriores)
- **US-005-07**: InventoryPage - Los items comprados aparecen en inventario
- **US-005-03**: GamificationPage - Power-ups activos se muestran ahí
- **US-005-08**: TeacherDashboardPage - Profesores ven estadísticas de compras

### Relacionadas
- **US-002-01**: Sistema de Recompensas - Cacao Coins ganados se usan aquí
- **US-002-03**: Sistema de Logros - Algunos items se desbloquean por logros
- **US-003-XX**: Mecánicas Educativas - Power-ups afectan rendimiento en mecánicas

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Inflación de Cacao Coins (precios desbalanceados) | Media | Alto | Análisis económico previo, ajustes basados en datos, sistema de precios dinámicos |
| Performance lenta con catálogo grande (100+ productos) | Media | Medio | Paginación, lazy loading, caching agresivo, virtualización |
| Transacciones duplicadas por doble clic | Alta | Alto | Debouncing, bloqueo de botón durante procesamiento, idempotencia en backend |
| Power-ups no se activan correctamente | Baja | Alto | Tests exhaustivos, logs detallados, sistema de reintentos automáticos |
| Estudiantes explotan sistema de descuentos | Baja | Medio | Validación de restricciones en backend, límites de uso, detección de fraude |
| Carrito se pierde al recargar página | Media | Bajo | Persistencia en localStorage, restauración automática |

---

## Estimación Detallada

### Desglose de Tareas (8 SP = 1.5 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseño UX/UI de tienda y wireframes | 6h | UX Designer |
| Componentes de productos (Grid, Card, Detail) | 8h | Frontend Dev |
| Sistema de carrito con Zustand | 6h | Frontend Dev |
| Proceso de checkout y validaciones | 8h | Frontend + Backend |
| Sistema de ofertas y descuentos | 6h | Backend Dev |
| Motor de recomendaciones | 8h | Backend Dev |
| API endpoints | 10h | Backend Dev |
| Schema de BD + migraciones | 4h | Backend Dev |
| Integración con sistema de Cacao Coins | 6h | Fullstack |
| Responsive design + animaciones | 8h | Frontend Dev |
| Testing unitario + integración | 10h | QA + Devs |
| Testing E2E flujo de compra | 6h | QA |
| Documentación técnica | 4h | Tech Lead |
| **TOTAL** | **90h** | **~1.5 días (equipo de 7)** |

---

## Tags

#economy #shop #cacao-coins #power-ups #student-interface #gamification #purchases #inventory #react #typescript #pending #phase2

---

## Referencias

- [EPIC-001: Sistema de Economía Cacao](../../EP001-economy-cacao/README.md)
- [Maya Design System](../../EP005-interfaces/documentacion/sistema-diseno-maya.md)
- [Available Components](../../EP005-interfaces/documentacion/componentes-disponibles.md)
- [Economy Components](../../EP001-economy-cacao/componentes/)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: Product Owner - Equipo Gamilit
**Estado**: Pendiente
**Versión**: 1.0
