# US-001-02: React + Vite Project Initialization

**Story ID:** US-001-02
**Epic:** EP001 - Foundation and Architecture
**Story Points:** 13 SP
**Priority:** CRITICAL
**Status:** Todo
**Assignee:** Frontend Developer
**Sprint:** Sprint 1 (Days 3-4)
**Created:** 2025-10-28

---

## Historia de Usuario

**Como** desarrollador frontend
**Quiero** un proyecto React moderno con sistema de build Vite y TypeScript
**Para** desarrollar la UI de la plataforma con tiempos de build rápidos, hot reload instantáneo, y tooling moderno que mejore la productividad

---

## Valor de Negocio

Esta historia establece la fundación frontend para la Plataforma Gamilit con un entorno de desarrollo moderno y performante. Un setup frontend bien estructurado es esencial porque:
- Reduce significativamente los tiempos de desarrollo con HMR (Hot Module Replacement) instantáneo
- Garantiza code quality con TypeScript, ESLint, y Prettier desde el inicio
- Proporciona una arquitectura escalable y mantenible con estructura modular de componentes
- Facilita la incorporación de nuevos desarrolladores con convenciones claras y documentación

---

## Description

Initialize a React 18+ project using Vite as the build tool, configure TypeScript for type safety, set up routing with React Router, establish state management foundation, and create a base component structure following best practices.

This story establishes the frontend foundation for the Gamilit Platform with a modern, performant development environment.

---

## Criterios de Aceptación

### Inicialización del Proyecto
- [ ] **Dado que** necesito crear un proyecto React moderno, **cuando** inicializo con Vite, **entonces** debe crearse en `/home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web` con React 18+, TypeScript en modo estricto, y Git configurado

### Configuración de TypeScript
- [ ] **Dado que** necesito type safety, **cuando** configuro TypeScript, **entonces** debe tener modo estricto habilitado, path aliases (`@/` para src), JSX como `react-jsx`, y target ES2020 sin errores de compilación

### Configuración de Routing
- [ ] **Dado que** necesito navegación entre páginas, **cuando** configuro React Router v6, **entonces** debe tener rutas para home (`/`), login (`/login`), dashboard protegido (`/dashboard`), y 404 (`*`), con componente de protección de rutas autenticadas

- [ ] **Dado que** tengo rutas configuradas, **cuando** navego entre páginas, **entonces** la navegación debe funcionar sin recargar la página completa y actualizar la URL correctamente

### State Management
- [ ] **Dado que** necesito manejar estado global, **cuando** implemento Context API, **entonces** debe incluir AuthContext para autenticación con persistencia en localStorage

- [ ] **Dado que** tengo AuthContext, **cuando** un usuario inicia sesión, **entonces** el token debe guardarse en localStorage y persistir entre recargas de página

### Componentes Base
- [ ] **Dado que** necesito componentes reutilizables, **cuando** creo componentes base (Button, Input, Card, Loading, Header, Footer, Layout, Sidebar), **entonces** todos deben estar tipados con TypeScript y usar CSS Modules o enfoque de styling consistente

- [ ] **Dado que** tengo componentes layout, **cuando** renderizo páginas, **entonces** deben usar el Layout wrapper con Header y Footer consistentes

### Servidor de Desarrollo
- [ ] **Dado que** necesito desarrollar localmente, **cuando** ejecuto `npm run dev`, **entonces** el servidor debe iniciar en puerto 5173 con HMR funcional y actualización instantánea al editar componentes

- [ ] **Dado que** necesito conectar con backend, **cuando** hago llamadas a `/api/*`, **entonces** el proxy debe redirigir a `http://localhost:3000` correctamente

### Build de Producción
- [ ] **Dado que** necesito desplegar, **cuando** ejecuto `npm run build`, **entonces** debe completarse sin errores, generar bundle optimizado en `/dist`, con code splitting, tree shaking, y tamaño inicial <500KB

## Notas Técnicas

