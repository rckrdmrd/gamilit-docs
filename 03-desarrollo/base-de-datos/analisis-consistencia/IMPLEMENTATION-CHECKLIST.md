# CHECKLIST DE IMPLEMENTACIÓN - CONSISTENCIA DDL-BACKEND

**Fecha inicio:** 2025-10-28
**Última actualización:** 2025-10-28
**Status general:** 0% (0/21 completadas)

---

## 🔴 SPRINT 1: CRÍTICO (Semana 1-2)

**Objetivo:** Resolver problemas de seguridad y funcionalidad básica
**Esfuerzo total:** 13-17 horas
**Deadline:** 2025-11-11

### RLS Context Implementation

- [ ] **RLS-001: Implementar SET context en auth middleware**
  - **Archivo:** `/src/middleware/auth.middleware.ts`
  - **Descripción:** Agregar `SET LOCAL app.current_user_id` después de autenticar
  - **Esfuerzo:** 2-3 horas
  - **Prioridad:** CRÍTICA
  - **Impacto:** 28 policies RLS en 15 tablas
  - **Asignado a:** _____________
  - **Notas técnicas:**
    ```typescript
    const client = await pool.connect();
    await client.query(`SET LOCAL app.current_user_id = $1`, [payload.sub]);
    req.dbClient = client;
    ```
  - **Tests requeridos:**
    - [ ] Test: Usuario solo puede ver sus propios stats
    - [ ] Test: RLS policy funciona en profiles
    - [ ] Test: Context persiste durante request
  - **Fecha completado:** __________

- [ ] **RLS-002: Crear middleware de cleanup**
  - **Archivo:** `/src/middleware/rls-context.middleware.ts` (nuevo)
  - **Descripción:** Liberar conexión DB al final del request
  - **Esfuerzo:** 1-2 horas
  - **Prioridad:** CRÍTICA
  - **Depende de:** RLS-001
  - **Asignado a:** _____________
  - **Tests requeridos:**
    - [ ] Test: Cliente se libera correctamente
    - [ ] Test: No hay memory leaks
    - [ ] Test: Funciona con errores en request
  - **Fecha completado:** __________

### Fix Referencias Obsoletas

- [ ] **ENUM-001: Actualizar modules.repository.ts**
  - **Archivo:** `/src/modules/educational/modules.repository.ts`
  - **Descripción:** Cambiar `rango_maya_*` por `maya_rank_*`
  - **Líneas:** 45, 46, 104, 105, 208, 209, 224, 225, 367, 372, 387, 395, 399
  - **Esfuerzo:** 30 minutos
  - **Prioridad:** CRÍTICA
  - **Asignado a:** _____________
  - **Cambios específicos:**
    ```typescript
    // Antes
    m.rango_maya_required as "rangoMayaRequired"
    m.rango_maya_granted as "rangoMayaGranted"

    // Después
    m.maya_rank_required as "mayaRankRequired"
    m.maya_rank_granted as "mayaRankGranted"
    ```
  - **Tests requeridos:**
    - [ ] Test: Query de módulos retorna datos correctos
    - [ ] Test: Filtro por rank funciona
    - [ ] Test: Tipos coinciden con interface
  - **Fecha completado:** __________

### Types - Progress Tracking

- [ ] **TYPE-001: Interfaces para progress_tracking schema**
  - **Archivo:** `/src/shared/types/database.types.ts` (nuevo)
  - **Descripción:** Crear interfaces para 4 tablas
  - **Esfuerzo:** 3-4 horas
  - **Prioridad:** ALTA
  - **Asignado a:** _____________
  - **Interfaces a crear:**
    - [ ] `ModuleProgress`
    - [ ] `LearningSession`
    - [ ] `ExerciseAttempt`
    - [ ] `ExerciseSubmission`
  - **Validación:**
    - [ ] Tipos SQL → TypeScript correctos
    - [ ] Campos nullable marcados como optional
    - [ ] Enums mapeados correctamente
    - [ ] Comentarios JSDoc incluidos
  - **Fecha completado:** __________

### Types - Social Features

- [ ] **TYPE-002: Interfaces para social_features schema**
  - **Archivo:** `/src/shared/types/database.types.ts`
  - **Descripción:** Crear interfaces para 7 tablas
  - **Esfuerzo:** 4-5 horas
  - **Prioridad:** ALTA
  - **Asignado a:** _____________
  - **Interfaces a crear:**
    - [ ] `School`
    - [ ] `Classroom`
    - [ ] `ClassroomMember`
    - [ ] `Team`
    - [ ] `TeamMember`
    - [ ] `TeamChallenge`
    - [ ] `Friendship`
  - **Validación:**
    - [ ] Relaciones FK reflejadas en types
    - [ ] Enums de status correctos
    - [ ] Campos JSONB tipados
  - **Fecha completado:** __________

### Function Wrapper

