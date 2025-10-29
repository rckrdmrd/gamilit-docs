# US-007-04: CI/CD Pipeline Automation

## Información Básica

- **ID**: US-007-04
- **Título**: Automated CI/CD Pipeline with GitHub Actions
- **Epic**: EPIC-007 - Deployment & Infrastructure
- **Sprint**: Sprint 9-10
- **Estimación**: 16 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: ❌ Pendiente

---

## Historia de Usuario

**Como** DevOps Engineer y Software Developer del equipo GAMILIT
**Quiero** implementar pipelines CI/CD completamente automatizados con GitHub Actions
**Para** garantizar builds consistentes, testing automático, security scanning, deployments sin errores a staging/producción, y capacidad de rollback rápido, reduciendo el Mean Time to Deploy (MTTD) a <15 minutos

---

## Valor de Negocio

### Impacto Operacional
- **Velocidad de Entrega**: Deploy frequency >2x/día en staging
- **Calidad**: Automated testing + security scanning previenen bugs
- **Consistencia**: Mismos pasos siempre, sin variación humana
- **Rollback Rápido**: Automated rollback en caso de fallos
- **Visibilidad**: Dashboards de deployment status

### Métricas de Éxito
- **Mean Time to Deploy (MTTD)**: <15 minutos (código → producción)
- **Build Success Rate**: >95%
- **Deployment Success Rate**: >98%
- **Time to Rollback**: <5 minutos
- **Security Scan Time**: <3 minutos
- **Zero Critical Vulnerabilities**: En producción

---

## Criterios de Aceptación

### CA-01: CI Pipeline - Build & Test

**Dado** que un desarrollador hace push a GitHub
**Cuando** se dispara el workflow de CI
**Entonces** el sistema debe:
- Ejecutar en cada push a cualquier branch
- Instalar dependencias (npm ci)
- Ejecutar linter (ESLint)
- Ejecutar tests unitarios
- Ejecutar tests de integración
- Generar coverage report
- Comentar en PR con resultados
- Fallar si cobertura <80%

**GitHub Actions Workflow** (`.github/workflows/ci.yml`):
```yaml
name: CI - Build & Test

on:
  push:
    branches: ['**']
  pull_request:
    branches: [main, develop]

jobs:
  # ======================================
  # Backend CI
  # ======================================
  backend-ci:
    name: Backend - Build & Test
    runs-on: ubuntu-latest
    timeout-minutes: 15

    services:
      postgres:
        image: postgres:16-alpine
        env:
          POSTGRES_DB: glit_platform_test
          POSTGRES_USER: test_user
          POSTGRES_PASSWORD: test_password
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 5432:5432

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
          cache-dependency-path: backend/package-lock.json

      - name: Install dependencies
        working-directory: backend
        run: npm ci

      - name: Run linter
        working-directory: backend
        run: npm run lint

      - name: Run type check
        working-directory: backend
        run: npm run type-check

      - name: Run database migrations
        working-directory: backend
        env:
          NODE_ENV: test
          DB_HOST: localhost
          DB_PORT: 5432
          DB_NAME: glit_platform_test
          DB_USER: test_user
          DB_PASSWORD: test_password
        run: npm run migrate:latest

      - name: Run unit tests
        working-directory: backend
        env:
          NODE_ENV: test
          DB_HOST: localhost
          DB_PORT: 5432
          DB_NAME: glit_platform_test
          DB_USER: test_user
          DB_PASSWORD: test_password
        run: npm run test:unit

      - name: Run integration tests
        working-directory: backend
        env:
          NODE_ENV: test
          DB_HOST: localhost
          DB_PORT: 5432
          DB_NAME: glit_platform_test
          DB_USER: test_user
          DB_PASSWORD: test_password
        run: npm run test:integration

      - name: Generate coverage report
        working-directory: backend
        run: npm run test:coverage

      - name: Upload coverage to Codecov
        uses: codecov/codecov-action@v3
        with:
          files: backend/coverage/coverage-final.json
          flags: backend
          fail_ci_if_error: true

      - name: Check coverage threshold
        working-directory: backend
        run: |
          COVERAGE=$(cat coverage/coverage-summary.json | jq '.total.lines.pct')
          if (( $(echo "$COVERAGE < 80" | bc -l) )); then
            echo "❌ Coverage $COVERAGE% is below 80%"
            exit 1
          fi
          echo "✅ Coverage: $COVERAGE%"

  # ======================================
  # Frontend CI
  # ======================================
  frontend-ci:
    name: Frontend - Build & Test
    runs-on: ubuntu-latest
    timeout-minutes: 15

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
          cache-dependency-path: frontend/package-lock.json

      - name: Install dependencies
        working-directory: frontend
        run: npm ci

      - name: Run linter
        working-directory: frontend
        run: npm run lint

      - name: Run type check
        working-directory: frontend
        run: npm run type-check

      - name: Run unit tests
        working-directory: frontend
        run: npm run test:unit

      - name: Build production bundle
        working-directory: frontend
        run: npm run build

      - name: Check bundle size
        working-directory: frontend
        run: |
          SIZE=$(du -sm dist | cut -f1)
          if [ $SIZE -gt 10 ]; then
            echo "⚠️  Warning: Bundle size is ${SIZE}MB (target <10MB)"
          fi
          echo "Bundle size: ${SIZE}MB"

      - name: Upload build artifacts
        uses: actions/upload-artifact@v3
        with:
          name: frontend-build
          path: frontend/dist
          retention-days: 7
```

