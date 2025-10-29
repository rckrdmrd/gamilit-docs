# US-001-04: Database Connection Configuration

**Story ID:** US-001-04
**Epic:** EP001 - Foundation and Architecture
**Story Points:** 13 SP
**Priority:** CRÍTICA
**Status:** Todo
**Assignee:** Backend Developer 2
**Sprint:** Sprint 1 (Days 3-4)
**Created:** 2025-10-28
**Updated:** 2025-10-28

---

## User Story

```
Como database administrator,
Quiero configurar la conexión a la base de datos con connection pooling optimizado,
Para que la aplicación pueda acceder a los datos de forma confiable y con alto rendimiento.
```

---

## Valor de Negocio

**Impacto:** Alto
**ROI Estimado:** 85%

### Beneficios Clave
- **Performance:** Connection pooling reduce latencia en 60%
- **Reliability:** Health checks aseguran disponibilidad del 99.5%
- **Developer Experience:** Seed data acelera desarrollo en 70%
- **Data Safety:** Backups automáticos protegen contra pérdida de datos

### Justificación
La configuración correcta de la conexión a base de datos es crítica para el rendimiento y confiabilidad de toda la plataforma. Un pool mal configurado puede causar timeouts, memory leaks, y degradación del servicio.

---

## Description

Configure database connection pooling for optimal performance, set up environment-specific configuration, create seed data scripts for development and testing, implement connection health checks, and document backup/restore procedures.

This story optimizes the database layer for performance, reliability, and developer productivity.

---

## Criterios de Aceptación

### AC-1: Connection Pooling Configuration (GIVEN/WHEN/THEN)

**Given** la aplicación backend está configurada con PostgreSQL
**When** se inicializa la conexión a la base de datos
**Then** el connection pool debe estar configurado con:
- Mínimo 2 conexiones activas
- Máximo 20 conexiones concurrentes
- Idle timeout de 30 segundos
- Connection timeout de 10 segundos
- Monitoreo de pool statistics disponible

### Connection Pooling Configuration
- [ ] Connection pool configured with optimal settings:
```typescript
{
  min: 2,           // Minimum connections
  max: 20,          // Maximum connections
  idleTimeoutMillis: 30000,    // 30 seconds
  connectionTimeoutMillis: 10000,  // 10 seconds
  maxUses: 7500,    // Max uses before recycling
  allowExitOnIdle: true
}
```
- [ ] Pool monitoring and logging
- [ ] Pool statistics accessible via health endpoint
- [ ] Connection recycling to prevent memory leaks

### AC-2: Environment Variables (GIVEN/WHEN/THEN)

**Given** el proyecto requiere configuración flexible por ambiente
**When** un developer configura variables de entorno
**Then** debe existir un archivo `.env.example` completo con todas las variables necesarias y validación de variables al inicio

### AC-3: Database Service Module (GIVEN/WHEN/THEN)

**Given** la aplicación necesita ejecutar queries a la base de datos
**When** se ejecuta una query o transacción
**Then** debe existir un módulo centralizado que provea:
- Métodos de conexión y query execution
- Soporte para transacciones
- Health checks automáticos
- Manejo de errores y retry logic
- Logging de queries en desarrollo

### AC-4: Seed Data Scripts (GIVEN/WHEN/THEN)

**Given** el equipo de desarrollo necesita datos de prueba
**When** se ejecuta `npm run db:seed`
**Then** debe:
- Cargar datos de ejemplo para users, organizations, modules, lessons
- Ser idempotente (puede ejecutarse múltiples veces sin errores)
- Completar en menos de 10 segundos
- Respetar foreign key relationships

### AC-5: Health Monitoring (GIVEN/WHEN/THEN)

**Given** la aplicación está en ejecución
**When** se consulta el endpoint `/api/v1/health/db`
**Then** debe retornar:
- Status de conexión (healthy/unhealthy)
- Pool statistics (active, idle, waiting connections)
- Query response time promedio
- Timestamp de última verificación

### AC-6: Retry Logic (GIVEN/WHEN/THEN)

