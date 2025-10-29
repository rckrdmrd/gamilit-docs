# SPRINTS DETALLADOS - GLIT PLATFORM
## Plan de Ejecución Ágil (7 Sprints)

**Versión:** 2.0
**Fecha:** 27 de Octubre, 2025
**Metodología:** Scrum/Agile
**Duración total:** 36 días laborables (7 semanas)

---

## ESTRUCTURA DE CADA SPRINT

### Ceremonies (Eventos Scrum)
- **Sprint Planning:** Lunes 9:00 AM (2 horas)
- **Daily Standup:** Diario 9:30 AM (15 minutos)
- **Sprint Review:** Viernes 3:00 PM (1 hora)
- **Sprint Retrospective:** Viernes 4:00 PM (1 hora)

### Roles del Equipo
- **Product Owner:** [Asignar] - Prioridades y acceptance criteria
- **Scrum Master:** [Asignar] - Facilitar ceremonias, remover blockers
- **Dev Team:** 2 desarrolladores full-time
- **QA Engineer:** 1 tester (40% dedicación)

---

## SPRINT 0: BLOQUEADORES CRÍTICOS
**Duración:** 3-5 días (semana 1)
**Objetivo:** Sistema funcional y seguro para staging
**Velocity estimada:** 36.5 story points

### Backlog Sprint 0

#### EPIC 0.1: Módulo Social - Infraestructura
**Prioridad:** P0 | **Story Points:** 1

**User Story:**
```
Como sistema backend,
Necesito las tablas social_features en la base de datos
Para que los endpoints de amigos, equipos y guilds funcionen correctamente
```

**Acceptance Criteria:**
- [ ] Tabla `friendships` creada con todas las constraints
- [ ] Tabla `team_members` creada con relaciones correctas
- [ ] Tabla `team_challenges` creada con validaciones
- [ ] Índices de performance creados
- [ ] Permisos para `glit_user` otorgados
- [ ] Triggers de `updated_at` funcionando

**Tasks:**
1. Ejecutar script SQL de creación de tablas (0.5h)
2. Verificar constraints y FK (0.1h)
3. Crear índices de performance (0.1h)
4. Otorgar permisos (0.1h)
5. Testing de creación (0.2h)

**Estimación:** 1 hora
**Costo:** $150
**Owner:** Backend Dev

---

#### EPIC 0.2: SQL Injection - RLS Middleware
**Prioridad:** P0 | **Story Points:** 3 | **CVSS:** 8.2

**User Story:**
```
Como administrador de seguridad,
Necesito que las queries SQL usen parametrización
Para prevenir ataques de SQL injection que comprometan la base de datos
```

**Acceptance Criteria:**
- [ ] Todas las queries usan parametrización ($1, $2)
- [ ] Tests de SQL injection pasan
- [ ] No hay string interpolation en queries
- [ ] Code review de seguridad aprobado
- [ ] Scan de seguridad automático pasa

**Tasks:**
1. Refactorizar `rls.middleware.ts` (1.5h)
2. Actualizar `SET LOCAL` queries (0.5h)
3. Escribir tests de seguridad (1h)
4. Code review (0.5h)
5. Security scan (0.5h)

**Estimación:** 4 horas
**Costo:** $600
**Owner:** Backend Dev

---

#### EPIC 0.3: IDOR Prevention - Ownership Middleware
**Prioridad:** P0 | **Story Points:** 13 | **CVSS:** 7.8

**User Story:**
```
Como estudiante,
Quiero que solo yo (y mis profesores autorizados) puedan ver mi progreso
Para proteger mi privacidad y evitar que otros usuarios vean mis datos
```

**Acceptance Criteria:**
- [ ] Middleware de ownership implementado
- [ ] 15 endpoints protegidos con ownership checks
- [ ] Tests de IDOR pasan (20+ casos)
- [ ] Logs de intentos no autorizados funcionando
- [ ] No regresiones en funcionalidad existente

**Tasks:**
1. Crear `ownership.middleware.ts` (3h)
2. Implementar `checkOwnership()` function (2h)
3. Helper para teacher-student validation (1h)
4. Aplicar middleware en 15 endpoints (4h)
5. Escribir tests de IDOR (3h)
6. Testing de regresión (1h)

**Estimación:** 14 horas
**Costo:** $2,100
**Owner:** Backend Dev

