# EP011: Deuda Técnica y Correcciones Críticas

## Información General

**Epic ID:** EP011
**Título:** Deuda Técnica y Correcciones Críticas
**Prioridad:** CRÍTICA (P0)
**Estado:** Not Started (0%)
**Duración:** 1.5 días (8 horas efectivas)
**Presupuesto:** $2,400 USD
**Fecha Creación:** 2025-10-28
**Origen:** Generado a partir de análisis técnico GLIT→GAMILIT

---

## Resumen Ejecutivo

Esta épica agrupa correcciones técnicas críticas identificadas durante el proceso de migración de GLIT a GAMILIT. Son tareas de alta prioridad que deben completarse antes del despliegue a producción para garantizar la estabilidad, consistencia y calidad del sistema.

El epic aborda cinco áreas críticas:
1. **Testing:** Corrección de tests fallidos
2. **Migraciones de Base de Datos:** Migración de ENUM legacy a estándares modernos
3. **Sincronización de Datos:** Alineación entre Frontend y Backend
4. **Scripts de Deployment:** Corrección de rutas y configuraciones
5. **Quality Assurance:** Ejecución de suite completa de tests

### Impacto de No Resolver

- **Riesgo de Deploy Fallido:** Tests fallidos bloquean CI/CD
- **Inconsistencia de Datos:** ENUMs incompatibles causan errores en producción
- **Fallos de Scripts:** Deployment manual propenso a errores
- **Cobertura de Tests Incompleta:** Bugs no detectados hasta producción

---

## Objetivos del Epic

### Objetivos Primarios

1. **Estabilizar Testing:** Corregir 100% de tests fallidos identificados
2. **Normalizar Base de Datos:** Migrar columnas legacy a ENUMs estándar
3. **Sincronizar Tipos:** Alinear tipos de ejercicios entre Frontend/Backend
4. **Validar Scripts:** Asegurar funcionamiento de scripts de deployment
5. **Garantizar Calidad:** Suite completa de tests pasando al 100%

### Objetivos Secundarios

- Establecer proceso de deuda técnica continua
- Documentar lecciones aprendidas
- Prevenir regresiones futuras mediante CI/CD gates

---

## KPIs (Key Performance Indicators)

### Indicadores de Calidad
- **Tests Pasando:** 100% (0 tests fallidos)
- **Cobertura de Tests:** ≥85% (sin degradación)
- **Build Success Rate:** 100% en CI/CD
- **Zero Critical Bugs:** 0 issues críticos en producción

### Indicadores de Base de Datos
- **Migración Exitosa:** 100% columnas migradas sin pérdida de datos
- **Consistencia de Datos:** 0 registros con tipos inválidos
- **Query Performance:** Sin degradación post-migración

### Indicadores de Scripts
- **Scripts Validados:** 100% scripts ejecutando correctamente
- **Deployment Success:** 100% despliegues automatizados exitosos

---

## Alcance del Epic

### User Stories Incluidas

| ID | Título | Estimación | Prioridad | Estado |
|----|--------|------------|-----------|--------|
| US-011-01 | Corregir Test LoginPage.test.tsx | 5 min | P0 | Pendiente |
| US-011-02 | Migración maya_rank ENUM | 4 horas | P0 | Pendiente |
| US-011-03 | Sincronizar Tipos de Ejercicios | 2 horas | P0 | Pendiente |
| US-011-04 | Corregir Scripts de Deployment | 1 hora | P1 | Pendiente |
| US-011-05 | Ejecutar Suite Completa de Tests | 30 min | P1 | Pendiente |
| **TOTAL** | | **~8 horas** | | **0% Complete** |

### Componentes Afectados

**Frontend:**
- Test: `LoginPage.test.tsx`
- Tipos: `exercise_type` en componentes de mecánicas educativas

**Backend:**
- Tablas: `gamification_system.user_ranks`, `educational_content.modules`
- ENUMs: `maya_rank`, `exercise_type`
- Scripts de migración

**DevOps:**
- Scripts: `db-setup.sh`, `dev-start.sh`
- Pipeline CI/CD

---

## Cronograma Detallado

### Día 1: Correcciones Críticas (6.5 horas)

**09:00 - 09:05 (5 min):** US-011-01 - Test LoginPage
- Cambiar texto esperado de "GLIT" a "GAMILIT"
- Ejecutar test para validar
- Commit y push

**09:05 - 13:05 (4 horas):** US-011-02 - Migración maya_rank
- Crear script de migración 003
- Ejecutar en staging
- Validar datos migrados
- Ejecutar script 002 (eliminar legacy ENUM)
- Verificar integridad de datos
- Backup pre-migración

