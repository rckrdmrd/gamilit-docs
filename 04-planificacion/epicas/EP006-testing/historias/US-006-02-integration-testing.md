# US-006-02: Integration Testing

## Información Básica

- **ID**: US-006-02
- **Título**: Integration Testing - API, Database y Servicios Externos
- **Epic**: EP006 - Testing and QA Comprehensive
- **Categoría**: Integration Testing
- **Sprint**: Sprint 12
- **Estimación**: 18 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** QA Engineer del equipo Gamilit
**Quiero** implementar pruebas de integración para validar la interacción entre componentes, APIs y bases de datos
**Para** asegurar que todos los módulos del sistema funcionan correctamente cuando se integran entre sí

---

## Valor de Negocio

### Impacto en Calidad
- **Validación de Flujos Completos**: Garantizar que los flujos end-to-end críticos funcionan correctamente
- **Detección de Problemas de Integración**: Identificar incompatibilidades entre módulos antes de producción
- **Confianza en Despliegues**: Validar que cambios en un módulo no rompen integraciones existentes
- **Reducción de Bugs en Producción**: Los integration tests detectan el 60% de bugs que unit tests no capturan

### Métricas de Éxito
- **API Coverage**: ≥80% de endpoints críticos testeados
- **Test Success Rate**: ≥98% de tests pasando
- **Execution Time**: <10 minutos para suite completa
- **Flakiness**: <2% de tests inestables

---

## Criterios de Aceptación

### CA-01: Testing de API REST Endpoints
**Dado** que existen endpoints REST en el backend
**Cuando** se escriben integration tests
**Entonces** deben validar:
- **Autenticación**: Endpoints protegidos requieren JWT válido
- **Autorización**: Usuarios solo acceden a sus recursos permitidos
- **Request Validation**: Rechazar requests con datos inválidos
- **Response Format**: Respuestas siguen el schema definido
- **Status Codes**: Códigos HTTP correctos (200, 201, 400, 401, 404, 500)
- **Error Handling**: Mensajes de error claros y consistentes

**Ejemplo de test con Supertest**:
```typescript
// __tests__/integration/api/mechanics.test.ts
import request from 'supertest'
import { app } from '../../../src/app'
import { createTestUser, getAuthToken } from '../../helpers/auth'

describe('POST /api/mechanics/complete', () => {
  let authToken: string
  let userId: string

  beforeAll(async () => {
    const user = await createTestUser()
    userId = user.id
    authToken = await getAuthToken(user)
  })

  it('should complete mechanic successfully with valid data', async () => {
    const response = await request(app)
      .post('/api/mechanics/complete')
      .set('Authorization', `Bearer ${authToken}`)
      .send({
        mechanicId: 'crossword-marie-curie',
        userId: userId,
        score: 85,
        timeElapsed: 540,
        hintsUsed: 2,
      })
      .expect(201)

    expect(response.body).toMatchObject({
      success: true,
      rewards: {
        mlCoins: expect.any(Number),
        xp: expect.any(Number),
        badges: expect.any(Array),
      },
    })
  })

  it('should reject request without authentication', async () => {
    await request(app)
      .post('/api/mechanics/complete')
      .send({ mechanicId: 'test', userId, score: 100 })
      .expect(401)
  })

  it('should reject invalid mechanic data', async () => {
    const response = await request(app)
      .post('/api/mechanics/complete')
      .set('Authorization', `Bearer ${authToken}`)
      .send({
        mechanicId: '', // Invalid: empty string
        userId: userId,
        score: -10, // Invalid: negative score
      })
      .expect(400)

    expect(response.body.errors).toContain('mechanicId is required')
    expect(response.body.errors).toContain('score must be positive')
  })

  it('should prevent duplicate completions', async () => {
    const payload = {
      mechanicId: 'crossword-test',
      userId,
      score: 90,
    }

    // First completion: success
    await request(app)
      .post('/api/mechanics/complete')
      .set('Authorization', `Bearer ${authToken}`)
      .send(payload)
      .expect(201)

    // Second completion: should fail
    const response = await request(app)
      .post('/api/mechanics/complete')
      .set('Authorization', `Bearer ${authToken}`)
      .send(payload)
      .expect(409) // Conflict

    expect(response.body.error).toBe('Mechanic already completed')
  })
})
```

**Coverage Target**: ≥80% de endpoints críticos

