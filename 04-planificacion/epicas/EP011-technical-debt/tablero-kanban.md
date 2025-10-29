# EP011: Deuda Técnica - Tablero Kanban

**Epic ID:** EP011
**Título:** Deuda Técnica y Correcciones Críticas
**Estado Global:** Not Started (0%)
**Última Actualización:** 2025-10-28

---

## Resumen Ejecutivo

| Métrica | Valor |
|---------|-------|
| **Story Points Totales** | ~8 horas (no estimado en SP tradicionales) |
| **User Stories** | 5 |
| **Completadas** | 0 |
| **En Progreso** | 0 |
| **Pendientes** | 5 |
| **Bloqueadas** | 0 |
| **Prioridad** | P0 - Crítica |

---

## 📋 Backlog

### Histórico
- Ninguna historia en backlog
- Todas las historias creadas están en estado "To Do"

---

## 📝 To Do (5 historias)

### 🔴 US-011-01: Corregir Test LoginPage.test.tsx
- **Prioridad:** P0 - Crítica
- **Estimación:** 5 minutos
- **Complejidad:** Trivial
- **Asignado:** Frontend Developer
- **Bloqueadores:** Ninguno
- **Descripción:** Cambiar texto esperado de "GLIT" a "GAMILIT"
- **Criterios:** Test pasa, CI/CD desbloqueado
- **Dependencias:** Ninguna

---

### 🔴 US-011-02: Migración maya_rank ENUM
- **Prioridad:** P0 - Crítica
- **Estimación:** 4 horas
- **Complejidad:** Alta
- **Asignado:** Senior Database Administrator
- **Bloqueadores:** Ninguno
- **Descripción:** Migrar 4 columnas de rango_maya (minúsculas) a maya_rank (MAYÚSCULAS)
- **Criterios:**
  - Script de migración 003 ejecutado
  - 4 columnas migradas sin pérdida de datos
  - ENUM legacy eliminado
  - 0 type errors en logs
- **Dependencias:** Ninguna
- **Riesgo:** Alto (manipulación de datos)
- **Backup Required:** Sí

---

### 🔴 US-011-03: Sincronizar Tipos de Ejercicios
- **Prioridad:** P0 - Crítica
- **Estimación:** 2 horas
- **Complejidad:** Media
- **Asignado:** Backend Developer
- **Bloqueadores:** Ninguno
- **Descripción:** Agregar 6 tipos de ejercicios faltantes al ENUM exercise_type
- **Criterios:**
  - 6 tipos nuevos agregados
  - Total de 33 tipos en BD
  - Frontend puede usar todos los tipos
  - 0 type errors
- **Dependencias:** Ninguna
- **Tipos a Agregar:**
  - email_formal
  - chat_literario
  - ensayo_argumentativo
  - resena_critica
  - comic_digital
  - video_carta

---

### 🟡 US-011-04: Corregir Scripts de Deployment
- **Prioridad:** P1 - Alta
- **Estimación:** 1 hora
- **Complejidad:** Baja-Media
- **Asignado:** DevOps Engineer
- **Bloqueadores:** Ninguno
- **Descripción:** Corregir 2 scripts con issues identificados
- **Criterios:**
  - db-setup.sh con ruta DDL corregida
  - dev-start.sh sin contraseña hardcodeada
  - Sintaxis bash validada
  - Scripts funcionando en dev
- **Scripts Afectados:**
  - `/scripts/database/db-setup.sh` (línea 26)
  - `/scripts/setup/dev-start.sh` (línea 87)
- **Dependencias:** Ninguna

---

### 🟡 US-011-05: Ejecutar Suite Completa de Tests
- **Prioridad:** P1 - Alta
- **Estimación:** 30 minutos
- **Complejidad:** Baja
- **Asignado:** QA Engineer
- **Bloqueadores:** Ninguno (pero mejor ejecutar después de US-011-01 a 04)
- **Descripción:** Ejecutar y validar suite completa de tests y builds
- **Criterios:**
  - 100% tests backend pasando
  - 100% tests frontend pasando
  - Build backend exitoso
  - Build frontend exitoso
  - Coverage ≥85%
- **Dependencias:** Recomendado después de US-011-01 a 04

---

## 🚧 In Progress (0 historias)

_Ninguna historia en progreso actualmente_

---

## 👀 Review (0 historias)

_Ninguna historia en review_

---

## ✅ Done (0 historias)

_Ninguna historia completada aún_

---

## 🚫 Blocked (0 historias)

_Ninguna historia bloqueada_

---

## Métricas de Progreso

### Velocity
- **Sprint Actual:** N/A (no iniciado)
- **Velocity Estimado:** ~8 horas en 1.5 días

### Burndown
```
Día 0: ████████ 8 horas (100%)
Día 1: ████░░░░ 3.5 horas (44%) - Después de US-011-01, 02, 03
Día 2: ░░░░░░░░ 0 horas (0%) - Después de US-011-04, 05
```

