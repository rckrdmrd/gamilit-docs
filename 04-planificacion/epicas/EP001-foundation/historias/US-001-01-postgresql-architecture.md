# US-001-01: PostgreSQL Architecture Setup

**Story ID:** US-001-01
**Epic:** EP001 - Foundation and Architecture
**Story Points:** 13 SP
**Priority:** CRITICAL
**Status:** Todo
**Assignee:** Backend Developer
**Sprint:** Sprint 1 (Days 1-2)
**Created:** 2025-10-28

---

## Historia de Usuario

**Como** desarrollador de plataforma
**Quiero** una base de datos PostgreSQL con un diseño de esquema completo y seguro
**Para** almacenar y recuperar todos los datos de la plataforma con estructura adecuada, seguridad multi-tenant y escalabilidad

---

## Valor de Negocio

Esta historia establece la fundación de datos para toda la Plataforma Gamilit. Un diseño de base de datos robusto y escalable es crítico porque:
- Permite el aislamiento seguro de datos entre organizaciones (multi-tenancy)
- Facilita el crecimiento futuro con un esquema extensible y bien estructurado
- Garantiza la integridad de datos con constraints y políticas de seguridad a nivel de fila (RLS)
- Reduce significativamente el riesgo de violaciones de seguridad mediante políticas de acceso granulares

---

## Description

Set up PostgreSQL 15+ database server with complete schema design including users, organizations, modules, lessons, and gamification tables. Implement row-level security (RLS) policies for multi-tenant architecture and create a migration system for schema version control.

This story establishes the data foundation for the entire Gamilit Platform. The database schema must support multi-tenancy, scalability, and future feature extensions.

---

## Criterios de Aceptación

### Instalación y Configuración
- [ ] **Dado que** necesito configurar el entorno de base de datos, **cuando** instalo PostgreSQL 15+, **entonces** la base de datos debe estar accesible en localhost:5432 con el usuario "gamilit_admin" y la base de datos "gamilit_platform" creada

### Diseño de Esquema
- [ ] **Dado que** necesito almacenar usuarios, **cuando** creo la tabla users, **entonces** debe incluir campos para UUID, email único, username único, password_hash, role, profile JSONB, y timestamps de auditoría

- [ ] **Dado que** necesito soportar multi-tenancy, **cuando** creo la tabla organizations, **entonces** debe incluir id UUID, name, slug único, settings JSONB, y timestamps

- [ ] **Dado que** necesito organizar contenido educativo, **cuando** creo las tablas modules y lessons, **entonces** deben tener relaciones correctas con foreign keys, campos de metadata, y orden secuencial para lessons

- [ ] **Dado que** necesito rastrear progreso de usuarios, **cuando** creo la tabla user_progress, **entonces** debe tener constraint único en (user_id, lesson_id) y campos para status, score, y completed_at

- [ ] **Dado que** necesito implementar gamificación, **cuando** creo la tabla gamification_points, **entonces** debe incluir campos para points, level, badges JSONB, y achievements JSONB

### Seguridad Row-Level (RLS)
- [ ] **Dado que** necesito aislar datos entre organizaciones, **cuando** habilito RLS en todas las tablas, **entonces** las políticas deben garantizar que los usuarios solo vean sus propios datos y los admins de organización vean datos de su organización

- [ ] **Dado que** tengo políticas RLS configuradas, **cuando** pruebo con diferentes roles (student, teacher, admin), **entonces** cada rol debe ver únicamente los datos permitidos por las políticas sin excepciones

### Índices de Rendimiento
- [ ] **Dado que** necesito consultas rápidas, **cuando** creo índices en columnas frecuentemente consultadas (users.email, users.username, organizations.slug, modules.organization_id, lessons.module_id, user_progress.user_id), **entonces** las consultas deben ejecutarse en menos de 100ms con datos de prueba

### Sistema de Migraciones
- [ ] **Dado que** necesito control de versiones del esquema, **cuando** configuro el sistema de migraciones (Knex.js o TypeORM), **entonces** debo poder ejecutar migrate:up, migrate:down, migrate:latest, y migrate:rollback sin errores

- [ ] **Dado que** tengo migraciones configuradas, **cuando** ejecuto seed scripts, **entonces** debe poblar la base de datos con datos de desarrollo (5 usuarios, 2 organizaciones, 3 módulos, 5 lecciones por módulo) en menos de 5 segundos

## Notas Técnicas

### Schema Design - Core Tables

#### Users Table
```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email VARCHAR(255) UNIQUE NOT NULL,
  username VARCHAR(100) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role VARCHAR(50) NOT NULL DEFAULT 'student',
  profile JSONB,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### Organizations Table
```sql
CREATE TABLE organizations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(255) NOT NULL,
  slug VARCHAR(100) UNIQUE NOT NULL,
  settings JSONB,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### Modules Table