### Project Structure
```
gamilit-platform-web/
├── public/
│   ├── favicon.ico
│   └── assets/
├── src/
│   ├── components/          # Reusable UI components
│   │   ├── common/         # Generic components (Button, Input, etc.)
│   │   ├── layout/         # Layout components (Header, Footer, Sidebar)
│   │   └── index.ts        # Component exports
│   ├── pages/              # Page-level components
│   │   ├── Home/
│   │   ├── Login/
│   │   ├── Dashboard/
│   │   └── index.ts
│   ├── hooks/              # Custom React hooks
│   │   ├── useAuth.ts
│   │   ├── useApi.ts
│   │   └── index.ts
│   ├── services/           # API service layer
│   │   ├── api.ts          # Axios instance
│   │   ├── authService.ts
│   │   └── index.ts
│   ├── utils/              # Utility functions
│   │   ├── helpers.ts
│   │   ├── constants.ts
│   │   └── index.ts
│   ├── types/              # TypeScript type definitions
│   │   ├── user.types.ts
│   │   ├── api.types.ts
│   │   └── index.ts
│   ├── styles/             # Global styles
│   │   ├── globals.css
│   │   ├── variables.css
│   │   └── reset.css
│   ├── context/            # React Context providers
│   │   ├── AuthContext.tsx
│   │   └── index.ts
│   ├── App.tsx             # Root component
│   ├── main.tsx            # Entry point
│   └── vite-env.d.ts       # Vite types
├── .env.example            # Environment variables template
├── .eslintrc.json          # ESLint configuration
├── .prettierrc             # Prettier configuration
├── tsconfig.json           # TypeScript configuration
├── vite.config.ts          # Vite configuration
├── package.json
└── README.md
```

### TypeScript Configuration Example

```json
// tsconfig.json
{
  "compilerOptions": {
    "target": "ES2020",
    "useDefineForClassFields": true,
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "resolveJsonModule": true,
    "isolatedModules": true,
    "noEmit": true,
    "jsx": "react-jsx",
    "strict": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "noFallthroughCasesInSwitch": true,
    "baseUrl": ".",
    "paths": {
      "@/*": ["./src/*"]
    }
  },
  "include": ["src"],
  "references": [{ "path": "./tsconfig.node.json" }]
}
```

### Vite Configuration

```typescript
// vite.config.ts
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import path from 'path';

export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
    },
  },
  server: {
    port: 5173,
    proxy: {
      '/api': {
        target: 'http://localhost:3000',
        changeOrigin: true,
      },
    },
  },
  build: {
    outDir: 'dist',
    sourcemap: true,
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ['react', 'react-dom', 'react-router-dom'],
        },
      },
    },
  },
});
```

### Environment Variables Setup

```env
# .env.example
VITE_API_URL=http://localhost:3000/api/v1
VITE_APP_NAME=Gamilit Platform
VITE_APP_VERSION=1.0.0
```

```typescript
// src/types/vite-env.d.ts
/// <reference types="vite/client" />

interface ImportMetaEnv {
  readonly VITE_API_URL: string;
  readonly VITE_APP_NAME: string;
  readonly VITE_APP_VERSION: string;
}

interface ImportMeta {
  readonly env: ImportMetaEnv;
}
```

### ESLint Configuration

```json
// .eslintrc.json
{
  "extends": [
    "eslint:recommended",
    "plugin:@typescript-eslint/recommended",
    "plugin:react-hooks/recommended",
    "plugin:react/recommended"
  ],
  "parser": "@typescript-eslint/parser",
  "parserOptions": {
    "ecmaVersion": "latest",
    "sourceType": "module"
  },
  "plugins": ["react-refresh", "@typescript-eslint"],
  "rules": {
    "react-refresh/only-export-components": "warn",
    "no-console": "warn",
    "react/react-in-jsx-scope": "off"
  },
  "settings": {
    "react": {
      "version": "detect"
    }
  }
}
```

---

## Mockups/Diseños

No aplica para esta historia (solo estructura base del proyecto).

---

## Technical Details

### Technology Stack
- **Framework:** React 18+
- **Build Tool:** Vite 5+
- **Language:** TypeScript 5+
- **Routing:** React Router v6
- **State Management:** Context API (or Redux Toolkit)
- **HTTP Client:** Axios
- **Styling:** CSS Modules / Tailwind CSS (TBD)
- **Port:** 5173 (Vite default)

