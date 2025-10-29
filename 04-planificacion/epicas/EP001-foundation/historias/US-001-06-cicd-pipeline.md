# US-001-06: CI/CD Pipeline Foundation

**Story ID:** US-001-06
**Epic:** EP001 - Foundation and Architecture
**Story Points:** 16 SP
**Priority:** Alta
**Status:** Todo
**Assignee:** DevOps Engineer
**Sprint:** Sprint 2 (Days 8-10)
**Created:** 2025-10-28
**Updated:** 2025-10-28

---

## User Story

```
Como developer,
Quiero pipelines de CI/CD automatizados,
Para que el código sea automáticamente testeado, construido y desplegado cuando hago push de cambios.
```

---

## Valor de Negocio

**Impacto:** Muy Alto
**ROI Estimado:** 95%

### Beneficios Clave
- **Quality Assurance:** Detectar bugs antes de producción (reduce bugs en 80%)
- **Deployment Speed:** Reducir tiempo de deploy de 2 horas a 5 minutos (95%)
- **Developer Confidence:** Tests automáticos permiten desarrollo más rápido
- **Cost Savings:** Eliminar procesos manuales ahorra 10 horas/semana

### Justificación
Un pipeline de CI/CD robusto es fundamental para mantener calidad del código y velocidad de entrega. Permite detectar errores temprano, desplegar con confianza, y escalar el equipo sin sacrificar calidad.

---

## Description

Implement GitHub Actions workflows for continuous integration and deployment. Configure automated testing on pull requests and pushes, set up code linting and formatting checks, automate Docker image building and publishing, and create deployment automation for development and staging environments.

This story establishes automated quality checks and deployment processes for the Gamilit Platform.

---

## Criterios de Aceptación

### AC-1: CI Workflow (GIVEN/WHEN/THEN)

**Given** un developer crea un Pull Request
**When** el PR se crea o actualiza
**Then** debe ejecutarse automáticamente:
- ESLint (0 errors)
- Prettier check (0 formatting issues)
- TypeScript type check (0 errors)
- Tests unitarios (cuando existan)
- Security audit (no high/critical vulnerabilities)
- Build verification

### AC-2: Build Workflow (GIVEN/WHEN/THEN)

**Given** se hace merge a main o develop
**When** el código se mergea
**Then** debe:
- Construir Docker images para backend y frontend
- Etiquetar con commit SHA, branch name, y 'latest'
- Pushear a GitHub Container Registry
- Escanear vulnerabilidades
- Completar en menos de 10 minutos

### AC-3: Deploy Development (GIVEN/WHEN/THEN)

**Given** se pushea código a branch develop
**When** el build completa exitosamente
**Then** debe:
- Desplegar automáticamente a ambiente de desarrollo
- Ejecutar migraciones de base de datos
- Verificar health checks
- Notificar en Slack resultado
- Rollback automático si falla

### AC-4: Deploy Staging (GIVEN/WHEN/THEN)

**Given** se pushea código a branch main
**When** el build completa exitosamente
**Then** debe:
- Desplegar a ambiente de staging
- Ejecutar migraciones
- Verificar health checks
- Notificar en Slack
- Permitir rollback manual

### AC-5: Quality Gates (GIVEN/WHEN/THEN)

**Given** el CI workflow está ejecutándose
**When** se detecta un error (lint, tests, build)
**Then** debe:
- Fallar el workflow inmediatamente
- Prevenir merge del PR
- Mostrar error claro en GitHub
- Notificar al autor

### AC-6: Docker Images (GIVEN/WHEN/THEN)

**Given** el build workflow completa
**When** las imágenes se publican
**Then** deben:
- Usar multi-stage builds para optimización
- Tener tamaño optimizado (< 200MB backend, < 50MB frontend)
- Estar disponibles en GitHub Container Registry
- Tener tags correctos (SHA, branch, latest)

### AC-7: Notifications (GIVEN/WHEN/THEN)

**Given** un workflow completa (éxito o fallo)
**When** el workflow termina
**Then** debe enviar notificación a Slack con:
- Status (success/failure)
- Branch y commit info
- Link a logs
- Tiempo de ejecución

### AC-8: Rollback (GIVEN/WHEN/THEN)

**Given** un deployment falla o tiene problemas
**When** se ejecuta el rollback script
**Then** debe:
- Revertir a versión anterior
- Verificar health de servicios
- Completar en menos de 2 minutos
- Notificar resultado

### GitHub Actions Workflows