### CA-02: Testing de Integración con Base de Datos
**Dado** que la aplicación usa PostgreSQL
**Cuando** se ejecutan integration tests
**Entonces** deben:
- Usar base de datos de test aislada (test_gamilit_db)
- Ejecutar migraciones antes de cada test suite
- Limpiar datos entre tests (rollback o truncate)
- Validar constraints y relaciones de BD
- Testear transacciones (commit y rollback)
- Verificar índices y performance de queries

**Setup de BD de Test**:
```typescript
// __tests__/setup.ts
import { Pool } from 'pg'
import { migrate } from '../src/db/migrations'

let testDb: Pool

beforeAll(async () => {
  // Create test database connection
  testDb = new Pool({
    host: process.env.TEST_DB_HOST || 'localhost',
    database: process.env.TEST_DB_NAME || 'gamilit_test',
    user: process.env.TEST_DB_USER || 'test_user',
    password: process.env.TEST_DB_PASSWORD || 'test_password',
  })

  // Run migrations
  await migrate(testDb)
})

beforeEach(async () => {
  // Clean database before each test
  await testDb.query('TRUNCATE TABLE user_mechanics_progress CASCADE')
  await testDb.query('TRUNCATE TABLE badges CASCADE')
  await testDb.query('TRUNCATE TABLE users CASCADE')
})

afterAll(async () => {
  await testDb.end()
})

export { testDb }
```

**Ejemplo de test de BD**:
```typescript
// __tests__/integration/db/userProgress.test.ts
import { testDb } from '../../setup'
import { saveUserProgress, getUserProgress } from '../../../src/services/progressService'

describe('User Progress Database Integration', () => {
  it('should save and retrieve user progress correctly', async () => {
    const userId = 'test-user-123'
    const progressData = {
      mechanicId: 'crossword-1',
      progress: 65,
      hintsUsed: 2,
      currentState: { grid: [...], completed: false },
    }

    // Save progress
    await saveUserProgress(userId, progressData)

    // Retrieve and verify
    const retrieved = await getUserProgress(userId, 'crossword-1')

    expect(retrieved).toMatchObject({
      progress: 65,
      hintsUsed: 2,
      currentState: expect.objectContaining({
        completed: false,
      }),
    })
  })

  it('should enforce foreign key constraints', async () => {
    const invalidUserId = 'non-existent-user'

    await expect(
      saveUserProgress(invalidUserId, { mechanicId: 'test', progress: 50 })
    ).rejects.toThrow('foreign key constraint')
  })

  it('should handle concurrent updates correctly', async () => {
    const userId = 'test-user-456'

    // Simulate concurrent updates
    await Promise.all([
      saveUserProgress(userId, { mechanicId: 'm1', progress: 50 }),
      saveUserProgress(userId, { mechanicId: 'm2', progress: 75 }),
      saveUserProgress(userId, { mechanicId: 'm3', progress: 100 }),
    ])

    // Verify all updates succeeded
    const progressM1 = await getUserProgress(userId, 'm1')
    const progressM2 = await getUserProgress(userId, 'm2')
    const progressM3 = await getUserProgress(userId, 'm3')

    expect(progressM1.progress).toBe(50)
    expect(progressM2.progress).toBe(75)
    expect(progressM3.progress).toBe(100)
  })
})
```

### CA-03: Testing de Autenticación y Autorización
**Dado** que el sistema usa JWT para autenticación
**Cuando** se prueban flujos de autenticación
**Entonces** deben validar:
- **Login exitoso**: Retorna JWT válido
- **Login fallido**: Credenciales incorrectas retornan 401
- **Token expirado**: Rechaza tokens caducados
- **Token inválido**: Rechaza tokens malformados
- **Refresh token**: Permite renovar tokens expirados
- **Role-based access**: Usuarios solo acceden según su rol

