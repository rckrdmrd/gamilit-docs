# US-001-03: Node.js Backend API Setup

**Story ID:** US-001-03
**Epic:** EP001 - Foundation and Architecture
**Story Points:** 21 SP
**Priority:** CRITICAL
**Status:** Todo
**Assignee:** Backend Developer
**Sprint:** Sprint 1 (Days 2-5)
**Created:** 2025-10-28

---

## Historia de Usuario

**Como** desarrollador backend
**Quiero** un servidor API Node.js con framework Express y arquitectura bien estructurada
**Para** construir endpoints RESTful para la plataforma con middleware adecuado, manejo de errores robusto, y documentación automática de API

---

## Valor de Negocio

Esta historia establece la fundación backend API para la Plataforma Gamilit con arquitectura escalable y mantenible. Un backend bien estructurado es fundamental porque:
- Proporciona una base sólida para todos los endpoints de API que se desarrollarán en el proyecto
- Implementa middleware centralizado para logging, CORS, y error handling que mejora debugging y seguridad
- Incluye documentación automática con Swagger que facilita integración frontend y onboarding de desarrolladores
- Establece patrones arquitectónicos (controllers, services, models) que garantizan consistencia y mantenibilidad

---

## Description

Create a Node.js 20+ backend application using Express.js framework. Configure API routing structure, implement middleware for logging, error handling, and CORS, establish database connection, create health check endpoints, and set up API documentation with Swagger/OpenAPI.

This story establishes the backend API foundation for the Gamilit Platform with a scalable, maintainable architecture.

---

## Criterios de Aceptación

### Inicialización del Proyecto
- [ ] **Dado que** necesito crear un backend API, **cuando** inicializo el proyecto Node.js 20+, **entonces** debe crearse en `/home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend` con TypeScript, ESLint, Prettier, y Git configurados

### Configuración de Express y Middleware
- [ ] **Dado que** necesito manejar requests HTTP, **cuando** configuro Express, **entonces** debe incluir middleware para CORS (permitiendo origen frontend), body parser (JSON y URL-encoded), logger (Morgan), y error handler centralizado

- [ ] **Dado que** necesito debugging, **cuando** una request llega, **entonces** debe loggearse con timestamp, método HTTP, URL, y tiempo de respuesta en desarrollo

- [ ] **Dado que** ocurre un error, **cuando** el error handler lo captura, **entonces** debe loggear el error completo, retornar mensaje apropiado según ambiente (detallado en dev, genérico en prod), y status code correcto

### Estructura de API y Routing
- [ ] **Dado que** necesito organizar endpoints, **cuando** configuro routing, **entonces** debe tener versioning `/api/v1` y rutas organizadas por recurso (health, auth, users) con controllers separados

- [ ] **Dado que** necesito health checks, **cuando** hago GET a `/api/v1/health`, **entonces** debe retornar status ok, timestamp, uptime, y version en <50ms

- [ ] **Dado que** necesito verificar database, **cuando** hago GET a `/api/v1/health/db`, **entonces** debe ejecutar query de prueba y retornar status de conexión con response time

### Conexión a Base de Datos
- [ ] **Dado que** necesito conectar a PostgreSQL, **cuando** el servidor inicia, **entonces** debe establecer conexión con pool configurado, retry logic (3 intentos), y logging de estado de conexión

- [ ] **Dado que** la conexión a DB falla, **cuando** se agotan los reintentos, **entonces** debe loggear error detallado y continuar servidor en modo degradado (sin DB)

### Documentación API con Swagger
- [ ] **Dado que** necesito documentar endpoints, **cuando** accedo a `/api/docs`, **entonces** Swagger UI debe mostrar todos los endpoints con descripciones, parámetros, schemas de request/response, y ejemplos

- [ ] **Dado que** agrego JSDoc a un endpoint, **cuando** regenero documentación, **entonces** Swagger debe reflejar los cambios automáticamente

### Graceful Shutdown
- [ ] **Dado que** recibo señal de terminación (SIGTERM/SIGINT), **cuando** el servidor se apaga, **entonces** debe cerrar conexiones DB, completar requests en curso, y terminar proceso limpiamente en <5 segundos

