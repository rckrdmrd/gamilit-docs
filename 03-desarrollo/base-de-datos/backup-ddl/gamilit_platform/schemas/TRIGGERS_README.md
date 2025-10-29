# Triggers - Base de Datos gamilit_platform

Este directorio contiene el backup DDL de todos los triggers de la base de datos gamilit_platform.

## Estructura

Los triggers están organizados por schema en subdirectorios:

```
schemas/
├── audit_logging/triggers/       (1 trigger)
├── auth_management/triggers/     (6 triggers)
├── content_management/triggers/  (3 triggers)
├── educational_content/triggers/ (4 triggers)
├── gamification_system/triggers/ (6 triggers)
├── progress_tracking/triggers/   (3 triggers)
├── social_features/triggers/     (5 triggers)
└── system_configuration/triggers/ (2 triggers)
```

## Total de Triggers

**30 triggers** en total, distribuidos en 8 schemas.

## Archivos Principales

1. **TRIGGERS_INDEX.md** - Índice completo con detalles de cada trigger
2. **REINSTALL_ALL_TRIGGERS.sql** - Script para reinstalar todos los triggers
3. **TRIGGERS_README.md** - Este archivo con instrucciones de uso

## Uso

### Reinstalar todos los triggers

Desde el directorio `schemas/`:

```bash
cd /home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/backup-ddl/gamilit_platform/schemas

PGPASSWORD='mEmxkwtpw9fAFy/2H1lHn+FTLilLwRqQ' psql \
  -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f REINSTALL_ALL_TRIGGERS.sql
```

### Reinstalar triggers de un schema específico

Por ejemplo, para `auth_management`:

```bash
cd /home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/backup-ddl/gamilit_platform/schemas/auth_management/triggers

for file in *.sql; do
  PGPASSWORD='mEmxkwtpw9fAFy/2H1lHn+FTLilLwRqQ' psql \
    -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
    -f "$file"
done
```

### Reinstalar un trigger específico

```bash
PGPASSWORD='mEmxkwtpw9fAFy/2H1lHn+FTLilLwRqQ' psql \
  -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f auth_management/triggers/04-trg_initialize_user_stats.sql
```

## Verificación

### Ver todos los triggers instalados

```bash
PGPASSWORD='mEmxkwtpw9fAFy/2H1lHn+FTLilLwRqQ' psql \
  -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -c "SELECT n.nspname as schema, t.tgname as trigger_name, c.relname as table_name 
      FROM pg_trigger t 
      JOIN pg_class c ON t.tgrelid = c.oid 
      JOIN pg_namespace n ON c.relnamespace = n.oid 
      WHERE NOT t.tgisinternal 
        AND n.nspname NOT IN ('pg_catalog', 'information_schema') 
      ORDER BY n.nspname, c.relname, t.tgname;"
```

### Contar triggers por schema

```bash
PGPASSWORD='mEmxkwtpw9fAFy/2H1lHn+FTLilLwRqQ' psql \
  -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -c "SELECT n.nspname as schema, COUNT(*) as trigger_count 
      FROM pg_trigger t 
      JOIN pg_class c ON t.tgrelid = c.oid 
      JOIN pg_namespace n ON c.relnamespace = n.oid 
      WHERE NOT t.tgisinternal 
        AND n.nspname NOT IN ('pg_catalog', 'information_schema') 
      GROUP BY n.nspname 
      ORDER BY n.nspname;"
```

## Tipos de Triggers

### 1. Triggers de updated_at (24 triggers - 80%)

Actualizan automáticamente el campo `updated_at` cuando se modifica un registro.

**Función:** `update_updated_at_column()` (mayormente en schema `gamilit`)  
**Evento:** BEFORE UPDATE  
**Ejemplos:**
- `trg_profiles_updated_at`
- `trg_exercises_updated_at`
- `trg_achievements_updated_at`

### 2. Triggers de Gamificación (2 triggers)

**a) Inicialización de Estadísticas**
- **Trigger:** `trg_initialize_user_stats`
- **Tabla:** `auth_management.profiles`
- **Función:** `gamilit.initialize_user_stats()`
- **Evento:** AFTER INSERT
- **Descripción:** Crea registro inicial en `user_stats` al crear un perfil

**b) Actualización de Estadísticas**
- **Trigger:** `trg_update_user_stats_on_exercise`
- **Tabla:** `progress_tracking.exercise_attempts`
- **Función:** `gamilit.update_user_stats_on_exercise_complete()`
- **Evento:** AFTER INSERT
- **Descripción:** Actualiza estadísticas (XP, nivel, ML Coins) al completar ejercicios

### 3. Triggers de Auditoría (1 trigger)

- **Trigger:** `trg_audit_profile_changes`
- **Tabla:** `auth_management.profiles`
- **Función:** `gamilit.audit_profile_changes()`
- **Evento:** AFTER UPDATE
- **Descripción:** Registra cambios en perfiles para auditoría

### 4. Triggers de Contadores (1 trigger)

- **Trigger:** `trg_update_classroom_count`
- **Tabla:** `social_features.classroom_members`
- **Función:** `gamilit.update_classroom_member_count()`
- **Evento:** AFTER INSERT OR DELETE
- **Descripción:** Actualiza contador de miembros en aulas

## Triggers Críticos

### ML Coins y Gamificación

El sistema de ML Coins se gestiona principalmente a través de:

1. **`trg_update_user_stats_on_exercise`** en `exercise_attempts`
   - Ejecuta `update_user_stats_on_exercise_complete()`
   - Esta función llama a `award_ml_coins()` para otorgar monedas

2. **Transacciones registradas en:** `gamification_system.ml_coins_transactions`

### Inicialización de Usuarios

- **`trg_initialize_user_stats`** se ejecuta automáticamente al crear un perfil
- Crea el registro inicial en `gamification_system.user_stats`
- Establece valores iniciales: level = 1, xp = 0, ml_coins = 0

## Dependencias

Los triggers dependen de las siguientes funciones (deben existir antes de crear los triggers):

### Schema: gamilit
- `update_updated_at_column()`
- `initialize_user_stats()`
- `audit_profile_changes()`
- `update_user_stats_on_exercise_complete()`
- `update_classroom_member_count()`

### Schema: gamification_system
- `update_missions_updated_at()`
- `update_notifications_updated_at()`

### Schema: progress_tracking
- `update_exercise_submissions_updated_at()`

## Notas Importantes

1. **Orden de Instalación:** Instalar funciones antes que triggers
2. **Cascada:** Todos los triggers usan `DROP ... CASCADE` para reinstalación segura
3. **Nomenclatura:** Archivos numerados (01-30) para orden de instalación
4. **Testing:** Probar triggers críticos en ambiente de desarrollo antes de producción

## Fecha de Extracción

**Última actualización:** 2025-10-27
