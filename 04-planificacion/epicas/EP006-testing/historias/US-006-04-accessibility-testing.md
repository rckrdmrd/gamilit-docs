# US-006-04: Accessibility Testing

## Información Básica

- **ID**: US-006-04
- **Título**: Accessibility Testing - WCAG 2.1 AA Compliance
- **Epic**: EP006 - Testing and QA Comprehensive
- **Categoría**: Accessibility Testing
- **Sprint**: Sprint 12
- **Estimación**: 12 Story Points
- **Complejidad**: Media
- **Prioridad**: Alta
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** Accessibility Tester del equipo Gamilit
**Quiero** validar que la plataforma cumple con WCAG 2.1 Level AA y es completamente usable con tecnologías asistivas
**Para** garantizar que todos los usuarios, independientemente de sus capacidades, puedan usar el sistema sin barreras

---

## Valor de Negocio

### Impacto en Inclusión
- **Acceso Universal**: Estudiantes con discapacidades pueden usar la plataforma sin limitaciones
- **Cumplimiento Legal**: Cumplir con regulaciones de accesibilidad (ADA, Section 508)
- **Reputación**: Demostrar compromiso con inclusión y diversidad
- **Mercado Ampliado**: Acceder a instituciones que requieren cumplimiento de accesibilidad

### Métricas de Éxito
- **WCAG 2.1 AA Compliance**: 100% de criterios cumplidos
- **Lighthouse Accessibility Score**: ≥95/100
- **axe-core Violations**: 0 critical/serious issues
- **Screen Reader Compatibility**: 100% de flujos navegables con NVDA/JAWS

---

## Criterios de Aceptación

### CA-01: Automated Accessibility Testing con axe-core
**Dado** que necesitamos detectar issues de accesibilidad automáticamente
**Cuando** se ejecutan tests con axe-core
**Entonces** debe:
- Escanear todas las páginas críticas
- Reportar 0 violaciones critical/serious
- Validar contraste de colores (WCAG AA: 4.5:1)
- Verificar landmarks y regiones ARIA
- Validar labels en formularios

**Integración con Jest/Vitest**:
```typescript
// __tests__/accessibility/axe.test.tsx
import { render } from '@testing-library/react'
import { axe, toHaveNoViolations } from 'jest-axe'
import { Dashboard } from '../../src/pages/Dashboard'
import { Crossword } from '../../src/components/Crossword'
import { Leaderboard } from '../../src/components/Leaderboard'

expect.extend(toHaveNoViolations)

describe('Accessibility Tests', () => {
  it('Dashboard should have no accessibility violations', async () => {
    const { container } = render(<Dashboard />)
    const results = await axe(container)
    expect(results).toHaveNoViolations()
  })

  it('Crossword component should be accessible', async () => {
    const { container } = render(<Crossword mechanicId="test-1" />)
    const results = await axe(container, {
      rules: {
        'color-contrast': { enabled: true },
        'aria-required-attr': { enabled: true },
        'label': { enabled: true },
      },
    })
    expect(results).toHaveNoViolations()
  })

  it('Leaderboard should be keyboard navigable', async () => {
    const { container } = render(<Leaderboard />)
    const results = await axe(container, {
      rules: {
        'focus-order-semantics': { enabled: true },
        'tabindex': { enabled: true },
      },
    })
    expect(results).toHaveNoViolations()
  })

  it('Forms should have proper labels', async () => {
    const { container } = render(<LoginForm />)
    const results = await axe(container, {
      rules: {
        'label': { enabled: true },
        'label-title-only': { enabled: true },
      },
    })
    expect(results).toHaveNoViolations()
  })
})
```

**Ejecución en CI**:
```bash
npm run test:a11y
```

**Reporte esperado**:
```
PASS  __tests__/accessibility/axe.test.tsx
  ✓ Dashboard should have no accessibility violations (245ms)
  ✓ Crossword component should be accessible (189ms)
  ✓ Leaderboard should be keyboard navigable (156ms)
  ✓ Forms should have proper labels (134ms)

Test Suites: 1 passed, 1 total
Tests:       4 passed, 4 total
Accessibility Violations: 0 ✓
```