### CA-02: Security Scanning con Snyk y Trivy

**Dado** que construyo imágenes Docker
**Cuando** ejecuto security scan
**Entonces** el sistema debe:
- Escanear dependencias con Snyk
- Escanear imágenes Docker con Trivy
- Detectar vulnerabilidades críticas y altas
- Fallar pipeline si hay vulnerabilidades críticas
- Generar reporte de seguridad

**Security Scan Workflow** (`.github/workflows/security-scan.yml`):
```yaml
name: Security Scan

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main]
  schedule:
    - cron: '0 2 * * 1'  # Weekly on Mondays at 2 AM

jobs:
  # ======================================
  # Dependency Scanning with Snyk
  # ======================================
  dependency-scan:
    name: Dependency Scan (Snyk)
    runs-on: ubuntu-latest

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Run Snyk to check for vulnerabilities (Backend)
        uses: snyk/actions/node@master
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
        with:
          args: --severity-threshold=high --file=backend/package.json

      - name: Run Snyk to check for vulnerabilities (Frontend)
        uses: snyk/actions/node@master
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
        with:
          args: --severity-threshold=high --file=frontend/package.json

  # ======================================
  # Docker Image Scanning with Trivy
  # ======================================
  image-scan:
    name: Docker Image Scan (Trivy)
    runs-on: ubuntu-latest
    needs: [build-images]

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Build Backend Image
        run: docker build -t gamilit/backend:test -f backend/Dockerfile ./backend

      - name: Scan Backend Image
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: gamilit/backend:test
          format: 'sarif'
          output: 'trivy-backend-results.sarif'
          severity: 'CRITICAL,HIGH'
          exit-code: '1'

      - name: Upload Trivy scan results
        uses: github/codeql-action/upload-sarif@v2
        if: always()
        with:
          sarif_file: 'trivy-backend-results.sarif'

      - name: Build Frontend Image
        run: docker build -t gamilit/frontend:test -f frontend/Dockerfile ./frontend

      - name: Scan Frontend Image
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: gamilit/frontend:test
          format: 'sarif'
          output: 'trivy-frontend-results.sarif'
          severity: 'CRITICAL,HIGH'
          exit-code: '1'
```

### CA-03: CD Pipeline - Deploy to Staging (Automatic)

**Dado** que el CI pasó exitosamente en branch `develop`
**Cuando** se dispara el workflow de CD
**Entonces** el sistema debe:
- Construir imágenes Docker
- Pushear a GitHub Container Registry
- Deployar automáticamente a namespace `gamilit-staging`
- Ejecutar smoke tests
- Notificar en Slack resultado del deploy

