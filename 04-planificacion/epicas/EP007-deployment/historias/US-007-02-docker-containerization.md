# US-007-02: Docker Containerization

## Información Básica

- **ID**: US-007-02
- **Título**: Docker Containerization para Frontend, Backend y Database
- **Epic**: EPIC-007 - Deployment & Infrastructure
- **Sprint**: Sprint 8
- **Estimación**: 10 Story Points
- **Complejidad**: Media
- **Prioridad**: Crítica
- **Estado**: ❌ Pendiente

---

## Historia de Usuario

**Como** DevOps Engineer del equipo GAMILIT
**Quiero** crear imágenes Docker optimizadas para frontend (React+Vite), backend (Node.js+Express) y base de datos (PostgreSQL)
**Para** garantizar deployments consistentes, reproducibles y portables en cualquier ambiente (desarrollo, staging, producción), reduciendo conflictos de dependencias y tiempos de setup

---

## Valor de Negocio

### Impacto Operacional
- **Portabilidad**: Misma imagen funciona en local, staging y producción
- **Consistencia**: Elimina problemas de "funciona en mi máquina"
- **Eficiencia**: Build time <5 minutos, image size optimizado
- **Escalabilidad**: Fácil replicación de servicios en Kubernetes
- **Versionado**: Imágenes tagged con versión para rollback

### Métricas de Éxito
- **Build Time**: <5 minutos para backend, <3 minutos para frontend
- **Image Size**: Frontend <50MB, Backend <200MB
- **Startup Time**: Frontend <5s, Backend <15s
- **Registry Push Time**: <2 minutos por imagen
- **Cache Hit Rate**: >70% en rebuilds con cambios menores

---

## Criterios de Aceptación

### CA-01: Dockerfile Multi-Stage para Backend (Node.js)

**Dado** que tengo código fuente de backend en Node.js + TypeScript
**Cuando** construyo la imagen Docker
**Entonces** el sistema debe:
- Usar multi-stage build para optimizar tamaño
- Compilar TypeScript a JavaScript en stage de build
- Usar imagen Alpine para producción (Node 20 Alpine)
- Instalar solo dependencias de producción (`npm ci --omit=dev`)
- Copiar solo archivos necesarios (excluir node_modules de src, tests, etc.)
- Exponer puerto 3006
- Configurar usuario no-root para seguridad
- Incluir health check

**Dockerfile** (`backend/Dockerfile`):
```dockerfile
# ============================================================
# Stage 1: Build Stage
# ============================================================
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package files
COPY package*.json ./
COPY tsconfig.json ./

# Install ALL dependencies (including devDependencies for build)
RUN npm ci

# Copy source code
COPY src/ ./src/

# Build TypeScript to JavaScript
RUN npm run build

# ============================================================
# Stage 2: Production Stage
# ============================================================
FROM node:20-alpine AS production

WORKDIR /app

# Install only production dependencies
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force

# Copy built files from builder stage
COPY --from=builder /app/dist ./dist

# Copy other necessary files
COPY migrations/ ./migrations/
COPY scripts/ ./scripts/

# Create non-root user for security
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001 && \
    chown -R nodejs:nodejs /app

USER nodejs

# Expose port
EXPOSE 3006

# Health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3006/api/health', (r) => {process.exit(r.statusCode === 200 ? 0 : 1)})"

# Start application
CMD ["node", "dist/server.js"]
```

**Optimizaciones**:
- Multi-stage reduce tamaño de ~800MB a ~150MB
- Cache de layers con COPY package*.json primero
- Alpine base image (más liviana que Ubuntu/Debian)
- Usuario no-root mejora seguridad
- Health check integrado

### CA-02: Dockerfile Multi-Stage para Frontend (React+Vite)

**Dado** que tengo código fuente de frontend en React + Vite + TypeScript
**Cuando** construyo la imagen Docker
**Entonces** el sistema debe:
- Usar multi-stage build (build con Node, serve con Nginx)
- Compilar React app con Vite (`npm run build`)
- Servir archivos estáticos con Nginx Alpine
- Configurar Nginx para SPA (redirect a index.html)
- Optimizar assets (gzip, caching headers)
- Exponer puerto 80

