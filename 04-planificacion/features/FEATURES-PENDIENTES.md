# FEATURES PENDIENTES - GLIT PLATFORM
## Funcionalidades por Implementar (Priorizado)

**Versión:** 2.0
**Fecha:** 27 de Octubre, 2025
**Estado:** ROADMAP ACTIVO

---

## CATEGORIZACIÓN DE FEATURES

### Por Prioridad
- **P0 (Bloqueadores):** 7 features - Deben completarse antes de producción
- **P1 (Críticos):** 12 features - Necesarios para MVP completo
- **P2 (Importantes):** 18 features - Mejoran experiencia significativamente
- **P3 (Backlog):** 25+ features - Post-lanzamiento

### Por Módulo
- **Educación:** 14 mecánicas pendientes
- **Gamificación:** 8 features pendientes
- **Social:** 6 features pendientes
- **Admin/Teacher:** 12 features pendientes
- **Sistema:** 15 features pendientes

---

## FEATURES P0 - BLOQUEADORES CRÍTICOS

### F-P0-001: Tablas Social Features
**Módulo:** Social
**User Story:**
```
Como sistema backend,
Necesito las tablas social_features en la base de datos
Para que los endpoints de amigos, equipos y guilds funcionen
```

**Estado:** 🔴 Bloqueador total del módulo social
**Esfuerzo:** 0.5 horas
**Prioridad:** P0 (Máxima urgencia)
**Sprint:** 0

**Acceptance Criteria:**
- [ ] Tabla `friendships` creada
- [ ] Tabla `team_members` creada
- [ ] Tabla `team_challenges` creada
- [ ] Índices de performance creados
- [ ] Permisos otorgados

**Impacto de NO implementar:**
- 25+ endpoints de social features retornan 500
- 0% de funcionalidad social disponible
- Retención de usuarios -60%

**Dependencias:** Ninguna
**Bloqueado por:** Ninguno
**Bloquea a:** Todo el módulo social

---

### F-P0-002: Fix SQL Injection (RLS Middleware)
**Módulo:** Seguridad
**User Story:**
```
Como administrador de seguridad,
Necesito que las queries SQL usen parametrización
Para prevenir inyección SQL que comprometa la base de datos
```

**Estado:** 🔴 Vulnerabilidad crítica (CVSS 8.2)
**Esfuerzo:** 2 horas
**Prioridad:** P0
**Sprint:** 0

**Acceptance Criteria:**
- [ ] Queries usan $1, $2 (no string interpolation)
- [ ] Tests de SQL injection pasan
- [ ] Security scan aprobado

**Impacto de NO implementar:**
- Hackeo potencial de toda la base de datos
- Exposición de datos de 500+ usuarios
- Multas GDPR/LGPD: $50,000-$500,000

**Dependencias:** Ninguna
**ROI:** 5,000% (evita $200,000 en pérdidas)

---

### F-P0-003: IDOR Prevention (15+ Endpoints)
**Módulo:** Seguridad
**User Story:**
```
Como estudiante,
Quiero que solo yo pueda ver mis datos
Para proteger mi privacidad
```

**Estado:** 🔴 Vulnerabilidad alta (CVSS 7.8)
**Esfuerzo:** 8 horas
**Prioridad:** P0
**Sprint:** 0

**Acceptance Criteria:**
- [ ] Middleware de ownership implementado
- [ ] 15 endpoints protegidos
- [ ] Tests de IDOR pasan (20+ casos)

**Endpoints afectados:**
1. `/api/progress/user/:userId`
2. `/api/gamification/stats/:userId`
3. `/api/teacher/students/:studentId`
4. `/api/educational/submissions/:submissionId`
5. ... (11 más)

**Impacto de NO implementar:**
- Usuario A puede ver datos de Usuario B
- Profesores pueden acceder a estudiantes de otros
- Violación de privacidad masiva

---

