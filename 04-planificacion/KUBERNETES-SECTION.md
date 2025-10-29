## 4.5 Kubernetes Deployment

### 4.5.1 Overview

Kubernetes deployment provides:
- **High Availability**: Multiple replicas across nodes
- **Auto-scaling**: HPA based on CPU/Memory
- **Self-healing**: Automatic pod restarts
- **Rolling updates**: Zero-downtime deployments
- **Service discovery**: Built-in DNS and load balancing

### 4.5.2 Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                 KUBERNETES CLUSTER (GAMILIT)                     │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │ Ingress Controller (nginx)                                │   │
│  │ - SSL Termination                                        │   │
│  │ - Load Balancing                                         │   │
│  │ - Rate Limiting                                          │   │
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

### 4.5.3 Namespace Structure

```bash
# Create namespaces for different environments
kubectl create namespace gamilit-production
kubectl create namespace gamilit-staging
kubectl create namespace gamilit-development

# Label namespaces
kubectl label namespace gamilit-production environment=production app=gamilit
kubectl label namespace gamilit-staging environment=staging app=gamilit
```

### 4.5.4 Deploy Backend

#### Backend Deployment Manifest

Location: `/k8s/backend/deployment.yaml`

Key features:
- **3 replicas** minimum (HPA can scale to 10)
- **RollingUpdate** strategy (maxSurge: 1, maxUnavailable: 0)
- **Resource limits**: CPU 250m-500m, Memory 512Mi-1Gi
- **Health checks**: Liveness, Readiness, Startup probes
- **Security**: Non-root user, read-only filesystem
- **Init container**: Waits for database before starting

```bash
# Deploy backend
kubectl apply -f k8s/backend/deployment.yaml -n gamilit-production
kubectl apply -f k8s/backend/service.yaml -n gamilit-production
kubectl apply -f k8s/backend/hpa.yaml -n gamilit-production
kubectl apply -f k8s/backend/ingress.yaml -n gamilit-production

# Check deployment
kubectl get all -n gamilit-production -l component=backend

# Watch rollout
kubectl rollout status deployment/gamilit-backend -n gamilit-production

# Check logs
kubectl logs -f deployment/gamilit-backend -n gamilit-production
```

#### Horizontal Pod Autoscaler (HPA)

Location: `/k8s/backend/hpa.yaml`

```yaml
minReplicas: 3
maxReplicas: 10
metrics:
  - CPU: 70%
  - Memory: 80%
```

```bash
# Check HPA status
kubectl get hpa -n gamilit-production

# Describe HPA
kubectl describe hpa gamilit-backend-hpa -n gamilit-production

# Watch autoscaling
kubectl get hpa gamilit-backend-hpa -n gamilit-production --watch
```

#### Ingress Configuration

Location: `/k8s/backend/ingress.yaml`

Features:
- **Domain**: api.gamilit.com
- **TLS**: Let's Encrypt certificate
- **CORS**: Configured for frontend
- **Rate limiting**: 100 req/s
- **Security headers**: X-Frame-Options, X-Content-Type-Options, etc.

```bash
# Apply ingress
kubectl apply -f k8s/backend/ingress.yaml -n gamilit-production

# Check ingress
kubectl get ingress -n gamilit-production

# Describe ingress
kubectl describe ingress gamilit-backend-ingress -n gamilit-production
```

### 4.5.5 Deploy Frontend

```bash
# Deploy frontend
kubectl apply -f k8s/frontend/deployment.yaml -n gamilit-production
kubectl apply -f k8s/frontend/service.yaml -n gamilit-production
kubectl apply -f k8s/frontend/ingress.yaml -n gamilit-production

# Check deployment
kubectl rollout status deployment/gamilit-frontend -n gamilit-production
```

### 4.5.6 Deploy Database (StatefulSet)

**IMPORTANT**: For production, consider using managed databases (AWS RDS, GCP Cloud SQL).

