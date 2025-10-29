# US-006-05: CI/CD Pipeline

## Información Básica

- **ID**: US-006-05
- **Título**: CI/CD Pipeline - Automated Testing y Deployment
- **Epic**: EP006 - Testing and QA Comprehensive
- **Categoría**: CI/CD Automation
- **Sprint**: Sprint 12
- **Estimación**: 22 Story Points
- **Complejidad**: Muy Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** DevOps Engineer del equipo Gamilit
**Quiero** implementar un pipeline completo de CI/CD con quality gates automatizados
**Para** garantizar que solo código de calidad llegue a producción y acelerar el ciclo de desarrollo

---

## Valor de Negocio

### Impacto en Desarrollo
- **Velocidad de Deployment**: Despliegues múltiples por día vs semanal
- **Calidad Garantizada**: Quality gates previenen bugs en producción
- **Feedback Rápido**: Desarrolladores reciben feedback en <15 minutos
- **Reducción de Riesgo**: Rollbacks automáticos en caso de fallo

### Métricas de Éxito
- **Build Success Rate**: ≥98%
- **Test Execution Time**: <15 minutos (full suite)
- **Deployment Frequency**: Multiple per day
- **Mean Time to Recovery (MTTR)**: <1 hour
- **Change Failure Rate**: <5%

---

## Criterios de Aceptación

### CA-01: GitHub Actions CI Pipeline - Testing Automático
**Dado** que el código se pushea a GitHub
**Cuando** se ejecuta el pipeline de CI
**Entonces** debe:
- Ejecutar linting (ESLint, Prettier)
- Ejecutar type checking (TypeScript)
- Ejecutar unit tests con coverage
- Ejecutar integration tests
- Ejecutar accessibility tests
- Generar reportes de cobertura
- Fallar si coverage <85%

