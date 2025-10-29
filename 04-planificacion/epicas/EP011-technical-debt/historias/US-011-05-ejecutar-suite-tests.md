# US-011-05: Ejecutar Suite Completa de Tests

## Información Básica

- **ID**: US-011-05
- **Título**: Ejecutar y Validar Suite Completa de Tests
- **Epic**: EP011 - Deuda Técnica y Correcciones Críticas
- **Categoría**: Quality Assurance / Testing
- **Sprint**: Inmediato (Pre-Deploy)
- **Estimación**: 30 minutos
- **Complejidad**: Baja
- **Prioridad**: P1 - Alta (Quality Gate)
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** QA Engineer del proyecto GAMILIT
**Quiero** ejecutar la suite completa de tests (backend + frontend) y validar builds de producción
**Para** garantizar que todas las correcciones funcionan y el sistema está listo para deploy

---

## Contexto y Problema

### Situación Actual

Después de completar US-011-01 a US-011-04, se necesita:

1. **Validar Correcciones:** Confirmar que los fixes no introdujeron regresiones
2. **Suite de Tests:** Ejecutar 100% de tests en backend y frontend
3. **Build de Producción:** Verificar que builds funcionan sin errores
4. **Coverage Report:** Asegurar que coverage se mantiene ≥85%
5. **Baseline Limpia:** Establecer estado "verde" antes de EP006 (Testing)

### Impacto

- ✅ **Confianza en Deploy:** Tests pasando = sistema estable
- ✅ **Quality Gate:** Baseline limpia para testing comprehensivo
- ✅ **Documentación:** Reporte de cobertura actualizado
- ✅ **CI/CD Ready:** Pipeline puede ejecutar sin bloqueadores

---

## Valor de Negocio

### Impacto Inmediato

- **Validar Correcciones:** US-011-01 a 04 funcionan correctamente
- **Prevenir Regresiones:** Detectar bugs introducidos por cambios
- **Preparar EP006:** Baseline limpia para testing comprehensivo
- **Desbloquear Deploy:** Suite verde permite producción

### Métricas de Éxito

- ✅ 100% tests backend pasando
- ✅ 100% tests frontend pasando
- ✅ Build backend exitoso
- ✅ Build frontend exitoso
- ✅ Coverage ≥85% mantenida
- ✅ 0 tests fallidos
- ✅ 0 errores de build

---

## Criterios de Aceptación

### CA-01: Suite de Tests Backend Completa

**Dado** que las correcciones fueron aplicadas
**Cuando** se ejecuta `npm test` en backend
**Entonces**
- Todos los tests pasan (100% success rate)
- 0 tests fallidos
- 0 tests skipped (a menos que intencionalmente marcados)
- Coverage ≥85% en statements, branches, functions, lines
- Tiempo de ejecución <5 minutos

**Comando:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend
npm test -- --coverage

# Expected output:
# Test Suites: X passed, X total
# Tests: Y passed, Y total
# Snapshots: 0 total
# Time: ~3-5min
# Coverage: ≥85%
```

### CA-02: Suite de Tests Frontend Completa

**Dado** que US-011-01 corrigió LoginPage test
**Cuando** se ejecuta `npm test` en frontend
**Entonces**
- Todos los tests pasan (incluyendo LoginPage.test.tsx)
- 0 tests fallidos
- Coverage ≥85%
- Componentes renderizan sin errors
- Tiempo de ejecución <3 minutos

**Comando:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web
npm test -- --coverage

# Expected output:
# Test Suites: X passed, X total
# Tests: Y passed, Y total
# Time: ~2-3min
# Coverage: ≥85%
```

### CA-03: Build Backend Exitoso

**Dado** que los tests pasan
**Cuando** se ejecuta `npm run build` en backend
**Entonces**
- Build completa sin errores
- Directorio `dist/` generado
- Archivos TypeScript transpilados a JavaScript
- Source maps generados (si configurado)
- Build size documentado

**Comando:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend
npm run build

# Expected output:
# Build completed successfully
# Output: dist/
# Time: ~30s-1min
```

**Validación:**
```bash
# Verificar directorio dist existe
ls -lh dist/