- [ ] **FUNC-001: Wrapper get_user_rank_requirements()**
  - **Archivo:** `/src/modules/gamification/ranks.repository.ts` (nuevo)
  - **Descripción:** Encapsular llamada a función de BD
  - **Esfuerzo:** 2 horas
  - **Prioridad:** ALTA
  - **Asignado a:** _____________
  - **Implementación:**
    ```typescript
    async getUserRankRequirements(userId: string): Promise<RankRequirements> {
      const result = await this.pool.query(
        'SELECT * FROM gamification_system.get_user_rank_requirements($1)',
        [userId]
      );
      return result.rows[0];
    }
    ```
  - **Tests requeridos:**
    - [ ] Test: Retorna requisitos correctos por rank
    - [ ] Test: Maneja usuario sin rank
    - [ ] Test: Error handling
  - **Fecha completado:** __________

---

## 🟡 SPRINT 2: ALTO (Semana 3-4)

**Objetivo:** Completar types de schemas core
**Esfuerzo total:** 14-17 horas
**Deadline:** 2025-11-25

### Types - Gamification System

- [ ] **TYPE-003: Completar interfaces gamification_system**
  - **Archivo:** `/src/shared/types/database.types.ts`
  - **Descripción:** 6 tablas faltantes + mejorar existentes
  - **Esfuerzo:** 4-5 horas
  - **Prioridad:** ALTA
  - **Asignado a:** _____________
  - **Interfaces a crear:**
    - [ ] `UserRank` (nueva)
    - [ ] `ComodinesInventory` (nueva)
    - [ ] `Mission` (completar existente)
    - [ ] `Notification` (nueva base)
    - [ ] `LeaderboardMetadata` (nueva)
    - [ ] Mejorar `UserStats` (agregar campos faltantes)
  - **Fecha completado:** __________

### Function Wrappers

- [ ] **FUNC-002: Wrapper calculate_xp_for_next_level()**
  - **Archivo:** `/src/modules/gamification/xp.service.ts`
  - **Descripción:** Agregar método para calcular XP
  - **Esfuerzo:** 1 hora
  - **Prioridad:** ALTA
  - **Asignado a:** _____________
  - **Tests requeridos:**
    - [ ] Test: Cálculo correcto por nivel
    - [ ] Test: Niveles edge cases (1, 100)
  - **Fecha completado:** __________

### Types - Auth Management

- [ ] **TYPE-004: Interfaces para auth_management schema**
  - **Archivo:** `/src/shared/types/database.types.ts`
  - **Descripción:** 8 tablas
  - **Esfuerzo:** 5-6 horas
  - **Prioridad:** MEDIA
  - **Asignado a:** _____________
  - **Interfaces a crear:**
    - [ ] `Tenant`
    - [ ] `UserRole`
    - [ ] `Membership`
    - [ ] `AuthAttempt`
    - [ ] `UserSession` (completar existente)
    - [ ] `EmailVerificationToken`
    - [ ] `PasswordResetToken`
    - [ ] `SecurityEvent`
  - **Fecha completado:** __________

### Types - Educational Content

- [ ] **TYPE-005: Interfaces para educational_content schema**
  - **Archivo:** `/src/shared/types/database.types.ts`
  - **Descripción:** 4 tablas
  - **Esfuerzo:** 3-4 horas
  - **Prioridad:** MEDIA
  - **Asignado a:** _____________
  - **Interfaces a crear:**
    - [ ] `Module` (completar existente)
    - [ ] `Exercise` (completar existente)
    - [ ] `AssessmentRubric`
    - [ ] `MediaResource`
  - **Fecha completado:** __________

### Mejoras Types Existentes

- [ ] **TYPE-006: Mejorar UserStats interface**
  - **Archivo:** `/src/shared/types/index.ts`
  - **Descripción:** Agregar campos faltantes
  - **Esfuerzo:** 1 hora
  - **Prioridad:** MEDIA
  - **Asignado a:** _____________
  - **Campos a agregar:**
    - [ ] `xp_to_next_level`
    - [ ] `ml_coins_earned_today`
    - [ ] `days_active_total`
    - [ ] `weekly_time_spent`
    - [ ] `monthly_xp`
  - **Cambios de nombre:**
    - [ ] `streak_days` → mantener como `current_streak`
    - [ ] `longest_streak` → mantener como `max_streak`
  - **Fecha completado:** __________

---

## 🟢 SPRINT 3: MEDIO/BAJO (Semana 5-6)

**Objetivo:** Completar cobertura y cleanup
**Esfuerzo total:** 10-14 horas
**Deadline:** 2025-12-09

### Function Wrappers Adicionales

- [ ] **FUNC-003: Wrapper calculate_module_progress()**
  - **Archivo:** `/src/modules/progress/progress.repository.ts`
  - **Esfuerzo:** 2 horas
  - **Prioridad:** MEDIA
  - **Asignado a:** _____________
  - **Fecha completado:** __________

- [ ] **FUNC-004: Wrapper get_user_progress_summary()**
  - **Archivo:** `/src/modules/progress/progress.repository.ts`
  - **Esfuerzo:** 2 horas
  - **Prioridad:** MEDIA
  - **Asignado a:** _____________
  - **Fecha completado:** __________

### Types - Audit Logging