## Notas Técnicas

### Project Structure
```
gamilit-platform-backend/
├── src/
│   ├── routes/             # API route definitions
│   │   ├── v1/
│   │   │   ├── index.ts    # V1 routes aggregator
│   │   │   ├── auth.routes.ts
│   │   │   ├── users.routes.ts
│   │   │   └── health.routes.ts
│   │   └── index.ts
│   ├── controllers/        # Request handlers
│   │   ├── auth.controller.ts
│   │   ├── users.controller.ts
│   │   └── health.controller.ts
│   ├── services/           # Business logic
│   │   ├── auth.service.ts
│   │   ├── users.service.ts
│   │   └── database.service.ts
│   ├── models/             # Database models/schemas
│   │   ├── User.model.ts
│   │   ├── Organization.model.ts
│   │   └── index.ts
│   ├── middleware/         # Custom middleware
│   │   ├── errorHandler.ts
│   │   ├── logger.ts
│   │   ├── validator.ts
│   │   ├── cors.ts
│   │   └── index.ts
│   ├── utils/              # Utility functions
│   │   ├── response.ts
│   │   ├── errors.ts
│   │   └── index.ts
│   ├── config/             # Configuration files
│   │   ├── database.ts
│   │   ├── server.ts
│   │   └── index.ts
│   ├── types/              # TypeScript type definitions
│   │   ├── express.d.ts
│   │   ├── api.types.ts
│   │   └── index.ts
│   ├── app.ts              # Express app configuration
│   └── server.ts           # Server entry point
├── migrations/             # Database migrations
├── seeds/                  # Seed data scripts
├── .env.example            # Environment variables template
├── .eslintrc.json          # ESLint configuration
├── .prettierrc             # Prettier configuration
├── tsconfig.json           # TypeScript configuration
├── package.json
└── README.md
```

### Middleware Configuration Example

```typescript
// src/app.ts
import express from 'express';
import cors from 'cors';
import morgan from 'morgan';
import { errorHandler } from './middleware/errorHandler';
import { notFoundHandler } from './middleware/notFoundHandler';
import v1Routes from './routes/v1';

const app = express();

// CORS configuration
app.use(cors({
  origin: process.env.FRONTEND_URL || 'http://localhost:5173',
  credentials: true,
}));

// Body parser middleware
app.use(express.json({ limit: '10mb' }));
app.use(express.urlencoded({ extended: true, limit: '10mb' }));

// Request logging
if (process.env.NODE_ENV === 'development') {
  app.use(morgan('dev'));
} else {
  app.use(morgan('combined'));
}

// API routes
app.use('/api/v1', v1Routes);

// Error handling
app.use(notFoundHandler);
app.use(errorHandler);

export default app;
```

### Health Check Response Examples

```typescript
// GET /api/v1/health
{
  "status": "ok",
  "timestamp": "2025-10-28T10:30:00Z",
  "uptime": 12345,
  "version": "1.0.0"
}

// GET /api/v1/health/db
{
  "status": "ok",
  "database": "connected",
  "responseTime": "15ms"
}

// GET /api/v1/health/detailed
{
  "status": "ok",
  "timestamp": "2025-10-28T10:30:00Z",
  "uptime": 12345,
  "version": "1.0.0",
  "database": {
    "status": "connected",
    "responseTime": "15ms"
  },
  "memory": {
    "used": "125MB",
    "total": "512MB"
  },
  "environment": "development"
}
```

### Database Connection Configuration

```typescript
// src/config/database.ts
import { Pool } from 'pg';
import logger from '../utils/logger';

const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  max: 20,
  idleTimeoutMillis: 30000,
  connectionTimeoutMillis: 2000,
});

export async function connectDatabase(retries = 3): Promise<void> {
  for (let i = 0; i < retries; i++) {
    try {
      const client = await pool.connect();
      await client.query('SELECT 1');
      client.release();
      logger.info('Database connected successfully');
      return;
    } catch (error) {
      logger.error(`Database connection attempt ${i + 1} failed:`, error);
      if (i === retries - 1) {
        logger.error('Max retries reached. Continuing without database...');
        throw error;
      }
      await new Promise(resolve => setTimeout(resolve, 2000));
    }
  }
}

export const query = (text: string, params?: any[]) => pool.query(text, params);
```

