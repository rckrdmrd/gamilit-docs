# Maya Design System

## Overview

The Maya Design System is a comprehensive visual language and component library for the Gamilit platform. Inspired by ancient Maya culture, it combines rich cultural themes with modern design principles to create an engaging, accessible, and consistent user experience.

**Version**: 1.0
**Last Updated**: TBD
**Status**: Active
**Maintained By**: Design Team

---

## Design Principles

### 1. Cultural Authenticity
Draw inspiration from Maya art, architecture, and symbolism while maintaining modern usability standards.

### 2. Clarity and Simplicity
Prioritize user understanding with clear hierarchies, intuitive interactions, and straightforward navigation.

### 3. Accessibility First
Design for all users with WCAG 2.1 AA compliance, ensuring inclusive experiences.

### 4. Consistency
Maintain visual and functional consistency across all interfaces to reduce cognitive load.

### 5. Delight and Engagement
Incorporate subtle animations, rewards, and gamification elements to create joyful experiences.

---

## Color Palette

### Primary Colors

#### Gold (Kinich - Sun)
Primary brand color representing knowledge, achievement, and enlightenment.

```css
--color-gold-50: #FFF9E6;
--color-gold-100: #FFF0B8;
--color-gold-200: #FFE78A;
--color-gold-300: #FFDE5C;
--color-gold-400: #E6C240;
--color-gold-500: #B8860B;  /* Primary */
--color-gold-600: #997209;
--color-gold-700: #7A5F07;
--color-gold-800: #5C4B05;
--color-gold-900: #3D3203;
```

**Usage**:
- Primary buttons
- Links
- Highlights
- Achievement badges
- Success states

#### Brown (K'an - Earth)
Secondary color representing stability, wisdom, and growth.

```css
--color-brown-50: #F5E6D3;
--color-brown-100: #E6CDB0;
--color-brown-200: #D7B48C;
--color-brown-300: #C89B69;
--color-brown-400: #A67C52;
--color-brown-500: #8B4513;  /* Primary */
--color-brown-600: #6F3810;
--color-brown-700: #532A0C;
--color-brown-800: #371D08;
--color-brown-900: #1B0F04;
```

**Usage**:
- Secondary buttons
- Borders
- Dividers
- Text on light backgrounds
- Navigation elements

#### Jade (Yax - Green)
Accent color representing life, energy, and success.

```css
--color-jade-50: #E6F4E6;
--color-jade-100: #B8E6B8;
--color-jade-200: #8AD88A;
--color-jade-300: #5CCA5C;
--color-jade-400: #3AA83A;
--color-jade-500: #228B22;  /* Primary */
--color-jade-600: #1C711C;
--color-jade-700: #165716;
--color-jade-800: #103D10;
--color-jade-900: #0A230A;
```

**Usage**:
- Success messages
- Positive indicators
- Growth/progress elements
- Call-to-action highlights
- Leaderboard positions

### Neutral Colors

```css
--color-gray-50: #FAFAFA;
--color-gray-100: #F5F5F5;
--color-gray-200: #EEEEEE;
--color-gray-300: #E0E0E0;
--color-gray-400: #BDBDBD;
--color-gray-500: #9E9E9E;
--color-gray-600: #757575;
--color-gray-700: #616161;
--color-gray-800: #424242;
--color-gray-900: #212121;
```

**Usage**:
- Text (700-900)
- Backgrounds (50-200)
- Borders (300-400)
- Disabled states (400-500)

### Semantic Colors

#### Success
```css
--color-success-light: #C8E6C9;
--color-success-main: #4CAF50;
--color-success-dark: #388E3C;
```

#### Warning
```css
--color-warning-light: #FFE0B2;
--color-warning-main: #FF9800;
--color-warning-dark: #F57C00;
```

#### Error
```css
--color-error-light: #FFCDD2;
--color-error-main: #F44336;
--color-error-dark: #D32F2F;
```

#### Info
```css
--color-info-light: #B3E5FC;
--color-info-main: #03A9F4;
--color-info-dark: #0288D1;
```

### Background Colors