**Endpoints afectados:**
1. `GET /api/progress/user/:userId`
2. `POST /api/progress/update/:userId`
3. `GET /api/gamification/stats/:userId`
4. `GET /api/gamification/achievements/:userId`
5. `GET /api/educational/submissions/:submissionId`
6. `GET /api/teacher/students/:studentId`
7. `GET /api/teacher/student-progress/:studentId`
8. `POST /api/teacher/assign-exercise/:studentId`
9. `GET /api/social/profile/:userId`
10. `GET /api/missions/user/:userId`
11. `GET /api/notifications/user/:userId`
12. `GET /api/streaks/user/:userId`
13. `GET /api/ranks/user/:userId`
14. `POST /api/gamification/award-coins/:userId`
15. `GET /api/admin/user-analytics/:userId`

---

#### EPIC 0.4: Maya Ranks Case Consistency
**Prioridad:** P0 | **Story Points:** 5

**User Story:**
```
Como sistema de gamificación,
Necesito que los rangos Maya sean consistentes (UPPERCASE)
Para que los multiplicadores y comparaciones funcionen correctamente
```

**Acceptance Criteria:**
- [ ] Backend retorna ranks en UPPERCASE
- [ ] Frontend recibe y procesa correctamente
- [ ] Multiplicadores se aplican correctamente
- [ ] UI muestra ranks con formato correcto
- [ ] Tests pasan (backend + frontend)

**Tasks:**
1. Actualizar `ranks.service.ts` (2h)
2. Agregar `.toUpperCase()` en responses (1h)
3. Actualizar TypeScript types (0.5h)
4. Tests de case consistency (1h)
5. Testing de UI (0.5h)

**Estimación:** 5 horas
**Costo:** $750
**Owner:** Fullstack Dev

---

#### EPIC 0.5: JWT Token Hashing
**Prioridad:** P0 | **Story Points:** 8 | **CVSS:** 8.1

**User Story:**
```
Como administrador de seguridad,
Necesito que los tokens JWT se almacenen hasheados
Para que un compromiso de la base de datos no exponga todas las sesiones activas
```

**Acceptance Criteria:**
- [ ] Tokens hasheados con SHA-256 antes de almacenar
- [ ] Validación usa hash comparison
- [ ] Migration ejecutada sin errores
- [ ] Usuarios pueden re-autenticarse correctamente
- [ ] Tests de sesiones pasan

**Tasks:**
1. Crear función `hashToken()` (1h)
2. Actualizar `createSession()` (1h)
3. Actualizar `validateSession()` (1h)
4. Actualizar `revokeSession()` (0.5h)
5. Crear migration script (2h)
6. Ejecutar migration en staging (1h)
7. Testing completo (2h)
8. Communication plan (usuarios) (0.5h)

**Estimación:** 9 horas
**Costo:** $1,350
**Owner:** Backend Dev

**Nota:** Invalidará todas las sesiones activas. Comunicar a usuarios.

---

#### EPIC 0.6: Email Verification Decision
**Prioridad:** P0 | **Story Points:** 2 | **ESTADO: CANCELADO**

**User Story:**
```
Como Product Owner,
Necesito decidir qué estrategia de verificación usar
Para balancear seguridad con experiencia de usuario
```

**Opciones (TODAS CANCELADAS - Oct 2025):**
- [x] **A:** Email verification completa (40h, Sprint 1) - **CANCELADO**
- [x] **B:** Soft verification (20h, Sprint 0) - **CANCELADO**
- [x] **C:** CAPTCHA + Rate limiting (8h, Sprint 0) - **CANCELADO**

**Nota:** Email verification fue removido del scope en Octubre 2025. Ver ADR-001.

**Acceptance Criteria:**
- [x] Meeting 30min con stakeholders - **COMPLETADO**
- [x] Decisión documentada - **COMPLETADO**
- [x] Plan de implementación cancelado - **N/A**
- [x] Feature removida del roadmap - **COMPLETADO**

**Tasks:**
1. Preparar presentación de opciones - **CANCELADO**
2. Meeting con stakeholders - **CANCELADO**
3. Documentar decisión de cancelación - **COMPLETADO**

**Estimación:** 0 horas (CANCELADO)
**Costo:** $0 (CANCELADO)
**Owner:** Product Owner + Tech Lead

---

#### EPIC 0.7: XSS Prevention - Content Sanitization
**Prioridad:** P0 | **Story Points:** 5 | **CVSS:** 6.9

**User Story:**
```
Como usuario de la plataforma,
Necesito que el contenido HTML esté sanitizado
Para prevenir ataques XSS a través del editor de contenido
```

**Acceptance Criteria:**
- [ ] DOMPurify instalado y configurado
- [ ] Todos los `dangerouslySetInnerHTML` sanitizados
- [ ] Tests de XSS pasan (10+ casos)
- [ ] No rompe contenido legítimo
- [ ] Performance aceptable (<50ms)