### F-P0-004: Maya Ranks Case Mismatch
**Módulo:** Gamificación
**User Story:**
```
Como sistema de gamificación,
Necesito que los rangos Maya sean consistentes
Para que multiplicadores y comparaciones funcionen
```

**Estado:** 🔴 Rompe progresión de módulos
**Esfuerzo:** 4 horas
**Prioridad:** P0
**Sprint:** 0

**Problema:**
- Backend: `'nacom'` (lowercase)
- Frontend: `'NACOM'` (uppercase)
- Resultado: Comparaciones fallan, multiplicadores no aplican

**Acceptance Criteria:**
- [ ] Backend retorna UPPERCASE
- [ ] Multiplicadores funcionan
- [ ] UI muestra ranks correctamente

**Impacto de NO implementar:**
- Sistema de progresión roto
- Estudiantes no avanzan de módulo
- Engagement -40%

---

### F-P0-005: JWT Token Hashing
**Módulo:** Seguridad
**User Story:**
```
Como administrador de seguridad,
Necesito tokens hasheados en la base de datos
Para que un breach de DB no exponga todas las sesiones
```

**Estado:** 🔴 Vulnerabilidad alta (CVSS 8.1)
**Esfuerzo:** 8 horas
**Prioridad:** P0
**Sprint:** 0

**Acceptance Criteria:**
- [ ] Tokens hasheados con SHA-256
- [ ] Validación usa hash comparison
- [ ] Migration ejecutada correctamente

**Impacto de NO implementar:**
- DB comprometida = 500+ cuentas hackeadas
- Exposición masiva de sesiones activas
- Pérdida total de confianza

**Nota:** Invalidará sesiones activas (comunicar a usuarios)

---

### F-P0-006: XSS Prevention (Content Editor)
**Módulo:** Seguridad
**User Story:**
```
Como usuario,
Necesito que el contenido HTML esté sanitizado
Para prevenir ataques XSS
```

**Estado:** 🔴 Vulnerabilidad media (CVSS 6.9)
**Esfuerzo:** 4 horas
**Prioridad:** P0
**Sprint:** 0

**Acceptance Criteria:**
- [ ] DOMPurify implementado
- [ ] Todos los `dangerouslySetInnerHTML` sanitizados
- [ ] Tests de XSS pasan

**Impacto de NO implementar:**
- Atacantes pueden ejecutar código malicioso
- Robo de sesiones vía XSS
- Defacement de contenido

---

### F-P0-007: Email Verification Decision
**Módulo:** Autenticación
**User Story:**
```
Como Product Owner,
Necesito decidir estrategia de verificación
Para balancear seguridad con UX
```

**Estado:** ⚠️ Decisión pendiente
**Esfuerzo:** 2 horas (decisión) + 40h (implementación)
**Prioridad:** P0 (decisión), P1 (implementación)
**Sprint:** 0 (decisión), 1 (implementación)

**Opciones:**
- **A:** Email verification completa (40h)
- **B:** Soft verification (20h)
- **C:** CAPTCHA + Rate limiting (8h)

**Acceptance Criteria:**
- [ ] Meeting con stakeholders
- [ ] Decisión documentada
- [ ] Plan de implementación creado

**Impacto de NO decidir:**
- Bloquea planificación de Sprint 1
- Incertidumbre en timeline

---

## FEATURES P1 - CRÍTICOS (MVP)

### F-P1-001: Email Verification System
**Módulo:** Autenticación
**Esfuerzo:** 40 horas
**Sprint:** 1
**ROI:** 1,800%

**User Story:**
```
Como administrador,
Necesito que usuarios verifiquen su email
Para prevenir spam y permitir recuperación de cuentas
```

**Features incluidas:**
- Email verification flow completo
- Templates profesionales de email
- Reminder emails automáticos
- Auto-delete cuentas no verificadas (7 días)
- Dashboard de admin para monitoreo

**Impacto de NO implementar:**
- Spam masivo de bots
- No recuperación de cuentas
- Calidad de usuarios baja