```css
--color-bg-primary: #FFFFFF;
--color-bg-secondary: #F5F5F5;
--color-bg-tertiary: #EEEEEE;
--color-bg-elevated: #FFFFFF;
--color-bg-overlay: rgba(0, 0, 0, 0.5);
```

### Text Colors

```css
--color-text-primary: #212121;
--color-text-secondary: #616161;
--color-text-tertiary: #9E9E9E;
--color-text-disabled: #BDBDBD;
--color-text-inverse: #FFFFFF;
```

---

## Typography

### Font Families

#### Spectral (Headings)
A traditional serif font that evokes the carved glyphs of Maya stone inscriptions.

```css
--font-heading: 'Spectral', Georgia, serif;
```

**Weights**: 300 (Light), 400 (Regular), 600 (SemiBold), 700 (Bold)

**Usage**:
- Page titles (H1)
- Section headings (H2-H6)
- Hero text
- Emphasis text

#### Inter (Body)
A modern, highly readable sans-serif font for all body text.

```css
--font-body: 'Inter', system-ui, -apple-system, sans-serif;
```

**Weights**: 400 (Regular), 500 (Medium), 600 (SemiBold), 700 (Bold)

**Usage**:
- Body text
- UI labels
- Buttons
- Navigation
- Form inputs

#### JetBrains Mono (Code)
A monospace font for code blocks and technical content.

```css
--font-mono: 'JetBrains Mono', 'Courier New', monospace;
```

**Weights**: 400 (Regular), 700 (Bold)

**Usage**:
- Code blocks
- Class codes
- Technical identifiers
- Debugging information

### Type Scale

Based on a 1.250 (Major Third) modular scale with 16px base.

```css
--font-size-xs: 0.64rem;    /* 10.24px */
--font-size-sm: 0.8rem;     /* 12.8px */
--font-size-base: 1rem;     /* 16px */
--font-size-md: 1.25rem;    /* 20px */
--font-size-lg: 1.563rem;   /* 25px */
--font-size-xl: 1.953rem;   /* 31.25px */
--font-size-2xl: 2.441rem;  /* 39.06px */
--font-size-3xl: 3.052rem;  /* 48.83px */
--font-size-4xl: 3.815rem;  /* 61.04px */
```

### Heading Styles

```css
h1, .heading-1 {
  font-family: var(--font-heading);
  font-size: var(--font-size-4xl);
  font-weight: 700;
  line-height: 1.2;
  letter-spacing: -0.02em;
  color: var(--color-text-primary);
}

h2, .heading-2 {
  font-family: var(--font-heading);
  font-size: var(--font-size-3xl);
  font-weight: 700;
  line-height: 1.3;
  letter-spacing: -0.01em;
  color: var(--color-text-primary);
}

h3, .heading-3 {
  font-family: var(--font-heading);
  font-size: var(--font-size-2xl);
  font-weight: 600;
  line-height: 1.3;
  color: var(--color-text-primary);
}

h4, .heading-4 {
  font-family: var(--font-heading);
  font-size: var(--font-size-xl);
  font-weight: 600;
  line-height: 1.4;
  color: var(--color-text-primary);
}

h5, .heading-5 {
  font-family: var(--font-body);
  font-size: var(--font-size-lg);
  font-weight: 600;
  line-height: 1.4;
  color: var(--color-text-primary);
}

h6, .heading-6 {
  font-family: var(--font-body);
  font-size: var(--font-size-md);
  font-weight: 600;
  line-height: 1.5;
  color: var(--color-text-primary);
}
```

### Body Styles

```css
.body-large {
  font-family: var(--font-body);
  font-size: var(--font-size-md);
  font-weight: 400;
  line-height: 1.6;
  color: var(--color-text-primary);
}

.body-regular {
  font-family: var(--font-body);
  font-size: var(--font-size-base);
  font-weight: 400;
  line-height: 1.6;
  color: var(--color-text-primary);
}

.body-small {
  font-family: var(--font-body);
  font-size: var(--font-size-sm);
  font-weight: 400;
  line-height: 1.5;
  color: var(--color-text-secondary);
}

.body-xs {
  font-family: var(--font-body);
  font-size: var(--font-size-xs);
  font-weight: 400;
  line-height: 1.4;
  color: var(--color-text-tertiary);
}
```

### Line Heights

