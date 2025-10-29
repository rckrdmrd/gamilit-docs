# Contributing to Gamilit

Gracias por tu interes en contribuir a Gamilit. Este documento proporciona las guias y mejores practicas para contribuir al proyecto.

## Tabla de Contenidos

- [Codigo de Conducta](#codigo-de-conducta)
- [Como Contribuir](#como-contribuir)
- [Setup de Desarrollo](#setup-de-desarrollo)
- [Branching Strategy](#branching-strategy)
- [Commit Guidelines](#commit-guidelines)
- [Pull Request Process](#pull-request-process)
- [Testing Requirements](#testing-requirements)
- [Documentacion](#documentacion)
- [Issue Reporting](#issue-reporting)
- [Review Checklist](#review-checklist)
- [Templates](#templates)

---

## Codigo de Conducta

### Expectativas del Equipo

Como miembros, colaboradores y lideres del proyecto Gamilit, nos comprometemos a:

- **Respeto Mutuo:** Tratar a todos con dignidad y respeto, independientemente de experiencia, nivel tecnico, identidad o antecedentes
- **Colaboracion Constructiva:** Proporcionar feedback constructivo y aceptar criticas de manera profesional
- **Inclusividad:** Crear un ambiente acogedor y accesible para todos los colaboradores
- **Profesionalismo:** Mantener un tono profesional en todas las comunicaciones
- **Transparencia:** Comunicar abiertamente sobre decisiones de diseno, cambios y roadmap

### Comportamiento Aceptable

- Usar lenguaje inclusivo y acogedor
- Respetar diferentes puntos de vista y experiencias
- Aceptar criticas constructivas de manera profesional
- Enfocarse en lo que es mejor para la comunidad
- Mostrar empatia hacia otros miembros de la comunidad
- Proporcionar feedback especifico, accionable y respetuoso
- Reconocer y dar credito al trabajo de otros

### Comportamiento Inaceptable

- Uso de lenguaje sexualizado o imagenes inapropiadas
- Trolling, comentarios insultantes/despectivos, y ataques personales o politicos
- Acoso publico o privado de cualquier tipo
- Publicar informacion privada de otros sin permiso explicito
- Spam o autopromocion excesiva
- Conducta que razonablemente podria considerarse inapropiada en un entorno profesional
- Commits maliciosos o intentos de comprometer la seguridad del proyecto

### Proceso de Reporte

Si experimentas o presencias comportamiento inaceptable:

1. **Contacto Directo:** Si te sientes comodo, comunica directamente con la persona involucrada
2. **Reporte a Mantenedores:** Contacta al equipo de mantenedores via email a [conduct@gamilit.dev]
3. **Informacion Requerida:**
   - Descripcion del incidente
   - Fecha y hora aproximada
   - Links o capturas de pantalla (si aplica)
   - Cualquier comunicacion relevante

4. **Respuesta:** El equipo revisara y respondera en un plazo de 48 horas
5. **Confidencialidad:** Todos los reportes seran manejados con discrecion y confidencialidad

**Consecuencias:** Las violaciones pueden resultar en:
- Advertencia formal
- Suspension temporal de participacion
- Ban permanente del proyecto

---

## Como Contribuir

### Tipos de Contribuciones

Valoramos todas las formas de contribucion:

#### 1. Codigo
- Implementacion de nuevas features
- Correccion de bugs
- Mejoras de rendimiento
- Refactorizacion de codigo existente
- Optimizaciones

#### 2. Documentacion
- Mejora de documentacion existente
- Creacion de tutoriales y guias
- Traducciones
- Ejemplos de codigo
- Correccion de errores tipograficos

#### 3. Reportes de Bugs
- Identificacion de problemas
- Reproduccion de bugs
- Provision de casos de prueba

#### 4. Feature Requests
- Propuestas de nuevas funcionalidades
- Mejoras de UX/UI
- Sugerencias de arquitectura

#### 5. Revision de Codigo
- Code reviews de PRs
- Feedback sobre propuestas
- Testing de features

#### 6. Soporte Comunitario
- Responder preguntas en issues
- Ayudar a nuevos colaboradores
- Participar en discusiones

### Workflow de Contribucion

```
1. Fork del repositorio
2. Clonar tu fork localmente
3. Crear rama feature/bugfix
4. Hacer cambios siguiendo estándares
5. Escribir tests
6. Ejecutar tests y linters
7. Commit con Conventional Commits
8. Push a tu fork
9. Crear Pull Request
10. Responder a feedback del review
11. Merge (por mantenedores)
```

### Estándares de Codigo

#### General
- **Idioma:** Codigo y comentarios en ingles; documentacion de usuario en espanol
- **Encoding:** UTF-8 para todos los archivos
- **Line Endings:** LF (Unix-style)
- **Indentacion:** 2 espacios (no tabs)
- **Linea maxima:** 100 caracteres

#### JavaScript/TypeScript
```javascript
// ✅ BIEN: Codigo claro y documentado
/**
 * Calcula el balance total de un usuario
 * @param {string} userId - ID del usuario
 * @param {Date} startDate - Fecha inicial
 * @returns {Promise<number>} Balance total
 */
async function calculateUserBalance(userId, startDate) {
  if (!userId) {
    throw new Error('userId is required');
  }

  const transactions = await fetchTransactions(userId, startDate);
  return transactions.reduce((sum, tx) => sum + tx.amount, 0);
}

// ❌ MAL: Sin documentacion, nombres poco claros
async function calc(id, d) {
  const t = await fetch(id, d);
  return t.reduce((s, x) => s + x.a, 0);
}
```

#### Naming Conventions
```javascript
// Variables y funciones: camelCase
const userName = 'John';
function getUserData() {}

// Clases: PascalCase
class TransactionManager {}

// Constantes: UPPER_SNAKE_CASE
const MAX_RETRY_ATTEMPTS = 3;
const API_ENDPOINT = 'https://api.gamilit.dev';

// Archivos: kebab-case
// transaction-service.js
// user-controller.js
```

#### Code Quality
- Usar `const` por defecto, `let` cuando sea necesario, evitar `var`
- Funciones puras cuando sea posible
- Evitar efectos secundarios no documentados
- Manejar errores apropiadamente
- No dejar codigo comentado (usar git para historial)
- No usar `console.log` en produccion (usar logger apropiado)

---

## Setup de Desarrollo

### Prerequisitos

- **Node.js:** >= 20.x LTS
- **npm:** >= 9.x (o yarn >= 1.22.x)
- **Git:** >= 2.30
- **Editor:** VSCode recomendado con extensiones:
  - ESLint
  - Prettier
  - GitLens
  - Jest Runner

### 1. Clonar Repositorio

```bash
# Fork el repositorio en GitHub primero, luego:
git clone https://github.com/TU_USUARIO/gamilit.git
cd gamilit

# Agregar upstream para sincronizar
git remote add upstream https://github.com/gamilit/gamilit.git
```

### 2. Instalar Dependencias

```bash
# Instalar dependencias del proyecto
npm install

# O con yarn
yarn install
```

### 3. Configurar Entorno Local

```bash
# Copiar archivo de configuracion de ejemplo
cp .env.example .env

# Editar .env con tus configuraciones locales
nano .env
```

Variables de entorno requeridas:
```env
# Database
DATABASE_URL=postgresql://localhost:5432/gamilit_dev
REDIS_URL=redis://localhost:6379

# API Keys (para desarrollo)
API_SECRET_KEY=your-local-dev-secret
JWT_SECRET=your-jwt-secret

# Feature Flags
ENABLE_DEBUG_MODE=true
ENABLE_MOCK_SERVICES=true
```

### 4. Configurar Base de Datos

```bash
# Iniciar servicios locales (Docker)
docker-compose up -d postgres redis

# Ejecutar migraciones
npm run db:migrate

# Sembrar datos de prueba
npm run db:seed
```

### 5. Verificar Setup

```bash
# Ejecutar tests
npm test

# Ejecutar linters
npm run lint

# Verificar formateo
npm run format:check

# Iniciar servidor de desarrollo
npm run dev
```

Deberas ver:
```
✓ All tests passed (45 tests)
✓ No linting errors
✓ Code formatting is correct
✓ Server running on http://localhost:3000
```

### Troubleshooting

#### Problema: Tests fallan con error de conexion a DB
```bash
# Verificar que Docker esta corriendo
docker ps

# Reiniciar servicios
docker-compose restart

# Verificar logs
docker-compose logs postgres
```

#### Problema: Conflictos de version de Node
```bash
# Usar nvm para cambiar version
nvm install 18
nvm use 18
```

#### Problema: Dependencias desactualizadas
```bash
# Limpiar cache y reinstalar
rm -rf node_modules package-lock.json
npm install
```

---

## Branching Strategy

### Ramas Principales

#### `main`
- **Proposito:** Codigo en produccion
- **Proteccion:** Branch protegido, requiere PR y reviews
- **Deploy:** Auto-deploy a produccion
- **Regla:** NUNCA hacer commit directo

#### `develop`
- **Proposito:** Rama de integracion para desarrollo
- **Proteccion:** Requiere PR y CI pass
- **Deploy:** Auto-deploy a staging
- **Regla:** Merge solo desde feature/bugfix branches

### Ramas de Trabajo

#### `feature/*`
- **Proposito:** Desarrollo de nuevas funcionalidades
- **Naming:** `feature/nombre-descriptivo`
- **Base:** Se crea desde `develop`
- **Merge:** Hacia `develop` via PR

**Ejemplos:**
```bash
feature/user-authentication
feature/transaction-history
feature/multi-currency-support
```

#### `bugfix/*`
- **Proposito:** Correccion de bugs en develop
- **Naming:** `bugfix/descripcion-breve`
- **Base:** Se crea desde `develop`
- **Merge:** Hacia `develop` via PR

**Ejemplos:**
```bash
bugfix/login-validation-error
bugfix/balance-calculation-rounding
bugfix/memory-leak-transaction-service
```

#### `hotfix/*`
- **Proposito:** Correcciones urgentes en produccion
- **Naming:** `hotfix/descripcion-urgencia`
- **Base:** Se crea desde `main`
- **Merge:** Hacia `main` Y `develop` via PR

**Ejemplos:**
```bash
hotfix/critical-security-vulnerability
hotfix/payment-gateway-timeout
hotfix/data-corruption-fix
```

### Workflow de Ramas

```bash
# Crear feature branch
git checkout develop
git pull upstream develop
git checkout -b feature/mi-nueva-feature

# Trabajar en la feature
git add .
git commit -m "feat: add new feature"

# Mantener actualizado con develop
git fetch upstream
git rebase upstream/develop

# Push a tu fork
git push origin feature/mi-nueva-feature

# Crear PR en GitHub hacia develop
```

### Reglas de Merge

1. **Feature/Bugfix → Develop:**
   - Squash merge (commits agrupados)
   - Requiere 1+ aprobaciones
   - CI debe pasar
   - Conflictos resueltos

2. **Develop → Main:**
   - Merge commit (preservar historial)
   - Requiere 2+ aprobaciones
   - Todos los tests pasan
   - Tag de version creado

3. **Hotfix → Main:**
   - Merge commit
   - Requiere 1+ aprobacion urgente
   - Tests criticos pasan
   - Notificar al equipo

---

## Commit Guidelines

Seguimos [Conventional Commits](https://www.conventionalcommits.org/) para mantener un historial de commits claro y automatizar versionado.

### Formato

```
<tipo>[scope opcional]: <descripcion>

[cuerpo opcional]

[footer(s) opcional(es)]
```

### Tipos de Commit

| Tipo | Descripcion | Bump de Version |
|------|-------------|-----------------|
| `feat` | Nueva funcionalidad | MINOR |
| `fix` | Correccion de bug | PATCH |
| `docs` | Solo cambios en documentacion | - |
| `style` | Formateo, missing semicolons, etc | - |
| `refactor` | Cambio de codigo que no agrega feature ni fix | - |
| `perf` | Mejora de rendimiento | PATCH |
| `test` | Agregar o corregir tests | - |
| `build` | Cambios en build system o dependencias | - |
| `ci` | Cambios en CI configuration | - |
| `chore` | Otras tareas (actualizar .gitignore, etc) | - |
| `revert` | Revertir commit anterior | - |

### Scopes Comunes

```
auth        - Autenticacion y autorizacion
api         - Endpoints de API
db          - Database y migraciones
ui          - Interface de usuario
config      - Configuracion
deps        - Dependencias
security    - Seguridad
i18n        - Internacionalizacion
```

### Ejemplos Buenos

```bash
# Feature simple
feat(auth): add JWT token refresh mechanism

# Feature con cuerpo explicativo
feat(api): add pagination support to transaction endpoint

Implements cursor-based pagination with configurable page size.
Supports both forward and backward navigation.

Closes #123

# Fix con breaking change
fix(api)!: change date format in API responses

BREAKING CHANGE: All date fields now return ISO 8601 format
instead of Unix timestamps. Update clients accordingly.

Migration guide: https://docs.gamilit.dev/migration/v2

# Refactor
refactor(db): optimize query performance for user balance

Reduces query time from 500ms to 50ms by adding indexes
and using materialized views.

# Multiple issues
fix(auth): prevent race condition in session validation

Fixes race condition that could allow expired sessions
to remain valid.

Fixes #234, #235
Related to #240

# Documentation
docs(api): add examples for webhook integration

# Performance
perf(db): cache frequent queries in Redis

# Tests
test(auth): add integration tests for OAuth flow
```

### Ejemplos Malos

```bash
# ❌ No sigue formato
Update user controller

# ❌ Descripcion vaga
fix: fix bug

# ❌ Sin tipo
added new feature for users

# ❌ Descripcion muy larga en primera linea
feat(api): add new endpoint for retrieving user transaction history with filters and pagination support

# ❌ Mezcla multiples cambios sin relacionar
feat: add login page, fix bug in navbar, update dependencies

# ❌ Typo en tipo
feta(auth): add login
```

### Reglas de Escritura

1. **Primera linea:**
   - Maximo 72 caracteres
   - Minuscula despues del tipo
   - Sin punto final
   - Imperativo ("add" no "added" ni "adds")

2. **Cuerpo (opcional):**
   - Separar de primera linea con linea en blanco
   - Explicar QUE y POR QUE, no COMO
   - Envolver a 72 caracteres
   - Puede tener multiples parrafos

3. **Footer (opcional):**
   - Referencias a issues: `Fixes #123`, `Closes #123`, `Related to #123`
   - Breaking changes: `BREAKING CHANGE: descripcion`
   - Reviewed-by, Co-authored-by, etc.

### Breaking Changes

Indicar breaking changes de dos formas:

```bash
# Opcion 1: ! despues del tipo/scope
feat(api)!: remove deprecated v1 endpoints

# Opcion 2: Footer BREAKING CHANGE
feat(api): update authentication flow

BREAKING CHANGE: The authentication endpoint now requires
a client_id parameter. Old clients must be updated.
```

### Herramientas

```bash
# Usar commitizen para commits guiados
npm install -g commitizen
git cz

# Validar commits con commitlint (automatico en pre-commit)
npm run commitlint
```

---

## Pull Request Process

### Antes de Crear un PR

#### Checklist Pre-PR

- [ ] **Branch actualizado:** Rebase con develop/main
- [ ] **Tests pasan:** `npm test` sin errores
- [ ] **Linting pasa:** `npm run lint` sin errores
- [ ] **Formato correcto:** `npm run format` ejecutado
- [ ] **Build exitoso:** `npm run build` completa
- [ ] **Documentacion actualizada:** Si aplica
- [ ] **Changelog actualizado:** Si es feature importante
- [ ] **Tests agregados:** Para nueva funcionalidad
- [ ] **No console.logs:** Eliminados logs de debug
- [ ] **Secrets removidos:** No hay API keys o passwords
- [ ] **Commits squashed:** Si hay commits de "fix typo"

### Crear Pull Request

#### 1. Push a tu Fork

```bash
git push origin feature/mi-feature
```

#### 2. Abrir PR en GitHub

- Base: `develop` (o `main` para hotfixes)
- Compare: tu rama
- Usa el template de PR (se carga automaticamente)
- Completa todas las secciones

#### 3. Llenar Template de PR

Ver [Pull Request Template](#pull-request-template) completo abajo.

**Elementos clave:**
- Titulo descriptivo (sigue Conventional Commits)
- Descripcion clara de cambios
- Motivacion y contexto
- Tipo de cambio
- Como testearlo
- Screenshots (si aplica)
- Checklist completada

### Review Process

#### 1. Automated Checks (CI/CD)

El PR debe pasar:
- [ ] **Tests unitarios:** Jest tests
- [ ] **Tests de integracion:** API tests
- [ ] **Linting:** ESLint
- [ ] **Type checking:** TypeScript
- [ ] **Build:** Production build
- [ ] **Coverage:** Minimo 80%
- [ ] **Security scan:** Dependencias vulnerables
- [ ] **License check:** Compatibilidad de licencias

#### 2. Code Review

**Tiempo de respuesta esperado:**
- Primer review: 24-48 horas
- Reviews subsecuentes: 24 horas
- Hotfixes: 2-4 horas

**Reviewers requeridos:**
- Features: 1+ aprobacion
- Refactors importantes: 2+ aprobaciones
- Cambios en main: 2+ aprobaciones
- Hotfixes: 1+ aprobacion urgente

#### 3. Feedback y Cambios

**Como manejar feedback:**

```bash
# Hacer cambios solicitados
git add .
git commit -m "refactor: address review comments"

# Si se solicita squash de commits
git rebase -i HEAD~3  # Squash ultimos 3 commits

# Force push (solo en tu branch)
git push origin feature/mi-feature --force-with-lease
```

**Tipos de comentarios:**

- **🔴 Must fix:** Bloqueante, debe corregirse
- **🟡 Should fix:** Recomendado fuertemente
- **🟢 Could fix:** Sugerencia, no bloqueante
- **💬 Question:** Pregunta o clarificacion
- **💡 Suggestion:** Idea para considerar

**Responding a reviews:**
- Responde a cada comentario
- Explica decisiones de diseno
- Haz push de cambios
- Re-request review cuando estes listo

#### 4. Approval y Merge

Una vez aprobado:

1. **Mantenedor hace merge** (no el autor)
2. **Estrategia de merge:**
   - Feature → Develop: Squash and merge
   - Develop → Main: Merge commit
   - Hotfix → Main: Merge commit
3. **Delete branch:** Automatico post-merge
4. **Deploy:** Automatico a staging/production

### Merge Strategy

#### Squash and Merge (Feature/Bugfix)

```bash
# Resulta en un commit limpio
feat(api): add user notification system

* Implement email notifications
* Add push notification support
* Create notification preferences UI
* Add notification tests

Co-authored-by: Contributor <email@example.com>
```

#### Merge Commit (Develop → Main)

```bash
# Preserva historial
Merge branch 'develop' into main

Release v1.5.0 with new notification system
```

### PR Labels

Usa labels para categorizar:

| Label | Proposito |
|-------|-----------|
| `bug` | Correccion de bug |
| `feature` | Nueva funcionalidad |
| `enhancement` | Mejora a feature existente |
| `documentation` | Cambios en docs |
| `performance` | Mejoras de rendimiento |
| `security` | Fixes de seguridad |
| `breaking-change` | Breaking change |
| `dependencies` | Actualizacion de deps |
| `needs-review` | Listo para review |
| `work-in-progress` | WIP, no mergear |
| `needs-tests` | Requiere mas tests |
| `needs-docs` | Requiere documentacion |

---

## Testing Requirements

### Coverage Minimo

- **Overall coverage:** >= 80%
- **Statements:** >= 80%
- **Branches:** >= 75%
- **Functions:** >= 80%
- **Lines:** >= 80%

**Excepciones:**
- Archivos de configuracion
- Scripts de migracion (pero deben testearse manualmente)
- Mocks y fixtures

### Tipos de Tests Requeridos

#### 1. Unit Tests

**Requerido para:**
- Funciones puras
- Utilidades
- Validadores
- Helpers
- Logica de negocio

**Ejemplo:**
```javascript
// src/utils/format-currency.js
export function formatCurrency(amount, currency = 'USD') {
  return new Intl.NumberFormat('en-US', {
    style: 'currency',
    currency,
  }).format(amount);
}

// src/utils/format-currency.test.js
describe('formatCurrency', () => {
  it('should format USD correctly', () => {
    expect(formatCurrency(1234.56, 'USD')).toBe('$1,234.56');
  });

  it('should handle zero', () => {
    expect(formatCurrency(0, 'USD')).toBe('$0.00');
  });

  it('should handle negative amounts', () => {
    expect(formatCurrency(-50, 'USD')).toBe('-$50.00');
  });

  it('should support different currencies', () => {
    expect(formatCurrency(1000, 'EUR')).toContain('1,000.00');
  });
});
```

#### 2. Integration Tests

**Requerido para:**
- API endpoints
- Database operations
- Service interactions
- Workflow completos

**Ejemplo:**
```javascript
// src/api/transactions.test.js
describe('POST /api/transactions', () => {
  let authToken;

  beforeAll(async () => {
    await setupTestDatabase();
    authToken = await getAuthToken();
  });

  afterAll(async () => {
    await cleanupTestDatabase();
  });

  it('should create a new transaction', async () => {
    const response = await request(app)
      .post('/api/transactions')
      .set('Authorization', `Bearer ${authToken}`)
      .send({
        amount: 100.50,
        description: 'Test transaction',
        category: 'food',
      });

    expect(response.status).toBe(201);
    expect(response.body).toMatchObject({
      amount: 100.50,
      description: 'Test transaction',
    });
    expect(response.body.id).toBeDefined();
  });

  it('should validate required fields', async () => {
    const response = await request(app)
      .post('/api/transactions')
      .set('Authorization', `Bearer ${authToken}`)
      .send({ description: 'Missing amount' });

    expect(response.status).toBe(400);
    expect(response.body.error).toContain('amount');
  });
});
```

#### 3. End-to-End Tests

**Requerido para:**
- User workflows criticos
- Features principales
- Antes de releases

**Ejemplo con Playwright:**
```javascript
// e2e/user-registration.spec.js
test.describe('User Registration Flow', () => {
  test('should register new user successfully', async ({ page }) => {
    await page.goto('/register');

    await page.fill('[name="email"]', 'test@example.com');
    await page.fill('[name="password"]', 'SecurePass123!');
    await page.fill('[name="confirmPassword"]', 'SecurePass123!');
    await page.click('button[type="submit"]');

    await expect(page).toHaveURL('/dashboard');
    await expect(page.locator('.welcome-message')).toContainText('Welcome');
  });
});
```

### Como Ejecutar Tests

```bash
# Todos los tests
npm test

# Tests con coverage
npm run test:coverage

# Tests en modo watch
npm run test:watch

# Tests especificos
npm test -- transaction.test.js

# Tests de integracion
npm run test:integration

# Tests E2E
npm run test:e2e

# Tests con UI (debugging)
npm run test:ui
```

### Coverage Reports

```bash
# Generar reporte HTML
npm run test:coverage

# Ver reporte
open coverage/lcov-report/index.html
```

### Testing Best Practices

#### DO:
```javascript
✅ // Test descriptivo con "should"
it('should return 404 when user not found', async () => {
  const response = await getUser('non-existent-id');
  expect(response.status).toBe(404);
});

✅ // Arrange-Act-Assert pattern
it('should calculate discount correctly', () => {
  // Arrange
  const price = 100;
  const discountPercent = 20;

  // Act
  const result = calculateDiscount(price, discountPercent);

  // Assert
  expect(result).toBe(80);
});

✅ // Test edge cases
it('should handle empty array', () => {
  expect(sum([])).toBe(0);
});
```

#### DON'T:
```javascript
❌ // Test vago
it('works', () => {
  expect(something()).toBeTruthy();
});

❌ // Test que testea demasiado
it('does everything', () => {
  // 50 lineas de assertions...
});

❌ // Test dependiente de orden
it('test 1', () => { globalState = 'value'; });
it('test 2', () => { expect(globalState).toBe('value'); });
```

---

## Documentacion

### Cuando Actualizar Docs

Actualiza documentacion cuando:

- [ ] Agregas nueva feature publica
- [ ] Cambias comportamiento de API
- [ ] Modificas configuracion
- [ ] Introduces breaking changes
- [ ] Agregas nuevas dependencias importantes
- [ ] Cambias workflow de desarrollo

### Tipos de Documentacion

#### 1. README.md
- Overview del proyecto
- Quick start guide
- Instalacion basica
- Links a docs completas

#### 2. API Documentation
- Endpoints disponibles
- Request/response formats
- Authentication
- Rate limiting
- Error codes

#### 3. Code Documentation (JSDoc)
- Funciones publicas
- Clases y metodos
- Parametros complejos
- Return types

#### 4. Architecture Documentation
- System design
- Component diagrams
- Data flow
- Infrastructure

#### 5. User Guides
- Tutoriales paso a paso
- Casos de uso comunes
- Troubleshooting
- FAQs

### Estilo de Documentacion

#### Markdown

```markdown
# Titulo Principal (H1)

Descripcion breve del documento.

## Seccion (H2)

Contenido de la seccion.

### Subseccion (H3)

- Lista con items
- Otro item

**Texto en negrita** para enfasis.

`codigo inline` para comandos o variables.

\`\`\`javascript
// Bloque de codigo con syntax highlighting
const ejemplo = 'valor';
\`\`\`

> Nota importante o cita

[Link a recurso](https://example.com)

| Columna 1 | Columna 2 |
|-----------|-----------|
| Valor 1   | Valor 2   |
```

#### JSDoc Guidelines

```javascript
/**
 * Calcula el interes compuesto de una inversion
 *
 * @param {number} principal - Monto inicial de la inversion
 * @param {number} rate - Tasa de interes anual (como decimal, ej: 0.05 para 5%)
 * @param {number} time - Tiempo en anos
 * @param {number} [frequency=1] - Frecuencia de compounding por ano (opcional, default 1)
 * @returns {number} Monto final incluyendo interes
 * @throws {Error} Si principal o rate son negativos
 *
 * @example
 * // Retorna 110.25 (inversion de $100 al 5% por 2 anos)
 * calculateCompoundInterest(100, 0.05, 2);
 *
 * @example
 * // Con compounding mensual
 * calculateCompoundInterest(1000, 0.06, 5, 12);
 *
 * @see {@link https://docs.gamilit.dev/api/finance|Finance API Docs}
 */
function calculateCompoundInterest(principal, rate, time, frequency = 1) {
  if (principal < 0 || rate < 0) {
    throw new Error('Principal and rate must be non-negative');
  }

  return principal * Math.pow(1 + rate / frequency, frequency * time);
}
```

**Tags JSDoc comunes:**

| Tag | Uso |
|-----|-----|
| `@param` | Parametro de funcion |
| `@returns` / `@return` | Valor de retorno |
| `@throws` / `@exception` | Excepciones lanzadas |
| `@example` | Ejemplo de uso |
| `@see` | Referencias relacionadas |
| `@deprecated` | Funcion obsoleta |
| `@async` | Funcion asincrona |
| `@private` | No es parte de API publica |
| `@typedef` | Definir tipo custom |
| `@property` | Propiedad de objeto |

#### Complex Types

```javascript
/**
 * @typedef {Object} Transaction
 * @property {string} id - Unique transaction ID
 * @property {number} amount - Transaction amount
 * @property {string} currency - ISO currency code
 * @property {Date} timestamp - Transaction date
 * @property {'pending'|'completed'|'failed'} status - Transaction status
 */

/**
 * Procesa una lista de transacciones
 *
 * @param {Transaction[]} transactions - Array de transacciones
 * @param {Object} options - Opciones de procesamiento
 * @param {boolean} [options.validate=true] - Validar transacciones
 * @param {string[]} [options.currencies] - Filtrar por monedas
 * @returns {Promise<Transaction[]>} Transacciones procesadas
 */
async function processTransactions(transactions, options = {}) {
  // Implementation
}
```

### Documentation Tools

```bash
# Generar documentacion de API desde JSDoc
npm run docs:generate

# Servir documentacion localmente
npm run docs:serve

# Validar links en markdown
npm run docs:validate
```

---

## Issue Reporting

### Antes de Crear un Issue

1. **Busca issues existentes:** Puede que ya este reportado
2. **Revisa documentacion:** Puede ser comportamiento esperado
3. **Intenta reproducir:** En ambiente limpio
4. **Prepara informacion:** Logs, screenshots, pasos

### Tipos de Issues

Usa el template apropiado:

#### 1. Bug Report

Para reportar bugs o comportamiento incorrecto.

Ver [Bug Report Template](#bug-report-template) completo abajo.

**Informacion requerida:**
- Descripcion clara del bug
- Pasos para reproducir
- Comportamiento esperado vs actual
- Screenshots/logs
- Ambiente (OS, version, browser)

#### 2. Feature Request

Para proponer nuevas funcionalidades.

Ver [Feature Request Template](#feature-request-template) completo abajo.

**Informacion requerida:**
- Problema que resuelve
- Solucion propuesta
- Alternativas consideradas
- Contexto adicional

#### 3. Documentation Issue

Para reportar problemas o gaps en documentacion.

Ver [Documentation Issue Template](#documentation-issue-template) completo abajo.

**Informacion requerida:**
- Documento afectado
- Problema encontrado
- Mejora sugerida

#### 4. Question

Para preguntas generales (considera usar Discussions primero).

**Informacion requerida:**
- Contexto de la pregunta
- Lo que ya intentaste
- Enlaces relevantes

### Labels y Prioridades

#### Issue Labels

| Label | Descripcion |
|-------|-------------|
| `bug` | Algo no funciona correctamente |
| `feature` | Nueva funcionalidad solicitada |
| `enhancement` | Mejora a feature existente |
| `documentation` | Mejora o correccion en docs |
| `question` | Pregunta general |
| `help-wanted` | Se busca ayuda externa |
| `good-first-issue` | Bueno para nuevos colaboradores |
| `duplicate` | Issue ya existe |
| `invalid` | No es valido o fuera de scope |
| `wontfix` | No se trabajara en esto |

#### Priority Labels

| Priority | Criterio | SLA |
|----------|----------|-----|
| `P0: Critical` | Sistema caido, data loss, security | 2-4 horas |
| `P1: High` | Feature principal rota, muchos usuarios afectados | 24 horas |
| `P2: Medium` | Feature secundaria rota, workaround existe | 1 semana |
| `P3: Low` | Mejora nice-to-have, pocos usuarios | Sin SLA |

#### Status Labels

| Status | Descripcion |
|--------|-------------|
| `status: triage` | Nuevo, necesita revision |
| `status: accepted` | Confirmado, en roadmap |
| `status: in-progress` | Alguien trabajando en esto |
| `status: blocked` | Bloqueado por dependencia |
| `status: needs-info` | Requiere mas informacion |
| `status: fixed` | Fix en develop, no en main |

### Issue Lifecycle

```
[Created] → [Triage] → [Accepted] → [In Progress] → [PR Created] → [Merged] → [Closed]
                ↓
           [Needs Info] → [Updated] → [Back to Triage]
                ↓
           [Duplicate/Invalid] → [Closed]
```

### Buenas Practicas

#### DO:
```markdown
✅ Titulo descriptivo y especifico
"Login fails with 401 error when using OAuth"

✅ Pasos claros para reproducir
1. Go to /login
2. Click "Login with Google"
3. Complete Google auth
4. Observe 401 error on redirect

✅ Incluir informacion de ambiente
- OS: macOS 13.0
- Browser: Chrome 118
- App Version: 2.1.3
```

#### DON'T:
```markdown
❌ Titulo vago
"It doesn't work"

❌ Sin detalles
"I tried to login and got an error"

❌ Mezclar multiples issues
"Login is broken and also the dashboard is slow and..."
```

---

## Review Checklist

### Para Reviewers

Al revisar un PR, considera los siguientes aspectos:

#### 1. Code Quality

**Legibilidad:**
- [ ] Codigo es facil de entender
- [ ] Nombres de variables/funciones son descriptivos
- [ ] Logica compleja esta comentada
- [ ] No hay codigo comentado innecesario

**Estructura:**
- [ ] Funciones son pequenas y enfocadas (< 50 lineas ideal)
- [ ] Responsabilidad unica por funcion/clase
- [ ] Duplicacion minima de codigo
- [ ] Separacion apropiada de concerns

**Estilo:**
- [ ] Sigue guias de estilo del proyecto
- [ ] Formateo consistente
- [ ] Imports organizados
- [ ] No hay warnings de linter

#### 2. Testing

**Coverage:**
- [ ] Tests para nueva funcionalidad
- [ ] Tests para edge cases
- [ ] Coverage >= 80%
- [ ] Tests para paths de error

**Calidad de Tests:**
- [ ] Tests son claros y descriptivos
- [ ] No hay tests flakey
- [ ] Tests son independientes
- [ ] Setup/teardown apropiado
- [ ] Mocks usados correctamente

#### 3. Documentation

**Code Documentation:**
- [ ] JSDoc para funciones publicas
- [ ] Comentarios para logica compleja
- [ ] README actualizado si es necesario
- [ ] CHANGELOG actualizado para features

**API Documentation:**
- [ ] Endpoints documentados
- [ ] Request/response examples
- [ ] Error codes documentados
- [ ] Breaking changes destacados

#### 4. Performance

**Eficiencia:**
- [ ] No hay N+1 queries
- [ ] Queries optimizadas con indices
- [ ] Caching considerado donde aplica
- [ ] No hay memory leaks

**Scalability:**
- [ ] Maneja volumenes grandes de datos
- [ ] No hay blocking operations innecesarias
- [ ] Async/await usado apropiadamente
- [ ] Rate limiting considerado

#### 5. Security

**Vulnerabilidades:**
- [ ] No hay secrets en codigo
- [ ] Input validation implementada
- [ ] SQL injection prevenida
- [ ] XSS prevenido
- [ ] CSRF proteccion donde aplica

**Authentication/Authorization:**
- [ ] Permisos verificados
- [ ] Tokens manejados seguramente
- [ ] Session management correcto
- [ ] Rate limiting en endpoints sensibles

**Dependencies:**
- [ ] No dependencias con vulnerabilidades conocidas
- [ ] Versiones especificas (no `^` o `~` para produccion)
- [ ] Licencias compatibles

#### 6. Error Handling

**Robustez:**
- [ ] Errores manejados apropiadamente
- [ ] Mensajes de error son claros
- [ ] No expone detalles internos al usuario
- [ ] Logging apropiado
- [ ] Fallbacks implementados

#### 7. Compatibility

**Backwards Compatibility:**
- [ ] No rompe API existente sin deprecation
- [ ] Migraciones incluidas si cambia schema
- [ ] Deprecation warnings agregados
- [ ] Migration guide para breaking changes

**Browser/Platform:**
- [ ] Funciona en browsers soportados
- [ ] Responsive design (si aplica)
- [ ] Accesibilidad considerada
- [ ] Internacionalizacion soportada

#### 8. Database

**Migrations:**
- [ ] Migraciones son reversibles
- [ ] Datos existentes considerados
- [ ] Performance de migracion aceptable
- [ ] Indices agregados donde necesario

**Queries:**
- [ ] Queries son eficientes
- [ ] Transacciones usadas apropiadamente
- [ ] Deadlocks considerados
- [ ] Cascade deletes configurados correctamente

#### 9. Integration

**API Contracts:**
- [ ] Respeta contratos existentes
- [ ] Versionamiento apropiado
- [ ] Backward compatible o documentado
- [ ] Error responses consistentes

**Third-party Services:**
- [ ] Manejo de failures de servicios externos
- [ ] Timeouts configurados
- [ ] Retry logic implementado
- [ ] Circuit breakers donde aplica

#### 10. DevOps

**Build:**
- [ ] Build pasa en CI
- [ ] No warnings en build
- [ ] Bundle size aceptable
- [ ] Assets optimizados

**Deployment:**
- [ ] Cambios de config documentados
- [ ] Variables de ambiente actualizadas
- [ ] Health checks funcionan
- [ ] Rollback plan considerado

### Review Comments Guidelines

#### Comunicacion Efectiva

```markdown
✅ Especifico y accionable:
"Consider adding input validation here to prevent negative amounts.
Example: if (amount < 0) throw new Error('Amount must be positive');"

✅ Explicar el "por que":
"This query could cause performance issues with large datasets because
it doesn't use an index. Consider adding an index on user_id column."

✅ Sugerir alternativas:
"Instead of using forEach, consider using map() for better readability:
const ids = users.map(u => u.id);"

❌ Vago y no accionable:
"This doesn't look right"

❌ Sin contexto:
"Change this"

❌ Condescendiente:
"Obviously this is wrong..."
```

#### Severity Indicators

```markdown
🔴 [MUST FIX] Security: SQL injection vulnerability on line 42

🟡 [SHOULD FIX] Performance: This loop could be optimized with reduce()

🟢 [CONSIDER] Style: Consider extracting this to a separate function

💬 [QUESTION] Is this intentional behavior or a bug?

💡 [SUGGESTION] You might find lodash's _.groupBy useful here
```

---

## Templates

### Pull Request Template

Crea `.github/PULL_REQUEST_TEMPLATE.md`:

```markdown
## Descripcion

<!-- Proporciona una descripcion clara y concisa de tus cambios -->

### Que cambia este PR?

<!-- Describe los cambios tecnicos -->

### Por que son necesarios estos cambios?

<!-- Explica la motivacion, problema que resuelve, o feature que agrega -->

Closes #<!-- numero de issue -->

---

## Tipo de Cambio

<!-- Marca con "x" el tipo de cambio -->

- [ ] Bug fix (non-breaking change que corrige un issue)
- [ ] New feature (non-breaking change que agrega funcionalidad)
- [ ] Breaking change (fix o feature que causaria que funcionalidad existente no funcione como antes)
- [ ] Documentation update (cambios solo en documentacion)
- [ ] Performance improvement (mejora performance sin cambiar funcionalidad)
- [ ] Code refactoring (cambios de codigo sin afectar funcionalidad)
- [ ] Tests (agregar o actualizar tests)
- [ ] Build/CI (cambios en build system o CI)
- [ ] Dependencies (actualizar dependencias)

---

## Como Probar

<!-- Proporciona instrucciones paso a paso para verificar tus cambios -->

### Prerequisites

<!-- Lista cualquier setup necesario -->

```bash
# Comandos de setup
npm install
npm run db:migrate
```

### Pasos de Testing

1.
2.
3.

### Comportamiento Esperado

<!-- Describe que deberia pasar -->

---

## Screenshots / Videos

<!-- Si aplica, agrega screenshots o videos demostrando los cambios -->

### Antes

<!-- Screenshot del estado anterior -->

### Despues

<!-- Screenshot del nuevo estado -->

---

## Checklist

### Code Quality

- [ ] Mi codigo sigue las guias de estilo del proyecto
- [ ] He realizado una auto-revision de mi codigo
- [ ] He comentado codigo en areas complejas
- [ ] Mis cambios no generan nuevos warnings
- [ ] He removido codigo comentado y console.logs

### Testing

- [ ] He agregado tests que prueban mi fix/feature
- [ ] Tests nuevos y existentes pasan localmente
- [ ] Coverage de tests >= 80%
- [ ] He testeado en multiples browsers (si aplica)
- [ ] He testeado edge cases

### Documentation

- [ ] He actualizado la documentacion relevante
- [ ] He agregado JSDoc a funciones publicas
- [ ] He actualizado el README (si aplica)
- [ ] He actualizado el CHANGELOG (si aplica)
- [ ] He agregado migration guide para breaking changes

### Dependencies

- [ ] He actualizado package.json y lock file
- [ ] No he agregado dependencias innecesarias
- [ ] He verificado licencias de nuevas dependencias
- [ ] No hay vulnerabilidades de seguridad

### Database

- [ ] He creado migraciones para cambios de schema
- [ ] Migraciones son reversibles (rollback)
- [ ] He testeado migraciones en datos existentes
- [ ] He agregado indices necesarios

### Security

- [ ] No hay secrets en el codigo
- [ ] He validado inputs de usuario
- [ ] He prevenido SQL injection / XSS
- [ ] He seguido principio de menor privilegio

### Performance

- [ ] He considerado impacto en performance
- [ ] No hay N+1 queries
- [ ] He implementado caching si es necesario
- [ ] Bundle size es aceptable

---

## Breaking Changes

<!-- Si hay breaking changes, describelos en detalle -->

### Cambios en API

<!-- Lista endpoints/funciones modificados -->

### Migration Guide

<!-- Proporciona pasos para migrar -->

### Deprecation Timeline

<!-- Si aplica, cuando se removera funcionalidad vieja -->

---

## Contexto Adicional

<!-- Informacion adicional que los reviewers deberian saber -->

### Decisiones de Diseno

<!-- Explica decisiones de diseno importantes -->

### Alternativas Consideradas

<!-- Que otros approaches consideraste y por que no los usaste -->

### Trabajo Futuro

<!-- Trabajo relacionado que se hara en el futuro -->

---

## Reviewers

<!-- Menciona reviewers especificos si es necesario -->

@<!-- username --> - Por favor revisar <!-- aspecto especifico -->

---

## Deployment Notes

<!-- Instrucciones especiales para deployment -->

### Variables de Ambiente

<!-- Lista nuevas variables de ambiente -->

```bash
NEW_ENV_VAR=value
```

### Migraciones

<!-- Comandos de migracion a ejecutar -->

```bash
npm run db:migrate
```

### Rollback Plan

<!-- Como hacer rollback si algo sale mal -->

---

<!-- Gracias por contribuir a Gamilit! -->
```

---

### Bug Report Template

Crea `.github/ISSUE_TEMPLATE/bug_report.md`:

```markdown
---
name: Bug Report
about: Reporta un bug o comportamiento incorrecto
title: '[BUG] '
labels: bug, needs-triage
assignees: ''
---

## Descripcion del Bug

<!-- Descripcion clara y concisa del bug -->

---

## Pasos para Reproducir

<!-- Proporciona pasos detallados para reproducir el comportamiento -->

1. Ve a '...'
2. Click en '...'
3. Scroll hasta '...'
4. Observa error

---

## Comportamiento Esperado

<!-- Descripcion clara de que esperabas que pasara -->

---

## Comportamiento Actual

<!-- Descripcion clara de que paso en realidad -->

---

## Screenshots / Logs

<!-- Si aplica, agrega screenshots o logs -->

### Screenshot

<!-- Pega screenshot aqui -->

### Error Log

```
Pega logs aqui
```

### Console Errors

```javascript
// Copia errores de browser console
```

---

## Ambiente

### Sistema Operativo
- [ ] Windows
- [ ] macOS
- [ ] Linux
- [ ] iOS
- [ ] Android

**Version:** <!-- ej: Windows 11, macOS 13.0 -->

### Browser (si aplica)
- [ ] Chrome
- [ ] Firefox
- [ ] Safari
- [ ] Edge
- [ ] Other

**Version:** <!-- ej: Chrome 118 -->

### Aplicacion

**Version:** <!-- ej: v2.1.3 -->

**Ambiente:**
- [ ] Production
- [ ] Staging
- [ ] Development
- [ ] Local

---

## Informacion Adicional

### Frecuencia

- [ ] Siempre ocurre
- [ ] Ocurre intermitentemente
- [ ] Ocurrio solo una vez
- [ ] No estoy seguro

**Porcentaje aproximado:** <!-- ej: 50% de las veces -->

### Impacto

- [ ] Critico - Sistema caido o unusable
- [ ] Alto - Feature principal no funciona, muchos usuarios afectados
- [ ] Medio - Feature secundaria no funciona, workaround existe
- [ ] Bajo - Inconveniente menor, casi no afecta usuarios

### Usuarios Afectados

<!-- Cuantos usuarios estan afectados? -->

- [ ] Todos los usuarios
- [ ] Algunos usuarios (especificar: ________)
- [ ] Solo yo
- [ ] No estoy seguro

### Workaround

<!-- Existe algun workaround? Describelo aqui -->

---

## Contexto Adicional

<!-- Informacion adicional sobre el bug -->

### When did this start happening?

<!-- Cuando empezaste a notar este bug? -->

### Did this work before?

<!-- Esto funcionaba antes? Cuando dejo de funcionar? -->

### Related Issues

<!-- Links a issues relacionados -->

---

## Checklist

- [ ] He buscado issues existentes para verificar que esto no sea duplicado
- [ ] He proporcionado pasos detallados para reproducir
- [ ] He incluido screenshots/logs cuando es relevante
- [ ] He especificado mi ambiente (OS, browser, version)
- [ ] He indicado el impacto y frecuencia del bug

---

<!-- Gracias por reportar este bug! -->
```

---

### Feature Request Template

Crea `.github/ISSUE_TEMPLATE/feature_request.md`:

```markdown
---
name: Feature Request
about: Sugiere una nueva funcionalidad para el proyecto
title: '[FEATURE] '
labels: feature, needs-triage
assignees: ''
---

## Resumen de la Feature

<!-- Descripcion breve y clara de la feature propuesta -->

---

## Problema / Motivacion

### Que problema resuelve esta feature?

<!-- Describe el problema que experimentan los usuarios -->

### Quien se beneficiaria de esta feature?

- [ ] Usuarios finales
- [ ] Desarrolladores
- [ ] Administradores
- [ ] Todos

**Numero estimado de usuarios afectados:** <!-- ej: ~1000 usuarios -->

### Casos de Uso

<!-- Describe casos de uso especificos -->

**Caso 1:**
Como [tipo de usuario], quiero [accion] para [beneficio].

**Caso 2:**
Como [tipo de usuario], necesito [funcionalidad] porque [razon].

---

## Solucion Propuesta

<!-- Descripcion clara de como quieres que funcione esta feature -->

### User Flow

1. Usuario hace...
2. Sistema responde con...
3. Usuario ve...

### UI/UX Mockups

<!-- Si tienes mockups, wireframes, o diagramas, agregalos aqui -->

### Ejemplo de Uso

```javascript
// Codigo de ejemplo mostrando como se usaria la feature
const result = await newFeature({
  option1: 'value',
  option2: true,
});
```

---

## Alternativas Consideradas

<!-- Que otras soluciones has considerado? Por que esta es mejor? -->

### Alternativa 1

**Descripcion:**

**Pros:**
-

**Contras:**
-

### Alternativa 2

**Descripcion:**

**Pros:**
-

**Contras:**
-

---

## Detalles Tecnicos

### Componentes Afectados

<!-- Que partes del sistema se verian afectadas? -->

- [ ] Frontend
- [ ] Backend API
- [ ] Database
- [ ] Authentication
- [ ] Infrastructure
- [ ] Documentation
- [ ] Other: ________

### Dependencias

<!-- Tiene dependencias en otras features o sistemas? -->

### Breaking Changes

<!-- Esta feature introducira breaking changes? -->

- [ ] Si
- [ ] No
- [ ] No estoy seguro

**Detalles:**

---

## Impacto

### Prioridad

Desde tu perspectiva:

- [ ] Critico - Bloqueante, necesario para usar el producto
- [ ] Alto - Muy util, muchos usuarios beneficiados
- [ ] Medio - Nice to have, algunos usuarios beneficiados
- [ ] Bajo - Mejora menor

### Effort Estimado

<!-- Si tienes experiencia tecnica, estima el esfuerzo -->

- [ ] Pequeno (< 1 dia)
- [ ] Medio (1-3 dias)
- [ ] Grande (1-2 semanas)
- [ ] Muy Grande (> 2 semanas)
- [ ] No estoy seguro

### Risk Assessment

**Riesgos potenciales:**
-

**Mitigaciones:**
-

---

## Contexto Adicional

### Referencias

<!-- Links a recursos relevantes -->

- Documentacion:
- Ejemplos en otros productos:
- Discusiones relacionadas:

### Screenshots / Mockups

<!-- Imagenes que ayuden a visualizar la feature -->

### Competitive Analysis

<!-- Como resuelven esto otros productos similares? -->

---

## Implementacion

### Estarias dispuesto a ayudar con la implementacion?

- [ ] Si, puedo implementar esto
- [ ] Si, puedo ayudar con testing/review
- [ ] Si, puedo ayudar con documentacion
- [ ] No, solo estoy sugiriendo la idea

### Timeline Deseado

<!-- Cuando necesitas esta feature? -->

- [ ] Urgente (< 1 mes)
- [ ] Corto plazo (1-3 meses)
- [ ] Mediano plazo (3-6 meses)
- [ ] Largo plazo (6+ meses)
- [ ] Sin timeline especifico

---

## Checklist

- [ ] He buscado issues existentes para verificar que esto no sea duplicado
- [ ] He descrito claramente el problema y la solucion
- [ ] He considerado alternativas
- [ ] He proporcionado contexto y casos de uso
- [ ] He estimado el impacto y prioridad

---

<!-- Gracias por tu sugerencia! -->
```

---

### Documentation Issue Template

Crea `.github/ISSUE_TEMPLATE/documentation.md`:

```markdown
---
name: Documentation Issue
about: Reporta un problema o gap en la documentacion
title: '[DOCS] '
labels: documentation, needs-triage
assignees: ''
---

## Tipo de Issue de Documentacion

<!-- Selecciona el tipo de problema -->

- [ ] Error o informacion incorrecta
- [ ] Documentacion faltante
- [ ] Documentacion desactualizada
- [ ] Documentacion poco clara o confusa
- [ ] Formato o typos
- [ ] Mejora sugerida
- [ ] Traduccion
- [ ] Otro

---

## Ubicacion

### Documento Afectado

**Ruta del archivo:** <!-- ej: docs/api/authentication.md -->

**URL (si aplica):** <!-- ej: https://docs.gamilit.dev/api/auth -->

**Seccion especifica:** <!-- ej: "OAuth2 Flow", lineas 45-60 -->

---

## Descripcion del Problema

<!-- Describe claramente que esta mal o falta -->

### Problema Actual

<!-- Que dice la documentacion actual (o que falta)? -->

### Por que es un Problema

<!-- Como afecta esto a los usuarios? -->

---

## Mejora Sugerida

### Contenido Propuesto

<!-- Como deberia ser la documentacion? -->

```markdown
<!-- Si tienes contenido especifico para sugerir, ponlo aqui -->
```

### Ejemplos a Agregar

```javascript
// Si crees que falta un ejemplo de codigo, proporcionalo aqui
```

---

## Contexto

### Como Encontraste Este Issue

- [ ] Estaba siguiendo un tutorial
- [ ] Estaba implementando una feature
- [ ] Estaba investigando funcionalidad
- [ ] Me lo reportaron
- [ ] Revision general de docs

### Impacto

**Quien se ve afectado:**
- [ ] Nuevos usuarios
- [ ] Usuarios existentes
- [ ] Desarrolladores
- [ ] Administradores
- [ ] Todos

**Severidad:**
- [ ] Critico - Documentacion incorrecta causa errores serios
- [ ] Alto - Documentacion faltante bloquea implementacion
- [ ] Medio - Documentacion confusa causa friccion
- [ ] Bajo - Typos o mejoras menores

---

## Screenshots

<!-- Si aplica, screenshots mostrando el problema -->

---

## Referencias

### Documentacion Relacionada

<!-- Links a docs relacionadas -->

### Ejemplos en Otros Productos

<!-- Como documentan esto otros productos? -->

---

## Implementacion

### Puedes Ayudar con el Fix?

- [ ] Si, puedo escribir la documentacion actualizada
- [ ] Si, puedo revisar el PR
- [ ] Si, puedo proporcionar mas detalles
- [ ] No, solo reportando el issue

---

## Informacion Adicional

<!-- Cualquier contexto adicional -->

---

## Checklist

- [ ] He verificado que esta documentacion no este en otro lugar
- [ ] He proporcionado la ubicacion exacta del problema
- [ ] He explicado claramente que necesita cambiarse
- [ ] He sugerido contenido mejorado (si es posible)

---

<!-- Gracias por ayudar a mejorar nuestra documentacion! -->
```

---

## Recursos Adicionales

### Herramientas Recomendadas

**Git:**
- [Git Documentation](https://git-scm.com/doc)
- [Pro Git Book](https://git-scm.com/book/en/v2)

**Testing:**
- [Jest Documentation](https://jestjs.io/docs/getting-started)
- [Testing Library](https://testing-library.com/docs/)

**Code Quality:**
- [ESLint Rules](https://eslint.org/docs/rules/)
- [Prettier Options](https://prettier.io/docs/en/options.html)

**Commits:**
- [Conventional Commits](https://www.conventionalcommits.org/)
- [Commitizen](https://github.com/commitizen/cz-cli)

### Comunicacion

**Canales:**
- GitHub Issues: Bugs y features
- GitHub Discussions: Preguntas generales y discusiones
- Discord: Chat en tiempo real (link en README)
- Email: conduct@gamilit.dev (solo Code of Conduct)

**Response Times:**
- Issues: 24-48 horas para triage inicial
- PRs: 24-48 horas para primer review
- Preguntas: 1-3 dias para respuesta

---

## Licencia

Al contribuir a Gamilit, aceptas que tus contribuciones seran licenciadas bajo la misma licencia del proyecto (MIT License).

---

## Agradecimientos

Gracias por contribuir a Gamilit! Toda contribucion, grande o pequena, es valorada y apreciada.

**Contributors Hall of Fame:** [CONTRIBUTORS.md](./CONTRIBUTORS.md)

---

**Dudas?** No dudes en preguntar en [GitHub Discussions](https://github.com/gamilit/gamilit/discussions) o contactarnos.
