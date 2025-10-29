# EP011: Deuda Técnica - Features Detalladas

**Epic ID:** EP011
**Título:** Deuda Técnica y Correcciones Críticas
**Última Actualización:** 2025-10-28

---

## Resumen de Features

Este epic incluye 5 features críticas de corrección técnica:

| ID | Feature | Área | Prioridad | Estimación | Estado |
|----|---------|------|-----------|------------|--------|
| F-011-01 | Test Correction | Testing | P0 | 5 min | Pendiente |
| F-011-02 | Database Migration | Database | P0 | 4 hrs | Pendiente |
| F-011-03 | Type Synchronization | Database/API | P0 | 2 hrs | Pendiente |
| F-011-04 | Script Fixes | DevOps | P1 | 1 hr | Pendiente |
| F-011-05 | Test Suite Validation | QA | P1 | 30 min | Pendiente |

---

## F-011-01: Test Correction (LoginPage)

### Descripción
Corregir test fallido de LoginPage que espera texto obsoleto "GLIT Detective Platform".

### Problema
```typescript
// Test actual - FALLA
expect(screen.getByText('GLIT Detective Platform')).toBeInTheDocument()

// UI real muestra
"GAMILIT Detective Platform"
```

### Solución
```typescript
// Test corregido - PASA
expect(screen.getByText('GAMILIT Detective Platform')).toBeInTheDocument()
```

### Archivos Afectados
- `projects/gamilit-platform-web/src/apps/student/pages/__tests__/LoginPage.test.tsx`

### Impacto
- ✅ Desbloquea CI/CD pipeline
- ✅ Permite deployments automatizados
- ✅ Restaura confianza en suite de tests

### User Story
- [US-011-01](/workspace-gamilit/docs/04-planificacion/epicas/EP011-technical-debt/historias/US-011-01-corregir-test-loginpage.md)

---

## F-011-02: Database Migration (maya_rank)

### Descripción
Migrar 4 columnas de base de datos que usan ENUM legacy `rango_maya` (minúsculas) a estándar `maya_rank` (MAYÚSCULAS).

### Problema
**DOS ENUMs para el mismo concepto:**
- `rango_maya` (legacy): `nacom`, `batab`, `holcatte`, `guerrero`, `mercenario`
- `maya_rank` (estándar): `NACOM`, `BATAB`, `HOLCATTE`, `GUERRERO`, `MERCENARIO`

**Columnas afectadas:**
1. `gamification_system.user_ranks.current_rank`
2. `gamification_system.user_ranks.previous_rank`
3. `educational_content.modules.rango_maya_required`
4. `educational_content.modules.rango_maya_granted`

### Solución
**Script de Migración 003:**
```sql
-- Crear columnas temporales con maya_rank
-- Copiar y convertir datos (minúsculas → MAYÚSCULAS)
-- Validar 0 pérdida de datos
-- Dropar columnas antiguas
-- Renombrar columnas nuevas
-- Ejecutar script 002 (eliminar ENUM legacy)
```

### Archivos Generados
- `migrations/003_migrate_columns_to_maya_rank.sql`
- `migrations/002_remove_legacy_rango_maya_enum.sql`

### Impacto
- ✅ Elimina inconsistencia de ENUMs
- ✅ Previene type mismatches en producción
- ✅ Un solo estándar para backend/frontend
- ✅ Facilita mantenimiento futuro

### Riesgo
- 🔴 Alto (manipulación de datos)
- Requiere backup completo antes de ejecución
- Tiempo de ejecución: 3-5 minutos

### User Story
- [US-011-02](/workspace-gamilit/docs/04-planificacion/epicas/EP011-technical-debt/historias/US-011-02-migracion-maya-rank.md)

---

## F-011-03: Type Synchronization (exercise_type)

### Descripción
Agregar 6 tipos de ejercicios faltantes al ENUM `exercise_type` para sincronizar Frontend con Backend.

### Problema
Frontend implementó 6 tipos de ejercicios que NO existen en base de datos:

| Tipo | Descripción | Módulo |
|------|-------------|--------|
| `email_formal` | Redacción de correos formales | Módulo 3 |
| `chat_literario` | Conversación con personajes literarios | Módulo 3 |
| `ensayo_argumentativo` | Ensayo con estructura argumentativa | Módulo 2 |
| `resena_critica` | Reseña crítica de textos | Módulo 2 |
| `comic_digital` | Creación de cómics digitales | Módulo 3 |
| `video_carta` | Video-cartas narrativas | Módulo 3 |

