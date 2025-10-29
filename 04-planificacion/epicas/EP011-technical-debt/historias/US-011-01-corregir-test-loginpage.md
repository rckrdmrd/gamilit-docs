# US-011-01: Corregir Test LoginPage.test.tsx

## Información Básica

- **ID**: US-011-01
- **Título**: Corregir Test LoginPage - GLIT → GAMILIT
- **Epic**: EP011 - Deuda Técnica y Correcciones Críticas
- **Categoría**: Testing / Bug Fix
- **Sprint**: Inmediato (Pre-Deploy)
- **Estimación**: 5 minutos
- **Complejidad**: Trivial
- **Prioridad**: P0 - Crítica (Bloquea CI/CD)
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** Developer del equipo GAMILIT
**Quiero** corregir el test fallido de LoginPage que espera texto obsoleto "GLIT"
**Para** desbloquear el pipeline CI/CD y permitir deployments automatizados

---

## Contexto y Problema

### Situación Actual

El test `LoginPage.test.tsx` está fallando porque:

- **Test espera:** "GLIT Detective Platform"
- **UI muestra:** "GAMILIT Detective Platform"
- **Resultado:** Test falla, CI/CD bloqueado

```typescript
// Línea problemática en LoginPage.test.tsx
expect(screen.getByText('GLIT Detective Platform')).toBeInTheDocument()
// ❌ FALLA: Texto no existe en UI
```

### Impacto

- ❌ **CI/CD Bloqueado:** Tests fallidos previenen merges
- ❌ **Deployment Manual:** No se pueden hacer deployments automatizados
- ❌ **Regresión Detectada:** Suite de tests no es confiable
- ❌ **Pérdida de Tiempo:** Desarrolladores encuentran errores falsos

### Causa Raíz

Durante la migración GLIT → GAMILIT:
- ✅ UI fue actualizada correctamente a "GAMILIT"
- ❌ Test no fue actualizado (deuda técnica)

---

## Valor de Negocio

### Impacto Inmediato

- **Desbloquear CI/CD:** Permitir deployments automatizados
- **Restaurar Confianza:** Suite de tests confiable al 100%
- **Velocidad de Desarrollo:** Eliminar bloqueador de merges

### Métricas de Éxito

- ✅ Test `LoginPage.test.tsx` pasando
- ✅ CI/CD pipeline ejecutando sin errores
- ✅ Build verde en GitHub Actions
- ✅ 0 tests fallidos en suite completa

---

## Criterios de Aceptación

### CA-01: Test Corregido Localmente

**Dado** que el archivo `LoginPage.test.tsx` existe
**Cuando** se actualiza el texto esperado de "GLIT" a "GAMILIT"
**Entonces**
- El test pasa localmente con `npm test LoginPage.test.tsx`
- No se rompen otros tests relacionados
- El assertion coincide con la UI actual

**Verificación:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web
npm test LoginPage.test.tsx
# Expected: ✅ LoginPage.test.tsx - PASS
```

### CA-02: Cambio Mínimo y Preciso

**Dado** que solo el texto está incorrecto
**Cuando** se realiza la corrección
**Entonces**
- Solo se cambia el string "GLIT Detective Platform" → "GAMILIT Detective Platform"
- No se modifican otros tests innecesariamente
- El diff es de 1 línea cambiada

**Ejemplo de cambio:**
```diff
- expect(screen.getByText('GLIT Detective Platform')).toBeInTheDocument()
+ expect(screen.getByText('GAMILIT Detective Platform')).toBeInTheDocument()
```

### CA-03: CI/CD Pipeline Verde

**Dado** que el test pasa localmente
**Cuando** se hace commit y push a la rama
**Entonces**
- GitHub Actions ejecuta suite completa
- Todos los tests pasan (incluyendo LoginPage)
- Build status es verde (✅)
- Deployment gate se desbloquea

**Validación:**
```bash
# Verificar en GitHub Actions
# Buscar: "All checks have passed"
```

### CA-04: Regresión Validada

**Dado** que el test fue corregido
**Cuando** se ejecuta la suite completa de tests
**Entonces**
- No se rompen otros tests de Login/Authentication
- Coverage de tests se mantiene ≥85%
- Tiempo de ejecución de tests no aumenta

**Comando de validación:**
```bash
npm test -- --coverage
# Verificar: Coverage ≥85%
# Verificar: Todos los tests pasan
```

---

## Especificación Técnica

### Archivos Afectados

**Archivo Principal:**
```
/home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web/src/apps/student/pages/__tests__/LoginPage.test.tsx
```

**Línea Específica:** ~50-60 (buscar "GLIT Detective Platform")

### Cambio Requerido

**Antes:**
```typescript
// LoginPage.test.tsx
describe('LoginPage', () => {
  it('renders login form with correct heading', () => {
    render(<LoginPage />)
    expect(screen.getByText('GLIT Detective Platform')).toBeInTheDocument()
  })
})
```

**Después:**
```typescript
// LoginPage.test.tsx
describe('LoginPage', () => {
  it('renders login form with correct heading', () => {
    render(<LoginPage />)
    expect(screen.getByText('GAMILIT Detective Platform')).toBeInTheDocument()
  })
})
```

### Método de Corrección

**Opción 1: Edición Manual (Recomendado)**
```bash
# Abrir archivo en editor
code src/apps/student/pages/__tests__/LoginPage.test.tsx

