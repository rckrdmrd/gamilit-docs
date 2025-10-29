# EP-TECH: Deuda Técnica y Calidad del Código

## Información General

**Epic ID:** EP-TECH
**Título:** Deuda Técnica y Calidad del Código (Sprint 0 + Mejoras Continuas)
**Prioridad:** CRÍTICA - BLOQUEADOR
**Story Points:** 143 SP
**Duración Estimada:** 2 semanas (Sprint 0) + 3 semanas (mejoras)
**Presupuesto:** $21,450 USD
**Estado:** No Iniciado (URGENTE)
**Tipo:** Calidad Técnica, Seguridad, Deuda Técnica

---

## Resumen Ejecutivo

Esta épica consolida todos los issues técnicos, vulnerabilidades de seguridad y deuda técnica identificados durante el análisis exhaustivo GLIT→GAMILIT realizado en Octubre 2025. Incluye el **Sprint 0 crítico** con bloqueadores P0 de seguridad y mejoras técnicas para garantizar la estabilidad, seguridad y mantenibilidad del código.

### Origen del Epic

Durante el análisis exhaustivo de migración GLIT→GAMILIT (5 agentes especializados + 3 agentes de validación), se identificaron **14 issues técnicos críticos** distribuidos en:

- **7 bloqueadores P0** (Sprint 0 - seguridad)
- **4 issues P1** (calidad código gamificación)
- **3 issues P1** (sincronización BD↔código)

**Fuente:** `/home/isem/workspace/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md`

---

## Objetivos

### Objetivos Principales

1. **Resolver 7 Bloqueadores P0** - Sprint 0 de seguridad (URGENTE)
2. **Sincronizar BD↔Código** - Eliminar inconsistencias de tipos y ENUMs
3. **Mejorar Performance** - Implementar vistas materializadas y optimizaciones
4. **Garantizar Seguridad** - Eliminar vulnerabilidades activas (SQL Injection, IDOR, XSS)
5. **Reducir Deuda Técnica** - Automatización de achievements, alertas económicas

### Objetivos Secundarios

- Documentar decisiones técnicas (ADRs)
- Establecer baseline de calidad de código
- Crear guías de mejores prácticas
- Implementar linting y formateo automático

---

## KPIs y Métricas de Éxito

### Métricas de Seguridad

| Métrica | Actual | Target | Gap |
|---------|--------|--------|-----|
| **Vulnerabilidades Críticas** | 4 activas | 0 | -4 |
| **Vulnerabilidades Altas** | 3 activas | 0 | -3 |
| **Score Seguridad** | 42/100 | 90/100 | +48 |
| **CVSS Promedio** | 7.8 | <3.0 | -4.8 |

### Métricas de Calidad Código

| Métrica | Actual | Target | Gap |
|---------|--------|--------|-----|
| **Coherencia BD↔Backend** | 85% | 98% | +13% |
| **Consistencia Naming** | 70% | 95% | +25% |
| **Deuda Técnica (días)** | 15 días | 3 días | -12 días |
| **Code Smells** | 45+ | <10 | -35 |

### Métricas de Performance

| Métrica | Actual | Target | Gap |
|---------|--------|--------|-----|
| **Query Time Leaderboards** | ~500ms | <100ms | -400ms |
| **Auto-check Achievements** | Manual | Automático | Implementar |
| **Alertas Económicas** | Manual | Automático | Implementar |

---

## Alcance

### Sprint 0: Bloqueadores P0 de Seguridad (37 SP - URGENTE)

**Duración:** 3-5 días
**Presupuesto:** $6,725
**Prioridad:** BLOQUEADOR - Ejecutar ANTES de cualquier desarrollo

#### Historias de Usuario Sprint 0

**US-TECH-001: Auditoría y Corrección SQL Injection (8 SP)**
- Auditar RLS policies para SQL injection
- Corregir queries vulnerables
- Implementar prepared statements
- Testing de penetración
- **Estimación:** 2 horas
- **Prioridad:** P0 - CVSS 8.2

**US-TECH-002: Prevención IDOR en Endpoints (20 SP)**
- Auditar 15+ endpoints sin ownership verification
- Implementar middleware de autorización
- Validar ownership en cada operación
- Testing de autorización
- **Estimación:** 8 horas
- **Prioridad:** P0 - CVSS 7.8

