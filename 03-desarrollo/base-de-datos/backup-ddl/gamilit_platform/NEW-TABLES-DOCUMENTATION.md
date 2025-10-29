# NUEVAS TABLAS - INTEGRACIÓN 2025-10-28

**Fecha de integración:** 2025-10-28
**Tablas agregadas:** 5
**Schemas afectados:** 3 (gamification_system, auth_management, progress_tracking)

---

## Resumen Ejecutivo

Se han integrado 5 tablas nuevas al sistema GAMILIT Platform para mejorar la funcionalidad de gamificación, preferencias de usuario y programación de misiones.

### Tablas Agregadas

| Schema | Tabla | Descripción | Dependencias |
|--------|-------|-------------|--------------|
| **gamification_system** | achievement_categories | Categorías de logros | Ninguna |
| **gamification_system** | active_boosts | Boosts temporales activos | auth_management.profiles |
| **gamification_system** | inventory_transactions | Historial de transacciones de inventario | auth_management.profiles |
| **auth_management** | user_preferences | Preferencias de usuario | auth_management.profiles |
| **progress_tracking** | scheduled_missions | Misiones programadas para aulas | auth_management.profiles |

---

## 1. gamification_system.achievement_categories

### Descripción
Categorías para organizar y clasificar los logros del sistema de gamificación.

### Estructura
```sql
CREATE TABLE gamification_system.achievement_categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    icon_url VARCHAR(500),
    display_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### Campos Principales
- **name**: Nombre único de la categoría (ej: educational, social, missions, special, collection)
- **display_order**: Orden de visualización (menor = primero)
- **is_active**: Indica si la categoría está activa

### Índices
- `idx_achievement_categories_active`: Categorías activas
- `idx_achievement_categories_display_order`: Orden de visualización
- `idx_achievement_categories_name`: Búsqueda por nombre

### Relaciones
- Ninguna (tabla independiente)

### Ubicación de Archivos
- **DDL**: `/schemas/gamification_system/tables/10-achievement_categories.sql`
- **Índices**: `/schemas/gamification_system/indexes/02-achievement_categories_indexes.sql`

---

## 2. gamification_system.active_boosts

### Descripción
Bonificadores temporales activos que multiplican XP, monedas, suerte o drop rate para usuarios.

### Estructura
```sql
CREATE TABLE gamification_system.active_boosts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth_management.profiles(id) ON DELETE CASCADE,
    boost_type VARCHAR(50) NOT NULL,
    multiplier NUMERIC(4,2) NOT NULL DEFAULT 1.0,
    source VARCHAR(100),
    activated_at TIMESTAMPTZ DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL,
    is_active BOOLEAN DEFAULT true
);
```

### Campos Principales
- **boost_type**: Tipo de bonificador (XP, COINS, LUCK, DROP_RATE)
- **multiplier**: Multiplicador del boost (>1.0, ej: 1.5 = +50%)
- **source**: Origen del boost (PREMIUM, EVENT, ITEM, ACHIEVEMENT)
- **expires_at**: Fecha de expiración

### Índices
- `idx_active_boosts_user`: Boosts por usuario
- `idx_active_boosts_expires`: Boosts próximos a expirar
- `idx_active_boosts_type`: Filtro por tipo de boost
- `idx_active_boosts_user_type`: Consultas usuario + tipo
- `idx_active_boosts_active`: Limpieza de boosts expirados

### Relaciones
- **user_id** → auth_management.profiles(id) ON DELETE CASCADE

### Ubicación de Archivos
- **DDL**: `/schemas/gamification_system/tables/11-active_boosts.sql`
- **Índices**: `/schemas/gamification_system/indexes/03-active_boosts_indexes.sql`

### Funciones Relacionadas
- `cleanup_expired_boosts()`: Desactiva boosts expirados (ver 02-MISSING-OBJECTS.sql)

---

## 3. gamification_system.inventory_transactions

### Descripción
Historial de transacciones de items del inventario (compras, usos, regalos, expiraciones).

### Estructura
```sql
CREATE TABLE gamification_system.inventory_transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth_management.profiles(id) ON DELETE CASCADE,
    item_id UUID NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    quantity INTEGER NOT NULL,
    metadata JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