**GitHub Actions Workflow - CI**:
```yaml
# .github/workflows/ci.yml
name: Continuous Integration

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

env:
  NODE_VERSION: '18'
  POSTGRES_VERSION: '15'

jobs:
  # Job 1: Linting and Type Checking
  lint:
    name: Lint & Type Check
    runs-on: ubuntu-latest
    steps:
      - name: Checkout code
        uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Run ESLint
        run: npm run lint

      - name: Run Prettier check
        run: npm run format:check

      - name: Run TypeScript check
        run: npm run type-check

  # Job 2: Unit Tests (Frontend)
  test-frontend:
    name: Unit Tests - Frontend
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Run unit tests
        run: npm run test:frontend -- --coverage

      - name: Upload coverage to Codecov
        uses: codecov/codecov-action@v3
        with:
          files: ./coverage/frontend/lcov.info
          flags: frontend
          name: frontend-coverage

      - name: Check coverage threshold
        run: |
          COVERAGE=$(node -pe "require('./coverage/frontend/coverage-summary.json').total.statements.pct")
          if (( $(echo "$COVERAGE < 85" | bc -l) )); then
            echo "Coverage $COVERAGE% is below 85% threshold"
            exit 1
          fi

  # Job 3: Unit Tests (Backend)
  test-backend:
    name: Unit Tests - Backend
    runs-on: ubuntu-latest

    services:
      postgres:
        image: postgres:15
        env:
          POSTGRES_DB: gamilit_test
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
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Run database migrations
        env:
          DATABASE_URL: postgresql://test_user:test_password@localhost:5432/gamilit_test
        run: npm run migrate:test

      - name: Run unit tests
        env:
          DATABASE_URL: postgresql://test_user:test_password@localhost:5432/gamilit_test
        run: npm run test:backend -- --coverage

      - name: Upload coverage to Codecov
        uses: codecov/codecov-action@v3
        with:
          files: ./coverage/backend/lcov.info
          flags: backend
          name: backend-coverage

  # Job 4: Integration Tests
  test-integration:
    name: Integration Tests
    runs-on: ubuntu-latest
    needs: [test-frontend, test-backend]

    services:
      postgres:
        image: postgres:15
        env:
          POSTGRES_DB: gamilit_test
          POSTGRES_USER: test_user
          POSTGRES_PASSWORD: test_password
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 5432:5432

      redis:
        image: redis:7
        options: >-
          --health-cmd "redis-cli ping"
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 6379:6379

    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Run database migrations
        env:
          DATABASE_URL: postgresql://test_user:test_password@localhost:5432/gamilit_test
        run: npm run migrate:test

      - name: Run integration tests
        env:
          DATABASE_URL: postgresql://test_user:test_password@localhost:5432/gamilit_test
          REDIS_URL: redis://localhost:6379
          NODE_ENV: test
        run: npm run test:integration

  # Job 5: E2E Tests
  test-e2e:
    name: E2E Tests
    runs-on: ubuntu-latest
    needs: [test-integration]

    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Install Playwright
        run: npx playwright install --with-deps

      - name: Build application
        run: npm run build

      - name: Start application
        run: npm start &
        env:
          NODE_ENV: test

      - name: Wait for server
        run: npx wait-on http://localhost:3000 --timeout 60000

      - name: Run Playwright tests
        run: npm run test:e2e

      - name: Upload test results
        if: always()
        uses: actions/upload-artifact@v3
        with:
          name: playwright-report
          path: playwright-report/

  # Job 6: Accessibility Tests
  test-a11y:
    name: Accessibility Tests
    runs-on: ubuntu-latest
    needs: [lint]

    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Build application
        run: npm run build

      - name: Start application
        run: npm start &
        env:
          NODE_ENV: test

      - name: Wait for server
        run: npx wait-on http://localhost:3000

      - name: Run Pa11y CI
        run: npx pa11y-ci

      - name: Upload screenshots
        if: failure()
        uses: actions/upload-artifact@v3
        with:
          name: a11y-screenshots
          path: screenshots/

  # Job 7: Build Validation
  build:
    name: Build Validation
    runs-on: ubuntu-latest
    needs: [lint, test-frontend, test-backend, test-integration, test-a11y]

    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Build frontend
        run: npm run build:frontend

      - name: Build backend
        run: npm run build:backend

      - name: Check bundle size
        run: |
          BUNDLE_SIZE=$(du -sb dist/frontend | cut -f1)
          MAX_SIZE=$((5 * 1024 * 1024)) # 5MB
          if [ $BUNDLE_SIZE -gt $MAX_SIZE ]; then
            echo "Bundle size $BUNDLE_SIZE exceeds limit $MAX_SIZE"
            exit 1
          fi

      - name: Upload build artifacts
        uses: actions/upload-artifact@v3
        with:
          name: build-artifacts
          path: |
            dist/
            package.json

  # Job 8: Security Scan
  security:
    name: Security Scan
    runs-on: ubuntu-latest
    needs: [lint]

    steps:
      - uses: actions/checkout@v3

      - name: Run Snyk security scan
        uses: snyk/actions/node@master
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
        with:
          args: --severity-threshold=high

      - name: Run npm audit
        run: npm audit --audit-level=moderate

  # Job 9: SonarQube Analysis
  sonarqube:
    name: SonarQube Code Quality
    runs-on: ubuntu-latest
    needs: [test-frontend, test-backend]

    steps:
      - uses: actions/checkout@v3
        with:
          fetch-depth: 0 # Shallow clones should be disabled for better analysis

      - name: SonarQube Scan
        uses: SonarSource/sonarqube-scan-action@master
        env:
          SONAR_TOKEN: ${{ secrets.SONAR_TOKEN }}
          SONAR_HOST_URL: ${{ secrets.SONAR_HOST_URL }}

      - name: SonarQube Quality Gate check
        uses: SonarSource/sonarqube-quality-gate-action@master
        timeout-minutes: 5
        env:
          SONAR_TOKEN: ${{ secrets.SONAR_TOKEN }}
```

### CA-02: CD Pipeline - Automated Deployment a Staging
**Dado** que los tests pasan en main branch
**Cuando** se mergea a main
**Entonces** debe:
- Deployar automáticamente a staging
- Ejecutar smoke tests en staging
- Notificar a equipo si deployment falla
- Rollback automático si smoke tests fallan

