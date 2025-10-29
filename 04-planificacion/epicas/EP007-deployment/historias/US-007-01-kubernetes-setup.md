# US-007-01: Kubernetes Cluster Setup

## Información Básica

- **ID**: US-007-01
- **Título**: Configuración de Cluster Kubernetes Production-Ready
- **Epic**: EPIC-007 - Deployment & Infrastructure
- **Sprint**: Sprint 8
- **Estimación**: 15 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: ❌ Pendiente

---

## Historia de Usuario

**Como** DevOps Engineer del equipo GAMILIT
**Quiero** configurar un cluster Kubernetes production-ready con alta disponibilidad y auto-scaling
**Para** desplegar y orquestar los contenedores de frontend, backend y base de datos con resiliencia, escalabilidad automática y zero-downtime deployments

---

## Valor de Negocio

### Impacto Operacional
- **Alta Disponibilidad**: Garantizar uptime del 99.5% mediante réplicas múltiples y health checks
- **Escalabilidad Automática**: Responder a demanda variable con HPA (Horizontal Pod Autoscaler)
- **Resiliencia**: Self-healing con restarts automáticos de pods fallidos
- **Eficiencia de Recursos**: Optimización de CPU/memoria con resource limits y requests
- **Gestión Simplificada**: Orquestación centralizada de todos los servicios

### Métricas de Éxito
- **Uptime**: >99.5% disponibilidad del cluster
- **Pod Startup Time**: <30 segundos para frontend, <45 segundos para backend
- **Auto-scaling Response**: <2 minutos para escalar de 3 a 5 pods
- **Recovery Time**: <1 minuto para reiniciar pod fallido
- **Resource Utilization**: CPU 40-70%, Memory <80% en operación normal

---

## Criterios de Aceptación

### CA-01: Instalación y Configuración de Cluster

**Dado** que necesito un cluster Kubernetes funcional
**Cuando** realizo la instalación
**Entonces** el sistema debe:
- Instalar Kubernetes 1.28+ (Minikube para local, K3s para VM, o Managed para cloud)
- Configurar kubectl con acceso al cluster
- Verificar que todos los nodos estén en estado `Ready`
- Configurar networking plugin (Calico/Flannel)
- Validar conectividad entre pods
- Documentar proceso de instalación con comandos exactos

**Opciones de Instalación**:
```bash
# Opción 1: Minikube (Desarrollo local)
minikube start --cpus=4 --memory=8192 --driver=docker

# Opción 2: K3s (VM/Servidor ligero)
curl -sfL https://get.k3s.io | sh -

# Opción 3: Managed Kubernetes (Recomendado para producción)
# - Google GKE
# - AWS EKS
# - Azure AKS
# - DigitalOcean Kubernetes
```

### CA-02: Creación de Namespaces

**Dado** que necesito separar ambientes
**Cuando** configuro los namespaces
**Entonces** el sistema debe crear:
- `gamilit-production`: Ambiente de producción
- `gamilit-staging`: Ambiente de staging/QA
- `gamilit-development`: Ambiente de desarrollo

**Con labels apropiados**:
```bash
kubectl label namespace gamilit-production environment=production app=gamilit
kubectl label namespace gamilit-staging environment=staging app=gamilit
kubectl label namespace gamilit-development environment=development app=gamilit
```

### CA-03: Instalación de Ingress Controller