# Buscar: "GLIT Detective Platform"
# Reemplazar: "GAMILIT Detective Platform"
# Guardar
```

**Opción 2: sed (Automatizado)**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web

# Realizar cambio
sed -i "s/GLIT Detective Platform/GAMILIT Detective Platform/g" \
  src/apps/student/pages/__tests__/LoginPage.test.tsx

# Verificar cambio
grep "GAMILIT Detective Platform" \
  src/apps/student/pages/__tests__/LoginPage.test.tsx
```

---

## Pasos de Implementación

### Paso 1: Preparación (30 segundos)

```bash
# Navegar al proyecto
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web

# Verificar estado actual
npm test LoginPage.test.tsx
# Expected output: ❌ FAIL - Cannot find "GLIT Detective Platform"
```

### Paso 2: Corrección (1 minuto)

**Método 1: Edición Manual**
```bash
# Abrir archivo
code src/apps/student/pages/__tests__/LoginPage.test.tsx

# Hacer cambio manual:
# Línea ~52: "GLIT Detective Platform" → "GAMILIT Detective Platform"
```

**Método 2: sed (Automatizado)**
```bash
sed -i "s/GLIT Detective Platform/GAMILIT Detective Platform/g" \
  src/apps/student/pages/__tests__/LoginPage.test.tsx
```

### Paso 3: Validación Local (1 minuto)

```bash
# Ejecutar test corregido
npm test LoginPage.test.tsx

# Expected output:
# ✅ PASS LoginPage.test.tsx
#   ✓ renders login form with correct heading (45ms)

# Verificar que el cambio es correcto
git diff src/apps/student/pages/__tests__/LoginPage.test.tsx
```

### Paso 4: Commit y Push (2 minutos)

```bash
# Agregar cambio
git add src/apps/student/pages/__tests__/LoginPage.test.tsx

# Commit con mensaje descriptivo
git commit -m "fix(test): update LoginPage test to expect GAMILIT instead of GLIT

- Update assertion from 'GLIT Detective Platform' to 'GAMILIT Detective Platform'
- Aligns test with UI changes from GLIT to GAMILIT migration
- Unblocks CI/CD pipeline

🤖 Generated with Claude Code
Co-Authored-By: Claude <noreply@anthropic.com>"

# Push a rama actual
git push origin HEAD
```

### Paso 5: Validación CI/CD (30 segundos)

```bash
# Esperar a que GitHub Actions ejecute
# Verificar en: https://github.com/[repo]/actions

# O verificar localmente que CI pasaría:
npm run build
npm test
```

---

## Testing y Validación

### Test Unitario

```bash
# Ejecutar test específico
npm test LoginPage.test.tsx -- --verbose

# Expected output:
# PASS src/apps/student/pages/__tests__/LoginPage.test.tsx
#   LoginPage
#     ✓ renders login form with correct heading (45ms)
#     ✓ allows user to input credentials (120ms)
#     ✓ submits form on button click (89ms)
```