**Dockerfile** (`frontend/Dockerfile`):
```dockerfile
# ============================================================
# Stage 1: Build Stage
# ============================================================
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy source code
COPY . .

# Build for production
RUN npm run build

# ============================================================
# Stage 2: Production Stage with Nginx
# ============================================================
FROM nginx:1.24-alpine AS production

# Copy built files from builder
COPY --from=builder /app/dist /usr/share/nginx/html

# Copy custom Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Create non-root user
RUN addgroup -g 101 -S nginx && \
    adduser -S nginx -u 101 -G nginx || true

# Expose port
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost/ || exit 1

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
```

**Nginx Configuration** (`frontend/nginx.conf`):
```nginx
server {
    listen 80;
    server_name _;
    root /usr/share/nginx/html;
    index index.html;

    # Enable gzip compression
    gzip on;
    gzip_types text/plain text/css application/json application/javascript text/xml application/xml application/xml+rss text/javascript;
    gzip_min_length 1000;
    gzip_vary on;

    # Cache static assets
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    # SPA routing - redirect all requests to index.html
    location / {
        try_files $uri $uri/ /index.html;
    }

    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header Referrer-Policy "no-referrer-when-downgrade" always;
}
```

**Optimizaciones**:
- Multi-stage reduce tamaño de ~1.2GB a ~25MB
- Nginx Alpine es extremadamente liviana
- Gzip compression reduce bandwidth
- Cache headers mejoran performance
- SPA routing con try_files

### CA-03: Docker Compose para Desarrollo Local

**Dado** que necesito un ambiente de desarrollo local completo
**Cuando** ejecuto `docker-compose up`
**Entonces** el sistema debe:
- Levantar PostgreSQL con volumen persistente
- Levantar Backend con hot-reload (nodemon)
- Levantar Frontend con hot-reload (Vite dev server)
- Configurar networking entre servicios
- Exponer puertos apropiados (3005 frontend, 3006 backend, 5432 postgres)
- Montar volúmenes para desarrollo (code sync)

**Docker Compose** (`docker-compose.yml`):
```yaml
version: '3.8'

services:
  # PostgreSQL Database
  postgres:
    image: postgres:16-alpine
    container_name: gamilit-postgres-dev
    environment:
      POSTGRES_DB: glit_platform_dev
      POSTGRES_USER: glit_user
      POSTGRES_PASSWORD: dev_password_local
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./backend/migrations:/docker-entrypoint-initdb.d
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U glit_user -d glit_platform_dev"]
      interval: 10s
      timeout: 5s
      retries: 5
    networks:
      - gamilit-network

  # Backend API
  backend:
    build:
      context: ./backend
      dockerfile: Dockerfile.dev
    container_name: gamilit-backend-dev
    environment:
      NODE_ENV: development
      PORT: 3006
      DB_HOST: postgres
      DB_PORT: 5432
      DB_NAME: glit_platform_dev
      DB_USER: glit_user
      DB_PASSWORD: dev_password_local
      DB_SSL: "false"
      JWT_SECRET: dev_jwt_secret_change_me
      CORS_ORIGIN: http://localhost:3005
      LOG_LEVEL: debug
    ports:
      - "3006:3006"
    volumes:
      - ./backend/src:/app/src
      - ./backend/migrations:/app/migrations
      - /app/node_modules  # Prevents overwriting node_modules
    depends_on:
      postgres:
        condition: service_healthy
    networks:
      - gamilit-network
    command: npm run dev

  # Frontend React App
  frontend:
    build:
      context: ./frontend
      dockerfile: Dockerfile.dev
    container_name: gamilit-frontend-dev
    environment:
      VITE_APP_ENV: development
      VITE_API_URL: http://localhost:3006/api
      VITE_ENABLE_DEVTOOLS: "true"
    ports:
      - "3005:3005"
    volumes:
      - ./frontend/src:/app/src
      - ./frontend/public:/app/public
      - /app/node_modules
    depends_on:
      - backend
    networks:
      - gamilit-network
    command: npm run dev -- --host 0.0.0.0

volumes:
  postgres_data:

networks:
  gamilit-network:
    driver: bridge
```

**Dockerfile.dev para Backend** (`backend/Dockerfile.dev`):
```dockerfile
FROM node:20-alpine

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy source (will be overridden by volume in docker-compose)
COPY . .

# Expose port
EXPOSE 3006

# Hot reload with nodemon
CMD ["npm", "run", "dev"]
```

**Dockerfile.dev para Frontend** (`frontend/Dockerfile.dev`):
```dockerfile
FROM node:20-alpine

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy source (will be overridden by volume in docker-compose)
COPY . .

# Expose port
EXPOSE 3005

# Hot reload with Vite
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]
```