### Story Points por Estado
```
To Do:        5 historias (100%)
In Progress:  0 historias (0%)
Review:       0 historias (0%)
Done:         0 historias (0%)
Blocked:      0 historias (0%)
```

---

## Dependencias entre Historias

```
┌─────────────────────────────────────────┐
│  Inicio del Epic                        │
└─────────────┬───────────────────────────┘
              │
    ┌─────────┴─────────┬────────────┬────────────┬────────────┐
    │                   │            │            │            │
    v                   v            v            v            v
┌───────┐        ┌───────┐    ┌───────┐    ┌───────┐    ┌───────┐
│US-011 │        │US-011 │    │US-011 │    │US-011 │    │US-011 │
│  -01  │        │  -02  │    │  -03  │    │  -04  │    │  -05  │
│  5min │        │ 4hrs  │    │ 2hrs  │    │ 1hr   │    │ 30min │
└───┬───┘        └───┬───┘    └───┬───┘    └───┬───┘    └───┬───┘
    │                │            │            │            │
    └────────────────┴────────────┴────────────┴────────────┘
                                  │
                                  v
                          ┌───────────────┐
                          │  Epic         │
                          │  Completado   │
                          └───────────────┘
```

**Notas:**
- US-011-01 a 04 son **independientes** y pueden ejecutarse en paralelo
- US-011-05 se recomienda ejecutar **después** de completar 01-04 para validar todo

---

## Riesgos y Issues

### Riesgos Activos

#### 🔴 R1: Pérdida de Datos en Migración (US-011-02)
- **Probabilidad:** BAJA
- **Impacto:** CRÍTICO
- **Mitigación:** Backup completo antes de migración
- **Owner:** Database Administrator

#### 🟡 R2: Downtime Durante Migración (US-011-02)
- **Probabilidad:** MEDIA
- **Impacto:** ALTO
- **Mitigación:** Ejecutar en ventana de mantenimiento, migración <15 min
- **Owner:** DevOps Engineer

#### 🟢 R3: Tests Siguen Fallando Post-Corrección (US-011-01)
- **Probabilidad:** BAJA
- **Impacto:** BAJO
- **Mitigación:** Validación local antes de commit
- **Owner:** Frontend Developer

---

## Comunicación y Handoffs

### Handoff 1: US-011-02 → US-011-05
**De:** Database Administrator
**Para:** QA Engineer
**Trigger:** Migración completada
**Artefactos:**
- Reporte de migración con conteos pre/post
- Logs de ejecución
- Validación de integridad de datos

### Handoff 2: US-011-01, 03, 04 → US-011-05
**De:** Frontend Dev, Backend Dev, DevOps
**Para:** QA Engineer
**Trigger:** Todas las correcciones completadas
**Artefactos:**
- Commits con correcciones
- Validación individual de cada US
- Confirmación de que cambios están en rama principal

---

## Definición de Done (Epic Level)

- [ ] US-011-01: LoginPage test pasando
- [ ] US-011-02: Migración maya_rank completada sin pérdida de datos
- [ ] US-011-03: 6 tipos de ejercicio agregados (total 33)
- [ ] US-011-04: Scripts corregidos y funcionando
- [ ] US-011-05: Suite completa de tests pasando (100%)
- [ ] Coverage ≥85% mantenida
- [ ] 0 tests fallidos
- [ ] 0 errores de build
- [ ] 0 type errors en logs (24 horas post-deploy)
- [ ] CI/CD pipeline verde
- [ ] Documentación actualizada
- [ ] Rollback plans documentados

---

## Próximos Pasos

### Inmediato (Hoy)
1. Asignar recursos a cada historia
2. Crear backup de base de datos (para US-011-02)
3. Iniciar con US-011-01 (5 minutos - quick win)

### Día 1
1. Completar US-011-01, 02, 03 (paralelo posible)
2. Validar cada historia individualmente
3. Monitorear logs post-migración

### Día 2
1. Completar US-011-04
2. Ejecutar US-011-05 (validación final)
3. Generar reporte de completitud
4. Preparar para EP006 (Testing)

---

## Notas

### Origen
Estas historias fueron generadas a partir del análisis técnico GLIT→GAMILIT realizado el 2025-10-28. Ver:
- [Análisis Completo](/home/isem/workspace/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md)
- [Acciones Inmediatas](/home/isem/workspace/docs/projects/glit-analisys/ACCIONES-INMEDIATAS.md)

### Prerequisito para EP006
Este epic debe completarse **ANTES** de iniciar EP006 (Testing and QA Comprehensive) para establecer una baseline limpia.

---

**Última Actualización:** 2025-10-28
**Próxima Revisión:** Diaria durante ejecución
**Owner:** Tech Lead
