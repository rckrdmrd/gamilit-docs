# Changelog - Base de Datos Gamilit

## [Fix] 2025-10-28 - Corrección Crítica: Inicialización de Gamificación

### 🐛 Problema

Los usuarios nuevos no se inicializaban correctamente al registrarse:
- ❌ No se creaba `user_stats` (nivel, XP, ML coins)
- ❌ No se creaba `user_ranks` (rango Maya)
- ❌ No se creaba `comodines_inventory`

### 🔍 Causa Raíz

**Archivo afectado:**
```
schemas/gamilit/functions/04-initialize_user_stats.sql
```

**Error:** La función usaba `NEW.id` (ID del profile) en lugar de `NEW.user_id` (ID del usuario).

```sql
-- ❌ INCORRECTO (antes)
INSERT INTO gamification_system.user_stats (user_id, ...)
VALUES (NEW.id, ...)  -- NEW.id es profiles.id

-- ✅ CORRECTO (ahora)
INSERT INTO gamification_system.user_stats (user_id, ...)
VALUES (NEW.user_id, ...)  -- NEW.user_id es auth.users.id
```

### 📝 Cambios Realizados

#### 1. Función Corregida

**Archivo:** `schemas/gamilit/functions/04-initialize_user_stats.sql`

**Cambios:**
- Línea 22: `NEW.id` → `NEW.user_id`
- Línea 32: `NEW.id` → `NEW.user_id`
- Línea 42: `NEW.id` → `NEW.user_id`
- Agregado: `ON CONFLICT (user_id) DO NOTHING` para evitar duplicados

**Razón:**
- El trigger se ejecuta en `auth_management.profiles` AFTER INSERT
- En ese contexto, `NEW.id` es el ID del profile, no del usuario
- Las foreign keys de `user_stats`, `user_ranks` y `comodines_inventory` apuntan a `auth.users.id`
- Por lo tanto, debemos usar `NEW.user_id` que es la foreign key a `auth.users`

#### 2. Trigger Asociado

**Archivo:** `schemas/auth_management/triggers/04-trg_initialize_user_stats.sql`

No requiere cambios. El trigger está correctamente configurado:
```sql
CREATE TRIGGER trg_initialize_user_stats
AFTER INSERT ON auth_management.profiles
FOR EACH ROW
EXECUTE FUNCTION gamilit.initialize_user_stats()
```

### ✅ Validación

**Comportamiento esperado después del fix:**

1. **Nuevo usuario se registra** → Se crea registro en `auth.users`
2. **Trigger crea profile** → Se crea registro en `auth_management.profiles`
3. **Trigger inicializa gamificación** → Se crean registros en:
   - `gamification_system.user_stats` (level=1, xp=0, ml_coins=100)
   - `gamification_system.user_ranks` (current_rank='MERCENARIO')
   - `gamification_system.comodines_inventory` (registro vacío inicial)

**Prueba realizada:**
```bash
# Usuario creado: test-trigger@gamilit.com
# Resultado: ✅ Todos los datos de gamificación creados correctamente
```

### 🔧 Script de Corrección para Usuarios Existentes

**Ubicación:**
```
/projects/gamilit-deployment-scripts/scripts/database/fix-existing-users-gamification.sql
```

**Uso:**
```bash
PGPASSWORD='<password>' psql -h <host> -U gamilit_user -d gamilit_platform \
  -f fix-existing-users-gamification.sql
```

Este script:
1. Identifica usuarios estudiantes sin gamificación
2. Crea `user_stats` con valores iniciales
3. Crea `user_ranks` con rango MERCENARIO
4. Crea `comodines_inventory`
5. Muestra reporte de usuarios corregidos

### 📊 Impacto

**Archivos DDL modificados:** 1
- `schemas/gamilit/functions/04-initialize_user_stats.sql`

**Archivos nuevos creados:** 1
- `/projects/gamilit-deployment-scripts/scripts/database/fix-existing-users-gamification.sql`

**Usuarios afectados (antes del fix):**
- Todos los usuarios creados después del 2025-10-28 21:13:26

**Usuarios corregidos manualmente:**
- `rckrdmrd@gmail.com`

### 🚀 Deploy

**Para ambientes existentes:**
1. Ejecutar: `fix-existing-users-gamification.sql` (para corregir usuarios existentes)
2. Actualizar función: La próxima ejecución de `install-all.sh` aplicará el fix

**Para ambientes nuevos:**
- El fix ya está en el DDL, funcionará correctamente desde el principio

### 📚 Referencias

**Tablas involucradas:**
- `auth.users` - Tabla de usuarios
- `auth_management.profiles` - Perfiles de usuario
- `gamification_system.user_stats` - Estadísticas de gamificación
- `gamification_system.user_ranks` - Rangos Maya
- `gamification_system.comodines_inventory` - Inventario de comodines

**Foreign Keys:**
```sql
user_stats.user_id → auth.users.id
user_ranks.user_id → auth.users.id
comodines_inventory.user_id → auth.users.id
profiles.user_id → auth.users.id
```

### ✏️ Autor

Claude Code (Anthropic) - 2025-10-28

### 🔖 Versión

DDL Version: 1.1.0 (fix de inicialización de gamificación)
