# US-006-01: Unit Testing Setup

## Información Básica

- **ID**: US-006-01
- **Título**: Unit Testing Setup - Cobertura ≥85% Frontend y Backend
- **Epic**: EP006 - Testing and QA Comprehensive
- **Categoría**: Unit Testing
- **Sprint**: Sprint 12
- **Estimación**: 15 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** QA Engineer del equipo Gamilit
**Quiero** establecer un framework de pruebas unitarias robusto con cobertura ≥85%
**Para** garantizar la calidad del código, detectar regresiones temprano y facilitar refactorings seguros

---

## Valor de Negocio

### Impacto en Calidad
- **Detección Temprana**: Identificar bugs en fase de desarrollo antes de llegar a producción
- **Documentación Viva**: Los tests sirven como documentación ejecutable del comportamiento esperado
- **Refactoring Seguro**: Permite mejorar código con confianza de no romper funcionalidad
- **Reducción de Costos**: Bugs encontrados en unit tests cuestan 10x menos que en producción

### Métricas de Éxito
- **Coverage Total**: ≥85% statements, branches, functions, lines
- **Test Execution Time**: <5 minutos para toda la suite
- **Test Flakiness**: <2% de tests inestables
- **False Positives**: <1% de fallos no relacionados con bugs reales

---

## Criterios de Aceptación

### CA-01: Framework de Testing Frontend Configurado
**Dado** que el proyecto frontend está basado en React + TypeScript
**Cuando** se configura el framework de testing
**Entonces** debe incluir:
- Vitest como test runner (más rápido que Jest)
- React Testing Library para componentes
- @testing-library/user-event para interacciones
- happy-dom o jsdom como DOM environment
- Mock Service Worker (MSW) para APIs
- Configuración en `vitest.config.ts`

**Ejemplo de configuración**:
```typescript
// vitest.config.ts
export default defineConfig({
  test: {
    globals: true,
    environment: 'happy-dom',
    setupFiles: ['./src/test/setup.ts'],
    coverage: {
      provider: 'v8',
      reporter: ['text', 'json', 'html', 'lcov'],
      exclude: [
        'node_modules/',
        'src/test/',
        '**/*.d.ts',
        '**/*.config.*',
        '**/mockData/',
      ],
      statements: 85,
      branches: 85,
      functions: 85,
      lines: 85,
    },
  },
})
```

### CA-02: Framework de Testing Backend Configurado
**Dado** que el proyecto backend está basado en Node.js + TypeScript
**Cuando** se configura el framework de testing
**Entonces** debe incluir:
- Jest como test runner
- Supertest para testing de APIs
- @types/jest para TypeScript
- ts-jest para transformación de TypeScript
- In-memory database (SQLite) para tests de integración
- Configuración en `jest.config.js`

**Ejemplo de configuración**:
```javascript
// jest.config.js
module.exports = {
  preset: 'ts-jest',
  testEnvironment: 'node',
  roots: ['<rootDir>/src', '<rootDir>/__tests__'],
  testMatch: ['**/__tests__/**/*.test.ts'],
  collectCoverageFrom: [
    'src/**/*.ts',
    '!src/**/*.d.ts',
    '!src/**/index.ts',
  ],
  coverageThreshold: {
    global: {
      statements: 85,
      branches: 85,
      functions: 85,
      lines: 85,
    },
  },
  setupFilesAfterEnv: ['<rootDir>/__tests__/setup.ts'],
}
```

### CA-03: Pruebas de Componentes React (Frontend)
**Dado** que existen componentes React en el proyecto
**Cuando** se escriben pruebas unitarias
**Entonces** deben cubrir:
- **Renderizado básico**: Verificar que el componente se renderiza sin errores
- **Props**: Validar que acepta y usa props correctamente
- **Estado**: Verificar cambios de estado y efectos secundarios
- **Eventos**: Simular interacciones del usuario (click, input, submit)
- **Conditional rendering**: Verificar lógica condicional
- **Accessibility**: Validar roles ARIA y labels