**14:00 - 16:00 (2 horas):** US-011-03 - Tipos de Ejercicios
- Conectar a BD
- Agregar 6 tipos faltantes al ENUM `exercise_type`
- Validar que Frontend puede usar nuevos tipos
- Testing de componentes afectados

### Día 2: Scripts y Validación (1.5 horas)

**09:00 - 10:00 (1 hora):** US-011-04 - Scripts
- Corregir ruta en `db-setup.sh`
- Validar sintaxis con `bash -n`
- Ajustar `dev-start.sh` (eliminar contraseña hardcodeada)
- Testing de scripts en ambiente de desarrollo

**10:00 - 10:30 (30 min):** US-011-05 - Suite de Tests
- Ejecutar `npm test` en backend
- Ejecutar `npm test` en frontend
- Ejecutar `npm run build` en ambos
- Validar que todos los tests pasan
- Generar reporte de cobertura

---

## Equipo Asignado

### Senior Backend Developer
- **Responsabilidades:**
  - Migración de base de datos (US-011-02, US-011-03)
  - Validación de integridad de datos
  - Scripts de migración
- **Dedicación:** 75% (6 horas)

### Senior Frontend Developer
- **Responsabilidades:**
  - Corrección de tests (US-011-01)
  - Validación de tipos en componentes (US-011-03)
  - Testing de interfaces
- **Dedicación:** 25% (2 horas)

### DevOps Engineer
- **Responsabilidades:**
  - Corrección de scripts (US-011-04)
  - Ejecución de suite de tests (US-011-05)
  - CI/CD validation
- **Dedicación:** 20% (1.5 horas)

### QA Engineer (Soporte)
- **Responsabilidades:**
  - Validación de tests
  - Reporte de cobertura
  - Smoke testing post-correcciones
- **Dedicación:** 10% (45 minutos)

---

## Dependencias

### Dependencias de Entrada

**EPIC-002: Authentication (Completado)**
- Sistema de login funcional
- Tests existentes de LoginPage

**EPIC-003: Educational Mechanics (Completado)**
- Tipos de ejercicios definidos en Frontend
- Componentes de mecánicas educativas

**EPIC-004: Gamification (92% Completado)**
- Sistema de rangos Maya implementado
- Tablas de gamificación en uso

**EPIC-006: Testing (Not Started)**
- Esta épica debe completarse ANTES de EP006
- Proporciona base limpia para testing comprehensivo

**EPIC-007: Deployment (Paralelo)**
- Scripts de deployment activos
- CI/CD pipeline operacional

### Dependencias Técnicas

- Acceso a base de datos de staging (74.208.126.102)
- Permisos de escritura en repositorios
- Ambiente de desarrollo funcional
- Backups recientes de base de datos

### Bloqueadores Actuales

- **Tests fallidos bloquean CI/CD:** Debe resolverse US-011-01 primero
- **ENUM inconsistente causa errors:** US-011-02 es crítico para estabilidad
- **Scripts no funcionan:** US-011-04 bloquea deployment automatizado

---

## Riesgos y Mitigación

### Riesgo 1: Pérdida de Datos en Migración
**Probabilidad:** BAJA
**Impacto:** CRÍTICO
**Mitigación:**
- Backup completo de BD antes de migración
- Testing en staging primero
- Migración reversible con script de rollback
- Validación de conteo de registros pre/post migración

**Plan de Rollback:**
```sql
-- Restaurar desde backup
PGPASSWORD='***' pg_restore -h HOST -U USER -d DB backup_pre_migration.dump
```

### Riesgo 2: Downtime Durante Migración
**Probabilidad:** MEDIA
**Impacto:** ALTO
**Mitigación:**
- Ejecutar migración en ventana de mantenimiento
- Migración preparada y testeada previamente
- Tiempo estimado: <15 minutos
- Comunicación previa a stakeholders

### Riesgo 3: Tests Siguen Fallando Post-Corrección
**Probabilidad:** BAJA
**Impacto:** MEDIO
**Mitigación:**
- Tests unitarios locales antes de commit
- CI/CD ejecuta suite completa
- Revisión de código por par
- Rollback inmediato si fallan tests

### Riesgo 4: Scripts Incompatibles con Entorno
**Probabilidad:** BAJA
**Impacto:** MEDIO
**Mitigación:**
- Validación con `bash -n` (sintaxis)
- Testing en entorno de desarrollo
- Documentación de dependencias del sistema
- Versiones de herramientas documentadas

### Riesgo 5: Tipos de Ejercicio Causan Errores
**Probabilidad:** MEDIA
**Impacto:** MEDIO
**Mitigación:**
- Agregar tipos como `IF NOT EXISTS`
- Validación de Frontend contra tipos disponibles
- Testing de componentes con nuevos tipos
- Logging de errores de tipos no encontrados

---

## Presupuesto

### Breakdown de Costos

