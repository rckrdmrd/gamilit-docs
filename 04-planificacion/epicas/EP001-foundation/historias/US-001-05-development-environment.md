# US-001-05: Development Environment with Docker

**Story ID:** US-001-05
**Epic:** EP001 - Foundation and Architecture
**Story Points:** 13 SP
**Priority:** Alta
**Status:** Todo
**Assignee:** DevOps Engineer
**Sprint:** Sprint 2 (Days 6-7)
**Created:** 2025-10-28
**Updated:** 2025-10-28

---

## User Story

```
Como developer,
Quiero un entorno de desarrollo basado en Docker,
Para que pueda configurar y ejecutar toda la plataforma localmente con un solo comando.
```

---

## Valor de Negocio

**Impacto:** Muy Alto
**ROI Estimado:** 90%

### Beneficios Clave
- **Developer Onboarding:** Reducir tiempo de setup de 4 horas a 15 minutos (93%)
- **Consistency:** Eliminar problemas de "works on my machine"
- **Productivity:** Hot reload permite desarrollo 40% más rápido
- **Cost Savings:** Reducir tiempo perdido en configuración en 80%

### Justificación
Un entorno de desarrollo dockerizado es esencial para escalar el equipo. Nuevos developers pueden ser productivos en minutos en lugar de días. Además, elimina problemas de compatibilidad entre diferentes sistemas operativos.

---

## Description

Create a Docker Compose configuration that orchestrates database, backend, and frontend containers for local development. Configure volume management for data persistence, set up inter-container networking, and provide comprehensive documentation for setup and troubleshooting.

This story enables consistent development environments across all team members and platforms.

---

## Criterios de Aceptación

### AC-1: Docker Compose Configuration (GIVEN/WHEN/THEN)

**Given** un developer clona el repositorio
**When** ejecuta `docker-compose up -d`
**Then** debe:
- Iniciar database, backend, y frontend containers
- Configurar networking entre servicios
- Persistir datos en volumes
- Completar en menos de 60 segundos

### AC-2: Service Health (GIVEN/WHEN/THEN)

**Given** los containers están ejecutándose
**When** se verifica el estado con `docker-compose ps`
**Then** todos los servicios deben mostrar estado "healthy" y puertos correctos

### AC-3: Hot Reload (GIVEN/WHEN/THEN)

**Given** la aplicación está corriendo en containers
**When** un developer modifica código fuente
**Then** los cambios deben reflejarse automáticamente sin rebuild (< 2 segundos)

### AC-4: Data Persistence (GIVEN/WHEN/THEN)

**Given** la base de datos contiene datos
**When** se ejecuta `docker-compose down` y `docker-compose up`
**Then** todos los datos deben persistir (no se pierden)

### AC-5: Multi-Platform Support (GIVEN/WHEN/THEN)

**Given** el proyecto se clona en diferentes sistemas operativos
**When** se ejecuta el setup en Linux, macOS (Intel/M1), y Windows WSL2
**Then** debe funcionar correctamente en todas las plataformas

### AC-6: One-Command Setup (GIVEN/WHEN/THEN)

**Given** un nuevo developer necesita configurar el ambiente
**When** ejecuta `./scripts/setup-dev.sh`
**Then** debe:
- Copiar `.env.example` a `.env`
- Iniciar todos los servicios
- Ejecutar migraciones
- Seedear la base de datos
- Verificar health de servicios

### AC-7: Environment Variables (GIVEN/WHEN/THEN)

**Given** el proyecto requiere configuración
**When** se revisa el archivo `.env.example`
**Then** debe contener todas las variables necesarias con valores por defecto seguros

### AC-8: Documentation (GIVEN/WHEN/THEN)

**Given** un developer necesita ayuda con Docker
**When** consulta `docs/development-setup.md`
**Then** debe encontrar:
- Guía de instalación paso a paso
- Comandos comunes
- Troubleshooting guide
- Platform-specific notes

### Docker Compose Configuration
- [ ] `docker-compose.yml` file created in project root
- [ ] Docker Compose version 3.8 or higher
- [ ] All services properly configured
- [ ] Production-ready `docker-compose.prod.yml` (basic version)