### CA-02: Pa11y CI - Continuous Accessibility Monitoring
**Dado** que necesitamos monitoreo continuo de accesibilidad
**Cuando** se configura Pa11y CI
**Entonces** debe:
- Escanear múltiples páginas en paralelo
- Validar contra WCAG 2.1 AA standard
- Generar reportes HTML
- Fallar CI si hay violaciones críticas

**Configuración de Pa11y**:
```javascript
// .pa11yci.json
{
  "defaults": {
    "standard": "WCAG2AA",
    "runners": ["axe", "htmlcs"],
    "timeout": 10000,
    "wait": 1000,
    "chromeLaunchConfig": {
      "args": ["--no-sandbox"]
    },
    "ignore": [
      "notice",
      "warning"
    ]
  },
  "urls": [
    {
      "url": "http://localhost:3000/",
      "screenCapture": "screenshots/home.png"
    },
    {
      "url": "http://localhost:3000/dashboard",
      "screenCapture": "screenshots/dashboard.png",
      "actions": [
        "wait for element #dashboard to be visible"
      ]
    },
    {
      "url": "http://localhost:3000/mechanics/crossword",
      "screenCapture": "screenshots/crossword.png"
    },
    {
      "url": "http://localhost:3000/leaderboard",
      "screenCapture": "screenshots/leaderboard.png"
    },
    {
      "url": "http://localhost:3000/profile",
      "screenCapture": "screenshots/profile.png"
    }
  ]
}
```

**GitHub Action**:
```yaml
# .github/workflows/accessibility.yml
name: Accessibility Testing

on: [push, pull_request]

jobs:
  a11y:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'

      - name: Install dependencies
        run: npm ci

      - name: Build application
        run: npm run build

      - name: Start server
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
          name: accessibility-screenshots
          path: screenshots/
```

**Reporte esperado**:
```
Running Pa11y on 5 URLs:
  > http://localhost:3000/ - 0 errors ✓
  > http://localhost:3000/dashboard - 0 errors ✓
  > http://localhost:3000/mechanics/crossword - 0 errors ✓
  > http://localhost:3000/leaderboard - 0 errors ✓
  > http://localhost:3000/profile - 0 errors ✓

Pa11y CI passed with 0 errors across 5 URLs ✓
```

### CA-03: Screen Reader Testing - NVDA y JAWS
**Dado** que usuarios con discapacidad visual usan lectores de pantalla
**Cuando** se prueba con NVDA (Windows) y JAWS
**Entonces** debe:
- Todos los elementos interactivos ser anunciados correctamente
- Navegación por landmarks funcionar (main, nav, aside, footer)
- Formularios tener labels descriptivos
- Mensajes de error ser anunciados a usuarios
- Estado de componentes (loading, error, success) ser comunicado

**Checklist de Screen Reader Testing**:

| Flujo | Elemento | NVDA | JAWS | Estado |
|-------|----------|------|------|--------|
| **Login** | | | | |
| | Email input tiene label | ✓ | ✓ | ✅ |
| | Password input tiene label | ✓ | ✓ | ✅ |
| | Error messages anunciados | ✓ | ✓ | ✅ |
| | Submit button identificable | ✓ | ✓ | ✅ |
| **Dashboard** | | | | |
| | Navigation landmarks | ✓ | ✓ | ✅ |
| | Main content identificado | ✓ | ✓ | ✅ |
| | Cards tienen headings | ✓ | ✓ | ✅ |
| | Stats anunciados correctamente | ✓ | ✓ | ✅ |
| **Crossword** | | | | |
| | Grid cells focusables | ✓ | ✓ | ✅ |
| | Current cell anunciada | ✓ | ✓ | ✅ |
| | Clues leíbles | ✓ | ✓ | ✅ |
| | Progress anunciado | ✓ | ✓ | ✅ |
| **Leaderboard** | | | | |
| | Table tiene caption | ✓ | ✓ | ✅ |
| | Headers correctos (th) | ✓ | ✓ | ✅ |
| | Rank y score anunciados | ✓ | ✓ | ✅ |
| | Sorting functionality | ✓ | ✓ | ✅ |

