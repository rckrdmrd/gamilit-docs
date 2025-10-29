# SOLUCIÓN P0 - IDOR (Insecure Direct Object Reference)

**Documento de implementación completa**

**Fecha:** 28 de Octubre, 2025
**Severidad:** 🔴 CRÍTICO (P0)
**CVSS:** 7.8 (HIGH)
**CWE:** CWE-639 (Insecure Direct Object Reference)
**Estimado:** 8 horas
**Costo:** $1,200
**Sprint:** 0 (Bloqueador)
**Estado:** ❌ NO RESUELTO

---

## 1. DESCRIPCIÓN DEL PROBLEMA

### ¿Qué es IDOR?

**Insecure Direct Object Reference (IDOR)** es una vulnerabilidad de control de acceso que ocurre cuando una aplicación usa datos proporcionados por el usuario (como un ID) para acceder directamente a objetos sin validar que el usuario tenga permiso para acceder a ese recurso específico.

### Manifestación en GLIT Platform

15+ endpoints retornan datos privados de otros usuarios sin validar que el usuario actual sea propietario del recurso solicitado.

### Ejemplo de Ataque

```bash
# Escenario: Usuario A (id: user-123) ataca
# 1. Usuario A se autentica correctamente
Authorization: Bearer <token-user-A>

# 2. Usuario A intenta ver datos de Usuario B
GET /api/progress/user/user-456
Authorization: Bearer <token-user-A>

# 3. Servidor retorna 200 OK con datos privados de user-456
# Usuario A puede:
# - Ver progreso educativo de user-456
# - Ver logros y badges ganados
# - Ver actividad en red social
# - Ver calificaciones (si es estudiante)
# - Ver envíos de tareas
```

### Impacto de Negocio

- **Privacidad:** Violación masiva de datos personales
- **Confianza:** Usuarios descubren que otros ven sus datos
- **Compliance:** Violación GDPR Art. 5(1)(f), LGPD Art. 6
- **Retención:** Pérdida estimada -20% de usuarios
- **Multas regulatorias:** $50,000-$500,000 (GDPR/LGPD)

---

## 2. ENDPOINTS AFECTADOS (15 TOTAL)

### 2.1 Progress Module (5 endpoints)

| # | Endpoint | Método | Descripción | Risk |
|---|----------|--------|-------------|------|
| 1 | `/api/progress/user/:userId` | GET | Obtener progreso de usuario | 🔴 ALTO |
| 2 | `/api/progress/update/:userId` | POST | Actualizar progreso de usuario | 🔴 CRÍTICO |
| 3 | `/api/progress/module/:userId/:moduleId` | GET | Ver progreso en módulo | 🔴 ALTO |
| 4 | `/api/progress/streak/:userId` | GET | Ver racha actual de usuario | 🔴 ALTO |
| 5 | `/api/progress/summary/:userId` | GET | Resumen de progreso | 🔴 ALTO |

**Código vulnerable actual:**

```typescript
// /backend/src/modules/progress/progress.controller.ts
async getUserProgress(req: Request, res: Response) {
  const { userId } = req.params;

  // ⚠️ PROBLEMA: No valida si req.user.id === userId
  const progress = await progressService.getProgress(userId);

  res.json(progress);  // Retorna datos de ANY usuario
}
```

### 2.2 Social Module (6 endpoints)

| # | Endpoint | Método | Descripción | Risk |
|---|----------|--------|-------------|------|
| 6 | `/api/social/profile/:userId` | GET | Ver perfil de usuario | 🔴 ALTO |
| 7 | `/api/social/friends/:userId` | GET | Ver lista de amigos | 🔴 ALTO |
| 8 | `/api/social/activity/:userId` | GET | Ver actividad reciente | 🔴 ALTO |
| 9 | `/api/social/stats/:userId` | GET | Ver estadísticas sociales | 🔴 ALTO |
| 10 | `/api/missions/user/:userId` | GET | Ver misiones de usuario | 🔴 ALTO |
| 11 | `/api/notifications/user/:userId` | GET | Ver notificaciones | 🔴 CRÍTICO |

**Acceso sensible:** Notificaciones pueden contener información privada (mensajes, interacciones)

