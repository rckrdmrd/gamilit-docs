# Features - EP007: Deployment and Production

## Overview

Este documento detalla las features y capacidades técnicas implementadas en el Epic de Deployment and Production, incluyendo infraestructura AWS Multi-AZ, CI/CD automation, monitoring stack y disaster recovery.

---

## US-007-01: Optimized AWS Infrastructure

### Feature 1.1: Multi-AZ High Availability Architecture

**Descripción**:
Infraestructura distribuida en múltiples zonas de disponibilidad de AWS para garantizar 99.95% uptime y failover automático.

**Componentes Técnicos**:

#### VPC Configuration
```
VPC CIDR: 10.0.0.0/16
├── us-east-1a (AZ1)
│   ├── Public Subnet: 10.0.1.0/24
│   ├── Private Subnet: 10.0.2.0/24
│   └── Database Subnet: 10.0.3.0/24
└── us-east-1b (AZ2)
    ├── Public Subnet: 10.0.11.0/24
    ├── Private Subnet: 10.0.12.0/24
    └── Database Subnet: 10.0.13.0/24
```

#### Compute Resources
| Layer | Instance Type | Specs | Multi-AZ |
|-------|--------------|-------|----------|
| **Frontend** | c5.xlarge | 4 vCPU, 8GB RAM | 2 instances |
| **Backend** | c5.2xlarge | 8 vCPU, 16GB RAM | 2 instances |
| **Database** | r6g.xlarge | 4 vCPU, 32GB RAM | Multi-AZ RDS |

#### Network Architecture
- **Application Load Balancer**: Cross-zone load balancing enabled
- **Network Load Balancer**: WebSocket connections
- **Route 53**: Health-based routing con failover
- **VPC Peering**: Inter-AZ communication optimizada
- **NAT Gateways**: Redundantes por AZ

**Criterios de Aceptación**:
- [ ] Failover automático <30 segundos
- [ ] Zero packet loss durante failover
- [ ] Health checks monitoring cada 30 segundos
- [ ] Cross-AZ latency <5ms

**Story Points**: 8 SP

---

### Feature 1.2: Auto Scaling Groups Configuration

**Descripción**:
Escalado automático basado en métricas de CPU, memoria y request rate para optimizar costos y performance.

**Scaling Policies**:

#### Frontend Auto Scaling
```yaml
MinSize: 2 (1 por AZ)
MaxSize: 10 (5 por AZ)
DesiredCapacity: 2

ScalingPolicies:
  ScaleUp:
    Metric: CPUUtilization
    Threshold: 70%
    Action: +2 instances
    Cooldown: 180 seconds

  ScaleDown:
    Metric: CPUUtilization
    Threshold: 30%
    Action: -1 instance
    Cooldown: 300 seconds

  RequestBased:
    Metric: RequestCountPerTarget
    Threshold: 1000 requests/min
    Action: +1 instance
    Cooldown: 120 seconds
```

#### Backend Auto Scaling
```yaml
MinSize: 2 (1 por AZ)
MaxSize: 8 (4 por AZ)
DesiredCapacity: 2

ScalingPolicies:
  ScaleUp:
    Metric: CPUUtilization + MemoryUtilization
    Threshold: 75% (either metric)
    Action: +2 instances
    Cooldown: 180 seconds

  ScaleDown:
    Metric: CPUUtilization
    Threshold: 25%
    Action: -1 instance
    Cooldown: 420 seconds
```

**Predictive Scaling**:
- Machine learning-based forecasting
- Pre-scaling durante traffic patterns conocidos
- Business hours optimization

**Criterios de Aceptación**:
- [ ] Scale-up en <2 minutos
- [ ] Scale-down respecting connection draining
- [ ] Cost efficiency: 40-70% CPU utilization promedio
- [ ] No service disruption durante scaling

**Story Points**: 4 SP

---

### Feature 1.3: Database Multi-AZ with Read Replicas

**Descripción**:
PostgreSQL RDS con Multi-AZ deployment, automated failover y read replicas para distribución de carga.

**Configuration**:
```yaml
Engine: PostgreSQL 16.1
Instance: r6g.xlarge (4 vCPU, 32GB RAM)
Storage: 500GB gp3 SSD
IOPS: 12,000 provisioned
MultiAZ: Enabled
Backup: Automated daily + transaction logs

ReadReplicas:
  Count: 2 (1 por AZ)
  Instance: r6g.large (2 vCPU, 16GB RAM)
  Purpose: Read-heavy queries, reporting, analytics
```