**Ejemplos de ARIA implementation**:
```tsx
// Ejemplo 1: Formulario accesible
<form aria-labelledby="login-heading">
  <h2 id="login-heading">Login to Gamilit</h2>

  <label htmlFor="email">Email Address</label>
  <input
    id="email"
    type="email"
    aria-required="true"
    aria-invalid={hasError}
    aria-describedby={hasError ? "email-error" : undefined}
  />
  {hasError && (
    <div id="email-error" role="alert" aria-live="polite">
      Please enter a valid email address
    </div>
  )}

  <label htmlFor="password">Password</label>
  <input
    id="password"
    type="password"
    aria-required="true"
  />

  <button type="submit" aria-disabled={isLoading}>
    {isLoading ? 'Logging in...' : 'Login'}
  </button>
</form>

// Ejemplo 2: Crossword accesible
<div
  role="grid"
  aria-label="Crossword puzzle about Marie Curie"
  aria-describedby="crossword-instructions"
>
  <div id="crossword-instructions" className="sr-only">
    Use arrow keys to navigate cells. Type letters to fill in answers.
    Press Tab to switch between across and down clues.
  </div>

  {grid.map((row, rowIndex) => (
    <div key={rowIndex} role="row">
      {row.map((cell, colIndex) => (
        <input
          key={`${rowIndex}-${colIndex}`}
          role="gridcell"
          aria-label={`Row ${rowIndex + 1}, Column ${colIndex + 1}`}
          aria-describedby={cell.clueId}
          maxLength={1}
          value={cell.value}
          onChange={(e) => handleCellChange(rowIndex, colIndex, e.target.value)}
        />
      ))}
    </div>
  ))}
</div>

// Ejemplo 3: Status anunciado con live regions
<div aria-live="polite" aria-atomic="true">
  {isLoading && <p>Loading mechanics data...</p>}
  {error && <p role="alert">Error: {error.message}</p>}
  {success && <p>Mechanic completed! You earned {coins} ML Coins.</p>}
</div>

// Ejemplo 4: Leaderboard accesible
<table>
  <caption>Global Leaderboard - Top 100 Students</caption>
  <thead>
    <tr>
      <th scope="col" id="rank">Rank</th>
      <th scope="col" id="name">Name</th>
      <th scope="col" id="score">Total Score</th>
      <th scope="col" id="badges">Badges</th>
    </tr>
  </thead>
  <tbody>
    {leaderboard.map((entry) => (
      <tr key={entry.userId}>
        <td headers="rank">{entry.rank}</td>
        <td headers="name">{entry.userName}</td>
        <td headers="score">{entry.totalScore}</td>
        <td headers="badges">{entry.badgesCount}</td>
      </tr>
    ))}
  </tbody>
</table>
```

### CA-04: Keyboard Navigation Testing
**Dado** que algunos usuarios navegan solo con teclado
**Cuando** se prueba navegación por teclado
**Entonces** debe:
- Tab order ser lógico y predecible
- Focus visible en todos los elementos interactivos
- Shortcuts de teclado para acciones comunes
- Escape para cerrar modals/popups
- Enter/Space para activar buttons

**Test automatizado de keyboard navigation**:
```typescript
// __tests__/accessibility/keyboard.test.tsx
import { render, screen } from '@testing-library/react'
import userEvent from '@testing-library/user-event'
import { Dashboard } from '../../src/pages/Dashboard'

describe('Keyboard Navigation', () => {
  it('should navigate through dashboard with Tab key', async () => {
    const user = userEvent.setup()
    render(<Dashboard />)

    // First tab: Focus on first interactive element
    await user.tab()
    expect(screen.getByRole('button', { name: /start mechanic/i })).toHaveFocus()

    // Second tab: Next element
    await user.tab()
    expect(screen.getByRole('link', { name: /leaderboard/i })).toHaveFocus()

    // Tab backward with Shift+Tab
    await user.tab({ shift: true })
    expect(screen.getByRole('button', { name: /start mechanic/i })).toHaveFocus()
  })

  it('should open modal with Enter and close with Escape', async () => {
    const user = userEvent.setup()
    render(<Dashboard />)

    const openButton = screen.getByRole('button', { name: /settings/i })
    openButton.focus()

    // Open modal with Enter
    await user.keyboard('{Enter}')
    expect(screen.getByRole('dialog')).toBeInTheDocument()

    // Close modal with Escape
    await user.keyboard('{Escape}')
    expect(screen.queryByRole('dialog')).not.toBeInTheDocument()
  })

  it('should activate button with Space key', async () => {
    const user = userEvent.setup()
    const handleClick = jest.fn()
    render(<button onClick={handleClick}>Submit</button>)

    const button = screen.getByRole('button')
    button.focus()

    await user.keyboard(' ') // Space key
    expect(handleClick).toHaveBeenCalledTimes(1)
  })

  it('should navigate crossword with arrow keys', async () => {
    const user = userEvent.setup()
    render(<Crossword mechanicId="test" />)

    const firstCell = screen.getByLabelText('Row 1, Column 1')
    firstCell.focus()

    // Move right with arrow key
    await user.keyboard('{ArrowRight}')
    expect(screen.getByLabelText('Row 1, Column 2')).toHaveFocus()

    // Move down with arrow key
    await user.keyboard('{ArrowDown}')
    expect(screen.getByLabelText('Row 2, Column 2')).toHaveFocus()
  })
})
```