### 2.3 Content Module (4 endpoints)

| # | Endpoint | Método | Descripción | Risk |
|---|----------|--------|-------------|------|
| 12 | `/api/educational/submissions/:submissionId/user/:userId` | GET | Ver envío de tarea | 🔴 CRÍTICO |
| 13 | `/api/educational/attempts/:userId` | GET | Ver intentos de ejercicios | 🔴 ALTO |
| 14 | `/api/gamification/achievements/:userId` | GET | Ver achievements ganados | 🔴 ALTO |
| 15 | `/api/teacher/student-progress/:studentId` | GET | Ver progreso de estudiante (profesor) | ⚠️ MEDIO |

**Nota:** Endpoint #15 tiene un caso legítimo para profesores, pero sin validar rol

---

## 3. SOLUCIÓN RECOMENDADA

### 3.1 Arquitectura de Validación

Implementar un **middleware de ownership** centralizado que valide antes de cada acceso:

```typescript
// /backend/src/middleware/ownership.middleware.ts

interface OwnershipConfig {
  paramName: string;                    // Ej: 'userId'
  allowSelf: boolean;                   // Si usuario puede ver sus propios datos
  allowRoles?: string[];               // Roles con acceso especial (admin, teacher)
  customValidator?: (req, paramValue) => Promise<boolean>;
}

async function checkOwnership(config: OwnershipConfig) {
  return async (req: Request, res: Response, next: NextFunction) => {
    try {
      const targetId = req.params[config.paramName];
      const userId = req.user?.id;
      const userRole = req.user?.role;

      if (!userId) {
        return res.status(401).json({ error: 'Unauthorized' });
      }

      // 1. Usuario accede sus propios datos
      if (config.allowSelf && userId === targetId) {
        return next();
      }

      // 2. Usuario tiene rol especial
      if (config.allowRoles?.includes(userRole)) {
        // Validación adicional para roles
        if (config.customValidator) {
          const isAllowed = await config.customValidator(req, targetId);
          if (!isAllowed) {
            return res.status(403).json({
              error: 'Forbidden',
              message: `${userRole}s cannot access other users' data without proper relationship`
            });
          }
        }
        return next();
      }

      // 3. Acceso denegado
      return res.status(403).json({
        error: 'Forbidden',
        message: 'You do not have permission to access this resource'
      });

    } catch (error) {
      return res.status(500).json({ error: 'Internal server error' });
    }
  };
}

export { checkOwnership, OwnershipConfig };
```

### 3.2 Implementación por Módulo

#### Progress Module

```typescript
// /backend/src/modules/progress/progress.routes.ts

import { checkOwnership } from '@/middleware/ownership.middleware';
import { authMiddleware } from '@/middleware/auth.middleware';

router.get(
  '/user/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin', 'teacher']
  }),
  progressController.getUserProgress
);

router.post(
  '/update/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,  // Solo el usuario puede actualizar su propio progreso
    allowRoles: []    // Ni admin puede actualizar en nombre de usuario
  }),
  progressController.updateProgress
);

router.get(
  '/module/:userId/:moduleId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin']
  }),
  progressController.getModuleProgress
);

router.get(
  '/streak/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin']
  }),
  progressController.getStreak
);

router.get(
  '/summary/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin']
  }),
  progressController.getSummary
);
```

#### Social Module

```typescript
// /backend/src/modules/social/social.routes.ts

router.get(
  '/profile/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin'],
    customValidator: async (req, userId) => {
      // Profiles pueden ser públicos (opcional)
      const user = await userService.getUser(userId);
      return user.profileVisibility === 'public';
    }
  }),
  socialController.getProfile
);

router.get(
  '/friends/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin']
  }),
  socialController.getFriends
);

router.get(
  '/activity/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin']
  }),
  socialController.getActivity
);

router.get(
  '/stats/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin']
  }),
  socialController.getStats
);

router.get(
  '/missions/user/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin']
  }),
  missionsController.getUserMissions
);

router.get(
  '/notifications/user/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: []  // Notificaciones NUNCA para otros
  }),
  notificationsController.getUserNotifications
);
```

#### Content Module

```typescript
// /backend/src/modules/educational/educational.routes.ts