### Environment Variables

```env
# .env.example
NODE_ENV=development
PORT=3000
DATABASE_URL=postgresql://gamilit_admin:password@localhost:5432/gamilit_platform
FRONTEND_URL=http://localhost:5173
LOG_LEVEL=debug
API_VERSION=1.0.0
```

### Swagger Configuration

```typescript
// src/config/swagger.ts
import swaggerJsdoc from 'swagger-jsdoc';
import swaggerUi from 'swagger-ui-express';

const options = {
  definition: {
    openapi: '3.0.0',
    info: {
      title: 'Gamilit Platform API',
      version: '1.0.0',
      description: 'API documentation for Gamilit Platform',
    },
    servers: [
      {
        url: 'http://localhost:3000/api/v1',
        description: 'Development server',
      },
    ],
  },
  apis: ['./src/routes/**/*.ts', './src/controllers/**/*.ts'],
};

export const swaggerSpec = swaggerJsdoc(options);
export const swaggerUiOptions = {
  customCss: '.swagger-ui .topbar { display: none }',
};
```

---

## Mockups/Diseños

No aplica para esta historia (solo backend API).

---

## Technical Details

### Technology Stack
- **Runtime:** Node.js 20+
- **Framework:** Express.js 4+
- **Language:** TypeScript 5+
- **Database Client:** pg (node-postgres) or TypeORM
- **Logger:** Morgan + Winston
- **Validation:** express-validator or Joi
- **API Docs:** Swagger UI + swagger-jsdoc
- **Port:** 3000

### Package Dependencies
```json
{
  "dependencies": {
    "express": "^4.18.2",
    "cors": "^2.8.5",
    "dotenv": "^16.3.1",
    "morgan": "^1.10.0",
    "winston": "^3.11.0",
    "pg": "^8.11.3",
    "express-validator": "^7.0.1",
    "swagger-jsdoc": "^6.2.8",
    "swagger-ui-express": "^5.0.0"
  },
  "devDependencies": {
    "@types/express": "^4.17.21",
    "@types/cors": "^2.8.17",
    "@types/morgan": "^1.9.9",
    "@types/node": "^20.10.0",
    "@types/swagger-jsdoc": "^6.0.4",
    "@types/swagger-ui-express": "^4.1.6",
    "@typescript-eslint/eslint-plugin": "^6.13.0",
    "@typescript-eslint/parser": "^6.13.0",
    "eslint": "^8.55.0",
    "prettier": "^3.1.0",
    "ts-node-dev": "^2.0.0",
    "typescript": "^5.3.0"
  }
}
```

### Scripts
```json
{
  "scripts": {
    "dev": "ts-node-dev --respawn --transpile-only src/server.ts",
    "build": "tsc",
    "start": "node dist/server.js",
    "lint": "eslint src/**/*.ts",
    "format": "prettier --write src/**/*.ts",
    "type-check": "tsc --noEmit"
  }
}
```

---

## Dependencias

- **Depende de**: US-001-01 (PostgreSQL Architecture) - dependencia parcial, puede iniciar sin DB
- **Bloquea a**:
  - US-001-04: Database Configuration (necesita backend API)
  - US-001-05: Development Environment (necesita backend para Docker)
  - US-001-06: CI/CD Pipeline (necesita backend build)
  - US-002-XX: Cualquier historia que requiera endpoints de API

### Dependencias Externas
- Node.js 20+ instalado
- npm package manager
- PostgreSQL database running (para health check DB)
- Editor de código con soporte TypeScript (VSCode recomendado)

---

## Testing Requirements

### Manual Tests
- [ ] Development server starts: `npm run dev`
- [ ] Server accessible at http://localhost:3000
- [ ] Health check endpoint returns 200: `GET /api/v1/health`
- [ ] Database health check works: `GET /api/v1/health/db`
- [ ] Swagger UI accessible: http://localhost:3000/api/docs
- [ ] CORS allows frontend origin
- [ ] Hot reload works when editing code
- [ ] TypeScript compilation passes: `npm run type-check`
- [ ] Linting passes: `npm run lint`
- [ ] Production build succeeds: `npm run build`
- [ ] Production server starts: `npm start`