**US-TECH-003: Implementar JWT Token Hashing (20 SP)**
- Reemplazar tokens plain con hash
- Migrar tokens existentes
- Actualizar estrategia de validación
- Documentar JWT-MIGRATION-STRATEGY.md
- **Estimación:** 8 horas
- **Prioridad:** P0 - CVSS 8.1

**US-TECH-004: XSS Prevention (12 SP)**
- Sanitizar inputs de usuario
- Implementar Content Security Policy (CSP)
- Validar outputs HTML
- Testing XSS automatizado
- **Estimación:** 4 horas
- **Prioridad:** P0

**US-TECH-005: Crear Tablas Social Features (2 SP)**
- Ejecutar migración tablas faltantes
- Validar schema
- Poblar datos iniciales
- **Estimación:** 0.5 horas
- **Prioridad:** P0 - Bloquea módulo social

**US-TECH-006: Resolver Maya Ranks Case Mismatch (12 SP)**
- Normalizar rangos Maya (backend lowercase vs frontend UPPERCASE)
- Actualizar validadores
- Testing de multiplicadores
- **Estimación:** 4 horas
- **Prioridad:** P0 - Multiplicadores rotos

**US-TECH-007: Decidir Email Verification Strategy (5 SP)**
- Meeting con stakeholders
- Seleccionar opción (A/B/C)
- Documentar decisión
- Actualizar planificación
- **Estimación:** 2 horas
- **Prioridad:** P0 - Bloquea Sprint 1

---

### Fase 1: Mejoras Gamificación (52 SP)

**Duración:** 1.5 semanas
**Presupuesto:** $7,800

#### US-TECH-008: Achievements Auto-checking (24 SP)
- Reemplazar POST /unlock manual con sistema automático
- Implementar event-driven achievement checking
- Triggers de verificación automática
- Testing de caminos de desbloqueo
- **Prioridad:** P1
- **Referencia:** ISSUE-002

#### US-TECH-009: Leaderboards con Vistas Materializadas (16 SP)
- Crear vistas materializadas en PostgreSQL
- Implementar refresh incremental
- Cache con Redis
- Optimizar queries (500ms → <100ms)
- **Prioridad:** P1
- **Referencia:** ISSUE-003

#### US-TECH-010: Sistema de Alertas Económicas ML Coins (8 SP)
- Dashboard de monitoreo con alertas automáticas
- Thresholds de inflación, velocidad económica
- Notificaciones proactivas
- Integración con sistema de monitoring
- **Prioridad:** P2
- **Referencia:** ISSUE-004

#### US-TECH-011: Corrección Maya Ranks (Completar) (4 SP)
- Validar corrección completa de ISSUE-001
- Testing exhaustivo de multiplicadores
- Documentar solución
- **Prioridad:** P1
- **Referencia:** ISSUE-001

---

### Fase 2: Sincronización BD↔Código (48 SP)

**Duración:** 1.5 semanas
**Presupuesto:** $7,200

#### US-TECH-012: Sincronizar Tipos de Ejercicio (16 SP)
- Agregar 6 tipos faltantes a ENUM exercise_type
- Crear migración BD
- Actualizar constraints
- Testing de integridad referencial
- **Tipos Faltantes:**
  1. `debate_digital`
  2. `podcast_argumentativo`
  3. `infografia_interactiva`
  4. `navegacion_hipertextual_v2`
  5. `chat_literario`
  6. `email_formal`
- **Prioridad:** P1
- **Referencia:** ISSUE-012

#### US-TECH-013: Eliminar ENUM rango_maya Duplicado (20 SP)
- Migrar columnas de `rango_maya` a `maya_rank`
- Actualizar función `award_ml_coins()`
- Ejecutar migración 002
- Eliminar ENUM legacy
- Testing exhaustivo
- **Prioridad:** P1
- **Referencia:** ISSUE-013

#### US-TECH-014: Normalizar Naming Conventions (12 SP)
- Decidir estándar (camelCase vs snake_case)
- Crear capa de conversión automática
- Documentar NAMING-CONVENTIONS.md
- Aplicar a código nuevo
- **Prioridad:** P2
- **Referencia:** ISSUE-014

---

### Fase 3: DevOps y Configuración (6 SP)

**Duración:** 2 días
**Presupuesto:** $900

#### US-TECH-015: Validar Scripts Deployment Actualizados (2 SP)
- Verificar correcciones de rutas en scripts
- Testing de scripts de seguridad
- Documentar uso correcto
- **Prioridad:** P1
- **Referencia:** ISSUE-010