**CD Staging Workflow** (`.github/workflows/cd-staging.yml`):
```yaml
name: CD - Deploy to Staging

on:
  push:
    branches: [develop]

env:
  REGISTRY: ghcr.io
  NAMESPACE: gamilit

jobs:
  # ======================================
  # Build and Push Docker Images
  # ======================================
  build-and-push:
    name: Build & Push Docker Images
    runs-on: ubuntu-latest
    permissions:
      contents: read
      packages: write

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v3

      - name: Log in to GitHub Container Registry
        uses: docker/login-action@v3
        with:
          registry: ${{ env.REGISTRY }}
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}

      - name: Extract metadata (Backend)
        id: meta-backend
        uses: docker/metadata-action@v5
        with:
          images: ${{ env.REGISTRY }}/${{ env.NAMESPACE }}/backend
          tags: |
            type=ref,event=branch
            type=sha,prefix={{branch}}-
            type=raw,value=staging

      - name: Build and push Backend image
        uses: docker/build-push-action@v5
        with:
          context: ./backend
          file: ./backend/Dockerfile
          push: true
          tags: ${{ steps.meta-backend.outputs.tags }}
          labels: ${{ steps.meta-backend.outputs.labels }}
          cache-from: type=gha
          cache-to: type=gha,mode=max

      - name: Extract metadata (Frontend)
        id: meta-frontend
        uses: docker/metadata-action@v5
        with:
          images: ${{ env.REGISTRY }}/${{ env.NAMESPACE }}/frontend
          tags: |
            type=ref,event=branch
            type=sha,prefix={{branch}}-
            type=raw,value=staging

      - name: Build and push Frontend image
        uses: docker/build-push-action@v5
        with:
          context: ./frontend
          file: ./frontend/Dockerfile
          push: true
          tags: ${{ steps.meta-frontend.outputs.tags }}
          labels: ${{ steps.meta-frontend.outputs.labels }}
          cache-from: type=gha
          cache-to: type=gha,mode=max

  # ======================================
  # Deploy to Staging Kubernetes
  # ======================================
  deploy-staging:
    name: Deploy to Staging
    runs-on: ubuntu-latest
    needs: build-and-push
    environment:
      name: staging
      url: https://staging.gamilit.com

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup kubectl
        uses: azure/setup-kubectl@v3
        with:
          version: 'v1.28.0'

      - name: Configure kubeconfig
        run: |
          mkdir -p $HOME/.kube
          echo "${{ secrets.KUBE_CONFIG_STAGING }}" | base64 -d > $HOME/.kube/config

      - name: Deploy Backend to Staging
        run: |
          kubectl set image deployment/gamilit-backend \
            backend=${{ env.REGISTRY }}/${{ env.NAMESPACE }}/backend:staging \
            -n gamilit-staging

          kubectl rollout status deployment/gamilit-backend -n gamilit-staging --timeout=5m

      - name: Deploy Frontend to Staging
        run: |
          kubectl set image deployment/gamilit-frontend \
            frontend=${{ env.REGISTRY }}/${{ env.NAMESPACE }}/frontend:staging \
            -n gamilit-staging

          kubectl rollout status deployment/gamilit-frontend -n gamilit-staging --timeout=5m

      - name: Run smoke tests
        run: |
          echo "Running smoke tests against staging..."
          curl -f https://staging.gamilit.com/api/health || exit 1
          curl -f https://staging.gamilit.com/ || exit 1
          echo "✅ Smoke tests passed!"

      - name: Notify Slack on success
        if: success()
        uses: slackapi/slack-github-action@v1
        with:
          webhook-url: ${{ secrets.SLACK_WEBHOOK_URL }}
          payload: |
            {
              "text": "✅ Staging Deployment Successful",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "✅ *Staging Deployment Successful*\n\n*Branch:* `develop`\n*Commit:* ${{ github.sha }}\n*Author:* ${{ github.actor }}\n*URL:* https://staging.gamilit.com"
                  }
                }
              ]
            }

      - name: Notify Slack on failure
        if: failure()
        uses: slackapi/slack-github-action@v1
        with:
          webhook-url: ${{ secrets.SLACK_WEBHOOK_URL }}
          payload: |
            {
              "text": "❌ Staging Deployment Failed",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "❌ *Staging Deployment Failed*\n\n*Branch:* `develop`\n*Commit:* ${{ github.sha }}\n*Author:* ${{ github.actor }}\n*Workflow:* ${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}"
                  }
                }
              ]
            }
```

### CA-04: CD Pipeline - Deploy to Production (Manual Approval)

**Dado** que staging está funcional y aprobado
**Cuando** se dispara workflow de producción manualmente
**Entonces** el sistema debe:
- Requerir aprobación manual de DevOps Lead
- Crear tag de versión (vX.Y.Z)
- Deployar a namespace `gamilit-production`
- Usar blue-green deployment strategy
- Ejecutar smoke tests extensivos
- Rollback automático si tests fallan