### Automated Tests (Future)
- Unit tests for controllers and services
- Integration tests for API endpoints
- Database connection tests

---

## Tasks Breakdown

### Day 2: Project Setup and Basic Configuration (4 hours)
1. [ ] Create Node.js + TypeScript project (0.5 hours)
2. [ ] Set up project structure (1 hour)
3. [ ] Configure TypeScript, ESLint, Prettier (0.5 hours)
4. [ ] Install Express and basic dependencies (0.5 hours)
5. [ ] Create basic Express app (1 hour)
6. [ ] Configure environment variables (0.5 hours)

### Day 3: Middleware and Database Connection (4 hours)
1. [ ] Implement CORS middleware (0.5 hours)
2. [ ] Implement logger middleware (1 hour)
3. [ ] Implement error handler middleware (1.5 hours)
4. [ ] Set up database connection (1 hour)

### Day 4: API Routing and Health Checks (4 hours)
1. [ ] Create API versioning structure (1 hour)
2. [ ] Implement health check endpoints (1 hour)
3. [ ] Create placeholder auth routes (1 hour)
4. [ ] Create placeholder user routes (1 hour)

### Day 5: Documentation and Finalization (4 hours)
1. [ ] Set up Swagger/OpenAPI (2 hours)
2. [ ] Document all endpoints (1 hour)
3. [ ] Test all functionality (0.5 hours)
4. [ ] Write README documentation (0.5 hours)

**Total Estimated Hours:** 16 hours base + 8 hours complexity = 24 hours (21 SP)

---

## Estimación

- **Story Points**: 21 SP
- **Horas estimadas**: 24 horas (3 días)
- **Complejidad**: Alta
- **Riesgo**: Medio

---

## Información Adicional

- **Prioridad**: CRÍTICA
- **Sprint**: Sprint 1 (Días 3-5)
- **Asignado**: Backend Developer 1
- **Estado**: Pendiente
- **Tags**: #foundation #backend #nodejs #express #api #middleware #swagger

---

## Definition of Done

- [ ] Código implementado y funcional
- [ ] Tests unitarios escritos y pasando (≥80% cobertura de controllers/services)
- [ ] Tests de integración completados (health endpoints, middleware)
- [ ] TypeScript sin errores (npm run type-check pasa)
- [ ] ESLint sin errores (npm run lint pasa)
- [ ] Code review aprobado por Tech Lead
- [ ] Documentación actualizada (README, Swagger docs)
- [ ] Sin vulnerabilidades de seguridad (npm audit)
- [ ] Performance validado (health check <50ms, build <20s)
- [ ] Desplegado en ambiente de desarrollo
- [ ] Hot reload funcionando correctamente
- [ ] Build de producción exitoso
- [ ] Graceful shutdown probado
- [ ] Demo completado al equipo

---

## Risks and Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Database connection issues | HIGH | Implement retry logic and detailed error logging |
| Middleware configuration complexity | MEDIUM | Use battle-tested middleware packages |
| TypeScript configuration issues | MEDIUM | Use standard tsconfig for Node.js |
| Error handling edge cases | MEDIUM | Implement comprehensive error middleware early |

---

## Documentation Deliverables

### 1. README.md
- Project overview
- Setup instructions
- Available scripts
- API documentation link
- Project structure explanation

### 2. API Documentation (Swagger)
- All endpoints documented
- Request/response schemas
- Example requests
- Authentication requirements

### 3. Middleware Documentation
- Middleware order explanation
- Custom middleware usage
- Error handling guide

---

## Success Metrics

- [ ] Development server starts in < 5 seconds
- [ ] Health check responds in < 50ms
- [ ] Database connection succeeds in < 3 seconds
- [ ] Production build completes in < 20 seconds
- [ ] Zero TypeScript errors
- [ ] Zero ESLint errors
- [ ] API response time < 200ms average

---

## Progreso