### CA-04: Docker Compose para Production/Staging

**Dado** que necesito ambiente similar a producción
**Cuando** ejecuto `docker-compose -f docker-compose.production.yml up`
**Entonces** el sistema debe:
- Usar imágenes de producción (Dockerfile multi-stage)
- Configurar variables de ambiente de producción
- Sin hot-reload, usando imágenes built
- Configurar health checks
- Usar secrets para credenciales (no hardcodeadas)

**Docker Compose Production** (`docker-compose.production.yml`):
```yaml
version: '3.8'

services:
  postgres:
    image: postgres:16-alpine
    container_name: gamilit-postgres-prod
    environment:
      POSTGRES_DB: ${DB_NAME:-glit_platform}
      POSTGRES_USER: ${DB_USER:-glit_user}
      POSTGRES_PASSWORD: ${DB_PASSWORD:?Database password required}
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USER:-glit_user}"]
      interval: 10s
      timeout: 5s
      retries: 5
    networks:
      - gamilit-network
    restart: unless-stopped

  backend:
    image: ghcr.io/gamilit/backend:${TAG:-latest}
    container_name: gamilit-backend-prod
    environment:
      NODE_ENV: production
      PORT: 3006
      DB_HOST: postgres
      DB_PORT: 5432
      DB_NAME: ${DB_NAME:-glit_platform}
      DB_USER: ${DB_USER:-glit_user}
      DB_PASSWORD: ${DB_PASSWORD:?Database password required}
      DB_SSL: "true"
      JWT_SECRET: ${JWT_SECRET:?JWT secret required}
      CORS_ORIGIN: ${CORS_ORIGIN:-https://gamilit.com}
      LOG_LEVEL: info
    ports:
      - "3006:3006"
    depends_on:
      postgres:
        condition: service_healthy
    networks:
      - gamilit-network
    restart: unless-stopped

  frontend:
    image: ghcr.io/gamilit/frontend:${TAG:-latest}
    container_name: gamilit-frontend-prod
    ports:
      - "80:80"
    depends_on:
      - backend
    networks:
      - gamilit-network
    restart: unless-stopped

volumes:
  postgres_data:

networks:
  gamilit-network:
    driver: bridge
```

**.env.production** (ejemplo, NO commitear):
```bash
# Database
DB_NAME=glit_platform
DB_USER=glit_user
DB_PASSWORD=STRONG_PASSWORD_HERE

# JWT
JWT_SECRET=STRONG_JWT_SECRET_HERE

# CORS
CORS_ORIGIN=https://gamilit.com

# Docker Image Tag
TAG=v1.0.0
```

### CA-05: .dockerignore para Optimización

**Dado** que construyo imágenes Docker
**Cuando** ejecuto `docker build`
**Entonces** el sistema debe:
- Ignorar archivos innecesarios para reducir build context
- Excluir node_modules, tests, docs, etc.
- Reducir tiempo de build

**Backend .dockerignore** (`backend/.dockerignore`):
```
# Dependencies
node_modules
npm-debug.log
yarn-error.log

# Testing
coverage
*.test.ts
*.spec.ts
__tests__
__mocks__

# Documentation
*.md
docs/

# Git
.git
.gitignore
.gitattributes

# IDE
.vscode
.idea
*.swp
*.swo
*~

# Environment
.env
.env.local
.env.*.local

# Build artifacts
dist
build
*.log

# OS
.DS_Store
Thumbs.db
```

**Frontend .dockerignore** (`frontend/.dockerignore`):
```
# Dependencies
node_modules
npm-debug.log

# Testing
coverage
*.test.ts
*.test.tsx
*.spec.ts
*.spec.tsx
__tests__

# Documentation
*.md
docs/

# Git
.git
.gitignore

# IDE
.vscode
.idea

# Environment
.env
.env.local
.env.development
.env.production

# Build artifacts (will be rebuilt in container)
dist
build

# OS
.DS_Store
```

### CA-06: Registry de Imágenes (GitHub Container Registry)

**Dado** que tengo imágenes Docker construidas
**Cuando** publico en GitHub Container Registry
**Entonces** el sistema debe:
- Autenticar con GitHub token
- Pushear imágenes con tags (latest, vX.Y.Z, commit SHA)
- Hacer imágenes accesibles públicamente o privadamente
- Mantener historial de versiones