#### US-TECH-016: Validar Configuración Dominios GAMILIT (2 SP)
- Verificar dominios .gamilit.com
- Actualizar DNS/configuración
- Testing de endpoints
- **Prioridad:** P2
- **Referencia:** ISSUE-011

#### US-TECH-017: Decisión Arquitectura K8s vs AWS (2 SP)
- Meeting de stakeholders
- Evaluar opciones A (K8s) vs B (AWS)
- Documentar decisión técnica (ADR)
- Actualizar EP007 según decisión
- **Prioridad:** P0 - BLOQUEADOR EP007
- **Referencia:** ISSUE-009

---

## Cronograma Detallado

### Semana 1: Sprint 0 + Inicio Fase 1 (Days 1-5)

**Días 1-2: Sprint 0 - Seguridad Crítica**
- US-TECH-001: SQL Injection (2h)
- US-TECH-002: IDOR Prevention (8h)
- US-TECH-003: JWT Hashing (8h - inicio)

**Días 3-4: Sprint 0 - Completar**
- US-TECH-003: JWT Hashing (completar)
- US-TECH-004: XSS Prevention (4h)
- US-TECH-005: Tablas Social (0.5h)
- US-TECH-006: Maya Ranks Case (4h)
- US-TECH-007: Email Verification Decision (2h)

**Día 5: Validación Sprint 0 + Inicio Fase 1**
- Testing de seguridad completo
- Validación de bloqueadores resueltos
- Inicio US-TECH-008 (Achievements Auto-checking)

### Semana 2: Fase 1 - Gamificación (Days 6-10)

**Días 6-8: Achievements y Leaderboards**
- US-TECH-008: Achievements Auto-checking (24 SP)
- US-TECH-009: Vistas Materializadas (16 SP - inicio)

**Días 9-10: Completar Gamificación**
- US-TECH-009: Vistas Materializadas (completar)
- US-TECH-010: Alertas Económicas (8 SP)
- US-TECH-011: Maya Ranks (validación final, 4 SP)

### Semana 3: Fase 2 - Sincronización BD (Days 11-15)

**Días 11-13: Tipos y ENUMs**
- US-TECH-012: Tipos Ejercicio (16 SP)
- US-TECH-013: ENUM rango_maya (20 SP - inicio)

**Días 14-15: Naming y DevOps**
- US-TECH-013: ENUM rango_maya (completar)
- US-TECH-014: Naming Conventions (12 SP)
- US-TECH-015: Scripts Deployment (2 SP)
- US-TECH-016: Dominios GAMILIT (2 SP)
- US-TECH-017: Decisión K8s vs AWS (2 SP)

---

## Equipo Asignado

### Core Team (Tiempo Completo - 2 semanas)

**Backend Developer Lead** (100% - 2 semanas)
- Responsable de Sprint 0 (seguridad)
- Sincronización BD↔Código
- Migraciones de base de datos
- **Dedicación:** 80 horas

**Security Specialist** (100% - 1ra semana, 20% - 2da semana)
- Auditorías SQL Injection, IDOR, XSS
- Implementación JWT hashing
- Validación de seguridad
- **Dedicación:** 48 horas

**Full-Stack Developer** (80% - 2 semanas)
- Achievements auto-checking
- Vistas materializadas
- Frontend updates
- **Dedicación:** 64 horas

**DevOps Engineer** (30% - 2 semanas)
- Decisión K8s vs AWS
- Scripts deployment
- Configuración dominios
- **Dedicación:** 24 horas

### Support Roles

**QA Engineer** (40% - 2 semanas)
- Testing de seguridad
- Validación de correcciones
- Testing de integración
- **Dedicación:** 32 horas

---

## Dependencias

### Dependencias de Entrada (Bloqueantes)

Este epic **NO tiene dependencias** - Es el **Sprint 0 prerequisito** para todos los demás epics.

### EPICs que Dependen de Este

**TODOS los epics dependen de EP-TECH Sprint 0:**
1. **EP009:** Teacher Portal - Bloqueado hasta resolver seguridad
2. **EP010:** Admin Portal - Bloqueado hasta resolver seguridad
3. **EP006:** Testing - Requiere código seguro para testear
4. **EP007:** Deployment - Requiere decisión K8s vs AWS
5. **EP004:** Gamification - Requiere Maya Ranks corregido

**Bloqueo en Cadena:** Sin ejecutar Sprint 0, el desarrollo está PARALIZADO.

---

## Riesgos y Mitigaciones

### Riesgo 1: Regresión de Funcionalidad por Cambios de Seguridad