### Suite Completa

```bash
# Ejecutar todos los tests
npm test

# Verificar:
# - Todos los tests pasan
# - No hay regresiones
# - Coverage mantiene ≥85%
```

### Build de Producción

```bash
# Verificar que build funciona
npm run build

# Expected output:
# ✅ Build completed successfully
# ✅ dist/ directory created
```

---

## Checklist de Validación

### Pre-Implementación
- [ ] Backup del archivo original (opcional, git lo maneja)
- [ ] Ambiente de desarrollo funcional
- [ ] Dependencias instaladas (`npm install`)

### Durante Implementación
- [ ] Archivo correcto identificado: `LoginPage.test.tsx`
- [ ] Cambio realizado: "GLIT" → "GAMILIT"
- [ ] Solo 1 línea modificada (cambio mínimo)
- [ ] Diff revisado manualmente

### Post-Implementación
- [ ] Test pasa localmente: `npm test LoginPage.test.tsx`
- [ ] Suite completa pasa: `npm test`
- [ ] Build exitoso: `npm run build`
- [ ] Commit realizado con mensaje descriptivo
- [ ] Push a repositorio exitoso
- [ ] CI/CD pipeline verde en GitHub Actions

### Validación Final
- [ ] 0 tests fallidos en CI/CD
- [ ] Coverage ≥85% mantenida
- [ ] No regresiones detectadas
- [ ] LoginPage funcional en ambiente de desarrollo

---

## Dependencias

### Prerequisitos
- Proyecto frontend instalado y funcionando
- Node.js y npm disponibles
- Git configurado correctamente
- Acceso a repositorio (permisos de escritura)

### Dependencias Técnicas
- `vitest` o `jest` (test runner)
- `@testing-library/react` (component testing)
- CI/CD pipeline configurado (GitHub Actions)

### Sin Dependencias de Otros EPICs
Esta historia es **independiente** y puede ejecutarse inmediatamente.

---

## Riesgos

### Riesgo 1: Otros Tests Referenciando "GLIT"
**Probabilidad:** BAJA
**Impacto:** BAJO
**Mitigación:**
- Buscar todas las ocurrencias: `grep -r "GLIT Detective Platform" src/`
- Corregir todas las referencias encontradas
- Ejecutar suite completa de tests

### Riesgo 2: Cambio en Archivo Incorrecto
**Probabilidad:** MUY BAJA
**Impacto:** NINGUNO
**Mitigación:**
- Verificar ruta exacta del archivo
- Revisar diff antes de commit
- Git permite rollback fácil si es necesario

---

## Definición de Hecho (Definition of Done)

- [x] Cambio implementado en archivo correcto
- [x] Test pasa localmente
- [x] Suite completa de tests pasa
- [x] Build de producción exitoso
- [x] Código revisado (self-review del diff)
- [x] Commit con mensaje descriptivo
- [x] Push a repositorio completado
- [x] CI/CD pipeline verde
- [x] Sin regresiones detectadas
- [x] Coverage de tests mantenida ≥85%

---

## Notas Adicionales

### Lecciones Aprendidas

**Prevención:**
- Agregar pre-commit hook que busque referencias a "GLIT"
- Documentar proceso de renaming para evitar inconsistencias
- Testing de nombres de marca como parte de acceptance criteria

**Automatización:**
```bash
# Pre-commit hook para detectar "GLIT" en tests
#!/bin/bash
if git diff --cached | grep -i "GLIT Detective Platform"; then
  echo "❌ Error: Found reference to 'GLIT' in tests. Use 'GAMILIT' instead."
  exit 1
fi
```

### Referencias

- [Análisis GLIT→GAMILIT](/home/isem/workspace/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md)
- [Acciones Inmediatas - Acción 1](/home/isem/workspace/docs/projects/glit-analisys/ACCIONES-INMEDIATAS.md#1-corregir-test-de-loginpage-5-minutos)

---

**Creado:** 2025-10-28
**Origen:** Análisis técnico GLIT→GAMILIT
**Asignado A:** Frontend Developer
**Tiempo Real Estimado:** 5 minutos
**Complejidad Real:** Trivial