### Solución
```sql
ALTER TYPE exercise_type ADD VALUE IF NOT EXISTS 'email_formal';
ALTER TYPE exercise_type ADD VALUE IF NOT EXISTS 'chat_literario';
ALTER TYPE exercise_type ADD VALUE IF NOT EXISTS 'ensayo_argumentativo';
ALTER TYPE exercise_type ADD VALUE IF NOT EXISTS 'resena_critica';
ALTER TYPE exercise_type ADD VALUE IF NOT EXISTS 'comic_digital';
ALTER TYPE exercise_type ADD VALUE IF NOT EXISTS 'video_carta';
```

### Resultados Esperados
- **Antes:** 27 tipos en ENUM
- **Después:** 33 tipos en ENUM
- **Validación:** Frontend puede crear ejercicios con todos los tipos

### Archivos Generados
- `migrations/004_add_exercise_types.sql`

### Impacto
- ✅ Habilita 6 mecánicas educativas
- ✅ Previene errores de tipo no encontrado
- ✅ Completa implementación de EP003
- ✅ Mejora UX (todos los ejercicios disponibles)

### User Story
- [US-011-03](/workspace-gamilit/docs/04-planificacion/epicas/EP011-technical-debt/historias/US-011-03-sincronizar-tipos-ejercicios.md)

---

## F-011-04: Script Fixes (Deployment)

### Descripción
Corregir 2 scripts de deployment con issues identificados durante análisis.

### Scripts Afectados

#### Script 1: db-setup.sh
**Problema:**
```bash
# Línea 26 - Ruta hardcodeada incorrecta
DDL_DIR="/ruta/incorrecta"
```

**Solución:**
```bash
# Ruta corregida con variable de entorno
DDL_DIR="${DDL_DIR:-/home/isem/workspace/docs/projects/glit-docs-backup/06-database/ddl}"

# Validación de directorio
if [ ! -d "$DDL_DIR" ]; then
  echo "❌ Error: DDL directory not found: $DDL_DIR"
  exit 1
fi
```

#### Script 2: dev-start.sh
**Problema:**
```bash
# Línea 87 - Contraseña hardcodeada
echo "2023" | sudo -S service postgresql start
```

**Solución (Opción Recomendada):**
```bash
# Sin contraseña (configurar sudoers)
sudo service postgresql start

# Configuración en /etc/sudoers.d/gamilit-dev:
# isem ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql *
```

### Archivos Modificados
- `projects/gamilit-deployment-scripts/scripts/database/db-setup.sh`
- `projects/gamilit-deployment-scripts/scripts/setup/dev-start.sh`

### Impacto
- ✅ Scripts funcionan correctamente
- ✅ Elimina riesgo de seguridad (contraseña hardcodeada)
- ✅ Facilita onboarding de desarrolladores
- ✅ Deployment automatizado funcional

### Validación
- Sintaxis bash validada con `bash -n`
- Scripts testeados en ambiente de desarrollo
- Documentación actualizada con instrucciones

### User Story
- [US-011-04](/workspace-gamilit/docs/04-planificacion/epicas/EP011-technical-debt/historias/US-011-04-corregir-scripts-deployment.md)

---

## F-011-05: Test Suite Validation

### Descripción
Ejecutar y validar suite completa de tests (backend + frontend) y builds de producción para garantizar que todas las correcciones funcionan.

### Alcance

#### Tests Backend
```bash
npm test -- --coverage
```
**Criterios:**
- ✅ 100% tests pasando
- ✅ 0 tests fallidos
- ✅ Coverage ≥85%
- ✅ Tiempo <5 minutos

#### Tests Frontend
```bash
npm test -- --coverage
```
**Criterios:**
- ✅ 100% tests pasando (incluyendo LoginPage)
- ✅ 0 tests fallidos
- ✅ Coverage ≥85%
- ✅ Tiempo <3 minutos

#### Build Backend
```bash
npm run build
```
**Criterios:**
- ✅ Build completa sin errores
- ✅ Directorio dist/ generado
- ✅ Archivos .js transpilados correctamente

#### Build Frontend
```bash
npm run build
```
**Criterios:**
- ✅ Build completa sin errores
- ✅ Directorio dist/ generado
- ✅ Assets optimizados
- ✅ Chunk splitting aplicado

### Artefactos Generados
- Coverage reports (HTML) para backend y frontend
- Build logs
- Script de validación automatizado: `scripts/validate-all.sh`