**GitHub Actions Workflow - Deploy Staging**:
```yaml
# .github/workflows/deploy-staging.yml
name: Deploy to Staging

on:
  push:
    branches: [main]
  workflow_dispatch: # Manual trigger

env:
  NODE_VERSION: '18'
  AWS_REGION: 'us-east-1'

jobs:
  deploy-staging:
    name: Deploy to Staging Environment
    runs-on: ubuntu-latest
    environment:
      name: staging
      url: https://staging.gamilit.com

    steps:
      - name: Checkout code
        uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Build application
        run: npm run build
        env:
          REACT_APP_ENV: staging
          REACT_APP_API_URL: https://api.staging.gamilit.com

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v2
        with:
          aws-access-key-id: ${{ secrets.AWS_ACCESS_KEY_ID }}
          aws-secret-access-key: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Deploy to S3
        run: |
          aws s3 sync dist/frontend s3://gamilit-staging-frontend --delete
          aws cloudfront create-invalidation --distribution-id ${{ secrets.CLOUDFRONT_STAGING_ID }} --paths "/*"

      - name: Deploy backend to ECS
        run: |
          # Build Docker image
          docker build -t gamilit-backend:staging -f Dockerfile.backend .

          # Tag and push to ECR
          docker tag gamilit-backend:staging ${{ secrets.ECR_REPO }}:staging
          aws ecr get-login-password --region ${{ env.AWS_REGION }} | docker login --username AWS --password-stdin ${{ secrets.ECR_REPO }}
          docker push ${{ secrets.ECR_REPO }}:staging

          # Update ECS service
          aws ecs update-service \
            --cluster gamilit-staging \
            --service gamilit-backend \
            --force-new-deployment

      - name: Wait for deployment
        run: |
          aws ecs wait services-stable \
            --cluster gamilit-staging \
            --services gamilit-backend \
            --region ${{ env.AWS_REGION }}

      - name: Run database migrations
        run: |
          npm run migrate:staging
        env:
          DATABASE_URL: ${{ secrets.STAGING_DATABASE_URL }}

      - name: Run smoke tests
        run: npm run test:smoke -- --baseUrl=https://staging.gamilit.com

      - name: Notify Slack on success
        if: success()
        uses: slackapi/slack-github-action@v1
        with:
          payload: |
            {
              "text": "✅ Staging deployment successful!",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "*Staging Deployment Successful*\n\nBranch: `${{ github.ref_name }}`\nCommit: `${{ github.sha }}`\nURL: https://staging.gamilit.com"
                  }
                }
              ]
            }
        env:
          SLACK_WEBHOOK_URL: ${{ secrets.SLACK_WEBHOOK_URL }}

      - name: Rollback on failure
        if: failure()
        run: |
          echo "Deployment failed, rolling back..."
          aws ecs update-service \
            --cluster gamilit-staging \
            --service gamilit-backend \
            --task-definition gamilit-backend:previous

      - name: Notify Slack on failure
        if: failure()
        uses: slackapi/slack-github-action@v1
        with:
          payload: |
            {
              "text": "❌ Staging deployment FAILED!",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "*Staging Deployment Failed*\n\nBranch: `${{ github.ref_name }}`\nCommit: `${{ github.sha }}`\nRolling back to previous version..."
                  }
                }
              ]
            }
        env:
          SLACK_WEBHOOK_URL: ${{ secrets.SLACK_WEBHOOK_URL }}
```

### CA-03: Production Deployment - Manual Approval
**Dado** que staging deployment fue exitoso
**Cuando** se aprueba manualmente deployment a producción
**Entonces** debe:
- Requerir aprobación de 2+ reviewers
- Ejecutar full test suite en staging
- Crear backup de base de datos antes de deploy
- Deployar con zero-downtime (blue-green)
- Ejecutar smoke tests en producción
- Rollback automático si falla