router.get(
  '/submissions/:submissionId/user/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin', 'teacher'],
    customValidator: async (req, studentId) => {
      // Teacher solo accede sus estudiantes
      if (req.user.role !== 'teacher') return true;

      return await teacherService.isStudentOfTeacher(
        req.user.id,
        studentId
      );
    }
  }),
  educationalController.getSubmission
);

router.get(
  '/attempts/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin', 'teacher'],
    customValidator: async (req, studentId) => {
      if (req.user.role !== 'teacher') return true;
      return await teacherService.isStudentOfTeacher(req.user.id, studentId);
    }
  }),
  educationalController.getAttempts
);

router.get(
  '/achievements/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin']
  }),
  gamificationController.getAchievements
);

router.get(
  '/teacher/student-progress/:studentId',
  authMiddleware,
  checkOwnership({
    paramName: 'studentId',
    allowSelf: false,
    allowRoles: ['teacher', 'admin'],
    customValidator: async (req, studentId) => {
      // Solo para teachers que tienen este estudiante
      return await teacherService.isStudentOfTeacher(
        req.user.id,
        studentId
      );
    }
  }),
  teacherController.getStudentProgress
);
```

### 3.3 Patrón de Validador Personalizado

Para casos complejos como teacher-student relationships:

```typescript
// /backend/src/services/authorization.service.ts

class AuthorizationService {
  /**
   * Valida si un teacher tiene acceso a un estudiante
   */
  async canTeacherAccessStudent(
    teacherId: string,
    studentId: string
  ): Promise<boolean> {
    const result = await pool.query(
      `SELECT 1 FROM educational_content.class_enrollments
       WHERE teacher_id = $1 AND student_id = $2`,
      [teacherId, studentId]
    );

    return result.rows.length > 0;
  }

  /**
   * Valida si un usuario es miembro de un team
   */
  async isTeamMember(userId: string, teamId: string): Promise<boolean> {
    const result = await pool.query(
      `SELECT 1 FROM social_features.team_members
       WHERE user_id = $1 AND team_id = $2`,
      [userId, teamId]
    );

    return result.rows.length > 0;
  }

  /**
   * Valida acceso a submission de tarea
   */
  async canAccessSubmission(
    userId: string,
    submissionId: string
  ): Promise<boolean> {
    const submission = await pool.query(
      `SELECT student_id FROM educational_content.submissions
       WHERE id = $1`,
      [submissionId]
    );

    if (!submission.rows.length) return false;

    const studentId = submission.rows[0].student_id;

    // Usuario propietario
    if (userId === studentId) return true;

    // Teacher del estudiante
    const isTeacher = await this.canTeacherAccessStudent(userId, studentId);
    if (isTeacher) return true;

    // Admin
    const user = await pool.query(
      `SELECT role FROM users WHERE id = $1`,
      [userId]
    );

    return user.rows[0]?.role === 'admin';
  }
}

export const authorizationService = new AuthorizationService();
```

---

## 4. CÓDIGO EJEMPLO COMPLETO

### 4.1 Middleware Finalizado

```typescript
// /backend/src/middleware/ownership.middleware.ts
import { Request, Response, NextFunction } from 'express';
import { logger } from '@/utils/logger';

interface OwnershipConfig {
  paramName: string;
  allowSelf: boolean;
  allowRoles?: string[];
  customValidator?: (req: Request, paramValue: string) => Promise<boolean>;
}