**Ejemplo de test de autenticación**:
```typescript
// __tests__/integration/auth/authentication.test.ts
import request from 'supertest'
import { app } from '../../../src/app'

describe('Authentication Flow', () => {
  const validCredentials = {
    email: 'student@test.com',
    password: 'SecurePass123!',
  }

  beforeEach(async () => {
    // Create test user
    await request(app)
      .post('/api/auth/register')
      .send({
        ...validCredentials,
        role: 'student',
        name: 'Test Student',
      })
  })

  it('should login successfully with valid credentials', async () => {
    const response = await request(app)
      .post('/api/auth/login')
      .send(validCredentials)
      .expect(200)

    expect(response.body).toHaveProperty('token')
    expect(response.body).toHaveProperty('user')
    expect(response.body.user.email).toBe(validCredentials.email)
  })

  it('should reject invalid credentials', async () => {
    const response = await request(app)
      .post('/api/auth/login')
      .send({
        email: validCredentials.email,
        password: 'WrongPassword',
      })
      .expect(401)

    expect(response.body.error).toBe('Invalid credentials')
  })

  it('should protect routes requiring authentication', async () => {
    await request(app)
      .get('/api/user/profile')
      .expect(401)

    const loginResponse = await request(app)
      .post('/api/auth/login')
      .send(validCredentials)

    const { token } = loginResponse.body

    await request(app)
      .get('/api/user/profile')
      .set('Authorization', `Bearer ${token}`)
      .expect(200)
  })

  it('should enforce role-based access control', async () => {
    // Login as student
    const studentLogin = await request(app)
      .post('/api/auth/login')
      .send(validCredentials)

    const studentToken = studentLogin.body.token

    // Try to access HR-only endpoint
    await request(app)
      .get('/api/hr/analytics')
      .set('Authorization', `Bearer ${studentToken}`)
      .expect(403) // Forbidden

    expect(response.body.error).toBe('Insufficient permissions')
  })
})
```

### CA-04: Testing de WebSocket y Real-time Features
**Dado** que el sistema usa Socket.io para comunicación real-time
**Cuando** se prueban funcionalidades en tiempo real
**Entonces** deben validar:
- **Conexión exitosa**: Cliente se conecta al servidor
- **Autenticación WebSocket**: Solo usuarios autenticados pueden conectarse
- **Eventos bidireccionales**: Cliente y servidor intercambian mensajes
- **Broadcasting**: Mensajes llegan a múltiples clientes
- **Disconnection handling**: Limpieza correcta al desconectar

**Ejemplo de test WebSocket**:
```typescript
// __tests__/integration/websocket/leaderboard.test.ts
import { io, Socket } from 'socket.io-client'
import { createTestServer } from '../../helpers/server'
import { getAuthToken } from '../../helpers/auth'

describe('Leaderboard WebSocket Integration', () => {
  let serverInstance: any
  let clientSocket: Socket
  let authToken: string

  beforeAll(async () => {
    serverInstance = await createTestServer()
    authToken = await getAuthToken({ id: 'user-1', role: 'student' })
  })

  beforeEach((done) => {
    clientSocket = io(`http://localhost:${serverInstance.port}`, {
      auth: { token: authToken },
    })
    clientSocket.on('connect', done)
  })

  afterEach(() => {
    if (clientSocket.connected) {
      clientSocket.disconnect()
    }
  })

  afterAll(async () => {
    await serverInstance.close()
  })

  it('should receive leaderboard updates when user scores', (done) => {
    clientSocket.on('leaderboard:update', (data) => {
      expect(data).toMatchObject({
        leaderboard: expect.arrayContaining([
          expect.objectContaining({
            userId: 'user-1',
            score: 150,
            rank: expect.any(Number),
          }),
        ]),
      })
      done()
    })

    // Trigger score update
    clientSocket.emit('score:submit', {
      mechanicId: 'crossword-1',
      score: 150,
    })
  })

  it('should broadcast score updates to all connected clients', (done) => {
    const client2 = io(`http://localhost:${serverInstance.port}`, {
      auth: { token: authToken },
    })

    let updatesReceived = 0

    const checkDone = () => {
      updatesReceived++
      if (updatesReceived === 2) {
        client2.disconnect()
        done()
      }
    }

    clientSocket.on('leaderboard:update', checkDone)
    client2.on('leaderboard:update', checkDone)

    clientSocket.emit('score:submit', {
      mechanicId: 'test',
      score: 200,
    })
  })

  it('should reject unauthenticated connections', (done) => {
    const unauthClient = io(`http://localhost:${serverInstance.port}`)

    unauthClient.on('connect_error', (error) => {
      expect(error.message).toContain('Authentication failed')
      unauthClient.disconnect()
      done()
    })
  })
})
```

### CA-05: Testing de Servicios Externos (Third-Party APIs)
**Dado** que el sistema integra servicios externos
**Cuando** se prueban estas integraciones
**Entonces** deben:
- **Usar sandbox/test environments**: Stripe Test Mode, SendGrid Test API
- **Validar error handling**: Manejar timeouts, API down, rate limits
- **Verificar retry logic**: Reintentos exponenciales en fallos transitorios
- **Mockear cuando sea necesario**: Evitar cargos reales o límites de API

**Ejemplo con Stripe (Payment)**:
```typescript
// __tests__/integration/payments/stripe.test.ts
import Stripe from 'stripe'
import { createPayment, refundPayment } from '../../../src/services/paymentService'

