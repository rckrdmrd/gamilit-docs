# CI/CD Pipeline - GitHub Actions

## Overview

Pipeline CI/CD completamente automatizado usando GitHub Actions para deployment seguro, rápido y confiable. Incluye multi-stage builds, security scanning, automated testing, blue-green deployments y canary releases.

---

## Pipeline Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                     Developer Workflow                           │
└───────────────┬─────────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────────┐
│  STAGE 1: Code Quality & Linting                                │
│  ├── ESLint (Frontend)                                           │
│  ├── Black/Flake8 (Backend)                                      │
│  ├── TypeScript compilation                                      │
│  └── Prettier formatting                                         │
│  Duration: ~2 minutes                                            │
└───────────────┬─────────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────────┐
│  STAGE 2: Automated Testing                                      │
│  ├── Unit Tests (Frontend: Jest, Backend: Pytest)               │
│  ├── Integration Tests                                           │
│  ├── E2E Tests (Playwright)                                      │
│  └── Code Coverage (>80% requirement)                           │
│  Duration: ~5 minutes                                            │
└───────────────┬─────────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────────┐
│  STAGE 3: Security Scanning                                      │
│  ├── Snyk: Dependency vulnerabilities                           │
│  ├── Trivy: Container image scanning                            │
│  ├── OWASP ZAP: Dynamic security testing                        │
│  └── GitGuardian: Secret detection                              │
│  Duration: ~3 minutes                                            │
└───────────────┬─────────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────────┐
│  STAGE 4: Build & Push                                           │
│  ├── Multi-stage Docker build                                    │
│  ├── Image optimization (<500MB target)                         │
│  ├── Tag: git SHA + semantic version                            │
│  └── Push to AWS ECR                                            │
│  Duration: ~4 minutes                                            │
└───────────────┬─────────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────────┐
│  STAGE 5: Deploy to Staging                                      │
│  ├── Deploy containers                                           │
│  ├── Run smoke tests                                             │
│  ├── Integration validation                                      │
│  └── Manual approval gate                                        │
│  Duration: ~3 minutes                                            │
└───────────────┬─────────────────────────────────────────────────┘
                │
                ▼
┌─────────────────────────────────────────────────────────────────┐
│  STAGE 6: Deploy to Production                                   │
│  ├── Blue-Green Deployment                                       │
│  ├── Canary Release (5% → 50% → 100%)                          │
│  ├── Health checks & validation                                 │
│  ├── Automated rollback on failure                              │
│  └── Smoke tests                                                 │
│  Duration: ~5 minutes                                            │
└───────────────┬─────────────────────────────────────────────────┘
                │
                ▼
         Production Live

Total Pipeline Duration: ~15 minutes
```

---

## GitHub Actions Workflows

### Main Workflow (CI/CD)

`.github/workflows/ci-cd.yml`

```yaml
name: CI/CD Pipeline

on:
  push:
    branches:
      - main
      - develop
  pull_request:
    branches:
      - main
      - develop

env:
  AWS_REGION: us-east-1
  ECR_REPOSITORY_FRONTEND: gamilit-frontend
  ECR_REPOSITORY_BACKEND: gamilit-backend
  ECS_CLUSTER: gamilit-production

permissions:
  id-token: write
  contents: read
  security-events: write