**Tasks:**
1. Instalar DOMPurify (0.5h)
2. Crear `sanitize.ts` utility (2h)
3. Actualizar `ExerciseContentEditor.tsx` (1h)
4. Aplicar en otros componentes (1.5h)
5. Tests de XSS (1h)
6. Performance testing (0.5h)

**Estimación:** 6.5 horas
**Costo:** $975
**Owner:** Frontend Dev

---

### Sprint 0 - Resumen

**Esfuerzo total:**
- Development: 39.5 horas
- QA/Testing: 8 horas
- Meetings: 6 horas
- **Total:** 53.5 horas

**Costos:**
- Development: $5,925
- QA: $800
- **Total Sprint 0:** $6,725

**Velocity:** 37 story points

**Definition of Done Sprint 0:**
- [ ] Todas las tareas P0 completadas
- [ ] Tests automatizados pasan (>95%)
- [ ] Security scan limpio (no P0/P1)
- [ ] Code review aprobado
- [ ] Deploy a staging ALPHA exitoso
- [ ] Smoke tests pasan
- [ ] Documentación actualizada

---

## SPRINT 1: SECURITY HARDENING - RATE LIMITING & AUTH
**Duración:** 5 días (semana 2)
**Objetivo:** Fortalecer autenticación y rate limiting (Email verification CANCELADO)
**Velocity estimada:** 40 story points

**Nota:** Email verification fue removido del scope en Octubre 2025. Ver ADR-001.

### Backlog Sprint 1

#### EPIC 1.1: Email Verification System
**Prioridad:** P1 | **Story Points:** 21 | **ESTADO: CANCELADO**

**User Story:**
```
Como administrador de la plataforma,
Necesito que los usuarios verifiquen su email
Para prevenir spam, bots y permitir recuperación de cuentas
```

**CANCELADO - Octubre 2025. Ver ADR-001 para justificación.**

**Acceptance Criteria:**
- [x] Email verification flow completo - **CANCELADO**
- [x] Tokens de verificación seguros - **CANCELADO**
- [x] Templates de email profesionales - **CANCELADO**
- [x] Reminder emails automáticos - **CANCELADO**
- [x] Auto-delete cuentas no verificadas (7 días) - **CANCELADO**
- [x] Dashboard de admin para monitoreo - **CANCELADO**

**Tasks:**
1. Diseñar flujo de verificación - **CANCELADO**
2. Crear tabla `email_verifications` - **CANCELADO**
3. Servicio de envío de emails - **CANCELADO**
4. Templates HTML de emails - **CANCELADO**
5. Endpoint `/verify-email/:token` - **CANCELADO**
6. Middleware `requireVerifiedEmail` - **CANCELADO**
7. Cron job de reminders - **CANCELADO**
8. Cron job de cleanup - **CANCELADO**
9. Admin dashboard integration - **CANCELADO**
10. Tests E2E - **CANCELADO**

**Estimación:** 0 horas (CANCELADO)
**Costo:** $0 (CANCELADO)
**Owner:** N/A - Feature removed

---

#### EPIC 1.2: Rate Limiting System
**Prioridad:** P1 | **Story Points:** 8

**User Story:**
```
Como administrador de sistema,
Necesito rate limiting en todos los endpoints
Para prevenir abuse, DDoS y proteger la infraestructura
```

**Acceptance Criteria:**
- [ ] Rate limiter implementado con Redis
- [ ] Configuración por endpoint (registro, login, API)
- [ ] Headers informativos (X-RateLimit-*)
- [ ] Logs de rate limit violations
- [ ] Whitelist para IPs internas

**Tasks:**
1. Setup Redis client (1h)
2. Crear `rateLimiter.middleware.ts` (3h)
3. Configurar límites por endpoint (2h)
4. Implementar whitelist (1h)
5. Tests de rate limiting (2h)

**Estimación:** 9 horas
**Costo:** $1,350
**Owner:** Backend Dev

---

#### EPIC 1.3: Password Policy Enhancement
**Prioridad:** P1 | **Story Points:** 5

**User Story:**
```
Como usuario,
Necesito crear contraseñas seguras
Para proteger mi cuenta de accesos no autorizados
```

**Acceptance Criteria:**
- [ ] Mínimo 8 caracteres
- [ ] Al menos 1 mayúscula, 1 minúscula, 1 número
- [ ] Validación en frontend y backend
- [ ] Mensajes de error claros
- [ ] Password strength indicator en UI

**Tasks:**
1. Actualizar validación backend (2h)
2. Crear `PasswordValidator` component (2h)
3. Password strength meter (2h)
4. Tests de validación (1h)