**CD Production Workflow** (`.github/workflows/cd-production.yml`):
```yaml
name: CD - Deploy to Production

on:
  workflow_dispatch:
    inputs:
      version:
        description: 'Version tag (e.g., v1.2.3)'
        required: true
        type: string

env:
  REGISTRY: ghcr.io
  NAMESPACE: gamilit

jobs:
  # ======================================
  # Build and Tag Production Images
  # ======================================
  build-production:
    name: Build Production Images
    runs-on: ubuntu-latest
    permissions:
      contents: read
      packages: write

    steps:
      - name: Checkout code
        uses: actions/checkout@v4
        with:
          ref: main

      - name: Validate version format
        run: |
          if [[ ! "${{ inputs.version }}" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
            echo "❌ Invalid version format. Expected: vX.Y.Z"
            exit 1
          fi
          echo "✅ Version format valid: ${{ inputs.version }}"

      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v3

      - name: Log in to GitHub Container Registry
        uses: docker/login-action@v3
        with:
          registry: ${{ env.REGISTRY }}
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}

      - name: Build and push Backend image
        uses: docker/build-push-action@v5
        with:
          context: ./backend
          file: ./backend/Dockerfile
          push: true
          tags: |
            ${{ env.REGISTRY }}/${{ env.NAMESPACE }}/backend:${{ inputs.version }}
            ${{ env.REGISTRY }}/${{ env.NAMESPACE }}/backend:latest
          cache-from: type=gha
          cache-to: type=gha,mode=max

      - name: Build and push Frontend image
        uses: docker/build-push-action@v5
        with:
          context: ./frontend
          file: ./frontend/Dockerfile
          push: true
          tags: |
            ${{ env.REGISTRY }}/${{ env.NAMESPACE }}/frontend:${{ inputs.version }}
            ${{ env.REGISTRY }}/${{ env.NAMESPACE }}/frontend:latest
          cache-from: type=gha
          cache-to: type=gha,mode=max

  # ======================================
  # Deploy to Production (with Approval)
  # ======================================
  deploy-production:
    name: Deploy to Production
    runs-on: ubuntu-latest
    needs: build-production
    environment:
      name: production
      url: https://gamilit.com

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup kubectl
        uses: azure/setup-kubectl@v3
        with:
          version: 'v1.28.0'

      - name: Configure kubeconfig
        run: |
          mkdir -p $HOME/.kube
          echo "${{ secrets.KUBE_CONFIG_PRODUCTION }}" | base64 -d > $HOME/.kube/config

      - name: Get current deployment images (for rollback)
        id: current
        run: |
          BACKEND_IMAGE=$(kubectl get deployment gamilit-backend -n gamilit-production -o jsonpath='{.spec.template.spec.containers[0].image}')
          FRONTEND_IMAGE=$(kubectl get deployment gamilit-frontend -n gamilit-production -o jsonpath='{.spec.template.spec.containers[0].image}')
          echo "backend_image=$BACKEND_IMAGE" >> $GITHUB_OUTPUT
          echo "frontend_image=$FRONTEND_IMAGE" >> $GITHUB_OUTPUT
          echo "Current Backend: $BACKEND_IMAGE"
          echo "Current Frontend: $FRONTEND_IMAGE"

      - name: Deploy Backend to Production
        run: |
          kubectl set image deployment/gamilit-backend \
            backend=${{ env.REGISTRY }}/${{ env.NAMESPACE }}/backend:${{ inputs.version }} \
            -n gamilit-production

          kubectl rollout status deployment/gamilit-backend -n gamilit-production --timeout=5m

      - name: Deploy Frontend to Production
        run: |
          kubectl set image deployment/gamilit-frontend \
            frontend=${{ env.REGISTRY }}/${{ env.NAMESPACE }}/frontend:${{ inputs.version }} \
            -n gamilit-production

          kubectl rollout status deployment/gamilit-frontend -n gamilit-production --timeout=5m

      - name: Run smoke tests
        id: smoke-tests
        run: |
          echo "Running smoke tests against production..."

          # Health check
          curl -f https://gamilit.com/api/health || exit 1

          # Frontend load
          curl -f https://gamilit.com/ || exit 1

          # API critical endpoints
          curl -f https://api.gamilit.com/api/auth/status || exit 1

          echo "✅ All smoke tests passed!"

      - name: Rollback on failure
        if: failure() && steps.smoke-tests.outcome == 'failure'
        run: |
          echo "❌ Smoke tests failed! Rolling back..."

          kubectl set image deployment/gamilit-backend \
            backend=${{ steps.current.outputs.backend_image }} \
            -n gamilit-production

          kubectl set image deployment/gamilit-frontend \
            frontend=${{ steps.current.outputs.frontend_image }} \
            -n gamilit-production

          kubectl rollout status deployment/gamilit-backend -n gamilit-production --timeout=5m
          kubectl rollout status deployment/gamilit-frontend -n gamilit-production --timeout=5m

          echo "✅ Rollback completed"
          exit 1

      - name: Create Git tag
        if: success()
        run: |
          git config user.name "GitHub Actions"
          git config user.email "actions@github.com"
          git tag -a ${{ inputs.version }} -m "Release ${{ inputs.version }}"
          git push origin ${{ inputs.version }}

      - name: Notify Slack on success
        if: success()
        uses: slackapi/slack-github-action@v1
        with:
          webhook-url: ${{ secrets.SLACK_WEBHOOK_URL }}
          payload: |
            {
              "text": "🚀 Production Deployment Successful",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "🚀 *Production Deployment Successful*\n\n*Version:* `${{ inputs.version }}`\n*Commit:* ${{ github.sha }}\n*Deployed by:* ${{ github.actor }}\n*URL:* https://gamilit.com"
                  }
                }
              ]
            }

      - name: Notify Slack on failure
        if: failure()
        uses: slackapi/slack-github-action@v1
        with:
          webhook-url: ${{ secrets.SLACK_WEBHOOK_URL }}
          payload: |
            {
              "text": "❌ Production Deployment Failed",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "❌ *Production Deployment Failed*\n\n*Version:* `${{ inputs.version }}`\n*Commit:* ${{ github.sha }}\n*Deployed by:* ${{ github.actor }}\n*Action:* Automatic rollback executed\n*Workflow:* ${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}"
                  }
                }
              ]
            }
```