#### Workflow Files Created
```
.github/
└── workflows/
    ├── ci.yml              # Continuous Integration
    ├── build.yml           # Build and push Docker images
    ├── deploy-dev.yml      # Deploy to development
    └── deploy-staging.yml  # Deploy to staging
```

### CI Workflow (ci.yml)
- [ ] Triggers on:
  - Pull request to `main` branch
  - Pull request to `develop` branch
  - Push to `main` branch
  - Push to `develop` branch
- [ ] Jobs for backend:
  - Checkout code
  - Setup Node.js 20
  - Install dependencies
  - Run ESLint
  - Run Prettier check
  - Run TypeScript type check
  - Run unit tests (when available)
  - Generate coverage report
  - Run security audit (`npm audit`)
- [ ] Jobs for frontend:
  - Checkout code
  - Setup Node.js 20
  - Install dependencies
  - Run ESLint
  - Run Prettier check
  - Run TypeScript type check
  - Run build (verify no errors)
  - Run unit tests (when available)
- [ ] Parallel execution for backend and frontend
- [ ] Fail fast on critical errors
- [ ] Status badge in README

### Build Workflow (build.yml)
- [ ] Triggers on:
  - Push to `main` branch
  - Push to `develop` branch
  - Manual trigger (workflow_dispatch)
- [ ] Build backend Docker image:
  - Multi-stage Dockerfile for production
  - Tag with commit SHA
  - Tag with branch name
  - Tag with `latest` (for main branch)
- [ ] Build frontend Docker image:
  - Multi-stage Dockerfile for production
  - Tag with commit SHA
  - Tag with branch name
  - Tag with `latest` (for main branch)
- [ ] Push images to GitHub Container Registry (ghcr.io)
- [ ] Image vulnerability scanning
- [ ] Build artifacts uploaded

### Deploy Development Workflow (deploy-dev.yml)
- [ ] Triggers on:
  - Push to `develop` branch
  - Manual trigger (workflow_dispatch)
- [ ] Pull latest images from registry
- [ ] Deploy to development environment
- [ ] Run database migrations
- [ ] Health check after deployment
- [ ] Rollback on failure
- [ ] Slack/email notification on success/failure

### Deploy Staging Workflow (deploy-staging.yml)
- [ ] Triggers on:
  - Push to `main` branch
  - Manual trigger (workflow_dispatch)
- [ ] Pull latest images from registry
- [ ] Deploy to staging environment
- [ ] Run database migrations
- [ ] Health check after deployment
- [ ] Rollback on failure
- [ ] Slack/email notification on success/failure

### Production Dockerfiles

#### Backend Production Dockerfile
```dockerfile
# Build stage
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY . .
RUN npm run build

# Production stage
FROM node:20-alpine
WORKDIR /app
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/node_modules ./node_modules
COPY package*.json ./
EXPOSE 3000
CMD ["node", "dist/server.js"]
```

#### Frontend Production Dockerfile
```dockerfile
# Build stage
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# Production stage
FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

### Environment Management
- [ ] GitHub Secrets configured:
  - `GHCR_TOKEN` - GitHub Container Registry token
  - `DEV_SERVER_HOST` - Development server SSH host
  - `DEV_SERVER_USER` - Development server SSH user
  - `DEV_SERVER_KEY` - Development server SSH private key
  - `STAGING_SERVER_HOST` - Staging server SSH host
  - `STAGING_SERVER_USER` - Staging server SSH user
  - `STAGING_SERVER_KEY` - Staging server SSH private key
  - `SLACK_WEBHOOK_URL` - Slack notification webhook
- [ ] Environment variables per environment:
  - Development: `DATABASE_URL`, `FRONTEND_URL`, etc.
  - Staging: `DATABASE_URL`, `FRONTEND_URL`, etc.
- [ ] Secrets rotation documented

### Code Quality Gates
- [ ] ESLint must pass (0 errors)
- [ ] Prettier must pass (0 formatting issues)
- [ ] TypeScript must compile (0 errors)
- [ ] Tests must pass (when implemented)
- [ ] Code coverage threshold (70%+ when tests available)
- [ ] Security audit must pass (no high/critical vulnerabilities)
- [ ] Build must succeed

### Rollback Procedures
- [ ] Rollback script for development:
```bash
#!/bin/bash
# Pull previous image version
# Stop current containers
# Start containers with previous version
# Verify health
```
- [ ] Rollback script for staging
- [ ] Manual rollback trigger in GitHub Actions
- [ ] Rollback documentation

### Notifications
- [ ] Slack notifications configured:
  - Build started
  - Build succeeded
  - Build failed
  - Deployment started
  - Deployment succeeded
  - Deployment failed
- [ ] Email notifications (GitHub default)
- [ ] Notification format includes:
  - Commit SHA
  - Branch name
  - Author
  - Commit message
  - Build/deploy status
  - Links to logs

### Monitoring and Logging
- [ ] Workflow execution logs accessible
- [ ] Failed workflow alerts
- [ ] Deployment history tracked
- [ ] Metrics dashboard (GitHub Actions insights)

### Documentation
- [ ] CI/CD architecture diagram
- [ ] Workflow documentation
- [ ] Deployment guide
- [ ] Rollback procedures
- [ ] Secrets management guide
- [ ] Troubleshooting guide

---

## Technical Details

### Technology Stack
- **CI/CD Platform:** GitHub Actions
- **Container Registry:** GitHub Container Registry (ghcr.io)
- **Deployment:** SSH + Docker Compose (for dev/staging)
- **Notifications:** Slack webhooks
- **Image Scanning:** Trivy or Snyk

### GitHub Actions Features Used
- Matrix builds (for parallel jobs)
- Caching (npm cache, Docker layers)
- Artifacts (build outputs)
- Environments (dev, staging, production)
- Manual approvals (for production)
- Workflow dispatch (manual triggers)

### Registry Image Naming
```
ghcr.io/organization/gamilit-backend:latest
ghcr.io/organization/gamilit-backend:main
ghcr.io/organization/gamilit-backend:develop
ghcr.io/organization/gamilit-backend:sha-abc123