**Estimación:** 7 horas
**Costo:** $1,050
**Owner:** Fullstack Dev

---

#### EPIC 1.4: httpOnly Cookies for Tokens
**Prioridad:** P1 | **Story Points:** 8

**User Story:**
```
Como usuario,
Necesito que mis tokens estén seguros en httpOnly cookies
Para prevenir ataques XSS que roben mi sesión
```

**Acceptance Criteria:**
- [ ] JWT en httpOnly cookies (no localStorage)
- [ ] Secure flag en producción (HTTPS only)
- [ ] SameSite=Strict para CSRF protection
- [ ] Refresh token mechanism
- [ ] Logout limpia cookies correctamente

**Tasks:**
1. Actualizar auth service (cookies) (3h)
2. Frontend: usar cookies en lugar de localStorage (4h)
3. Implementar refresh token (4h)
4. Tests de seguridad (3h)

**Estimación:** 14 horas
**Costo:** $2,100
**Owner:** Fullstack Dev

---

### Sprint 1 - Resumen

**Esfuerzo total:**
- Development: 58 horas - 28 horas (email verification cancelado) = **30 horas**
- QA/Testing: 12 horas - 4 horas (email verification cancelado) = **8 horas**
- Meetings: 6 horas
- **Total:** 44 horas (ajustado por cancelación de email verification)

**Costos:**
- Development: $8,700 - $4,200 (email verification cancelado) = **$4,500**
- QA: $1,200 - $600 (email verification cancelado) = **$600**
- **Total Sprint 1:** $5,100 (ajustado por cancelación)

**Velocity:** 21 story points (ajustado - epic 1.1 removida)

**Nota:** Email verification fue removido del scope en Octubre 2025. Ver ADR-001.

---

## SPRINT 2: SECURITY HARDENING - AUDIT & COMPLIANCE
**Duración:** 5 días (semana 3)
**Objetivo:** Completar hardening y pasar auditoría externa
**Velocity estimada:** 35 story points

### Backlog Sprint 2

#### EPIC 2.1: Audit Logging System
**Prioridad:** P1 | **Story Points:** 13

**User Story:**
```
Como administrador de cumplimiento,
Necesito logs de auditoría de todas las acciones sensibles
Para compliance, investigación de incidentes y trazabilidad
```

**Acceptance Criteria:**
- [ ] Logs de autenticación (login, logout, password change)
- [ ] Logs de acceso a datos sensibles
- [ ] Logs de cambios administrativos
- [ ] Formato estructurado (JSON)
- [ ] Retención 90 días mínimo
- [ ] Dashboard de auditoría para admins

**Tasks:**
1. Diseñar schema de audit logs (2h)
2. Crear `AuditLogger` service (4h)
3. Integrar en endpoints sensibles (6h)
4. Dashboard de auditoría (6h)
5. Tests de logging (2h)

**Estimación:** 20 horas
**Costo:** $3,000
**Owner:** Backend Dev

---

#### EPIC 2.2: CORS & Security Headers
**Prioridad:** P1 | **Story Points:** 5

**User Story:**
```
Como administrador de seguridad,
Necesito headers de seguridad configurados correctamente
Para proteger contra ataques comunes (XSS, clickjacking, MIME sniffing)
```

**Acceptance Criteria:**
- [ ] CORS configurado (solo dominios permitidos)
- [ ] CSP (Content Security Policy) configurado
- [ ] X-Frame-Options: DENY
- [ ] X-Content-Type-Options: nosniff
- [ ] Referrer-Policy configurado

**Tasks:**
1. Configurar CORS middleware (1h)
2. Implementar CSP headers (2h)
3. Configurar security headers (1h)
4. Tests de headers (1h)

**Estimación:** 5 horas
**Costo:** $750
**Owner:** Backend Dev

---

#### EPIC 2.3: JWT Secret Rotation
**Prioridad:** P1 | **Story Points:** 8

**User Story:**
```
Como administrador de seguridad,
Necesito poder rotar el JWT secret sin invalidar sesiones
Para mantener seguridad sin interrumpir usuarios
```

**Acceptance Criteria:**
- [ ] Support para múltiples JWT secrets
- [ ] Rotación automática cada 90 días
- [ ] Proceso de migración sin downtime
- [ ] Documentación de procedimiento

**Tasks:**
1. Diseñar multi-secret system (2h)
2. Implementar secret rotation (3h)
3. Crear script de rotación (2h)
4. Tests de rotación (1h)

**Estimación:** 8 horas
**Costo:** $1,200
**Owner:** Backend Dev + DevOps

---