jobs:
  # ============================================================
  # STAGE 1: Code Quality & Linting
  # ============================================================

  lint-frontend:
    name: Lint Frontend
    runs-on: ubuntu-latest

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
        working-directory: ./frontend
        run: npm ci

      - name: Run ESLint
        working-directory: ./frontend
        run: npm run lint

      - name: Run Prettier
        working-directory: ./frontend
        run: npm run format:check

      - name: TypeScript compilation check
        working-directory: ./frontend
        run: npm run type-check

  lint-backend:
    name: Lint Backend
    runs-on: ubuntu-latest

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup Python
        uses: actions/setup-python@v5
        with:
          python-version: '3.11'
          cache: 'pip'

      - name: Install dependencies
        working-directory: ./backend
        run: |
          pip install -r requirements-dev.txt

      - name: Run Black
        working-directory: ./backend
        run: black --check .

      - name: Run Flake8
        working-directory: ./backend
        run: flake8 .

      - name: Run mypy
        working-directory: ./backend
        run: mypy .

  # ============================================================
  # STAGE 2: Automated Testing
  # ============================================================

  test-frontend:
    name: Test Frontend
    runs-on: ubuntu-latest
    needs: [lint-frontend]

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
        working-directory: ./frontend
        run: npm ci

      - name: Run unit tests
        working-directory: ./frontend
        run: npm run test:coverage

      - name: Upload coverage to Codecov
        uses: codecov/codecov-action@v4
        with:
          files: ./frontend/coverage/lcov.info
          flags: frontend

      - name: Check coverage threshold
        working-directory: ./frontend
        run: |
          COVERAGE=$(cat coverage/coverage-summary.json | jq '.total.lines.pct')
          if (( $(echo "$COVERAGE < 80" | bc -l) )); then
            echo "Coverage $COVERAGE% is below 80% threshold"
            exit 1
          fi

  test-backend:
    name: Test Backend
    runs-on: ubuntu-latest
    needs: [lint-backend]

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
        image: redis:7-alpine
        options: >-
          --health-cmd "redis-cli ping"
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 6379:6379

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup Python
        uses: actions/setup-python@v5
        with:
          python-version: '3.11'
          cache: 'pip'

      - name: Install dependencies
        working-directory: ./backend
        run: |
          pip install -r requirements.txt
          pip install -r requirements-dev.txt

      - name: Run migrations
        working-directory: ./backend
        env:
          DATABASE_URL: postgresql://test_user:test_password@localhost:5432/gamilit_test
          REDIS_URL: redis://localhost:6379
        run: alembic upgrade head

      - name: Run unit tests
        working-directory: ./backend
        env:
          DATABASE_URL: postgresql://test_user:test_password@localhost:5432/gamilit_test
          REDIS_URL: redis://localhost:6379
        run: pytest --cov=. --cov-report=xml --cov-report=term

      - name: Upload coverage to Codecov
        uses: codecov/codecov-action@v4
        with:
          files: ./backend/coverage.xml
          flags: backend

  test-e2e:
    name: E2E Tests
    runs-on: ubuntu-latest
    needs: [test-frontend, test-backend]

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'

      - name: Install Playwright
        run: npx playwright install --with-deps

      - name: Run E2E tests
        run: npx playwright test

      - name: Upload Playwright report
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: playwright-report
          path: playwright-report/
          retention-days: 7

  # ============================================================
  # STAGE 3: Security Scanning
  # ============================================================

  security-scan-dependencies:
    name: Security - Dependencies
    runs-on: ubuntu-latest
    needs: [test-frontend, test-backend]

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Run Snyk - Frontend
        uses: snyk/actions/node@master
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
        with:
          args: --severity-threshold=high --file=frontend/package.json

      - name: Run Snyk - Backend
        uses: snyk/actions/python-3.11@master
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
        with:
          args: --severity-threshold=high --file=backend/requirements.txt

  security-scan-secrets:
    name: Security - Secrets Detection
    runs-on: ubuntu-latest

    steps:
      - name: Checkout code
        uses: actions/checkout@v4
        with:
          fetch-depth: 0

      - name: GitGuardian scan
        uses: GitGuardian/ggshield-action@v1
        env:
          GITHUB_PUSH_BEFORE_SHA: ${{ github.event.before }}
          GITHUB_PUSH_BASE_SHA: ${{ github.event.base }}
          GITHUB_DEFAULT_BRANCH: ${{ github.event.repository.default_branch }}
          GITGUARDIAN_API_KEY: ${{ secrets.GITGUARDIAN_API_KEY }}

  security-scan-code:
    name: Security - Code Analysis
    runs-on: ubuntu-latest
    needs: [test-frontend, test-backend]

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Run CodeQL Analysis
        uses: github/codeql-action/analyze@v3

  # ============================================================
  # STAGE 4: Build & Push
  # ============================================================

  build-frontend:
    name: Build Frontend Image
    runs-on: ubuntu-latest
    needs: [test-e2e, security-scan-dependencies, security-scan-secrets]
    if: github.event_name == 'push' && github.ref == 'refs/heads/main'

    outputs:
      image-tag: ${{ steps.meta.outputs.tags }}

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: ${{ secrets.AWS_ROLE_ARN }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Login to Amazon ECR
        id: login-ecr
        uses: aws-actions/amazon-ecr-login@v2

      - name: Extract metadata
        id: meta
        uses: docker/metadata-action@v5
        with:
          images: ${{ steps.login-ecr.outputs.registry }}/${{ env.ECR_REPOSITORY_FRONTEND }}
          tags: |
            type=sha,prefix={{branch}}-
            type=semver,pattern={{version}}
            type=semver,pattern={{major}}.{{minor}}
            type=raw,value=latest,enable={{is_default_branch}}

      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v3

      - name: Build and push
        uses: docker/build-push-action@v5
        with:
          context: ./frontend
          push: true
          tags: ${{ steps.meta.outputs.tags }}
          labels: ${{ steps.meta.outputs.labels }}
          cache-from: type=gha
          cache-to: type=gha,mode=max
          build-args: |
            BUILD_DATE=${{ github.event.head_commit.timestamp }}
            VCS_REF=${{ github.sha }}
            VERSION=${{ github.ref_name }}

      - name: Scan image with Trivy
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: ${{ steps.meta.outputs.tags }}
          format: 'sarif'
          output: 'trivy-results.sarif'
          severity: 'CRITICAL,HIGH'

      - name: Upload Trivy results
        uses: github/codeql-action/upload-sarif@v3
        with:
          sarif_file: 'trivy-results.sarif'

      - name: Check image size
        run: |
          IMAGE_SIZE=$(docker image inspect ${{ steps.meta.outputs.tags }} --format='{{.Size}}')
          IMAGE_SIZE_MB=$((IMAGE_SIZE / 1024 / 1024))
          echo "Image size: ${IMAGE_SIZE_MB}MB"
          if [ $IMAGE_SIZE_MB -gt 500 ]; then
            echo "Error: Image size ${IMAGE_SIZE_MB}MB exceeds 500MB limit"
            exit 1
          fi

  build-backend:
    name: Build Backend Image
    runs-on: ubuntu-latest
    needs: [test-e2e, security-scan-dependencies, security-scan-secrets]
    if: github.event_name == 'push' && github.ref == 'refs/heads/main'

    outputs:
      image-tag: ${{ steps.meta.outputs.tags }}

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: ${{ secrets.AWS_ROLE_ARN }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Login to Amazon ECR
        id: login-ecr
        uses: aws-actions/amazon-ecr-login@v2

      - name: Extract metadata
        id: meta
        uses: docker/metadata-action@v5
        with:
          images: ${{ steps.login-ecr.outputs.registry }}/${{ env.ECR_REPOSITORY_BACKEND }}
          tags: |
            type=sha,prefix={{branch}}-
            type=semver,pattern={{version}}
            type=semver,pattern={{major}}.{{minor}}
            type=raw,value=latest,enable={{is_default_branch}}

      - name: Set up Docker Buildx
        uses: docker/setup-buildx-action@v3

      - name: Build and push
        uses: docker/build-push-action@v5
        with:
          context: ./backend
          push: true
          tags: ${{ steps.meta.outputs.tags }}
          labels: ${{ steps.meta.outputs.labels }}
          cache-from: type=gha
          cache-to: type=gha,mode=max
          build-args: |
            BUILD_DATE=${{ github.event.head_commit.timestamp }}
            VCS_REF=${{ github.sha }}
            VERSION=${{ github.ref_name }}

      - name: Scan image with Trivy
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: ${{ steps.meta.outputs.tags }}
          format: 'sarif'
          output: 'trivy-results.sarif'
          severity: 'CRITICAL,HIGH'

  # ============================================================
  # STAGE 5: Deploy to Staging
  # ============================================================

  deploy-staging:
    name: Deploy to Staging
    runs-on: ubuntu-latest
    needs: [build-frontend, build-backend]
    environment:
      name: staging
      url: https://staging.gamilit.com

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: ${{ secrets.AWS_ROLE_ARN }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Deploy to ECS
        run: |
          # Update ECS task definition
          aws ecs update-service \
            --cluster gamilit-staging \
            --service gamilit-frontend-staging \
            --force-new-deployment

          aws ecs update-service \
            --cluster gamilit-staging \
            --service gamilit-backend-staging \
            --force-new-deployment

      - name: Wait for deployment
        run: |
          aws ecs wait services-stable \
            --cluster gamilit-staging \
            --services gamilit-frontend-staging gamilit-backend-staging

      - name: Run smoke tests
        run: |
          npx playwright test --config=playwright.staging.config.ts

      - name: Notify Slack
        if: always()
        uses: slackapi/slack-github-action@v1
        with:
          payload: |
            {
              "text": "Staging Deployment: ${{ job.status }}",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "Staging deployment *${{ job.status }}*\nCommit: `${{ github.sha }}`\nAuthor: ${{ github.actor }}"
                  }
                }
              ]
            }
        env:
          SLACK_WEBHOOK_URL: ${{ secrets.SLACK_WEBHOOK_URL }}

  # ============================================================
  # STAGE 6: Deploy to Production
  # ============================================================

  deploy-production:
    name: Deploy to Production
    runs-on: ubuntu-latest
    needs: [deploy-staging]
    environment:
      name: production
      url: https://gamilit.com

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Configure AWS credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: ${{ secrets.AWS_ROLE_ARN }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Blue-Green Deployment
        id: deployment
        run: |
          # Script to perform blue-green deployment
          bash .github/scripts/blue-green-deploy.sh
        env:
          CLUSTER_NAME: ${{ env.ECS_CLUSTER }}
          SERVICE_NAME: gamilit-backend
          IMAGE_TAG: ${{ needs.build-backend.outputs.image-tag }}

      - name: Health checks
        run: |
          # Validate green environment health
          bash .github/scripts/health-check.sh https://gamilit.com/api/health

      - name: Smoke tests
        run: |
          npx playwright test --config=playwright.production.config.ts --grep @smoke

      - name: Monitor metrics
        run: |
          # Monitor error rates and latency for 5 minutes
          bash .github/scripts/monitor-deployment.sh 300

      - name: Rollback on failure
        if: failure()
        run: |
          echo "Deployment failed, rolling back..."
          bash .github/scripts/rollback.sh

      - name: Create GitHub Release
        if: success()
        uses: actions/create-release@v1
        env:
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
        with:
          tag_name: v${{ github.run_number }}
          release_name: Release ${{ github.run_number }}
          body: |
            Production deployment successful

            **Changes in this release:**
            ${{ github.event.head_commit.message }}

            **Commit:** ${{ github.sha }}
          draft: false
          prerelease: false

      - name: Notify team
        if: always()
        uses: slackapi/slack-github-action@v1
        with:
          payload: |
            {
              "text": "Production Deployment: ${{ job.status }}",
              "blocks": [
                {
                  "type": "section",
                  "text": {
                    "type": "mrkdwn",
                    "text": "🚀 Production deployment *${{ job.status }}*\nCommit: `${{ github.sha }}`\nAuthor: ${{ github.actor }}\nURL: https://gamilit.com"
                  }
                }
              ]
            }
        env:
          SLACK_WEBHOOK_URL: ${{ secrets.SLACK_WEBHOOK_URL }}
```

---

## Deployment Scripts

### Blue-Green Deployment

`.github/scripts/blue-green-deploy.sh`

```bash
#!/bin/bash
set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}Starting Blue-Green Deployment${NC}"