### Package Dependencies
```json
{
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "react-router-dom": "^6.20.0",
    "axios": "^1.6.0"
  },
  "devDependencies": {
    "@types/react": "^18.2.0",
    "@types/react-dom": "^18.2.0",
    "@typescript-eslint/eslint-plugin": "^6.0.0",
    "@typescript-eslint/parser": "^6.0.0",
    "@vitejs/plugin-react": "^4.2.0",
    "eslint": "^8.55.0",
    "eslint-plugin-react-hooks": "^4.6.0",
    "eslint-plugin-react-refresh": "^0.4.5",
    "prettier": "^3.1.0",
    "typescript": "^5.3.0",
    "vite": "^5.0.0"
  }
}
```

### Vite Configuration
```typescript
// vite.config.ts
import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import path from 'path';

export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
    },
  },
  server: {
    port: 5173,
    proxy: {
      '/api': {
        target: 'http://localhost:3000',
        changeOrigin: true,
      },
    },
  },
  build: {
    outDir: 'dist',
    sourcemap: true,
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ['react', 'react-dom', 'react-router-dom'],
        },
      },
    },
  },
});
```

---

## Dependencias

- **Depende de**: Ninguna (historia fundacional independiente)
- **Bloquea a**:
  - US-001-05: Development Environment (necesita frontend para Docker)
  - US-001-06: CI/CD Pipeline (necesita frontend build)
  - US-002-XX: Cualquier historia de interfaz de usuario

### Dependencias Externas
- Node.js 20+ instalado
- npm o yarn package manager
- Editor de código con soporte TypeScript (VSCode recomendado)

---

## Testing Requirements

### Manual Tests
- [ ] Development server starts: `npm run dev`
- [ ] Navigate to http://localhost:5173
- [ ] Home page renders correctly
- [ ] Navigation between routes works
- [ ] Hot reload works when editing components
- [ ] TypeScript compilation passes: `npm run type-check`
- [ ] Linting passes: `npm run lint`
- [ ] Production build succeeds: `npm run build`
- [ ] Preview build works: `npm run preview`

### Automated Tests (Future)
- Component unit tests (Jest/Vitest)
- Integration tests for routing
- E2E tests (Playwright/Cypress)

---

## Tasks Breakdown

### Day 3: Project Setup and Configuration (8 hours)
1. [ ] Create Vite + React + TypeScript project (0.5 hours)
2. [ ] Set up project structure (1 hour)
3. [ ] Configure TypeScript (0.5 hours)
4. [ ] Configure ESLint and Prettier (1 hour)
5. [ ] Set up React Router (1 hour)
6. [ ] Configure environment variables (0.5 hours)
7. [ ] Set up state management (2 hours)
8. [ ] Create initial routes and pages (1.5 hours)

### Day 4: Components and Documentation (8 hours)
1. [ ] Create layout components (Header, Footer, Layout) (2 hours)
2. [ ] Create common components (Button, Input, Card, Loading) (3 hours)
3. [ ] Set up API service layer with Axios (1 hour)
4. [ ] Create custom hooks (useAuth, useApi) (1 hour)
5. [ ] Test development server and HMR (0.5 hours)
6. [ ] Test production build (0.5 hours)
7. [ ] Write README documentation (1 hour)

**Total Estimated Hours:** 16 hours (13 SP)

---

## Estimación

- **Story Points**: 13 SP
- **Horas estimadas**: 16 horas (2 días)
- **Complejidad**: Media
- **Riesgo**: Bajo

---

## Información Adicional

- **Prioridad**: CRÍTICA
- **Sprint**: Sprint 1 (Días 1-2)
- **Asignado**: Frontend Developer 1
- **Estado**: Pendiente
- **Tags**: #foundation #frontend #react #vite #typescript #routing

---

## Definition of Done