**Dado** que necesito exponer servicios HTTP/HTTPS
**Cuando** instalo el Ingress Controller
**Entonces** el sistema debe:
- Instalar Nginx Ingress Controller
- Configurar LoadBalancer o MetalLB (on-premise)
- Obtener IP externa funcional
- Configurar SSL/TLS con cert-manager (Let's Encrypt)
- Validar que el Ingress resuelve requests HTTP/HTTPS

**Comandos de Instalación**:
```bash
# Instalar Nginx Ingress Controller
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.9.0/deploy/static/provider/cloud/deploy.yaml

# Para Minikube
minikube addons enable ingress

# Verificar instalación
kubectl get pods -n ingress-nginx
kubectl get svc -n ingress-nginx
```

### CA-04: Deploy de Backend con Deployment y Service

**Dado** que tengo imágenes Docker del backend
**Cuando** despliego el backend en Kubernetes
**Entonces** el sistema debe:
- Crear Deployment con 3 réplicas mínimas
- Configurar RollingUpdate strategy (maxSurge: 1, maxUnavailable: 0)
- Definir resource requests/limits (CPU: 250m-500m, Mem: 512Mi-1Gi)
- Implementar liveness, readiness y startup probes
- Crear Service tipo ClusterIP
- Configurar variables de entorno desde ConfigMap/Secrets
- Usar init container para esperar a la base de datos

**Manifest de Deployment** (`k8s/backend/deployment.yaml`):
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gamilit-backend
  namespace: gamilit-production
  labels:
    app: gamilit
    component: backend
spec:
  replicas: 3
  selector:
    matchLabels:
      app: gamilit
      component: backend
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 1
      maxUnavailable: 0
  template:
    metadata:
      labels:
        app: gamilit
        component: backend
    spec:
      initContainers:
      - name: wait-for-db
        image: busybox:1.36
        command: ['sh', '-c', 'until nc -z gamilit-postgres 5432; do echo waiting for db; sleep 2; done;']
      containers:
      - name: backend
        image: ghcr.io/gamilit/backend:latest
        ports:
        - containerPort: 3006
          name: http
        env:
        - name: NODE_ENV
          value: "production"
        - name: PORT
          value: "3006"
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
        resources:
          requests:
            cpu: 250m
            memory: 512Mi
          limits:
            cpu: 500m
            memory: 1Gi
        livenessProbe:
          httpGet:
            path: /api/health
            port: 3006
          initialDelaySeconds: 30
          periodSeconds: 10
          timeoutSeconds: 5
          failureThreshold: 3
        readinessProbe:
          httpGet:
            path: /api/health
            port: 3006
          initialDelaySeconds: 10
          periodSeconds: 5
          timeoutSeconds: 3
          failureThreshold: 2
        startupProbe:
          httpGet:
            path: /api/health
            port: 3006
          initialDelaySeconds: 0
          periodSeconds: 5
          timeoutSeconds: 3
          failureThreshold: 30
```

**Service** (`k8s/backend/service.yaml`):
```yaml
apiVersion: v1
kind: Service
metadata:
  name: gamilit-backend
  namespace: gamilit-production
  labels:
    app: gamilit
    component: backend
spec:
  type: ClusterIP
  selector:
    app: gamilit
    component: backend
  ports:
  - port: 3006
    targetPort: 3006
    protocol: TCP
    name: http
```

### CA-05: Deploy de Frontend con Deployment y Service

**Dado** que tengo imágenes Docker del frontend
**Cuando** despliego el frontend en Kubernetes
**Entonces** el sistema debe:
- Crear Deployment con 2 réplicas mínimas
- Configurar resource requests/limits (CPU: 100m-200m, Mem: 128Mi-256Mi)
- Implementar probes de health
- Crear Service tipo ClusterIP
- Servir archivos estáticos con Nginx

**Manifest de Deployment** (`k8s/frontend/deployment.yaml`):
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: gamilit-frontend
  namespace: gamilit-production
  labels:
    app: gamilit
    component: frontend
spec:
  replicas: 2
  selector:
    matchLabels:
      app: gamilit
      component: frontend
  template:
    metadata:
      labels:
        app: gamilit
        component: frontend
    spec:
      containers:
      - name: frontend
        image: ghcr.io/gamilit/frontend:latest
        ports:
        - containerPort: 80
          name: http
        resources:
          requests:
            cpu: 100m
            memory: 128Mi
          limits:
            cpu: 200m
            memory: 256Mi
        livenessProbe:
          httpGet:
            path: /
            port: 80
          initialDelaySeconds: 10
          periodSeconds: 10
        readinessProbe:
          httpGet:
            path: /
            port: 80
          initialDelaySeconds: 5
          periodSeconds: 5
```

### CA-06: Configuración de Ingress para Routing

**Dado** que tengo servicios de frontend y backend
**Cuando** configuro el Ingress
**Entonces** el sistema debe:
- Exponer frontend en `https://gamilit.com`
- Exponer backend en `https://api.gamilit.com`
- Configurar TLS/SSL automático
- Implementar rate limiting básico
- Configurar CORS headers
- Redireccionar HTTP a HTTPS

**Manifest de Ingress** (`k8s/ingress.yaml`):
```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: gamilit-ingress
  namespace: gamilit-production
  annotations:
    cert-manager.io/cluster-issuer: "letsencrypt-prod"
    nginx.ingress.kubernetes.io/ssl-redirect: "true"
    nginx.ingress.kubernetes.io/rate-limit: "100"
    nginx.ingress.kubernetes.io/enable-cors: "true"
    nginx.ingress.kubernetes.io/cors-allow-origin: "https://gamilit.com"
spec:
  ingressClassName: nginx
  tls:
  - hosts:
    - gamilit.com
    - api.gamilit.com
    secretName: gamilit-tls-secret
  rules:
  - host: gamilit.com
    http:
      paths:
      - path: /
        pathType: Prefix
        backend:
          service:
            name: gamilit-frontend
            port:
              number: 80
  - host: api.gamilit.com
    http:
      paths:
      - path: /
        pathType: Prefix
        backend:
          service:
            name: gamilit-backend
            port:
              number: 3006
```

### CA-07: Horizontal Pod Autoscaler (HPA)

**Dado** que necesito escalabilidad automática
**Cuando** la carga aumenta o disminuye
**Entonces** el sistema debe:
- Escalar backend entre 3-10 réplicas basado en CPU (>70%) y Memory (>80%)
- Escalar frontend entre 2-5 réplicas basado en CPU (>70%)
- Responder a cambios de carga en <2 minutos
- Documentar métricas de scaling en dashboards

**HPA para Backend** (`k8s/backend/hpa.yaml`):
```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: gamilit-backend-hpa
  namespace: gamilit-production
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: gamilit-backend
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
  behavior:
    scaleDown:
      stabilizationWindowSeconds: 300
      policies:
      - type: Percent
        value: 50
        periodSeconds: 60
    scaleUp:
      stabilizationWindowSeconds: 0
      policies:
      - type: Percent
        value: 100
        periodSeconds: 30
```

**HPA para Frontend** (`k8s/frontend/hpa.yaml`):
```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: gamilit-frontend-hpa
  namespace: gamilit-production
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: gamilit-frontend
  minReplicas: 2
  maxReplicas: 5
  metrics:
  - type: Resource
    resource:
      name: cpu
      target:
        type: Utilization
        averageUtilization: 70
```

### CA-08: Secrets Management

**Dado** que necesito almacenar credenciales de forma segura
**Cuando** configuro secrets
**Entonces** el sistema debe:
- Crear secrets para base de datos (username, password, database)
- Crear secrets para JWT (jwt_secret)
- Crear secrets para Redis (opcional)
- NUNCA commitear secrets en Git
- Documentar proceso de rotación de secrets

**Comandos**:
```bash
# Crear secret para base de datos
kubectl create secret generic gamilit-db-secret \
  --from-literal=username='gamilit_user' \
  --from-literal=password='STRONG_PASSWORD_HERE' \
  --from-literal=database='gamilit_platform' \
  --namespace=gamilit-production

# Crear secret para JWT
kubectl create secret generic gamilit-jwt-secret \
  --from-literal=jwt_secret="$(openssl rand -base64 32)" \
  --namespace=gamilit-production

# Verificar secrets
kubectl get secrets -n gamilit-production
```

**Alternativa: Sealed Secrets (Recomendado para GitOps)**:
```bash
# Instalar Sealed Secrets Controller
kubectl apply -f https://github.com/bitnami-labs/sealed-secrets/releases/download/v0.24.0/controller.yaml

# Crear sealed secret (puede commitearse a Git)
kubectl create secret generic gamilit-db-secret \
  --from-literal=username='gamilit_user' \
  --from-literal=password='STRONG_PASSWORD' \
  --dry-run=client -o yaml | \
  kubeseal --format=yaml > k8s/backend/sealed-secret.yaml
```

### CA-09: ConfigMaps para Configuración

**Dado** que necesito configuración no sensible
**Cuando** creo ConfigMaps
**Entonces** el sistema debe:
- Crear ConfigMap con variables de ambiente (NODE_ENV, PORT, etc.)
- Referenciar ConfigMap en Deployments
- Permitir actualizaciones sin rebuild de imágenes

**ConfigMap** (`k8s/backend/configmap.yaml`):
```yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: gamilit-backend-config
  namespace: gamilit-production
data:
  NODE_ENV: "production"
  PORT: "3006"
  LOG_LEVEL: "info"
  LOG_FORMAT: "json"
  API_DOCS_ENABLED: "false"
  CORS_ORIGIN: "https://gamilit.com"
```

### CA-10: Persistent Volume Claims (PVC)

**Dado** que necesito almacenamiento persistente para PostgreSQL
**Cuando** creo PVC
**Entonces** el sistema debe:
- Crear PVC de 100Gi para PostgreSQL
- Configurar StorageClass apropiado
- Validar que PVC se une a PV correctamente
- Configurar backup policy para volúmenes

**PVC** (`k8s/database/pvc.yaml`):
```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: postgres-pvc
  namespace: gamilit-production
spec:
  accessModes:
  - ReadWriteOnce
  resources:
    requests:
      storage: 100Gi
  storageClassName: standard  # Ajustar según cloud provider
```

---

## Notas Técnicas

### Arquitectura de Cluster

#### Topología de Nodos (Ejemplo Managed Kubernetes)
```
Control Plane (Managed)
    ↓
Worker Nodes (2-3 nodes)
    ↓
Pods (Frontend + Backend + Database)
```

#### Network Architecture
```
Internet
    ↓
LoadBalancer / Ingress Controller
    ↓
Ingress Resource
    ↓
    ├─→ Frontend Service (ClusterIP) → Frontend Pods
    │
    └─→ Backend Service (ClusterIP) → Backend Pods
             ↓
        PostgreSQL Service (ClusterIP) → PostgreSQL StatefulSet
```

### Resource Planning

#### Por Ambiente

**Production**:
- Frontend: 2 pods × (100m CPU, 128Mi RAM) = 200m CPU, 256Mi RAM
- Backend: 3 pods × (250m CPU, 512Mi RAM) = 750m CPU, 1.5Gi RAM
- PostgreSQL: 1 pod × (500m CPU, 1Gi RAM) = 500m CPU, 1Gi RAM
- **Total Requests**: ~1.5 CPU, ~2.7Gi RAM
- **Recomendado**: Cluster con 2-3 nodes (2 vCPU, 4Gi RAM cada uno)

**Staging**:
- Frontend: 1 pod, Backend: 2 pods, PostgreSQL: 1 pod
- **Total Requests**: ~1 CPU, ~2Gi RAM

**Development**:
- Minimal: 1 pod cada uno
- **Total Requests**: ~0.5 CPU, ~1.5Gi RAM

### Health Check Strategy

#### Liveness Probe
- **Propósito**: Detectar si container está "vivo" (funcionando)
- **Acción si falla**: Kubernetes reinicia el container
- **Configuración**: HTTP GET `/api/health` cada 10s, timeout 5s

#### Readiness Probe
- **Propósito**: Detectar si container está listo para recibir tráfico
- **Acción si falla**: Kubernetes quita el pod del Service (no recibe requests)
- **Configuración**: HTTP GET `/api/health` cada 5s, timeout 3s

#### Startup Probe
- **Propósito**: Dar tiempo de inicialización a aplicaciones lentas
- **Acción si falla**: Kubernetes reinicia el container después de 30 intentos
- **Configuración**: HTTP GET `/api/health` cada 5s, max 150s (30 × 5s)

### Rolling Update Strategy

```yaml
strategy:
  type: RollingUpdate
  rollingUpdate:
    maxSurge: 1        # Máximo 1 pod extra durante deploy
    maxUnavailable: 0  # Siempre mantener mínimo de réplicas disponibles
```

**Ventajas**:
- Zero-downtime deployments
- Rollback automático si healthchecks fallan
- Control gradual de despliegue

**Proceso**:
1. Kubernetes crea 1 pod nuevo con nueva imagen
2. Espera a que pase readinessProbe
3. Termina 1 pod viejo
4. Repite hasta completar todas las réplicas

### Monitoring y Logging

#### Métricas de Kubernetes a Monitorear
```bash
# Instalar metrics-server
kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml

# Ver métricas de pods
kubectl top pods -n gamilit-production

# Ver métricas de nodos
kubectl top nodes

# Ver estado de HPA
kubectl get hpa -n gamilit-production --watch
```

#### Logs Centralizados
```bash
# Ver logs de todos los pods de backend
kubectl logs -f -l component=backend -n gamilit-production

# Ver logs de pod específico
kubectl logs -f gamilit-backend-xxx-xxx -n gamilit-production

# Ver logs previos (si pod crasheó)
kubectl logs --previous gamilit-backend-xxx-xxx -n gamilit-production
```

### Security Best Practices

#### Network Policies (Futuro)
```yaml
# Restringir acceso a base de datos solo desde backend
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: postgres-allow-backend
  namespace: gamilit-production
spec:
  podSelector:
    matchLabels:
      component: database
  policyTypes:
  - Ingress
  ingress:
  - from:
    - podSelector:
        matchLabels:
          component: backend
    ports:
    - protocol: TCP
      port: 5432
```

#### Pod Security Standards
```yaml
# Ejecutar como usuario no-root
securityContext:
  runAsNonRoot: true
  runAsUser: 1000
  fsGroup: 1000
  readOnlyRootFilesystem: true
```

#### Resource Quotas (Opcional)
```yaml
apiVersion: v1
kind: ResourceQuota
metadata:
  name: gamilit-quota
  namespace: gamilit-production
spec:
  hard:
    requests.cpu: "4"
    requests.memory: 8Gi
    limits.cpu: "8"
    limits.memory: 16Gi
    persistentvolumeclaims: "5"
```

---

## Mockups y Diagramas

### Diagrama de Arquitectura Kubernetes

```
┌─────────────────────────────────────────────────────────────────┐
│                    KUBERNETES CLUSTER (GAMILIT)                  │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │ Ingress Controller (nginx)                                │   │
│  │ - SSL Termination (Let's Encrypt)                        │   │
│  │ - Load Balancing                                         │   │
│  │ - Rate Limiting (100 req/s)                              │   │
│  └────────────────┬─────────────────────────────────────────┘   │
│                   │                                              │
│      ┌────────────┴────────────┐                                │
│      │                         │                                │
│      ▼                         ▼                                │
│  ┌────────────┐          ┌────────────┐                         │
│  │  Frontend  │          │  Backend   │                         │
│  │  Service   │          │  Service   │                         │
│  │ (ClusterIP)│          │ (ClusterIP)│                         │
│  └─────┬──────┘          └─────┬──────┘                         │
│        │                       │                                │
│        ▼                       ▼                                │
│  ┌─────────────────┐    ┌──────────────────┐                   │
│  │ Frontend Pods   │    │  Backend Pods    │                   │
│  │ (2-5 replicas)  │    │  (3-10 replicas) │                   │
│  │                 │    │                  │                   │
│  │ - Nginx         │    │ - Node.js        │                   │
│  │ - React SPA     │    │ - Express API    │                   │
│  │                 │    │                  │                   │
│  │ CPU: 100-200m   │    │ CPU: 250-500m    │                   │
│  │ Mem: 128-256Mi  │    │ Mem: 512Mi-1Gi   │                   │
│  └─────────────────┘    └────────┬─────────┘                   │
│                                  │                              │
│                                  ▼                              │
│                          ┌──────────────┐                       │
│                          │  PostgreSQL  │                       │
│                          │ StatefulSet  │                       │
│                          │              │                       │
│                          │ PVC: 100Gi   │                       │
│                          └──────────────┘                       │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

### Flujo de Request HTTP

```
User Browser
    ↓
[HTTPS Request to gamilit.com]
    ↓
Ingress Controller (Nginx)
    ↓
Frontend Service → Frontend Pod
    ↓
[API call to api.gamilit.com/api/users]
    ↓
Ingress Controller (Nginx)
    ↓
Backend Service → Backend Pod
    ↓
PostgreSQL Service → PostgreSQL StatefulSet
    ↓
[Query Database]
    ↓
Response ← → ← → ← → ←
```

---

## Definición de Terminado (DoD)

### Instalación y Configuración
- [ ] Cluster Kubernetes 1.28+ instalado y funcional
- [ ] kubectl configurado y conectado al cluster
- [ ] Todos los nodos en estado `Ready`
- [ ] Namespaces creados (production, staging, development)
- [ ] Networking plugin configurado (Calico/Flannel)

### Ingress y Networking
- [ ] Nginx Ingress Controller instalado
- [ ] LoadBalancer/MetalLB configurado
- [ ] IP externa asignada y funcional
- [ ] cert-manager instalado para SSL/TLS
- [ ] Ingress configurado para frontend y backend
- [ ] HTTPS funcionando con certificados válidos

### Deployments
- [ ] Backend Deployment con 3 réplicas funcionando
- [ ] Frontend Deployment con 2 réplicas funcionando
- [ ] Health checks (liveness, readiness, startup) configurados
- [ ] Resource requests/limits definidos
- [ ] RollingUpdate strategy implementada
- [ ] Init containers funcionando (wait-for-db)

### Services
- [ ] Backend Service (ClusterIP) expuesto en puerto 3006
- [ ] Frontend Service (ClusterIP) expuesto en puerto 80
- [ ] Services resolviendo correctamente en DNS interno

### Auto-scaling
- [ ] HPA configurado para backend (3-10 réplicas)
- [ ] HPA configurado para frontend (2-5 réplicas)
- [ ] Metrics-server instalado y funcional
- [ ] Scaling respondiendo a carga en <2 minutos

### Secrets y ConfigMaps
- [ ] Secrets creados para DB, JWT, Redis
- [ ] ConfigMaps creados para configuración
- [ ] Secrets NO commiteados en Git
- [ ] Sealed Secrets configurado (opcional)

### Storage
- [ ] PVC creado para PostgreSQL (100Gi)
- [ ] StorageClass configurado apropiadamente
- [ ] PVC bound a PV correctamente

### Testing
- [ ] Pods iniciando correctamente (<30s frontend, <45s backend)
- [ ] Health checks pasando consistentemente
- [ ] Ingress resolviendo requests HTTP/HTTPS
- [ ] Auto-scaling testeado con carga simulada
- [ ] Rolling update testeado sin downtime
- [ ] Rollback testeado exitosamente

### Documentación
- [ ] Documentación de instalación de cluster
- [ ] Documentación de comandos kubectl comunes
- [ ] Runbook de troubleshooting
- [ ] Diagrama de arquitectura actualizado
- [ ] Guía de secrets management
- [ ] Procedimientos de rollback documentados

### Monitoring
- [ ] Metrics-server configurado
- [ ] `kubectl top` funcionando
- [ ] Logs centralizados accesibles
- [ ] Dashboards básicos de Kubernetes

---

## Dependencias

### Depende de (Bloqueantes)
- **Infraestructura Base**: Servidor/VM o cuenta de cloud provider (AWS/GCP/Azure/DO)
- **Docker Images**: US-007-02 (Docker Containerization) - imágenes publicadas en registry
- **Dominios DNS**: Configuración de DNS apuntando a LoadBalancer IP

### Bloquea a (Posteriores)
- **US-007-03**: Database Migration & Backup - requiere cluster funcional
- **US-007-04**: CI/CD Pipeline - requiere cluster para deployments
- **Deployment de Features**: Todos los EPICs 003-006 requieren Kubernetes para deploy

### Relacionadas
- **US-007-02**: Docker Containerization - proporciona las imágenes a deployar
- **Documentación**: KUBERNETES-SECTION.md - referencia técnica detallada

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Complejidad de Kubernetes para equipo sin experiencia | Alta | Alto | Training + documentación exhaustiva + usar Managed K8s |
| Cluster instala pero pods no inician | Media | Alto | Validar recursos del servidor/VM, revisar logs detalladamente |
| Networking issues entre pods | Media | Medio | Usar networking plugin estable (Calico), troubleshoot con busybox |
| LoadBalancer no obtiene IP externa (on-premise) | Alta | Alto | Usar MetalLB, documentar configuración alternativa con NodePort |
| Recursos insuficientes en nodos | Media | Alto | Resource planning detallado, monitoring de utilización |
| Secrets expuestos en Git | Baja | Crítico | Implementar Sealed Secrets, code review estricto |

---

## Estimación Detallada

### Desglose de Tareas (15 SP = 3 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Instalación de Kubernetes (Minikube/K3s/Managed) | 4h | DevOps Engineer |
| Configuración de kubectl y networking | 2h | DevOps Engineer |
| Creación de namespaces y estructura base | 1h | DevOps Engineer |
| Instalación de Nginx Ingress Controller | 3h | DevOps Engineer |
| Configuración de cert-manager + SSL | 3h | DevOps Engineer |
| Creación de manifests de Backend (Deployment, Service, HPA) | 4h | DevOps Engineer |
| Creación de manifests de Frontend (Deployment, Service, HPA) | 3h | DevOps Engineer |
| Configuración de Secrets y ConfigMaps | 2h | DevOps Engineer |
| Configuración de Ingress con routing | 3h | DevOps Engineer |
| Testing de health checks y probes | 2h | DevOps Engineer |
| Testing de auto-scaling con carga | 3h | DevOps + Backend |
| Testing de rolling updates y rollback | 3h | DevOps Engineer |
| Instalación de metrics-server | 1h | DevOps Engineer |
| Documentación técnica y runbooks | 6h | DevOps Engineer |
| **TOTAL** | **40h** | **~3 días** |

### Suposiciones
- Usar Managed Kubernetes (GKE/EKS/AKS) para simplificar instalación
- Equipo tiene acceso a cloud provider con créditos
- Docker images ya están disponibles en registry (US-007-02)
- DNS y dominios ya configurados

---

## Progreso

### Estado Actual: ❌ PENDIENTE

**Cluster**: 0%
- [ ] Instalación
- [ ] Configuración de kubectl
- [ ] Namespaces

**Ingress**: 0%
- [ ] Nginx Ingress Controller
- [ ] LoadBalancer
- [ ] SSL/TLS

**Deployments**: 0%
- [ ] Backend Deployment
- [ ] Frontend Deployment
- [ ] Services

**Auto-scaling**: 0%
- [ ] HPA Backend
- [ ] HPA Frontend
- [ ] Metrics-server

**Seguridad**: 0%
- [ ] Secrets
- [ ] ConfigMaps

**Documentación**: 0%
- [ ] Runbooks
- [ ] Troubleshooting

---

## Comandos Útiles

### Instalación y Setup

```bash
# Verificar versión de Kubernetes
kubectl version --short

# Verificar estado de nodos
kubectl get nodes

# Ver todos los recursos
kubectl get all -n gamilit-production

# Aplicar manifests
kubectl apply -f k8s/backend/
kubectl apply -f k8s/frontend/
kubectl apply -f k8s/ingress.yaml

# Ver logs
kubectl logs -f deployment/gamilit-backend -n gamilit-production

# Describe para debugging
kubectl describe pod gamilit-backend-xxx -n gamilit-production

# Port forward para testing local
kubectl port-forward deployment/gamilit-backend 3006:3006 -n gamilit-production

# Scaling manual
kubectl scale deployment gamilit-backend --replicas=5 -n gamilit-production

# Rollout status
kubectl rollout status deployment/gamilit-backend -n gamilit-production

# Rollback
kubectl rollout undo deployment/gamilit-backend -n gamilit-production
```

---

## Tags

#kubernetes #deployment #infrastructure #devops #orchestration #k8s #ingress #hpa #autoscaling #production #pending

---

## Referencias

- [Kubernetes Official Documentation](https://kubernetes.io/docs/)
- [Nginx Ingress Controller](https://kubernetes.github.io/ingress-nginx/)
- [Horizontal Pod Autoscaler](https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/)
- [KUBERNETES-SECTION.md](../../../KUBERNETES-SECTION.md)
- [DEPLOYMENT-GUIDE.md](../../../DEPLOYMENT-GUIDE.md)
- [cert-manager Documentation](https://cert-manager.io/docs/)
- [Sealed Secrets](https://github.com/bitnami-labs/sealed-secrets)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: DevOps Lead - Equipo GAMILIT
**Revisado por**: Tech Lead, Platform Architect
**Estado**: Pendiente de inicio en Sprint 8