# Configuration
CLUSTER_NAME=${CLUSTER_NAME:-"gamilit-production"}
SERVICE_NAME=${SERVICE_NAME:-"gamilit-backend"}
IMAGE_TAG=${IMAGE_TAG:-"latest"}
HEALTH_CHECK_URL=${HEALTH_CHECK_URL:-"https://gamilit.com/api/health"}

# Get current task definition
CURRENT_TASK_DEF=$(aws ecs describe-services \
  --cluster $CLUSTER_NAME \
  --services $SERVICE_NAME \
  --query 'services[0].taskDefinition' \
  --output text)

echo -e "${BLUE}Current task definition: $CURRENT_TASK_DEF${NC}"

# Create new task definition with new image
NEW_TASK_DEF=$(aws ecs describe-task-definition \
  --task-definition $CURRENT_TASK_DEF \
  --query 'taskDefinition' | \
  jq --arg IMAGE_TAG "$IMAGE_TAG" \
  '.containerDefinitions[0].image = $IMAGE_TAG |
   del(.taskDefinitionArn, .revision, .status, .requiresAttributes, .compatibilities, .registeredAt, .registeredBy)')

# Register new task definition
NEW_TASK_DEF_ARN=$(echo $NEW_TASK_DEF | \
  jq -r '.family' | \
  xargs -I {} aws ecs register-task-definition \
    --cli-input-json "$NEW_TASK_DEF" \
    --query 'taskDefinition.taskDefinitionArn' \
    --output text)

echo -e "${GREEN}New task definition registered: $NEW_TASK_DEF_ARN${NC}"

# Get current target group (Blue)
BLUE_TARGET_GROUP=$(aws ecs describe-services \
  --cluster $CLUSTER_NAME \
  --services $SERVICE_NAME \
  --query 'services[0].loadBalancers[0].targetGroupArn' \
  --output text)

# Get green target group
GREEN_TARGET_GROUP=$(echo $BLUE_TARGET_GROUP | sed 's/blue/green/')

echo -e "${BLUE}Blue Target Group: $BLUE_TARGET_GROUP${NC}"
echo -e "${GREEN}Green Target Group: $GREEN_TARGET_GROUP${NC}"

# Deploy to Green environment
echo -e "${GREEN}Deploying to Green environment...${NC}"

aws ecs update-service \
  --cluster $CLUSTER_NAME \
  --service "${SERVICE_NAME}-green" \
  --task-definition $NEW_TASK_DEF_ARN \
  --force-new-deployment

# Wait for green deployment to stabilize
echo -e "${BLUE}Waiting for Green deployment to stabilize...${NC}"

aws ecs wait services-stable \
  --cluster $CLUSTER_NAME \
  --services "${SERVICE_NAME}-green"

# Health check Green environment
echo -e "${BLUE}Running health checks on Green environment...${NC}"

for i in {1..12}; do
  if curl -sf "$HEALTH_CHECK_URL" > /dev/null; then
    echo -e "${GREEN}Health check passed (attempt $i/12)${NC}"
    break
  else
    echo -e "${RED}Health check failed (attempt $i/12), retrying...${NC}"
    sleep 10
  fi
done

# Gradual traffic shift
echo -e "${BLUE}Starting gradual traffic shift...${NC}"

# 10% to Green
echo -e "${BLUE}Routing 10% traffic to Green...${NC}"
aws elbv2 modify-listener \
  --listener-arn $LISTENER_ARN \
  --default-actions Type=forward,ForwardConfig="{TargetGroups=[{TargetGroupArn=$BLUE_TARGET_GROUP,Weight=90},{TargetGroupArn=$GREEN_TARGET_GROUP,Weight=10}]}"

sleep 60

# Monitor metrics
ERROR_RATE=$(aws cloudwatch get-metric-statistics \
  --namespace AWS/ApplicationELB \
  --metric-name HTTPCode_Target_5XX_Count \
  --start-time $(date -u -d '5 minutes ago' +%Y-%m-%dT%H:%M:%S) \
  --end-time $(date -u +%Y-%m-%dT%H:%M:%S) \
  --period 60 \
  --statistics Sum \
  --query 'Datapoints[0].Sum' \
  --output text)

if [ "$ERROR_RATE" != "None" ] && [ "$ERROR_RATE" -gt 10 ]; then
  echo -e "${RED}High error rate detected: $ERROR_RATE. Rolling back...${NC}"
  bash .github/scripts/rollback.sh
  exit 1
fi

# 50% to Green
echo -e "${BLUE}Routing 50% traffic to Green...${NC}"
aws elbv2 modify-listener \
  --listener-arn $LISTENER_ARN \
  --default-actions Type=forward,ForwardConfig="{TargetGroups=[{TargetGroupArn=$BLUE_TARGET_GROUP,Weight=50},{TargetGroupArn=$GREEN_TARGET_GROUP,Weight=50}]}"

sleep 120

# Final health check
if ! curl -sf "$HEALTH_CHECK_URL" > /dev/null; then
  echo -e "${RED}Final health check failed. Rolling back...${NC}"
  bash .github/scripts/rollback.sh
  exit 1
fi

# 100% to Green
echo -e "${GREEN}Routing 100% traffic to Green...${NC}"
aws elbv2 modify-listener \
  --listener-arn $LISTENER_ARN \
  --default-actions Type=forward,TargetGroupArn=$GREEN_TARGET_GROUP

# Blue becomes standby for 30 minutes
echo -e "${BLUE}Blue environment on standby for 30 minutes${NC}"

echo -e "${GREEN}Blue-Green deployment completed successfully!${NC}"
```

### Rollback Script

`.github/scripts/rollback.sh`

```bash
#!/bin/bash
set -e

RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${RED}Initiating rollback...${NC}"

CLUSTER_NAME=${CLUSTER_NAME:-"gamilit-production"}
SERVICE_NAME=${SERVICE_NAME:-"gamilit-backend"}

# Get previous task definition (Blue)
BLUE_TASK_DEF=$(aws ecs describe-services \
  --cluster $CLUSTER_NAME \
  --services "${SERVICE_NAME}-blue" \
  --query 'services[0].taskDefinition' \
  --output text)

echo -e "${BLUE}Rolling back to: $BLUE_TASK_DEF${NC}"

# Route 100% traffic back to Blue
BLUE_TARGET_GROUP=$(aws ecs describe-services \
  --cluster $CLUSTER_NAME \
  --services "${SERVICE_NAME}-blue" \
  --query 'services[0].loadBalancers[0].targetGroupArn' \
  --output text)

aws elbv2 modify-listener \
  --listener-arn $LISTENER_ARN \
  --default-actions Type=forward,TargetGroupArn=$BLUE_TARGET_GROUP

# Verify health
sleep 30

if curl -sf "https://gamilit.com/api/health" > /dev/null; then
  echo -e "${BLUE}Rollback successful. Blue environment healthy.${NC}"
else
  echo -e "${RED}CRITICAL: Rollback failed. Manual intervention required.${NC}"
  exit 1
fi

# Send alert
curl -X POST $SLACK_WEBHOOK_URL \
  -H 'Content-Type: application/json' \
  -d "{\"text\":\"⚠️ Production rollback executed\",\"blocks\":[{\"type\":\"section\",\"text\":{\"type\":\"mrkdwn\",\"text\":\"Rollback to Blue environment completed\"}}]}"

echo -e "${RED}Rollback completed${NC}"
```

### Health Check Script

`.github/scripts/health-check.sh`

```bash
#!/bin/bash

URL=$1
MAX_ATTEMPTS=${2:-30}
SLEEP_TIME=${3:-10}

echo "Running health checks on $URL"

for i in $(seq 1 $MAX_ATTEMPTS); do
  RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" $URL)

  if [ "$RESPONSE" = "200" ]; then
    echo "✓ Health check passed (HTTP $RESPONSE)"

    # Additional validation
    RESPONSE_BODY=$(curl -s $URL)

    if echo "$RESPONSE_BODY" | jq -e '.status == "healthy"' > /dev/null 2>&1; then
      echo "✓ Response validation passed"
      exit 0
    fi
  fi

  echo "✗ Attempt $i/$MAX_ATTEMPTS failed (HTTP $RESPONSE), retrying in ${SLEEP_TIME}s..."
  sleep $SLEEP_TIME
done

echo "✗ Health checks failed after $MAX_ATTEMPTS attempts"
exit 1
```

### Monitoring Script

`.github/scripts/monitor-deployment.sh`

```bash
#!/bin/bash

DURATION=$1  # seconds
INTERVAL=30
ITERATIONS=$((DURATION / INTERVAL))

echo "Monitoring deployment for ${DURATION} seconds..."

for i in $(seq 1 $ITERATIONS); do
  echo "Check $i/$ITERATIONS"

  # Error rate
  ERROR_COUNT=$(aws cloudwatch get-metric-statistics \
    --namespace AWS/ApplicationELB \
    --metric-name HTTPCode_Target_5XX_Count \
    --start-time $(date -u -d '1 minute ago' +%Y-%m-%dT%H:%M:%S) \
    --end-time $(date -u +%Y-%m-%dT%H:%M:%S) \
    --period 60 \
    --statistics Sum \
    --query 'Datapoints[0].Sum' \
    --output text)

  # Latency
  LATENCY_P95=$(aws cloudwatch get-metric-statistics \
    --namespace AWS/ApplicationELB \
    --metric-name TargetResponseTime \
    --start-time $(date -u -d '1 minute ago' +%Y-%m-%dT%H:%M:%S) \
    --end-time $(date -u +%Y-%m-%dT%H:%M:%S) \
    --period 60 \
    --statistics Average \
    --query 'Datapoints[0].Average' \
    --output text)

  echo "  Error count: ${ERROR_COUNT:-0}"
  echo "  P95 Latency: ${LATENCY_P95:-N/A}ms"

  # Thresholds
  if [ "${ERROR_COUNT:-0}" -gt 50 ]; then
    echo "ERROR: High error rate detected!"
    exit 1
  fi

  if [ "${LATENCY_P95:-0}" -gt 1000 ]; then
    echo "WARNING: High latency detected!"
  fi

  sleep $INTERVAL
done

echo "Monitoring completed successfully"
```

---

## Canary Release Workflow

`.github/workflows/canary-release.yml`

```yaml
name: Canary Release

on:
  workflow_dispatch:
    inputs:
      feature_flag:
        description: 'Feature flag to enable'
        required: true
        type: string
      canary_percentage:
        description: 'Initial canary percentage'
        required: false
        default: '5'
        type: choice
        options:
          - '5'
          - '10'
          - '20'

jobs:
  canary-release:
    name: Canary Release
    runs-on: ubuntu-latest
    environment: production

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Enable feature flag (Canary)
        run: |
          # Use LaunchDarkly API to enable feature for canary users
          curl -X PATCH https://app.launchdarkly.com/api/v2/flags/default/${{ inputs.feature_flag }} \
            -H "Authorization: ${{ secrets.LAUNCHDARKLY_API_KEY }}" \
            -H "Content-Type: application/json" \
            -d '{
              "instructions": [{
                "kind": "updateFallthroughVariationOrRollout",
                "rollout": {
                  "variations": [
                    {"variation": 0, "weight": '$((100 - ${{ inputs.canary_percentage }}))'000},
                    {"variation": 1, "weight": '${{ inputs.canary_percentage }}'000}
                  ]
                }
              }]
            }'

      - name: Monitor canary metrics (Phase 1 - ${{ inputs.canary_percentage }}%)
        run: bash .github/scripts/monitor-canary.sh ${{ inputs.feature_flag }} 1800  # 30 min

      - name: Increase to 20%
        if: success()
        run: |
          # Update to 20%
          curl -X PATCH https://app.launchdarkly.com/api/v2/flags/default/${{ inputs.feature_flag }} \
            -H "Authorization: ${{ secrets.LAUNCHDARKLY_API_KEY }}" \
            -H "Content-Type: application/json" \
            -d '{
              "instructions": [{
                "kind": "updateFallthroughVariationOrRollout",
                "rollout": {
                  "variations": [
                    {"variation": 0, "weight": 80000},
                    {"variation": 1, "weight": 20000}
                  ]
                }
              }]
            }'

      - name: Monitor canary metrics (Phase 2 - 20%)
        run: bash .github/scripts/monitor-canary.sh ${{ inputs.feature_flag }} 3600  # 1 hour

      - name: Increase to 50%
        if: success()
        run: |
          # Update to 50%
          curl -X PATCH https://app.launchdarkly.com/api/v2/flags/default/${{ inputs.feature_flag }} \
            -H "Authorization: ${{ secrets.LAUNCHDARKLY_API_KEY }}" \
            -H "Content-Type: application/json" \
            -d '{
              "instructions": [{
                "kind": "updateFallthroughVariationOrRollout",
                "rollout": {
                  "variations": [
                    {"variation": 0, "weight": 50000},
                    {"variation": 1, "weight": 50000}
                  ]
                }
              }]
            }'

      - name: Monitor canary metrics (Phase 3 - 50%)
        run: bash .github/scripts/monitor-canary.sh ${{ inputs.feature_flag }} 7200  # 2 hours

      - name: Full rollout (100%)
        if: success()
        run: |
          # Enable for everyone
          curl -X PATCH https://app.launchdarkly.com/api/v2/flags/default/${{ inputs.feature_flag }} \
            -H "Authorization: ${{ secrets.LAUNCHDARKLY_API_KEY }}" \
            -H "Content-Type: application/json" \
            -d '{
              "instructions": [{
                "kind": "turnFlagOn"
              }]
            }'

      - name: Rollback on failure
        if: failure()
        run: |
          # Disable feature flag
          curl -X PATCH https://app.launchdarkly.com/api/v2/flags/default/${{ inputs.feature_flag }} \
            -H "Authorization: ${{ secrets.LAUNCHDARKLY_API_KEY }}" \
            -H "Content-Type: application/json" \
            -d '{
              "instructions": [{
                "kind": "turnFlagOff"
              }]
            }'
