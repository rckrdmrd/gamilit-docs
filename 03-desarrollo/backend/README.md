# Backend - NestJS

Documentacion del desarrollo backend de la plataforma GAMILIT.

**Framework:** NestJS + TypeScript
**Base de Datos:** PostgreSQL 14+
**Ultima actualizacion:** 2025-10-28

---

## Metricas del Sistema

```
Schemas:                  10
Tablas totales:           32
Funciones PL/pgSQL:       25
Triggers:                 30
RLS Policies:             90+
Indices:                  153
Materialized Views:       4
ENUMs:                    24
```

---

## Documentacion Principal

### Arquitectura y Base de Datos

- [ARQUITECTURA-BACKEND.md](ARQUITECTURA-BACKEND.md) - **NUEVO** Arquitectura completa del backend con nuevas tablas
- [DATABASE-SCHEMA.md](DATABASE-SCHEMA.md) - **NUEVO** Esquema de BD actualizado (32 tablas, 25 funciones, 153 indices)
- [TYPES-MAPPING.md](TYPES-MAPPING.md) - **NUEVO** Mapeo PostgreSQL a TypeScript
- [FUNCTIONS-REFERENCE.md](FUNCTIONS-REFERENCE.md) - **NUEVO** Documentacion de 25 funciones PL/pgSQL
- [RLS-POLICIES-GUIDE.md](RLS-POLICIES-GUIDE.md) - **NUEVO** Guia de Row Level Security
- [MATERIALIZED-VIEWS-GUIDE.md](MATERIALIZED-VIEWS-GUIDE.md) - **NUEVO** Guia de vistas materializadas
- [MIGRATION-GUIDE.md](MIGRATION-GUIDE.md) - **NUEVO** Guia de migraciones
- [CHANGELOG.md](CHANGELOG.md) - **NUEVO** Historial de cambios

### API y Endpoints

- [API-REFERENCE.md](API-REFERENCE.md) - **NUEVO** Referencia completa de API con endpoints para nuevas tablas
- [API-ENDPOINTS.md](API-ENDPOINTS.md) - Documentacion completa de endpoints REST existentes

### Modulos y Servicios

- [ESTRUCTURA-Y-MODULOS.md](ESTRUCTURA-Y-MODULOS.md) - Organizacion de modulos y arquitectura backend
- [SERVICIOS-PRINCIPALES.md](SERVICIOS-PRINCIPALES.md) - Servicios y logica de negocio

### Seguridad y Tiempo Real

- [MIDDLEWARE-Y-SEGURIDAD.md](MIDDLEWARE-Y-SEGURIDAD.md) - Middleware, autenticacion y seguridad
- [WEBSOCKET-REALTIME.md](WEBSOCKET-REALTIME.md) - WebSockets y comunicacion en tiempo real

### Automatizaciones

- [CRON-JOBS.md](CRON-JOBS.md) - Tareas programadas y automatizaciones

---

## Cambios Recientes (2025-10-28)

### 5 Tablas Nuevas
1. `achievement_categories` - Categorias de logros
2. `active_boosts` - Boosts temporales de XP/Coins
3. `inventory_transactions` - Historial de items
4. `user_preferences` - Preferencias personalizadas
5. `scheduled_missions` - Misiones programadas

### 18 Funciones Nuevas
- Sistema de achievements automatico
- Boosts de XP/Coins temporales
- Analytics de classrooms
- Gestion de inventario
- Y mas...

### Enum Unificado
- `maya_rank` (MAYUSCULAS) reemplaza `rango_maya` (minusculas)

Ver detalles completos en [CHANGELOG.md](CHANGELOG.md)

---

## Inicio Rapido

### Setup de Desarrollo

```bash
cd projects/gamilit-platform-backend

# Instalar dependencias
npm install

# Configurar variables de entorno
cp .env.example .env

# Ejecutar migraciones de BD
npm run migration:run

# Iniciar servidor de desarrollo
npm run start:dev
```

### Configurar Contexto RLS

```typescript
// Middleware para Row Level Security
app.use(async (req, res, next) => {
  if (req.user) {
    await db.query(
      'SELECT auth.set_user_context($1, $2, $3)',
      [req.user.id, req.user.role, req.user.tenant_id]
    );
  }
  next();
});
```

### Ejemplo de Uso de Funciones

```typescript
// Otorgar ML Coins con multiplicador de rango
const transactionId = await db.query(
  'SELECT gamification_system.award_ml_coins($1, $2, $3, $4, $5, $6)',
  [userId, 100, 'earned_exercise', 'Ejercicio completado', exerciseId, 'exercise']
);

// Aplicar boost de XP
const boostId = await db.query(
  'SELECT gamification_system.apply_xp_boost($1, $2, $3, $4)',
  [userId, 1.5, 12, 'achievement']
);

// Obtener progreso de rango
const progress = await db.query(
  'SELECT * FROM gamification_system.get_user_rank_progress($1)',
  [userId]
);
```

---

## Enlaces Utiles

### Base de Datos
- [Esquema Completo](../base-de-datos/ESQUEMA-COMPLETO.md)
- [Tipos y ENUMs](../base-de-datos/TIPOS-Y-ENUMS.md)
- [Indices y Optimizacion](../base-de-datos/INDICES-Y-OPTIMIZACION.md)
- [Migraciones](../base-de-datos/MIGRACIONES.md)

### Otros Modulos
- [Frontend](../frontend/README.md)
- [Teacher Portal](../teacher-portal/README.md)
- [Admin Portal](../admin-portal/README.md)

---

## Navegacion

- [⬅️ Volver a Desarrollo](../README.md)
- [⬆️ Indice principal](../../README.md)

---

**Ultima actualizacion:** 2025-10-28
**Framework:** NestJS + TypeScript + PostgreSQL 14+
**Plataforma:** GAMILIT (Gamified Learning Interactive Toolkit)