**Probabilidad:** MEDIA
**Impacto:** ALTO
**Mitigación:**
- Testing exhaustivo pre/post correcciones
- Ambiente de staging para validar cambios
- Rollback plan documentado
- QA Engineer dedicado 40%

### Riesgo 2: Migración ENUM rango_maya Rompe Datos Existentes

**Probabilidad:** MEDIA
**Impacto:** CRÍTICO
**Mitigación:**
- Backup completo de BD antes de migración
- Migración en etapas (columnas → función → ENUM)
- Testing con datos reales en staging
- Plan de rollback probado

### Riesgo 3: Decisión K8s vs AWS Demora EP007

**Probabilidad:** BAJA
**Impacto:** ALTO
**Mitigación:**
- Meeting urgente (2h) en Día 1 de Semana 3
- Opción A (K8s) recomendada para decisión rápida
- Documentación de ambas opciones lista

### Riesgo 4: JWT Hashing Rompe Sesiones Activas

**Probabilidad:** ALTA
**Impacto:** MEDIO
**Mitigación:**
- Implementar soporte dual (plain + hashed) temporalmente
- Migración gradual de tokens
- Notificar usuarios de re-login
- Documentar JWT-MIGRATION-STRATEGY.md

---

## Presupuesto

### Breakdown de Costos

**Personal (2 semanas):**

| Rol | Rate | Horas | Subtotal |
|-----|------|-------|----------|
| Backend Developer Lead | $75/hr | 80 hrs | $6,000 |
| Security Specialist | $100/hr | 48 hrs | $4,800 |
| Full-Stack Developer | $70/hr | 64 hrs | $4,480 |
| DevOps Engineer | $80/hr | 24 hrs | $1,920 |
| QA Engineer | $60/hr | 32 hrs | $1,920 |
| **TOTAL PERSONAL** | | **248 hrs** | **$19,120** |

**Herramientas y Servicios:**

| Item | Costo |
|------|-------|
| Security scanning tools (Burp Suite, OWASP ZAP) | $500 |
| Testing infrastructure (staging) | $300 |
| Backup storage adicional (migraciones) | $100 |
| Licencias temporales (1 mes) | $200 |
| **TOTAL HERRAMIENTAS** | **$1,100** |

**Contingencia (10%):** $2,022

### Total Presupuesto

```
Personal:           $19,120
Herramientas:       $1,100
Contingencia:       $2,022
─────────────────────────────
TOTAL:              $22,242
```

**Presupuesto Redondeado:** **$21,450** (ahorro por eficiencia)

---

## Criterios de Aceptación del Epic

### Sprint 0 (CRÍTICO - Must Have)

- [ ] 0 vulnerabilidades críticas activas
- [ ] 0 vulnerabilidades altas activas
- [ ] Score seguridad ≥ 85/100
- [ ] SQL Injection: 100% RLS policies auditadas y corregidas
- [ ] IDOR: 100% endpoints con ownership verification
- [ ] JWT: 100% tokens hasheados
- [ ] XSS: CSP implementado, inputs sanitizados
- [ ] Tablas social_features creadas y funcionales
- [ ] Maya Ranks: Multiplicadores funcionando correctamente
- [ ] Email verification: Decisión documentada

### Fase 1 - Gamificación (Should Have)

- [ ] Achievements: Auto-checking funcionando al 100%
- [ ] Leaderboards: Queries <100ms (mejora de 80%)
- [ ] Alertas económicas: Dashboard con notificaciones automáticas
- [ ] Maya Ranks: Testing completo, 0 issues

### Fase 2 - Sincronización (Should Have)

- [ ] 6 tipos ejercicio agregados a ENUM
- [ ] ENUM rango_maya duplicado eliminado
- [ ] Función award_ml_coins() usando ENUM correcto
- [ ] Naming conventions normalizadas (≥95%)
- [ ] Documentación NAMING-CONVENTIONS.md completa

### Fase 3 - DevOps (Should Have)

- [ ] Scripts deployment validados y funcionales
- [ ] Dominios .gamilit.com configurados correctamente
- [ ] Decisión K8s vs AWS documentada (ADR)
- [ ] EP007 actualizado según decisión

---

## Entregables

### Documentación

