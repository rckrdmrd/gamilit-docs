# Documentación de Base de Datos - GAMILIT Platform

**Plataforma:** GAMILIT (Gamified Learning Interactive Toolkit)
**Base de datos:** PostgreSQL 14+
**Última actualización:** 2025-10-27

---

## Índice de Documentación

Esta carpeta contiene la documentación completa y consolidada de la base de datos PostgreSQL de GAMILIT Platform.

### 📚 Documentos Principales

#### 1. [ESQUEMA-COMPLETO.md](./ESQUEMA-COMPLETO.md) (26 KB)
**Esquema completo de base de datos - 10 schemas, 44 tablas**

Contenido:
- Resumen ejecutivo de la arquitectura
- Descripción detallada de los 10 schemas
- Todas las 44 tablas con DDL y columnas clave
- Diagrama ERD en formato ASCII
- Relaciones entre tablas
- Patrones de diseño implementados

**Ideal para:** Comprender la estructura completa de la base de datos.

---

#### 2. [TIPOS-Y-ENUMS.md](./TIPOS-Y-ENUMS.md) (19 KB)
**Tipos y ENUMs - 24 tipos enumerados**

Contenido:
- Listado completo de los 24 ENUMs
- Valores y descripciones de cada ENUM
- `rango_maya` - Sistema de rangos Maya (MERCENARIO inicial → NACOM máximo) - Jerarquía corregida en Fase 3
- `exercise_type` - 31 tipos de ejercicios (incluye 3 nuevos del Módulo 5: diario_multimedia, comic_digital, video_carta)
- `comodin_type` - 3 power-ups (Pistas, Visión Lectora, Segunda Oportunidad)
- `achievement_category` - 7 categorías de logros
- Guía de uso y validación

**Ideal para:** Entender los tipos de datos y valores válidos en la plataforma.

---

#### 3. [INDICES-Y-OPTIMIZACION.md](./INDICES-Y-OPTIMIZACION.md) (34 KB)
**Índices y optimización - 150+ índices**

Contenido:
- Listado completo de índices por schema y tabla
- Justificación de cada índice
- Índices compuestos para queries complejos
- Índices parciales para filtros frecuentes
- Índices GIN para JSONB y arrays
- Full-text search en español
- Vista materializada de leaderboards
- Estrategias de monitoreo y mantenimiento

**Ideal para:** Optimización de queries y performance tuning.

---

#### 4. [TRIGGERS-Y-FUNCIONES.md](./TRIGGERS-Y-FUNCIONES.md) (31 KB)
**Triggers y funciones - 30 triggers, 27 funciones**

Contenido:
- Funciones utilitarias (timestamps, zona horaria México)
- 22 triggers de actualización automática de `updated_at`
- Triggers de lógica de negocio:
  - Inicialización de gamificación para nuevos usuarios
  - Actualización de stats al completar ejercicios
  - Recálculo automático de niveles
  - Auditoría de cambios críticos
- Funciones de gamificación:
  - `award_ml_coins()` - Con multiplicador de rango
  - `spend_ml_coins()` - Con validación de fondos
  - `calculate_level_from_xp()` - Fórmula de niveles
- Funciones de progreso y cleanup

**Ideal para:** Entender la lógica automática de la base de datos.

---

#### 5. [MIGRACIONES.md](./MIGRACIONES.md) (19 KB)
**Historial de migraciones - 19 migraciones aplicadas**

Contenido:
- Listado cronológico de 19 migraciones
- Descripción detallada de cada migración
- Migration 011: Fix crítico de ENUMs
- Migration 013: Security hardening de refresh tokens
- Patches críticos aplicados
- Estrategia de rollback
- Orden de ejecución para setup desde cero

**Ideal para:** Entender la evolución de la base de datos y aplicar migraciones.

---

#### 6. [DATOS-SEED.md](./DATOS-SEED.md) (24 KB)
**Datos seed - Iniciales y de prueba**

Contenido:
- Estrategia de datos seed (producción vs desarrollo)
- 30+ achievements predefinidos
- Configuración del sistema (20+ settings)
- 5 módulos educativos de Marie Curie
- 50+ ejercicios de múltiples tipos
- Usuarios demo y datos de prueba
- Question bank con bancos de preguntas
- Scripts de validación post-seed

**Ideal para:** Inicializar base de datos con contenido base.

---

## 📊 Resumen de la Base de Datos

### Métricas Clave
- **Schemas:** 10
- **Tablas:** 44
- **ENUMs:** 24
- **Funciones:** 27
- **Triggers:** 30
- **RLS Policies:** 123+
- **Índices:** 150+
- **Vistas materializadas:** 1

### Schemas Principales
1. **gamilit** - Utilidades core
2. **auth_management** - Autenticación (9 tablas)
3. **gamification_system** - Gamificación (7 tablas)
4. **educational_content** - Contenido educativo (4 tablas)
5. **progress_tracking** - Seguimiento de progreso (3 tablas)
6. **social_features** - Features sociales (7 tablas)
7. **content_management** - Gestión de contenido (4 tablas)
8. **system_configuration** - Configuración (2 tablas)
9. **audit_logging** - Auditoría y logs (6 tablas)

### Características Destacadas
- **Multi-tenancy:** Soporte completo vía `tenant_id`
- **Gamificación robusta:** ML Coins, rangos Maya, achievements, power-ups
- **31 tipos de ejercicios:** Desde multiple choice hasta simulaciones
- **Full-text search:** En español para módulos y ejercicios
- **Auditoría completa:** Logs de cambios, actividad y seguridad
- **Optimización avanzada:** 150+ índices, vistas materializadas, índices GIN