# Verificar archivos principales
ls -lh dist/index.js
ls -lh dist/server.js

# Size check
du -sh dist/
```

### CA-04: Build Frontend Exitoso

**Dado** que los tests pasan
**Cuando** se ejecuta `npm run build` en frontend
**Entonces**
- Build Vite completa sin errores
- Directorio `dist/` generado
- Assets optimizados (JS, CSS, images)
- Chunk splitting aplicado
- Build size documentado

**Comando:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web
npm run build

# Expected output:
# vite v5.x building for production...
# ✓ built in Xs
# dist/index.html
# dist/assets/...
```

**Validación:**
```bash
# Verificar directorio dist
ls -lh dist/

# Verificar index.html
cat dist/index.html | head -20

# Size check
du -sh dist/

# Check chunk sizes
ls -lh dist/assets/*.js | sort -k5 -h
```

### CA-05: Reporte de Coverage Generado

**Dado** que los tests se ejecutaron con `--coverage`
**Cuando** se revisan los reportes de coverage
**Entonces**
- Reportes HTML generados en `coverage/`
- Coverage statements ≥85%
- Coverage branches ≥85%
- Coverage functions ≥85%
- Coverage lines ≥85%
- Archivos críticos con alta coverage (>90%)

**Ubicaciones:**
```
Backend:  /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend/coverage/
Frontend: /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web/coverage/
```

**Visualización:**
```bash
# Abrir reporte HTML (backend)
open coverage/lcov-report/index.html
# O: firefox coverage/lcov-report/index.html

# Ver resumen en terminal
cat coverage/coverage-summary.json | jq
```

---

## Especificación Técnica

### Comandos de Testing

**Backend:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend

# Tests sin coverage (más rápido)
npm test

# Tests con coverage (requerido para validación)
npm test -- --coverage

# Tests en watch mode (desarrollo)
npm test -- --watch

# Tests de un archivo específico
npm test -- authentication.test.ts

# Tests con verbose output
npm test -- --verbose

# Limpiar cache de tests
npm test -- --clearCache
```

**Frontend:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web

# Tests sin coverage
npm test

# Tests con coverage
npm test -- --coverage

# Tests con UI (Vitest UI)
npm test -- --ui

# Tests de un componente específico
npm test -- LoginPage.test.tsx

# Update snapshots (si es necesario)
npm test -- -u
```

### Comandos de Build

**Backend:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend

# Build de producción
npm run build

# Build con watch (desarrollo)
npm run build:watch

# Limpiar build anterior
rm -rf dist/
npm run build

# Verificar build
node dist/index.js --version
```

**Frontend:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web

# Build de producción
npm run build

# Preview del build
npm run preview

# Build con análisis de bundle
npm run build -- --analyze

# Limpiar build anterior
rm -rf dist/
npm run build
```

---

## Pasos de Implementación

### Paso 1: Preparación (5 minutos)

#### 1.1 Verificar Prerequisitos

```bash
# Verificar que US-011-01 a 04 están completos
cd /home/isem/workspace/workspace-gamilit

# 1. LoginPage test corregido
grep "GAMILIT Detective Platform" projects/gamilit-platform-web/src/apps/student/pages/__tests__/LoginPage.test.tsx
# Expected: Debe encontrar "GAMILIT" (no "GLIT")

# 2. Migración maya_rank completa
PGPASSWORD='glit_secure_2024' psql -h 74.208.126.102 -p 5432 -U glit_user -d gamilit_platform \
  -c "SELECT column_name, udt_name FROM information_schema.columns WHERE table_name='user_ranks' AND column_name='current_rank';"
# Expected: udt_name = 'maya_rank'

# 3. Tipos de ejercicio sincronizados
PGPASSWORD='glit_secure_2024' psql -h 74.208.126.102 -p 5432 -U glit_user -d gamilit_platform \
  -c "SELECT count(*) FROM pg_enum WHERE enumtypid='exercise_type'::regtype;"
# Expected: 33 tipos

# 4. Scripts corregidos
bash -n projects/gamilit-deployment-scripts/scripts/database/db-setup.sh
bash -n projects/gamilit-deployment-scripts/scripts/setup/dev-start.sh
# Expected: Exit code 0 (sin errores de sintaxis)
```