const stripe = new Stripe(process.env.STRIPE_TEST_KEY!, {
  apiVersion: '2023-10-16',
})

describe('Stripe Payment Integration', () => {
  it('should create payment successfully', async () => {
    const paymentIntent = await createPayment({
      amount: 2000, // $20.00
      currency: 'usd',
      userId: 'test-user',
    })

    expect(paymentIntent.status).toBe('requires_payment_method')
    expect(paymentIntent.amount).toBe(2000)
  })

  it('should handle payment confirmation', async () => {
    const paymentIntent = await stripe.paymentIntents.create({
      amount: 1000,
      currency: 'usd',
      payment_method: 'pm_card_visa', // Test card
      confirm: true,
      return_url: 'https://test.gamilit.com/payment-success',
    })

    expect(paymentIntent.status).toBe('succeeded')
  })

  it('should refund payment correctly', async () => {
    // Create payment
    const payment = await stripe.paymentIntents.create({
      amount: 1500,
      currency: 'usd',
      payment_method: 'pm_card_visa',
      confirm: true,
      return_url: 'https://test.gamilit.com/success',
    })

    // Refund it
    const refund = await refundPayment(payment.id)

    expect(refund.status).toBe('succeeded')
    expect(refund.amount).toBe(1500)
  })

  it('should handle declined cards gracefully', async () => {
    await expect(
      stripe.paymentIntents.create({
        amount: 1000,
        currency: 'usd',
        payment_method: 'pm_card_chargeDeclined', // Test declined card
        confirm: true,
      })
    ).rejects.toThrow('Your card was declined')
  })
})
```

### CA-06: Testing de Flujos E2E Críticos
**Dado** que existen flujos de negocio críticos
**Cuando** se prueban end-to-end
**Entonces** deben validar:
- **Registro de usuario**: Signup → Email verification → Login
- **Completar mecánica**: Start → Progress → Complete → Rewards
- **Leaderboard update**: Complete activity → Update rank → Notify users
- **Badge unlock**: Achieve milestone → Grant badge → Notify user

**Ejemplo de flujo E2E**:
```typescript
// __tests__/integration/flows/completeMechanic.test.ts
import request from 'supertest'
import { app } from '../../../src/app'

describe('Complete Mechanic E2E Flow', () => {
  it('should complete full mechanic flow successfully', async () => {
    // 1. Register user
    const registerResponse = await request(app)
      .post('/api/auth/register')
      .send({
        email: 'newstudent@test.com',
        password: 'SecurePass123!',
        role: 'student',
      })
      .expect(201)

    const { token, user } = registerResponse.body

    // 2. Start mechanic
    const startResponse = await request(app)
      .post('/api/mechanics/start')
      .set('Authorization', `Bearer ${token}`)
      .send({ mechanicId: 'crossword-marie-curie' })
      .expect(200)

    expect(startResponse.body.status).toBe('started')

    // 3. Save progress
    await request(app)
      .post('/api/mechanics/progress')
      .set('Authorization', `Bearer ${token}`)
      .send({
        mechanicId: 'crossword-marie-curie',
        progress: 50,
        currentState: { completed: 8, total: 15 },
      })
      .expect(200)

    // 4. Complete mechanic
    const completeResponse = await request(app)
      .post('/api/mechanics/complete')
      .set('Authorization', `Bearer ${token}`)
      .send({
        mechanicId: 'crossword-marie-curie',
        score: 95,
        timeElapsed: 480,
        hintsUsed: 1,
      })
      .expect(201)

    // 5. Verify rewards
    expect(completeResponse.body.rewards).toMatchObject({
      mlCoins: expect.any(Number),
      xp: expect.any(Number),
    })

    // 6. Verify leaderboard updated
    const leaderboardResponse = await request(app)
      .get('/api/leaderboard/global')
      .set('Authorization', `Bearer ${token}`)
      .expect(200)

    const userRank = leaderboardResponse.body.find(
      (entry: any) => entry.userId === user.id
    )

    expect(userRank).toBeDefined()
    expect(userRank.totalScore).toBeGreaterThan(0)
  })
})
```

### CA-07: Contract Testing con Pact
**Dado** que frontend y backend se desarrollan independientemente
**Cuando** se implementa contract testing
**Entonces** debe:
- Definir contratos entre consumer (frontend) y provider (backend)
- Validar que backend cumple el contrato esperado
- Detectar breaking changes en APIs
- Generar documentación automática de contratos

**Ejemplo con Pact** (opcional, si se implementa):
```typescript
// __tests__/contract/mechanicsApi.pact.test.ts
import { Pact } from '@pact-foundation/pact'
import path from 'path'