### ⚠️ Tablas Deprecadas

#### auth_management.email_verification_tokens
**Estado:** DEPRECATED (Oct 2025)
**Razón:** Email verification removido del flujo de registro
**Acción:** Mantener por compatibilidad histórica. No usar en nuevo código.
**Migration:** Ver `migrations/XXXX_mark_email_verification_deprecated.sql`

---

## 🗂️ Fuentes de Datos

### Ubicación de Archivos SQL
```
/home/isem/workspace/projects/glit/database/
├── 00_prerequisites.sql              # SIEMPRE PRIMERO
├── clean_ddl/                        # DDL limpio (12 archivos)
├── migrations/                       # 19 migraciones
├── patches/                          # Patches críticos
├── seed_data/                        # Datos iniciales (9 archivos)
├── question_bank/                    # Bancos de preguntas JSON
└── DATABASE_SCHEMA_ANALYSIS.json    # Análisis completo en JSON
```

### Documentación Previa
```
/home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/
├── ARCHITECTURE_COHERENCE_REPORT.md
├── COHERENCE_ANALYSIS_REPORT.md
├── IMPLEMENTATION_ROADMAP.md
├── MIGRATION_COMPLETED.md
└── EDUCATIONAL_MODULES_REPORT.md
```

---

## 🚀 Guías Rápidas

### Setup desde Cero
```bash
cd /home/isem/workspace/projects/glit/database

# 1. Prerequisites
psql -f 00_prerequisites.sql

# 2. Clean DDL
for f in clean_ddl/*.sql; do psql -f "$f"; done

# 3. Migraciones
for f in migrations/*.sql; do psql -f "$f"; done

# 4. Seed data
psql -f seed_data/01_achievements_seed.sql
psql -f seed_data/02_system_config_seed.sql
psql -f seed_data/03_educational_modules_seed.sql
```

### Consultas Útiles
```sql
-- Ver todos los schemas
SELECT schema_name FROM information_schema.schemata
WHERE schema_name NOT IN ('pg_catalog', 'information_schema');

-- Contar tablas por schema
SELECT table_schema, COUNT(*) as tables
FROM information_schema.tables
WHERE table_type = 'BASE TABLE'
  AND table_schema NOT IN ('pg_catalog', 'information_schema')
GROUP BY table_schema;

-- Ver ENUMs
SELECT typname, enumlabel
FROM pg_type t
JOIN pg_enum e ON t.oid = e.enumtypid
ORDER BY typname, e.enumsortorder;

-- Tamaño de base de datos
SELECT pg_size_pretty(pg_database_size(current_database()));
```

---

## 📖 Glosario

### Términos Clave

**ML Coins:** Moneda virtual de la plataforma (ML = Marie Literaria)

**Rangos Maya:** Sistema de progresión MERCENARIO (inicial) → HOLCATTE → GUERRERO → BATAB → NACOM (máximo)

**Comodines:** Power-ups (Pistas 15ML, Visión Lectora 25ML, Segunda Oportunidad 40ML)

**Achievements:** Logros desbloqueables (7 categorías: progress, streak, completion, social, special, mastery, exploration)

**Exercise Types:** 27 mecánicas de ejercicios diferentes

**Tenant:** Organización en el sistema multi-tenant

---

## 🔍 Búsqueda Rápida

### Por Concepto

**Autenticación:**
- Ver: ESQUEMA-COMPLETO.md → Schema auth_management
- Tablas: profiles, user_sessions, auth_attempts

**Gamificación:**
- Ver: ESQUEMA-COMPLETO.md → Schema gamification_system
- Ver: TRIGGERS-Y-FUNCIONES.md → award_ml_coins()
- Tablas: user_stats, user_ranks, achievements

**Ejercicios:**
- Ver: ESQUEMA-COMPLETO.md → Schema educational_content
- Ver: TIPOS-Y-ENUMS.md → exercise_type
- Tablas: modules, exercises

**Optimización:**
- Ver: INDICES-Y-OPTIMIZACION.md → Sección completa
- Índices por tabla y justificación

**Migraciones:**
- Ver: MIGRACIONES.md → Historial completo
- Orden de ejecución y rollbacks

**Datos Iniciales:**
- Ver: DATOS-SEED.md → Seeds completos
- Achievements, módulos, configuración

---

## 📝 Mantenimiento

### Actualizar Documentación
Cuando se realicen cambios en la base de datos:

1. Actualizar el archivo correspondiente:
   - Nuevas tablas → ESQUEMA-COMPLETO.md
   - Nuevos ENUMs → TIPOS-Y-ENUMS.md
   - Nuevos índices → INDICES-Y-OPTIMIZACION.md
   - Nuevos triggers/funciones → TRIGGERS-Y-FUNCIONES.md
   - Nuevas migraciones → MIGRACIONES.md
   - Nuevos seeds → DATOS-SEED.md

2. Actualizar este README.md con la fecha

3. Actualizar métricas en el resumen

---

## 🤝 Contribución

Esta documentación fue generada de forma consolidada a partir de:
- Archivos SQL en `/home/isem/workspace/projects/glit/database/`
- DATABASE_SCHEMA_ANALYSIS.json
- Documentación previa en `/home/isem/workspace/workspace-gamilit/docs/historico-glit/06-database/`

Para sugerencias o correcciones, contactar al equipo de Database Engineering.

---

**Generado:** 2025-10-27
**Versión de PostgreSQL:** 14+
**Plataforma:** GAMILIT (Gamified Learning Interactive Toolkit)