---

### F-P1-002: Rate Limiting System
**Módulo:** Seguridad
**Esfuerzo:** 8 horas
**Sprint:** 1
**ROI:** 2,500%

**User Story:**
```
Como sistema,
Necesito rate limiting en todos los endpoints
Para prevenir abuse y DDoS
```

**Configuración:**
- Registro: 3 intentos/hora/IP
- Login: 10 intentos/hora/IP
- API general: 100 requests/min/user

**Impacto de NO implementar:**
- Vulnerable a ataques DDoS
- Abuse de recursos (CPU, DB)
- Downtime por sobrecarga

---

### F-P1-003: Password Policy Enhancement
**Módulo:** Autenticación
**Esfuerzo:** 7 horas
**Sprint:** 1

**Requirements:**
- Mínimo 8 caracteres
- 1 mayúscula, 1 minúscula, 1 número
- Password strength meter en UI
- Validación frontend + backend

---

### F-P1-004: httpOnly Cookies for JWT
**Módulo:** Seguridad
**Esfuerzo:** 14 horas
**Sprint:** 1

**Cambio:**
- De: `localStorage` (vulnerable a XSS)
- A: `httpOnly cookies` (seguro)

**Features:**
- Secure flag (HTTPS only)
- SameSite=Strict (anti-CSRF)
- Refresh token mechanism

---

### F-P1-005: Audit Logging System
**Módulo:** Compliance
**Esfuerzo:** 20 horas
**Sprint:** 2

**Logs a registrar:**
- Autenticación (login, logout, cambio password)
- Acceso a datos sensibles
- Cambios administrativos
- Retención 90 días

---

### F-P1-006: Redis Cache Layer
**Módulo:** Performance
**Esfuerzo:** 27 horas
**Sprint:** 3
**ROI:** 1,425%

**User Story:**
```
Como usuario,
Necesito que las páginas carguen <2 segundos
Para no abandonar por lentitud
```

**Cachear:**
- Leaderboards (TTL 30s)
- User stats (TTL 5min)
- Rankings (TTL 1min)
- Achievements (TTL 10min)

**Impacto:**
- Load time: 5.5s → <2s (64% mejora)
- API calls: -90%
- Usuarios soportados: 500 → 5,000

---

### F-P1-007: Database Query Optimization
**Módulo:** Performance
**Esfuerzo:** 12 horas
**Sprint:** 3

**Optimizaciones:**
- Crear 30+ índices faltantes
- Eliminar N+1 queries
- Optimizar joins pesados
- Query time: 450ms → <100ms

---

### F-P1-008: Code Splitting (Frontend)
**Módulo:** Performance
**Esfuerzo:** 13 horas
**Sprint:** 4

**Objetivo:**
- Bundle inicial: 855KB → <150KB (82% reducción)
- Time to Interactive: 8s → <3s

**Estrategia:**
- React.lazy() por rutas
- Lazy load de módulos educativos
- Suspense boundaries

---

### F-P1-009: Bundle Size Reduction
**Módulo:** Performance
**Esfuerzo:** 8 horas
**Sprint:** 4

**Tácticas:**
- Tree shaking
- Remover dependencias no usadas
- Optimizar imports (lodash → lodash-es)
- Minificación avanzada

---

### F-P1-010: React Optimization
**Módulo:** Performance
**Esfuerzo:** 10 horas
**Sprint:** 4

**Técnicas:**
- React.memo en componentes pesados
- useMemo para cálculos costosos
- useCallback para funciones
- Re-renders reducidos 60%

---

### F-P1-011: CDN Configuration
**Módulo:** Infrastructure
**Esfuerzo:** 7 horas
**Sprint:** 4

**Setup:**
- CloudFlare CDN
- Imágenes en WebP
- Lazy loading de imágenes
- Reducción 70% en peso de assets

---

### F-P1-012: Security Audit External
**Módulo:** Compliance
**Esfuerzo:** 21 horas + $2,000
**Sprint:** 2