**Connection Pooling**:
- **PgBouncer**: Max 200 connections
- **Session Pooling**: Para transacciones
- **Transaction Pooling**: Para queries read-only

**Performance Optimization**:
- Query caching con Redis
- Prepared statements
- Connection reuse
- Index optimization

**Criterios de Aceptación**:
- [ ] Failover time <60 segundos
- [ ] Zero data loss durante failover
- [ ] Read replica lag <1 segundo
- [ ] Connection pooling efficiency >80%

**Story Points**: 3 SP

---

### Feature 1.4: CDN and Static Asset Delivery

**Descripción**:
CloudFront CDN para distribución global de assets estáticos con cache optimization y compression.

**CloudFront Configuration**:
```yaml
Origins:
  - S3Bucket: gamilit-static-assets
    PathPattern: /static/*
    CachePolicy: Aggressive (1 year)

  - S3Bucket: gamilit-user-uploads
    PathPattern: /uploads/*
    CachePolicy: Standard (7 days)

  - ALB: gamilit-api
    PathPattern: /api/*
    CachePolicy: None (pass-through)

Settings:
  PriceClass: PriceClass_100 (US, Canada, Europe)
  HTTPVersion: HTTP/2 + HTTP/3
  Compression: Enabled (Gzip, Brotli)
  SecurityHeaders: Enabled
```

**Cache Strategy**:
| Content Type | TTL | Invalidation |
|-------------|-----|--------------|
| HTML | 1 hour | On deployment |
| CSS/JS | 1 year | Versioned URLs |
| Images | 30 days | Manual if needed |
| API responses | No cache | N/A |

**Performance Features**:
- **Edge Locations**: 200+ globally
- **Origin Shield**: Reduce origin load
- **Lambda@Edge**: Dynamic content manipulation
- **Signed URLs**: Secure content delivery

**Criterios de Aceptación**:
- [ ] Cache hit rate >85%
- [ ] TTFB <50ms from edge locations
- [ ] Bandwidth cost reduction >30%
- [ ] Compression ratio >60%

**Story Points**: 2 SP

---

## US-007-02: Advanced CI/CD Pipeline

### Feature 2.1: GitHub Actions Multi-Stage Pipeline

**Descripción**:
Pipeline CI/CD completamente automatizado con múltiples stages: build, test, security scan, deploy.

**Pipeline Stages**:

#### Stage 1: Code Quality & Linting
```yaml
name: Code Quality
jobs:
  lint:
    runs-on: ubuntu-latest
    steps:
      - ESLint (frontend)
      - Black/Flake8 (backend)
      - TypeScript compilation check
      - Prettier formatting check

  static-analysis:
    runs-on: ubuntu-latest
    steps:
      - SonarQube analysis
      - Code coverage report (>80%)
      - Complexity metrics
```

#### Stage 2: Automated Testing
```yaml
name: Automated Testing
jobs:
  unit-tests:
    runs-on: ubuntu-latest
    steps:
      - Frontend: Jest + React Testing Library
      - Backend: Pytest with fixtures
      - Coverage threshold: 80%

  integration-tests:
    runs-on: ubuntu-latest
    services:
      postgres: [...]
      redis: [...]
    steps:
      - API integration tests
      - Database migration tests
      - External API mocks

  e2e-tests:
    runs-on: ubuntu-latest
    steps:
      - Playwright tests (critical paths)
      - Visual regression (Percy)
      - Accessibility tests (axe-core)
```

#### Stage 3: Security Scanning
```yaml
name: Security
jobs:
  vulnerability-scan:
    runs-on: ubuntu-latest
    steps:
      - Snyk: Dependency scanning
      - Trivy: Container image scanning
      - OWASP ZAP: Dynamic security testing
      - GitGuardian: Secrets detection

  compliance:
    runs-on: ubuntu-latest
    steps:
      - License compliance check
      - SBOM generation
      - Policy enforcement
```

#### Stage 4: Build & Push
```yaml
name: Build
jobs:
  docker-build:
    runs-on: ubuntu-latest
    steps:
      - Multi-stage Docker build
      - Image optimization (<500MB)
      - Tag with git SHA + semantic version
      - Push to AWS ECR
      - Scan pushed image
```