**Manual Testing Checklist**:
- [ ] Tab order sigue flujo visual (izquierda a derecha, arriba a abajo)
- [ ] Focus indicator visible con ratio de contraste ≥3:1
- [ ] Skip links para saltar a contenido principal
- [ ] No focus traps (siempre se puede salir con Tab/Escape)
- [ ] Shortcuts documentados y consistentes

### CA-05: Color Contrast Validation
**Dado** que usuarios con baja visión necesitan alto contraste
**Cuando** se valida contraste de colores
**Entonces** debe:
- Texto normal: contraste ≥4.5:1 (WCAG AA)
- Texto grande (≥18pt): contraste ≥3:1
- Componentes UI: contraste ≥3:1
- Estados de focus: contraste ≥3:1

**Herramientas de validación**:
```bash
# Lighthouse Accessibility Audit
npm run lighthouse -- --only-categories=accessibility

# axe DevTools en Chrome
# Manual inspection de elementos con bajo contraste
```

**Ejemplo de validación de colores**:
```typescript
// __tests__/accessibility/contrast.test.ts
import { getContrastRatio } from '../../src/utils/colorUtils'

describe('Color Contrast Compliance', () => {
  it('primary text should meet WCAG AA standard', () => {
    const background = '#FFFFFF' // White
    const foreground = '#333333' // Dark gray

    const ratio = getContrastRatio(background, foreground)

    expect(ratio).toBeGreaterThanOrEqual(4.5) // WCAG AA for normal text
  })

  it('button text should have sufficient contrast', () => {
    const buttonBg = '#007BFF' // Primary blue
    const buttonText = '#FFFFFF' // White

    const ratio = getContrastRatio(buttonBg, buttonText)

    expect(ratio).toBeGreaterThanOrEqual(4.5)
  })

  it('disabled button should still be readable', () => {
    const disabledBg = '#CCCCCC'
    const disabledText = '#666666'

    const ratio = getContrastRatio(disabledBg, disabledText)

    expect(ratio).toBeGreaterThanOrEqual(3) // Minimum for inactive components
  })
})
```

**Paleta de colores accesible**:
```css
/* Design System - Accessible Colors */
:root {
  /* Primary - Blue */
  --color-primary: #0056B3; /* Contrast with white: 6.2:1 ✓ */
  --color-primary-dark: #003D7A; /* Contrast with white: 9.8:1 ✓ */

  /* Success - Green */
  --color-success: #157F1F; /* Contrast with white: 5.4:1 ✓ */

  /* Warning - Orange */
  --color-warning: #A66D00; /* Contrast with white: 4.7:1 ✓ */

  /* Error - Red */
  --color-error: #C41E3A; /* Contrast with white: 5.1:1 ✓ */

  /* Text */
  --color-text-primary: #212529; /* Contrast with white: 16.1:1 ✓ */
  --color-text-secondary: #6C757D; /* Contrast with white: 4.6:1 ✓ */

  /* Focus indicator */
  --color-focus: #0056B3;
  --focus-ring: 0 0 0 3px rgba(0, 86, 179, 0.25);
}
```

### CA-06: Semantic HTML and ARIA Landmarks
**Dado** que lectores de pantalla usan landmarks para navegación
**Cuando** se valida estructura HTML
**Entonces** debe:
- Usar elementos semánticos (<header>, <nav>, <main>, <aside>, <footer>)
- Incluir role cuando HTML semántico no es suficiente
- Un solo <main> por página
- Headings en orden lógico (h1 → h2 → h3)