**Deliverables:**
- Penetration test ejecutado
- OWASP Top 10 validado
- Reporte de auditoría
- Certificado de seguridad

---

## FEATURES P2 - IMPORTANTES (DIFERENCIADORES)

### F-P2-001: Achievements Auto-Detection
**Módulo:** Gamificación
**Esfuerzo:** 25 horas
**Sprint:** 5
**ROI:** 720%

**User Story:**
```
Como estudiante,
Quiero que mis logros se desbloqueen automáticamente
Para sentir motivación continua
```

**Logros a implementar (20+):**
1. Primera Racha de 3 días
2. 10 ejercicios perfectos
3. 100% en módulo completo
4. Primeros 1,000 ML Coins
5. Alcanzar rango NACOM
6. ... (15 más)

**Impacto:**
- Retención +20%
- Engagement +35%
- Sessions/week: 2.5x

**Estado actual:** Solo 2/20 logros funcionan

---

### F-P2-002: Real-time Leaderboards
**Módulo:** Gamificación
**Esfuerzo:** 17 horas
**Sprint:** 5

**Features:**
- Leaderboard global (XP)
- Leaderboard global (ML Coins)
- Leaderboard por classroom
- Top 100 + posición del usuario
- Actualización <3 segundos

**Tech:**
- Redis para cache
- WebSocket para updates en tiempo real

---

### F-P2-003: Missions System
**Módulo:** Gamificación
**Esfuerzo:** 16 horas
**Sprint:** 5

**Tipos de misiones:**
- **Diarias:** 3 misiones/día (fáciles)
- **Semanales:** 3 misiones/semana (desafiantes)
- **Especiales:** Eventos temporales

**Recompensas:**
- Diarias: 100-300 ML Coins
- Semanales: 500-1,000 ML Coins
- Especiales: Badges únicos

---

### F-P2-004: Educational Validators (27 Mecánicas)
**Módulo:** Educación
**Esfuerzo:** 40 horas
**Sprint:** 6

**Validadores por módulo:**
- Módulo 1 (5 mecánicas): 8h
- Módulo 2 (5 mecánicas): 8h
- Módulo 3 (5 mecánicas): 8h
- Módulo 4 (9 mecánicas): 12h
- Sistema de scoring: 4h

**Features:**
- Validación automática de respuestas
- Feedback inmediato
- Scoring consistente
- Anti-cheating measures

---

### F-P2-005: Digital Certificates System
**Módulo:** Gamificación
**Esfuerzo:** 15 horas
**Sprint:** 6

**Features:**
- Generador de PDF profesional
- Datos personalizados (nombre, fecha, módulo)
- QR code de verificación
- Diseño atractivo (branding GLIT)
- Share en redes sociales

**Triggers:**
- Completar módulo al 100%
- Obtener 95%+ en evaluaciones
- Alcanzar rank HOLCATTE o superior

---

### F-P2-006: Module Progress Tracking
**Módulo:** Educación
**Esfuerzo:** 10 horas
**Sprint:** 6

**UI Components:**
- Progress bars por módulo
- Porcentaje de completitud
- Tiempo estimado restante
- Próximas tareas sugeridas
- Dashboard consolidado

---

### F-P2-007: Mecánicas Módulo 2 (5 pendientes)
**Módulo:** Educación - Comprensión Inferencial
**Esfuerzo:** 60 horas (12h cada mecánica)
**Sprint:** Post-launch (v1.1)

**Mecánicas:**
1. Detective Textual
2. Construcción de Hipótesis
3. Predicción Narrativa
4. Puzzle de Contexto
5. Rueda de Inferencias

---

### F-P2-008: Mecánicas Módulo 3 (5 pendientes)
**Módulo:** Educación - Comprensión Crítica
**Esfuerzo:** 75 horas (15h cada mecánica)
**Sprint:** Post-launch (v1.1)