```sql
CREATE TABLE modules (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  organization_id UUID REFERENCES organizations(id) ON DELETE CASCADE,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  status VARCHAR(50) DEFAULT 'draft',
  metadata JSONB,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### Lessons Table
```sql
CREATE TABLE lessons (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  module_id UUID REFERENCES modules(id) ON DELETE CASCADE,
  title VARCHAR(255) NOT NULL,
  content TEXT,
  order_index INTEGER NOT NULL,
  duration_minutes INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### User Progress Table
```sql
CREATE TABLE user_progress (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  lesson_id UUID REFERENCES lessons(id) ON DELETE CASCADE,
  status VARCHAR(50) DEFAULT 'not_started',
  score INTEGER,
  completed_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, lesson_id)
);
```

#### Gamification Points Table
```sql
CREATE TABLE gamification_points (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  points INTEGER DEFAULT 0,
  level INTEGER DEFAULT 1,
  badges JSONB DEFAULT '[]',
  achievements JSONB DEFAULT '[]',
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Row-Level Security (RLS) Políticas

Ejemplo de política RLS para aislamiento multi-tenant:

```sql
-- Enable RLS on organizations table
ALTER TABLE organizations ENABLE ROW LEVEL SECURITY;

-- Policy: Users can only see their own organization
CREATE POLICY org_isolation_policy ON organizations
  FOR SELECT
  USING (
    id IN (
      SELECT organization_id
      FROM user_organizations
      WHERE user_id = current_user_id()
    )
  );

-- Policy: Organization admins can update their organization
CREATE POLICY org_admin_update_policy ON organizations
  FOR UPDATE
  USING (
    id IN (
      SELECT organization_id
      FROM user_organizations
      WHERE user_id = current_user_id()
      AND role = 'admin'
    )
  );
```

### Índices de Performance

```sql
-- Login and authentication
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);

-- Organization routing
CREATE INDEX idx_organizations_slug ON organizations(slug);

-- Module queries
CREATE INDEX idx_modules_org_id ON modules(organization_id);
CREATE INDEX idx_modules_status ON modules(status);

-- Lesson queries and ordering
CREATE INDEX idx_lessons_module_id ON lessons(module_id);
CREATE INDEX idx_lessons_order ON lessons(module_id, order_index);

-- User progress tracking
CREATE INDEX idx_progress_user_lesson ON user_progress(user_id, lesson_id);
CREATE INDEX idx_progress_status ON user_progress(status);

-- Gamification queries
CREATE INDEX idx_gamification_user ON gamification_points(user_id);
CREATE INDEX idx_gamification_level ON gamification_points(level);
```

### Sistema de Migraciones

Configuración con Knex.js:

```javascript
// knexfile.js
module.exports = {
  development: {
    client: 'postgresql',
    connection: {
      host: process.env.DB_HOST || 'localhost',
      port: process.env.DB_PORT || 5432,
      database: process.env.DB_NAME || 'gamilit_platform',
      user: process.env.DB_USER || 'gamilit_admin',
      password: process.env.DB_PASSWORD
    },
    migrations: {
      directory: './migrations',
      tableName: 'knex_migrations'
    },
    seeds: {
      directory: './seeds'
    }
  }
};
```

Comandos de migración:
```bash
# Apply all pending migrations
npm run migrate:latest

# Rollback last batch
npm run migrate:rollback