### CA-05: Manual Rollback Workflow

**Dado** que detecté un problema en producción
**Cuando** ejecuto workflow de rollback manual
**Entonces** el sistema debe:
- Permitir seleccionar versión a la cual hacer rollback
- Ejecutar rollback en <5 minutos
- Validar con smoke tests
- Notificar al equipo

**Rollback Workflow** (`.github/workflows/rollback-production.yml`):
```yaml
name: Rollback Production

on:
  workflow_dispatch:
    inputs:
      version:
        description: 'Version to rollback to (e.g., v1.2.2)'
        required: true
        type: string

env:
  REGISTRY: ghcr.io
  NAMESPACE: gamilit

jobs:
  rollback-production:
    name: Rollback to ${{ inputs.version }}
    runs-on: ubuntu-latest
    environment:
      name: production
      url: https://gamilit.com

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup kubectl
        uses: azure/setup-kubectl@v3

      - name: Configure kubeconfig
        run: |
          mkdir -p $HOME/.kube
          echo "${{ secrets.KUBE_CONFIG_PRODUCTION }}" | base64 -d > $HOME/.kube/config

      - name: Rollback Backend
        run: |
          echo "Rolling back backend to ${{ inputs.version }}..."
          kubectl set image deployment/gamilit-backend \
            backend=${{ env.REGISTRY }}/${{ env.NAMESPACE }}/backend:${{ inputs.version }} \
            -n gamilit-production

          kubectl rollout status deployment/gamilit-backend -n gamilit-production --timeout=5m

      - name: Rollback Frontend
        run: |
          echo "Rolling back frontend to ${{ inputs.version }}..."
          kubectl set image deployment/gamilit-frontend \
            frontend=${{ env.REGISTRY }}/${{ env.NAMESPACE }}/frontend:${{ inputs.version }} \
            -n gamilit-production

          kubectl rollout status deployment/gamilit-frontend -n gamilit-production --timeout=5m

      - name: Verify rollback
        run: |
          echo "Verifying rollback..."
          curl -f https://gamilit.com/api/health || exit 1
          curl -f https://gamilit.com/ || exit 1
          echo "✅ Rollback successful!"

      - name: Notify Slack
        uses: slackapi/slack-github-action@v1
        with:
          webhook-url: ${{ secrets.SLACK_WEBHOOK_URL }}
          payload: |
            {
              "text": "⏪ Production Rollback Executed",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "⏪ *Production Rollback Executed*\n\n*Rolled back to:* `${{ inputs.version }}`\n*Executed by:* ${{ github.actor }}\n*Status:* ✅ Successful"
                  }
                }
              ]
            }
```