### Service Definitions

#### Database Service
```yaml
services:
  database:
    image: postgres:15-alpine
    container_name: gamilit-db
    environment:
      POSTGRES_DB: gamilit_platform
      POSTGRES_USER: gamilit_admin
      POSTGRES_PASSWORD: ${DB_PASSWORD}
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U gamilit_admin"]
      interval: 10s
      timeout: 5s
      retries: 5
```

#### Backend Service
```yaml
  backend:
    build:
      context: ./projects/gamilit-platform-backend
      dockerfile: Dockerfile.dev
    container_name: gamilit-backend
    environment:
      NODE_ENV: development
      DATABASE_URL: postgresql://gamilit_admin:${DB_PASSWORD}@database:5432/gamilit_platform
      PORT: 3000
    ports:
      - "3000:3000"
    volumes:
      - ./projects/gamilit-platform-backend:/app
      - /app/node_modules
    depends_on:
      database:
        condition: service_healthy
    command: npm run dev
```

#### Frontend Service
```yaml
  frontend:
    build:
      context: ./projects/gamilit-platform-web
      dockerfile: Dockerfile.dev
    container_name: gamilit-frontend
    environment:
      VITE_API_URL: http://localhost:3000/api/v1
    ports:
      - "5173:5173"
    volumes:
      - ./projects/gamilit-platform-web:/app
      - /app/node_modules
    depends_on:
      - backend
    command: npm run dev
```

### Volume Management
- [ ] Named volumes for data persistence:
  - `postgres_data` - Database data
  - `backend_node_modules` - Backend dependencies
  - `frontend_node_modules` - Frontend dependencies
- [ ] Volumes persist across container restarts
- [ ] Volume backup strategy documented
- [ ] Volume cleanup command documented

### Network Configuration
- [ ] Custom bridge network: `gamilit-network`
- [ ] All services on same network
- [ ] Database only accessible to backend (not exposed to host in production)
- [ ] Frontend accessible on host port 5173
- [ ] Backend accessible on host port 3000
- [ ] Service discovery via service names

### Dockerfile Development Versions

#### Backend Dockerfile.dev
```dockerfile
FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 3000

CMD ["npm", "run", "dev"]
```

#### Frontend Dockerfile.dev
```dockerfile
FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 5173

CMD ["npm", "run", "dev"]
```

### Environment Variables
- [ ] `.env` file for local development:
```env
# Database
DB_PASSWORD=gamilit_dev_password_2025

# Backend
NODE_ENV=development
PORT=3000
FRONTEND_URL=http://localhost:5173

# Frontend
VITE_API_URL=http://localhost:3000/api/v1
VITE_APP_NAME=Gamilit Platform
```
- [ ] `.env.example` template provided
- [ ] Environment validation in containers
- [ ] Secrets not committed to git

### Docker Commands Documentation
- [ ] Start all services: `docker-compose up -d`
- [ ] Stop all services: `docker-compose down`
- [ ] View logs: `docker-compose logs -f [service]`
- [ ] Restart service: `docker-compose restart [service]`
- [ ] Rebuild containers: `docker-compose up -d --build`
- [ ] Execute command in container: `docker-compose exec [service] [command]`
- [ ] View running containers: `docker-compose ps`
- [ ] Remove volumes: `docker-compose down -v`

### Health Checks
- [ ] Database health check configured
- [ ] Backend health check endpoint
- [ ] Frontend health check (dev server running)
- [ ] Health status visible in `docker-compose ps`
- [ ] Dependent services wait for healthy status

### Hot Reload Configuration
- [ ] Backend hot reload working (ts-node-dev)
- [ ] Frontend hot reload working (Vite HMR)
- [ ] File changes detected immediately
- [ ] No need to rebuild containers for code changes
- [ ] Node modules changes require rebuild

### Development Workflow
- [ ] Initial setup script: `scripts/setup-dev.sh`
```bash
#!/bin/bash
# Copy .env.example to .env
# Pull latest images
# Build containers
# Start services
# Run migrations
# Seed database
```
- [ ] Database migration script in container
- [ ] Database seed script in container
- [ ] One-command setup for new developers