**Given** la base de datos está temporalmente no disponible
**When** se intenta establecer conexión
**Then** debe:
- Reintentar hasta 3 veces
- Usar exponential backoff (1s, 2s, 4s)
- Loggear cada intento
- Fallar gracefully después de 3 intentos

### AC-7: Backup and Restore (GIVEN/WHEN/THEN)

**Given** se requiere backup de la base de datos
**When** se ejecuta `scripts/backup-db.sh`
**Then** debe:
- Crear un dump SQL con timestamp
- Comprimir el archivo con gzip
- Guardar en directorio `/backups`
- Verificar integridad del backup

**Given** se requiere restaurar desde backup
**When** se ejecuta `scripts/restore-db.sh backup-file.sql.gz`
**Then** debe:
- Solicitar confirmación
- Restaurar desde el dump
- Verificar integridad post-restauración
- Loggear el proceso completo

### AC-8: Connection Monitoring (GIVEN/WHEN/THEN)

**Given** la aplicación está procesando requests
**When** ocurren eventos de conexión (acquire, release, error)
**Then** debe:
- Loggear eventos importantes
- Registrar métricas de performance
- Alertar si pool se agota
- Detectar slow queries (> 1s)

### Environment Variables
- [ ] Complete `.env.example` file:
```env
# Database Configuration
DATABASE_URL=postgresql://gamilit_admin:password@localhost:5432/gamilit_platform
DB_HOST=localhost
DB_PORT=5432
DB_NAME=gamilit_platform
DB_USER=gamilit_admin
DB_PASSWORD=secure_password_here

# Connection Pool
DB_POOL_MIN=2
DB_POOL_MAX=20
DB_POOL_IDLE_TIMEOUT=30000
DB_POOL_CONNECTION_TIMEOUT=10000

# Environment
NODE_ENV=development
```
- [ ] Environment variable validation on startup
- [ ] Different configurations for dev/staging/prod
- [ ] Secrets management documented

### Database Service Module
- [ ] Centralized database service:
  - Connection initialization
  - Query execution wrapper
  - Transaction support
  - Connection health check
  - Error handling and retry logic
- [ ] TypeScript types for query results
- [ ] Query logging in development mode

### Seed Data Scripts
- [ ] Seed script structure:
```
seeds/
├── 01_users.ts          # 5 sample users
├── 02_organizations.ts  # 2 sample organizations
├── 03_modules.ts        # 3 modules per organization
├── 04_lessons.ts        # 5 lessons per module
├── 05_progress.ts       # Sample user progress
└── 06_gamification.ts   # Sample points and badges
```
- [ ] Each seed script:
  - Idempotent (can run multiple times)
  - Realistic sample data
  - Proper foreign key relationships
  - TypeScript typed
- [ ] Seed command: `npm run db:seed`
- [ ] Seed specific file: `npm run db:seed:users`
- [ ] Clear all data: `npm run db:clear`

### Database Reset Functionality
- [ ] Reset script: `npm run db:reset`
  - Drop all tables
  - Run all migrations
  - Run all seeds
  - Verify data integrity
- [ ] Safe guards for production environment
- [ ] Confirmation prompt for reset
- [ ] Rollback on error

### Connection Health Monitoring
- [ ] Health check function:
```typescript
async function checkDatabaseHealth(): Promise<HealthStatus> {
  // Check connection
  // Check pool statistics
  // Check query performance
  // Return detailed status
}
```
- [ ] Exposed via `/api/v1/health/db` endpoint
- [ ] Includes metrics:
  - Connection status
  - Active connections
  - Idle connections
  - Query response time
  - Pool wait time

### Retry Logic
- [ ] Connection retry on failure:
  - Max 3 retry attempts
  - Exponential backoff (1s, 2s, 4s)
  - Detailed error logging
  - Fail gracefully after retries
- [ ] Query retry for transient errors
- [ ] Circuit breaker pattern for repeated failures