**Ejemplo de test**:
```typescript
// src/components/Badge/__tests__/Badge.test.tsx
import { render, screen } from '@testing-library/react'
import { Badge } from '../Badge'

describe('Badge Component', () => {
  it('renders badge with correct title', () => {
    render(<Badge title="First Steps" type="bronze" />)
    expect(screen.getByText('First Steps')).toBeInTheDocument()
  })

  it('applies correct CSS class based on type', () => {
    const { container } = render(<Badge title="Test" type="gold" />)
    expect(container.firstChild).toHaveClass('badge-gold')
  })

  it('shows unlocked state when earned', () => {
    render(<Badge title="Test" type="bronze" earned={true} />)
    expect(screen.getByTestId('badge-unlocked')).toBeInTheDocument()
  })
})
```

**Coverage Target**: ≥85% en componentes críticos

### CA-04: Pruebas de Custom Hooks (Frontend)
**Dado** que existen custom hooks en el proyecto
**Cuando** se escriben pruebas unitarias
**Entonces** deben cubrir:
- **Estado inicial**: Verificar valores por defecto
- **Actualizaciones de estado**: Validar cambios correctos
- **Efectos secundarios**: Verificar llamadas a APIs, localStorage, etc.
- **Cleanup**: Validar limpieza de efectos (unmount, cancel requests)

**Ejemplo de test**:
```typescript
// src/hooks/__tests__/useGameMechanics.test.ts
import { renderHook, waitFor } from '@testing-library/react'
import { useGameMechanics } from '../useGameMechanics'

describe('useGameMechanics Hook', () => {
  it('loads mechanics data on mount', async () => {
    const { result } = renderHook(() => useGameMechanics('user-123'))

    expect(result.current.isLoading).toBe(true)

    await waitFor(() => {
      expect(result.current.isLoading).toBe(false)
    })

    expect(result.current.mechanics).toHaveLength(27)
  })

  it('handles error when API fails', async () => {
    // Mock API to fail
    vi.spyOn(api, 'getMechanics').mockRejectedValue(new Error('Network error'))

    const { result } = renderHook(() => useGameMechanics('user-123'))

    await waitFor(() => {
      expect(result.current.error).toBe('Network error')
    })
  })
})
```

**Coverage Target**: ≥90% en custom hooks

### CA-05: Pruebas de Servicios Backend
**Dado** que existen servicios de lógica de negocio en backend
**Cuando** se escriben pruebas unitarias
**Entonces** deben cubrir:
- **Funciones puras**: Validar transformaciones de datos
- **Validaciones**: Verificar reglas de negocio
- **Cálculos**: Validar fórmulas (puntuación, progreso, etc.)
- **Error handling**: Verificar manejo de errores y excepciones

**Ejemplo de test**:
```typescript
// src/services/__tests__/gamificationService.test.ts
import { calculatePoints, assignBadge } from '../gamificationService'

describe('GamificationService', () => {
  describe('calculatePoints', () => {
    it('calculates base points correctly', () => {
      const result = calculatePoints({
        basePoints: 100,
        timeBonus: 0,
        hintPenalty: 0,
      })
      expect(result).toBe(100)
    })

    it('applies time bonus for fast completion', () => {
      const result = calculatePoints({
        basePoints: 100,
        timeBonus: 50,
        hintPenalty: 0,
      })
      expect(result).toBe(150)
    })

    it('applies hint penalty', () => {
      const result = calculatePoints({
        basePoints: 100,
        timeBonus: 0,
        hintPenalty: 30,
      })
      expect(result).toBe(70)
    })

    it('never goes below minimum score', () => {
      const result = calculatePoints({
        basePoints: 100,
        timeBonus: 0,
        hintPenalty: 200,
      })
      expect(result).toBe(20) // Minimum score
    })
  })

  describe('assignBadge', () => {
    it('assigns correct badge for achievement', async () => {
      const badge = await assignBadge('user-123', 'first_crossword')
      expect(badge.id).toBe('badge-crossword-1')
      expect(badge.earned).toBe(true)
    })

    it('does not assign duplicate badges', async () => {
      await assignBadge('user-123', 'first_crossword')
      const result = await assignBadge('user-123', 'first_crossword')
      expect(result).toBeNull()
    })
  })
})
```

**Coverage Target**: ≥85% en servicios críticos