### Multi-Platform Support
- [ ] Works on Linux (Ubuntu, Debian)
- [ ] Works on macOS (Intel and Apple Silicon)
- [ ] Works on Windows (WSL2)
- [ ] Platform-specific notes documented

### Documentation
- [ ] `docs/development-setup.md` created with:
  - Prerequisites (Docker, Docker Compose)
  - Step-by-step setup guide
  - Common commands
  - Troubleshooting guide
  - Performance optimization tips
- [ ] Docker Compose architecture diagram
- [ ] Volume management guide
- [ ] Networking explanation

---

## Technical Details

### Technology Stack
- **Docker:** 20.10+
- **Docker Compose:** 3.8+
- **Base Images:**
  - PostgreSQL: postgres:15-alpine
  - Node.js: node:20-alpine

### Project Paths
- **Docker Compose:** `/home/isem/workspace/workspace-gamilit/docker-compose.yml`
- **Backend:** `/home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend`
- **Frontend:** `/home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web`

### Performance Optimization
- Use Alpine images for smaller size
- Multi-stage builds for production
- Volume mounts for development (no rebuild needed)
- Build cache optimization
- Health checks to prevent premature access

---

## Dependencies

### Upstream Dependencies
- **US-001-01:** PostgreSQL Architecture (needs database)
- **US-001-02:** React + Vite Project (needs frontend)
- **US-001-03:** Node.js Backend API (needs backend)

### Downstream Dependencies
- **US-001-06:** CI/CD Pipeline (uses Docker images)

### External Dependencies
- Docker Desktop or Docker Engine installed
- Docker Compose installed
- Sufficient disk space (5GB+)

---

## Testing Requirements

### Manual Tests
- [ ] `docker-compose up` starts all services
- [ ] Database container running and healthy
- [ ] Backend container running and accessible
- [ ] Frontend container running and accessible
- [ ] Navigate to http://localhost:5173 - frontend loads
- [ ] Navigate to http://localhost:3000/api/v1/health - backend responds
- [ ] Database accessible from backend
- [ ] Hot reload works for backend code changes
- [ ] Hot reload works for frontend code changes
- [ ] Data persists after `docker-compose down` and `up`
- [ ] `docker-compose down -v` removes all data
- [ ] Rebuild works: `docker-compose up -d --build`
- [ ] Logs viewable: `docker-compose logs -f`

### Platform-Specific Tests
- [ ] Test on Linux machine
- [ ] Test on macOS (Intel)
- [ ] Test on macOS (Apple Silicon - M1/M2)
- [ ] Test on Windows WSL2

### Performance Tests
- [ ] Container startup time < 30 seconds
- [ ] Database ready in < 10 seconds
- [ ] Backend ready in < 15 seconds
- [ ] Frontend ready in < 20 seconds
- [ ] Hot reload response < 2 seconds

---

## Tasks Breakdown

### Day 5: Docker Compose and Database (4 hours)
1. [ ] Create docker-compose.yml structure (1 hour)
2. [ ] Configure database service (1 hour)
3. [ ] Create database Dockerfile if needed (0.5 hours)
4. [ ] Configure volumes and networks (1 hour)
5. [ ] Test database service (0.5 hours)

### Day 6: Backend and Frontend Services (4 hours)
1. [ ] Create backend Dockerfile.dev (1 hour)
2. [ ] Configure backend service in docker-compose (1 hour)
3. [ ] Create frontend Dockerfile.dev (1 hour)
4. [ ] Configure frontend service in docker-compose (1 hour)

### Day 7: Integration and Documentation (4 hours)
1. [ ] Configure health checks (0.5 hours)
2. [ ] Set up hot reload (1 hour)
3. [ ] Create setup script (0.5 hours)
4. [ ] Test full stack (1 hour)
5. [ ] Test on multiple platforms (1 hour)
6. [ ] Write documentation (1 hour)

**Total Estimated Hours:** 16 hours (13 SP)

---