#### Stage 5: Deployment
```yaml
name: Deploy
jobs:
  deploy-staging:
    runs-on: ubuntu-latest
    environment: staging
    steps:
      - Deploy to staging
      - Smoke tests
      - Integration validation

  deploy-production:
    runs-on: ubuntu-latest
    environment: production
    needs: [deploy-staging]
    steps:
      - Blue-green deployment
      - Health checks
      - Smoke tests
      - Rollback on failure
```

**Criterios de Aceptación**:
- [ ] Pipeline completo en <15 minutos
- [ ] Security scan failing pipeline si critical vulnerabilities
- [ ] Automated rollback en failures
- [ ] Deployment success rate >98%

**Story Points**: 5 SP

---

### Feature 2.2: Blue-Green Deployment Strategy

**Descripción**:
Zero-downtime deployments mediante estrategia blue-green con validation y rollback automático.

**Implementation**:

#### Deployment Process
```
1. Current State:
   ├── Blue Environment: 100% traffic (ACTIVE)
   └── Green Environment: 0% traffic (IDLE)

2. Deploy to Green:
   ├── Pull new Docker images
   ├── Update containers in Green
   ├── Run health checks
   └── Execute smoke tests

3. Traffic Switch (if healthy):
   ├── Route 10% traffic to Green (1 minute)
   ├── Monitor error rates
   ├── Route 50% traffic to Green (2 minutes)
   ├── Monitor all metrics
   └── Route 100% traffic to Green

4. New State:
   ├── Green Environment: 100% traffic (ACTIVE)
   └── Blue Environment: 0% traffic (STANDBY - 30min)
```

#### Health Check Validation
```yaml
HealthChecks:
  - HTTP /health: 200 OK
  - Database connectivity
  - Redis connectivity
  - External API availability
  - Disk space >20%
  - Memory usage <80%

PassCriteria:
  - All health checks passing
  - Error rate <0.5%
  - Latency P95 <300ms
  - No critical logs
```

#### Rollback Automation
```yaml
RollbackTriggers:
  - Error rate >1% for 2 minutes
  - Latency P95 >500ms for 2 minutes
  - Health check failing
  - Critical errors in logs

RollbackProcess:
  1. Stop traffic to Green (immediate)
  2. Route 100% to Blue
  3. Alert team
  4. Preserve Green for debugging
  5. Automated incident creation
```

**Criterios de Aceptación**:
- [ ] Zero downtime durante deployment
- [ ] Rollback completado en <2 minutos
- [ ] Blue environment preserved 30min post-deployment
- [ ] Automated validation passing

**Story Points**: 3 SP

---

### Feature 2.3: Canary Release Automation

**Descripción**:
Gradual rollout de features a subset de usuarios con automated rollback basado en metrics.

**Canary Strategy**:

#### Progressive Rollout
```
Phase 1: Internal Testing (5% - 30 minutes)
├── Route 5% traffic to canary
├── Monitor: Errors, latency, business metrics
├── Validation: Manual approval + metrics
└── Proceed if healthy

Phase 2: Early Adopters (20% - 1 hour)
├── Route 20% traffic to canary
├── Monitor: User feedback, error rates
├── A/B testing metrics collection
└── Proceed if healthy

Phase 3: Broader Release (50% - 2 hours)
├── Route 50% traffic to canary
├── Monitor: All metrics + business KPIs
├── Statistical significance check
└── Proceed if healthy

Phase 4: Full Rollout (100%)
├── Route 100% traffic to canary
├── Canary becomes baseline
└── Retire old version
```

#### Metrics Monitoring
```yaml
CanaryMetrics:
  Technical:
    - Error rate: <0.5% deviation
    - Latency P95: <10% increase
    - CPU/Memory: Within normal range

  Business:
    - Conversion rate: No significant drop
    - User engagement: Within baseline
    - Feature usage: Expected adoption rate

  User Experience:
    - Crash rate: <0.1%
    - API timeouts: <1%
    - User complaints: Monitor support tickets
```

#### Feature Flags Integration
```yaml
FeatureFlags:
  Provider: LaunchDarkly

  Flags:
    - new_matching_algorithm:
        Rollout: Canary-based
        DefaultRule: false
        TargetingRules:
          - Percentage: Based on canary phase
          - UserSegment: Beta testers first

    - enhanced_ui_components:
        Rollout: Canary-based
        KillSwitch: true (instant disable)
```