**Script de Build y Push** (`scripts/docker-build-push.sh`):
```bash
#!/bin/bash
set -e

# Variables
REGISTRY="ghcr.io"
NAMESPACE="gamilit"
VERSION="${1:-latest}"
COMMIT_SHA=$(git rev-parse --short HEAD)

# Authenticate to GitHub Container Registry
echo "$GITHUB_TOKEN" | docker login ghcr.io -u "$GITHUB_USERNAME" --password-stdin

# Build Backend
echo "Building backend image..."
docker build -t $REGISTRY/$NAMESPACE/backend:$VERSION \
             -t $REGISTRY/$NAMESPACE/backend:$COMMIT_SHA \
             -t $REGISTRY/$NAMESPACE/backend:latest \
             -f backend/Dockerfile ./backend

# Build Frontend
echo "Building frontend image..."
docker build -t $REGISTRY/$NAMESPACE/frontend:$VERSION \
             -t $REGISTRY/$NAMESPACE/frontend:$COMMIT_SHA \
             -t $REGISTRY/$NAMESPACE/frontend:latest \
             -f frontend/Dockerfile ./frontend

# Push Backend
echo "Pushing backend images..."
docker push $REGISTRY/$NAMESPACE/backend:$VERSION
docker push $REGISTRY/$NAMESPACE/backend:$COMMIT_SHA
docker push $REGISTRY/$NAMESPACE/backend:latest

# Push Frontend
echo "Pushing frontend images..."
docker push $REGISTRY/$NAMESPACE/frontend:$VERSION
docker push $REGISTRY/$NAMESPACE/frontend:$COMMIT_SHA
docker push $REGISTRY/$NAMESPACE/frontend:latest

echo "✅ Images pushed successfully!"
echo "Backend: $REGISTRY/$NAMESPACE/backend:$VERSION"
echo "Frontend: $REGISTRY/$NAMESPACE/frontend:$VERSION"
```

**Usage**:
```bash
# Set GitHub credentials
export GITHUB_USERNAME="your-username"
export GITHUB_TOKEN="your-token"

# Build and push with version
./scripts/docker-build-push.sh v1.0.0

# Build and push as latest
./scripts/docker-build-push.sh
```

### CA-07: Image Security Scanning

**Dado** que construyo imágenes Docker
**Cuando** ejecuto security scan
**Entonces** el sistema debe:
- Escanear vulnerabilidades con Trivy
- Reportar CVEs críticos y altos
- Fallar build si hay vulnerabilidades críticas
- Generar reporte de seguridad

**Script de Security Scan** (`scripts/docker-security-scan.sh`):
```bash
#!/bin/bash
set -e

# Variables
REGISTRY="ghcr.io"
NAMESPACE="gamilit"
VERSION="${1:-latest}"

# Install Trivy if not present
if ! command -v trivy &> /dev/null; then
    echo "Installing Trivy..."
    wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | sudo apt-key add -
    echo "deb https://aquasecurity.github.io/trivy-repo/deb $(lsb_release -sc) main" | sudo tee /etc/apt/sources.list.d/trivy.list
    sudo apt-get update
    sudo apt-get install trivy -y
fi

# Scan Backend
echo "Scanning backend image for vulnerabilities..."
trivy image --severity HIGH,CRITICAL \
      --exit-code 1 \
      --format table \
      $REGISTRY/$NAMESPACE/backend:$VERSION

# Scan Frontend
echo "Scanning frontend image for vulnerabilities..."
trivy image --severity HIGH,CRITICAL \
      --exit-code 1 \
      --format table \
      $REGISTRY/$NAMESPACE/frontend:$VERSION

echo "✅ Security scan completed!"
```

### CA-08: Image Size Optimization

**Dado** que construyo imágenes Docker
**Cuando** analizo el tamaño
**Entonces** el sistema debe:
- Frontend: <50MB
- Backend: <200MB
- Usar herramientas como `dive` para análisis de layers

**Script de Análisis de Tamaño** (`scripts/docker-analyze-size.sh`):
```bash
#!/bin/bash

echo "=== Docker Image Sizes ==="
echo ""

# Backend
BACKEND_SIZE=$(docker images ghcr.io/gamilit/backend:latest --format "{{.Size}}")
echo "Backend: $BACKEND_SIZE"

# Frontend
FRONTEND_SIZE=$(docker images ghcr.io/gamilit/frontend:latest --format "{{.Size}}")
echo "Frontend: $FRONTEND_SIZE"

echo ""
echo "=== Image Details ==="
docker images | grep gamilit

# Analyze with dive (if installed)
if command -v dive &> /dev/null; then
    echo ""
    echo "=== Analyzing Backend with Dive ==="
    dive ghcr.io/gamilit/backend:latest
fi
```