## Definition of Done

- [ ] All acceptance criteria met
- [ ] Docker Compose file working
- [ ] All services running and healthy
- [ ] Database data persists
- [ ] Hot reload working for backend and frontend
- [ ] Works on Linux, macOS, and Windows WSL2
- [ ] Health checks passing
- [ ] Environment variables configured
- [ ] Documentation complete
- [ ] Setup script working
- [ ] Tested by at least 2 team members
- [ ] Code reviewed by Tech Lead
- [ ] No critical or high bugs
- [ ] Demo completed to team

---

## Risks and Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Docker compatibility issues on Windows | HIGH | Use WSL2, provide detailed Windows setup guide |
| Performance issues on macOS | MEDIUM | Use Docker Desktop optimizations, document settings |
| Volume permission issues | MEDIUM | Document chmod requirements, use proper user mapping |
| Port conflicts with existing services | LOW | Document how to change ports, check for conflicts |
| Large image sizes | MEDIUM | Use Alpine images, multi-stage builds |

---

## Documentation Deliverables

### 1. Development Setup Guide
- Prerequisites
- Installation steps
- First-time setup
- Daily workflow commands
- Troubleshooting

### 2. Docker Compose Architecture
- Service diagram
- Network topology
- Volume mapping
- Port mapping

### 3. Troubleshooting Guide
- Common issues and solutions
- Performance optimization
- Debugging containers
- Log analysis

---

## Success Metrics

- [ ] Setup time for new developer < 30 minutes
- [ ] Container startup time < 30 seconds
- [ ] Hot reload response < 2 seconds
- [ ] Zero data loss on restart
- [ ] 100% team member success rate on setup
- [ ] Works on 3+ different platforms

---

## Example docker-compose.yml

```yaml
version: '3.8'

services:
  database:
    image: postgres:15-alpine
    container_name: gamilit-db
    environment:
      POSTGRES_DB: ${DB_NAME:-gamilit_platform}
      POSTGRES_USER: ${DB_USER:-gamilit_admin}
      POSTGRES_PASSWORD: ${DB_PASSWORD:-gamilit_dev_password}
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    networks:
      - gamilit-network
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USER:-gamilit_admin}"]
      interval: 10s
      timeout: 5s
      retries: 5

  backend:
    build:
      context: ./projects/gamilit-platform-backend
      dockerfile: Dockerfile.dev
    container_name: gamilit-backend
    environment:
      NODE_ENV: development
      DATABASE_URL: postgresql://${DB_USER:-gamilit_admin}:${DB_PASSWORD:-gamilit_dev_password}@database:5432/${DB_NAME:-gamilit_platform}
      PORT: 3000
      FRONTEND_URL: http://localhost:5173
    ports:
      - "3000:3000"
    volumes:
      - ./projects/gamilit-platform-backend:/app
      - backend_node_modules:/app/node_modules
    networks:
      - gamilit-network
    depends_on:
      database:
        condition: service_healthy
    command: npm run dev

  frontend:
    build:
      context: ./projects/gamilit-platform-web
      dockerfile: Dockerfile.dev
    container_name: gamilit-frontend
    environment:
      VITE_API_URL: http://localhost:3000/api/v1
      VITE_APP_NAME: Gamilit Platform
    ports:
      - "5173:5173"
    volumes:
      - ./projects/gamilit-platform-web:/app
      - frontend_node_modules:/app/node_modules
    networks:
      - gamilit-network
    depends_on:
      - backend
    command: npm run dev -- --host

volumes:
  postgres_data:
    driver: local
  backend_node_modules:
    driver: local
  frontend_node_modules:
    driver: local

networks:
  gamilit-network:
    driver: bridge
```

---

## Mockups/Diseños