### CA-06: GitHub Environments con Protection Rules

**Dado** que configuro ambientes en GitHub
**Cuando** se intenta deploy a producción
**Entonces** el sistema debe:
- Requerir aprobación de DevOps Lead o Tech Lead
- Limitar acceso a secrets de producción
- Requerir branch `main` para producción
- Mostrar historial de deployments

**Configuración en GitHub**:
1. Settings → Environments → New environment
2. Crear ambientes: `staging`, `production`
3. Para `production`:
   - Required reviewers: DevOps Lead, Tech Lead
   - Deployment branches: Only `main`
   - Environment secrets: KUBE_CONFIG_PRODUCTION

### CA-07: Documentación de Pipelines

**Dado** que tengo pipelines configurados
**Cuando** un desarrollador necesita información
**Entonces** debe haber:
- README con descripción de cada workflow
- Runbook de troubleshooting
- Guía de rollback manual
- Diagramas de flujo

**Pipeline Documentation** (`docs/cicd/README.md`):
```markdown
# CI/CD Pipeline Documentation

## Workflows Overview

### CI - Build & Test
- **Trigger**: Push a cualquier branch, PR a main/develop
- **Duration**: ~10 minutos
- **Purpose**: Validar código, ejecutar tests, verificar cobertura

### Security Scan
- **Trigger**: Push a main/develop, PRs, weekly schedule
- **Duration**: ~5 minutos
- **Purpose**: Detectar vulnerabilidades en dependencias e imágenes

### CD - Deploy to Staging
- **Trigger**: Push a branch `develop`
- **Duration**: ~12 minutos
- **Purpose**: Deploy automático a staging para QA

### CD - Deploy to Production
- **Trigger**: Manual workflow dispatch
- **Duration**: ~15 minutos
- **Purpose**: Deploy controlado a producción con aprobación

### Rollback Production
- **Trigger**: Manual workflow dispatch
- **Duration**: ~5 minutos
- **Purpose**: Rollback rápido a versión anterior

## How to Deploy

### To Staging
1. Merge PR a branch `develop`
2. Pipeline CD-Staging se ejecuta automáticamente
3. Validar en https://staging.gamilit.com

### To Production
1. Asegurar que staging está funcional
2. Ir a Actions → CD - Deploy to Production
3. Click "Run workflow"
4. Ingresar versión (e.g., v1.2.3)
5. Esperar aprobación de DevOps Lead
6. Pipeline ejecuta deployment
7. Validar en https://gamilit.com

## Troubleshooting

### Pipeline CI falla
- **Síntoma**: Tests failing
- **Solución**: Revisar logs, ejecutar tests localmente

### Security scan encuentra vulnerabilidades
- **Síntoma**: Trivy o Snyk reportan CVEs
- **Solución**: Actualizar dependencias, revisar si es falso positivo

### Deployment a staging falla
- **Síntoma**: kubectl rollout timeout
- **Solución**: Verificar pods en Kubernetes, revisar logs

### Rollback necesario
- **Solución**: Ejecutar workflow "Rollback Production"
```

---

## Notas Técnicas

### GitHub Actions Best Practices

1. **Cache Dependencies**: Usar `cache: 'npm'` para velocidad
2. **Timeouts**: Definir timeout en cada job (default: 360min)
3. **Secrets Management**: Usar GitHub Secrets, nunca hardcodear
4. **Matrix Builds**: Testear en múltiples versiones de Node si es necesario
5. **Reusable Workflows**: Extraer pasos comunes a workflows reutilizables

### Docker Build Optimization

**Cache Layers**:
```yaml
cache-from: type=gha
cache-to: type=gha,mode=max
```

**Benefits**:
- Rebuilds 5x más rápidos
- Reutiliza layers inmutables
- Reduce tiempo de CI/CD

### Environment Protection Rules

| Ambiente | Approval Required | Branch Restriction | Deployment Delay |
|----------|------------------|-------------------|------------------|
| Development | No | Any | None |
| Staging | No | develop | None |
| Production | Yes (2 approvers) | main only | None |

---

## Definición de Terminado (DoD)

### CI Pipeline
- [ ] Workflow CI creado y funcional
- [ ] Linting automático
- [ ] Tests unitarios e integración
- [ ] Coverage report >80%
- [ ] Comentarios automáticos en PRs