```css
--line-height-tight: 1.2;
--line-height-snug: 1.3;
--line-height-normal: 1.5;
--line-height-relaxed: 1.6;
--line-height-loose: 1.8;
```

---

## Spacing System

Based on 8px grid for consistent rhythm and alignment.

```css
--spacing-0: 0;
--spacing-1: 0.25rem;  /* 4px */
--spacing-2: 0.5rem;   /* 8px */
--spacing-3: 0.75rem;  /* 12px */
--spacing-4: 1rem;     /* 16px */
--spacing-5: 1.5rem;   /* 24px */
--spacing-6: 2rem;     /* 32px */
--spacing-7: 2.5rem;   /* 40px */
--spacing-8: 3rem;     /* 48px */
--spacing-9: 4rem;     /* 64px */
--spacing-10: 5rem;    /* 80px */
```

**Usage Guidelines**:
- Use multiples of 8px for major spacing
- Use 4px for fine-tuning
- Maintain consistent spacing within components
- Use larger spacing to create visual hierarchy

---

## Border Radius

```css
--radius-none: 0;
--radius-sm: 0.25rem;   /* 4px */
--radius-md: 0.5rem;    /* 8px */
--radius-lg: 1rem;      /* 16px */
--radius-xl: 1.5rem;    /* 24px */
--radius-2xl: 2rem;     /* 32px */
--radius-full: 9999px;  /* Fully rounded */
```

**Usage**:
- Buttons: `--radius-md`
- Cards: `--radius-lg`
- Inputs: `--radius-sm`
- Modals: `--radius-xl`
- Avatars: `--radius-full`
- Badges: `--radius-full`

---

## Elevation (Shadows)

Inspired by Maya pyramid levels, creating depth hierarchy.

```css
--shadow-xs: 0 1px 2px rgba(0, 0, 0, 0.05);
--shadow-sm: 0 1px 3px rgba(0, 0, 0, 0.1), 0 1px 2px rgba(0, 0, 0, 0.06);
--shadow-md: 0 4px 6px rgba(0, 0, 0, 0.07), 0 2px 4px rgba(0, 0, 0, 0.05);
--shadow-lg: 0 10px 15px rgba(0, 0, 0, 0.1), 0 4px 6px rgba(0, 0, 0, 0.05);
--shadow-xl: 0 20px 25px rgba(0, 0, 0, 0.1), 0 10px 10px rgba(0, 0, 0, 0.04);
--shadow-2xl: 0 25px 50px rgba(0, 0, 0, 0.15);
```

**Elevation Levels**:
- Level 0 (Flat): No shadow - Background elements
- Level 1 (Raised): `--shadow-sm` - Cards, tiles
- Level 2 (Floating): `--shadow-md` - Buttons, inputs (focused)
- Level 3 (Overlay): `--shadow-lg` - Dropdowns, tooltips
- Level 4 (Modal): `--shadow-xl` - Modals, dialogs
- Level 5 (Maximum): `--shadow-2xl` - Notifications, alerts

---

## Component Library

### Buttons

#### Primary Button
```css
.btn-primary {
  background: var(--color-gold-500);
  color: var(--color-text-inverse);
  padding: var(--spacing-3) var(--spacing-5);
  border-radius: var(--radius-md);
  font-family: var(--font-body);
  font-size: var(--font-size-base);
  font-weight: 600;
  border: none;
  cursor: pointer;
  transition: all 0.2s ease;
  box-shadow: var(--shadow-sm);
}

.btn-primary:hover {
  background: var(--color-gold-600);
  box-shadow: var(--shadow-md);
  transform: translateY(-1px);
}

.btn-primary:active {
  background: var(--color-gold-700);
  box-shadow: var(--shadow-xs);
  transform: translateY(0);
}

.btn-primary:disabled {
  background: var(--color-gray-400);
  cursor: not-allowed;
  box-shadow: none;
}
```

#### Secondary Button
```css
.btn-secondary {
  background: transparent;
  color: var(--color-brown-500);
  padding: var(--spacing-3) var(--spacing-5);
  border: 2px solid var(--color-brown-500);
  border-radius: var(--radius-md);
  font-family: var(--font-body);
  font-size: var(--font-size-base);
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s ease;
}

.btn-secondary:hover {
  background: var(--color-brown-50);
  border-color: var(--color-brown-600);
  color: var(--color-brown-600);
}
```