### Docker Compose Architecture Diagram
```
┌─────────────────────────────────────────┐
│         Docker Compose Network          │
│         (gamilit-network)               │
│                                         │
│  ┌──────────┐  ┌──────────┐  ┌────────┐│
│  │PostgreSQL│◄─│ Backend  │◄─│Frontend││
│  │Container │  │Container │  │Container││
│  │:5432     │  │:3000     │  │:5173   ││
│  └────┬─────┘  └────┬─────┘  └────┬───┘│
│       │             │             │    │
│  ┌────▼─────┐  ┌───▼──────┐  ┌───▼────┐│
│  │postgres_ │  │backend_  │  │frontend││
│  │data      │  │node_     │  │node_   ││
│  │volume    │  │modules   │  │modules ││
│  └──────────┘  └──────────┘  └────────┘│
└─────────────────────────────────────────┘
```

### Setup Script Flow
```bash
./scripts/setup-dev.sh
  ├── Check Docker installed
  ├── Copy .env.example → .env
  ├── docker-compose up -d
  ├── Wait for database healthy
  ├── Run migrations
  ├── Seed database
  └── Display access URLs
```

---

## Estimación

**Story Points:** 13 SP

### Desglose de Esfuerzo
| Tarea | Horas | Complejidad |
|-------|-------|-------------|
| Crear docker-compose.yml | 1.0 | Media |
| Configurar database service | 1.0 | Baja |
| Crear backend Dockerfile.dev | 1.0 | Media |
| Configurar backend service | 1.0 | Media |
| Crear frontend Dockerfile.dev | 1.0 | Media |
| Configurar frontend service | 1.0 | Media |
| Configurar volumes y networks | 1.0 | Baja |
| Configurar health checks | 0.5 | Baja |
| Setup hot reload | 1.0 | Media |
| Crear setup script | 0.5 | Baja |
| Testing en múltiples plataformas | 1.0 | Alta |
| Documentación completa | 1.0 | Baja |
| **TOTAL** | **11.0** | **Media** |

### Nivel de Complejidad
**Media** - Requiere conocimiento de Docker y Docker Compose, pero es tecnología estándar.

### Riesgos Técnicos
| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Performance en macOS | Media | Medio | Documentar optimizaciones de Docker Desktop |
| Problemas de permisos | Media | Medio | User mapping correcto, documentación |
| Port conflicts | Baja | Bajo | Puertos configurables via .env |

---

## Información Adicional

### Prioridad
**Alta** - Crítico para productividad del equipo

### Sprint
**Sprint 2 (Días 6-7)** - Inmediatamente después de foundation

### Asignado
**DevOps Engineer** - Especialista en containerización

### Revisor
**Tech Lead** - Revisión de arquitectura y setup

### Tags
`#docker` `#development` `#devops` `#foundation` `#tooling`

### Enlaces
- [Docker Compose Best Practices](https://docs.docker.com/compose/production/)
- [Docker Multi-platform Support](https://docs.docker.com/build/building/multi-platform/)
- [Node.js Docker Best Practices](https://github.com/nodejs/docker-node/blob/main/docs/BestPractices.md)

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
- Depende de US-001-01, US-001-02, US-001-03

### Notas de Progreso
*Espacio para notas durante el desarrollo*

---

## Comentarios y Discusiones

### 2025-10-28 - DevOps Engineer
Propuesta inicial de docker-compose.yml con 3 servicios. Revisar configuración de volumes.

### 2025-10-28 - Tech Lead
Aprobado. Asegurar que hot reload funcione correctamente en todas las plataformas.

### 2025-10-28 - Backend Developer
Considerar agregar servicio de Redis para caching futuro (no bloqueante).

---

## Related Documents

- [EPIC-001 README](../README.md)
- [Features List](../features.md)
- [Kanban Board](../tablero-kanban.md)
- [US-001-01: PostgreSQL Architecture](./US-001-01-postgresql-architecture.md)
- [US-001-02: React + Vite Project](./US-001-02-react-vite-project.md)
- [US-001-03: Node.js Backend](./US-001-03-nodejs-backend.md)

---

## Change Log

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2025-10-28 | DevOps Engineer | Initial story created |
| 1.1 | 2025-10-28 | Tech Lead | Enhanced with complete format and GIVEN/WHEN/THEN criteria |

---

**Story Owner:** DevOps Engineer
**Reviewer:** Tech Lead
**Status:** Ready for Sprint 2