#### EPIC 2.4: External Security Audit
**Prioridad:** P1 | **Story Points:** 13

**User Story:**
```
Como CTO,
Necesito una auditoría externa de seguridad
Para validar que el sistema es seguro antes de producción
```

**Acceptance Criteria:**
- [ ] Penetration test ejecutado
- [ ] OWASP Top 10 validado
- [ ] Reporte de auditoría recibido
- [ ] Vulnerabilidades P0/P1 corregidas
- [ ] Certificado de seguridad emitido

**Tasks:**
1. Contratar auditor externo (1h)
2. Preparar ambiente de testing (2h)
3. Facilitar auditoría (8h)
4. Revisar reporte (2h)
5. Implementar fixes críticos (8h)

**Estimación:** 21 horas
**Costo:** $3,150 + $2,000 (auditor externo)
**Owner:** Tech Lead + Backend Dev

---

### Sprint 2 - Resumen

**Esfuerzo total:**
- Development: 54 horas
- QA/Testing: 10 horas
- Security Audit: 21 horas
- Meetings: 6 horas
- **Total:** 91 horas

**Costos:**
- Development: $8,100
- QA: $1,000
- External Audit: $2,000
- **Total Sprint 2:** $11,100

**Velocity:** 39 story points

---

## SPRINT 3: PERFORMANCE - BACKEND OPTIMIZATION
**Duración:** 5 días (semana 4)
**Objetivo:** Optimizar backend para 5,000 usuarios concurrentes
**Velocity estimada:** 38 story points

### Backlog Sprint 3

#### EPIC 3.1: Redis Cache Layer
**Prioridad:** P1 | **Story Points:** 21

**User Story:**
```
Como usuario,
Necesito que las páginas carguen rápidamente
Para tener una experiencia fluida sin esperas
```

**Acceptance Criteria:**
- [ ] Redis instalado y configurado
- [ ] CacheService implementado
- [ ] Leaderboards cacheados (TTL 30s)
- [ ] User stats cacheados (TTL 5min)
- [ ] Invalidación automática en cambios
- [ ] Monitoring de cache hit rate

**Tasks:**
1. Setup Redis en staging/prod (3h)
2. Crear `CacheService` class (4h)
3. Cachear leaderboards (3h)
4. Cachear user stats (3h)
5. Implementar invalidación (4h)
6. Cache warming strategy (2h)
7. Monitoring dashboard (3h)
8. Load testing (5h)

**Estimación:** 27 horas
**Costo:** $4,050
**Owner:** Backend Dev + DevOps

---

#### EPIC 3.2: Database Query Optimization
**Prioridad:** P1 | **Story Points:** 8

**User Story:**
```
Como sistema,
Necesito que las queries de base de datos sean rápidas
Para responder en <200ms y soportar más usuarios
```

**Acceptance Criteria:**
- [ ] Índices creados en columnas frecuentes
- [ ] N+1 queries eliminadas
- [ ] EXPLAIN ANALYZE ejecutado en queries lentas
- [ ] Query time <100ms (p95)

**Tasks:**
1. Analizar slow query log (2h)
2. Crear índices faltantes (2h)
3. Optimizar joins (3h)
4. Implementar eager loading (3h)
5. Benchmarking (2h)

**Estimación:** 12 horas
**Costo:** $1,800
**Owner:** Backend Dev

---

#### EPIC 3.3: Connection Pool Optimization
**Prioridad:** P1 | **Story Points:** 5

**User Story:**
```
Como sistema backend,
Necesito un connection pool optimizado
Para manejar 5,000+ conexiones concurrentes sin errores
```

**Acceptance Criteria:**
- [ ] Pool size ajustado (min: 20, max: 100)
- [ ] Connection timeout configurado
- [ ] Idle connection cleanup
- [ ] Pool monitoring activo

**Tasks:**
1. Analizar pool actual (1h)
2. Ajustar configuración (2h)
3. Implementar monitoring (2h)
4. Load testing (2h)

**Estimación:** 7 horas
**Costo:** $1,050
**Owner:** Backend Dev

---

#### EPIC 3.4: API Response Compression
**Prioridad:** P1 | **Story Points:** 3

**User Story:**
```
Como usuario con conexión lenta,
Necesito que los datos se transfieran comprimidos
Para ahorrar bandwidth y mejorar velocidad
```

**Acceptance Criteria:**
- [ ] Compression middleware implementado
- [ ] Gzip para responses >1KB
- [ ] Content-Encoding headers correctos
- [ ] Reducción >60% en tamaño

**Tasks:**
1. Instalar compression middleware (0.5h)
2. Configurar compression (1h)
3. Testing de compression (1h)