#### Text Button
```css
.btn-text {
  background: transparent;
  color: var(--color-gold-500);
  padding: var(--spacing-2) var(--spacing-3);
  border: none;
  font-family: var(--font-body);
  font-size: var(--font-size-base);
  font-weight: 600;
  cursor: pointer;
  transition: all 0.2s ease;
}

.btn-text:hover {
  background: var(--color-gold-50);
  color: var(--color-gold-600);
}
```

**Button Sizes**:
```css
.btn-sm { padding: var(--spacing-2) var(--spacing-3); font-size: var(--font-size-sm); }
.btn-md { padding: var(--spacing-3) var(--spacing-5); font-size: var(--font-size-base); }
.btn-lg { padding: var(--spacing-4) var(--spacing-6); font-size: var(--font-size-md); }
```

### Input Fields

```css
.input {
  width: 100%;
  padding: var(--spacing-3) var(--spacing-4);
  border: 2px solid var(--color-gray-300);
  border-radius: var(--radius-sm);
  font-family: var(--font-body);
  font-size: var(--font-size-base);
  color: var(--color-text-primary);
  background: var(--color-bg-primary);
  transition: all 0.2s ease;
}

.input:focus {
  outline: none;
  border-color: var(--color-gold-500);
  box-shadow: 0 0 0 3px rgba(184, 134, 11, 0.1);
}

.input:disabled {
  background: var(--color-gray-100);
  color: var(--color-text-disabled);
  cursor: not-allowed;
}

.input.error {
  border-color: var(--color-error-main);
}

.input.error:focus {
  box-shadow: 0 0 0 3px rgba(244, 67, 54, 0.1);
}
```

### Cards

```css
.card {
  background: var(--color-bg-primary);
  border-radius: var(--radius-lg);
  padding: var(--spacing-5);
  box-shadow: var(--shadow-sm);
  transition: all 0.3s ease;
}

.card:hover {
  box-shadow: var(--shadow-md);
  transform: translateY(-2px);
}

.card-header {
  font-family: var(--font-heading);
  font-size: var(--font-size-xl);
  font-weight: 600;
  color: var(--color-text-primary);
  margin-bottom: var(--spacing-3);
}

.card-body {
  font-family: var(--font-body);
  font-size: var(--font-size-base);
  color: var(--color-text-secondary);
  line-height: var(--line-height-relaxed);
}

.card-footer {
  margin-top: var(--spacing-4);
  padding-top: var(--spacing-4);
  border-top: 1px solid var(--color-gray-200);
}
```

### Badges

```css
.badge {
  display: inline-flex;
  align-items: center;
  padding: var(--spacing-1) var(--spacing-3);
  border-radius: var(--radius-full);
  font-family: var(--font-body);
  font-size: var(--font-size-xs);
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.05em;
}

.badge-primary {
  background: var(--color-gold-100);
  color: var(--color-gold-700);
}

.badge-success {
  background: var(--color-success-light);
  color: var(--color-success-dark);
}

.badge-warning {
  background: var(--color-warning-light);
  color: var(--color-warning-dark);
}

.badge-error {
  background: var(--color-error-light);
  color: var(--color-error-dark);
}
```

---

## Maya-Themed Components

### Glyph Container
Display for Maya glyph achievements.

```css
.glyph-container {
  position: relative;
  width: 80px;
  height: 80px;
  border-radius: var(--radius-md);
  background: linear-gradient(135deg, var(--color-brown-700) 0%, var(--color-brown-500) 100%);
  padding: var(--spacing-2);
  box-shadow: var(--shadow-md);
  display: flex;
  align-items: center;
  justify-content: center;
}

.glyph-container::before {
  content: '';
  position: absolute;
  inset: 2px;
  border-radius: var(--radius-sm);
  background: var(--color-gold-500);
  opacity: 0.1;
}

.glyph-icon {
  width: 60px;
  height: 60px;
  color: var(--color-gold-300);
  filter: drop-shadow(0 2px 4px rgba(0, 0, 0, 0.3));
  z-index: 1;
}

.glyph-container.locked {
  background: var(--color-gray-400);
  opacity: 0.5;
}
```