### CA-09: Local Development Workflow

**Dado** que soy un desarrollador
**Cuando** trabajo localmente con Docker
**Entonces** debo poder:
- Iniciar todos los servicios con un comando: `docker-compose up`
- Ver logs en tiempo real: `docker-compose logs -f backend`
- Hacer cambios en código y ver reflejados inmediatamente (hot-reload)
- Ejecutar migraciones: `docker-compose exec backend npm run migrate`
- Ejecutar tests: `docker-compose exec backend npm test`
- Detener servicios: `docker-compose down`
- Limpiar todo: `docker-compose down -v` (incluyendo volúmenes)

**Makefile para Comandos Comunes** (`Makefile`):
```makefile
.PHONY: help dev prod build push clean logs migrate test

help:
	@echo "GAMILIT Docker Commands"
	@echo "======================="
	@echo "make dev        - Start development environment"
	@echo "make prod       - Start production environment"
	@echo "make build      - Build Docker images"
	@echo "make push       - Push images to registry"
	@echo "make logs       - Show logs"
	@echo "make migrate    - Run database migrations"
	@echo "make test       - Run tests"
	@echo "make clean      - Stop and remove containers"

dev:
	docker-compose up -d
	@echo "✅ Development environment started"
	@echo "Frontend: http://localhost:3005"
	@echo "Backend: http://localhost:3006"

prod:
	docker-compose -f docker-compose.production.yml up -d
	@echo "✅ Production environment started"

build:
	docker-compose build
	@echo "✅ Images built successfully"

push:
	./scripts/docker-build-push.sh $(VERSION)

logs:
	docker-compose logs -f

migrate:
	docker-compose exec backend npm run migrate
	@echo "✅ Migrations executed"

test:
	docker-compose exec backend npm test

clean:
	docker-compose down -v
	@echo "✅ Containers and volumes removed"
```

---

## Notas Técnicas

### Multi-Stage Build Benefits

**Size Comparison**:
```
Backend (single-stage):  ~850MB
Backend (multi-stage):   ~150MB  (82% reduction)

Frontend (single-stage): ~1.2GB
Frontend (multi-stage):  ~25MB   (98% reduction)
```

**Why Multi-Stage?**
- Stage 1 (Build): Includes devDependencies, TypeScript compiler, build tools
- Stage 2 (Production): Only runtime dependencies + compiled code
- Result: Smaller images = faster pulls, less bandwidth, better security

### Layer Caching Strategy

**Optimal Order**:
1. COPY package*.json (changes rarely)
2. RUN npm install (cached if package.json unchanged)
3. COPY source code (changes frequently)
4. RUN build

**Bad Order**:
1. COPY all files
2. RUN npm install + build
(Result: Cache invalidated on any file change)

### Alpine vs Debian Base Images

| Aspect | Alpine | Debian |
|--------|--------|--------|
| Size | ~5MB | ~124MB |
| Package Manager | apk | apt |
| C Library | musl | glibc |
| Security | Smaller attack surface | More packages |
| Compatibility | Some native modules fail | Better compatibility |

**Recommendation**: Use Alpine unless native modules require glibc

### Health Checks

**Purpose**:
- Container orchestrators (Kubernetes, Docker Swarm) use health checks
- Determines if container is ready to receive traffic
- Triggers restarts if unhealthy

**Types**:
- **Liveness**: Is container alive? (restart if fails)
- **Readiness**: Is container ready for traffic? (remove from load balancer if fails)
- **Startup**: Give slow containers time to start

---

## Definición de Terminado (DoD)

### Dockerfiles
- [ ] Backend Dockerfile multi-stage implementado
- [ ] Frontend Dockerfile multi-stage implementado
- [ ] Dockerfiles optimizados (<5min build, size targets alcanzados)
- [ ] Health checks configurados
- [ ] Usuario no-root configurado

### Docker Compose
- [ ] docker-compose.yml para desarrollo funcional
- [ ] docker-compose.production.yml para staging/producción funcional
- [ ] Hot-reload funcionando en desarrollo
- [ ] Networking entre servicios configurado
- [ ] Volúmenes persistentes para PostgreSQL

