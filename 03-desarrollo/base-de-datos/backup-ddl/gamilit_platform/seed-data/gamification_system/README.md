# Seed Data - Gamification System

Datos semilla para el sistema de gamificación de GAMILIT.

## Contenido

### 1. `01-seed-achievements.sql`
**Logros predefinidos del sistema**
- **Total de registros:** 49 achievements
- **Categorías:**
  - Progress (15): Logros de avance general del estudiante
  - Streak (4): Logros de rachas de días consecutivos
  - Completion (8): Logros de completación de módulos y ejercicios
  - Mastery (8): Logros de maestría y habilidades avanzadas
  - Exploration (1): Logros de descubrimiento de contenido
  - Social (3): Logros de interacción entre estudiantes
  - Special (10): Logros únicos y eventos especiales

**Distribución por rareza:**
- Common: 10 logros
- Rare: 21 logros
- Epic: 12 logros
- Legendary: 6 logros

### 2. `02-seed-leaderboard_metadata.sql`
**Configuración de leaderboards**
- **Total de registros:** 4 leaderboards
  - `leaderboard_xp`: Clasificación por experiencia acumulada
  - `leaderboard_coins`: Clasificación por ML Coins ganadas
  - `leaderboard_streaks`: Clasificación por rachas activas
  - `leaderboard_global`: Clasificación general combinada

## Uso

### Instalación completa
Para cargar todos los datos semilla en orden:

```bash
# Ejecutar achievements
PGPASSWORD='YOUR_PASSWORD' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f 01-seed-achievements.sql

# Ejecutar leaderboard metadata
PGPASSWORD='YOUR_PASSWORD' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f 02-seed-leaderboard_metadata.sql
```

### Instalación individual
Para cargar solo achievements:
```bash
PGPASSWORD='YOUR_PASSWORD' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f 01-seed-achievements.sql
```

## Características

### Idempotencia
Todos los scripts usan `ON CONFLICT DO UPDATE`, lo que permite:
- Re-ejecutar los scripts sin generar errores
- Actualizar datos existentes con nuevos valores
- Mantener los IDs UUID originales

### Truncate opcional
Cada script incluye un `TRUNCATE TABLE` al inicio que:
- Elimina TODOS los datos existentes
- Reinicia los valores de identity
- Elimina en cascada datos relacionados
- **ADVERTENCIA:** Esto eliminará los achievements de usuarios si están relacionados

### Formato limpio
- Headers descriptivos con metadata
- Secciones comentadas por categoría
- ON CONFLICT para cada bloque de inserts
- Timestamps en formato Mexico City (UTC-6)

## Notas importantes

1. **NO incluye datos de usuarios:**
   - No se extraen `user_achievements`
   - No se extraen `user_stats`
   - Solo datos de configuración del sistema

2. **UUIDs originales:**
   - Se mantienen los UUIDs exactos de la base de datos
   - Permite sincronización con otros ambientes
   - Facilita debugging y trazabilidad

3. **Search path:**
   - Cada script configura `search_path TO gamification_system, public`
   - Asegura que las tablas se inserten en el schema correcto

4. **Timestamps:**
   - Los timestamps reflejan las fechas originales de creación
   - `updated_at` se actualiza automáticamente en caso de conflicto usando `gamilit.now_mexico()`

## Actualización de datos

Si necesitas actualizar estos seed data con nuevos achievements:

```bash
# 1. Extraer datos actualizados
PGPASSWORD='YOUR_PASSWORD' pg_dump -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -t gamification_system.achievements --data-only --column-inserts > achievements_new.sql

# 2. Formatear manualmente según la estructura establecida
# 3. Reemplazar el archivo 01-seed-achievements.sql
```

## Estructura de directorios

```
seed-data/
└── gamification_system/
    ├── README.md                           (este archivo)
    ├── 01-seed-achievements.sql            (49 registros)
    └── 02-seed-leaderboard_metadata.sql    (4 registros)
```

## Verificación post-instalación

```sql
-- Verificar achievements por categoría
SELECT category, COUNT(*) as total
FROM gamification_system.achievements
GROUP BY category
ORDER BY category;

-- Verificar achievements por rareza
SELECT rarity, COUNT(*) as total
FROM gamification_system.achievements
GROUP BY rarity
ORDER BY
  CASE rarity
    WHEN 'common' THEN 1
    WHEN 'rare' THEN 2
    WHEN 'epic' THEN 3
    WHEN 'legendary' THEN 4
  END;

-- Verificar leaderboards
SELECT view_name, total_users, last_refresh_at
FROM gamification_system.leaderboard_metadata
ORDER BY view_name;
```

---

**Creado:** 2025-10-27
**Sistema:** GAMILIT Platform
**Schema:** gamification_system
**Versión:** 1.0