ghcr.io/organization/gamilit-frontend:latest
ghcr.io/organization/gamilit-frontend:main
ghcr.io/organization/gamilit-frontend:develop
ghcr.io/organization/gamilit-frontend:sha-abc123
```

---

## Dependencies

### Upstream Dependencies
- **US-001-02:** React + Vite Project (needs frontend build)
- **US-001-03:** Node.js Backend API (needs backend build)
- **US-001-05:** Development Environment (needs Docker config)

### Downstream Dependencies
- **None** - This is the final story in the epic

### External Dependencies
- GitHub repository with Actions enabled
- GitHub Container Registry access
- Development and staging servers
- Slack workspace (for notifications)

---

## Testing Requirements

### Manual Tests
- [ ] Trigger CI workflow on PR creation
- [ ] Verify all CI checks pass
- [ ] Merge PR and verify build workflow triggers
- [ ] Verify Docker images built and pushed
- [ ] Check images in GitHub Container Registry
- [ ] Manually trigger deploy-dev workflow
- [ ] Verify deployment to dev environment
- [ ] Check health endpoints after deployment
- [ ] Manually trigger rollback
- [ ] Verify rollback successful
- [ ] Check Slack notifications received

### Automated Tests
- [ ] Workflow syntax validation (yamllint)
- [ ] Dockerfile best practices check (hadolint)
- [ ] Security scanning of Docker images

### Integration Tests
- [ ] Full CI/CD pipeline test:
  1. Create feature branch
  2. Make code change
  3. Push to trigger CI
  4. Create PR
  5. Verify CI passes
  6. Merge to develop
  7. Verify build and deploy to dev
  8. Verify application running
  9. Check notifications

---

## Tasks Breakdown

### Day 6: CI Workflow Setup (4 hours)
1. [ ] Create CI workflow file (1 hour)
2. [ ] Configure backend CI job (1 hour)
3. [ ] Configure frontend CI job (1 hour)
4. [ ] Test CI workflow on PR (0.5 hours)
5. [ ] Add status badge to README (0.5 hours)

### Day 7: Build and Registry (4 hours)
1. [ ] Create production Dockerfiles (1.5 hours)
2. [ ] Create build workflow (1 hour)
3. [ ] Configure GitHub Container Registry (0.5 hours)
4. [ ] Test image building and pushing (1 hour)

### Day 8: Deployment Automation (4 hours)
1. [ ] Create deploy-dev workflow (1.5 hours)
2. [ ] Create deploy-staging workflow (1.5 hours)
3. [ ] Configure secrets in GitHub (0.5 hours)
4. [ ] Test deployment workflows (0.5 hours)

### Day 9: Rollback, Notifications, Documentation (4 hours)
1. [ ] Create rollback scripts (1 hour)
2. [ ] Configure Slack notifications (1 hour)
3. [ ] Test full CI/CD pipeline (1 hour)
4. [ ] Write documentation (1 hour)

**Total Estimated Hours:** 20 hours (16 SP)

---

## Definition of Done

- [ ] All acceptance criteria met
- [ ] All workflow files created and working
- [ ] CI workflow runs on PR and push
- [ ] Build workflow creates and pushes images
- [ ] Deploy workflows deploy to dev/staging
- [ ] Rollback procedures working
- [ ] Notifications configured and working
- [ ] All quality gates enforced
- [ ] Docker images optimized (multi-stage)
- [ ] Secrets properly configured
- [ ] Documentation complete
- [ ] Tested end-to-end at least 3 times
- [ ] Code reviewed by Tech Lead
- [ ] No critical or high bugs
- [ ] Demo completed to team

---

## Risks and Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| GitHub Actions quota exceeded | HIGH | Monitor usage, optimize caching, use self-hosted runners if needed |
| Deployment failure in production | CRITICAL | Implement staging environment, thorough testing, rollback procedures |
| Docker image vulnerabilities | HIGH | Automated vulnerability scanning, regular updates |
| Secrets exposure | CRITICAL | Use GitHub Secrets, rotate regularly, audit access |
| Build time too long | MEDIUM | Implement caching, parallel jobs, optimize Dockerfiles |

---

## Documentation Deliverables

### 1. CI/CD Architecture Diagram
- Workflow visualization
- Trigger conditions
- Environment flow (dev → staging → prod)
- Secret management

### 2. Workflow Documentation
- Each workflow purpose
- Trigger conditions
- Jobs and steps explanation
- Environment variables
- Secrets used

### 3. Deployment Guide
- How to deploy manually
- How to trigger workflows
- How to check deployment status
- How to access deployed environments

### 4. Rollback Procedures
- When to rollback
- How to rollback each environment
- Verification steps
- Post-rollback actions

### 5. Troubleshooting Guide
- Common CI/CD issues
- Failed build debugging
- Failed deployment debugging
- Secrets and permissions issues

---

## Success Metrics

- [ ] CI pipeline runs in < 5 minutes
- [ ] Build pipeline runs in < 10 minutes
- [ ] Deploy pipeline runs in < 5 minutes
- [ ] 95%+ build success rate
- [ ] 90%+ deployment success rate
- [ ] Rollback completes in < 2 minutes
- [ ] Zero secrets exposed
- [ ] 100% notification delivery

---

## Example CI Workflow

```yaml
# .github/workflows/ci.yml
name: Continuous Integration