**Criterios de Aceptación**:
- [ ] Canary automated through all phases
- [ ] Rollback en <1 minuto if metrics degrade
- [ ] Feature flags toggleable independently
- [ ] A/B testing data captured

**Story Points**: 2 SP

---

### Feature 2.4: Container Optimization

**Descripción**:
Multi-stage Docker builds optimizados para tamaño, security y performance.

**Docker Multi-Stage Build**:

#### Frontend Dockerfile
```dockerfile
# Stage 1: Dependencies
FROM node:20-alpine AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production

# Stage 2: Build
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# Stage 3: Production
FROM nginx:alpine AS production
COPY --from=builder /app/build /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
RUN adduser -D -u 1000 nginx-user
USER nginx-user
EXPOSE 8080

# Size: ~50MB (vs 1.2GB unoptimized)
```

#### Backend Dockerfile
```dockerfile
# Stage 1: Dependencies
FROM python:3.11-slim AS deps
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Stage 2: Build
FROM python:3.11-slim AS builder
WORKDIR /app
COPY --from=deps /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY . .
RUN python -m compileall .

# Stage 3: Production
FROM python:3.11-slim AS production
WORKDIR /app
COPY --from=builder /app /app
COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
RUN adduser --disabled-password --uid 1000 app-user
USER app-user
EXPOSE 8000
CMD ["gunicorn", "app:app", "--workers=4", "--worker-class=uvicorn.workers.UvicornWorker"]

# Size: ~200MB (vs 1.5GB unoptimized)
```

**Optimization Techniques**:
- Multi-stage builds para layer caching
- Alpine Linux base images
- .dockerignore exhaustivo
- Dependency caching optimization
- Non-root user execution
- Minimal attack surface

**Security Hardening**:
- No secrets in images
- Read-only file systems
- Drop unnecessary capabilities
- Security scanning en cada build

**Criterios de Aceptación**:
- [ ] Frontend image <100MB
- [ ] Backend image <250MB
- [ ] Build time <5 minutos
- [ ] Zero critical vulnerabilities

**Story Points**: 2 SP

---

## US-007-03: Monitoring and Observability

### Feature 3.1: Application Performance Monitoring (APM)

**Descripción**:
Datadog APM integrado para deep visibility en performance, latency y bottlenecks.

**APM Configuration**:

#### Instrumentation
```yaml
DatadogAPM:
  Service: gamilit-api
  Environment: production
  Version: {git-sha}

  Tracing:
    SampleRate: 100% (production)
    EnableProfiling: true

  Metrics:
    - Request rate
    - Latency (P50, P75, P95, P99)
    - Error rate
    - Apdex score

  Resources:
    - API endpoints
    - Database queries
    - External API calls
    - Background jobs
```

#### Custom Metrics
```python
# Application-level metrics
metrics = [
    'gamilit.cv_upload.count',
    'gamilit.cv_upload.duration',
    'gamilit.matching.score',
    'gamilit.matching.duration',
    'gamilit.job_scraping.count',
    'gamilit.user_sessions.active',
    'gamilit.api.rate_limit.hit',
    'gamilit.cache.hit_rate',
    'gamilit.db.connection_pool.usage',
    'gamilit.queue.job_processing_time',
]
```

#### Service Dependencies Map
```
Frontend (React)
  ├── API Gateway
  │   ├── Auth Service
  │   ├── CV Parser Service
  │   ├── Matching Engine
  │   └── Scraping Service
  ├── PostgreSQL (primary + replicas)
  ├── Redis (cache + sessions)
  ├── S3 (file storage)
  └── External APIs
      ├── LinkedIn API
      ├── Indeed API
      └── Email Service (SendGrid)
```

**Criterios de Aceptación**:
- [ ] APM showing latency por endpoint
- [ ] Service map actualizado automáticamente
- [ ] Custom metrics flowing correctamente
- [ ] Apdex score >0.95

**Story Points**: 4 SP

---

### Feature 3.2: Distributed Tracing

**Descripción**:
End-to-end request tracing across todos los microservicios y dependencias.

**Tracing Implementation**:

#### Trace Context Propagation
```yaml
TraceHeaders:
  - X-Datadog-Trace-Id
  - X-Datadog-Parent-Id
  - X-Datadog-Sampling-Priority
  - X-Request-Id (custom)

Propagation:
  - Frontend → Backend
  - Backend → Database
  - Backend → External APIs
  - Async jobs → Queue → Workers
```