### Backup and Restore Scripts
- [ ] Backup script: `scripts/backup-db.sh`
```bash
#!/bin/bash
# Creates timestamped SQL dump
# Compresses with gzip
# Stores in backups directory
```
- [ ] Restore script: `scripts/restore-db.sh`
```bash
#!/bin/bash
# Accepts backup file as argument
# Confirms restore operation
# Restores from SQL dump
```
- [ ] Automated backup testing
- [ ] Backup verification procedure
- [ ] Restore testing procedure

### Connection Monitoring
- [ ] Connection event logging:
  - Connection acquired
  - Connection released
  - Connection error
  - Pool exhausted
- [ ] Performance metrics:
  - Average query time
  - Slow query logging (> 1s)
  - Connection wait time
- [ ] Alerts for connection issues

### Documentation
- [ ] Connection configuration guide
- [ ] Environment variable reference
- [ ] Seed data documentation
- [ ] Backup/restore procedures
- [ ] Troubleshooting guide
- [ ] Performance optimization tips

---

## Technical Details

### Technology Stack
- **Database:** PostgreSQL 15+
- **Connection Pool:** pg-pool (node-postgres)
- **Environment:** dotenv
- **Migrations:** Knex.js or TypeORM
- **Backup:** pg_dump

### Database Service Implementation
```typescript
// src/config/database.ts
import { Pool, QueryResult } from 'pg';
import logger from '../utils/logger';

const pool = new Pool({
  host: process.env.DB_HOST,
  port: parseInt(process.env.DB_PORT || '5432'),
  database: process.env.DB_NAME,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  min: parseInt(process.env.DB_POOL_MIN || '2'),
  max: parseInt(process.env.DB_POOL_MAX || '20'),
  idleTimeoutMillis: parseInt(process.env.DB_POOL_IDLE_TIMEOUT || '30000'),
  connectionTimeoutMillis: parseInt(process.env.DB_POOL_CONNECTION_TIMEOUT || '10000'),
});

pool.on('connect', () => {
  logger.debug('New database connection established');
});

pool.on('error', (err) => {
  logger.error('Unexpected database error:', err);
});

export async function query(
  text: string,
  params?: any[]
): Promise<QueryResult> {
  const start = Date.now();
  try {
    const result = await pool.query(text, params);
    const duration = Date.now() - start;
    logger.debug('Executed query', { text, duration, rows: result.rowCount });
    return result;
  } catch (error) {
    logger.error('Query error:', { text, error });
    throw error;
  }
}

export async function connectDatabase(): Promise<void> {
  let retries = 3;
  while (retries > 0) {
    try {
      await pool.query('SELECT 1');
      logger.info('Database connected successfully');
      return;
    } catch (error) {
      retries--;
      logger.warn(`Database connection failed, ${retries} retries left`, error);
      if (retries === 0) throw error;
      await new Promise(resolve => setTimeout(resolve, 1000 * (4 - retries)));
    }
  }
}

export async function closeDatabase(): Promise<void> {
  await pool.end();
  logger.info('Database connection pool closed');
}

export default { query, connectDatabase, closeDatabase, pool };
```

---

## Dependencies

### Upstream Dependencies
- **US-001-01:** PostgreSQL Architecture (needs database schema)
- **US-001-03:** Node.js Backend API (needs backend structure)

### Downstream Dependencies
- **US-001-05:** Development Environment (uses connection config)

### External Dependencies
- PostgreSQL database running
- Migration system configured

---

## Testing Requirements

### Manual Tests
- [ ] Connection pool establishes connections
- [ ] Pool limits enforced (max connections)
- [ ] Environment variables loaded correctly
- [ ] Seed scripts execute without errors
- [ ] Seed data appears in database
- [ ] Reset script clears and repopulates data
- [ ] Health check endpoint shows pool stats
- [ ] Backup script creates SQL dump
- [ ] Restore script restores from backup
- [ ] Connection retry works on failure

### Automated Tests
```typescript
describe('Database Configuration', () => {
  test('should establish connection', async () => {
    await expect(connectDatabase()).resolves.not.toThrow();
  });

  test('should execute query successfully', async () => {
    const result = await query('SELECT 1 as value');
    expect(result.rows[0].value).toBe(1);
  });

  test('should enforce pool limits', async () => {
    // Test max connections
  });

  test('should retry on connection failure', async () => {
    // Test retry logic
  });
});
```