### CA-06: Pruebas de Funciones Utilitarias
**Dado** que existen funciones utilitarias compartidas
**Cuando** se escriben pruebas unitarias
**Entonces** deben cubrir:
- **Edge cases**: Valores límite, nulos, undefined
- **Tipos de entrada**: Validar comportamiento con diferentes tipos
- **Transformaciones**: Verificar output correcto
- **Performance**: Validar que no hay degradación con volúmenes grandes

**Ejemplo de test**:
```typescript
// src/utils/__tests__/dateUtils.test.ts
import { formatDate, calculateDaysDiff, isValidDate } from '../dateUtils'

describe('dateUtils', () => {
  describe('formatDate', () => {
    it('formats ISO date correctly', () => {
      expect(formatDate('2024-12-15')).toBe('15/12/2024')
    })

    it('handles invalid date gracefully', () => {
      expect(formatDate('invalid')).toBe('Invalid Date')
    })

    it('applies custom format', () => {
      expect(formatDate('2024-12-15', 'DD-MM-YYYY')).toBe('15-12-2024')
    })
  })

  describe('calculateDaysDiff', () => {
    it('calculates difference correctly', () => {
      const start = new Date('2024-12-01')
      const end = new Date('2024-12-15')
      expect(calculateDaysDiff(start, end)).toBe(14)
    })

    it('handles negative differences', () => {
      const start = new Date('2024-12-15')
      const end = new Date('2024-12-01')
      expect(calculateDaysDiff(start, end)).toBe(-14)
    })
  })
})
```

**Coverage Target**: ≥90% en utilidades

### CA-07: Mocking y Test Doubles
**Dado** que los tests deben ser independientes y rápidos
**Cuando** se escriben pruebas que dependen de servicios externos
**Entonces** se debe usar mocking:
- **API Calls**: Mock Service Worker (MSW) para interceptar requests
- **Database**: In-memory SQLite para tests de integración
- **External Services**: Mocks de Stripe, SendGrid, etc.
- **Date/Time**: Mock de Date.now() para tests determinísticos
- **Random**: Mock de Math.random() para tests predecibles

**Ejemplo con MSW**:
```typescript
// src/test/mocks/handlers.ts
import { rest } from 'msw'

export const handlers = [
  rest.get('/api/mechanics/:userId', (req, res, ctx) => {
    return res(
      ctx.status(200),
      ctx.json({
        mechanics: [
          { id: '1', name: 'Crossword', completed: true },
          { id: '2', name: 'Timeline', completed: false },
        ],
      })
    )
  }),
]

// src/test/setup.ts
import { setupServer } from 'msw/node'
import { handlers } from './mocks/handlers'

const server = setupServer(...handlers)

beforeAll(() => server.listen())
afterEach(() => server.resetHandlers())
afterAll(() => server.close())
```

### CA-08: Coverage Reports Automatizados
**Dado** que se ejecutan las pruebas unitarias
**Cuando** se genera el reporte de cobertura
**Entonces** debe:
- Generar reporte en múltiples formatos (HTML, LCOV, JSON, Text)
- Mostrar coverage por archivo, directorio y total
- Identificar archivos con cobertura <85%
- Integrarse con Codecov o Coveralls para tracking
- Fallar CI si coverage cae por debajo del threshold

**Comandos de ejecución**:
```bash
# Frontend
npm run test:coverage

# Backend
npm run test:coverage

# Ver reporte HTML
open coverage/index.html
```

**Ejemplo de output esperado**:
```
--------------------|---------|----------|---------|---------|-------------------
File                | % Stmts | % Branch | % Funcs | % Lines | Uncovered Line #s
--------------------|---------|----------|---------|---------|-------------------
All files           |   87.45 |    85.12 |   88.92 |   87.23 |
 components         |   90.15 |    88.45 |   92.10 |   90.05 |
  Badge.tsx         |   95.00 |    92.50 |   95.00 |   95.00 | 45-47
  Leaderboard.tsx   |   88.20 |    86.10 |   90.00 |   88.00 | 123-130,145
 services           |   86.50 |    84.20 |   87.00 |   86.30 |
  gamification.ts   |   92.00 |    90.00 |   93.00 |   91.80 | 67-70
  analytics.ts      |   78.50 |    75.00 |   80.00 |   78.20 | 89-105,120-125
 utils              |   91.00 |    88.50 |   92.00 |   90.80 |
  dateUtils.ts      |   95.00 |    92.00 |   96.00 |   94.80 | 34-36
--------------------|---------|----------|---------|---------|-------------------
```