**Ejemplo de estructura semántica**:
```tsx
// Layout.tsx
<div className="app">
  <a href="#main-content" className="skip-link">
    Skip to main content
  </a>

  <header role="banner">
    <nav aria-label="Main navigation">
      <ul>
        <li><a href="/dashboard">Dashboard</a></li>
        <li><a href="/mechanics">Mechanics</a></li>
        <li><a href="/leaderboard">Leaderboard</a></li>
      </ul>
    </nav>
  </header>

  <main id="main-content" role="main" tabIndex={-1}>
    <h1>Dashboard</h1>
    {children}
  </main>

  <aside role="complementary" aria-label="User stats">
    <h2>Your Progress</h2>
    {/* Stats content */}
  </aside>

  <footer role="contentinfo">
    <p>&copy; 2024 Gamilit. All rights reserved.</p>
  </footer>
</div>
```

**Validación de headings**:
```typescript
// __tests__/accessibility/headings.test.tsx
it('should have proper heading hierarchy', () => {
  const { container } = render(<Dashboard />)

  const h1 = container.querySelector('h1')
  const h2s = container.querySelectorAll('h2')
  const h3s = container.querySelectorAll('h3')

  // Should have exactly one h1
  expect(h1).toBeInTheDocument()

  // h2 should follow h1 (not skip levels)
  expect(h2s.length).toBeGreaterThan(0)

  // If h3 exists, h2 should also exist
  if (h3s.length > 0) {
    expect(h2s.length).toBeGreaterThan(0)
  }
})
```

### CA-07: Form Accessibility
**Dado** que formularios deben ser completamente accesibles
**Cuando** se valida forms
**Entonces** debe:
- Todos los inputs tener labels asociados
- Error messages asociados con aria-describedby
- Required fields indicados con aria-required
- Input validation con aria-invalid
- Fieldsets para agrupar inputs relacionados

**Ejemplo de formulario accesible**:
```tsx
// AccessibleForm.tsx
<form onSubmit={handleSubmit} aria-labelledby="form-title">
  <h2 id="form-title">Update Profile</h2>

  <fieldset>
    <legend>Personal Information</legend>

    <div className="form-group">
      <label htmlFor="name">
        Full Name <span aria-label="required">*</span>
      </label>
      <input
        id="name"
        type="text"
        aria-required="true"
        aria-invalid={errors.name ? 'true' : 'false'}
        aria-describedby={errors.name ? 'name-error' : undefined}
        value={formData.name}
        onChange={handleChange}
      />
      {errors.name && (
        <span id="name-error" role="alert">
          {errors.name}
        </span>
      )}
    </div>

    <div className="form-group">
      <label htmlFor="bio">Biography (optional)</label>
      <textarea
        id="bio"
        aria-describedby="bio-help"
        value={formData.bio}
        onChange={handleChange}
      />
      <span id="bio-help" className="help-text">
        Tell us about yourself (max 500 characters)
      </span>
    </div>
  </fieldset>

  <button type="submit" aria-disabled={isSubmitting}>
    {isSubmitting ? 'Saving...' : 'Save Changes'}
  </button>
</form>
```

### CA-08: Lighthouse Accessibility Audits
**Dado** que Lighthouse proporciona audits automáticos
**Cuando** se ejecuta Lighthouse
**Entonces** debe:
- Accessibility score ≥95/100
- 0 errores críticos
- Pasar todos los audits automáticos

**Lighthouse CI Integration**:
```javascript
// lighthouserc.js
module.exports = {
  ci: {
    collect: {
      url: [
        'https://staging.gamilit.com/',
        'https://staging.gamilit.com/dashboard',
        'https://staging.gamilit.com/mechanics/crossword',
      ],
    },
    assert: {
      assertions: {
        'categories:accessibility': ['error', { minScore: 0.95 }],
        'aria-allowed-attr': 'error',
        'aria-required-attr': 'error',
        'aria-required-children': 'error',
        'aria-required-parent': 'error',
        'aria-roles': 'error',
        'aria-valid-attr-value': 'error',
        'aria-valid-attr': 'error',
        'button-name': 'error',
        'bypass': 'error', // Skip links
        'color-contrast': 'error',
        'document-title': 'error',
        'duplicate-id-aria': 'error',
        'form-field-multiple-labels': 'error',
        'frame-title': 'error',
        'html-has-lang': 'error',
        'image-alt': 'error',
        'input-image-alt': 'error',
        'label': 'error',
        'link-name': 'error',
        'list': 'error',
        'listitem': 'error',
        'meta-viewport': 'error',
        'tabindex': 'error',
      },
    },
  },
}
```