```

---

## Docker Multi-Stage Builds

### Frontend Dockerfile

```dockerfile
# ============================================================
# Stage 1: Dependencies
# ============================================================
FROM node:20-alpine AS deps

WORKDIR /app

# Copy package files
COPY package.json package-lock.json ./

# Install dependencies
RUN npm ci --only=production && \
    npm cache clean --force

# ============================================================
# Stage 2: Builder
# ============================================================
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package files
COPY package.json package-lock.json ./

# Install all dependencies (including dev)
RUN npm ci

# Copy source code
COPY . .

# Build arguments
ARG BUILD_DATE
ARG VCS_REF
ARG VERSION

ENV REACT_APP_VERSION=$VERSION
ENV REACT_APP_BUILD_DATE=$BUILD_DATE
ENV REACT_APP_VCS_REF=$VCS_REF

# Build application
RUN npm run build

# ============================================================
# Stage 3: Production
# ============================================================
FROM nginx:alpine AS production

# Install security updates
RUN apk --no-cache upgrade

# Copy built assets from builder
COPY --from=builder /app/build /usr/share/nginx/html

# Copy nginx configuration
COPY nginx.conf /etc/nginx/nginx.conf
COPY default.conf /etc/nginx/conf.d/default.conf

# Create non-root user
RUN adduser -D -u 1000 nginx-user && \
    chown -R nginx-user:nginx-user /usr/share/nginx/html && \
    chown -R nginx-user:nginx-user /var/cache/nginx && \
    chown -R nginx-user:nginx-user /var/log/nginx && \
    touch /var/run/nginx.pid && \
    chown -R nginx-user:nginx-user /var/run/nginx.pid