| Rol | Rate | Horas | Subtotal |
|-----|------|-------|----------|
| Senior Backend Developer | $80/hr | 6 hrs | $480 |
| Senior Frontend Developer | $75/hr | 2 hrs | $150 |
| DevOps Engineer | $70/hr | 1.5 hrs | $105 |
| QA Engineer | $60/hr | 0.75 hrs | $45 |
| **TOTAL** | | **10.25 hrs** | **$780** |

### Costos Adicionales

- Backup storage (temporal): $5
- Staging environment runtime: $15 (2 horas)
- **Total Adicional:** $20

### Presupuesto Total

**$800 USD** (con buffer de $200 para imprevistos)

---

## Criterios de Aceptación del Epic

### Criterios Técnicos

- [ ] 100% tests pasando en CI/CD
- [ ] 0 errores de tipos ENUM en logs
- [ ] Migración de maya_rank completada sin pérdida de datos
- [ ] 6 nuevos tipos de ejercicio disponibles en BD
- [ ] Scripts de deployment ejecutando correctamente
- [ ] Cobertura de tests ≥85% sin degradación
- [ ] Build de producción exitoso (frontend + backend)

### Criterios de Calidad

- [ ] Código revisado por al menos 1 par
- [ ] Documentación actualizada (migraciones, tipos)
- [ ] Commits con mensajes descriptivos
- [ ] Lecciones aprendidas documentadas

### Criterios de Deployment

- [ ] Staging environment validado
- [ ] Backup de BD pre-migración disponible
- [ ] Runbook de rollback documentado
- [ ] CI/CD pipeline ejecutando sin errores

---

## Entregables del Epic

### Código y Scripts

1. **Test Corregido**
   - `LoginPage.test.tsx` actualizado
   - Test pasando en CI/CD

2. **Scripts de Migración**
   - `migrations/003_migrate_columns_to_maya_rank.sql`
   - `migrations/002_remove_legacy_rango_maya_enum.sql` (ejecutado)
   - Validación de datos post-migración

3. **Scripts de Deployment**
   - `db-setup.sh` corregido
   - `dev-start.sh` corregido
   - Documentación de variables de entorno

4. **Tipos de Ejercicios**
   - 6 nuevos tipos agregados al ENUM
   - Documentación de tipos disponibles

### Documentación

1. **Reporte de Migración**
   - Antes/después de migración
   - Conteo de registros
   - Validaciones ejecutadas

2. **Checklist de Validación**
   - Tests ejecutados y resultados
   - Scripts validados
   - Build exitoso

3. **Lecciones Aprendidas**
   - Errores comunes identificados
   - Mejoras para prevenir regresiones
   - Proceso de deuda técnica

---

## Documentos Relacionados

- [Tablero Kanban](./tablero-kanban.md)
- [Features Detalladas](./features.md)
- [Historias de Usuario](./historias/)
- [Análisis Técnico GLIT→GAMILIT](/home/isem/workspace/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md)
- [Acciones Inmediatas](/home/isem/workspace/docs/projects/glit-analisys/ACCIONES-INMEDIATAS.md)

---

## Notas Adicionales

### Origen de las Acciones

Estas correcciones fueron identificadas durante el análisis exhaustivo de migración GLIT→GAMILIT realizado el 2025-10-28. El análisis detectó:

- **1 test fallido** que bloqueaba CI/CD
- **4 columnas con ENUM legacy** inconsistente con backend
- **6 tipos de ejercicio** no sincronizados entre Frontend/Backend
- **2 scripts con errores** que impedían deployment automatizado

### Importancia para EP006 (Testing)

Este epic es **prerequisito crítico** para EP006 (Testing and QA Comprehensive). Sin completar estas correcciones:

- EP006 comenzaría con tests fallidos (baseline incorrecta)
- Migraciones de BD podrían interferir con testing
- Scripts de deployment no estarían listos para CI/CD

### Prevención de Regresiones Futuras

Post-implementación, establecer:

1. **Pre-commit hooks:** Ejecutar tests antes de commit
2. **CI/CD gates:** Bloquear merge si tests fallan
3. **Database linting:** Validar consistencia de ENUMs
4. **Script validation:** Automated testing de scripts deployment
5. **Technical Debt Log:** Registro continuo de deuda técnica

---

## Aprobación y Sign-off

- **Creado:** 2025-10-28
- **Epic Owner:** Senior Backend Developer
- **Aprobado Por:** Tech Lead, Product Owner
- **Prioridad Aprobada:** P0 (Crítica - Pre-Deploy)
- **Última Actualización:** 2025-10-28

---

**Estado:** LISTO PARA EJECUCIÓN
**Fecha de Inicio Propuesta:** Inmediata (siguiente sprint)
**Fecha de Completitud Objetivo:** 1.5 días desde inicio