**GitHub Actions Workflow - Deploy Production**:
```yaml
# .github/workflows/deploy-production.yml
name: Deploy to Production

on:
  workflow_dispatch:
    inputs:
      version:
        description: 'Version to deploy (e.g., v1.2.3)'
        required: true

env:
  NODE_VERSION: '18'
  AWS_REGION: 'us-east-1'

jobs:
  validate-staging:
    name: Validate Staging Environment
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Run full test suite on staging
        run: npm run test:staging

      - name: Validate staging metrics
        run: |
          # Check error rate, response time, etc.
          npm run validate-metrics -- --env=staging

  approval:
    name: Production Deployment Approval
    runs-on: ubuntu-latest
    needs: [validate-staging]
    environment:
      name: production-approval
    steps:
      - name: Require manual approval
        run: echo "Deployment approved by ${{ github.actor }}"

  backup-database:
    name: Backup Production Database
    runs-on: ubuntu-latest
    needs: [approval]
    steps:
      - name: Create database backup
        run: |
          BACKUP_NAME="gamilit_prod_$(date +%Y%m%d_%H%M%S).sql"
          aws rds create-db-snapshot \
            --db-instance-identifier gamilit-production \
            --db-snapshot-identifier $BACKUP_NAME

      - name: Wait for backup completion
        run: |
          aws rds wait db-snapshot-completed \
            --db-snapshot-identifier $BACKUP_NAME

  deploy-production:
    name: Deploy to Production
    runs-on: ubuntu-latest
    needs: [backup-database]
    environment:
      name: production
      url: https://gamilit.com

    steps:
      - uses: actions/checkout@v3
        with:
          ref: ${{ github.event.inputs.version }}

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: ${{ env.NODE_VERSION }}
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Build application
        run: npm run build
        env:
          REACT_APP_ENV: production
          REACT_APP_API_URL: https://api.gamilit.com

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v2
        with:
          aws-access-key-id: ${{ secrets.AWS_ACCESS_KEY_ID }}
          aws-secret-access-key: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
          aws-region: ${{ env.AWS_REGION }}

      # Blue-Green Deployment Strategy
      - name: Deploy to S3 (Blue environment)
        run: |
          aws s3 sync dist/frontend s3://gamilit-production-blue --delete

      - name: Deploy backend to ECS (Blue)
        run: |
          docker build -t gamilit-backend:${{ github.event.inputs.version }} -f Dockerfile.backend .
          docker tag gamilit-backend:${{ github.event.inputs.version }} ${{ secrets.ECR_REPO }}:${{ github.event.inputs.version }}
          aws ecr get-login-password | docker login --username AWS --password-stdin ${{ secrets.ECR_REPO }}
          docker push ${{ secrets.ECR_REPO }}:${{ github.event.inputs.version }}

          # Deploy to blue environment
          aws ecs update-service \
            --cluster gamilit-production \
            --service gamilit-backend-blue \
            --task-definition gamilit-backend:${{ github.event.inputs.version }} \
            --force-new-deployment

      - name: Wait for blue deployment
        run: |
          aws ecs wait services-stable \
            --cluster gamilit-production \
            --services gamilit-backend-blue

      - name: Run smoke tests on blue
        run: npm run test:smoke -- --baseUrl=https://blue.gamilit.com

      - name: Switch traffic to blue (zero-downtime)
        run: |
          # Update load balancer to point to blue
          aws elbv2 modify-listener \
            --listener-arn ${{ secrets.LB_LISTENER_ARN }} \
            --default-actions Type=forward,TargetGroupArn=${{ secrets.BLUE_TARGET_GROUP_ARN }}

      - name: Validate production traffic
        run: |
          sleep 30
          npm run validate-metrics -- --env=production

      - name: Run database migrations
        if: success()
        run: npm run migrate:production
        env:
          DATABASE_URL: ${{ secrets.PRODUCTION_DATABASE_URL }}

      - name: Decommission green environment
        if: success()
        run: |
          aws ecs update-service \
            --cluster gamilit-production \
            --service gamilit-backend-green \
            --desired-count 0

      - name: Tag release
        if: success()
        run: |
          git tag -a ${{ github.event.inputs.version }} -m "Production release ${{ github.event.inputs.version }}"
          git push origin ${{ github.event.inputs.version }}

      - name: Notify Slack on success
        if: success()
        uses: slackapi/slack-github-action@v1
        with:
          payload: |
            {
              "text": "🚀 Production deployment successful!",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "*Production Deployment Successful*\n\nVersion: `${{ github.event.inputs.version }}`\nDeployed by: @${{ github.actor }}\nURL: https://gamilit.com"
                  }
                }
              ]
            }
        env:
          SLACK_WEBHOOK_URL: ${{ secrets.SLACK_WEBHOOK_URL }}

      - name: Rollback on failure
        if: failure()
        run: |
          echo "Deployment failed, rolling back to green..."
          aws elbv2 modify-listener \
            --listener-arn ${{ secrets.LB_LISTENER_ARN }} \
            --default-actions Type=forward,TargetGroupArn=${{ secrets.GREEN_TARGET_GROUP_ARN }}

      - name: Restore database backup
        if: failure()
        run: |
          LATEST_BACKUP=$(aws rds describe-db-snapshots \
            --db-instance-identifier gamilit-production \
            --query 'DBSnapshots | sort_by(@, &SnapshotCreateTime) | [-1].DBSnapshotIdentifier' \
            --output text)

          aws rds restore-db-instance-from-db-snapshot \
            --db-instance-identifier gamilit-production-restored \
            --db-snapshot-identifier $LATEST_BACKUP
```