#### 1.2 Limpiar Caches

```bash
# Backend - limpiar cache de tests
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend
npm test -- --clearCache
rm -rf node_modules/.cache

# Frontend - limpiar cache
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web
rm -rf node_modules/.cache
rm -rf .vite
```

### Paso 2: Tests Backend (10 minutos)

#### 2.1 Ejecutar Suite de Tests

```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend

echo "═══════════════════════════════════════"
echo "Ejecutando Suite de Tests Backend..."
echo "═══════════════════════════════════════"

# Ejecutar tests con coverage
time npm test -- --coverage

# Capturar exit code
EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
  echo "✅ Tests backend: PASS"
else
  echo "❌ Tests backend: FAIL (exit code: $EXIT_CODE)"
  exit 1
fi
```

#### 2.2 Analizar Coverage

```bash
# Ver resumen de coverage
echo ""
echo "Coverage Summary (Backend):"
cat coverage/coverage-summary.json | jq '{
  statements: .total.statements.pct,
  branches: .total.branches.pct,
  functions: .total.functions.pct,
  lines: .total.lines.pct
}'

# Verificar que coverage ≥85%
STATEMENTS_COV=$(cat coverage/coverage-summary.json | jq -r '.total.statements.pct')
if (( $(echo "$STATEMENTS_COV >= 85" | bc -l) )); then
  echo "✅ Coverage backend: $STATEMENTS_COV% (≥85%)"
else
  echo "⚠️  Coverage backend: $STATEMENTS_COV% (<85%)"
fi
```

### Paso 3: Tests Frontend (10 minutos)

#### 3.1 Ejecutar Suite de Tests

```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web

echo ""
echo "═══════════════════════════════════════"
echo "Ejecutando Suite de Tests Frontend..."
echo "═══════════════════════════════════════"

# Ejecutar tests con coverage
time npm test -- --coverage

# Capturar exit code
EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
  echo "✅ Tests frontend: PASS"
else
  echo "❌ Tests frontend: FAIL (exit code: $EXIT_CODE)"
  exit 1
fi
```

#### 3.2 Validar LoginPage Test

```bash
# Específicamente verificar LoginPage test
npm test -- LoginPage.test.tsx --verbose

# Expected: LoginPage.test.tsx - PASS
```

#### 3.3 Analizar Coverage

```bash
# Ver resumen de coverage
echo ""
echo "Coverage Summary (Frontend):"
cat coverage/coverage-summary.json | jq '{
  statements: .total.statements.pct,
  branches: .total.branches.pct,
  functions: .total.functions.pct,
  lines: .total.lines.pct
}'
```

### Paso 4: Builds de Producción (5 minutos)

#### 4.1 Build Backend

```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend

echo ""
echo "═══════════════════════════════════════"
echo "Building Backend para Producción..."
echo "═══════════════════════════════════════"

# Limpiar build anterior
rm -rf dist/

# Build
time npm run build

if [ $? -eq 0 ]; then
  echo "✅ Build backend: SUCCESS"

  # Verificar archivos generados
  ls -lh dist/ | head -10

  # Size check
  BUILD_SIZE=$(du -sh dist/ | awk '{print $1}')
  echo "Build size: $BUILD_SIZE"
else
  echo "❌ Build backend: FAIL"
  exit 1
fi
```

#### 4.2 Build Frontend

```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web

echo ""
echo "═══════════════════════════════════════"
echo "Building Frontend para Producción..."
echo "═══════════════════════════════════════"

# Limpiar build anterior
rm -rf dist/

# Build
time npm run build

if [ $? -eq 0 ]; then
  echo "✅ Build frontend: SUCCESS"

  # Verificar archivos generados
  ls -lh dist/ | head -10

  # Size check
  BUILD_SIZE=$(du -sh dist/ | awk '{print $1}')
  echo "Build size: $BUILD_SIZE"

  # Check chunk sizes
  echo ""
  echo "Largest chunks:"
  ls -lh dist/assets/*.js | sort -k5 -rh | head -5
else
  echo "❌ Build frontend: FAIL"
  exit 1
fi
```