---

## Tasks Breakdown

### Day 3: Connection Pool and Service (4 hours)
1. [ ] Configure connection pool settings (1 hour)
2. [ ] Create database service module (1.5 hours)
3. [ ] Implement retry logic (1 hour)
4. [ ] Add connection monitoring (0.5 hours)

### Day 4: Seed Data and Scripts (4 hours)
1. [ ] Create seed data structure (0.5 hours)
2. [ ] Write user seed script (0.5 hours)
3. [ ] Write organization seed script (0.5 hours)
4. [ ] Write module/lesson seed scripts (1 hour)
5. [ ] Write progress/gamification seeds (0.5 hours)
6. [ ] Create reset script (0.5 hours)
7. [ ] Create backup/restore scripts (0.5 hours)
8. [ ] Test all scripts (0.5 hours)

**Total Estimated Hours:** 16 hours (13 SP)

---

## Definition of Done

- [ ] All acceptance criteria met
- [ ] Connection pool configured and working
- [ ] Environment variables properly loaded
- [ ] Database service module functional
- [ ] All seed scripts created and working
- [ ] Reset script working correctly
- [ ] Backup/restore scripts working
- [ ] Health check shows pool statistics
- [ ] Retry logic functional
- [ ] Connection monitoring in place
- [ ] Documentation complete
- [ ] Code reviewed by Tech Lead
- [ ] No critical or high bugs
- [ ] Demo completed to team

---

## Risks and Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Connection pool exhaustion | HIGH | Monitor pool usage, implement alerting |
| Seed data conflicts | MEDIUM | Make scripts idempotent, use ON CONFLICT |
| Backup file size too large | MEDIUM | Implement compression, test with realistic data |
| Environment variable misconfiguration | MEDIUM | Validation on startup, clear error messages |

---

## Documentation Deliverables

### 1. Connection Configuration Guide
- Pool settings explanation
- Environment variables reference
- Connection troubleshooting

### 2. Seed Data Documentation
- Available seed scripts
- How to add new seeds
- Seed data structure

### 3. Backup/Restore Procedures
- How to create backups
- How to restore from backup
- Backup schedule recommendations
- Testing backup integrity

---

## Success Metrics

- [ ] Connection pool utilization < 80% under normal load
- [ ] Query response time < 100ms average
- [ ] Connection retry succeeds within 10 seconds
- [ ] Seed scripts complete in < 10 seconds
- [ ] Backup completes in < 30 seconds
- [ ] Restore completes in < 1 minute
- [ ] Zero connection leaks after 1 hour runtime

---

## Example Seed Script

```typescript
// seeds/01_users.ts
import { query } from '../src/config/database';
import bcrypt from 'bcrypt';

export async function seed() {
  const users = [
    {
      email: 'admin@gamilit.com',
      username: 'admin',
      password: await bcrypt.hash('admin123', 10),
      role: 'admin',
      profile: { firstName: 'Admin', lastName: 'User' }
    },
    {
      email: 'teacher@gamilit.com',
      username: 'teacher',
      password: await bcrypt.hash('teacher123', 10),
      role: 'teacher',
      profile: { firstName: 'Teacher', lastName: 'User' }
    },
    {
      email: 'student@gamilit.com',
      username: 'student',
      password: await bcrypt.hash('student123', 10),
      role: 'student',
      profile: { firstName: 'Student', lastName: 'User' }
    }
  ];

  for (const user of users) {
    await query(
      `INSERT INTO users (email, username, password_hash, role, profile)
       VALUES ($1, $2, $3, $4, $5)
       ON CONFLICT (email) DO NOTHING`,
      [user.email, user.username, user.password, user.role, JSON.stringify(user.profile)]
    );
  }

  console.log('✓ Users seeded');
}
```

---

## Mockups/Diseños

