# Mappers Centralizados de Tipos

## Propósito

Conversión consistente de tipos entre capas:
- **Base de Datos** (snake_case, español)
- **Backend API** (camelCase, inglés)
- **Frontend** (camelCase, inglés)

## Ubicación

`/backend/src/shared/mappers/type-mappers.ts`

## Mappers Disponibles

| Mapper | Entrada (BD) | Salida (API) | Uso |
|--------|--------------|--------------|-----|
| mapPowerUpFromDB | DB PowerUp | PowerUpDto | Gamification module |
| mapRankFromDB | DB Rank | RankDto | Ranking system |
| mapUserStatsFromDB | DB UserStats | UserStatsDto | User profiles |
| mapAchievementFromDB | DB Achievement | AchievementDto | Achievement system |
| mapFriendshipFromDB | DB Friendship | FriendshipDto | Social module |

## Ejemplos de Uso

### PowerUp Mapper
```typescript
// En el repository
async findAll(): Promise<PowerUpDto[]> {
  const dbPowerUps = await this.db.query('SELECT * FROM gamification_system.power_ups');
  return dbPowerUps.rows.map(mapPowerUpFromDB);
}
```

### Rank Mapper
```typescript
async getUserRank(userId: string): Promise<RankDto> {
  const dbRank = await this.db.query(
    'SELECT * FROM gamification_system.ranks WHERE id = $1', [rankId]
  );
  return mapRankFromDB(dbRank.rows[0]);
}
```