# Create new migration
npm run migrate:make create_users_table
```

---

## Mockups/Diseños

No aplica para esta historia (solo base de datos).

---

## Technical Details

### Technology Stack
- **Database:** PostgreSQL 15+
- **Port:** 5432 (default)
- **Schema:** public (with RLS policies)
- **Migration Tool:** Knex.js or TypeORM migrations
- **Connection Pool:** Max 20 connections

### Environment Variables
```bash
DATABASE_URL=postgresql://gamilit_admin:password@localhost:5432/gamilit_platform
DB_HOST=localhost
DB_PORT=5432
DB_NAME=gamilit_platform
DB_USER=gamilit_admin
DB_PASSWORD=secure_password_here
```

### Database Paths
- **Installation:** System-dependent (apt/brew/installer)
- **Data Directory:** `/var/lib/postgresql/data` (Linux) or `/usr/local/var/postgres` (Mac)
- **Configuration:** `postgresql.conf`, `pg_hba.conf`

---

## Dependencias

- **Depende de**: Ninguna (historia fundacional)
- **Bloquea a**:
  - US-001-03: Node.js Backend API (necesita base de datos para conectarse)
  - US-001-04: Database Configuration (necesita esquema)
  - US-001-05: Development Environment (necesita base de datos para Docker)

### Dependencias Externas
- PostgreSQL 15+ installation package
- Database migration tool (Knex.js or TypeORM)
- Node.js 20+ (para ejecutar migraciones)

---

## Testing Requirements

### Unit Tests
- [ ] Migration up/down tests
- [ ] Seed data tests
- [ ] Schema validation tests

### Integration Tests
- [ ] Database connection test
- [ ] CRUD operations test for each table
- [ ] RLS policy enforcement tests
- [ ] Foreign key constraint tests
- [ ] Index performance tests

### Performance Tests
- [ ] Query performance with indexes
- [ ] Bulk insert performance (1000+ records)
- [ ] Connection pool stress test

### Test Data
```javascript
// Example test: Create user and verify RLS
async function testUserRLS() {
  // Create user as admin
  const user = await createUser({ role: 'student' });

  // Verify user can only see their own data
  const ownData = await getUserData(user.id, user.id);
  expect(ownData).toBeDefined();

  // Verify user cannot see other user's data
  const otherData = await getUserData(user.id, otherUserId);
  expect(otherData).toBeNull();
}
```

---

## Tasks Breakdown

### Day 1: Setup and Schema Design (8 hours)
1. [ ] Install PostgreSQL 15+ (1 hour)
2. [ ] Create database and user (0.5 hours)
3. [ ] Design complete schema with ERD (2 hours)
4. [ ] Set up migration tool (1 hour)
5. [ ] Create initial migration files (2 hours)
6. [ ] Test migration up/down (0.5 hours)
7. [ ] Create indexes (1 hour)

### Day 2: RLS, Seed Data, and Documentation (8 hours)
1. [ ] Implement RLS policies (3 hours)
2. [ ] Test RLS with different roles (1 hour)
3. [ ] Create seed data scripts (2 hours)
4. [ ] Test seed data (0.5 hours)
5. [ ] Create schema diagram (1 hour)
6. [ ] Write documentation (0.5 hours)

**Total Estimated Hours:** 16 hours (13 SP)

---

## Estimación

- **Story Points**: 13 SP
- **Horas estimadas**: 16 horas (2 días)
- **Complejidad**: Media
- **Riesgo**: Medio

---

## Información Adicional

- **Prioridad**: CRÍTICA
- **Sprint**: Sprint 1 (Días 1-2)
- **Asignado**: Backend Developer 1
- **Estado**: Pendiente
- **Tags**: #foundation #database #postgresql #rls #multi-tenant #schema

---

## Definition of Done

- [ ] Código implementado y funcional
- [ ] Tests unitarios escritos y pasando (≥80% cobertura de migraciones)
- [ ] Tests de integración completados (CRUD en todas las tablas)
- [ ] RLS policies probadas con diferentes roles
- [ ] Code review aprobado por Tech Lead
- [ ] Documentación actualizada (README, ERD, tabla de referencia)
- [ ] Sin vulnerabilidades de seguridad (políticas RLS validadas)
- [ ] Performance validado (consultas <100ms, índices funcionando)
- [ ] Desplegado en ambiente de desarrollo
- [ ] Migraciones ejecutadas sin errores
- [ ] Seed data poblado correctamente
- [ ] Demo completado al equipo

---

## Risks and Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Schema design flaws discovered later | HIGH | Daily reviews with backend and frontend devs |
| RLS policies too complex | MEDIUM | Start simple, iterate based on security requirements |
| Migration system issues | MEDIUM | Use battle-tested tools (Knex or TypeORM) |
| Performance issues with queries | MEDIUM | Create indexes early, test with realistic data volumes |

---

## Documentation Deliverables

### 1. Schema Diagram (ERD)
- Visual representation of all tables and relationships
- Tool: dbdiagram.io or draw.io
- Location: `/docs/04-planificacion/epicas/EP001-foundation/documentacion/database-schema.png`

### 2. Table Reference
- Detailed description of each table
- Column definitions and constraints
- Location: `/docs/04-planificacion/epicas/EP001-foundation/documentacion/database-tables.md`

### 3. RLS Policy Documentation
- Policy definitions for each table
- Security model explanation
- Location: `/docs/04-planificacion/epicas/EP001-foundation/documentacion/rls-policies.md`

### 4. Migration Guide
- How to create new migrations
- How to run migrations
- Rollback procedures
- Location: Backend project `/README.md` section

---

## Success Metrics

- [ ] Database accessible within 2 seconds
- [ ] All queries using indexes execute < 100ms
- [ ] RLS policies prevent unauthorized access 100% of time
- [ ] Migration up/down completes without errors
- [ ] Seed data populates database in < 5 seconds

---

## Progreso

- [ ] Análisis completado (0%)
- [ ] Desarrollo iniciado (0%)
- [ ] Tests escritos (0%)
- [ ] Code review (0%)
- [ ] Documentación (0%)
- [ ] Validación QA (0%)
- [ ] Desplegado (0%)

---

## Comentarios

### Notas de Implementación
- Usar UUID para todas las claves primarias (mejor para sistemas distribuidos)
- Columnas JSONB para almacenamiento flexible de metadata
- Timestamps para auditoría
- Cascade deletes para mantener integridad referencial
- Considerar particionamiento para tablas grandes en el futuro

### Decisiones Técnicas
- Elegir entre Knex.js y TypeORM para migraciones (recomendación: Knex.js por simplicidad inicial)
- RLS policies deben ser lo suficientemente estrictas pero no bloquear operaciones legítimas
- Considerar índices parciales para optimizar consultas específicas

---

## Related Documents

- [EPIC-001 README](../README.md)
- [Features List](../features.md)
- [Kanban Board](../tablero-kanban.md)

---

## Change Log

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2025-10-28 | Backend Developer | Initial story created |

---

**Story Owner:** Backend Developer
**Reviewer:** Tech Lead
**Status:** Ready for Sprint 1