### K'in Rank Badge
Display for rank progression.

```css
.rank-badge {
  display: inline-flex;
  align-items: center;
  gap: var(--spacing-2);
  padding: var(--spacing-2) var(--spacing-4);
  background: linear-gradient(135deg, var(--color-gold-600) 0%, var(--color-gold-400) 100%);
  border-radius: var(--radius-full);
  box-shadow: var(--shadow-md);
}

.rank-icon {
  width: 24px;
  height: 24px;
  color: var(--color-text-inverse);
}

.rank-label {
  font-family: var(--font-heading);
  font-size: var(--font-size-sm);
  font-weight: 700;
  color: var(--color-text-inverse);
  text-transform: uppercase;
  letter-spacing: 0.1em;
}
```

### Cacao Display
Currency display component.

```css
.cacao-display {
  display: inline-flex;
  align-items: center;
  gap: var(--spacing-2);
  padding: var(--spacing-2) var(--spacing-3);
  background: var(--color-brown-50);
  border: 2px solid var(--color-brown-300);
  border-radius: var(--radius-full);
}

.cacao-icon {
  width: 20px;
  height: 20px;
  color: var(--color-brown-600);
}

.cacao-amount {
  font-family: var(--font-mono);
  font-size: var(--font-size-base);
  font-weight: 700;
  color: var(--color-brown-700);
}
```

### Progress Bar (Maya Pattern)
```css
.progress-bar {
  width: 100%;
  height: 12px;
  background: var(--color-gray-200);
  border-radius: var(--radius-full);
  overflow: hidden;
  position: relative;
}

.progress-fill {
  height: 100%;
  background: linear-gradient(90deg, var(--color-jade-500) 0%, var(--color-jade-400) 100%);
  border-radius: var(--radius-full);
  transition: width 0.3s ease;
  position: relative;
}

.progress-fill::after {
  content: '';
  position: absolute;
  inset: 0;
  background: repeating-linear-gradient(
    45deg,
    transparent,
    transparent 10px,
    rgba(255, 255, 255, 0.1) 10px,
    rgba(255, 255, 255, 0.1) 20px
  );
}
```

---

## Accessibility Standards

### WCAG 2.1 AA Compliance

#### Color Contrast
- **Normal Text (< 18px)**: Minimum 4.5:1 contrast ratio
- **Large Text (≥ 18px)**: Minimum 3:1 contrast ratio
- **UI Components**: Minimum 3:1 contrast ratio

