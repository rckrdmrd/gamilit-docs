# US-007-03: Database Migration & Backup

## Información Básica

- **ID**: US-007-03
- **Título**: Database Migration System & Automated Backup Strategy
- **Epic**: EPIC-007 - Deployment & Infrastructure
- **Sprint**: Sprint 9
- **Estimación**: 12 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: ❌ Pendiente

---

## Historia de Usuario

**Como** DevOps Engineer y Database Administrator del equipo GAMILIT
**Quiero** implementar un sistema robusto de migraciones de base de datos, backups automáticos y disaster recovery para PostgreSQL
**Para** garantizar integridad de datos, trazabilidad de cambios de schema, recuperación rápida ante fallos (RTO <5min, RPO <1min) y capacidad de rollback seguro en producción

---

## Valor de Negocio

### Impacto Operacional
- **Integridad de Datos**: Sistema de migraciones versionadas previene pérdida de datos
- **Disaster Recovery**: RTO (Recovery Time Objective) <5 minutos
- **Data Loss Prevention**: RPO (Recovery Point Objective) <1 minuto
- **Compliance**: Backups regulares cumplen requisitos de auditoría
- **Confidence**: Deployments seguros con rollback garantizado

### Métricas de Éxito
- **Backup Frequency**: Diario automático + continuous WAL archiving
- **Backup Success Rate**: >99.9%
- **Recovery Time (RTO)**: <5 minutos
- **Recovery Point (RPO)**: <1 minuto (con WAL archiving)
- **Migration Execution**: <30 segundos por migración
- **Zero Data Loss**: En rollbacks de migraciones

---

## Criterios de Aceptación

### CA-01: PostgreSQL StatefulSet en Kubernetes

**Dado** que necesito PostgreSQL en producción
**Cuando** despliego en Kubernetes
**Entonces** el sistema debe:
- Crear StatefulSet con 1 réplica (primary)
- Configurar PersistentVolumeClaim de 100Gi
- Exponer Service tipo ClusterIP
- Configurar health checks (liveness, readiness)
- Inicializar con usuario, password y database desde Secrets
- Persistir datos incluso si pod es recreado

**StatefulSet Manifest** (`k8s/database/statefulset.yaml`):
```yaml
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: gamilit-postgres
  namespace: gamilit-production
  labels:
    app: gamilit
    component: database
spec:
  serviceName: gamilit-postgres
  replicas: 1
  selector:
    matchLabels:
      app: gamilit
      component: database
  template:
    metadata:
      labels:
        app: gamilit
        component: database
    spec:
      containers:
      - name: postgres
        image: postgres:16-alpine
        ports:
        - containerPort: 5432
          name: postgres
        env:
        - name: POSTGRES_DB
          valueFrom:
            secretKeyRef:
              name: gamilit-db-secret
              key: database
        - name: POSTGRES_USER
          valueFrom:
            secretKeyRef:
              name: gamilit-db-secret
              key: username
        - name: POSTGRES_PASSWORD
          valueFrom:
            secretKeyRef:
              name: gamilit-db-secret
              key: password
        - name: PGDATA
          value: /var/lib/postgresql/data/pgdata
        volumeMounts:
        - name: postgres-storage
          mountPath: /var/lib/postgresql/data
        resources:
          requests:
            cpu: 500m
            memory: 1Gi
          limits:
            cpu: 1000m
            memory: 2Gi
        livenessProbe:
          exec:
            command:
            - pg_isready
            - -U
            - $(POSTGRES_USER)
          initialDelaySeconds: 30
          periodSeconds: 10
          timeoutSeconds: 5
          failureThreshold: 3
        readinessProbe:
          exec:
            command:
            - pg_isready
            - -U
            - $(POSTGRES_USER)
          initialDelaySeconds: 5
          periodSeconds: 5
          timeoutSeconds: 3
          failureThreshold: 2
  volumeClaimTemplates:
  - metadata:
      name: postgres-storage
    spec:
      accessModes: ["ReadWriteOnce"]
      resources:
        requests:
          storage: 100Gi
      storageClassName: standard  # Ajustar según cloud provider
```

**Service** (`k8s/database/service.yaml`):
```yaml
apiVersion: v1
kind: Service
metadata:
  name: gamilit-postgres
  namespace: gamilit-production
  labels:
    app: gamilit
    component: database
spec:
  type: ClusterIP
  clusterIP: None  # Headless service for StatefulSet
  selector:
    app: gamilit
    component: database
  ports:
  - port: 5432
    targetPort: 5432
    protocol: TCP
    name: postgres
```