### Campos Principales
- **transaction_type**: PURCHASE, USE, GIFT_SENT, GIFT_RECEIVED, EXPIRED, ADMIN_GRANT
- **quantity**: Cantidad de items (positivo/negativo)
- **metadata**: Información adicional JSON (precio, destinatario, motivo)

### Índices
- `idx_inventory_transactions_user`: Historial por usuario
- `idx_inventory_transactions_item`: Transacciones por item
- `idx_inventory_transactions_user_item`: Consultas usuario + item
- `idx_inventory_transactions_type`: Filtro por tipo
- `idx_inventory_transactions_created`: Orden por fecha (DESC)
- `idx_inventory_transactions_metadata`: Búsquedas en JSON (GIN)

### Relaciones
- **user_id** → auth_management.profiles(id) ON DELETE CASCADE

### Ubicación de Archivos
- **DDL**: `/schemas/gamification_system/tables/12-inventory_transactions.sql`
- **Índices**: `/schemas/gamification_system/indexes/04-inventory_transactions_indexes.sql`

---

## 4. auth_management.user_preferences

### Descripción
Preferencias personalizadas de usuario para interfaz y experiencia de la aplicación.

### Estructura
```sql
CREATE TABLE auth_management.user_preferences (
    user_id UUID PRIMARY KEY REFERENCES auth_management.profiles(id) ON DELETE CASCADE,
    theme VARCHAR(20) DEFAULT 'light',
    language VARCHAR(10) DEFAULT 'es',
    notifications_enabled BOOLEAN DEFAULT true,
    email_notifications BOOLEAN DEFAULT true,
    sound_enabled BOOLEAN DEFAULT true,
    tutorial_completed BOOLEAN DEFAULT false,
    preferences JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### Campos Principales
- **theme**: Tema de interfaz (light, dark, auto)
- **language**: Idioma (es, en)
- **notifications_enabled**: Notificaciones en app
- **email_notifications**: Notificaciones por email
- **sound_enabled**: Efectos de sonido
- **tutorial_completed**: Tutorial completado
- **preferences**: Configuraciones adicionales JSON

### Índices
- `idx_user_preferences_theme`: Filtro por tema
- `idx_user_preferences_language`: Filtro por idioma
- `idx_user_preferences_tutorial`: Usuarios sin tutorial (parcial)
- `idx_user_preferences_preferences`: Búsquedas en JSON (GIN)

### Relaciones
- **user_id** → auth_management.profiles(id) ON DELETE CASCADE

### Row Level Security (RLS)
- `user_preferences_select_own`: Ver propias preferencias
- `user_preferences_select_admin`: Admin puede ver todas
- `user_preferences_update_own`: Actualizar propias
- `user_preferences_update_admin`: Admin puede actualizar todas
- `user_preferences_insert_own`: Insertar propias

### Ubicación de Archivos
- **DDL**: `/schemas/auth_management/tables/10-user_preferences.sql`
- **Índices**: `/schemas/auth_management/indexes/02-user_preferences_indexes.sql`

---

## 5. progress_tracking.scheduled_missions

### Descripción
Misiones programadas para aulas específicas con fechas de inicio/fin y bonificaciones opcionales.

### Estructura
```sql
CREATE TABLE progress_tracking.scheduled_missions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    mission_id UUID NOT NULL,
    classroom_id UUID NOT NULL,
    scheduled_by UUID NOT NULL REFERENCES auth_management.profiles(id),
    starts_at TIMESTAMPTZ NOT NULL,
    ends_at TIMESTAMPTZ NOT NULL,
    is_active BOOLEAN DEFAULT true,
    bonus_xp INTEGER DEFAULT 0,
    bonus_coins INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

### Campos Principales
- **mission_id**: ID de la misión a programar
- **classroom_id**: Aula donde se programa
- **scheduled_by**: Profesor que programó
- **starts_at / ends_at**: Rango de fechas
- **bonus_xp / bonus_coins**: Recompensas adicionales

### Índices
- `idx_scheduled_missions_mission`: Búsqueda por misión
- `idx_scheduled_missions_classroom`: Misiones por aula
- `idx_scheduled_missions_scheduled_by`: Misiones por profesor
- `idx_scheduled_missions_dates`: Rango de fechas (parcial)
- `idx_scheduled_missions_active`: Misiones activas
- `idx_scheduled_missions_classroom_active`: Misiones activas por aula

