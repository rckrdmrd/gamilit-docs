# Índice de Historias de Usuario - EPIC-007: Deployment & Infrastructure

## Visión General

**EPIC-007** establece la infraestructura de producción completa para el sistema GAMILIT, implementando arquitectura robusta, pipelines CI/CD automatizados, y sistemas de monitoreo para garantizar alta disponibilidad y escalabilidad.

- **Total Historias**: 4 user stories
- **Story Points Totales**: 53 SP
- **Componentes**: Kubernetes, Docker, PostgreSQL, CI/CD Pipeline
- **Estado General**: Pendiente (0/53 SP)
- **Sprint Asignado**: Sprints 8-10 (Paralelo a desarrollo)
- **Período**: Semanas 10-12

---

## 📊 Resumen Ejecutivo

| Componente | Story Points | Complejidad | Estado | Progreso |
|------------|--------------|-------------|--------|----------|
| Kubernetes Setup | 15 SP | Alta | ❌ Pendiente | 0% |
| Docker Containerization | 10 SP | Media | ❌ Pendiente | 0% |
| Database Migration & Backup | 12 SP | Alta | ❌ Pendiente | 0% |
| CI/CD Pipeline | 16 SP | Alta | ❌ Pendiente | 0% |
| **TOTAL** | **53 SP** | **Alta** | **❌ Pendiente** | **0/53 SP** |

---

## 🏗️ US-007-01: Kubernetes Cluster Setup (15 SP) ❌ Pendiente

**Objetivo**: Configurar cluster Kubernetes production-ready con alta disponibilidad y auto-scaling.