- [ ] Análisis completado (0%)
- [ ] Desarrollo iniciado (0%)
- [ ] Tests escritos (0%)
- [ ] Code review (0%)
- [ ] Documentación (0%)
- [ ] Validación QA (0%)
- [ ] Desplegado (0%)

---

## Comentarios

### Notas de Implementación
- Usar Winston para logging estructurado (mejor que console.log)
- Implementar async error wrapper para evitar try-catch repetitivo
- Separar concerns: routes -> controllers -> services -> models
- Validación de environment variables al inicio para fail-fast

### Decisiones Técnicas
- Express elegido por madurez, ecosistema, y simplicidad
- TypeScript strict mode para máxima type safety
- pg (node-postgres) preferido sobre TypeORM para control fino de queries
- Swagger para documentación automática que se mantiene sincronizada con código
- Morgan para request logging, Winston para application logging

### Consideraciones de Seguridad
- CORS configurado estrictamente para solo frontend conocido
- Body parser con límite de payload para prevenir DoS
- Input validation con express-validator en endpoints futuros
- No exponer stack traces en producción

---

## Example Code Snippets

### Server Entry Point (server.ts)
```typescript
import app from './app';
import { connectDatabase } from './config/database';
import logger from './utils/logger';

const PORT = process.env.PORT || 3000;

async function startServer() {
  try {
    // Connect to database
    await connectDatabase();
    logger.info('Database connected successfully');

    // Start server
    const server = app.listen(PORT, () => {
      logger.info(`Server running on port ${PORT}`);
      logger.info(`Environment: ${process.env.NODE_ENV}`);
      logger.info(`API Documentation: http://localhost:${PORT}/api/docs`);
    });

    // Graceful shutdown
    const gracefulShutdown = () => {
      logger.info('Received shutdown signal, closing server gracefully');
      server.close(() => {
        logger.info('Server closed');
        process.exit(0);
      });
    };

    process.on('SIGTERM', gracefulShutdown);
    process.on('SIGINT', gracefulShutdown);
  } catch (error) {
    logger.error('Failed to start server:', error);
    process.exit(1);
  }
}

startServer();
```

### Error Handler Middleware
```typescript
import { Request, Response, NextFunction } from 'express';
import logger from '../utils/logger';

export class AppError extends Error {
  statusCode: number;
  isOperational: boolean;

  constructor(message: string, statusCode: number) {
    super(message);
    this.statusCode = statusCode;
    this.isOperational = true;
    Error.captureStackTrace(this, this.constructor);
  }
}

export const errorHandler = (
  err: Error | AppError,
  req: Request,
  res: Response,
  next: NextFunction
) => {
  logger.error('Error:', err);

  if (err instanceof AppError) {
    return res.status(err.statusCode).json({
      status: 'error',
      message: err.message,
    });
  }

  // Unknown errors
  return res.status(500).json({
    status: 'error',
    message: process.env.NODE_ENV === 'production'
      ? 'Internal server error'
      : err.message,
  });
};
```

### Health Check Controller
```typescript
import { Request, Response } from 'express';
import { query } from '../config/database';

export const getHealth = (req: Request, res: Response) => {
  res.json({
    status: 'ok',
    timestamp: new Date().toISOString(),
    uptime: process.uptime(),
    version: process.env.npm_package_version || '1.0.0',
  });
};

export const getHealthDb = async (req: Request, res: Response) => {
  const startTime = Date.now();
  try {
    await query('SELECT 1');
    const responseTime = Date.now() - startTime;

    res.json({
      status: 'ok',
      database: 'connected',
      responseTime: `${responseTime}ms`,
    });
  } catch (error) {
    res.status(503).json({
      status: 'error',
      database: 'disconnected',
      error: error.message,
    });
  }
};
```

---

## Related Documents

- [EPIC-001 README](../README.md)
- [Features List](../features.md)
- [Kanban Board](../tablero-kanban.md)
- [US-001-01: PostgreSQL Architecture](./US-001-01-postgresql-architecture.md)

---

## Change Log

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2025-10-28 | Backend Developer | Initial story created |

---

**Story Owner:** Backend Developer
**Reviewer:** Tech Lead
**Status:** Ready for Sprint 1