### Impacto
- ✅ Validar que US-011-01 a 04 funcionan correctamente
- ✅ Prevenir regresiones
- ✅ Establecer baseline limpia para EP006
- ✅ Desbloquear deploy a producción

### User Story
- [US-011-05](/workspace-gamilit/docs/04-planificacion/epicas/EP011-technical-debt/historias/US-011-05-ejecutar-suite-tests.md)

---

## Dependencias entre Features

```
F-011-01 (Test)          ─────┐
                              │
F-011-02 (Migration)     ─────┤
                              ├─────> F-011-05 (Validation)
F-011-03 (Types)         ─────┤
                              │
F-011-04 (Scripts)       ─────┘
```

**Notas:**
- Features 01-04 son independientes (pueden ejecutarse en paralelo)
- Feature 05 se recomienda ejecutar DESPUÉS de completar 01-04

---

## Integración con Otros Epics

### EP006: Testing and QA Comprehensive
**Relación:** EP011 es **prerequisito crítico** para EP006

**Razón:**
- EP006 requiere baseline limpia (0 tests fallidos)
- Migraciones de BD no deben interferir con testing
- Scripts de deployment listos para CI/CD
- Coverage ≥85% establecida

**Secuencia:**
```
EP011 (Deuda Técnica) → EP006 (Testing) → EP007 (Deployment)
```

### EP003: Educational Mechanics
**Relación:** F-011-03 completa implementación de EP003

**Beneficio:**
- Desbloquea 6 mecánicas educativas implementadas en EP003
- Frontend puede usar todos los tipos de ejercicio
- UX completa para estudiantes

### EP004: Gamification
**Relación:** F-011-02 normaliza sistema de rangos de EP004

**Beneficio:**
- Elimina inconsistencia en sistema de rangos Maya
- Backend/Frontend usan mismo estándar
- Previene bugs en producción

### EP007: Deployment
**Relación:** F-011-04 habilita scripts de deployment

**Beneficio:**
- Scripts funcionan correctamente para deployments
- Automatización de setup de desarrollo
- Onboarding facilitado

---

## Métricas de Éxito

### Indicadores Técnicos
- [ ] 0 tests fallidos en CI/CD
- [ ] 0 errores de tipos ENUM en logs
- [ ] 0 pérdida de datos en migración
- [ ] 100% scripts de deployment funcionando
- [ ] Coverage ≥85% mantenida

### Indicadores de Calidad
- [ ] CI/CD pipeline verde (100% builds exitosos)
- [ ] Suite de tests ejecuta en <8 minutos (backend + frontend)
- [ ] 0 regresiones detectadas post-correcciones
- [ ] Documentación actualizada y completa

### Indicadores de Tiempo
- [ ] Tiempo total de ejecución: ≤1.5 días
- [ ] Downtime por migraciones: <15 minutos
- [ ] Validación final: <30 minutos

---

## Rollback Plans

### F-011-01: Test Correction
**Plan:** Restaurar archivo original desde git history
```bash
git checkout HEAD~1 -- src/apps/student/pages/__tests__/LoginPage.test.tsx
```

### F-011-02: Database Migration
**Plan:** Restaurar desde backup completo
```bash
pg_restore -h HOST -U USER -d DB backup_pre_migration.dump
```

### F-011-03: Type Synchronization
**Plan:** Tipos agregados no pueden ser removidos fácilmente (PostgreSQL limitation). Asegurar que no hay datos usando tipos antes de intentar rollback.

### F-011-04: Script Fixes
**Plan:** Restaurar scripts desde backups
```bash
cp scripts/database/db-setup.sh.backup scripts/database/db-setup.sh
cp scripts/setup/dev-start.sh.backup scripts/setup/dev-start.sh
```

### F-011-05: Test Suite Validation
**Plan:** No requiere rollback (solo validación)

---

## Lecciones Aprendidas (Post-Implementación)

_Esta sección se actualizará después de completar el epic_

### ¿Qué Funcionó Bien?
- TBD

### ¿Qué Podría Mejorarse?
- TBD

### Recomendaciones para Futuro
- TBD

---

## Referencias

- [Epic README](./README.md)
- [Tablero Kanban](./tablero-kanban.md)
- [Historias de Usuario](./historias/)
- [Análisis GLIT→GAMILIT](/home/isem/workspace/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md)
- [Acciones Inmediatas](/home/isem/workspace/docs/projects/glit-analisys/ACCIONES-INMEDIATAS.md)

---

**Creado:** 2025-10-28
**Owner:** Tech Lead
**Última Actualización:** 2025-10-28