**Estimación:** 2.5 horas
**Costo:** $375
**Owner:** Backend Dev

---

### Sprint 3 - Resumen

**Esfuerzo total:**
- Development: 48.5 horas
- QA/Testing: 12 horas
- Load Testing: 7 horas
- Meetings: 6 horas
- **Total:** 73.5 horas

**Costos:**
- Development: $7,275
- QA: $1,200
- Infrastructure (Redis): $500/mes
- **Total Sprint 3:** $8,975

**Velocity:** 37 story points

---

## SPRINT 4: PERFORMANCE - FRONTEND OPTIMIZATION
**Duración:** 5 días (semana 5)
**Objetivo:** Bundle <300KB, load time <2s
**Velocity estimada:** 35 story points

### Backlog Sprint 4

#### EPIC 4.1: Code Splitting & Lazy Loading
**Prioridad:** P1 | **Story Points:** 13

**User Story:**
```
Como usuario,
Necesito que la página inicial cargue rápidamente
Para comenzar a usar la app sin esperar
```

**Acceptance Criteria:**
- [ ] Code splitting por ruta
- [ ] Lazy loading de componentes pesados
- [ ] Bundle inicial <150KB
- [ ] Time to Interactive <3s

**Tasks:**
1. Configurar React.lazy() (2h)
2. Split por módulos educativos (4h)
3. Lazy load admin/teacher panels (3h)
4. Suspense boundaries (2h)
5. Testing de chunks (2h)

**Estimación:** 13 horas
**Costo:** $1,950
**Owner:** Frontend Dev

---

#### EPIC 4.2: Bundle Size Reduction
**Prioridad:** P1 | **Story Points:** 8

**User Story:**
```
Como usuario con conexión lenta,
Necesito que los archivos sean pequeños
Para que la app cargue más rápido
```

**Acceptance Criteria:**
- [ ] Tree shaking configurado
- [ ] Dependencias optimizadas
- [ ] Bundle analyzer ejecutado
- [ ] Reducción 40% en tamaño total

**Tasks:**
1. Analizar bundle con webpack-bundle-analyzer (2h)
2. Eliminar dependencias no usadas (3h)
3. Optimizar imports (lodash → lodash-es) (2h)
4. Minificación mejorada (1h)

**Estimación:** 8 horas
**Costo:** $1,200
**Owner:** Frontend Dev

---

#### EPIC 4.3: React Optimization (Memoization)
**Prioridad:** P1 | **Story Points:** 8

**User Story:**
```
Como usuario,
Necesito que la interfaz responda sin lag
Para interactuar fluidamente con la plataforma
```

**Acceptance Criteria:**
- [ ] React.memo en componentes pesados
- [ ] useMemo para cálculos costosos
- [ ] useCallback para funciones
- [ ] Re-renders reducidos 60%

**Tasks:**
1. Identificar componentes lentos (2h)
2. Implementar React.memo (3h)
3. Optimizar con useMemo/useCallback (3h)
4. Performance profiling (2h)

**Estimación:** 10 horas
**Costo:** $1,500
**Owner:** Frontend Dev

---

#### EPIC 4.4: Image & Asset Optimization
**Prioridad:** P1 | **Story Points:** 5

**User Story:**
```
Como usuario,
Necesito que las imágenes carguen rápido
Para ver el contenido educativo sin demoras
```

**Acceptance Criteria:**
- [ ] Imágenes en WebP format
- [ ] Lazy loading de imágenes
- [ ] CDN configurado (CloudFlare)
- [ ] Reducción 70% en peso de assets

**Tasks:**
1. Convertir imágenes a WebP (2h)
2. Implementar lazy loading (2h)
3. Configurar CDN (2h)
4. Testing de assets (1h)

**Estimación:** 7 horas
**Costo:** $1,050
**Owner:** Frontend Dev + DevOps

---

### Sprint 4 - Resumen

**Esfuerzo total:**
- Development: 38 horas
- QA/Testing: 8 horas
- Performance Testing: 6 horas
- Meetings: 6 horas
- **Total:** 58 horas

**Costos:**
- Development: $5,700
- QA: $800
- CDN (CloudFlare): $20/mes
- **Total Sprint 4:** $6,520

**Velocity:** 34 story points

---

## SPRINT 5: FEATURES - GAMIFICATION COMPLETION
**Duración:** 5 días (semana 6)
**Objetivo:** Sistema de logros y leaderboards funcional 100%
**Velocity estimada:** 42 story points

### Backlog Sprint 5

#### EPIC 5.1: Achievements Auto-Detection
**Prioridad:** P2 | **Story Points:** 21

