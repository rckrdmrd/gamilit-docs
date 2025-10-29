# Social Features - Functions

## Descripción
Funciones del schema `social_features` para gestionar características sociales y notificaciones en la plataforma Gamilit.

## Lista de Funciones

### 1. cleanup_old_notifications (NUEVA)
**Archivo:** `01-cleanup_old_notifications.sql`
**Descripción:** Limpia notificaciones leídas más antiguas que el período especificado
**Parámetros:**
- `p_days_to_keep` (INTEGER, default 30) - Número de días a mantener

**Retorna:** TABLE (deleted_count INTEGER, oldest_kept_date TIMESTAMPTZ)
**Ejemplo:**
```sql
SELECT * FROM social_features.cleanup_old_notifications(30);
```
**Dependencias:** `social_features.notifications`

**Características:**
- Elimina solo notificaciones leídas (`is_read = true`)
- Mantiene notificaciones no leídas independientemente de la fecha
- Retorna cantidad eliminada y fecha límite aplicada
- Útil para mantenimiento programado

---

## Resumen
- **Total de funciones:** 1
- **Funciones nuevas:** 1

## Casos de Uso

### Mantenimiento Automático
Programa esta función para ejecutarse periódicamente (por ejemplo, semanalmente) para mantener la tabla de notificaciones optimizada:

```sql
-- Limpiar notificaciones leídas mayores a 30 días
SELECT * FROM social_features.cleanup_old_notifications(30);
```

### Configuración por Entorno
Ajusta el período de retención según el entorno:
- **Desarrollo:** 7 días
- **Staging:** 15 días
- **Producción:** 30-60 días

### Monitoreo
Usa el resultado para monitorear el crecimiento de notificaciones:

```sql
-- Ver cuántas notificaciones se limpiarían
SELECT * FROM social_features.cleanup_old_notifications(30);
```

## Recomendaciones

### Ejecución Programada
Se recomienda ejecutar esta función mediante pg_cron o similar:

```sql
-- Ejemplo de configuración con pg_cron (ejecutar cada domingo a las 2 AM)
SELECT cron.schedule(
    'cleanup-old-notifications',
    '0 2 * * 0',
    'SELECT social_features.cleanup_old_notifications(30)'
);
```

### Políticas de Retención
Considera diferentes períodos según el tipo de notificación:
- Notificaciones de sistema: 30 días
- Notificaciones sociales: 60 días
- Notificaciones críticas: mantener indefinidamente

## Notas
- La función solo afecta notificaciones leídas
- No requiere parámetros (usa 30 días por defecto)
- Incluye permisos para el rol `authenticated`
- Retorna métricas útiles para logging y monitoreo

## Fecha de Actualización
2025-10-28