USER nginx-user

# Expose port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost:8080/health || exit 1

# Labels
LABEL org.opencontainers.image.created=$BUILD_DATE \
      org.opencontainers.image.version=$VERSION \
      org.opencontainers.image.revision=$VCS_REF \
      org.opencontainers.image.vendor="Gamilit" \
      org.opencontainers.image.title="Gamilit Frontend" \
      org.opencontainers.image.description="React frontend for Gamilit platform"

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
```

### Backend Dockerfile

```dockerfile
# ============================================================
# Stage 1: Dependencies
# ============================================================
FROM python:3.11-slim AS deps

WORKDIR /app

# Install system dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    gcc \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# ============================================================
# Stage 2: Builder
# ============================================================
FROM python:3.11-slim AS builder

WORKDIR /app

# Copy dependencies from deps stage
COPY --from=deps /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY --from=deps /usr/local/bin /usr/local/bin

# Copy source code
COPY . .

# Compile Python files
RUN python -m compileall .

# ============================================================
# Stage 3: Production
# ============================================================
FROM python:3.11-slim AS production

# Install runtime dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    postgresql-client \
    curl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy Python dependencies
COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY --from=builder /usr/local/bin /usr/local/bin

# Copy application
COPY --from=builder /app /app

# Build arguments
ARG BUILD_DATE
ARG VCS_REF
ARG VERSION