### CA-09: Integración con CI Pipeline
**Dado** que existe un pipeline de CI/CD (GitHub Actions)
**Cuando** se hace push de código
**Entonces** debe:
- Ejecutar todos los tests automáticamente
- Generar reporte de cobertura
- Subir coverage a Codecov
- Fallar si coverage <85%
- Mostrar resultados en PR comments

**Ejemplo de GitHub Action**:
```yaml
# .github/workflows/test.yml
name: Unit Tests

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'

      - name: Install dependencies
        run: npm ci

      - name: Run unit tests
        run: npm run test:coverage

      - name: Upload coverage to Codecov
        uses: codecov/codecov-action@v3
        with:
          files: ./coverage/lcov.info
          flags: unittests
          fail_ci_if_error: true

      - name: Check coverage threshold
        run: |
          if [ $(node -pe "require('./coverage/coverage-summary.json').total.statements.pct") -lt 85 ]; then
            echo "Coverage below 85%"
            exit 1
          fi
```

### CA-10: Documentación y Best Practices
**Dado** que el equipo debe mantener los tests a largo plazo
**Cuando** se documenta la estrategia de testing
**Entonces** debe incluir:
- Guía de cómo escribir tests (CONTRIBUTING.md)
- Patrones recomendados (AAA: Arrange-Act-Assert)
- Ejemplos de tests bien escritos
- Qué testear y qué NO testear
- Naming conventions para tests
- Cómo ejecutar tests localmente

**Estructura de test recomendada**:
```typescript
describe('ComponentName or FunctionName', () => {
  // Arrange: Setup común para todos los tests
  beforeEach(() => {
    // Reset mocks, setup test data
  })

  describe('specific functionality', () => {
    it('should do something specific when condition is met', () => {
      // Arrange: Preparar datos de entrada
      const input = { ... }

      // Act: Ejecutar la función/acción
      const result = functionUnderTest(input)

      // Assert: Verificar resultado esperado
      expect(result).toBe(expectedOutput)
    })
  })
})
```

---

## Notas Técnicas

### Stack de Testing

**Frontend**:
```json
{
  "devDependencies": {
    "@testing-library/react": "^14.0.0",
    "@testing-library/user-event": "^14.0.0",
    "@testing-library/jest-dom": "^6.0.0",
    "vitest": "^1.0.0",
    "happy-dom": "^12.0.0",
    "msw": "^2.0.0",
    "@vitest/ui": "^1.0.0",
    "@vitest/coverage-v8": "^1.0.0"
  }
}
```

**Backend**:
```json
{
  "devDependencies": {
    "jest": "^29.0.0",
    "ts-jest": "^29.0.0",
    "@types/jest": "^29.0.0",
    "supertest": "^6.0.0",
    "@types/supertest": "^6.0.0",
    "sqlite3": "^5.0.0"
  }
}
```

### Estructura de Archivos

```
frontend/
├── src/
│   ├── components/
│   │   ├── Badge/
│   │   │   ├── Badge.tsx
│   │   │   ├── Badge.module.css
│   │   │   └── __tests__/
│   │   │       └── Badge.test.tsx
│   ├── hooks/
│   │   ├── useGameMechanics.ts
│   │   └── __tests__/
│   │       └── useGameMechanics.test.ts
│   ├── services/
│   │   └── __tests__/
│   ├── utils/
│   │   └── __tests__/
│   └── test/
│       ├── setup.ts
│       ├── mocks/
│       └── fixtures/
└── vitest.config.ts

backend/
├── src/
│   ├── services/
│   │   └── __tests__/
│   ├── controllers/
│   │   └── __tests__/
│   └── utils/
│       └── __tests__/
├── __tests__/
│   ├── setup.ts
│   └── fixtures/
└── jest.config.js
```

### Estrategia de Coverage

**Prioridad Alta (90-100% coverage)**:
- Custom hooks
- Servicios de lógica de negocio
- Funciones utilitarias
- Validaciones y transformaciones

**Prioridad Media (80-90% coverage)**:
- Componentes React críticos
- Controllers de API
- Middlewares de autenticación/autorización

