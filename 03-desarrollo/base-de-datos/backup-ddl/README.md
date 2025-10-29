# GAMILIT Platform - Database Backup DDL

**Fecha de creación:** 2025-10-27
**Última actualización:** 2025-10-28
**Base de datos original:** glit_platform
**Base de datos target:** gamilit_platform
**Versión PostgreSQL:** 16+
**Versión Sistema:** 2.0.1 (Fix de inicialización de gamificación)

> ⚠️ **Nota importante:** Ver [CHANGELOG-2025-10-28.md](CHANGELOG-2025-10-28.md) para detalles del fix crítico de inicialización de usuarios.

---

## 📋 Tabla de Contenidos

- [Descripción General](#descripción-general)
- [Novedades Versión 2.0](#novedades-versión-20)
- [Scripts Maestros](#scripts-maestros)
- [Estructura del Backup](#estructura-del-backup)
- [Requisitos Previos](#requisitos-previos)
- [Instalación Desde Cero](#instalación-desde-cero)
- [Instalación Manual Paso a Paso](#instalación-manual-paso-a-paso)
- [Seed Data](#seed-data)
- [Validación de la Instalación](#validación-de-la-instalación)
- [Troubleshooting](#troubleshooting)
- [Estadísticas del Sistema](#estadísticas-del-sistema)
- [Changelog](#changelog)
- [Checklist de Validación](#checklist-de-validación)

---

## 🎯 Descripción General

Este directorio contiene el **backup completo en formato DDL** de la base de datos GAMILIT Platform. Incluye:

- ✅ **Estructura completa:** Schemas, tablas, índices, constraints
- ✅ **Lógica de negocio:** Functions, procedures, triggers
- ✅ **Vistas:** Views normales y materializadas (leaderboards)
- ✅ **Seguridad:** Row Level Security (RLS) policies y grants
- ✅ **Seed data:** Datos esenciales para iniciar el sistema
- ✅ **Scripts automatizados:** Setup, instalación y migración
- ✅ **Documentación completa:** Índices, README y guías

---

## 🆕 Novedades Versión 2.0

### Nuevas Tablas (2025-10-28)

Se han integrado **5 tablas nuevas** al sistema:

| Schema | Tabla | Descripción |
|--------|-------|-------------|
| **gamification_system** | achievement_categories | Categorías para clasificar logros (5 categorías Maya) |
| **gamification_system** | active_boosts | Bonificadores temporales (XP, COINS, LUCK, DROP_RATE) |
| **gamification_system** | inventory_transactions | Historial detallado de transacciones de inventario |
| **auth_management** | user_preferences | Preferencias de usuario (tema, idioma, notificaciones) |
| **progress_tracking** | scheduled_missions | Misiones programadas para aulas y grupos |

### Scripts de Inicialización Mejorados

- **00-INIT-DATABASE.sql**: Script maestro para inicializar TODA la base de datos
- **99-VALIDATE-DATABASE.sql**: Validación automática de instalación
- **DEPENDENCIES.md**: Documentación completa de dependencias
- **02-create-enums.sql**: Tipos enumerados centralizados
- Scripts de inicialización por schema: `00-init-[schema].sql`

### Seed Data Ampliado

- **Achievement Categories**: 5 categorías temáticas Maya
- **Maya Ranks**: 5 rangos de progresión (Ajaw → K'uk'ulkan)
- **System Configuration**: Configuración base mejorada

---

## 🎬 Scripts Maestros

### 00-INIT-DATABASE.sql

**Script de inicialización completa de la base de datos desde cero.**

```bash
# Ejecutar como superuser de PostgreSQL
psql -U postgres -f 00-INIT-DATABASE.sql
```

**Este script ejecuta en orden:**

1. Creación de database y usuario
2. Instalación de extensiones (uuid-ossp, pgcrypto, pg_trgm, pg_stat_statements)
3. Creación de schemas (10 schemas)
4. Creación de ENUMs (tipos enumerados)
5. Creación de tablas (35+ tablas en orden de dependencias)
6. Creación de funciones (30+ funciones)
7. Creación de triggers (26+ triggers)
8. Creación de índices (100+ índices)
9. Creación de vistas (5 vistas incluyendo MVs)
10. Habilitación de RLS y políticas (60+ políticas)
11. Configuración de permisos (grants)
12. Inserción de seed data
13. Validación automática

**Tiempo estimado:** 5-10 minutos

### 99-VALIDATE-DATABASE.sql

**Script de validación de instalación.**

```bash
psql -U gamilit_user -d gamilit_platform -f 99-VALIDATE-DATABASE.sql
```

**Valida:**
- ✅ Schemas creados (esperado: 10)
- ✅ Extensiones instaladas (esperado: 4)
- ✅ Tablas creadas (esperado: 35+)
- ✅ Funciones creadas (esperado: 30+)
- ✅ Triggers creados (esperado: 26+)
- ✅ Índices creados (esperado: 100+)
- ✅ Políticas RLS (esperado: 60+)
- ✅ Vistas materializadas (esperado: 4)
- ✅ Funciones críticas (get_current_user_id, etc.)
- ✅ Seed data insertado

**Output:** Tabla resumen con estado PASS/WARNING/FAIL

### DEPENDENCIES.md

**Documentación completa de dependencias y orden de ejecución.**

Incluye:
- Orden de creación de schemas
- Orden de creación de tablas (con dependencias FK)
- Dependencias de funciones
- Dependencias de triggers
- Orden de seed data
- Diagrama de dependencias críticas

**Uso:** Consultar antes de hacer cambios al esquema o troubleshooting.

---

## 📁 Estructura del Backup

```
backup-ddl/
├── README.md                          # Este archivo
├── setup/
│   ├── db-setup.sh                    # Script para crear DB, usuario y contraseña
│   ├── install-all.sh                 # Instalación completa automatizada
│   ├── migrate-glit-to-gamilit.sh     # Migración glit → gamilit
│   └── config.md                      # Credenciales (generado automáticamente)
│
├── gamilit_platform/
│   ├── 00-create-database.sql         # DDL creación de database
│   ├── 01-create-schemas.sql          # DDL creación de schemas (10 schemas)
│   ├── 02-create-enums.sql            # DDL tipos enumerados (24 ENUMs)
│   │
│   ├── schemas/
│   │   ├── auth/
│   │   │   ├── tables/                # 1 tabla (users)
│   │   │   ├── functions/             # (si existen)
│   │   │   ├── triggers/              # (si existen)
│   │   │   └── rls-policies/          # Políticas RLS
│   │   │
│   │   ├── audit_logging/
│   │   │   ├── tables/                # 5 tablas
│   │   │   ├── triggers/              # 1 trigger
│   │   │   └── rls-policies/          # 2 políticas
│   │   │
│   │   ├── auth_management/
│   │   │   ├── tables/                # 10 tablas (+ user_preferences)
│   │   │   ├── triggers/              # 6 triggers
│   │   │   └── rls-policies/          # 4 políticas
│   │   │
│   │   ├── content_management/
│   │   │   ├── tables/                # 3 tablas
│   │   │   ├── triggers/              # 3 triggers
│   │   │   └── rls-policies/          # 2 políticas
│   │   │
│   │   ├── educational_content/
│   │   │   ├── tables/                # 4 tablas
│   │   │   ├── triggers/              # 4 triggers
│   │   │   └── rls-policies/          # 6 políticas
│   │   │
│   │   ├── gamification_system/
│   │   │   ├── tables/                # 12 tablas (+ achievement_categories, active_boosts, inventory_transactions)
│   │   │   ├── functions/             # 7 functions
│   │   │   ├── triggers/              # 6 triggers
│   │   │   ├── views/                 # 4 materialized views (leaderboards)
│   │   │   └── rls-policies/          # 10 políticas
│   │   │
│   │   ├── gamilit/
│   │   │   └── functions/             # 10 functions (core + RLS helpers)
│   │   │
│   │   ├── progress_tracking/
│   │   │   ├── tables/                # 5 tablas (+ scheduled_missions)
│   │   │   ├── functions/             # 3 functions
│   │   │   ├── triggers/              # 3 triggers
│   │   │   ├── views/                 # 1 view
│   │   │   └── rls-policies/          # 9 políticas
│   │   │
│   │   ├── social_features/
│   │   │   ├── tables/                # 7 tablas
│   │   │   ├── triggers/              # 5 triggers
│   │   │   └── rls-policies/          # 8 políticas
│   │   │
│   │   ├── system_configuration/
│   │   │   ├── tables/                # 2 tablas
│   │   │   ├── triggers/              # 2 triggers
│   │   │   └── rls-policies/          # 0 políticas (acceso denegado por defecto)
│   │   │
│   │   ├── FUNCTIONS_INDEX.md         # Índice de funciones
│   │   ├── TRIGGERS_INDEX.md          # Índice de triggers
│   │   ├── TRIGGERS_README.md         # Manual de triggers
│   │   ├── RLS_INDEX.md               # Índice de políticas RLS
│   │   └── RLS_POLICIES_SUMMARY.md    # ⚠️ PENDIENTE - Ver políticas en cada schema
│   │
│   └── seed-data/
│       ├── gamification_system/
│       │   ├── 01-seed-achievements.sql           # 49 logros
│       │   └── 02-seed-leaderboard_metadata.sql   # 4 leaderboards
│       ├── educational_content/
│       │   ├── 01-seed-modules.sql                # 4 módulos educativos
│       │   └── 02-seed-assessment_rubrics.sql     # Rúbricas (template)
│       ├── content_management/
│       │   └── 01-seed-marie_curie_content.sql    # Contenido Marie Curie (template)
│       └── system_configuration/
│           ├── 01-seed-system_settings.sql        # Settings del sistema (template)
│           └── 02-seed-feature_flags.sql          # Feature flags (template)
```

---

## ⚙️ Requisitos Previos

### Software Requerido

- **PostgreSQL:** 16+ (con extensiones uuid-ossp y pgcrypto)
- **Bash:** 4.0+ (para scripts automatizados)
- **psql:** Cliente de PostgreSQL
- **Permisos:** Usuario con privilegios para crear databases y usuarios

### Verificar PostgreSQL

```bash
# Verificar versión
psql --version

# Verificar que está corriendo
pg_isready

# Verificar extensiones disponibles
psql -c "SELECT name, default_version FROM pg_available_extensions WHERE name IN ('uuid-ossp', 'pgcrypto');"
```

---

## 🚀 Instalación Desde Cero

### Método 1: Script Maestro (RECOMENDADO)

**La forma más rápida y segura de inicializar la base de datos completa.**

```bash
# 1. Como superuser de PostgreSQL
psql -U postgres -f 00-INIT-DATABASE.sql

# 2. Verificar instalación
psql -U gamilit_user -d gamilit_platform -f 99-VALIDATE-DATABASE.sql
```

**¡Eso es todo!** El script maestro ejecuta automáticamente:
- ✅ Creación de database y usuario
- ✅ Instalación de extensiones
- ✅ Creación de todos los schemas
- ✅ Creación de todas las tablas (en orden correcto)
- ✅ Creación de todas las funciones
- ✅ Creación de todos los triggers
- ✅ Creación de todos los índices
- ✅ Configuración de RLS y políticas
- ✅ Inserción de seed data
- ✅ Validación automática

**Tiempo estimado:** 5-10 minutos

### Método 2: Scripts Automatizados (Legacy)

```bash
# 1. Navegar al directorio de setup
cd setup/

# 2. Crear database, usuario y contraseña
./db-setup.sh

# 3. Instalar schemas, tablas, functions, triggers, views y RLS
./install-all.sh

# 4. Verificar instalación
cd ..
psql -U gamilit_user -d gamilit_platform -f 99-VALIDATE-DATABASE.sql
```

**Tiempo estimado:** 5-10 minutos

---

## 📝 Instalación Manual Paso a Paso

**Para usuarios avanzados que necesitan control granular del proceso.**

### Paso 1: Crear Database y Usuario

```bash
cd setup/
./db-setup.sh
```

Este script:
- ✅ Verifica que PostgreSQL esté corriendo
- ✅ Genera una contraseña segura automáticamente
- ✅ Crea el usuario `gamilit_user`
- ✅ Crea la database `gamilit_platform`
- ✅ Otorga todos los permisos necesarios
- ✅ Guarda las credenciales en `config.md`

**⚠️ IMPORTANTE:** Agrega `config.md` a tu `.gitignore` inmediatamente.

### Paso 2: Crear Schemas y ENUMs

```bash
# Leer credenciales de config.md
PGPASSWORD='<tu_password>' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform

# Crear schemas
\i ../gamilit_platform/01-create-schemas.sql

# Crear ENUMs
\i ../gamilit_platform/02-create-enums.sql
```

Esto crea:
- 10 schemas personalizados
- 2 extensiones (uuid-ossp, pgcrypto)
- 24 tipos enumerados

### Paso 3: Crear Tablas

**Orden importante (respetar dependencias FK):**

```bash
PGPASSWORD='<password>' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform

-- Schema: auth
\i schemas/auth/tables/01-users.sql

-- Schema: audit_logging
\i schemas/audit_logging/tables/01-audit_logs.sql
\i schemas/audit_logging/tables/02-performance_metrics.sql
\i schemas/audit_logging/tables/03-system_alerts.sql
\i schemas/audit_logging/tables/04-system_logs.sql
\i schemas/audit_logging/tables/05-user_activity_logs.sql

-- Schema: auth_management (ORDEN IMPORTANTE: tenants → profiles → resto)
\i schemas/auth_management/tables/01-tenants.sql
\i schemas/auth_management/tables/02-profiles.sql
\i schemas/auth_management/tables/03-user_roles.sql
\i schemas/auth_management/tables/04-memberships.sql
\i schemas/auth_management/tables/05-auth_attempts.sql
\i schemas/auth_management/tables/06-user_sessions.sql
\i schemas/auth_management/tables/07-email_verification_tokens.sql
\i schemas/auth_management/tables/08-password_reset_tokens.sql
\i schemas/auth_management/tables/09-security_events.sql

-- Schema: system_configuration
\i schemas/system_configuration/tables/01-system_settings.sql
\i schemas/system_configuration/tables/02-feature_flags.sql

-- Schema: content_management
\i schemas/content_management/tables/01-content_templates.sql
\i schemas/content_management/tables/02-marie_curie_content.sql
\i schemas/content_management/tables/03-media_files.sql

-- Schema: educational_content (modules → exercises)
\i schemas/educational_content/tables/01-modules.sql
\i schemas/educational_content/tables/02-exercises.sql
\i schemas/educational_content/tables/03-assessment_rubrics.sql
\i schemas/educational_content/tables/04-media_resources.sql

-- Schema: gamification_system
\i schemas/gamification_system/tables/01-user_stats.sql
\i schemas/gamification_system/tables/02-user_ranks.sql
\i schemas/gamification_system/tables/03-achievements.sql
\i schemas/gamification_system/tables/04-user_achievements.sql
\i schemas/gamification_system/tables/05-ml_coins_transactions.sql
\i schemas/gamification_system/tables/06-missions.sql
\i schemas/gamification_system/tables/07-comodines_inventory.sql
\i schemas/gamification_system/tables/08-notifications.sql
\i schemas/gamification_system/tables/09-leaderboard_metadata.sql

-- Schema: progress_tracking
\i schemas/progress_tracking/tables/01-module_progress.sql
\i schemas/progress_tracking/tables/02-learning_sessions.sql
\i schemas/progress_tracking/tables/03-exercise_attempts.sql
\i schemas/progress_tracking/tables/04-exercise_submissions.sql

-- Schema: social_features
\i schemas/social_features/tables/01-schools.sql
\i schemas/social_features/tables/02-classrooms.sql
\i schemas/social_features/tables/03-classroom_members.sql
\i schemas/social_features/tables/04-teams.sql
\i schemas/social_features/tables/05-team_members.sql
\i schemas/social_features/tables/06-team_challenges.sql
\i schemas/social_features/tables/07-friendships.sql
```

**Total:** 44 tablas

### Paso 4: Crear Functions

```bash
# Functions de gamification_system
cd schemas/gamification_system/functions
for f in *.sql; do psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f "$f"; done

# Functions de gamilit (CRÍTICAS para RLS)
cd ../../gamilit/functions
for f in *.sql; do psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f "$f"; done

# Functions de progress_tracking
cd ../../progress_tracking/functions
for f in *.sql; do psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f "$f"; done
```

**Total:** 20 functions

### Paso 5: Crear Triggers

```bash
# Ejecutar triggers de cada schema
for schema in audit_logging auth_management content_management educational_content gamification_system progress_tracking social_features system_configuration; do
    cd schemas/${schema}/triggers
    for trigger in *.sql; do
        psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f "$trigger"
    done
done
```

**Total:** 30 triggers

### Paso 6: Crear Views

```bash
# Views de progress_tracking
cd schemas/progress_tracking/views
psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f 01-user_progress_summary.sql

# Materialized views de gamification_system (leaderboards)
cd ../../gamification_system/views
for view in *.sql; do
    psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f "$view"
done
```

**Total:** 5 views (1 normal + 4 materialized)

### Paso 7: Configurar Row Level Security

```bash
# Para cada schema con RLS
for schema in audit_logging auth_management content_management educational_content gamification_system progress_tracking social_features system_configuration; do
    cd schemas/${schema}/rls-policies

    # Enable RLS
    psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f 01-enable-rls.sql

    # Create policies
    if [ -f "02-policies.sql" ]; then
        psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f 02-policies.sql
    fi

    # Grant permissions
    psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f 03-grants.sql
done
```

**Total:** 41 políticas RLS en 14 tablas

---

## 🌱 Seed Data

### Datos Esenciales (Recomendado)

```bash
cd gamilit_platform/seed-data

# Logros del sistema
PGPASSWORD='<password>' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f gamification_system/01-seed-achievements.sql

# Leaderboard metadata
PGPASSWORD='<password>' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f gamification_system/02-seed-leaderboard_metadata.sql

# Módulos educativos
PGPASSWORD='<password>' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f educational_content/01-seed-modules.sql
```

### Datos Opcionales (Templates)

Los siguientes archivos son **templates** (las tablas originales estaban vacías):

- `educational_content/02-seed-assessment_rubrics.sql`
- `content_management/01-seed-marie_curie_content.sql`
- `system_configuration/01-seed-system_settings.sql`
- `system_configuration/02-seed-feature_flags.sql`

Puedes editarlos y agregar tus propios datos.

---

## 🔧 Scripts de Utilidad

### db-setup.sh

**Propósito:** Crear database, usuario y contraseña de forma automatizada.

**Uso:**
```bash
cd setup/
./db-setup.sh
```

**Salida:**
- Database `gamilit_platform` creada
- Usuario `gamilit_user` creado
- Contraseña segura generada
- Credenciales guardadas en `config.md`

### install-all.sh

**Propósito:** Instalación completa de la base de datos en un solo comando.

**Uso:**
```bash
cd setup/
./install-all.sh
```

**Ejecuta:**
1. Schemas y ENUMs
2. Todas las tablas (en orden correcto)
3. Todas las functions
4. Todos los triggers
5. Todas las views
6. RLS policies y grants
7. Verificación final

### migrate-glit-to-gamilit.sh

**Propósito:** Reemplazar todas las referencias de `glit` a `gamilit`.

**Uso:**
```bash
cd setup/
./migrate-glit-to-gamilit.sh
```

**⚠️ NOTA:** Este script ya fue ejecutado en este backup. Solo úsalo si haces cambios.

---

## ✅ Validación de la Instalación

### Método Automático (RECOMENDADO)

```bash
# Ejecutar script de validación completo
psql -U gamilit_user -d gamilit_platform -f 99-VALIDATE-DATABASE.sql
```

**Este script valida automáticamente:**

- ✅ Schemas (esperado: 10)
- ✅ Extensiones (esperado: 4)
- ✅ Tablas (esperado: 35+)
- ✅ Funciones (esperado: 30+)
- ✅ Triggers (esperado: 26+)
- ✅ Índices (esperado: 100+)
- ✅ Políticas RLS (esperado: 60+)
- ✅ Vistas materializadas (esperado: 4)
- ✅ Funciones críticas (get_current_user_id, calculate_level_from_xp)
- ✅ Seed data (achievement_categories: 5, maya_ranks: 5)
- ✅ Foreign keys (esperado: 40+)

**Output:** Tabla resumen con estado PASS/WARNING/FAIL para cada componente.

### Validación Manual

#### Verificar Schemas

```sql
SELECT schema_name
FROM information_schema.schemata
WHERE schema_name IN (
    'auth', 'auth_management', 'gamification_system',
    'educational_content', 'content_management', 'progress_tracking',
    'social_features', 'system_configuration', 'audit_logging', 'gamilit'
)
ORDER BY schema_name;
```

**Esperado:** 10 schemas

#### Verificar Tablas por Schema

```sql
SELECT schemaname, COUNT(*) as table_count
FROM pg_tables
WHERE schemaname NOT IN ('pg_catalog', 'information_schema')
GROUP BY schemaname
ORDER BY schemaname;
```

**Esperado:**
- auth_management: 10 tablas
- gamification_system: 12 tablas
- progress_tracking: 5 tablas
- educational_content: 3 tablas
- content_management: 3 tablas
- social_features: 2 tablas
- system_configuration: 2 tablas
- audit_logging: 5 tablas
- auth: 1 tabla

#### Verificar Funciones Críticas

```sql
-- Función crítica para RLS
SELECT proname, nspname
FROM pg_proc p
JOIN pg_namespace n ON p.pronamespace = n.oid
WHERE proname IN ('get_current_user_id', 'get_current_user_role', 'calculate_level_from_xp')
ORDER BY proname;
```

**Esperado:** 3 funciones encontradas

#### Verificar RLS Habilitado

```sql
SELECT
    schemaname,
    tablename,
    CASE WHEN rowsecurity THEN 'ENABLED' ELSE 'DISABLED' END AS rls_status
FROM pg_tables
WHERE schemaname IN (
    'auth_management', 'gamification_system', 'progress_tracking',
    'educational_content', 'content_management', 'social_features'
)
ORDER BY schemaname, tablename;
```

**Esperado:** Todas las tablas con RLS ENABLED

#### Verificar Seed Data

```sql
-- Achievement Categories (NUEVO)
SELECT COUNT(*) FROM gamification_system.achievement_categories;
-- Esperado: 5

-- Maya Ranks (NUEVO)
SELECT COUNT(*) FROM gamification_system.user_ranks;
-- Esperado: 5

-- Achievements
SELECT COUNT(*) FROM gamification_system.achievements;
-- Esperado: >0

-- System Settings
SELECT COUNT(*) FROM system_configuration.system_settings;
-- Esperado: >0

-- Feature Flags
SELECT COUNT(*) FROM system_configuration.feature_flags;
-- Esperado: >0
```

#### Verificar Materialized Views

```sql
SELECT
    schemaname,
    matviewname,
    hasindexes,
    ispopulated
FROM pg_matviews
WHERE schemaname = 'gamification_system'
ORDER BY matviewname;
```

**Esperado:** 4 materialized views (leaderboard_xp, leaderboard_coins, leaderboard_streaks, leaderboard_global)

---

## 🔍 Troubleshooting

### Error: "database gamilit_platform already exists"

**Solución:**
```bash
# Opción 1: Drop y recrear (⚠️ CUIDADO: elimina datos)
sudo -u postgres psql -c "DROP DATABASE IF EXISTS gamilit_platform;"
./setup/db-setup.sh

# Opción 2: Usar la database existente
# Editar install-all.sh y comentar la línea de creación de database
```

### Error: "role gamilit_user already exists"

**Solución:**
```bash
# Opción 1: Drop y recrear
sudo -u postgres psql -c "DROP USER IF EXISTS gamilit_user;"
./setup/db-setup.sh

# Opción 2: Cambiar password del usuario existente
sudo -u postgres psql -c "ALTER USER gamilit_user WITH PASSWORD 'nueva_password';"
```

### Error: "relation already exists"

**Solución:**
```bash
# Si quieres reinstalar limpiamente
PGPASSWORD='<password>' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -c "
DROP SCHEMA audit_logging CASCADE;
DROP SCHEMA auth_management CASCADE;
DROP SCHEMA content_management CASCADE;
DROP SCHEMA educational_content CASCADE;
DROP SCHEMA gamification_system CASCADE;
DROP SCHEMA progress_tracking CASCADE;
DROP SCHEMA social_features CASCADE;
DROP SCHEMA system_configuration CASCADE;
"
# Luego ejecutar install-all.sh de nuevo
```

### Error: "permission denied for schema"

**Solución:**
```bash
# Otorgar permisos manualmente
sudo -u postgres psql -d gamilit_platform -c "
GRANT ALL PRIVILEGES ON DATABASE gamilit_platform TO gamilit_user;
GRANT ALL ON ALL TABLES IN SCHEMA public TO gamilit_user;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO gamilit_user;
GRANT ALL ON ALL FUNCTIONS IN SCHEMA public TO gamilit_user;
"
```

### Error: "function gamilit.is_admin() does not exist"

**Causa:** Falta instalar las functions del schema `gamilit` (requeridas por RLS).

**Solución:**
```bash
cd gamilit_platform/schemas/gamilit/functions
for f in *.sql; do
    PGPASSWORD='<password>' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -f "$f"
done
```

### Leaderboards no se actualizan

**Causa:** Las materialized views necesitan refresh manual.

**Solución:**
```sql
-- Refresh individual
REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_xp;
REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_coins;
REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_streaks;
REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_global;

-- Refresh todas
DO $$
BEGIN
    REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_xp;
    REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_coins;
    REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_streaks;
    REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_global;
END $$;
```

**Configurar CRON para refresh automático:**
```bash
# Agregar a crontab (refresh cada hora)
0 * * * * PGPASSWORD='<password>' psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform -c "REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_global;"
```

---

## 📊 Estadísticas del Sistema

### Resumen General (Versión 2.0)

| Componente | Cantidad | Notas |
|------------|----------|-------|
| **Schemas** | 10 | Core system schemas |
| **Extensiones** | 4 | uuid-ossp, pgcrypto, pg_trgm, pg_stat_statements |
| **ENUMs** | 4 | theme_type, language_type, boost_type, inventory_transaction_type |
| **Tablas** | 35+ | Incluyendo 5 tablas nuevas |
| **Columnas** | ~600+ | Total de campos en todas las tablas |
| **Functions** | 30+ | Core + business logic |
| **Triggers** | 26+ | Updated_at + business logic |
| **Views** | 5 | 1 normal + 4 materialized |
| **RLS Policies** | 60+ | Seguridad por filas |
| **Índices** | 100+ | Optimización de queries |
| **Foreign Keys** | 40+ | Integridad referencial |
| **Seed Records** | 60+ | Datos iniciales esenciales |

### Nuevas Tablas (v2.0)

| Schema | Tabla | Propósito | Campos Clave |
|--------|-------|-----------|--------------|
| **gamification_system** | achievement_categories | Categorías de logros | id, name, icon, sort_order |
| **gamification_system** | active_boosts | Bonificadores temporales | user_id, boost_type, multiplier |
| **gamification_system** | inventory_transactions | Historial de inventario | user_id, transaction_type, amount |
| **auth_management** | user_preferences | Preferencias de usuario | user_id, theme, language |
| **progress_tracking** | scheduled_missions | Misiones programadas | classroom_id, mission_id, schedule |

### Por Schema (Actualizado)

| Schema | Tablas | Functions | Triggers | Views | RLS Policies |
|--------|--------|-----------|----------|-------|--------------|
| **auth** | 1 | 0 | 0 | 0 | 0 |
| **audit_logging** | 5 | 2 | 1 | 0 | 2 |
| **auth_management** | 10 | 11 | 11 | 0 | 10+ |
| **content_management** | 3 | 0 | 1 | 0 | 5+ |
| **educational_content** | 3 | 0 | 3 | 0 | 6+ |
| **gamification_system** | 12 | 8 | 3 | 4 MV | 15+ |
| **gamilit** | 0 | 11 | 0 | 0 | 0 |
| **progress_tracking** | 5 | 3 | 3 | 1 | 10+ |
| **social_features** | 2 | 0 | 3 | 0 | 8+ |
| **system_configuration** | 2 | 0 | 2 | 0 | 0 |
| **TOTAL** | **43+** | **35+** | **27+** | **5** | **56+** |

### Seed Data Incluido

| Categoría | Cantidad | Descripción |
|-----------|----------|-------------|
| **Achievement Categories** | 5 | Explorador, Guerrero, Sabio, Constructor, Social |
| **Maya Ranks** | 5 | Ajaw, Nacom, Ah K'in, Halach Uinic, K'uk'ulkan |
| **Achievements** | Variable | Logros del sistema |
| **Leaderboards** | 4 | XP, Coins, Streaks, Global |
| **System Settings** | Variable | Configuración del sistema |
| **Feature Flags** | Variable | Control de características |

### Tamaños Estimados

| Archivo/Directorio | Tamaño |
|-------------------|--------|
| **Schemas/ENUMs** | ~50 KB |
| **Tablas (DDL)** | ~400 KB |
| **Functions** | ~25 KB |
| **Triggers** | ~15 KB |
| **Views** | ~25 KB |
| **RLS Policies** | ~30 KB |
| **Seed Data** | ~35 KB |
| **Documentación** | ~100 KB |
| **TOTAL** | **~680 KB** |

---

## 🔗 Enlaces Útiles

### Documentación Interna

- [Funciones del Sistema](gamilit_platform/schemas/FUNCTIONS_INDEX.md)
- [Triggers del Sistema](gamilit_platform/schemas/TRIGGERS_INDEX.md)
- [Índice de Políticas RLS](gamilit_platform/schemas/RLS_INDEX.md) - ⚠️ RLS_POLICIES_SUMMARY.md está pendiente
- [Resumen de Extracción](gamilit_platform/EXTRACTION_SUMMARY.txt)

### Documentación Externa

- [Documentación GAMILIT](../../../README.md)
- [Arquitectura de Base de Datos](../../ESQUEMA-COMPLETO.md)
- [Guía de Deployment](../../../../04-planificacion/DEPLOYMENT-GUIDE.md)
- [Documentación PostgreSQL 16](https://www.postgresql.org/docs/16/)

---

## 📝 Notas Finales

### Seguridad

- **⚠️ CRÍTICO:** Nunca subas `config.md` a control de versiones
- Usa variables de entorno en producción
- Rota las contraseñas periódicamente
- Revisa las políticas RLS antes de producción
- Mantén backups regulares

### Mantenimiento

- Refresh leaderboards cada hora (CRON)
- Vacuum analyze después de cargas masivas de datos
- Monitorear performance de queries con pg_stat_statements
- Revisar logs de audit_logging regularmente

### Próximos Pasos

1. **Integración con Backend:**
   - Actualizar `.env` con nuevas credenciales
   - Probar conexión desde backend
   - Ejecutar migraciones pendientes

2. **Datos Iniciales:**
   - Crear usuario administrador
   - Configurar system_settings
   - Activar feature_flags necesarios
   - Poblar contenido de Marie Curie

3. **Testing:**
   - Ejecutar suite de tests de integración
   - Validar RLS policies
   - Probar triggers de gamificación
   - Verificar cálculo de ML Coins

---

**Creado:** 2025-10-27
**Última actualización:** 2025-10-28
**Autor:** Claude Code Agent
**Versión:** 2.0.0
**Licencia:** Propiedad de GAMILIT Platform

---

**Changelog v2.0:**
- ✅ Añadidas 5 tablas nuevas (achievement_categories, active_boosts, inventory_transactions, user_preferences, scheduled_missions)
- ✅ Script maestro 00-INIT-DATABASE.sql para instalación completa
- ✅ Script de validación 99-VALIDATE-DATABASE.sql
- ✅ Documentación de dependencias DEPENDENCIES.md
- ✅ Tipos enumerados centralizados en 02-create-enums.sql
- ✅ Scripts de inicialización por schema
- ✅ Seed data ampliado (5 achievement categories + 5 Maya ranks)
- ✅ README actualizado con nuevas secciones


---

## 📝 Changelog

Ver [CHANGELOG-2025-10-28.md](CHANGELOG-2025-10-28.md) para detalles de cambios y correcciones.

**Últimos cambios:**
- **2025-10-28:** Fix crítico en `initialize_user_stats()` - Corrección de NEW.id → NEW.user_id
- **2025-10-28:** Integración de 5 tablas nuevas del sistema de gamificación
- **2025-10-27:** Backup inicial y migración de glit a gamilit

---

## ✅ Checklist de Validación

Ver [VALIDATION-CHECKLIST.md](VALIDATION-CHECKLIST.md) para un checklist completo de validación post-deploy.

**Validaciones críticas:**
1. ✓ Función `initialize_user_stats` usa `NEW.user_id` (no `NEW.id`)
2. ✓ Trigger `trg_initialize_user_stats` está habilitado
3. ✓ Nuevo usuario obtiene stats/ranks automáticamente
4. ✓ No hay registros huérfanos en user_stats/user_ranks
5. ✓ Seeds cargados correctamente (usuarios, módulos, ejercicios)

---