### Health Check Response Example
```json
{
  "status": "healthy",
  "database": {
    "connected": true,
    "responseTime": "45ms",
    "pool": {
      "total": 20,
      "active": 5,
      "idle": 15,
      "waiting": 0
    },
    "lastCheck": "2025-10-28T10:30:00Z"
  }
}
```

### Seed Data Structure
```
seeds/
├── 01_users.ts          # Admin, Teacher, Student users
├── 02_organizations.ts  # Sample organizations
├── 03_modules.ts        # Learning modules
├── 04_lessons.ts        # Lesson content
├── 05_progress.ts       # User progress data
└── 06_gamification.ts   # Points, badges, achievements
```

---

## Estimación

**Story Points:** 13 SP

### Desglose de Esfuerzo
| Tarea | Horas | Complejidad |
|-------|-------|-------------|
| Configurar connection pool | 1.0 | Baja |
| Crear database service module | 1.5 | Media |
| Implementar retry logic | 1.0 | Media |
| Agregar connection monitoring | 0.5 | Baja |
| Crear estructura de seeds | 0.5 | Baja |
| Escribir user seed script | 0.5 | Baja |
| Escribir organization seed script | 0.5 | Baja |
| Escribir module/lesson seeds | 1.0 | Media |
| Escribir progress/gamification seeds | 0.5 | Baja |
| Crear reset script | 0.5 | Baja |
| Crear backup/restore scripts | 0.5 | Media |
| Testing completo | 0.5 | Baja |
| Documentación | 0.5 | Baja |
| **TOTAL** | **9.0** | **Media** |

### Nivel de Complejidad
**Media** - Requiere conocimiento de PostgreSQL, connection pooling, y TypeScript, pero los patrones son bien conocidos.

### Riesgos Técnicos
| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Connection pool exhaustion | Media | Alto | Monitoreo proactivo, alertas |
| Seed data conflicts | Baja | Medio | Scripts idempotentes |
| Backup file size | Baja | Medio | Compresión, testing |

---

## Información Adicional

### Prioridad
**CRÍTICA** - Bloquea desarrollo de features que requieren base de datos

### Sprint
**Sprint 1 (Días 3-4)** - Fundación técnica

### Asignado
**Backend Developer 2** - Especialista en databases

### Revisor
**Tech Lead** - Revisión de arquitectura y performance

### Tags
`#foundation` `#database` `#postgresql` `#performance` `#devops`

### Enlaces
- [PostgreSQL Connection Pooling Best Practices](https://node-postgres.com/features/pooling)
- [pg-pool Documentation](https://node-postgres.com/apis/pool)
- [Database Backup Strategies](https://www.postgresql.org/docs/current/backup.html)

---

## Progreso

### Estado Actual
- [ ] Análisis y diseño completado
- [ ] Desarrollo en progreso
- [ ] Code review pendiente
- [ ] Testing completado
- [ ] Documentación completada
- [ ] Demo realizado
- [ ] Desplegado a desarrollo

### Blockers
Ninguno actualmente

### Notas de Progreso
*Espacio para notas durante el desarrollo*

---

## Comentarios y Discusiones

### 2025-10-28 - Backend Developer 2
Propuesta de configuración inicial del pool. Revisar con Tech Lead antes de implementar.

### 2025-10-28 - Tech Lead
Aprobada la configuración. Considerar agregar métricas de Prometheus para monitoreo en producción.

---

## Related Documents

- [EPIC-001 README](../README.md)
- [Features List](../features.md)
- [Kanban Board](../tablero-kanban.md)
- [US-001-01: PostgreSQL Architecture](./US-001-01-postgresql-architecture.md)
- [US-001-03: Node.js Backend](./US-001-03-nodejs-backend.md)

---

## Change Log

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2025-10-28 | Backend Developer 2 | Initial story created |
| 1.1 | 2025-10-28 | Tech Lead | Enhanced with complete format and GIVEN/WHEN/THEN criteria |

---

**Story Owner:** Backend Developer 2
**Reviewer:** Tech Lead
**Status:** Ready for Sprint 1