### CA-02: Sistema de Migraciones con Knex.js

**Dado** que necesito evolucionar el schema de base de datos
**Cuando** creo una nueva migración
**Entonces** el sistema debe:
- Generar archivo de migración con timestamp: `20250128_create_users_table.ts`
- Incluir métodos `up()` (aplicar) y `down()` (rollback)
- Ejecutar migraciones en orden cronológico
- Registrar migraciones aplicadas en tabla `knex_migrations`
- Permitir rollback de última migración
- Validar schema después de migración

**Knexfile.ts** (`backend/knexfile.ts`):
```typescript
import { Knex } from 'knex';
import dotenv from 'dotenv';

dotenv.config();

const config: { [key: string]: Knex.Config } = {
  development: {
    client: 'postgresql',
    connection: {
      host: process.env.DB_HOST || 'localhost',
      port: Number(process.env.DB_PORT) || 5432,
      database: process.env.DB_NAME || 'glit_platform_dev',
      user: process.env.DB_USER || 'glit_user',
      password: process.env.DB_PASSWORD || 'dev_password',
    },
    pool: {
      min: 2,
      max: 10,
    },
    migrations: {
      directory: './migrations',
      extension: 'ts',
      tableName: 'knex_migrations',
    },
    seeds: {
      directory: './seeds',
    },
  },

  staging: {
    client: 'postgresql',
    connection: {
      host: process.env.DB_HOST,
      port: Number(process.env.DB_PORT) || 5432,
      database: process.env.DB_NAME,
      user: process.env.DB_USER,
      password: process.env.DB_PASSWORD,
      ssl: { rejectUnauthorized: false },
    },
    pool: {
      min: 5,
      max: 20,
    },
    migrations: {
      directory: './migrations',
      extension: 'ts',
      tableName: 'knex_migrations',
    },
  },

  production: {
    client: 'postgresql',
    connection: {
      host: process.env.DB_HOST,
      port: Number(process.env.DB_PORT) || 5432,
      database: process.env.DB_NAME,
      user: process.env.DB_USER,
      password: process.env.DB_PASSWORD,
      ssl: { rejectUnauthorized: false },
    },
    pool: {
      min: 10,
      max: 30,
    },
    migrations: {
      directory: './migrations',
      extension: 'ts',
      tableName: 'knex_migrations',
    },
  },
};

export default config;
```

**Ejemplo de Migración** (`backend/migrations/20250128_create_users_table.ts`):
```typescript
import { Knex } from 'knex';

export async function up(knex: Knex): Promise<void> {
  return knex.schema.createTable('users', (table) => {
    table.uuid('id').primary().defaultTo(knex.raw('gen_random_uuid()'));
    table.string('email', 255).notNullable().unique();
    table.string('password_hash', 255).notNullable();
    table.string('first_name', 100).notNullable();
    table.string('last_name', 100).notNullable();
    table.enum('role', ['student', 'teacher', 'admin']).notNullable().defaultTo('student');
    table.boolean('is_active').notNullable().defaultTo(true);
    table.timestamp('last_login_at').nullable();
    table.timestamp('created_at').notNullable().defaultTo(knex.fn.now());
    table.timestamp('updated_at').notNullable().defaultTo(knex.fn.now());

    // Indexes
    table.index('email');
    table.index('role');
    table.index('created_at');
  });
}

export async function down(knex: Knex): Promise<void> {
  return knex.schema.dropTableIfExists('users');
}
```

**Scripts en package.json**:
```json
{
  "scripts": {
    "migrate:make": "knex migrate:make --knexfile=knexfile.ts -x ts",
    "migrate:latest": "knex migrate:latest --knexfile=knexfile.ts",
    "migrate:rollback": "knex migrate:rollback --knexfile=knexfile.ts",
    "migrate:status": "knex migrate:status --knexfile=knexfile.ts",
    "migrate:up": "knex migrate:up --knexfile=knexfile.ts",
    "migrate:down": "knex migrate:down --knexfile=knexfile.ts"
  }
}
```

**Comandos**:
```bash
# Crear nueva migración
npm run migrate:make create_users_table

# Aplicar todas las migraciones pendientes
npm run migrate:latest

# Rollback última migración
npm run migrate:rollback

# Ver estado de migraciones
npm run migrate:status
```

### CA-03: Migración Automática en Deploy