const provider = new Pact({
  consumer: 'GamilitFrontend',
  provider: 'GamilitBackend',
  port: 8080,
  log: path.resolve(process.cwd(), 'logs', 'pact.log'),
  dir: path.resolve(process.cwd(), 'pacts'),
})

describe('Mechanics API Contract', () => {
  beforeAll(() => provider.setup())
  afterEach(() => provider.verify())
  afterAll(() => provider.finalize())

  it('should return user mechanics', async () => {
    await provider.addInteraction({
      state: 'user has completed mechanics',
      uponReceiving: 'a request for user mechanics',
      withRequest: {
        method: 'GET',
        path: '/api/mechanics/user-123',
        headers: { Authorization: 'Bearer valid-token' },
      },
      willRespondWith: {
        status: 200,
        headers: { 'Content-Type': 'application/json' },
        body: {
          mechanics: [
            {
              id: 'crossword-1',
              name: 'Crossword',
              completed: true,
              score: 85,
            },
          ],
        },
      },
    })

    // Test against mock provider
    const response = await fetch('http://localhost:8080/api/mechanics/user-123', {
      headers: { Authorization: 'Bearer valid-token' },
    })

    expect(response.status).toBe(200)
    const data = await response.json()
    expect(data.mechanics).toHaveLength(1)
  })
})
```

### CA-08: Integración Continua con GitHub Actions
**Dado** que existe un pipeline de CI
**Cuando** se ejecutan integration tests
**Entonces** debe:
- Ejecutar tests automáticamente en cada PR
- Provisionar base de datos de test
- Ejecutar migraciones antes de tests
- Limpiar recursos después de tests
- Reportar resultados en PR

**GitHub Actions workflow**:
```yaml
# .github/workflows/integration-tests.yml
name: Integration Tests

on: [push, pull_request]

jobs:
  integration-test:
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
          node-version: '18'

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

      - name: Upload test results
        if: always()
        uses: actions/upload-artifact@v3
        with:
          name: integration-test-results
          path: test-results/
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Tests de API REST para endpoints críticos (≥80% coverage)
- [ ] Tests de integración con PostgreSQL
- [ ] Tests de autenticación y autorización
- [ ] Tests de WebSocket y real-time features
- [ ] Tests de servicios externos (Stripe, SendGrid)
- [ ] Tests de flujos E2E críticos
- [ ] Base de datos de test configurada
- [ ] Mocks de servicios externos implementados

### CI/CD
- [ ] GitHub Actions ejecutando integration tests
- [ ] PostgreSQL test database en CI
- [ ] Redis test instance en CI
- [ ] Migraciones automáticas antes de tests
- [ ] Resultados reportados en PRs

### QA
- [ ] ≥98% de tests pasando
- [ ] Test execution time <10 minutos
- [ ] Zero flaky tests
- [ ] Sin tests duplicados o redundantes

### Documentación
- [ ] Guía de integration testing
- [ ] Ejemplos de tests bien escritos
- [ ] Troubleshooting guide
- [ ] Documentación de test helpers

---

## Referencias

- [Supertest Documentation](https://github.com/visionmedia/supertest)
- [Socket.io Testing](https://socket.io/docs/v4/testing/)
- [Pact Contract Testing](https://docs.pact.io/)
- [PostgreSQL Test Containers](https://www.testcontainers.org/)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: QA Lead - Equipo Gamilit
**Estado**: Pendiente - Listo para Sprint 12
