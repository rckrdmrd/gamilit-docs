# Materialized Views Guide

**Plataforma:** GAMILIT Platform
**PostgreSQL:** 14+
**Total Views:** 4
**Ultima actualizacion:** 2025-10-28

---

## Vistas Materializadas

### 1. leaderboard_global

**Formula:** `(XP * 1.0) + (Coins * 0.5) + (Streak * 100)`

**Uso:**
```typescript
const topPlayers = await db.query(
  'SELECT * FROM gamification_system.leaderboard_global LIMIT 10'
);
```

**Refresh:** Cada hora via CRON

**Comando manual:**
```sql
REFRESH MATERIALIZED VIEW CONCURRENTLY gamification_system.leaderboard_global;
```

### 2. leaderboard_coins

Ranking por ML Coins totales ganados

### 3. leaderboard_xp

Ranking por XP total

### 4. leaderboard_streaks

Ranking por rachas actuales

---

## Cuando Usar MV vs Query Directa

**Usar MV:**
- Leaderboards (datos cambian cada hora)
- Analytics agregadas
- Top 100 rankings

**Usar Query Directa:**
- Datos en tiempo real del usuario
- Posicion exacta individual
- Cambios frecuentes

---

## Referencias

- [DATABASE-SCHEMA.md](./DATABASE-SCHEMA.md)

**Documento generado:** 2025-10-28