**User Story:**
```
Como estudiante,
Quiero que mis logros se desbloqueen automáticamente
Para sentir motivación y progreso continuo
```

**Acceptance Criteria:**
- [ ] 20+ logros detectando automáticamente
- [ ] AchievementDetector service implementado
- [ ] Notificaciones de logros en tiempo real
- [ ] UI de showcase de logros
- [ ] Persistencia en base de datos

**Tasks:**
1. Diseñar sistema de detección (3h)
2. Crear `AchievementDetector` class (5h)
3. Implementar 20+ achievement rules (8h)
4. Integration con notificaciones (2h)
5. UI de logros (4h)
6. Tests de detección (3h)

**Estimación:** 25 horas
**Costo:** $3,750
**Owner:** Fullstack Dev

---

#### EPIC 5.2: Real-time Leaderboards
**Prioridad:** P2 | **Story Points:** 13

**User Story:**
```
Como estudiante competitivo,
Quiero ver mi ranking actualizado en tiempo real
Para compararme con mis compañeros y motivarme
```

**Acceptance Criteria:**
- [ ] Leaderboards globales (XP, ML Coins)
- [ ] Leaderboards por classroom
- [ ] Actualización <3 segundos
- [ ] Cache con Redis
- [ ] Top 100 + posición del usuario

**Tasks:**
1. Diseñar queries de leaderboard (2h)
2. Implementar caching con Redis (3h)
3. API endpoints de leaderboards (3h)
4. Frontend UI de leaderboards (4h)
5. WebSocket updates (3h)
6. Tests de performance (2h)

**Estimación:** 17 horas
**Costo:** $2,550
**Owner:** Fullstack Dev

---

#### EPIC 5.3: Missions Integration
**Prioridad:** P2 | **Story Points:** 8

**User Story:**
```
Como estudiante,
Quiero recibir misiones diarias/semanales
Para tener objetivos claros y recompensas
```

**Acceptance Criteria:**
- [ ] Misiones diarias generadas automáticamente
- [ ] Misiones semanales desafiantes
- [ ] Progreso de misiones trackeable
- [ ] Recompensas automáticas al completar
- [ ] UI de misiones activas

**Tasks:**
1. Diseñar sistema de misiones (2h)
2. Generador de misiones (4h)
3. Tracker de progreso (3h)
4. Sistema de recompensas (2h)
5. UI de misiones (3h)
6. Tests (2h)

**Estimación:** 16 horas
**Costo:** $2,400
**Owner:** Backend Dev

---

### Sprint 5 - Resumen

**Esfuerzo total:**
- Development: 58 horas
- QA/Testing: 12 horas
- Meetings: 6 horas
- **Total:** 76 horas

**Costos:**
- Development: $8,700
- QA: $1,200
- **Total Sprint 5:** $9,900

**Velocity:** 42 story points

---

## SPRINT 6: FEATURES - EDUCATIONAL VALIDATION
**Duración:** 5 días (semana 7)
**Objetivo:** Validadores completos y certificados digitales
**Velocity estimada:** 40 story points

### Backlog Sprint 6

#### EPIC 6.1: Educational Content Validators
**Prioridad:** P2 | **Story Points:** 21

**User Story:**
```
Como profesor,
Necesito que las respuestas de los estudiantes se validen correctamente
Para asegurar la calidad del aprendizaje
```

**Acceptance Criteria:**
- [ ] Validadores para 27 mecánicas educativas
- [ ] Scoring consistente
- [ ] Feedback automático
- [ ] Anti-cheating measures
- [ ] Reports de progreso

**Tasks:**
1. Validador mecánicas Módulo 1 (8h)
2. Validador mecánicas Módulo 2 (8h)
3. Validador mecánicas Módulo 3 (8h)
4. Validador mecánicas Módulo 4 (8h)
5. Sistema de scoring (4h)
6. Tests de validación (4h)

**Estimación:** 40 horas
**Costo:** $6,000
**Owner:** Backend Dev

---

#### EPIC 6.2: Digital Certificates System
**Prioridad:** P2 | **Story Points:** 13

**User Story:**
```
Como estudiante,
Quiero recibir certificados digitales al completar módulos
Para tener evidencia de mi aprendizaje y compartirla
```

**Acceptance Criteria:**
- [ ] Generador de PDF profesional
- [ ] Certificados con datos del estudiante
- [ ] QR code de verificación
- [ ] Diseño atractivo
- [ ] Share en redes sociales

**Tasks:**
1. Diseñar template de certificado (3h)
2. Implementar generador PDF (4h)
3. Sistema de verificación QR (2h)
4. API de certificados (2h)
5. UI de descarga (2h)
6. Tests (2h)