### CA-04: Quality Gates - Pre-Deploy Checks
**Dado** que se ejecuta deployment
**Cuando** se validan quality gates
**Entonces** debe verificar:
- Code coverage ≥85%
- SonarQube quality gate PASSED
- 0 critical security vulnerabilities
- Lighthouse score ≥90
- Performance regression <10%

**Quality Gate Script**:
```javascript
// scripts/quality-gate.js
const fs = require('fs')

const checks = {
  coverage: () => {
    const summary = JSON.parse(fs.readFileSync('coverage/coverage-summary.json'))
    const coverage = summary.total.statements.pct
    if (coverage < 85) {
      throw new Error(`Coverage ${coverage}% is below 85% threshold`)
    }
    console.log(`✓ Coverage: ${coverage}%`)
  },

  sonarqube: async () => {
    const response = await fetch(`${process.env.SONAR_HOST_URL}/api/qualitygates/project_status?projectKey=gamilit`)
    const data = await response.json()
    if (data.projectStatus.status !== 'OK') {
      throw new Error('SonarQube quality gate failed')
    }
    console.log('✓ SonarQube quality gate: PASSED')
  },

  security: () => {
    const auditResult = JSON.parse(fs.readFileSync('npm-audit.json'))
    if (auditResult.metadata.vulnerabilities.critical > 0) {
      throw new Error(`Found ${auditResult.metadata.vulnerabilities.critical} critical vulnerabilities`)
    }
    console.log('✓ Security: No critical vulnerabilities')
  },

  lighthouse: () => {
    const report = JSON.parse(fs.readFileSync('lighthouse-report.json'))
    const score = report.categories.performance.score * 100
    if (score < 90) {
      throw new Error(`Lighthouse score ${score} is below 90`)
    }
    console.log(`✓ Lighthouse: ${score}/100`)
  },
}

async function runQualityGates() {
  console.log('Running quality gates...\n')

  try {
    for (const [name, check] of Object.entries(checks)) {
      await check()
    }
    console.log('\n✅ All quality gates passed!')
    process.exit(0)
  } catch (error) {
    console.error(`\n❌ Quality gate failed: ${error.message}`)
    process.exit(1)
  }
}

runQualityGates()
```

### CA-05: Monitoring y Alerting Post-Deployment
**Dado** que se deployó a producción
**Cuando** se monitorea el sistema
**Entonces** debe:
- Configurar alertas en DataDog/CloudWatch
- Monitorear error rate, latency, throughput
- Alertar si métricas superan thresholds
- Dashboard de health checks visible