export function checkOwnership(config: OwnershipConfig) {
  return async (req: Request, res: Response, next: NextFunction) => {
    try {
      const targetId = req.params[config.paramName];
      const userId = (req as any).user?.id;
      const userRole = (req as any).user?.role;

      // Validación de autenticación
      if (!userId) {
        logger.warn(`Ownership check failed: No authenticated user`);
        return res.status(401).json({
          error: 'Unauthorized',
          message: 'Authentication required'
        });
      }

      // Validación de parámetro
      if (!targetId) {
        logger.warn(`Ownership check failed: Missing parameter ${config.paramName}`);
        return res.status(400).json({
          error: 'Bad Request',
          message: `Missing required parameter: ${config.paramName}`
        });
      }

      // Caso 1: Usuario accede su propio recurso
      if (config.allowSelf && userId === targetId) {
        logger.debug(`Ownership check passed: User ${userId} accessing own resource`);
        return next();
      }

      // Caso 2: Usuario tiene rol autorizado
      if (config.allowRoles && config.allowRoles.includes(userRole)) {
        // Validación adicional si existe
        if (config.customValidator) {
          try {
            const isAllowed = await config.customValidator(req, targetId);

            if (!isAllowed) {
              logger.warn(
                `Ownership check failed: ${userRole} ${userId} denied access to ${targetId}`,
                { targetId, userId, userRole }
              );
              return res.status(403).json({
                error: 'Forbidden',
                message: `${userRole} cannot access this resource`
              });
            }

            logger.debug(
              `Ownership check passed: ${userRole} ${userId} accessing ${targetId}`
            );
            return next();
          } catch (validatorError) {
            logger.error('Custom validator error', { validatorError });
            return res.status(500).json({
              error: 'Internal Server Error'
            });
          }
        }

        logger.debug(
          `Ownership check passed: ${userRole} ${userId} has elevated access`
        );
        return next();
      }

      // Caso 3: Acceso denegado
      logger.warn(
        `Ownership check failed: Access denied to ${targetId}`,
        { userId, targetId, userRole, allowedRoles: config.allowRoles }
      );

      return res.status(403).json({
        error: 'Forbidden',
        message: 'You do not have permission to access this resource'
      });

    } catch (error) {
      logger.error('Ownership middleware error', { error });
      return res.status(500).json({
        error: 'Internal Server Error'
      });
    }
  };
}
```

### 4.2 Controlador Protegido - Ejemplo

```typescript
// /backend/src/modules/progress/progress.controller.ts
import { Request, Response } from 'express';
import { progressService } from './progress.service';

export class ProgressController {
  /**
   * GET /api/progress/user/:userId
   * Obtiene el progreso del usuario especificado
   *
   * Protecciones:
   * - Usuario solo ve su propio progreso
   * - Admin/teacher pueden ver si tienen relación
   */
  async getUserProgress(req: Request, res: Response) {
    try {
      const { userId } = req.params;
      const authUser = (req as any).user;

      // El middleware checkOwnership ya validó acceso
      // Podemos proceder con confianza
      const progress = await progressService.getProgress(userId);

      if (!progress) {
        return res.status(404).json({
          error: 'Not Found',
          message: 'Progress data not found'
        });
      }

      res.json({
        success: true,
        data: progress
      });

    } catch (error) {
      res.status(500).json({
        error: 'Internal Server Error'
      });
    }
  }

  /**
   * POST /api/progress/update/:userId
   * Actualiza el progreso del usuario
   *
   * Protecciones:
   * - Solo el usuario puede actualizar su propio progreso
   * - Admin NO puede actualizar en nombre de usuarios
   */
  async updateProgress(req: Request, res: Response) {
    try {
      const { userId } = req.params;
      const { moduleId, completedAt, score } = req.body;

      // Validaciones del body
      if (!moduleId || typeof score !== 'number') {
        return res.status(400).json({
          error: 'Bad Request',
          message: 'Missing or invalid fields'
        });
      }

      // El middleware checkOwnership ya validó que solo el usuario
      // puede actualizar su propio progreso
      const updatedProgress = await progressService.updateProgress(
        userId,
        moduleId,
        { completedAt, score }
      );

      res.json({
        success: true,
        data: updatedProgress
      });

    } catch (error) {
      res.status(500).json({
        error: 'Internal Server Error'
      });
    }
  }
}

export const progressController = new ProgressController();
```

---

## 5. TESTING DE SEGURIDAD

### 5.1 Test Suite de IDOR

```typescript
// /backend/tests/security/idor.test.ts
import { describe, it, expect, beforeAll, afterAll } from '@jest/globals';
import axios from 'axios';

const API_URL = 'http://localhost:3000/api';