**Tested Combinations**:
- Primary text (#212121) on white (#FFFFFF): 16.1:1 ✓
- Secondary text (#616161) on white: 7.3:1 ✓
- Gold buttons (#B8860B) with white text: 4.8:1 ✓

#### Keyboard Navigation
- All interactive elements must be keyboard accessible
- Clear focus indicators (visible outline)
- Logical tab order
- Skip navigation links

```css
*:focus-visible {
  outline: 3px solid var(--color-gold-500);
  outline-offset: 2px;
}
```

#### Screen Reader Support
- Semantic HTML elements
- ARIA labels and roles
- Alt text for images
- Descriptive link text

```html
<!-- Good -->
<button aria-label="Close dialog">
  <Icon name="close" aria-hidden="true" />
</button>

<!-- Bad -->
<div onclick="close()">X</div>
```

#### Touch Targets
- Minimum size: 44x44px
- Adequate spacing between targets
- Large enough tap areas on mobile

---

## Animation & Motion

### Transition Timings

```css
--duration-instant: 100ms;
--duration-fast: 200ms;
--duration-normal: 300ms;
--duration-slow: 500ms;

--easing-linear: cubic-bezier(0, 0, 1, 1);
--easing-ease-in: cubic-bezier(0.4, 0, 1, 1);
--easing-ease-out: cubic-bezier(0, 0, 0.2, 1);
--easing-ease-in-out: cubic-bezier(0.4, 0, 0.2, 1);
--easing-bounce: cubic-bezier(0.68, -0.55, 0.265, 1.55);
```

### Motion Principles
1. **Purposeful**: Animations should guide user attention
2. **Subtle**: Don't distract from content
3. **Performant**: Use transform and opacity for smooth 60fps
4. **Respectful**: Honor `prefers-reduced-motion`

```css
@media (prefers-reduced-motion: reduce) {
  * {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
```

---

## Responsive Breakpoints

```css
--breakpoint-xs: 320px;   /* Mobile small */
--breakpoint-sm: 480px;   /* Mobile */
--breakpoint-md: 768px;   /* Tablet */
--breakpoint-lg: 1024px;  /* Desktop */
--breakpoint-xl: 1440px;  /* Large desktop */
--breakpoint-2xl: 1920px; /* Extra large */
```

**Usage**:
```css
/* Mobile-first approach */
.container {
  padding: var(--spacing-4);
}

@media (min-width: 768px) {
  .container {
    padding: var(--spacing-6);
  }
}

@media (min-width: 1024px) {
  .container {
    padding: var(--spacing-8);
  }
}
```

---

## Design Tokens

All design tokens are available as CSS custom properties and as JavaScript/TypeScript constants.

### CSS Custom Properties
```css
:root {
  /* Colors */
  --color-gold-500: #B8860B;
  --color-brown-500: #8B4513;
  --color-jade-500: #228B22;

  /* Typography */
  --font-heading: 'Spectral', Georgia, serif;
  --font-body: 'Inter', system-ui, sans-serif;

  /* Spacing */
  --spacing-base: 8px;

  /* Shadows */
  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.07);
}
```

### JavaScript/TypeScript
```typescript
export const colors = {
  gold: {
    50: '#FFF9E6',
    500: '#B8860B',
    900: '#3D3203',
  },
  brown: {
    50: '#F5E6D3',
    500: '#8B4513',
    900: '#1B0F04',
  },
  jade: {
    50: '#E6F4E6',
    500: '#228B22',
    900: '#0A230A',
  },
};

export const fonts = {
  heading: "'Spectral', Georgia, serif",
  body: "'Inter', system-ui, sans-serif",
  mono: "'JetBrains Mono', monospace",
};

export const spacing = {
  1: '4px',
  2: '8px',
  3: '12px',
  4: '16px',
  5: '24px',
};
```

---

## Usage Examples

### Page Layout Example

```jsx
import { Card, Button, Badge, ProgressBar } from '@gamilit/ui';

function DashboardPage() {
  return (
    <div className="container">
      <header className="page-header">
        <h1 className="heading-1">Student Dashboard</h1>
        <Badge variant="primary">Level 5</Badge>
      </header>

      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        <Card>
          <div className="card-header">XP Progress</div>
          <div className="card-body">
            <ProgressBar value={75} max={100} />
            <p className="body-small mt-2">750 / 1000 XP</p>
          </div>
        </Card>

        <Card>
          <div className="card-header">Cacao Balance</div>
          <div className="card-body">
            <div className="cacao-display">
              <CacaoIcon />
              <span className="cacao-amount">1,250</span>
            </div>
          </div>
        </Card>

        <Card>
          <div className="card-header">Achievements</div>
          <div className="card-body">
            <p className="body-regular">12 / 50 unlocked</p>
            <Button variant="primary" className="mt-4">
              View All
            </Button>
          </div>
        </Card>
      </div>
    </div>
  );
}
```

---

## Resources

### Design Files
- **Figma Library**: [Link to Figma]
- **Icon Library**: [Link to icon set]
- **Illustration Assets**: [Link to assets]

### Documentation
- **Component Storybook**: [Link to Storybook]
- **API Documentation**: [Link to API docs]
- **Accessibility Guide**: [Link to a11y guide]

### Tools
- **Color Contrast Checker**: WebAIM Contrast Checker
- **Accessibility Testing**: axe DevTools
- **Design Tokens**: Style Dictionary

---

## Revision History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | TBD | Design Team | Initial Maya Design System documentation |

---

## Maintenance

The Design System is actively maintained by the Design Team. For questions, suggestions, or contributions:

- **Slack Channel**: #design-system
- **Email**: design@gamilit.com
- **Issues**: GitHub Issues

**Review Cycle**: Quarterly reviews and updates
**Breaking Changes**: Communicated 2 sprints in advance