#### Span Attributes
```python
SpanAttributes:
  Common:
    - service.name
    - resource.name
    - span.type
    - env
    - version

  HTTP:
    - http.method
    - http.url
    - http.status_code
    - http.response_size

  Database:
    - db.system
    - db.statement (sanitized)
    - db.operation
    - db.rows_affected

  Custom:
    - user.id
    - tenant.id
    - feature.flag
    - ab.test.variant
```

#### Critical Paths Monitoring
```
User Journey: CV Upload → Matching
├── Span 1: Upload CV (target: <2s)
│   ├── Span 1.1: S3 Upload (<500ms)
│   ├── Span 1.2: CV Parsing (<1s)
│   └── Span 1.3: Store in DB (<100ms)
├── Span 2: Trigger Matching (target: <5s)
│   ├── Span 2.1: Fetch user profile (<50ms)
│   ├── Span 2.2: Query active JDs (<200ms)
│   ├── Span 2.3: ML matching engine (<4s)
│   └── Span 2.4: Store results (<100ms)
└── Span 3: Return results (target: <100ms)

Total Target: <7 seconds end-to-end
```

**Criterios de Aceptación**:
- [ ] 100% trace coverage en critical paths
- [ ] Trace retention 15 días
- [ ] Span attributes comprehensive
- [ ] Cross-service correlation working

**Story Points**: 3 SP

---

### Feature 3.3: Dashboards and Alerting

**Descripción**:
Dashboards comprehensivos y SLA-based alerting con escalation policies.

**Dashboard Structure**:

#### 1. Infrastructure Dashboard
```yaml
Widgets:
  ComputeMetrics:
    - EC2 CPU/Memory utilization (por AZ)
    - Auto Scaling group size
    - ELB request count & latency
    - ELB healthy/unhealthy targets

  DatabaseMetrics:
    - RDS CPU/Memory/IOPS
    - Connection count
    - Replication lag
    - Slow query count

  NetworkMetrics:
    - Data transfer in/out
    - VPC flow logs analysis
    - NAT Gateway bandwidth
    - CloudFront requests/bandwidth
```

#### 2. Application Dashboard
```yaml
Widgets:
  PerformanceMetrics:
    - API request rate (por endpoint)
    - Latency heatmap (P50/P95/P99)
    - Error rate (4xx, 5xx)
    - Apdex score

  BusinessMetrics:
    - Active users (real-time)
    - CV uploads (per hour)
    - Matching jobs completed
    - Scraping jobs status

  ResourceMetrics:
    - Cache hit rate (Redis)
    - Queue depth (background jobs)
    - Database connection pool
    - External API rate limits
```

#### 3. Security Dashboard
```yaml
Widgets:
  SecurityEvents:
    - Failed authentication attempts
    - Rate limit violations
    - WAF blocked requests
    - Suspicious user activity

  ComplianceMetrics:
    - SSL certificate expiry
    - Security scan results
    - Vulnerability count
    - Patch compliance
```

**Alerting Rules**:

#### Critical Alerts (P1 - Immediate)
```yaml
Alerts:
  - Name: API Down
    Condition: Error rate >5% for 2 minutes
    Notification: PagerDuty + Slack + SMS

  - Name: Database Connection Failure
    Condition: Database connection errors >10 in 1 minute
    Notification: PagerDuty + Slack + SMS

  - Name: Disk Space Critical
    Condition: Disk usage >90%
    Notification: PagerDuty + Slack
```

#### High Priority Alerts (P2 - 15min response)
```yaml
Alerts:
  - Name: High Latency
    Condition: P95 latency >500ms for 5 minutes
    Notification: Slack + Email

  - Name: Auto Scaling Max Capacity
    Condition: Auto Scaling at max size for 5 minutes
    Notification: Slack + Email

  - Name: Cache Miss Rate High
    Condition: Cache hit rate <60% for 10 minutes
    Notification: Slack
```

#### Medium Priority Alerts (P3 - 1hr response)
```yaml
Alerts:
  - Name: Slow Queries
    Condition: Query time >1s count >100 in 15 minutes
    Notification: Slack

  - Name: Background Job Backlog
    Condition: Queue depth >1000 for 30 minutes
    Notification: Slack
```

**Escalation Policies**:
```
P1 (Critical):
├── 0 min: On-call DevOps Engineer (PagerDuty)
├── 15 min: Senior SRE (if not acknowledged)
└── 30 min: Engineering Manager

P2 (High):
├── 0 min: Slack alert to #ops-alerts
├── 15 min: Email to on-call
└── 1 hr: Escalate to Senior SRE

P3 (Medium):
├── 0 min: Slack alert to #ops-monitoring
└── 1 hr: Email summary to team
```