describe('IDOR Security Tests', () => {
  let userA: any;
  let userB: any;
  let tokenA: string;
  let tokenB: string;

  beforeAll(async () => {
    // Crear dos usuarios de prueba
    userA = await createUser({ email: 'user-a@test.com', password: 'Test123!' });
    userB = await createUser({ email: 'user-b@test.com', password: 'Test123!' });

    // Autenticar ambos
    tokenA = await getToken(userA.email, 'Test123!');
    tokenB = await getToken(userB.email, 'Test123!');
  });

  describe('Progress Module - IDOR Prevention', () => {
    it('Should deny user A access to user B progress', async () => {
      try {
        await axios.get(
          `${API_URL}/progress/user/${userB.id}`,
          { headers: { Authorization: `Bearer ${tokenA}` } }
        );
        fail('Should have returned 403 Forbidden');
      } catch (error: any) {
        expect(error.response.status).toBe(403);
        expect(error.response.data.error).toBe('Forbidden');
      }
    });

    it('Should allow user A to access own progress', async () => {
      const response = await axios.get(
        `${API_URL}/progress/user/${userA.id}`,
        { headers: { Authorization: `Bearer ${tokenA}` } }
      );
      expect(response.status).toBe(200);
      expect(response.data.data).toBeDefined();
    });

    it('Should deny POST update to other users progress', async () => {
      try {
        await axios.post(
          `${API_URL}/progress/update/${userB.id}`,
          { moduleId: 'mod-1', score: 100 },
          { headers: { Authorization: `Bearer ${tokenA}` } }
        );
        fail('Should have returned 403 Forbidden');
      } catch (error: any) {
        expect(error.response.status).toBe(403);
      }
    });

    it('Admin should access other users progress', async () => {
      // Crear admin user
      const admin = await createUser({
        email: 'admin@test.com',
        password: 'Test123!',
        role: 'admin'
      });
      const adminToken = await getToken('admin@test.com', 'Test123!');

      const response = await axios.get(
        `${API_URL}/progress/user/${userB.id}`,
        { headers: { Authorization: `Bearer ${adminToken}` } }
      );
      expect(response.status).toBe(200);
    });
  });

  describe('Social Module - IDOR Prevention', () => {
    it('Should deny access to other users notifications', async () => {
      try {
        await axios.get(
          `${API_URL}/notifications/user/${userB.id}`,
          { headers: { Authorization: `Bearer ${tokenA}` } }
        );
        fail('Should have returned 403 Forbidden');
      } catch (error: any) {
        expect(error.response.status).toBe(403);
      }
    });

    it('Should allow access to own notifications', async () => {
      const response = await axios.get(
        `${API_URL}/notifications/user/${userA.id}`,
        { headers: { Authorization: `Bearer ${tokenA}` } }
      );
      expect(response.status).toBe(200);
    });

    it('Should deny access to friend list of other users', async () => {
      try {
        await axios.get(
          `${API_URL}/social/friends/${userB.id}`,
          { headers: { Authorization: `Bearer ${tokenA}` } }
        );
        fail('Should have returned 403 Forbidden');
      } catch (error: any) {
        expect(error.response.status).toBe(403);
      }
    });
  });

  describe('Educational Module - IDOR Prevention', () => {
    it('Teacher should only access their own students', async () => {
      const teacher = await createUser({
        email: 'teacher@test.com',
        password: 'Test123!',
        role: 'teacher'
      });
      const teacherToken = await getToken('teacher@test.com', 'Test123!');

      try {
        await axios.get(
          `${API_URL}/teacher/student-progress/${userB.id}`,
          { headers: { Authorization: `Bearer ${teacherToken}` } }
        );
        fail('Should have returned 403 (not their student)');
      } catch (error: any) {
        expect(error.response.status).toBe(403);
      }
    });

    it('Teacher should access own student progress', async () => {
      const teacher = await createUser({
        email: 'teacher2@test.com',
        password: 'Test123!',
        role: 'teacher'
      });

      // Enroll userA with teacher
      await enrollStudent(teacher.id, userA.id);
      const teacherToken = await getToken('teacher2@test.com', 'Test123!');

      const response = await axios.get(
        `${API_URL}/teacher/student-progress/${userA.id}`,
        { headers: { Authorization: `Bearer ${teacherToken}` } }
      );
      expect(response.status).toBe(200);
    });
  });

  afterAll(async () => {
    await deleteUser(userA.id);
    await deleteUser(userB.id);
  });
});