**Dado** que despliego una nueva versión con cambios de schema
**Cuando** el backend inicia en Kubernetes
**Entonces** el sistema debe:
- Ejecutar migraciones automáticamente en init container
- Validar que migraciones completaron exitosamente
- Fallar deploy si migraciones fallan
- Registrar logs de migraciones

**Init Container en Deployment** (`k8s/backend/deployment.yaml`):
```yaml
initContainers:
- name: run-migrations
  image: ghcr.io/gamilit/backend:latest
  command: ['npm', 'run', 'migrate:latest']
  env:
  - name: NODE_ENV
    value: "production"
  - name: DB_HOST
    value: "gamilit-postgres"
  - name: DB_PORT
    value: "5432"
  - name: DB_NAME
    valueFrom:
      secretKeyRef:
        name: gamilit-db-secret
        key: database
  - name: DB_USER
    valueFrom:
      secretKeyRef:
        name: gamilit-db-secret
        key: username
  - name: DB_PASSWORD
    valueFrom:
      secretKeyRef:
        name: gamilit-db-secret
        key: password
```

**Beneficios**:
- Migraciones siempre ejecutadas antes de backend
- Deployment falla si migraciones fallan (seguridad)
- No requiere intervención manual

### CA-04: Backups Automáticos Diarios con CronJob

**Dado** que necesito backups regulares de PostgreSQL
**Cuando** se ejecuta el CronJob diario
**Entonces** el sistema debe:
- Ejecutar `pg_dump` completo de la base de datos
- Comprimir backup con gzip
- Subir a storage externo (AWS S3, MinIO, o PV)
- Mantener últimos 30 días de backups
- Eliminar backups antiguos automáticamente
- Enviar notificación si backup falla

**CronJob Manifest** (`k8s/database/backup-cronjob.yaml`):
```yaml
apiVersion: batch/v1
kind: CronJob
metadata:
  name: gamilit-postgres-backup
  namespace: gamilit-production
  labels:
    app: gamilit
    component: database-backup
spec:
  schedule: "0 2 * * *"  # Diario a las 2 AM UTC
  concurrencyPolicy: Forbid
  successfulJobsHistoryLimit: 3
  failedJobsHistoryLimit: 3
  jobTemplate:
    spec:
      template:
        metadata:
          labels:
            app: gamilit
            component: database-backup
        spec:
          restartPolicy: OnFailure
          containers:
          - name: postgres-backup
            image: postgres:16-alpine
            command:
            - /bin/sh
            - -c
            - |
              set -e
              BACKUP_FILE="/backups/gamilit-db-$(date +%Y%m%d-%H%M%S).sql.gz"
              echo "Starting backup to $BACKUP_FILE..."

              pg_dump -h $DB_HOST -U $DB_USER -d $DB_NAME | gzip > $BACKUP_FILE

              echo "Backup completed: $BACKUP_FILE"
              echo "Size: $(du -h $BACKUP_FILE | cut -f1)"

              # Cleanup old backups (keep last 30 days)
              find /backups -name "gamilit-db-*.sql.gz" -mtime +30 -delete

              echo "Old backups cleaned up"
              echo "✅ Backup successful!"
            env:
            - name: DB_HOST
              value: "gamilit-postgres"
            - name: DB_NAME
              valueFrom:
                secretKeyRef:
                  name: gamilit-db-secret
                  key: database
            - name: DB_USER
              valueFrom:
                secretKeyRef:
                  name: gamilit-db-secret
                  key: username
            - name: PGPASSWORD
              valueFrom:
                secretKeyRef:
                  name: gamilit-db-secret
                  key: password
            volumeMounts:
            - name: backup-storage
              mountPath: /backups
          volumes:
          - name: backup-storage
            persistentVolumeClaim:
              claimName: postgres-backup-pvc
```

**PVC para Backups** (`k8s/database/backup-pvc.yaml`):
```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: postgres-backup-pvc
  namespace: gamilit-production
spec:
  accessModes:
  - ReadWriteOnce
  resources:
    requests:
      storage: 50Gi  # Ajustar según necesidad
  storageClassName: standard
```

**Testing Manual**:
```bash
# Ejecutar backup manualmente
kubectl create job --from=cronjob/gamilit-postgres-backup manual-backup-$(date +%Y%m%d) -n gamilit-production

# Ver logs del backup
kubectl logs -f job/manual-backup-YYYYMMDD -n gamilit-production

# Listar backups
kubectl exec -it statefulset/gamilit-postgres -n gamilit-production -- ls -lh /backups
```

### CA-05: Script de Restore desde Backup