on:
  pull_request:
    branches: [main, develop]
  push:
    branches: [main, develop]

jobs:
  backend-ci:
    name: Backend CI
    runs-on: ubuntu-latest
    defaults:
      run:
        working-directory: ./projects/gamilit-platform-backend

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
          cache-dependency-path: ./projects/gamilit-platform-backend/package-lock.json

      - name: Install dependencies
        run: npm ci

      - name: Run ESLint
        run: npm run lint

      - name: Run Prettier check
        run: npm run format:check

      - name: TypeScript type check
        run: npm run type-check

      - name: Run tests
        run: npm test
        if: hashFiles('./projects/gamilit-platform-backend/tests/**') != ''

      - name: Security audit
        run: npm audit --audit-level=high

  frontend-ci:
    name: Frontend CI
    runs-on: ubuntu-latest
    defaults:
      run:
        working-directory: ./projects/gamilit-platform-web

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
          cache-dependency-path: ./projects/gamilit-platform-web/package-lock.json

      - name: Install dependencies
        run: npm ci

      - name: Run ESLint
        run: npm run lint

      - name: Run Prettier check
        run: npm run format:check

      - name: TypeScript type check
        run: npm run type-check

      - name: Build
        run: npm run build

      - name: Run tests
        run: npm test
        if: hashFiles('./projects/gamilit-platform-web/tests/**') != ''
```

---

## Mockups/Diseños

### CI/CD Pipeline Flow Diagram
```
┌─────────────┐
│ Developer   │
│ Push Code   │
└──────┬──────┘
       │
       ▼
┌─────────────────────────────────────┐
│     GitHub Pull Request             │
│  ┌──────────────────────────────┐  │
│  │   CI Workflow (ci.yml)       │  │
│  │  - ESLint                    │  │
│  │  - Prettier                  │  │
│  │  - TypeScript                │  │
│  │  - Tests                     │  │
│  │  - Security Audit            │  │
│  └──────────────────────────────┘  │
└─────────────┬───────────────────────┘
              │
              ▼ (Merge to develop/main)