### .dockerignore
- [ ] .dockerignore para backend creado
- [ ] .dockerignore para frontend creado
- [ ] Build context reducido significativamente

### Registry
- [ ] Imágenes publicadas en GitHub Container Registry
- [ ] Tags apropiados (latest, vX.Y.Z, commit SHA)
- [ ] Scripts de build y push documentados

### Security
- [ ] Security scanning con Trivy configurado
- [ ] 0 vulnerabilidades críticas en imágenes
- [ ] Secrets NO incluidos en imágenes

### Documentación
- [ ] README con instrucciones de Docker
- [ ] Makefile con comandos comunes
- [ ] Scripts documentados
- [ ] Troubleshooting guide

### Testing
- [ ] Imágenes construyen exitosamente
- [ ] Contenedores inician correctamente
- [ ] Health checks pasan
- [ ] Hot-reload funciona en desarrollo
- [ ] Networking funcional entre servicios
- [ ] Build time <5min backend, <3min frontend
- [ ] Image size <200MB backend, <50MB frontend

---

## Dependencias

### Depende de (Bloqueantes)
- **Código Fuente**: Frontend y Backend con código completo
- **Package.json**: Dependencias definidas
- **Build Scripts**: npm scripts configurados (build, dev, migrate)

### Bloquea a (Posteriores)
- **US-007-01**: Kubernetes Setup - requiere imágenes Docker
- **US-007-04**: CI/CD Pipeline - requiere Dockerfiles para automatización

### Relacionadas
- **DEPLOYMENT-GUIDE.md**: Documentación de deployment con Docker

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Build time muy largo | Media | Medio | Optimizar layer caching, usar cache de npm |
| Imágenes muy grandes | Media | Medio | Multi-stage builds, Alpine base, .dockerignore |
| Native modules fallan en Alpine | Media | Alto | Usar Debian slim si es necesario, o compilar módulos |
| Hot-reload no funciona en Docker | Baja | Medio | Configurar volúmenes correctamente, usar polling |
| Secrets expuestos en imágenes | Baja | Crítico | Code review estricto, security scanning |

---

## Estimación Detallada

### Desglose de Tareas (10 SP = 2 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Dockerfile multi-stage Backend | 3h | DevOps Engineer |
| Dockerfile multi-stage Frontend | 2h | DevOps Engineer |
| Nginx configuration para SPA | 1h | DevOps Engineer |
| Docker Compose para desarrollo | 3h | DevOps Engineer |
| Docker Compose para producción | 2h | DevOps Engineer |
| .dockerignore optimization | 1h | DevOps Engineer |
| Scripts de build y push | 2h | DevOps Engineer |
| Security scanning con Trivy | 2h | DevOps Engineer |
| Testing de imágenes | 2h | DevOps + QA |
| Documentación y Makefile | 2h | DevOps Engineer |
| **TOTAL** | **20h** | **~2 días** |

---

## Progreso

### Estado Actual: ❌ PENDIENTE

**Dockerfiles**: 0%
- [ ] Backend Dockerfile
- [ ] Frontend Dockerfile
- [ ] Health checks

**Docker Compose**: 0%
- [ ] Development
- [ ] Production

**Optimización**: 0%
- [ ] .dockerignore
- [ ] Multi-stage builds
- [ ] Size optimization

**Registry**: 0%
- [ ] GitHub Container Registry setup
- [ ] Build scripts
- [ ] Push automation

**Security**: 0%
- [ ] Trivy scanning
- [ ] Vulnerability fixes

**Documentación**: 0%
- [ ] README
- [ ] Makefile
- [ ] Scripts

---

## Tags

#docker #containerization #devops #dockerfile #docker-compose #multi-stage #optimization #security #pending

---

## Referencias

- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Multi-Stage Builds](https://docs.docker.com/build/building/multi-stage/)
- [Dockerfile Reference](https://docs.docker.com/engine/reference/builder/)
- [Docker Compose Specification](https://docs.docker.com/compose/compose-file/)
- [GitHub Container Registry](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry)
- [Trivy Security Scanner](https://github.com/aquasecurity/trivy)
- [Dive - Docker Image Analysis](https://github.com/wagoodman/dive)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: DevOps Lead - Equipo GAMILIT
**Revisado por**: Tech Lead, Backend Lead, Frontend Lead
**Estado**: Pendiente de inicio en Sprint 8