**Dado** que necesito restaurar la base de datos desde backup
**Cuando** ejecuto el script de restore
**Entonces** el sistema debe:
- Listar backups disponibles
- Permitir seleccionar backup a restaurar
- Validar integridad del backup
- Restaurar base de datos
- Validar restauración exitosa

**Script de Restore** (`scripts/database/restore-backup.sh`):
```bash
#!/bin/bash
set -e

# Variables
NAMESPACE="gamilit-production"
POSTGRES_POD="gamilit-postgres-0"
BACKUP_DIR="/backups"

echo "=== GAMILIT Database Restore ==="
echo ""

# List available backups
echo "Available backups:"
kubectl exec -it $POSTGRES_POD -n $NAMESPACE -- ls -lh $BACKUP_DIR | grep "gamilit-db-"

echo ""
read -p "Enter backup filename to restore: " BACKUP_FILE

if [ -z "$BACKUP_FILE" ]; then
    echo "❌ No backup file specified"
    exit 1
fi

# Confirm
echo ""
echo "⚠️  WARNING: This will REPLACE the current database!"
echo "Backup file: $BACKUP_FILE"
read -p "Are you sure? (yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
    echo "❌ Restore cancelled"
    exit 0
fi

# Get database credentials
DB_NAME=$(kubectl get secret gamilit-db-secret -n $NAMESPACE -o jsonpath='{.data.database}' | base64 -d)
DB_USER=$(kubectl get secret gamilit-db-secret -n $NAMESPACE -o jsonpath='{.data.username}' | base64 -d)

echo ""
echo "Starting restore..."

# Restore database
kubectl exec -it $POSTGRES_POD -n $NAMESPACE -- bash -c "
    set -e
    echo 'Dropping existing database...'
    psql -U $DB_USER -d postgres -c 'DROP DATABASE IF EXISTS $DB_NAME;'

    echo 'Creating fresh database...'
    psql -U $DB_USER -d postgres -c 'CREATE DATABASE $DB_NAME;'

    echo 'Restoring from backup...'
    gunzip -c $BACKUP_DIR/$BACKUP_FILE | psql -U $DB_USER -d $DB_NAME

    echo '✅ Restore completed!'
"

echo ""
echo "Verifying restore..."
TABLE_COUNT=$(kubectl exec -it $POSTGRES_POD -n $NAMESPACE -- psql -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='public';")

echo "Tables restored: $TABLE_COUNT"
echo ""
echo "✅ Database restore successful!"
```

**Usage**:
```bash
# Run restore script
./scripts/database/restore-backup.sh

# Example output:
# Available backups:
# gamilit-db-20250128-020000.sql.gz  (45M)
# gamilit-db-20250127-020000.sql.gz  (44M)
# Enter backup filename: gamilit-db-20250128-020000.sql.gz
```

### CA-06: Point-in-Time Recovery (PITR) con WAL Archiving

**Dado** que necesito recuperación a un punto específico en el tiempo
**Cuando** configuro WAL (Write-Ahead Logging) archiving
**Entonces** el sistema debe:
- Archivar WAL files continuamente
- Permitir restore a cualquier punto en el tiempo
- Mantener RPO <1 minuto

**PostgreSQL Configuration** (`k8s/database/postgres-config.yaml`):
```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: postgres-config
  namespace: gamilit-production
data:
  postgresql.conf: |
    # WAL Configuration
    wal_level = replica
    archive_mode = on
    archive_command = 'test ! -f /wal_archive/%f && cp %p /wal_archive/%f'
    max_wal_senders = 3
    wal_keep_size = 1GB

    # Performance
    shared_buffers = 256MB
    effective_cache_size = 1GB
    maintenance_work_mem = 128MB
    checkpoint_completion_target = 0.9
    wal_buffers = 16MB
    default_statistics_target = 100
    random_page_cost = 1.1
    effective_io_concurrency = 200
    work_mem = 16MB
    min_wal_size = 1GB
    max_wal_size = 4GB
```

**Mount ConfigMap in StatefulSet**:
```yaml
volumeMounts:
- name: postgres-config
  mountPath: /etc/postgresql/postgresql.conf
  subPath: postgresql.conf
- name: wal-archive
  mountPath: /wal_archive

volumes:
- name: postgres-config
  configMap:
    name: postgres-config
- name: wal-archive
  persistentVolumeClaim:
    claimName: postgres-wal-pvc
```

### CA-07: Testing de Disaster Recovery