**Sprint 8** | **Duración**: 3 días | **Estado**: ❌ Pendiente

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-007-01](#us-007-01) | Kubernetes Cluster Setup | 15 SP | Alta | ❌ Pendiente |

**Componentes Principales**:
- Cluster Kubernetes (Minikube/K3s/Managed)
- Namespaces (production, staging, development)
- Ingress Controller (Nginx)
- Services (ClusterIP, LoadBalancer)
- Horizontal Pod Autoscaler (HPA)
- Persistent Volume Claims (PVC)

**Tecnologías Clave**: Kubernetes, kubectl, Helm, Ingress Nginx, MetalLB/LoadBalancer

**Dependencias**: Infraestructura base (servidor/cloud provider)

**Entregables**:
- Cluster Kubernetes operacional
- Namespaces configurados
- Ingress Controller funcionando
- HPA configurado para backend/frontend
- Documentación de administración

---

## 🐳 US-007-02: Docker Containerization (10 SP) ❌ Pendiente

**Objetivo**: Crear imágenes Docker optimizadas para frontend, backend y base de datos.

**Sprint 8** | **Duración**: 2 días | **Estado**: ❌ Pendiente

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-007-02](#us-007-02) | Docker Containerization | 10 SP | Media | ❌ Pendiente |

**Componentes Principales**:
- Dockerfile multi-stage (Frontend React + Vite)
- Dockerfile multi-stage (Backend Node.js)
- Docker Compose para desarrollo local
- Docker Compose para staging/producción
- Registry de imágenes (Docker Hub / GitHub Container Registry)
- Optimización de imágenes (layers caching, size reduction)

**Tecnologías Clave**: Docker, Docker Compose, Multi-stage builds, Nginx, Node.js Alpine

**Dependencias**: Código fuente de frontend y backend

**Entregables**:
- Dockerfiles optimizados para todos los servicios
- Docker Compose funcional
- Imágenes publicadas en registry
- Documentación de build y deploy
- Scripts de construcción automatizados

---

## 🗄️ US-007-03: Database Migration & Backup (12 SP) ❌ Pendiente

**Objetivo**: Implementar estrategia de migraciones, backups automáticos y disaster recovery para PostgreSQL.

**Sprint 9** | **Duración**: 2.5 días | **Estado**: ❌ Pendiente

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-007-03](#us-007-03) | Database Migration & Backup | 12 SP | Alta | ❌ Pendiente |

**Componentes Principales**:
- PostgreSQL StatefulSet en Kubernetes
- Sistema de migraciones con Knex.js/TypeORM
- Backups automáticos diarios (pg_dump)
- Point-in-Time Recovery (PITR)
- Replicación (Primary-Replica) opcional
- Monitoreo de salud de base de datos
- Estrategia de rollback de migraciones

**Tecnologías Clave**: PostgreSQL 16, Knex.js, CronJob Kubernetes, pg_dump, AWS S3/MinIO

**Dependencias**: Cluster Kubernetes (US-007-01)

**Entregables**:
- PostgreSQL StatefulSet configurado
- Sistema de migraciones funcional
- CronJob de backups automáticos
- Scripts de restore documentados
- Plan de disaster recovery (RTO <5min, RPO <1min)
- Monitoreo de replicación

---

## 🚀 US-007-04: CI/CD Pipeline (16 SP) ❌ Pendiente

**Objetivo**: Automatizar build, testing y deployment con GitHub Actions para entrega continua.

**Sprint 9-10** | **Duración**: 3 días | **Estado**: ❌ Pendiente

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-007-04](#us-007-04) | CI/CD Pipeline Automation | 16 SP | Alta | ❌ Pendiente |

**Componentes Principales**:
- GitHub Actions workflows (CI/CD)
- Pipeline de testing automatizado
- Security scanning (Snyk, Trivy)
- Build de imágenes Docker automático
- Deploy automático a staging
- Deploy manual a producción (approval)
- Blue-green deployment strategy
- Automated rollback
- Notificaciones (Slack/Email)

**Tecnologías Clave**: GitHub Actions, Docker, kubectl, Helm, Snyk, Trivy, SAST/DAST

**Dependencias**: Docker (US-007-02), Kubernetes (US-007-01)

**Entregables**:
- Pipeline CI completo (build, test, lint)
- Pipeline CD a staging automático
- Pipeline CD a producción con approval
- Security scanning integrado
- Documentación de workflows
- Runbooks de deploy y rollback
- Dashboards de deployment metrics

---

## 🎯 Arquitectura General

### Diagrama de Infraestructura

```
┌─────────────────────────────────────────────────────────────────┐
│                  GAMILIT DEPLOYMENT ARCHITECTURE                 │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  Internet / CDN                                                  │
│       │                                                          │
│       ▼                                                          │
│  ┌──────────────────┐                                           │
│  │ Ingress Nginx    │ (LoadBalancer / MetalLB)                  │
│  │ - SSL/TLS        │                                           │
│  │ - Rate Limiting  │                                           │
│  └────────┬─────────┘                                           │
│           │                                                      │
│     ┌─────┴─────┬──────────────┐                                │
│     │           │              │                                │
│     ▼           ▼              ▼                                │
│ ┌────────┐ ┌────────┐    ┌────────┐                            │
│ │Frontend│ │Backend │    │Backend │                            │
│ │Pod (2) │ │Pod (3) │    │Pod (3) │  (Auto-scaled)             │
│ │React   │ │Node.js │    │Node.js │                            │
│ │+ Nginx │ │Express │    │Express │                            │
│ └────────┘ └───┬────┘    └───┬────┘                            │
│                │              │                                 │
│                └──────┬───────┘                                 │
│                       ▼                                         │
│                ┌─────────────┐                                  │
│                │ PostgreSQL  │                                  │
│                │ StatefulSet │                                  │
│                │ + PVC 100Gi │                                  │
│                └─────────────┘                                  │
│                                                                  │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │              CI/CD Pipeline (GitHub Actions)              │  │
│  │                                                            │  │
│  │  Git Push → Build → Test → Security Scan → Docker Build  │  │
│  │  → Push Registry → Deploy Staging → Tests → Production   │  │
│  └──────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
```

### Stack Tecnológico

| Componente | Tecnología | Versión | Propósito |
|------------|------------|---------|-----------|
| **Orchestration** | Kubernetes | 1.28+ | Container orchestration |
| **Containerization** | Docker | 24.x | Containerization |
| **Frontend** | React + Vite + Nginx | 19.x / 1.24 | SPA serving |
| **Backend** | Node.js + Express | 20.x | API server |
| **Database** | PostgreSQL | 16.x | Primary database |
| **Ingress** | Nginx Ingress Controller | 1.9.x | Load balancing + SSL |
| **CI/CD** | GitHub Actions | N/A | Automation |
| **Registry** | GitHub Container Registry | N/A | Image storage |
| **Monitoring** | Prometheus + Grafana | Latest | Observability (future) |

---

## 🔗 Navegación Rápida

### Historias de Usuario

1. [US-007-01: Kubernetes Cluster Setup](./historias/US-007-01-kubernetes-setup.md)
2. [US-007-02: Docker Containerization](./historias/US-007-02-docker-containerization.md)
3. [US-007-03: Database Migration & Backup](./historias/US-007-03-database-migration-backup.md)
4. [US-007-04: CI/CD Pipeline Automation](./historias/US-007-04-cicd-pipeline.md)

### Documentación de Referencia

- [KUBERNETES-SECTION.md](../../KUBERNETES-SECTION.md) - Guía detallada de Kubernetes
- [DEPLOYMENT-GUIDE.md](../../DEPLOYMENT-GUIDE.md) - Guía completa de deployment
- [README.md](../README.md) - Visión general de EPIC-007

---

## 📝 Notas de Implementación

### Estrategia de Ejecución

Este epic se ejecuta en **paralelo con EPICs 003-006**, preparando la infraestructura mientras se desarrollan las features principales.

#### Fase 1: Containerization (Sprint 8 - Días 1-2)
- Crear Dockerfiles optimizados
- Implementar Docker Compose local
- Publicar imágenes en registry

#### Fase 2: Kubernetes Setup (Sprint 8 - Días 3-5)
- Configurar cluster Kubernetes
- Deploy de manifests (deployments, services, ingress)
- Configurar HPA y PVC

#### Fase 3: Database Production (Sprint 9 - Días 1-3)
- PostgreSQL StatefulSet
- Sistema de migraciones
- Backups automáticos

#### Fase 4: CI/CD Pipeline (Sprint 9-10 - Días 4-7)
- GitHub Actions workflows
- Security scanning
- Automated deployments
- Rollback procedures

### Arquitectura de Deployment

#### Ambientes

| Ambiente | Namespace | Réplicas | Resources | Propósito |
|----------|-----------|----------|-----------|-----------|
| **Development** | `gamilit-dev` | 1/1 (F/B) | Mínimos | Testing local |
| **Staging** | `gamilit-staging` | 2/2 | Medios | QA + validación |
| **Production** | `gamilit-production` | 2/3 | Altos | Live users |

#### Resources Allocation

**Frontend Pods**:
```yaml
resources:
  requests:
    cpu: 100m
    memory: 128Mi
  limits:
    cpu: 200m
    memory: 256Mi
```

**Backend Pods**:
```yaml
resources:
  requests:
    cpu: 250m
    memory: 512Mi
  limits:
    cpu: 500m
    memory: 1Gi
```

**PostgreSQL StatefulSet**:
```yaml
resources:
  requests:
    cpu: 500m
    memory: 1Gi
  limits:
    cpu: 1000m
    memory: 2Gi
```

### Horizontal Pod Autoscaler (HPA)

```yaml
# Backend HPA
minReplicas: 3
maxReplicas: 10
metrics:
  - type: Resource
    resource:
      name: cpu
      target:
        type: Utilization
        averageUtilization: 70
  - type: Resource
    resource:
      name: memory
      target:
        type: Utilization
        averageUtilization: 80
```

### Security Considerations

#### Secrets Management
- Usar Kubernetes Secrets para credenciales
- Considerar Sealed Secrets para GitOps
- Nunca commitear secrets en Git
- Rotar secrets periódicamente

#### Network Policies
- Aislar namespaces
- Restringir tráfico entre pods
- Limitar acceso a base de datos

#### Image Security
- Escaneo con Trivy/Snyk en CI/CD
- Usar imágenes Alpine (minimales)
- No incluir secrets en imágenes
- Firmar imágenes (Cosign - futuro)

---

## 🔄 Dependencias entre Historias

```
Infraestructura Base (Servidor/Cloud)
    ↓
US-007-02: Docker Containerization (Día 1-2)
    ↓
US-007-01: Kubernetes Setup (Día 3-5)
    ↓
    ├─→ US-007-03: Database Migration & Backup (Día 6-8)
    │
    └─→ US-007-04: CI/CD Pipeline (Día 6-10)
         ↓
    Deployment Automático a Staging/Producción
```

### Dependencias Externas

**Bloquea**:
- Deployment de EPICs 003-006 a producción

**Depende de**:
- Código fuente de frontend completado (EPIC-003, 004)
- Código fuente de backend completado (EPIC-003, 004, 005)
- Base de datos schema definido (migrations)

---

## 📈 Métricas de Éxito

### Métricas Técnicas

| Métrica | Target | Medición |
|---------|--------|----------|
| **Uptime SLA** | >99.5% | Kubernetes health checks |
| **Deploy Frequency** | >2x/día (staging) | GitHub Actions metrics |
| **Mean Time to Deploy (MTTD)** | <15 min | Pipeline duration |
| **Mean Time to Recovery (MTTR)** | <10 min | Incident response |
| **Build Success Rate** | >95% | CI pipeline success |
| **Image Build Time** | <5 min | Docker build duration |
| **Pod Startup Time** | <30s | Kubernetes readiness |

### Métricas de Performance

| Métrica | Target | Herramienta |
|---------|--------|-------------|
| **API Response Time (P95)** | <200ms | Prometheus |
| **Frontend Load Time** | <2s | Lighthouse |
| **Database Query Time (P95)** | <50ms | pg_stat_statements |
| **Auto-scaling Response** | <2min | HPA metrics |

### Métricas de Seguridad

| Métrica | Target | Herramienta |
|---------|--------|-------------|
| **Critical Vulnerabilities** | 0 | Snyk/Trivy |
| **Secrets Exposed** | 0 | GitGuardian |
| **Security Scan Time** | <3min | CI pipeline |

---

## 🚨 Riesgos y Mitigaciones

### Riesgos Críticos

#### R1: Kubernetes Complexity
- **Probabilidad**: Alta
- **Impacto**: Alto
- **Mitigación**:
  - Usar Managed Kubernetes si es posible (GKE, EKS, AKS)
  - Documentación exhaustiva con runbooks
  - Training del equipo en Kubernetes
  - Scripts automatizados para tareas comunes
- **Plan de Contingencia**: Fallback a Docker Compose si Kubernetes falla

#### R2: Database Migration Failures
- **Probabilidad**: Media
- **Impacto**: Crítico
- **Mitigación**:
  - Testing exhaustivo en staging
  - Backups completos antes de cada migración
  - Rollback procedures documentados
  - Dry-run de migraciones en copia de producción
- **Plan de Contingencia**: Restore desde último backup

#### R3: CI/CD Pipeline Downtime
- **Probabilidad**: Media
- **Impacto**: Alto
- **Mitigación**:
  - GitHub Actions tiene alta disponibilidad
  - Self-hosted runners como backup
  - Manual deployment procedures documentados
- **Plan de Contingencia**: Deploy manual con scripts

#### R4: Image Registry Unavailable
- **Probabilidad**: Baja
- **Impacto**: Alto
- **Mitigación**:
  - Usar GitHub Container Registry (alta disponibilidad)
  - Mirror en Docker Hub como backup
  - Image caching en nodes
- **Plan de Contingencia**: Rebuild local + manual push

#### R5: Resource Exhaustion
- **Probabilidad**: Media
- **Impacto**: Medio
- **Mitigación**:
  - Resource limits configurados
  - HPA para auto-scaling
  - Monitoring y alerting proactivo
  - Right-sizing iterativo
- **Plan de Contingencia**: Scale manual + upgrade de recursos

---

## 🎓 Knowledge Base

### Comandos Útiles de Kubernetes

```bash
# Verificar estado del cluster
kubectl get all -n gamilit-production

# Ver logs de backend
kubectl logs -f deployment/gamilit-backend -n gamilit-production

# Ejecutar migración
kubectl exec -it deployment/gamilit-backend -n gamilit-production -- npm run migrate

# Scale manual
kubectl scale deployment gamilit-backend --replicas=5 -n gamilit-production

# Rollback deployment
kubectl rollout undo deployment/gamilit-backend -n gamilit-production

# Port forward para debugging
kubectl port-forward deployment/gamilit-backend 3006:3006 -n gamilit-production
```

### Comandos de Docker

```bash
# Build imagen de backend
docker build -t ghcr.io/gamilit/backend:latest -f backend/Dockerfile .

# Build imagen de frontend
docker build -t ghcr.io/gamilit/frontend:latest -f frontend/Dockerfile .

# Push a registry
docker push ghcr.io/gamilit/backend:latest

# Run local con Docker Compose
docker-compose -f docker-compose.production.yml up -d
```

### Troubleshooting Común

**Problema**: Pods en estado CrashLoopBackOff
```bash
# Ver logs del pod
kubectl logs pod-name -n gamilit-production

# Describe pod para ver eventos
kubectl describe pod pod-name -n gamilit-production

# Verificar secrets están presentes
kubectl get secrets -n gamilit-production
```

**Problema**: Base de datos no acepta conexiones
```bash
# Verificar StatefulSet
kubectl get statefulset gamilit-postgres -n gamilit-production

# Ver logs de PostgreSQL
kubectl logs statefulset/gamilit-postgres -n gamilit-production

# Verificar PVC
kubectl get pvc -n gamilit-production
```

**Problema**: Ingress no redirige tráfico
```bash
# Verificar Ingress
kubectl describe ingress gamilit-ingress -n gamilit-production

# Ver logs de Ingress Controller
kubectl logs -n ingress-nginx deployment/ingress-nginx-controller

# Verificar DNS/domain apunta a LoadBalancer IP
kubectl get svc -n ingress-nginx
```

---

## 🚀 Próximos Pasos

### Sprint 8 (Semanas 10-11)
1. **US-007-02**: Crear Dockerfiles y Docker Compose (Día 1-2)
2. **US-007-01**: Configurar Kubernetes cluster (Día 3-5)

### Sprint 9 (Semana 11-12)
3. **US-007-03**: Implementar database migration y backup (Día 1-3)
4. **US-007-04**: Crear CI/CD pipeline con GitHub Actions (Día 4-7)

### Sprint 10 (Semana 12)
5. **Testing End-to-End**: Validar deployment completo
6. **Performance Testing**: Load testing con K6/Artillery
7. **Documentación Final**: Runbooks y guías operativas
8. **Go-Live Preparation**: Checklist de producción

---

## 📚 Referencias

### Documentación Interna
- [EPIC-007: Deployment & Infrastructure](../README.md)
- [KUBERNETES-SECTION.md](../../KUBERNETES-SECTION.md)
- [DEPLOYMENT-GUIDE.md](../../DEPLOYMENT-GUIDE.md)
- [Arquitectura del Sistema](../../02-arquitectura/README.md)

### Documentación Externa
- [Kubernetes Official Docs](https://kubernetes.io/docs/)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [PostgreSQL High Availability](https://www.postgresql.org/docs/16/high-availability.html)
- [Nginx Ingress Controller](https://kubernetes.github.io/ingress-nginx/)

### Herramientas y Recursos
- [Kubernetes Cheat Sheet](https://kubernetes.io/docs/reference/kubectl/cheatsheet/)
- [Docker Compose Specification](https://docs.docker.com/compose/compose-file/)
- [GitHub Actions Marketplace](https://github.com/marketplace?type=actions)
- [Helm Charts Repository](https://artifacthub.io/)

---

**Última Actualización**: 2025-10-28
**Responsable**: DevOps Lead + Infrastructure Team
**Revisado por**: Tech Lead, Platform Architect
**Próxima Revisión**: Al inicio de Sprint 8
