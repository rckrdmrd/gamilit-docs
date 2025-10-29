# Seed Data - GAMILIT Platform

Este directorio contiene los datos iniciales (seed data) necesarios para el funcionamiento de la plataforma.

## Estructura

```
seed-data/
├── gamification_system/
│   ├── 00-seed-achievement_categories.sql  (5 categorías)
│   ├── 01-seed-achievements.sql            (Logros del sistema)
│   ├── 02-seed-leaderboard_metadata.sql    (Configuración de tablas de posiciones)
│   └── 03-seed-maya-ranks.sql              (5 rangos Maya)
├── educational_content/
│   ├── 01-seed-modules.sql                 (Módulos educativos)
│   └── 02-seed-assessment_rubrics.sql      (Rúbricas de evaluación)
├── system_configuration/
│   ├── 01-seed-system_settings.sql         (Configuración del sistema)
│   └── 02-seed-feature_flags.sql           (Banderas de características)
├── auth_management/
│   └── 01-seed-test-users.sql              (Usuarios de prueba - SOLO DESARROLLO)
└── content_management/
    └── 01-seed-marie_curie_content.sql     (Contenido de ejemplo)
```

## Orden de Ejecución

El seed data debe ejecutarse en este orden específico:

### 1. System Configuration (sin dependencias)
```bash
psql -d gamilit_platform -f system_configuration/01-seed-system_settings.sql
psql -d gamilit_platform -f system_configuration/02-seed-feature_flags.sql
```

### 2. Gamification System
```bash
# Primero las categorías (sin dependencias)
psql -d gamilit_platform -f gamification_system/00-seed-achievement_categories.sql

# Luego los rangos (sin dependencias)
psql -d gamilit_platform -f gamification_system/03-seed-maya-ranks.sql

# Después los logros (pueden depender de categorías)
psql -d gamilit_platform -f gamification_system/01-seed-achievements.sql

# Finalmente leaderboard metadata
psql -d gamilit_platform -f gamification_system/02-seed-leaderboard_metadata.sql
```

### 3. Educational Content
```bash
psql -d gamilit_platform -f educational_content/01-seed-modules.sql
psql -d gamilit_platform -f educational_content/02-seed-assessment_rubrics.sql
```

### 4. Opcional - Testing (SOLO DESARROLLO)
```bash
# Usuarios de prueba
psql -d gamilit_platform -f auth_management/01-seed-test-users.sql

# Contenido de ejemplo
psql -d gamilit_platform -f content_management/01-seed-marie_curie_content.sql
```

## Datos Requeridos vs Opcionales

### Datos REQUERIDOS (Producción)
Estos datos son necesarios para el funcionamiento básico:

- **system_configuration/**
  - system_settings: Configuración base del sistema
  - feature_flags: Control de características

- **gamification_system/**
  - achievement_categories: 5 categorías de logros
  - maya-ranks: 5 rangos del sistema de progresión
  - achievements: Logros disponibles
  - leaderboard_metadata: Configuración de tablas de líderes

- **educational_content/**
  - modules: Módulos educativos base
  - assessment_rubrics: Rúbricas de evaluación

### Datos OPCIONALES (Desarrollo/Testing)

- **auth_management/**
  - test-users: Usuarios de prueba para desarrollo

- **content_management/**
  - marie_curie_content: Contenido de ejemplo

## Achievement Categories

Las 5 categorías de logros son:

1. **Explorador** 🔍 - Exploración del conocimiento
2. **Guerrero** ⚔️ - Combate y superación de desafíos
3. **Sabio** 📚 - Conocimiento y sabiduría
4. **Constructor** 🏗️ - Construcción y persistencia
5. **Social** 👥 - Colaboración e interacción

## Maya Ranks

Los 5 rangos de la civilización Maya son:

1. **Ajaw** (Niveles 1-10) - Gobernante aprendiz
2. **Nacom** (Niveles 11-25) - Guerrero del conocimiento
3. **Ah K'in** (Niveles 26-50) - Sacerdote del saber
4. **Halach Uinic** (Niveles 51-75) - Líder sabio
5. **K'uk'ulkan** (Niveles 76-100) - Serpiente emplumada (Maestro supremo)

## Validación de Seed Data

Después de ejecutar el seed data, puedes validarlo con:

```sql
-- Verificar achievement categories
SELECT COUNT(*) FROM gamification_system.achievement_categories;
-- Esperado: 5

-- Verificar Maya ranks
SELECT COUNT(*) FROM gamification_system.user_ranks;
-- Esperado: 5

-- Verificar system settings
SELECT COUNT(*) FROM system_configuration.system_settings;
-- Esperado: >0

-- Verificar feature flags
SELECT COUNT(*) FROM system_configuration.feature_flags;
-- Esperado: >0

-- Verificar achievements
SELECT COUNT(*) FROM gamification_system.achievements;
-- Esperado: >0
```

## Actualización de Seed Data

Si necesitas actualizar el seed data en una base existente:

1. Los scripts usan `ON CONFLICT DO UPDATE` cuando es apropiado
2. Puedes ejecutarlos múltiples veces sin duplicar datos
3. Para datos críticos, se recomienda hacer backup antes

## Notas

- **IMPORTANTE**: El seed data de `auth_management/01-seed-test-users.sql` NUNCA debe ejecutarse en producción
- Los iconos/badges de rangos Maya deben existir en `/public/badges/ranks/`
- Las categorías de logros usan emojis para iconos por defecto
- Los IDs de categorías y rangos son fijos para facilitar referencias

## Mantenimiento

Para agregar nuevo seed data:

1. Crear archivo SQL en el directorio correspondiente
2. Usar numeración secuencial (XX-seed-nombre.sql)
3. Incluir comentarios descriptivos
4. Usar `ON CONFLICT` cuando sea apropiado
5. Incluir validación al final del script
6. Actualizar este README
7. Actualizar script principal `00-INIT-DATABASE.sql`

---

**Última actualización:** 2025-10-28
**Versión:** 2.0