**Mecánicas:**
1. Tribunal de Opiniones
2. Debate Digital Estructurado
3. Análisis de Fuentes
4. Creación de Podcast Argumentativo
5. Matriz de Perspectivas

---

### F-P2-009: Mecánicas Módulo 4 (5 pendientes)
**Módulo:** Educación - Lectura Digital
**Esfuerzo:** 60 horas (12h cada mecánica)
**Sprint:** Post-launch (v1.2)

**Mecánicas:**
1. Verificador de Fake News
2. Creación de Infografía Interactiva
3. Quiz Estilo TikTok
4. Navegación Hipertextual
5. Análisis de Memes Educativos

---

### F-P2-010: Teacher Analytics Dashboard
**Módulo:** Teacher Portal
**Esfuerzo:** 30 horas
**Sprint:** Post-launch (v1.3)

**Features:**
- Dashboard de métricas (estudiantes, progreso, engagement)
- Reportes PDF automatizados
- Gráficos de rendimiento
- Alertas de estudiantes en riesgo
- Comparación entre classrooms

---

### F-P2-011: Parent Notifications
**Módulo:** Comunicación
**Esfuerzo:** 20 horas
**Sprint:** Post-launch (v1.3)

**Notificaciones:**
- Progreso semanal del hijo
- Logros obtenidos
- Alertas de bajo rendimiento
- Certificados generados

**Canales:**
- Email
- SMS (opcional)
- WhatsApp (opcional)

---

### F-P2-012: Classroom Management UI
**Módulo:** Teacher Portal
**Esfuerzo:** 35 horas
**Sprint:** Post-launch (v1.3)

**Features:**
- Crear/editar classrooms
- Asignar estudiantes
- Asignar ejercicios masivamente
- Calificar submissions
- Exportar reportes

---

### F-P2-013: Adaptive Learning (AI)
**Módulo:** Educación
**Esfuerzo:** 80 horas
**Sprint:** Post-launch (v2.0)

**Features:**
- Detección de fortalezas/debilidades
- Recomendaciones personalizadas
- Ajuste de dificultad automático
- Learning paths adaptativos

---

### F-P2-014: Peer Challenges
**Módulo:** Social
**Esfuerzo:** 25 horas
**Sprint:** Post-launch (v1.2)

**Features:**
- Desafiar a amigos (1v1)
- Duelos de ejercicios
- Leaderboards de duelos
- Recompensas por victorias

---

### F-P2-015: Guild/Team System
**Módulo:** Social
**Esfuerzo:** 40 horas
**Sprint:** Post-launch (v1.2)

**Features:**
- Crear guilds (equipos)
- Invitar miembros
- Desafíos de guild
- Leaderboard de guilds
- Chat de guild

---

### F-P2-016: Voice Notes (Ejercicios)
**Módulo:** Educación
**Esfuerzo:** 20 horas
**Sprint:** Post-launch (v1.4)

**Features:**
- Grabar notas de voz
- Transcripción automática (Speech-to-Text)
- Validación de respuestas orales
- Ejercicios de comprensión auditiva

---

### F-P2-017: Offline Mode (Mobile)
**Módulo:** Mobile App
**Esfuerzo:** 50 horas
**Sprint:** Post-launch (v2.0)

**Features:**
- Descargar módulos para offline
- Sincronización automática
- Progreso guardado localmente
- Ejercicios disponibles sin conexión

---

### F-P2-018: Gamification Store
**Módulo:** Gamificación
**Esfuerzo:** 35 horas
**Sprint:** Post-launch (v1.5)

**Features:**
- Tienda de power-ups
- Compra de avatares
- Compra de badges especiales
- Economía ML Coins

---

## FEATURES P3 - BACKLOG (POST-LANZAMIENTO)

### Módulo 5: Producción de Textos (3 mecánicas)
**Esfuerzo:** 90 horas
**Sprint:** v1.6
**Prioridad:** P3