**DataDog Monitoring Configuration**:
```yaml
# datadog-monitors.yml
monitors:
  - name: "High Error Rate - Production"
    type: "metric alert"
    query: "sum(last_5m):sum:http.requests.errors{env:production}.as_count() > 100"
    message: |
      Error rate is above threshold!
      @slack-alerts @pagerduty
    tags:
      - "env:production"
      - "team:platform"
    thresholds:
      critical: 100
      warning: 50

  - name: "API Latency - p95"
    type: "metric alert"
    query: "avg(last_5m):p95:http.request.duration{env:production} > 1000"
    message: |
      API latency p95 is above 1s!
      @slack-alerts
    thresholds:
      critical: 1000
      warning: 500

  - name: "Database Connection Pool"
    type: "metric alert"
    query: "avg(last_5m):postgresql.connections.used{env:production} / postgresql.connections.max{env:production} > 0.8"
    message: |
      Database connection pool usage above 80%!
      @slack-alerts @oncall
    thresholds:
      critical: 0.8
      warning: 0.7

  - name: "Memory Usage"
    type: "metric alert"
    query: "avg(last_5m):system.mem.used{env:production} / system.mem.total{env:production} > 0.85"
    message: |
      Memory usage above 85%!
      @slack-alerts
    thresholds:
      critical: 0.85
      warning: 0.75
```

### CA-06: Rollback Automation
**Dado** que una deployment falla en producción
**Cuando** se detecta error crítico
**Entonces** debe:
- Rollback automático a versión anterior
- Notificar a equipo inmediatamente
- Registrar incident en sistema
- Generar post-mortem report

**Rollback Script**:
```bash
#!/bin/bash
# scripts/rollback-production.sh

set -e

echo "🔄 Starting production rollback..."

# Get previous version
PREVIOUS_VERSION=$(git describe --abbrev=0 --tags $(git rev-list --tags --skip=1 --max-count=1))
echo "Rolling back to version: $PREVIOUS_VERSION"

# Switch load balancer back to green
aws elbv2 modify-listener \
  --listener-arn $LB_LISTENER_ARN \
  --default-actions Type=forward,TargetGroupArn=$GREEN_TARGET_GROUP_ARN

# Wait for traffic to shift
sleep 30

# Verify rollback
HEALTH_STATUS=$(curl -s https://gamilit.com/health | jq -r '.status')
if [ "$HEALTH_STATUS" != "ok" ]; then
  echo "❌ Rollback failed! Health check not passing."
  exit 1
fi

echo "✅ Rollback successful!"

# Notify team
curl -X POST $SLACK_WEBHOOK_URL \
  -H 'Content-Type: application/json' \
  -d "{
    \"text\": \"⚠️ Production rollback completed\",
    \"blocks\": [{
      \"type\": \"section\",
      \"text\": {
        \"type\": \"mrkdwn\",
        \"text\": \"*Production Rollback*\n\nRolled back to: \`$PREVIOUS_VERSION\`\nReason: Automated rollback due to health check failure\"
      }
    }]
  }"
```

### CA-07: Performance Regression Detection
**Dado** que se despliega nuevo código
**Cuando** se comparan métricas de performance
**Entonces** debe:
- Comparar benchmarks con baseline
- Alertar si regresión >10%
- Bloquear deployment si regresión crítica
- Generar reporte de comparación

**Performance Comparison Script**:
```javascript
// scripts/compare-performance.js
const baseline = require('./performance-baseline.json')
const current = require('./performance-current.json')

const THRESHOLD = 0.1 // 10% regression threshold

function compareMetrics(metricName, baselineValue, currentValue) {
  const difference = ((currentValue - baselineValue) / baselineValue) * 100
  const status = Math.abs(difference) > THRESHOLD * 100 ? '❌' : '✅'

  console.log(`${status} ${metricName}: ${baselineValue}ms → ${currentValue}ms (${difference.toFixed(2)}%)`)

  return {
    metric: metricName,
    baseline: baselineValue,
    current: currentValue,
    difference: difference.toFixed(2),
    status: Math.abs(difference) > THRESHOLD * 100 ? 'FAIL' : 'PASS',
  }
}

const results = [
  compareMetrics('Page Load Time', baseline.pageLoad, current.pageLoad),
  compareMetrics('API Response (p95)', baseline.apiResponseP95, current.apiResponseP95),
  compareMetrics('Time to Interactive', baseline.tti, current.tti),
  compareMetrics('First Contentful Paint', baseline.fcp, current.fcp),
]

const failures = results.filter((r) => r.status === 'FAIL')

if (failures.length > 0) {
  console.error(`\n❌ Performance regression detected in ${failures.length} metric(s)`)
  process.exit(1)
} else {
  console.log('\n✅ No performance regression detected')
  process.exit(0)
}
```