### Relaciones
- **scheduled_by** → auth_management.profiles(id)

### Ubicación de Archivos
- **DDL**: `/schemas/progress_tracking/tables/05-scheduled_missions.sql`
- **Índices**: `/schemas/progress_tracking/indexes/01-scheduled_missions_indexes.sql`

---

## Orden de Instalación

### Dependencias
1. **Sin dependencias:**
   - gamification_system.achievement_categories

2. **Dependen de auth_management.profiles:**
   - gamification_system.active_boosts
   - gamification_system.inventory_transactions
   - auth_management.user_preferences
   - progress_tracking.scheduled_missions

### Script de Instalación
Usar el archivo: `/03-NEW-TABLES-INTEGRATION.sql`

```bash
PGPASSWORD='<password>' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f 03-NEW-TABLES-INTEGRATION.sql
```

---

## Estadísticas

### Nuevas Tablas por Schema

| Schema | Tablas Nuevas | Total Tablas |
|--------|--------------|--------------|
| gamification_system | 3 | 12 |
| auth_management | 1 | 10 |
| progress_tracking | 1 | 5 |
| **TOTAL** | **5** | **49** |

### Índices Creados

| Schema | Índices Nuevos |
|--------|----------------|
| gamification_system | 13 |
| auth_management | 4 |
| progress_tracking | 6 |
| **TOTAL** | **23** |

---

## Archivos Creados

### Tablas (DDL)
```
schemas/gamification_system/tables/
├── 10-achievement_categories.sql
├── 11-active_boosts.sql
└── 12-inventory_transactions.sql

schemas/auth_management/tables/
└── 10-user_preferences.sql

schemas/progress_tracking/tables/
└── 05-scheduled_missions.sql
```

### Índices
```
schemas/gamification_system/indexes/
├── 02-achievement_categories_indexes.sql
├── 03-active_boosts_indexes.sql
└── 04-inventory_transactions_indexes.sql

schemas/auth_management/indexes/
└── 02-user_preferences_indexes.sql

schemas/progress_tracking/indexes/
└── 01-scheduled_missions_indexes.sql
```

### Scripts de Integración
```
gamilit_platform/
├── 03-NEW-TABLES-INTEGRATION.sql
└── NEW-TABLES-DOCUMENTATION.md (este archivo)
```

---

## Validación

### Verificar Instalación
```sql
-- Verificar que las 5 tablas existen
SELECT
    schemaname,
    tablename,
    tableowner
FROM pg_tables
WHERE tablename IN (
    'achievement_categories',
    'active_boosts',
    'inventory_transactions',
    'user_preferences',
    'scheduled_missions'
)
ORDER BY schemaname, tablename;
```

**Resultado esperado:** 5 filas

### Verificar Índices
```sql
SELECT
    schemaname,
    tablename,
    COUNT(*) as index_count
FROM pg_indexes
WHERE tablename IN (
    'achievement_categories',
    'active_boosts',
    'inventory_transactions',
    'user_preferences',
    'scheduled_missions'
)
GROUP BY schemaname, tablename
ORDER BY schemaname, tablename;
```

**Resultado esperado:**
- achievement_categories: 3 índices
- active_boosts: 5 índices
- inventory_transactions: 6 índices
- user_preferences: 4 índices
- scheduled_missions: 6 índices

---

## Próximos Pasos

### 1. Seed Data (Opcional)
Agregar datos iniciales para `achievement_categories`:
```sql
INSERT INTO gamification_system.achievement_categories (name, description, display_order) VALUES
('educational', 'Logros relacionados con aprendizaje', 1),
('social', 'Logros de interacción social', 2),
('missions', 'Logros de misiones completadas', 3),
('special', 'Logros especiales y eventos', 4),
('collection', 'Logros de colección', 5)
ON CONFLICT (name) DO NOTHING;
```

### 2. Actualizar README Principal
Actualizar `/backup-ddl/README.md` con las nuevas estadísticas:
- Total tablas: 44 → 49
- Total índices: 150+ → 173+

### 3. Testing
- Probar inserción de datos en cada tabla
- Validar constraints y foreign keys
- Verificar performance de índices
- Probar políticas RLS en user_preferences

---

**Creado:** 2025-10-28
**Autor:** Claude Code Agent
**Versión:** 1.0.0
**Estado:** Integración completa