### CA-09: Accessibility Testing Report
**Dado** que stakeholders necesitan visibilidad de compliance
**Cuando** se completa accessibility testing
**Entonces** debe generar reporte con:
- WCAG 2.1 AA compliance status
- Lista de violations (si existen)
- Recomendaciones de remediación
- Screenshots de issues

**Template de Reporte**:
```markdown
# Accessibility Testing Report - Gamilit Platform

**Date**: 2024-12-15
**Standard**: WCAG 2.1 Level AA
**Auditor**: Accessibility Specialist

## Executive Summary

✅ **PASSED** - Platform meets WCAG 2.1 Level AA requirements

- Automated tests (axe-core): 0 violations ✓
- Lighthouse Accessibility: 96/100 ✓
- Screen reader testing: Fully compatible ✓
- Keyboard navigation: 100% operable ✓
- Color contrast: All elements pass ✓

## WCAG 2.1 AA Compliance

| Principle | Guideline | Status |
|-----------|-----------|--------|
| **Perceivable** | | |
| 1.1 Text Alternatives | All images have alt text | ✅ |
| 1.3 Adaptable | Semantic HTML, proper headings | ✅ |
| 1.4 Distinguishable | Color contrast ≥4.5:1 | ✅ |
| **Operable** | | |
| 2.1 Keyboard Accessible | Full keyboard navigation | ✅ |
| 2.4 Navigable | Skip links, landmarks, headings | ✅ |
| **Understandable** | | |
| 3.1 Readable | Language specified, clear labels | ✅ |
| 3.2 Predictable | Consistent navigation | ✅ |
| 3.3 Input Assistance | Error messages, labels | ✅ |
| **Robust** | | |
| 4.1 Compatible | Valid HTML, ARIA | ✅ |

## Test Results

### Automated Testing
- **axe-core**: 0 violations across 15 pages ✓
- **Pa11y**: 0 errors, 0 warnings ✓
- **Lighthouse**: Average score 96/100 ✓

### Manual Testing
- **Screen Readers**: NVDA ✓, JAWS ✓
- **Keyboard Navigation**: All flows operable ✓
- **Color Contrast**: 100% compliance ✓
- **Zoom to 200%**: No layout breaks ✓

## Recommendations

**Minor Improvements**:
1. Add more descriptive alt text for complex diagrams
2. Implement ARIA live regions for dynamic leaderboard updates
3. Add keyboard shortcuts documentation page

**Approved for Production**: ✅ YES
```

---

## Definición de Terminado (DoD)

### Testing
- [ ] axe-core tests integrados en CI (0 violations)
- [ ] Pa11y CI escaneando todas las páginas críticas
- [ ] Screen reader testing completo (NVDA, JAWS)
- [ ] Keyboard navigation validado
- [ ] Color contrast validado (≥4.5:1)
- [ ] Lighthouse accessibility ≥95

### Compliance
- [ ] WCAG 2.1 Level AA: 100% compliance
- [ ] Semantic HTML en todas las páginas
- [ ] ARIA landmarks correctos
- [ ] Form labels y error messages

### Documentación
- [ ] Accessibility testing report generado
- [ ] Remediación de issues documentada
- [ ] Best practices guide
- [ ] Screen reader user guide

---

## Referencias

- [WCAG 2.1 Guidelines](https://www.w3.org/WAI/WCAG21/quickref/)
- [axe-core Documentation](https://github.com/dequelabs/axe-core)
- [Pa11y CI](https://github.com/pa11y/pa11y-ci)
- [WebAIM Resources](https://webaim.org/)
- [ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: QA Lead - Equipo Gamilit
**Estado**: Pendiente - Listo para Sprint 12