### CA-08: Documentation y Runbooks
**Dado** que el pipeline está implementado
**Cuando** el equipo necesita referencias
**Entonces** debe existir:
- Runbook de deployment manual
- Troubleshooting guide
- Architecture diagram del pipeline
- Access control documentation

**Runbook Example**:
```markdown
# Deployment Runbook - Gamilit Platform

## Table of Contents
1. [Manual Deployment](#manual-deployment)
2. [Rollback Procedure](#rollback-procedure)
3. [Troubleshooting](#troubleshooting)
4. [Emergency Contacts](#emergency-contacts)

## Manual Deployment

### Prerequisites
- GitHub admin access
- AWS credentials configured
- DataDog dashboard access

### Steps

1. **Trigger Production Deployment**
   ```bash
   # Go to GitHub Actions
   # Navigate to: Deploy to Production workflow
   # Click "Run workflow"
   # Enter version (e.g., v1.2.3)
   # Click "Run workflow"
   ```

2. **Monitor Deployment**
   - Watch GitHub Actions logs
   - Monitor DataDog dashboard: https://app.datadoghq.com/dashboard/gamilit-prod
   - Check error rate, latency, throughput

3. **Verify Deployment**
   ```bash
   curl https://gamilit.com/health
   # Expected: {"status": "ok", "version": "1.2.3"}
   ```

## Rollback Procedure

### Automated Rollback
If smoke tests fail, rollback is automatic. No action needed.

### Manual Rollback
```bash
# Run rollback script
./scripts/rollback-production.sh

# Verify health
curl https://gamilit.com/health

# Check DataDog metrics
```

## Troubleshooting

### Build Fails
- Check linting errors in GitHub Actions logs
- Run `npm run lint` locally
- Fix errors and push

### Deployment Fails
- Check AWS ECS service events
- Review CloudWatch logs
- Verify database migrations

### High Error Rate Post-Deployment
1. Check DataDog error dashboard
2. Review recent commits
3. Initiate rollback if necessary

## Emergency Contacts
- On-call Engineer: PagerDuty
- Tech Lead: @tech-lead (Slack)
- DevOps: @devops-team (Slack)
```

---

## Definición de Terminado (DoD)

### CI Pipeline
- [ ] GitHub Actions CI configurado
- [ ] Linting automático (ESLint, Prettier)
- [ ] Type checking (TypeScript)
- [ ] Unit tests ejecutándose (<5 min)
- [ ] Integration tests ejecutándose (<10 min)
- [ ] Coverage reports en Codecov
- [ ] Quality gates implementados

### CD Pipeline
- [ ] Staging deployment automático
- [ ] Production deployment con aprobación
- [ ] Blue-green deployment strategy
- [ ] Database backup antes de deploy
- [ ] Smoke tests post-deployment
- [ ] Rollback automático en fallos

### Monitoring
- [ ] DataDog/CloudWatch configurado
- [ ] Alertas para métricas críticas
- [ ] Dashboard de health checks
- [ ] Performance regression detection

### Documentation
- [ ] Runbook de deployment
- [ ] Troubleshooting guide
- [ ] Architecture diagram
- [ ] Emergency procedures

---

## Referencias

- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [AWS ECS Blue-Green Deployment](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/deployment-type-bluegreen.html)
- [DataDog Monitoring](https://docs.datadoghq.com/)
- [SonarQube Quality Gates](https://docs.sonarqube.org/latest/user-guide/quality-gates/)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: DevOps Engineer - Equipo Gamilit
**Estado**: Pendiente - Listo para Sprint 12