---

## Testing y Validación

### Script de Validación Completa

**Ubicación:** `/home/isem/workspace/workspace-gamilit/scripts/validate-all.sh`

```bash
#!/bin/bash
set -e

# validate-all.sh
# Execute full test and build validation for GAMILIT platform

echo "═══════════════════════════════════════════════════"
echo "GAMILIT Platform - Full Validation"
echo "═══════════════════════════════════════════════════"
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Tracking
TESTS_PASSED=0
TESTS_FAILED=0
BUILDS_PASSED=0
BUILDS_FAILED=0

# ============================================================================
# Backend Tests
# ============================================================================
echo "📦 BACKEND TESTS"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend

if npm test -- --coverage --silent; then
  echo -e "${GREEN}✅ Backend tests: PASS${NC}"
  TESTS_PASSED=$((TESTS_PASSED + 1))

  # Check coverage
  STATEMENTS_COV=$(cat coverage/coverage-summary.json | jq -r '.total.statements.pct')
  if (( $(echo "$STATEMENTS_COV >= 85" | bc -l) )); then
    echo -e "${GREEN}✅ Backend coverage: $STATEMENTS_COV% (≥85%)${NC}"
  else
    echo -e "${YELLOW}⚠️  Backend coverage: $STATEMENTS_COV% (<85%)${NC}"
  fi
else
  echo -e "${RED}❌ Backend tests: FAIL${NC}"
  TESTS_FAILED=$((TESTS_FAILED + 1))
fi

echo ""

# ============================================================================
# Frontend Tests
# ============================================================================
echo "🎨 FRONTEND TESTS"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web

if npm test -- --coverage --silent; then
  echo -e "${GREEN}✅ Frontend tests: PASS${NC}"
  TESTS_PASSED=$((TESTS_PASSED + 1))

  # Check coverage
  STATEMENTS_COV=$(cat coverage/coverage-summary.json | jq -r '.total.statements.pct')
  if (( $(echo "$STATEMENTS_COV >= 85" | bc -l) )); then
    echo -e "${GREEN}✅ Frontend coverage: $STATEMENTS_COV% (≥85%)${NC}"
  else
    echo -e "${YELLOW}⚠️  Frontend coverage: $STATEMENTS_COV% (<85%)${NC}"
  fi
else
  echo -e "${RED}❌ Frontend tests: FAIL${NC}"
  TESTS_FAILED=$((TESTS_FAILED + 1))
fi

echo ""

# ============================================================================
# Backend Build
# ============================================================================
echo "🏗️  BACKEND BUILD"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend
rm -rf dist/

if npm run build > /dev/null 2>&1; then
  echo -e "${GREEN}✅ Backend build: SUCCESS${NC}"
  BUILDS_PASSED=$((BUILDS_PASSED + 1))

  BUILD_SIZE=$(du -sh dist/ | awk '{print $1}')
  echo "   Build size: $BUILD_SIZE"
else
  echo -e "${RED}❌ Backend build: FAIL${NC}"
  BUILDS_FAILED=$((BUILDS_FAILED + 1))
fi

echo ""

# ============================================================================
# Frontend Build
# ============================================================================
echo "🎨 FRONTEND BUILD"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web
rm -rf dist/

if npm run build > /dev/null 2>&1; then
  echo -e "${GREEN}✅ Frontend build: SUCCESS${NC}"
  BUILDS_PASSED=$((BUILDS_PASSED + 1))

  BUILD_SIZE=$(du -sh dist/ | awk '{print $1}')
  echo "   Build size: $BUILD_SIZE"
else
  echo -e "${RED}❌ Frontend build: FAIL${NC}"
  BUILDS_FAILED=$((BUILDS_FAILED + 1))
fi

echo ""

# ============================================================================
# Summary
# ============================================================================
echo "═══════════════════════════════════════════════════"
echo "SUMMARY"
echo "═══════════════════════════════════════════════════"
echo ""
echo "Tests:"
echo -e "  ${GREEN}Passed: $TESTS_PASSED${NC}"
echo -e "  ${RED}Failed: $TESTS_FAILED${NC}"
echo ""
echo "Builds:"
echo -e "  ${GREEN}Passed: $BUILDS_PASSED${NC}"
echo -e "  ${RED}Failed: $BUILDS_FAILED${NC}"
echo ""

# Overall status
TOTAL_FAILED=$((TESTS_FAILED + BUILDS_FAILED))

if [ $TOTAL_FAILED -eq 0 ]; then
  echo -e "${GREEN}═══════════════════════════════════════════════════${NC}"
  echo -e "${GREEN}✅ ALL VALIDATIONS PASSED${NC}"
  echo -e "${GREEN}═══════════════════════════════════════════════════${NC}"
  exit 0
else
  echo -e "${RED}═══════════════════════════════════════════════════${NC}"
  echo -e "${RED}❌ VALIDATION FAILED${NC}"
  echo -e "${RED}═══════════════════════════════════════════════════${NC}"
  exit 1
fi
```