**Mecánicas:**
1. Diario Multimedia Interactivo (30h)
2. Cómic Digital de 6 Viñetas (30h)
3. Video-Carta al Futuro (30h)

---

### OAuth / Social Login
**Esfuerzo:** 25 horas
**Sprint:** v1.2
**Prioridad:** P3

**Providers:**
- Google
- Facebook
- Microsoft
- Apple (para iOS)

---

### LTI Integration (LMS)
**Esfuerzo:** 40 horas
**Sprint:** v1.3
**Prioridad:** P3

**Plataformas:**
- Canvas
- Moodle
- Blackboard
- Google Classroom

---

### SCORM Compliance
**Esfuerzo:** 60 horas
**Sprint:** v1.4
**Prioridad:** P3

**Features:**
- Exportar módulos en SCORM 1.2
- Importar en cualquier LMS
- Tracking de progreso (SCORM API)

---

### Mobile Apps Nativas
**Esfuerzo:** 200 horas
**Sprint:** v2.0
**Prioridad:** P3

**Plataformas:**
- iOS (React Native)
- Android (React Native)

**Features:**
- Offline mode
- Push notifications
- Biometric login
- Native performance

---

### Analytics Dashboard (ML-based)
**Esfuerzo:** 100 horas
**Sprint:** v2.0
**Prioridad:** P3

**Features:**
- Predicción de churn
- Recomendaciones de intervención
- Análisis de patrones de aprendizaje
- ROI por estudiante

---

### Multi-language Support (i18n)
**Esfuerzo:** 80 horas
**Sprint:** v1.7
**Prioridad:** P3

**Idiomas:**
- Español (MX)
- Inglés (US)
- Portugués (BR)
- Francés (opcional)

---

### White-label System
**Esfuerzo:** 120 horas
**Sprint:** v2.1
**Prioridad:** P3

**Features:**
- Personalización de branding por tenant
- Colores, logos, dominios custom
- Contenido personalizado
- Pricing tiers

---

## RESUMEN CONSOLIDADO

### Por Prioridad

| Prioridad | Cantidad | Esfuerzo Total | Costo Estimado | Timeline |
|-----------|----------|----------------|----------------|----------|
| P0 | 7 | 30.5h | $4,575 | Sprint 0 (1 sem) |
| P1 | 12 | 187h | $28,050 | Sprints 1-4 (4 sem) |
| P2 | 18 | 503h | $75,450 | Sprints 5-6 + v1.x (12 sem) |
| P3 | 25+ | 795h | $119,250 | v1.x - v2.x (26+ sem) |
| **TOTAL** | **62+** | **1,515.5h** | **$227,325** | **43+ semanas** |

### MVP Mínimo (P0 + P1)
- **Features:** 19
- **Esfuerzo:** 217.5 horas
- **Costo:** $32,625
- **Timeline:** 5 semanas

### MVP Completo (P0 + P1 + P2 críticos)
- **Features:** 25
- **Esfuerzo:** 360 horas
- **Costo:** $54,000
- **Timeline:** 7 semanas

---

## PRIORIZACIÓN SUGERIDA

### Must-Have (Producción)
- ✅ Todos los P0 (bloqueadores)
- ✅ Email verification
- ✅ Rate limiting
- ✅ Redis cache
- ✅ Code splitting
- ✅ Achievements auto-detect

### Should-Have (v1.1)
- Educational validators completos
- Digital certificates
- Leaderboards en tiempo real
- Missions system
- Mecánicas Módulo 2

### Could-Have (v1.2+)
- OAuth login
- Mobile apps
- Teacher analytics avanzado
- Adaptive learning AI
- Mecánicas Módulos 3-4-5

### Won't-Have (v2.0+)
- White-label system
- Multi-language completo
- SCORM compliance
- Analytics ML-based

---

**Preparado por:** Product Manager
**Contacto:** [Asignar]
**Última actualización:** 27 de Octubre, 2025
**Versión:** 2.0 - FEATURES ROADMAP