**Criterios de Aceptación**:
- [ ] All dashboards operational y actualizados
- [ ] Alert noise ratio <5% false positives
- [ ] Escalation policies tested
- [ ] Runbooks linked en alerts

**Story Points**: 3 SP

---

### Feature 3.4: Error Tracking and Logging

**Descripción**:
Centralized error tracking con Sentry y log aggregation con CloudWatch Logs.

**Sentry Configuration**:
```yaml
Sentry:
  Environment: production
  Release: {git-sha}
  TracesSampleRate: 1.0

  Integrations:
    - React Error Boundary
    - FastAPI exception handler
    - Celery task failures
    - Database query errors

  Enrichment:
    - User context (ID, email)
    - Request context (URL, headers)
    - Environment (browser, OS, device)
    - Custom tags (feature flags, A/B tests)

  Alerts:
    - New error: Immediate Slack notification
    - Error spike: >10 errors in 1 minute
    - Regression: Error reappears after fix
```

**Log Aggregation**:
```yaml
CloudWatchLogs:
  LogGroups:
    - /aws/ecs/gamilit-frontend
    - /aws/ecs/gamilit-backend
    - /aws/rds/gamilit-db
    - /aws/lambda/gamilit-functions

  LogFormat: JSON structured logging

  LogLevels:
    Production:
      - ERROR: Always
      - WARN: Always
      - INFO: Sampled (10%)
      - DEBUG: Disabled

  Retention: 30 days (standard), 90 days (compliance)
```

**Log Structure**:
```json
{
  "timestamp": "2025-10-28T10:30:45.123Z",
  "level": "ERROR",
  "service": "gamilit-api",
  "trace_id": "abc123",
  "span_id": "xyz789",
  "message": "Failed to process CV",
  "context": {
    "user_id": "user_123",
    "cv_id": "cv_456",
    "error": "ParsingException",
    "stack_trace": "..."
  },
  "metadata": {
    "environment": "production",
    "version": "1.2.3",
    "host": "i-0a1b2c3d"
  }
}
```

**Criterios de Aceptación**:
- [ ] Error tracking capturing 100% exceptions
- [ ] Logs searchable en <5 segundos
- [ ] Log retention policies configured
- [ ] Sentry alerts routing correctly

**Story Points**: 2 SP

---

## US-007-04: Disaster Recovery Plan

### Feature 4.1: Automated Backup Strategy

**Descripción**:
Backups automatizados multi-layer con encryption, testing y cross-region replication.

**Backup Configuration**:

#### Database Backups
```yaml
RDS:
  AutomatedBackups:
    Frequency: Continuous (transaction logs)
    RetentionPeriod: 7 days
    BackupWindow: 03:00-04:00 UTC

  Snapshots:
    Schedule: Daily at 02:00 UTC
    Retention: 30 days
    Encryption: AES-256 (KMS)
    CrossRegionCopy: us-west-2 (DR region)

  PointInTimeRecovery:
    Enabled: true
    RecoveryWindow: 5 minutes
```

#### Application Data Backups
```yaml
S3Backups:
  UserUploads:
    Bucket: gamilit-uploads-backup
    Versioning: Enabled
    Replication: Cross-region (us-west-2)
    LifecyclePolicy:
      - Transition to IA: 30 days
      - Transition to Glacier: 90 days
      - Delete: 365 days

  ApplicationData:
    Bucket: gamilit-app-data-backup
    Frequency: Hourly
    Retention: 30 days
    Encryption: SSE-KMS
```

#### Configuration Backups
```yaml
InfrastructureAsCode:
  Repository: GitHub
  Branches:
    - main (production)
    - staging
    - develop
  BackupSchedule: Automated via git

  AWSBackup:
    Service: AWS Backup
    Targets:
      - EBS volumes
      - EC2 AMIs
      - RDS snapshots
      - DynamoDB tables (if used)
    Schedule: Daily
    Retention: 14 days
```

**Backup Testing**:
```yaml
TestingSchedule:
  Frequency: Weekly
  Process:
    1. Select random backup
    2. Restore to isolated environment
    3. Validate data integrity
    4. Verify application functionality
    5. Document results

  SuccessCriteria:
    - Restore time <5 minutes
    - Zero data corruption
    - Application functional
```