**Estimación:** 15 horas
**Costo:** $2,250
**Owner:** Backend Dev

---

#### EPIC 6.3: Module Progress Tracking
**Prioridad:** P2 | **Story Points:** 8

**User Story:**
```
Como estudiante,
Quiero ver mi progreso en cada módulo
Para saber qué me falta completar
```

**Acceptance Criteria:**
- [ ] Progress bars por módulo
- [ ] Porcentaje de completitud
- [ ] Tiempo estimado restante
- [ ] Próximas tareas sugeridas
- [ ] Dashboard de progreso

**Tasks:**
1. Calcular progreso por módulo (3h)
2. API de progreso (2h)
3. UI de progress tracking (3h)
4. Tests (2h)

**Estimación:** 10 horas
**Costo:** $1,500
**Owner:** Fullstack Dev

---

### Sprint 6 - Resumen

**Esfuerzo total:**
- Development: 65 horas
- QA/Testing: 15 horas
- Meetings: 6 horas
- **Total:** 86 horas

**Costos:**
- Development: $9,750
- QA: $1,500
- **Total Sprint 6:** $11,250

**Velocity:** 42 story points

---

## NOTA IMPORTANTE

**Email verification fue removido del scope en Octubre 2025. Ver ADR-001 para justificación.**

Los totales y velocidades por sprint han sido ajustados para reflejar esta cancelación.

---

## RESUMEN CONSOLIDADO

### Totales por Sprint (Ajustado - Email verification CANCELADO)

| Sprint | Días | Dev Hours | QA Hours | Story Points | Costo |
|--------|------|-----------|----------|--------------|-------|
| Sprint 0 | 3-5 | 39.5h | 8h | 37 | $6,725 |
| Sprint 1 | 5 | 30h | 8h | 21 | $5,100 |
| Sprint 2 | 5 | 54h | 10h | 39 | $11,100 |
| Sprint 3 | 5 | 48.5h | 12h | 37 | $8,975 |
| Sprint 4 | 5 | 38h | 8h | 34 | $6,520 |
| Sprint 5 | 5 | 58h | 12h | 42 | $9,900 |
| Sprint 6 | 5 | 65h | 15h | 42 | $11,250 |
| **TOTAL** | **35** | **333h** | **73h** | **252** | **$59,570** |

**Con contingencia 15%:** $68,505

**Nota:** Email verification (Epic 1.1: 28h dev, 4h QA, 21 story points, $4,200) removida de Sprint 1 - Octubre 2025 per ADR-001.

### Velocity Promedio
**36 story points por sprint** (ajustado: 252 total / 7 sprints)

### Costos Promedio
**$8,510 por sprint** (ajustado: $59,570 / 7 sprints)

---

## ANEXO: DEFINICIONES

### Story Points
- **1-2 puntos:** Tarea simple (<4h)
- **3-5 puntos:** Tarea estándar (4-8h)
- **8-13 puntos:** Tarea compleja (8-16h)
- **21+ puntos:** Epic (requiere descomposición)

### Prioridades
- **P0:** Bloqueador crítico (debe resolverse antes de continuar)
- **P1:** Alta prioridad (afecta producción)
- **P2:** Media prioridad (mejoras importantes)
- **P3:** Baja prioridad (backlog)

### Definition of Done
- [ ] Código completado y commited
- [ ] Tests unitarios escritos y pasando
- [ ] Code review aprobado
- [ ] Documentación actualizada
- [ ] Deployed a staging
- [ ] QA validation aprobada
- [ ] Product Owner acceptance

---

---

## CAMBIOS RECIENTES

**Email Verification - CANCELADO (27-28 de Octubre, 2025)**

La feature de email verification ha sido removida del scope del roadmap. Esto incluye:

- **EPIC 0.6** (Sprint 0): Email Verification Decision - **CANCELADO**
- **EPIC 1.1** (Sprint 1): Email Verification System - **CANCELADO**

**Impacto:**
- Sprint 1: 28 horas dev reducidas, 21 story points removidos, $4,200 costo ahorrado
- Total proyecto: 28 horas ahorradas, $4,200 reducción en budget
- Presupuesto total: $59,570 (original $64,370 - 7.4% reducción)

**Justificación:** Ver ADR-001

**Nota:** Email verification fue removido del scope en Octubre 2025. Ver ADR-001 para justificación.

---

**Preparado por:** Scrum Master / Project Manager
**Contacto:** [Asignar]
**Última actualización:** 28 de Octubre, 2025
**Versión:** 2.1 - AJUSTADO POR EMAIL VERIFICATION CANCELADO