**Dado** que tengo backups configurados
**Cuando** realizo drill de disaster recovery
**Entonces** debo validar:
- Restore completo en <5 minutos (RTO)
- Datos perdidos <1 minuto (RPO con WAL)
- Aplicación funcional post-restore
- Documentación actualizada

**Disaster Recovery Drill Checklist**:
```markdown
## DR Drill Checklist

### Pre-Drill (10 min)
- [ ] Notificar a equipo de drill programado
- [ ] Verificar backups recientes disponibles
- [ ] Preparar ambiente de testing (namespace staging)
- [ ] Documentar estado actual de producción

### Execution (15 min)
- [ ] T+0: Simular fallo de base de datos
- [ ] T+1: Iniciar restore desde último backup
- [ ] T+3: Aplicar WAL logs si disponibles
- [ ] T+5: Validar integridad de datos
- [ ] T+7: Reconectar backend a base de datos
- [ ] T+10: Smoke tests de funcionalidad crítica
- [ ] T+15: Validar métricas de performance

### Post-Drill (10 min)
- [ ] Documentar tiempo real de recovery (RTO)
- [ ] Calcular data loss real (RPO)
- [ ] Identificar mejoras al proceso
- [ ] Actualizar runbooks si es necesario
- [ ] Compartir resultados con equipo
```

### CA-08: Monitoring de Backups

**Dado** que ejecuto backups automáticos
**Cuando** ocurre un fallo
**Entonces** el sistema debe:
- Detectar fallos de backup automáticamente
- Enviar alertas (email, Slack)
- Registrar en logs centralizados
- Reintentar automáticamente

**Script de Verificación de Backups** (`scripts/database/verify-backups.sh`):
```bash
#!/bin/bash
set -e

NAMESPACE="gamilit-production"
POSTGRES_POD="gamilit-postgres-0"
BACKUP_DIR="/backups"
MIN_BACKUP_SIZE_MB=10

echo "=== Backup Verification ==="
echo ""

# Check latest backup
LATEST_BACKUP=$(kubectl exec $POSTGRES_POD -n $NAMESPACE -- ls -t $BACKUP_DIR | grep "gamilit-db-" | head -1)

if [ -z "$LATEST_BACKUP" ]; then
    echo "❌ ERROR: No backups found!"
    exit 1
fi

echo "Latest backup: $LATEST_BACKUP"

# Check backup age (should be < 25 hours for daily backups)
BACKUP_AGE=$(kubectl exec $POSTGRES_POD -n $NAMESPACE -- find $BACKUP_DIR/$LATEST_BACKUP -mtime +1 | wc -l)

if [ "$BACKUP_AGE" -gt 0 ]; then
    echo "⚠️  WARNING: Latest backup is older than 24 hours!"
    exit 1
fi

# Check backup size
BACKUP_SIZE=$(kubectl exec $POSTGRES_POD -n $NAMESPACE -- du -m $BACKUP_DIR/$LATEST_BACKUP | cut -f1)

if [ "$BACKUP_SIZE" -lt "$MIN_BACKUP_SIZE_MB" ]; then
    echo "❌ ERROR: Backup size too small ($BACKUP_SIZE MB)"
    exit 1
fi

echo "Backup size: ${BACKUP_SIZE}MB"
echo "✅ Backup verification passed!"
```

---

## Notas Técnicas

### StatefulSet vs Deployment

**StatefulSet** (Recomendado para bases de datos):
- Identidad de red estable (gamilit-postgres-0)
- Almacenamiento persistente garantizado
- Orden de inicio/terminación predecible
- Ideal para stateful applications

**Deployment** (NO recomendado para DB):
- Pods intercambiables
- Sin garantía de persistencia
- Mejor para stateless apps

### Migration Best Practices

1. **Always Reversible**: Cada `up()` debe tener su `down()`
2. **Idempotent**: Migrations seguras de ejecutar múltiples veces
3. **Small Changes**: Una migración = un cambio lógico
4. **Test First**: Probar en desarrollo antes de producción
5. **Backup Before**: Siempre backup antes de migrar en producción

### Backup Strategy: 3-2-1 Rule

- **3** copies de datos (original + 2 backups)
- **2** diferentes tipos de media (disk + cloud)
- **1** copy off-site (S3, Google Cloud Storage)

### Recovery Time Objectives

| Scenario | RTO Target | Strategy |
|----------|-----------|----------|
| Pod restart | <1 min | Kubernetes auto-restart |
| Corrupted data | <5 min | Restore from latest backup |
| Complete failure | <10 min | Restore + WAL replay |
| Regional disaster | <30 min | Cross-region restore |