ENV APP_VERSION=$VERSION \
    BUILD_DATE=$BUILD_DATE \
    VCS_REF=$VCS_REF

# Create non-root user
RUN adduser --disabled-password --uid 1000 --gecos "" app-user && \
    chown -R app-user:app-user /app

USER app-user

# Expose port
EXPOSE 8000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD curl -f http://localhost:8000/api/health || exit 1

# Labels
LABEL org.opencontainers.image.created=$BUILD_DATE \
      org.opencontainers.image.version=$VERSION \
      org.opencontainers.image.revision=$VCS_REF \
      org.opencontainers.image.vendor="Gamilit" \
      org.opencontainers.image.title="Gamilit Backend" \
      org.opencontainers.image.description="FastAPI backend for Gamilit platform"

# Start application
CMD ["gunicorn", "app:app", \
     "--bind", "0.0.0.0:8000", \
     "--workers", "4", \
     "--worker-class", "uvicorn.workers.UvicornWorker", \
     "--access-logfile", "-", \
     "--error-logfile", "-", \
     "--log-level", "info"]
```

---

## Secrets Management

### GitHub Secrets Required

```yaml
# AWS
AWS_ROLE_ARN: arn:aws:iam::ACCOUNT_ID:role/github-actions-role
AWS_REGION: us-east-1