- [ ] **TYPE-007: Interfaces para audit_logging schema**
  - **Archivo:** `/src/shared/types/database.types.ts`
  - **Descripción:** 5 tablas
  - **Esfuerzo:** 3-4 horas
  - **Prioridad:** BAJA
  - **Asignado a:** _____________
  - **Interfaces a crear:**
    - [ ] `AuditLog`
    - [ ] `PerformanceMetric`
    - [ ] `SystemAlert`
    - [ ] `SystemLog`
    - [ ] `UserActivityLog`
  - **Fecha completado:** __________

### Types - Content Management

- [ ] **TYPE-008: Interfaces para content_management schema**
  - **Archivo:** `/src/shared/types/database.types.ts`
  - **Descripción:** 3 tablas
  - **Esfuerzo:** 2-3 horas
  - **Prioridad:** BAJA
  - **Asignado a:** _____________
  - **Interfaces a crear:**
    - [ ] `ContentTemplate`
    - [ ] `MarieCurieContent`
    - [ ] `MediaFile`
  - **Fecha completado:** __________

### Types - System Configuration

- [ ] **TYPE-009: Interfaces para system_configuration schema**
  - **Archivo:** `/src/shared/types/database.types.ts`
  - **Descripción:** 2 tablas
  - **Esfuerzo:** 1-2 horas
  - **Prioridad:** BAJA
  - **Asignado a:** _____________
  - **Interfaces a crear:**
    - [ ] `SystemSetting`
    - [ ] `FeatureFlag`
  - **Fecha completado:** __________

### Cleanup

- [ ] **CLEANUP-001: Eliminar enum rango_maya legacy**
  - **Archivo:** Ejecutar migración existente
  - **Descripción:** `002_remove_legacy_rango_maya_enum.sql`
  - **Esfuerzo:** 15 minutos
  - **Prioridad:** BAJA
  - **Asignado a:** _____________
  - **Prerequisitos:**
    - [ ] ENUM-001 completado
    - [ ] Validar que no hay referencias en código
    - [ ] Backup de BD
  - **Fecha completado:** __________

---

## VALIDACIÓN Y TESTS

### Tests de Integración Obligatorios

- [ ] **TEST-001: RLS policies funcionando**
  - Validar que `get_current_user_id()` retorna valor correcto
  - Usuario solo ve sus propios datos
  - Admin puede ver todos los datos

- [ ] **TEST-002: Queries con nuevos nombres de columna**
  - Módulos educativos funcionan correctamente
  - Filtros por rank funcionan
  - No hay errores SQL

- [ ] **TEST-003: Types completos**
  - Compilación TypeScript sin errores
  - Autocomplete funciona en IDE
  - No hay any types implícitos

- [ ] **TEST-004: Function wrappers**
  - Todas las funciones wrappeadas funcionan
  - Tipos de retorno correctos
  - Error handling apropiado

---

## MÉTRICAS DE PROGRESO

### Por Sprint

| Sprint | Tareas | Completadas | % Progreso | Horas Estimadas | Horas Reales |
|--------|--------|-------------|------------|-----------------|--------------|
| Sprint 1 | 6 | 0 | 0% | 13-17h | _____ |
| Sprint 2 | 6 | 0 | 0% | 14-17h | _____ |
| Sprint 3 | 6 | 0 | 0% | 10-14h | _____ |
| Tests | 4 | 0 | 0% | 4-6h | _____ |
| **TOTAL** | **22** | **0** | **0%** | **41-54h** | **_____** |

### Por Categoría

| Categoría | Tareas | Completadas | % Progreso |
|-----------|--------|-------------|------------|
| RLS Context | 2 | 0 | 0% |
| Fix Enums/Columnas | 1 | 0 | 0% |
| Types Nuevos | 9 | 0 | 0% |
| Types Mejoras | 1 | 0 | 0% |
| Function Wrappers | 4 | 0 | 0% |
| Cleanup | 1 | 0 | 0% |
| Tests | 4 | 0 | 0% |

### Estado Global

```
PROGRESO TOTAL
░░░░░░░░░░ 0% (0/22 tareas)

Sprint 1: ░░░░░░░░░░ 0% (0/6)
Sprint 2: ░░░░░░░░░░ 0% (0/6)
Sprint 3: ░░░░░░░░░░ 0% (0/6)
Tests:    ░░░░░░░░░░ 0% (0/4)
```

---

## NOTAS Y BLOQUEOS

### Bloqueos Actuales
- Ninguno

### Decisiones Pendientes
- Ninguna

### Riesgos Identificados
- Ninguno

---

## HISTORIAL DE CAMBIOS

| Fecha | Cambio | Autor |
|-------|--------|-------|
| 2025-10-28 | Creación inicial del checklist | AGENTE 10 |

---

## REFERENCIAS

- **Reporte completo:** `CONSISTENCY-REPORT.md`
- **Resumen ejecutivo:** `EXECUTIVE-SUMMARY.md`
- **Documentación BD:** `/docs/03-desarrollo/base-de-datos/`

---

**Última actualización:** 2025-10-28
**Próxima revisión:** 2025-11-04