```bash
# Deploy PostgreSQL StatefulSet
kubectl apply -f k8s/database/statefulset.yaml -n gamilit-production

# Wait for database to be ready
kubectl wait --for=condition=ready pod \
  -l app=gamilit,component=database \
  -n gamilit-production \
  --timeout=300s

# Check StatefulSet
kubectl get statefulset gamilit-postgres -n gamilit-production

# Check PVC
kubectl get pvc -n gamilit-production
```

### 4.5.7 Secrets Management

**NEVER commit secrets to Git!**

```bash
# Create database secret
kubectl create secret generic gamilit-db-secret \
  --from-literal=username='gamilit_user' \
  --from-literal=password='STRONG_PASSWORD_HERE' \
  --namespace=gamilit-production

# Create JWT secret
kubectl create secret generic gamilit-jwt-secret \
  --from-literal=jwt_secret="$(openssl rand -base64 32)" \
  --namespace=gamilit-production

# Create Redis secret
kubectl create secret generic gamilit-redis-secret \
  --from-literal=redis_url='redis://:password@gamilit-redis:6379' \
  --namespace=gamilit-production

# Verify secrets
kubectl get secrets -n gamilit-production

# View secret (base64 encoded)
kubectl get secret gamilit-db-secret -n gamilit-production -o yaml
```

#### Sealed Secrets (Recommended for GitOps)

```bash
# Install Sealed Secrets controller
kubectl apply -f https://github.com/bitnami-labs/sealed-secrets/releases/download/v0.24.0/controller.yaml

# Install kubeseal CLI
wget https://github.com/bitnami-labs/sealed-secrets/releases/download/v0.24.0/kubeseal-linux-amd64
sudo install -m 755 kubeseal-linux-amd64 /usr/local/bin/kubeseal

# Create sealed secret
kubectl create secret generic gamilit-db-secret \
  --from-literal=username='gamilit_user' \
  --from-literal=password='STRONG_PASSWORD' \
  --dry-run=client -o yaml | \
  kubeseal --format=yaml > k8s/backend/sealed-secret.yaml

# Commit sealed secret to Git (safe!)
git add k8s/backend/sealed-secret.yaml
git commit -m "Add sealed secret"

# Apply sealed secret
kubectl apply -f k8s/backend/sealed-secret.yaml -n gamilit-production
```

### 4.5.8 Database Migrations

```bash
# Run migrations from backend pod
BACKEND_POD=$(kubectl get pods -n gamilit-production \
  -l app=gamilit,component=backend \
  -o jsonpath='{.items[0].metadata.name}')

kubectl exec -it $BACKEND_POD -n gamilit-production -- npm run migrate

# Check migration logs
kubectl logs $BACKEND_POD -n gamilit-production
```

### 4.5.9 Monitoring & Debugging

#### Check Deployment Status

```bash
# Get all resources
kubectl get all -n gamilit-production

# Get pods with details
kubectl get pods -n gamilit-production -o wide

# Get events
kubectl get events -n gamilit-production --sort-by='.lastTimestamp'
```

#### Logs

```bash
# Backend logs (all pods)
kubectl logs -f -l component=backend -n gamilit-production

# Backend logs (specific pod)
kubectl logs -f gamilit-backend-xxx-xxx -n gamilit-production

# Previous logs (if pod crashed)
kubectl logs --previous gamilit-backend-xxx-xxx -n gamilit-production

# Logs since timestamp
kubectl logs --since=1h -l component=backend -n gamilit-production
```

#### Describe Resources

```bash
# Describe deployment
kubectl describe deployment gamilit-backend -n gamilit-production

# Describe pod
kubectl describe pod gamilit-backend-xxx-xxx -n gamilit-production

# Describe service
kubectl describe service gamilit-backend -n gamilit-production

# Describe ingress
kubectl describe ingress gamilit-backend-ingress -n gamilit-production
```

#### Execute Commands in Pod

```bash
# Interactive shell
kubectl exec -it gamilit-backend-xxx-xxx -n gamilit-production -- /bin/sh

# Run single command
kubectl exec gamilit-backend-xxx-xxx -n gamilit-production -- env

# Database connection test
kubectl exec -it gamilit-backend-xxx-xxx -n gamilit-production -- \
  psql -h gamilit-postgres -U gamilit_user -d gamilit_platform
```