**Criterios de Aceptación**:
- [ ] Backups automated y running hourly
- [ ] Cross-region replication functional
- [ ] Backup testing passing weekly
- [ ] RPO <1 minuto validated

**Story Points**: 3 SP

---

### Feature 4.2: Disaster Recovery Procedures

**Descripción**:
Runbooks completos y automation para recovery scenarios con RTO <5min.

**DR Scenarios**:

#### Scenario 1: Single AZ Failure
```yaml
Impact: 50% capacity loss
RTO: <30 seconds (automatic)
RPO: 0 (no data loss)

AutomatedResponse:
  1. Load balancer routes traffic away from failed AZ
  2. Auto Scaling launches instances in healthy AZ
  3. Monitoring alerts team
  4. Traffic balanced to remaining capacity

ManualActions:
  - Investigate root cause
  - Assess if manual scaling needed
  - Monitor performance during recovery
```

#### Scenario 2: Database Failure
```yaml
Impact: Complete service outage
RTO: <60 seconds (automatic)
RPO: <1 minute

AutomatedResponse:
  1. RDS Multi-AZ automatic failover
  2. Connection strings update automatically
  3. Application reconnects within 30 seconds
  4. Monitoring validates connectivity

ManualActions:
  - Verify data integrity
  - Check for any failed transactions
  - Review logs for root cause
```

#### Scenario 3: Complete Region Failure
```yaml
Impact: Total outage
RTO: <5 minutes (manual)
RPO: <1 minute

ManualActions:
  1. Declare disaster (incident commander)
  2. Initiate DR runbook
  3. Launch infrastructure in DR region (us-west-2)
  4. Restore latest database snapshot
  5. Update DNS to DR region
  6. Validate all services healthy
  7. Communicate to users

Automation:
  - Infrastructure launch: Terraform automation
  - Database restore: AWS Backup automation
  - DNS update: Route 53 health check failover
```

#### Scenario 4: Data Corruption
```yaml
Impact: Data integrity issues
RTO: <10 minutes
RPO: Variable (depends on detection time)

ManualActions:
  1. Identify corruption scope
  2. Stop writes to affected tables
  3. Restore from point-in-time backup
  4. Validate data integrity
  5. Resume operations
  6. Post-mortem analysis

Prevention:
  - Database constraints
  - Application-level validation
  - Regular integrity checks
  - Backup testing
```

**Runbook Template**:
```markdown
# DR Runbook: [Scenario Name]

## Detection
- Symptoms: [Observable issues]
- Monitoring Alerts: [Specific alerts]
- Validation: [How to confirm]

## Impact Assessment
- Severity: [Critical/High/Medium]
- Affected Services: [List]
- User Impact: [Description]

## Response Steps
1. [Step 1 with commands]
2. [Step 2 with commands]
3. [Step 3 with commands]

## Validation
- [ ] Service health checks passing
- [ ] Data integrity validated
- [ ] Performance metrics normal

## Rollback
If needed: [Rollback steps]

## Post-Incident
- [ ] Root cause analysis
- [ ] Documentation update
- [ ] Preventive measures
```

**Criterios de Aceptación**:
- [ ] Runbooks for all critical scenarios
- [ ] DR drill completed successfully
- [ ] RTO <5min validated
- [ ] Team trained en procedures

**Story Points**: 3 SP

---

### Feature 4.3: Chaos Engineering

**Descripción**:
Controlled failure injection para validar resiliency y identify weaknesses.

**Chaos Experiments**:

#### Experiment 1: AZ Failure Simulation
```yaml
Name: AZ Outage
Hypothesis: System remains available during single AZ failure
Blast Radius: 50% of instances
Duration: 15 minutes

Steps:
  1. Terminate all instances in us-east-1a
  2. Monitor metrics:
     - Error rate should spike <1% briefly
     - Latency increase <50ms
     - Auto-scaling launches new instances <2min
  3. Validate traffic routing to healthy AZ
  4. Confirm no user-facing impact

Expected Outcome: System handles gracefully
```

#### Experiment 2: Database Latency
```yaml
Name: Database Slow Queries
Hypothesis: Application handles database latency gracefully
Blast Radius: All database connections
Duration: 10 minutes

Steps:
  1. Inject 500ms latency to database queries
  2. Monitor metrics:
     - Request timeout rate
     - Connection pool exhaustion
     - Error messages to users
  3. Validate timeout configurations
  4. Check queue backup

Expected Outcome: Timeouts trigger gracefully, no cascading failures
```