**Prioridad Baja (60-80% coverage)**:
- Componentes UI simples
- Archivos de configuración
- Tipos y constantes

**Excluidos de coverage**:
- Archivos de configuración (*.config.*)
- Type definitions (*.d.ts)
- Index files (index.ts)
- Mock data
- Scripts de migración

---

## Definición de Terminado (DoD)

### Desarrollo
- [ ] Vitest configurado en frontend con coverage ≥85%
- [ ] Jest configurado en backend con coverage ≥85%
- [ ] React Testing Library setup completo
- [ ] MSW configurado para mocking de APIs
- [ ] Tests escritos para todos los componentes críticos
- [ ] Tests escritos para todos los custom hooks
- [ ] Tests escritos para todos los servicios de backend
- [ ] Tests escritos para funciones utilitarias
- [ ] Mocks de servicios externos implementados

### CI/CD
- [ ] GitHub Actions ejecutando tests automáticamente
- [ ] Coverage reports generados en cada PR
- [ ] Codecov integration activa
- [ ] Quality gates configurados (fail si <85%)
- [ ] PR comments mostrando resultados de tests

### Documentación
- [ ] Guía de testing en CONTRIBUTING.md
- [ ] Ejemplos de tests bien escritos
- [ ] Best practices documentadas
- [ ] Naming conventions establecidas
- [ ] Troubleshooting guide para tests

### QA
- [ ] Todos los tests pasan en CI
- [ ] Coverage ≥85% en frontend
- [ ] Coverage ≥85% en backend
- [ ] Test flakiness <2%
- [ ] Execution time <5 minutos
- [ ] Sin false positives detectados

---

## Dependencias

### Depende de (Bloqueantes)
- **EP003**: Educational Mechanics - Código a testear debe estar implementado
- **EP004**: Dashboard Development - Componentes UI deben existir
- **EP005**: Real-time Features - Funcionalidad WebSocket implementada

### Bloquea a (Posteriores)
- **US-006-02**: Integration Testing - Requiere unit tests pasando
- **US-006-05**: CI/CD Pipeline - Necesita suite de tests completa

### Relacionadas
- **US-006-03**: Performance Testing - Puede compartir fixtures
- **US-006-04**: Accessibility Testing - Puede usar mismas herramientas

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Coverage inicial muy bajo (<50%) | Alta | Alto | Empezar con componentes críticos, aumentar gradualmente |
| Tests muy lentos (>10 min) | Media | Alto | Optimizar setup, usar parallelización, evitar tests redundantes |
| Flaky tests por race conditions | Media | Medio | Usar waitFor, evitar timers, mocks determinísticos |
| Resistencia del equipo a escribir tests | Media | Alto | Workshop de capacitación, pair programming, mostrar valor |
| Mocks desactualizados vs APIs reales | Baja | Medio | Contract testing, validar mocks con integration tests |

---

## Estimación Detallada

### Desglose de Tareas (15 SP = 3 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Setup Vitest + RTL frontend | 4h | QA Engineer 1 |
| Setup Jest backend | 3h | QA Engineer 1 |
| Configurar MSW para APIs | 4h | QA Engineer 1 |
| Tests componentes React (20 componentes) | 16h | QA Engineers 1 & 2 |
| Tests custom hooks (10 hooks) | 8h | QA Engineer 2 |
| Tests servicios backend (15 services) | 12h | QA Engineers 1 & 2 |
| Tests funciones utilitarias | 6h | QA Engineer 2 |
| Configurar GitHub Actions | 4h | DevOps Engineer |
| Codecov integration | 2h | DevOps Engineer |
| Documentación y guías | 6h | QA Lead |
| Review y ajustes | 8h | Todo el equipo |
| **TOTAL** | **73h** | **~3 días (equipo de 4)** |

---

## Referencias

- [Vitest Documentation](https://vitest.dev/)
- [React Testing Library](https://testing-library.com/react)
- [Jest Documentation](https://jestjs.io/)
- [MSW Documentation](https://mswjs.io/)
- [Testing Best Practices](https://kentcdodds.com/blog/common-mistakes-with-react-testing-library)
- [Codecov](https://codecov.io/)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: QA Lead - Equipo Gamilit
**Revisado por**: Tech Lead, CTO
**Estado**: Pendiente - Listo para Sprint 12