### Security Scanning
- [ ] Snyk integrado
- [ ] Trivy integrado
- [ ] Scans automáticos en cada push
- [ ] Fallar pipeline si hay CVEs críticos
- [ ] Reportes de seguridad en GitHub

### CD Staging
- [ ] Workflow CD Staging creado
- [ ] Deploy automático en push a `develop`
- [ ] Smoke tests funcionando
- [ ] Notificaciones en Slack

### CD Production
- [ ] Workflow CD Production creado
- [ ] Requiere aprobación manual
- [ ] Versionado con tags
- [ ] Rollback automático si falla
- [ ] Notificaciones en Slack

### Rollback
- [ ] Workflow de rollback manual
- [ ] Rollback en <5 minutos
- [ ] Smoke tests post-rollback

### Documentación
- [ ] README de pipelines
- [ ] Runbooks de troubleshooting
- [ ] Diagramas de flujo
- [ ] Guía de deployment

### Testing
- [ ] Todos los workflows testeados
- [ ] Deploy a staging exitoso
- [ ] Deploy a producción exitoso
- [ ] Rollback testeado
- [ ] MTTD <15 minutos validado

---

## Dependencias

### Depende de (Bloqueantes)
- **US-007-01**: Kubernetes Cluster Setup - requiere cluster funcional
- **US-007-02**: Docker Containerization - requiere Dockerfiles
- **GitHub Secrets**: KUBE_CONFIG_STAGING, KUBE_CONFIG_PRODUCTION, SLACK_WEBHOOK_URL

### Bloquea a (Posteriores)
- **Continuous Deployment**: Habilita deployments automáticos
- **Feature Development**: Desarrolladores pueden deployar features fácilmente

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Pipeline muy lento | Media | Medio | Optimizar con cache, paralelizar jobs |
| Falsos positivos en security scan | Alta | Bajo | Configurar allowlist, revisar manualmente |
| Rollback falla | Baja | Crítico | Testing regular de rollback, múltiples estrategias |
| GitHub Actions downtime | Baja | Alto | Self-hosted runners como backup |
| Secrets expuestos en logs | Baja | Crítico | Mask secrets, code review estricto |

---

## Estimación Detallada

### Desglose de Tareas (16 SP = 3 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Workflow CI - Backend | 3h | DevOps Engineer |
| Workflow CI - Frontend | 2h | DevOps Engineer |
| Security scanning (Snyk + Trivy) | 3h | DevOps Engineer |
| Workflow CD Staging | 4h | DevOps Engineer |
| Workflow CD Production | 5h | DevOps Engineer |
| Rollback workflow | 2h | DevOps Engineer |
| GitHub Environments setup | 2h | DevOps Engineer |
| Slack notifications | 2h | DevOps Engineer |
| Testing de todos los workflows | 4h | DevOps + QA |
| Documentación completa | 3h | DevOps Engineer |
| **TOTAL** | **30h** | **~3 días** |

---

## Progreso

### Estado Actual: ❌ PENDIENTE

**CI Pipeline**: 0%
- [ ] Workflow creado
- [ ] Tests integrados
- [ ] Coverage configurado

**Security**: 0%
- [ ] Snyk integrado
- [ ] Trivy integrado

**CD Staging**: 0%
- [ ] Workflow creado
- [ ] Deploy automático

**CD Production**: 0%
- [ ] Workflow creado
- [ ] Manual approval
- [ ] Versionado

**Rollback**: 0%
- [ ] Workflow creado
- [ ] Testing

**Documentación**: 0%
- [ ] Runbooks
- [ ] Diagramas

---

## Tags

#cicd #github-actions #automation #deployment #devops #security-scanning #rollback #continuous-integration #continuous-deployment #pending

---

## Referencias

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [GitHub Actions - Docker Build](https://github.com/marketplace/actions/build-and-push-docker-images)
- [Snyk GitHub Action](https://github.com/snyk/actions)
- [Trivy Action](https://github.com/aquasecurity/trivy-action)
- [Slack GitHub Action](https://github.com/slackapi/slack-github-action)
- [Kubernetes kubectl Action](https://github.com/azure/setup-kubectl)
- [GitHub Environments](https://docs.github.com/en/actions/deployment/targeting-different-environments/using-environments-for-deployment)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: DevOps Lead - Equipo GAMILIT
**Revisado por**: Tech Lead, Security Lead
**Estado**: Pendiente de inicio en Sprint 9-10