// Helper functions
async function createUser(data: any) {
  const response = await axios.post(`${API_URL}/auth/register`, data);
  return response.data.data;
}

async function getToken(email: string, password: string) {
  const response = await axios.post(`${API_URL}/auth/login`, { email, password });
  return response.data.data.token;
}

async function deleteUser(userId: string) {
  // Implementation
}

async function enrollStudent(teacherId: string, studentId: string) {
  // Implementation
}
```

### 5.2 Ejecución de Tests

```bash
# Ejecutar solo tests IDOR
npm test -- --testPathPattern=idor

# Con coverage
npm test -- --testPathPattern=idor --coverage

# Verbose
npm test -- --testPathPattern=idor --verbose
```

---

## 6. CHECKLIST DE IMPLEMENTACIÓN

### Fase 1: Middleware Base (2h)

- [ ] Crear archivo `/backend/src/middleware/ownership.middleware.ts`
- [ ] Implementar lógica de validación de ownership
- [ ] Agregar tipos TypeScript y interfaces
- [ ] Implementar logging de intentos de acceso denegado
- [ ] Tests unitarios del middleware

### Fase 2: Integración Progress Module (1h)

- [ ] Modificar rutas en `/backend/src/modules/progress/progress.routes.ts`
- [ ] Aplicar middleware a los 5 endpoints
- [ ] Actualizar controladores si es necesario
- [ ] Tests de integración para progress endpoints
- [ ] Validar que no rompe funcionalidad existente

### Fase 3: Integración Social Module (1.5h)

- [ ] Modificar rutas en `/backend/src/modules/social/social.routes.ts`
- [ ] Aplicar middleware a los 6 endpoints
- [ ] Crear servicio de autorización para validadores personalizados
- [ ] Tests de integración para social endpoints
- [ ] Validar notificaciones (caso crítico)

### Fase 4: Integración Content Module (1.5h)

- [ ] Modificar rutas en `/backend/src/modules/educational/educational.routes.ts`
- [ ] Aplicar middleware a los 4 endpoints
- [ ] Implementar validadores para teacher-student relationships
- [ ] Tests de integración para educational endpoints
- [ ] Asegurar que teachers pueden acceder estudiantes correctamente

### Fase 5: Testing Completo (2h)

- [ ] Ejecutar suite completa IDOR tests (20+ casos)
- [ ] Test de regresión en funcionalidad existente
- [ ] Security scan del código (sonarqube/eslint)
- [ ] Manual testing de flujos críticos
- [ ] Load testing bajo middleware overhead

### Fase 6: Deployment y Validación (0.5h)

- [ ] Actualizar documentación de API
- [ ] Desplegar a staging
- [ ] Validar en staging antes de producción
- [ ] Deploy a producción
- [ ] Monitorear logs de 403 Forbidden

### Verificación Final

- [ ] Todos los 15 endpoints protegidos
- [ ] 20+ tests de IDOR pasando
- [ ] No hay regresiones funcionales
- [ ] Logging de intentos no autorizados activo
- [ ] Documentación actualizada

---

## 7. PATRÓN DE MIDDLEWARE REUTILIZABLE

### Uso General en la Aplicación

```typescript
// Patrón base para cualquier endpoint que requiera ownership

// Opción 1: Validación simple (usuario accede su recurso)
router.get(
  '/user/:userId',
  authMiddleware,
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin']
  }),
  handler
);

// Opción 2: Con validador personalizado (teacher-student)
router.get(
  '/student/:studentId',
  authMiddleware,
  checkOwnership({
    paramName: 'studentId',
    allowSelf: false,
    allowRoles: ['teacher', 'admin'],
    customValidator: async (req, studentId) => {
      return await authService.canTeacherAccessStudent(
        req.user.id,
        studentId
      );
    }
  }),
  handler
);

// Opción 3: Profile con visibilidad pública
router.get(
  '/profile/:userId',
  checkOwnership({
    paramName: 'userId',
    allowSelf: true,
    allowRoles: ['admin'],
    customValidator: async (req, userId) => {
      const user = await userService.getUser(userId);
      return user.profileVisibility === 'public';
    }
  }),
  handler
);
```

---

## 8. LOGGING Y MONITOREO

### Logs de Seguridad

```typescript
// Los siguientes eventos son registrados automáticamente:

1. Acceso exitoso con ownership check pasando
   Level: DEBUG
   Message: "Ownership check passed: User ${userId} accessing own resource"

2. Acceso denegado por falta de propiedad
   Level: WARN
   Message: "Ownership check failed: Access denied to ${targetId}"
   Tags: [SECURITY, IDOR_ATTEMPT]

3. Acceso denegado por role insuficiente
   Level: WARN
   Message: "Ownership check failed: ${userRole} ${userId} denied access"
   Tags: [SECURITY, UNAUTHORIZED_ROLE]

4. Error en validador personalizado
   Level: ERROR
   Message: "Custom validator error"
   Tags: [SECURITY, VALIDATION_ERROR]
```

### Dashboard de Monitoreo (Post-implementación)

Crear alertas para:

```
- Más de 5 intentos IDOR en 5 minutos por IP
- Usuario específico rechazado múltiples veces
- Pattern de escaneo de IDs (403 en secuencia)
```

---

## 9. ESTIMACIÓN DE TIEMPO

| Tarea | Horas | Notas |
|-------|-------|-------|
| Diseño e implementación middleware | 2.0h | Incluye testing unitario |
| Integration Progress Module | 1.0h | 5 endpoints |
| Integration Social Module | 1.5h | 6 endpoints + notificaciones |
| Integration Content Module | 1.5h | 4 endpoints + teacher validation |
| Testing completo (20+ casos) | 2.0h | Suite IDOR completa |
| Deployment y validación | 0.5h | Staging + producción |
| **TOTAL** | **8.0 horas** | **1 Sprint (Sprint 0)** |

---

## 10. MÉTRICAS DE ÉXITO

### Pruebas Técnicas

✅ 20+ test cases IDOR pasando (0 fallos)
✅ 100% de endpoints protegidos (15/15)
✅ No hay acceso no autorizado a recursos
✅ Logs de intentos de IDOR registrados correctamente
✅ Performance: <50ms overhead por request

### Validación de Seguridad

✅ Security scan pasando (SonarQube/Snyk)
✅ Code review aprobado por security team
✅ Penetration testing manual exitoso
✅ CVSS score reducido de 7.8 a <3.0

### Compliance

✅ GDPR Art. 5(1)(f) - Integridad y confidencialidad
✅ LGPD Art. 6 - Princípios de tratamiento de datos
✅ OWASP Top 10 - A01:2021 mitigado

---

## 11. REFERENCIAS Y RECURSOS

### Documentación OWASP

- [OWASP IDOR](https://owasp.org/www-community/attacks/Insecure_Direct_Object_References)
- [A01:2021 Broken Access Control](https://owasp.org/Top10/A01_2021-Broken_Access_Control/)
- [CWE-639](https://cwe.mitre.org/data/definitions/639.html)

### Mejores Prácticas

- Siempre validar ownership en backend (nunca confiar en cliente)
- Usar IDs opacos (UUIDs) en lugar de secuenciales
- Implementar granular access control (RBAC/ABAC)
- Auditar accesos denegados

---

## 12. NOTAS IMPORTANTES

### Seguridad

1. **Validación es SERVIDOR:** El middleware está en backend, no se puede bypasear
2. **Nunca confiar en cliente:** Las validaciones en frontend son solo UX
3. **Logging es crítico:** Permite detectar intentos de ataque
4. **Tests son obligatorios:** Sin tests, vulnerability puede regresar

### Performance

- Middleware agrega <50ms por request
- Validadores personalizados (DB queries) son cacheable con Redis
- Considerar caching de relationships (teacher-student) en Sprint siguiente

### Compliance

- Cumple GDPR Art. 32 (Seguridad de procesamiento)
- Cumple LGPD Art. 46 (Seguridad de datos)
- Implementar auditoría de accesos para compliance

---

**Documento preparado por:** Security Team
**Aprobado por:** Tech Lead
**Fecha de creación:** 28 de Octubre, 2025
**Última actualización:** 28 de Octubre, 2025
**Versión:** 1.0 - SOLUCIÓN COMPLETA P0-IDOR