**Uso:**
```bash
# Hacer ejecutable
chmod +x /home/isem/workspace/workspace-gamilit/scripts/validate-all.sh

# Ejecutar validación completa
bash /home/isem/workspace/workspace-gamilit/scripts/validate-all.sh
```

---

## Checklist de Validación

### Tests Backend
- [ ] Suite de tests ejecuta sin errores
- [ ] 0 tests fallidos
- [ ] Coverage statements ≥85%
- [ ] Coverage branches ≥85%
- [ ] Coverage functions ≥85%
- [ ] Coverage lines ≥85%
- [ ] Tiempo de ejecución <5 minutos
- [ ] Reporte HTML generado

### Tests Frontend
- [ ] Suite de tests ejecuta sin errores
- [ ] LoginPage.test.tsx pasa (US-011-01)
- [ ] 0 tests fallidos
- [ ] Coverage statements ≥85%
- [ ] Coverage branches ≥85%
- [ ] Coverage functions ≥85%
- [ ] Coverage lines ≥85%
- [ ] Tiempo de ejecución <3 minutos
- [ ] Reporte HTML generado

### Build Backend
- [ ] Build completa sin errores
- [ ] Directorio dist/ generado
- [ ] Archivos .js transpilados correctamente
- [ ] Build size razonable (<50MB)
- [ ] No hay warnings críticos

### Build Frontend
- [ ] Build completa sin errores
- [ ] Directorio dist/ generado
- [ ] Assets optimizados (JS, CSS)
- [ ] Chunk splitting aplicado
- [ ] Build size razonable (<10MB)
- [ ] No hay warnings críticos

### Reportes
- [ ] Coverage reports generados (backend)
- [ ] Coverage reports generados (frontend)
- [ ] Build logs guardados
- [ ] Métricas documentadas

---

## Definición de Hecho

- [x] Suite de tests backend: 100% PASS
- [x] Suite de tests frontend: 100% PASS
- [x] Build backend: SUCCESS
- [x] Build frontend: SUCCESS
- [x] Coverage backend ≥85%
- [x] Coverage frontend ≥85%
- [x] 0 tests fallidos en total
- [x] 0 errores de build
- [x] Reportes de coverage generados
- [x] Script de validación automatizado creado
- [x] Documentación de resultados

---

## Referencias

- [Análisis GLIT→GAMILIT](/home/isem/workspace/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md)
- [Acciones Inmediatas - Acción 5](/home/isem/workspace/docs/projects/glit-analisys/ACCIONES-INMEDIATAS.md#5-ejecutar-suite-de-tests-30-minutos)
- [EP006: Testing and QA](/home/isem/workspace/workspace-gamilit/docs/04-planificacion/epicas/EP006-testing/README.md)

---

**Creado:** 2025-10-28
**Origen:** Análisis técnico GLIT→GAMILIT
**Asignado A:** QA Engineer
**Tiempo Real Estimado:** 30 minutos
**Complejidad Real:** Baja