- [ ] Código implementado y funcional
- [ ] Tests unitarios escritos y pasando (≥80% cobertura para componentes base)
- [ ] Tests de integración completados (navegación entre rutas)
- [ ] TypeScript sin errores (npm run type-check pasa)
- [ ] ESLint sin errores (npm run lint pasa)
- [ ] Code review aprobado por Tech Lead
- [ ] Documentación actualizada (README con setup instructions)
- [ ] Sin vulnerabilidades de seguridad (npm audit)
- [ ] Performance validado (build <30s, bundle <500KB)
- [ ] Desplegado en ambiente de desarrollo
- [ ] HMR funcionando correctamente
- [ ] Build de producción exitoso
- [ ] Demo completado al equipo

---

## Risks and Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Styling approach unclear | MEDIUM | Use CSS Modules initially, can migrate to Tailwind later |
| State management complexity | MEDIUM | Start with Context API, migrate to Redux if needed |
| Build size too large | MEDIUM | Implement code splitting and lazy loading early |
| TypeScript learning curve | LOW | Provide TypeScript examples and pair programming |

---

## Documentation Deliverables

### 1. README.md
- Project overview
- Setup instructions
- Available scripts
- Project structure explanation
- Contributing guidelines

### 2. Component Documentation
- Component usage examples
- Props documentation
- TypeScript interfaces

### 3. State Management Guide
- How to use auth context
- How to add new context providers
- State management patterns

---

## Success Metrics

- [ ] Development server starts in < 5 seconds
- [ ] HMR updates in < 1 second
- [ ] Production build completes in < 30 seconds
- [ ] Initial bundle size < 500KB
- [ ] Zero TypeScript errors
- [ ] Zero ESLint errors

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
- Comenzar con CSS Modules para styling (migración a Tailwind CSS opcional en futuro)
- Context API suficiente para inicio (Redux Toolkit solo si complejidad crece)
- Implementar lazy loading para páginas después de estructura base
- Considerar React Query para data fetching en historias futuras

### Decisiones Técnicas
- Vite elegido por velocidad de build y HMR superior a Webpack
- TypeScript strict mode para máxima type safety desde inicio
- React Router v6 por API simplificada y mejor performance
- Path aliases `@/` mejoran legibilidad y refactoring

---

## Example Code Snippets

### App.tsx with Router
```typescript
import { BrowserRouter, Routes, Route } from 'react-router-dom';
import { AuthProvider } from '@/context/AuthContext';
import Layout from '@/components/layout/Layout';
import Home from '@/pages/Home';
import Login from '@/pages/Login';
import Dashboard from '@/pages/Dashboard';
import NotFound from '@/pages/NotFound';
import ProtectedRoute from '@/components/ProtectedRoute';

function App() {
  return (
    <AuthProvider>
      <BrowserRouter>
        <Routes>
          <Route path="/" element={<Layout />}>
            <Route index element={<Home />} />
            <Route path="login" element={<Login />} />
            <Route
              path="dashboard"
              element={
                <ProtectedRoute>
                  <Dashboard />
                </ProtectedRoute>
              }
            />
            <Route path="*" element={<NotFound />} />
          </Route>
        </Routes>
      </BrowserRouter>
    </AuthProvider>
  );
}

export default App;
```

### Button Component
```typescript
// src/components/common/Button.tsx
import { ButtonHTMLAttributes } from 'react';
import styles from './Button.module.css';

interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: 'primary' | 'secondary' | 'danger';
  size?: 'small' | 'medium' | 'large';
}

export const Button = ({
  variant = 'primary',
  size = 'medium',
  children,
  className = '',
  ...props
}: ButtonProps) => {
  return (
    <button
      className={`${styles.button} ${styles[variant]} ${styles[size]} ${className}`}
      {...props}
    >
      {children}
    </button>
  );
};
```

---

## Related Documents

- [EPIC-001 README](../README.md)
- [Features List](../features.md)
- [Kanban Board](../tablero-kanban.md)

---

## Change Log

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2025-10-28 | Frontend Developer | Initial story created |

---

**Story Owner:** Frontend Developer
**Reviewer:** Tech Lead
**Status:** Ready for Sprint 1