#### Experiment 3: Dependency Failure
```yaml
Name: External API Unavailable
Hypothesis: Circuit breaker prevents cascading failure
Blast Radius: External API calls
Duration: 5 minutes

Steps:
  1. Block traffic to external APIs
  2. Monitor metrics:
     - Circuit breaker opens correctly
     - Fallback logic executes
     - User experience degraded but functional
  3. Validate error messages
  4. Check retry logic

Expected Outcome: Circuit breaker protects system
```

#### Experiment 4: Memory Pressure
```yaml
Name: Memory Leak Simulation
Hypothesis: Auto-scaling responds to memory pressure
Blast Radius: Single instance
Duration: 20 minutes

Steps:
  1. Gradually increase memory usage on one instance
  2. Monitor metrics:
     - Memory utilization alerts
     - Health check failures
     - Instance replacement
  3. Validate auto-scaling response
  4. Confirm traffic routing

Expected Outcome: Instance replaced before OOM, no user impact
```

**Chaos Engineering Schedule**:
```
Weekly (Low Risk):
- Random instance termination
- Network latency injection

Bi-weekly (Medium Risk):
- AZ failure simulation
- Database failover

Monthly (High Risk):
- Complete service degradation
- Regional failure simulation

Quarterly (Comprehensive):
- Full DR drill
- Game day exercises
```

**Criterios de Aceptación**:
- [ ] 4 chaos experiments defined y tested
- [ ] Experiments automated (safe to run)
- [ ] Results documented with improvements
- [ ] Team trained en chaos engineering

**Story Points**: 2 SP

---

## Infrastructure as Code (IaC)

### Terraform Structure

```
infrastructure/
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── compute/
│   │   ├── main.tf (ASG, Launch Templates)
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── database/
│   │   ├── main.tf (RDS Multi-AZ)
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── storage/
│   │   ├── main.tf (S3, EFS)
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── cdn/
│   │   ├── main.tf (CloudFront)
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── monitoring/
│       ├── main.tf (CloudWatch, Datadog)
│       ├── variables.tf
│       └── outputs.tf
├── environments/
│   ├── production/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── terraform.tfvars
│   ├── staging/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── terraform.tfvars
│   └── dr/
│       ├── main.tf
│       ├── variables.tf
│       └── terraform.tfvars
└── README.md
```

**Terraform Best Practices**:
- Remote state in S3 with DynamoDB locking
- Modules for reusability
- Environment-specific configurations
- Automated validation in CI/CD
- Drift detection scheduled daily

---

## Cost Optimization Strategy

### Monthly Cost Breakdown
```
Total: $2,550/month

Compute: $1,400 (55%)
├── EC2 Frontend: $500
├── EC2 Backend: $900

Database: $600 (24%)
├── RDS Primary: $400
└── Read Replicas: $200

Storage & CDN: $350 (14%)
├── S3: $150
└── CloudFront: $200

Networking: $100 (4%)
├── Load Balancers: $80
└── Data Transfer: $20

Monitoring: $100 (4%)
├── CloudWatch: $50
├── Backup: $50
```

### Optimization Opportunities
1. **Reserved Instances**: Save 30-40% on stable workloads
2. **Spot Instances**: Use for non-critical background jobs
3. **Auto-Scaling**: Reduce off-peak capacity
4. **S3 Intelligent-Tiering**: Automatic cost optimization
5. **CloudFront Optimization**: Cache tuning, compression

---

## Success Metrics Summary

| Metric | Target | Measurement Method |
|--------|--------|-------------------|
| **Uptime SLA** | 99.95% | CloudWatch Synthetics |
| **RTO** | <5 minutes | DR drills |
| **RPO** | <1 minute | Backup frequency |
| **Auto-Scaling Time** | <2 minutes | Scale-up events |
| **Deployment Time** | <15 minutes | CI/CD analytics |
| **Deployment Success** | >98% | Pipeline metrics |
| **API Latency P95** | <200ms | APM monitoring |
| **Error Rate** | <0.1% | Application logs |
| **Cache Hit Rate** | >85% | CloudFront metrics |
| **Monthly Cost** | $2,550 | AWS Cost Explorer |

---

**Última Actualización**: 2025-10-28
**Owner**: DevOps Lead