---

## Definición de Terminado (DoD)

### PostgreSQL StatefulSet
- [ ] StatefulSet creado y funcional
- [ ] PVC de 100Gi configurado y bound
- [ ] Service expuesto correctamente
- [ ] Health checks funcionando
- [ ] Secrets configurados

### Sistema de Migraciones
- [ ] Knex.js configurado
- [ ] Ejemplos de migraciones creadas
- [ ] Scripts npm funcionando (migrate:latest, migrate:rollback)
- [ ] Init container ejecutando migraciones automáticamente
- [ ] Migraciones testeadas en staging

### Backups Automáticos
- [ ] CronJob de backups configurado
- [ ] Backups ejecutando diariamente
- [ ] PVC de backups configurado
- [ ] Retención de 30 días implementada
- [ ] Logs de backups accesibles

### Disaster Recovery
- [ ] Script de restore documentado y testeado
- [ ] WAL archiving configurado (opcional)
- [ ] DR drill ejecutado exitosamente
- [ ] RTO <5min validado
- [ ] RPO <1min validado (con WAL)

### Monitoring
- [ ] Script de verificación de backups
- [ ] Alertas configuradas para fallos
- [ ] Dashboards de métricas de DB

### Documentación
- [ ] Runbook de migraciones
- [ ] Runbook de disaster recovery
- [ ] Troubleshooting guide
- [ ] DR drill checklist

---

## Dependencias

### Depende de (Bloqueantes)
- **US-007-01**: Kubernetes Cluster Setup - requiere cluster funcional
- **Backend Migrations**: Schema de base de datos definido

### Bloquea a (Posteriores)
- **Deployment a Producción**: No se puede deployar sin backups
- **US-007-04**: CI/CD Pipeline - migraciones deben estar automatizadas

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Migración falla en producción | Media | Crítico | Testing en staging, backup antes de migrar, rollback plan |
| Backup falla silenciosamente | Baja | Crítico | Monitoring diario, alertas, verificación automática |
| Restore toma >5 minutos | Media | Alto | Optimizar tamaño de backups, WAL archiving, práctica regular |
| Pérdida de datos entre backups | Baja | Crítico | WAL archiving para RPO <1min |
| Storage lleno de backups | Media | Medio | Cleanup automático, monitoring de espacio |

---

## Estimación Detallada

### Desglose de Tareas (12 SP = 2.5 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| StatefulSet y Service de PostgreSQL | 3h | DevOps Engineer |
| Configuración de Knex.js | 2h | Backend Dev |
| Crear migraciones iniciales | 3h | Backend Dev |
| Init container para migraciones | 2h | DevOps Engineer |
| CronJob de backups automáticos | 3h | DevOps Engineer |
| Script de restore | 2h | DevOps Engineer |
| WAL archiving configuration | 3h | DevOps Engineer |
| Testing de disaster recovery | 4h | DevOps + DBA |
| Scripts de verificación y monitoring | 2h | DevOps Engineer |
| Documentación completa | 3h | DevOps Engineer |
| **TOTAL** | **27h** | **~2.5 días** |

---

## Progreso

### Estado Actual: ❌ PENDIENTE

**StatefulSet**: 0%
- [ ] Manifest creado
- [ ] Deployed a Kubernetes
- [ ] Health checks funcionando

**Migraciones**: 0%
- [ ] Knex.js configurado
- [ ] Migraciones iniciales
- [ ] Init container

**Backups**: 0%
- [ ] CronJob configurado
- [ ] Testing exitoso
- [ ] Retención configurada

**Disaster Recovery**: 0%
- [ ] Restore script
- [ ] DR drill
- [ ] Documentación

---

## Tags

#database #postgresql #migrations #backup #disaster-recovery #statefulset #knex #automation #pending

---

## Referencias

- [PostgreSQL Official Documentation](https://www.postgresql.org/docs/16/)
- [Knex.js Migrations](https://knexjs.org/guide/migrations.html)
- [Kubernetes StatefulSets](https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/)
- [PostgreSQL Backup Best Practices](https://www.postgresql.org/docs/16/backup.html)
- [Point-in-Time Recovery](https://www.postgresql.org/docs/16/continuous-archiving.html)
- [DEPLOYMENT-GUIDE.md](../../../DEPLOYMENT-GUIDE.md)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: DevOps Lead + DBA - Equipo GAMILIT
**Revisado por**: Tech Lead, Backend Lead
**Estado**: Pendiente de inicio en Sprint 9