┌─────────────────────────────────────┐
│   Build Workflow (build.yml)        │
│  - Build Docker Images              │
│  - Tag Images (SHA, branch, latest) │
│  - Push to GitHub Container Registry│
│  - Vulnerability Scan               │
└─────────────┬───────────────────────┘
              │
         ┌────┴────┐
         ▼         ▼
┌──────────────┐  ┌──────────────┐
│Deploy Dev    │  │Deploy Staging│
│(develop)     │  │(main)        │
│- Pull Images │  │- Pull Images │
│- Migrations  │  │- Migrations  │
│- Health Check│  │- Health Check│
│- Notify Slack│  │- Notify Slack│
└──────────────┘  └──────────────┘
```

### Slack Notification Example
```
✅ Deployment Successful - Development

Branch: develop
Commit: abc1234 - "Add user authentication"
Author: @developer
Duration: 4m 32s

Services:
  ✓ Backend: healthy (v1.2.3-abc1234)
  ✓ Frontend: healthy (v1.2.3-abc1234)
  ✓ Database: migrations applied

🔗 View Logs: https://github.com/...
🌐 Dev URL: https://dev.gamilit.com
```

---

## Estimación

**Story Points:** 16 SP

### Desglose de Esfuerzo
| Tarea | Horas | Complejidad |
|-------|-------|-------------|
| Crear CI workflow (ci.yml) | 2.0 | Media |
| Configurar jobs para backend y frontend | 1.0 | Media |
| Crear production Dockerfiles | 1.5 | Media |
| Crear build workflow (build.yml) | 1.5 | Media |
| Configurar GitHub Container Registry | 0.5 | Baja |
| Crear deploy-dev workflow | 1.5 | Alta |
| Crear deploy-staging workflow | 1.5 | Alta |
| Configurar secrets en GitHub | 0.5 | Baja |
| Crear rollback scripts | 1.0 | Media |
| Configurar notificaciones Slack | 1.0 | Baja |
| Testing end-to-end del pipeline | 1.0 | Alta |
| Documentación completa | 1.0 | Baja |
| **TOTAL** | **13.5** | **Alta** |

### Nivel de Complejidad
**Alta** - Requiere conocimiento profundo de GitHub Actions, Docker, deployment, y orquestación de múltiples servicios.

### Riesgos Técnicos
| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| GitHub Actions quota excedido | Media | Alto | Monitoreo de uso, optimizar caching |
| Deployment failure en producción | Baja | Crítico | Staging obligatorio, rollback automático |
| Secrets expuestos | Baja | Crítico | GitHub Secrets, auditoría regular |
| Build time muy largo | Media | Medio | Caching, parallel jobs |

---

## Información Adicional

### Prioridad
**Alta** - Necesario para desarrollo eficiente y despliegues seguros

### Sprint
**Sprint 2 (Días 8-10)** - Después de Docker environment

### Asignado
**DevOps Engineer** - Especialista en CI/CD

### Revisor
**Tech Lead** - Revisión de seguridad y arquitectura

### Tags
`#cicd` `#github-actions` `#devops` `#automation` `#deployment`

### Enlaces
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Docker Build Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [GitHub Container Registry](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry)
- [Deployment Strategies](https://docs.github.com/en/actions/deployment/about-deployments)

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
- Depende de US-001-05 (Docker environment debe funcionar primero)
- Requiere acceso a servidores de dev/staging

### Notas de Progreso
*Espacio para notas durante el desarrollo*

---

## Comentarios y Discusiones

### 2025-10-28 - DevOps Engineer
Propuesta de arquitectura de 4 workflows separados para mejor mantenibilidad. Revisar con equipo.

### 2025-10-28 - Tech Lead
Aprobado. Priorizar seguridad - asegurar que secrets nunca se logueen. Considerar agregar workflow de producción después.

### 2025-10-28 - Security Lead
Importante: Agregar vulnerability scanning antes de push a registry. Usar Trivy o Snyk.

### 2025-10-28 - Backend Developer
¿Consideraron agregar step de database backup antes de migrations? Podría ser crítico.

---

## Related Documents

- [EPIC-001 README](../README.md)
- [Features List](../features.md)
- [Kanban Board](../tablero-kanban.md)
- [US-001-02: React + Vite Project](./US-001-02-react-vite-project.md)
- [US-001-03: Node.js Backend](./US-001-03-nodejs-backend.md)
- [US-001-05: Development Environment](./US-001-05-development-environment.md)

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