#### Port Forwarding

```bash
# Forward backend port to localhost
kubectl port-forward deployment/gamilit-backend 3006:3006 -n gamilit-production

# Forward database port
kubectl port-forward statefulset/gamilit-postgres 5432:5432 -n gamilit-production

# Test backend locally
curl http://localhost:3006/api/health
```

#### Resource Usage

```bash
# Install metrics-server (if not installed)
kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml

# Pod resource usage
kubectl top pods -n gamilit-production

# Node resource usage
kubectl top nodes

# HPA metrics
kubectl get hpa -n gamilit-production
```

### 4.5.10 Scaling

#### Manual Scaling

```bash
# Scale backend
kubectl scale deployment gamilit-backend --replicas=5 -n gamilit-production

# Scale frontend
kubectl scale deployment gamilit-frontend --replicas=3 -n gamilit-production

# Check scaling
kubectl get pods -n gamilit-production -w
```

#### Auto-scaling (HPA)

```bash
# Edit HPA
kubectl edit hpa gamilit-backend-hpa -n gamilit-production

# Disable HPA temporarily
kubectl delete hpa gamilit-backend-hpa -n gamilit-production

# Re-enable HPA
kubectl apply -f k8s/backend/hpa.yaml -n gamilit-production
```

### 4.5.11 Rolling Updates

```bash
# Update backend image
kubectl set image deployment/gamilit-backend \
  backend=ghcr.io/gamilit/backend:v1.1.0 \
  -n gamilit-production

# Watch rollout
kubectl rollout status deployment/gamilit-backend -n gamilit-production

# Pause rollout
kubectl rollout pause deployment/gamilit-backend -n gamilit-production

# Resume rollout
kubectl rollout resume deployment/gamilit-backend -n gamilit-production

# Check rollout history
kubectl rollout history deployment/gamilit-backend -n gamilit-production
```

### 4.5.12 Rollback

```bash
# Rollback to previous version
kubectl rollout undo deployment/gamilit-backend -n gamilit-production

# Rollback to specific revision
kubectl rollout undo deployment/gamilit-backend \
  --to-revision=2 \
  -n gamilit-production

# Check rollout history
kubectl rollout history deployment/gamilit-backend -n gamilit-production

# Check specific revision
kubectl rollout history deployment/gamilit-backend \
  --revision=3 \
  -n gamilit-production
```

### 4.5.13 Backup & Restore

#### Database Backup

```bash
# Create backup job
kubectl create job gamilit-backup-$(date +%Y%m%d-%H%M%S) \
  --from=cronjob/gamilit-backup \
  -n gamilit-production

# Manual backup
kubectl exec -it statefulset/gamilit-postgres -n gamilit-production -- \
  pg_dump -U gamilit_user gamilit_platform | \
  gzip > backup-$(date +%Y%m%d).sql.gz
```

#### Configuration Backup

```bash
# Export all manifests
kubectl get all -n gamilit-production -o yaml > backup-manifests.yaml

# Export secrets (encrypted)
kubectl get secrets -n gamilit-production -o yaml > backup-secrets.yaml
```

### 4.5.14 Cleanup

```bash
# Delete specific deployment
kubectl delete deployment gamilit-backend -n gamilit-production

# Delete all resources with label
kubectl delete all -l app=gamilit -n gamilit-production

# Delete namespace (WARNING: deletes everything)
kubectl delete namespace gamilit-production
```

### 4.5.15 Automated Deployment Script

Use the provided script for automated deployment:

```bash
# Deploy to staging
./scripts/deployment/deploy-k8s.sh staging

# Deploy to production
./scripts/deployment/deploy-k8s.sh production
```

The script handles:
- Prerequisites check
- Namespace creation
- Secrets verification
- Database deployment
- Backend deployment
- Frontend deployment
- Database migrations
- Health checks
- Status reporting

---