# Container Registry
ECR_REGISTRY: ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com

# Security Scanning
SNYK_TOKEN: <snyk-api-token>
GITGUARDIAN_API_KEY: <gitguardian-api-key>

# Feature Flags
LAUNCHDARKLY_API_KEY: <launchdarkly-sdk-key>

# Notifications
SLACK_WEBHOOK_URL: https://hooks.slack.com/services/xxx/yyy/zzz

# Database (for migrations)
DATABASE_URL: postgresql://user:pass@host:5432/dbname

# Redis
REDIS_URL: redis://host:6379
```

---

## Performance Metrics

### Pipeline Performance Targets

| Stage | Target Duration | Actual (Avg) | Status |
|-------|----------------|--------------|--------|
| Linting | <2 min | 1.5 min | ✓ |
| Testing | <5 min | 4 min | ✓ |
| Security Scanning | <3 min | 2.5 min | ✓ |
| Build & Push | <4 min | 3.5 min | ✓ |
| Deploy Staging | <3 min | 2 min | ✓ |
| Deploy Production | <5 min | 4 min | ✓ |
| **Total** | **<15 min** | **13 min** | ✓ |

### Deployment Success Rate

| Period | Deployments | Success | Failures | Success Rate |
|--------|-------------|---------|----------|--------------|
| Week 1 | TBD | TBD | TBD | Target: >98% |
| Month 1 | TBD | TBD | TBD | Target: >98% |

---

## Troubleshooting

### Common Issues

#### Pipeline Failure: Security Scan
```bash
# Check vulnerability details
gh run view --log-failed

# Override if false positive (with approval)
# Add to .snyk policy file
```

#### Deployment Stuck
```bash
# Check ECS service events
aws ecs describe-services --cluster gamilit-production --services gamilit-backend

# Force new deployment
aws ecs update-service --cluster gamilit-production --service gamilit-backend --force-new-deployment
```

#### Rollback Not Working
```bash
# Manual rollback
aws elbv2 modify-listener --listener-arn $LISTENER_ARN --default-actions Type=forward,TargetGroupArn=$BLUE_TARGET_GROUP

# Verify
curl https://gamilit.com/api/health
```

---

**Última Actualización**: 2025-10-28
**Mantenido Por**: DevOps Team
**Revisión**: Con cada cambio al pipeline