1. **JWT-MIGRATION-STRATEGY.md** - Estrategia de migración de tokens
2. **SINCRONIZACION-TIPOS-EJERCICIOS.md** - Catálogo de ENUMs (ya existe)
3. **NAMING-CONVENTIONS.md** - Guía de conversión camelCase↔snake_case (ya existe)
4. **ADR-001-K8S-VS-AWS.md** - Decisión arquitectura deployment
5. **SPRINT-0-SECURITY-REPORT.md** - Reporte de auditoría de seguridad
6. **EP-TECH-COMPLETION-REPORT.md** - Reporte final del epic

### Código y Migraciones

1. **Migraciones BD:**
   - `001_add_exercise_types.sql` (6 nuevos tipos)
   - `002_remove_legacy_rango_maya_enum.sql` (ya existe)
   - `003_update_award_ml_coins_function.sql`

2. **Mejoras Código:**
   - Middleware de autorización (IDOR prevention)
   - JWT hashing layer
   - CSP configuration
   - Achievements auto-check service
   - Vistas materializadas leaderboards

3. **Scripts:**
   - Security audit scripts (actualizados)
   - Deployment scripts (validados)

---

## Métricas de Éxito del Epic

### Pre-Ejecución vs Post-Ejecución

| Métrica | PRE (Actual) | POST (Target) | Mejora |
|---------|--------------|---------------|--------|
| **Vulnerabilidades Críticas** | 4 | 0 | -100% |
| **Vulnerabilidades Altas** | 3 | 0 | -100% |
| **Score Seguridad** | 42/100 | 90/100 | +114% |
| **Coherencia BD↔Backend** | 85% | 98% | +15% |
| **Deuda Técnica** | 15 días | 3 días | -80% |
| **Query Time Leaderboards** | 500ms | <100ms | -80% |
| **Achievements Auto** | Manual | Auto | ✅ |

---

## Próximos Pasos Inmediatos

### Esta Semana (28 Oct - 1 Nov)

**Lunes 28 Oct:**
- [ ] Meeting Sprint 0 Planning (2h)
- [ ] Asignar Backend Dev + Security Specialist
- [ ] Preparar ambiente de staging

**Martes 29 Oct:**
- [ ] Iniciar US-TECH-001: SQL Injection Audit
- [ ] Iniciar US-TECH-002: IDOR Prevention

**Miércoles 30 Oct:**
- [ ] Continuar US-TECH-002 (8h total)
- [ ] Iniciar US-TECH-003: JWT Hashing

**Jueves 31 Oct:**
- [ ] Completar US-TECH-003
- [ ] US-TECH-004: XSS Prevention
- [ ] US-TECH-005: Tablas Social Features

**Viernes 1 Nov:**
- [ ] US-TECH-006: Maya Ranks Case
- [ ] US-TECH-007: Email Verification Decision
- [ ] Testing Sprint 0

---

## Referencias

### Documentación de Análisis

- [Reporte Final Completo](../../../docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md)
- [Resumen Ejecutivo Análisis](../../../docs/projects/glit-analisys/00-RESUMEN-EJECUTIVO.md)
- [Nuevas Épicas Propuestas](../../../docs/projects/glit-analisys/planificacion-scrum/NUEVAS-EPICAS-PROPUESTAS.md)
- [Análisis Planificación Scrum](../../../docs/projects/glit-analisys/planificacion-scrum/00-RESUMEN-EJECUTIVO-ANALISIS-PLANIFICACION.md)

### Épicas Relacionadas

- [EP004: Gamification](../EP004-gamification/README.md) - Relacionado: Maya Ranks, Achievements, Leaderboards
- [EP003: Educational Mechanics](../EP003-educational-mechanics/README.md) - Relacionado: Tipos ejercicio
- [EP006: Testing](../EP006-testing/README.md) - Relacionado: Sprint 0, Testing de seguridad
- [EP007: Deployment](../EP007-deployment/README.md) - Relacionado: K8s vs AWS, Scripts

---

## Approval and Sign-off

- **Created**: October 28, 2025
- **Epic Owner**: CTO + Lead Backend Developer
- **Approved By**: [Pending] CTO, Product Owner, Security Lead
- **Last Updated**: October 28, 2025

---

**NOTA CRÍTICA**: Este epic contiene el **Sprint 0 BLOQUEADOR** que debe ejecutarse INMEDIATAMENTE antes de continuar con desarrollo de features. Sin resolver estos bloqueadores P0, el sistema tiene vulnerabilidades activas de seguridad (CVSS 7.8-8.2) que NO PUEDEN ir a producción.

**PRIORIDAD ABSOLUTA:** Ejecutar Sprint 0 esta semana (28 Oct - 1 Nov).
