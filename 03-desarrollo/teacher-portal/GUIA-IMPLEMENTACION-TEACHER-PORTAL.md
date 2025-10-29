# Guia de Implementacion - Teacher Portal (EP009)

## Informacion General

**Epica:** EP009 - Teacher Portal
**Version:** 1.0
**Fecha:** 2025-10-28
**Status:** DRAFT

### Metricas del Proyecto

| Metrica | Valor |
|---------|-------|
| Story Points Totales | 80 SP |
| Historias de Usuario | 5 historias |
| Endpoints API | 29 endpoints |
| Duracion Estimada | 3 semanas (6 sprints) |
| Equipo Requerido | 2 Backend + 1 Frontend |

### Objetivos

El Teacher Portal permite a los profesores:

1. Gestionar classrooms (aulas virtuales) y estudiantes
2. Crear y asignar assignments (tareas, quizzes, proyectos)
3. Calificar submissions y proporcionar feedback
4. Monitorear progreso individual de estudiantes
5. Generar reportes y analytics de desempeno

---

## 1. Setup Inicial

### 1.1 Prerequisitos

**Backend:**
- Node.js >= 20.x LTS
- PostgreSQL 16
- Redis (para cache de analytics)
- TypeScript 5.x

**Frontend:**
- Node.js >= 20.x LTS
- React 18.x
- TypeScript 5.x

### 1.2 Dependencias

**Backend (NestJS/Express):**
```json
{
  "dependencies": {
    "express": "^4.18.2",
    "typescript": "^5.0.0",
    "@types/node": "^20.0.0",
    "pg": "^8.11.0",
    "prisma": "^5.0.0",
    "joi": "^17.9.0",
    "zod": "^3.22.0",
    "jsonwebtoken": "^9.0.2",
    "winston": "^3.10.0",
    "express-rate-limit": "^6.10.0",
    "isomorphic-dompurify": "^2.0.0",
    "redis": "^4.6.0",
    "bull": "^4.11.0",
    "pdfkit": "^0.14.0",
    "csv-writer": "^1.6.0"
  },
  "devDependencies": {
    "jest": "^29.6.0",
    "@types/jest": "^29.5.0",
    "supertest": "^6.3.3",
    "eslint": "^8.45.0",
    "prettier": "^3.0.0"
  }
}
```

**Frontend (React):**
```json
{
  "dependencies": {
    "react": "^19.2.0",
    "react-dom": "^19.2.0",
    "typescript": "^5.0.0",
    "zustand": "^4.4.0",
    "react-hook-form": "^7.45.0",
    "zod": "^3.22.0",
    "@tiptap/react": "^2.1.0",
    "@tiptap/starter-kit": "^2.1.0",
    "recharts": "^2.8.0",
    "axios": "^1.5.0",
    "date-fns": "^2.30.0"
  },
  "devDependencies": {
    "vite": "^4.4.0",
    "vitest": "^0.34.0",
    "@testing-library/react": "^14.0.0",
    "@testing-library/jest-dom": "^6.0.0",
    "playwright": "^1.37.0",
    "tailwindcss": "^3.3.0",
    "eslint": "^8.45.0",
    "prettier": "^3.0.0"
  }
}
```

### 1.3 Variables de Entorno

```env
# .env
# Database
DATABASE_URL=postgresql://user:password@localhost:5432/glit_db
DB_HOST=localhost
DB_PORT=5432
DB_NAME=glit_db
DB_USER=glit_user
DB_PASSWORD=your_password

# Redis
REDIS_URL=redis://localhost:6379
REDIS_HOST=localhost
REDIS_PORT=6379

# JWT
JWT_SECRET=your_jwt_secret_key_here
JWT_EXPIRATION=24h

# Rate Limiting
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100

# Email (para notificaciones)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your_email@gmail.com
SMTP_PASSWORD=your_app_password

# Frontend URL (para CORS)
FRONTEND_URL=http://localhost:3000

# Node Environment
NODE_ENV=development
```

### 1.4 Instalacion

```bash
# Backend
cd backend
npm install
npx prisma generate
npx prisma migrate dev

# Frontend
cd frontend
npm install

# Redis (Docker)
docker run -d --name redis-glit -p 6379:6379 redis:7-alpine
```

---

## 2. Backend Implementation

### 2.1 Estructura de Carpetas

```
backend/
├── src/
│   ├── config/
│   │   ├── database.ts
│   │   ├── redis.ts
│   │   └── rate-limit.ts
│   ├── middleware/
│   │   ├── auth.middleware.ts
│   │   ├── role.middleware.ts
│   │   ├── ownership.middleware.ts
│   │   └── rate-limit.middleware.ts
│   ├── modules/
│   │   ├── teacher/
│   │   │   ├── controllers/
│   │   │   │   ├── classroom.controller.ts
│   │   │   │   ├── assignment.controller.ts
│   │   │   │   ├── grading.controller.ts
│   │   │   │   ├── progress.controller.ts
│   │   │   │   └── analytics.controller.ts
│   │   │   ├── services/
│   │   │   │   ├── classroom.service.ts
│   │   │   │   ├── assignment.service.ts
│   │   │   │   ├── grading.service.ts
│   │   │   │   ├── progress.service.ts
│   │   │   │   ├── analytics.service.ts
│   │   │   │   ├── notification.service.ts
│   │   │   │   └── report.service.ts
│   │   │   ├── repositories/
│   │   │   │   ├── classroom.repository.ts
│   │   │   │   ├── assignment.repository.ts
│   │   │   │   └── submission.repository.ts
│   │   │   ├── validators/
│   │   │   │   ├── classroom.validator.ts
│   │   │   │   ├── assignment.validator.ts
│   │   │   │   └── grading.validator.ts
│   │   │   └── routes/
│   │   │       └── teacher.routes.ts
│   ├── utils/
│   │   ├── sanitizer.ts
│   │   ├── cache.ts
│   │   ├── logger.ts
│   │   └── error-handler.ts
│   ├── types/
│   │   ├── classroom.types.ts
│   │   ├── assignment.types.ts
│   │   └── common.types.ts
│   └── app.ts
├── prisma/
│   ├── schema.prisma
│   └── migrations/
├── tests/
│   ├── unit/
│   ├── integration/
│   └── e2e/
├── package.json
└── tsconfig.json
```

### 2.2 Controllers

#### 2.2.1 Classroom Controller

```typescript
// src/modules/teacher/controllers/classroom.controller.ts
import { Request, Response, NextFunction } from 'express';
import { ClassroomService } from '../services/classroom.service';
import { classroomCreateSchema, classroomUpdateSchema } from '../validators/classroom.validator';
import { AppError } from '../../../utils/error-handler';

export class ClassroomController {
  constructor(private classroomService: ClassroomService) {}

  async create(req: Request, res: Response, next: NextFunction) {
    try {
      const { error, value } = classroomCreateSchema.validate(req.body);
      if (error) {
        throw new AppError(error.message, 400);
      }

      const classroom = await this.classroomService.create({
        ...value,
        teacher_id: req.user.id,
      });

      res.status(201).json({
        success: true,
        data: classroom,
      });
    } catch (err) {
      next(err);
    }
  }

  async list(req: Request, res: Response, next: NextFunction) {
    try {
      const { page = 1, limit = 25, is_active, subject, grade_level } = req.query;

      const result = await this.classroomService.list({
        teacher_id: req.user.id,
        page: Number(page),
        limit: Number(limit),
        is_active: is_active === 'true',
        subject: subject as string,
        grade_level: grade_level as string,
      });

      res.json({
        success: true,
        data: result.data,
        meta: result.meta,
      });
    } catch (err) {
      next(err);
    }
  }

  async getById(req: Request, res: Response, next: NextFunction) {
    try {
      const { id } = req.params;
      const classroom = await this.classroomService.getById(id, req.user.id);

      if (!classroom) {
        throw new AppError('Classroom not found', 404);
      }

      res.json({
        success: true,
        data: classroom,
      });
    } catch (err) {
      next(err);
    }
  }

  async update(req: Request, res: Response, next: NextFunction) {
    try {
      const { id } = req.params;
      const { error, value } = classroomUpdateSchema.validate(req.body);

      if (error) {
        throw new AppError(error.message, 400);
      }

      const classroom = await this.classroomService.update(id, value, req.user.id);

      res.json({
        success: true,
        data: classroom,
      });
    } catch (err) {
      next(err);
    }
  }

  async delete(req: Request, res: Response, next: NextFunction) {
    try {
      const { id } = req.params;
      await this.classroomService.softDelete(id, req.user.id);

      res.json({
        success: true,
        message: 'Classroom deleted successfully',
      });
    } catch (err) {
      next(err);
    }
  }

  async addStudents(req: Request, res: Response, next: NextFunction) {
    try {
      const { id } = req.params;
      const { student_ids } = req.body;

      if (!Array.isArray(student_ids) || student_ids.length === 0) {
        throw new AppError('student_ids must be a non-empty array', 400);
      }

      const result = await this.classroomService.addStudents(
        id,
        student_ids,
        req.user.id
      );

      res.json({
        success: true,
        data: result,
      });
    } catch (err) {
      next(err);
    }
  }

  async removeStudent(req: Request, res: Response, next: NextFunction) {
    try {
      const { id, studentId } = req.params;
      await this.classroomService.removeStudent(id, studentId, req.user.id);

      res.json({
        success: true,
        message: 'Student removed successfully',
      });
    } catch (err) {
      next(err);
    }
  }
}
```

#### 2.2.2 Assignment Controller

```typescript
// src/modules/teacher/controllers/assignment.controller.ts
import { Request, Response, NextFunction } from 'express';
import { AssignmentService } from '../services/assignment.service';
import { assignmentCreateSchema, assignmentUpdateSchema } from '../validators/assignment.validator';
import { AppError } from '../../../utils/error-handler';
import { sanitizeHTML } from '../../../utils/sanitizer';

export class AssignmentController {
  constructor(private assignmentService: AssignmentService) {}

  async create(req: Request, res: Response, next: NextFunction) {
    try {
      const { error, value } = assignmentCreateSchema.validate(req.body);
      if (error) {
        throw new AppError(error.message, 400);
      }

      // Sanitize HTML content
      if (value.description) {
        value.description = sanitizeHTML(value.description);
      }
      if (value.instructions) {
        value.instructions = sanitizeHTML(value.instructions);
      }

      const assignment = await this.assignmentService.create({
        ...value,
        teacher_id: req.user.id,
      });

      res.status(201).json({
        success: true,
        data: assignment,
      });
    } catch (err) {
      next(err);
    }
  }

  async list(req: Request, res: Response, next: NextFunction) {
    try {
      const {
        page = 1,
        limit = 25,
        status,
        type,
        classroom_id,
        search,
      } = req.query;

      const result = await this.assignmentService.list({
        teacher_id: req.user.id,
        page: Number(page),
        limit: Number(limit),
        status: status as string,
        type: type as string,
        classroom_id: classroom_id as string,
        search: search as string,
      });

      res.json({
        success: true,
        data: result.data,
        meta: result.meta,
      });
    } catch (err) {
      next(err);
    }
  }

  async getById(req: Request, res: Response, next: NextFunction) {
    try {
      const { id } = req.params;
      const assignment = await this.assignmentService.getByIdWithStats(
        id,
        req.user.id
      );

      if (!assignment) {
        throw new AppError('Assignment not found', 404);
      }

      res.json({
        success: true,
        data: assignment,
      });
    } catch (err) {
      next(err);
    }
  }

  async update(req: Request, res: Response, next: NextFunction) {
    try {
      const { id } = req.params;
      const { error, value } = assignmentUpdateSchema.validate(req.body);

      if (error) {
        throw new AppError(error.message, 400);
      }

      // Sanitize HTML
      if (value.description) {
        value.description = sanitizeHTML(value.description);
      }
      if (value.instructions) {
        value.instructions = sanitizeHTML(value.instructions);
      }

      const assignment = await this.assignmentService.update(
        id,
        value,
        req.user.id
      );

      res.json({
        success: true,
        data: assignment,
      });
    } catch (err) {
      next(err);
    }
  }

  async assignToClassrooms(req: Request, res: Response, next: NextFunction) {
    try {
      const { id } = req.params;
      const { classroom_ids, due_date } = req.body;

      if (!Array.isArray(classroom_ids) || classroom_ids.length === 0) {
        throw new AppError('classroom_ids must be a non-empty array', 400);
      }

      const result = await this.assignmentService.assignToClassrooms(
        id,
        classroom_ids,
        req.user.id,
        due_date
      );

      res.json({
        success: true,
        data: result,
      });
    } catch (err) {
      next(err);
    }
  }

  async getSubmissions(req: Request, res: Response, next: NextFunction) {
    try {
      const { id } = req.params;
      const { status, classroom_id, page = 1, limit = 25 } = req.query;

      const result = await this.assignmentService.getSubmissions(id, {
        status: status as string,
        classroom_id: classroom_id as string,
        page: Number(page),
        limit: Number(limit),
        teacher_id: req.user.id,
      });

      res.json({
        success: true,
        data: result.data,
        meta: result.meta,
      });
    } catch (err) {
      next(err);
    }
  }
}
```

#### 2.2.3 Grading Controller

```typescript
// src/modules/teacher/controllers/grading.controller.ts
import { Request, Response, NextFunction } from 'express';
import { GradingService } from '../services/grading.service';
import { NotificationService } from '../services/notification.service';
import { gradeSubmissionSchema } from '../validators/grading.validator';
import { AppError } from '../../../utils/error-handler';
import { sanitizeHTML } from '../../../utils/sanitizer';

export class GradingController {
  constructor(
    private gradingService: GradingService,
    private notificationService: NotificationService
  ) {}

  async getPendingQueue(req: Request, res: Response, next: NextFunction) {
    try {
      const {
        page = 1,
        limit = 25,
        classroom_id,
        assignment_id,
        student_id,
        sort = 'oldest',
      } = req.query;

      const result = await this.gradingService.getPendingQueue({
        teacher_id: req.user.id,
        page: Number(page),
        limit: Number(limit),
        classroom_id: classroom_id as string,
        assignment_id: assignment_id as string,
        student_id: student_id as string,
        sort: sort as string,
      });

      res.json({
        success: true,
        data: result.data,
        meta: result.meta,
      });
    } catch (err) {
      next(err);
    }
  }

  async getSubmissionDetails(req: Request, res: Response, next: NextFunction) {
    try {
      const { submissionId } = req.params;
      const submission = await this.gradingService.getSubmissionDetails(
        submissionId,
        req.user.id
      );

      if (!submission) {
        throw new AppError('Submission not found', 404);
      }

      res.json({
        success: true,
        data: submission,
      });
    } catch (err) {
      next(err);
    }
  }

  async gradeSubmission(req: Request, res: Response, next: NextFunction) {
    try {
      const { submissionId } = req.params;
      const { error, value } = gradeSubmissionSchema.validate(req.body);

      if (error) {
        throw new AppError(error.message, 400);
      }

      // Sanitize feedback HTML
      if (value.feedback) {
        value.feedback = sanitizeHTML(value.feedback);
      }

      const graded = await this.gradingService.gradeSubmission(
        submissionId,
        {
          ...value,
          graded_by: req.user.id,
        }
      );

      // Send notification if requested
      if (value.notify_student !== false) {
        await this.notificationService.sendGradeNotification({
          student_id: graded.student_id,
          assignment_title: graded.assignment_title,
          points_earned: graded.points_earned,
          max_points: graded.max_points,
          feedback: value.feedback,
        });
      }

      res.json({
        success: true,
        data: {
          submission_id: graded.id,
          points_earned: graded.points_earned,
          feedback: graded.feedback,
          status: graded.status,
          graded_at: graded.graded_at,
          graded_by: graded.graded_by,
          notification_sent: value.notify_student !== false,
        },
      });
    } catch (err) {
      next(err);
    }
  }

  async addFeedback(req: Request, res: Response, next: NextFunction) {
    try {
      const { submissionId } = req.params;
      const { feedback, notify_student = false } = req.body;

      if (!feedback) {
        throw new AppError('Feedback is required', 400);
      }

      const sanitizedFeedback = sanitizeHTML(feedback);
      const updated = await this.gradingService.addFeedback(
        submissionId,
        sanitizedFeedback,
        req.user.id
      );

      if (notify_student) {
        await this.notificationService.sendFeedbackNotification({
          student_id: updated.student_id,
          assignment_title: updated.assignment_title,
          feedback: sanitizedFeedback,
        });
      }

      res.json({
        success: true,
        data: {
          submission_id: updated.id,
          feedback: updated.feedback,
          updated_at: updated.updated_at,
          notification_sent: notify_student,
        },
      });
    } catch (err) {
      next(err);
    }
  }
}
```

### 2.3 Services

#### 2.3.1 Classroom Service

```typescript
// src/modules/teacher/services/classroom.service.ts
import { ClassroomRepository } from '../repositories/classroom.repository';
import { AppError } from '../../../utils/error-handler';
import { PaginationParams, PaginationResult } from '../../../types/common.types';
import { Classroom, ClassroomWithStats } from '../../../types/classroom.types';

export class ClassroomService {
  constructor(private classroomRepository: ClassroomRepository) {}

  async create(data: {
    teacher_id: string;
    name: string;
    description?: string;
    school_id?: string;
    grade_level?: string;
    subject?: string;
  }): Promise<Classroom> {
    if (!data.name || data.name.trim().length === 0) {
      throw new AppError('Classroom name is required', 400);
    }

    return this.classroomRepository.create(data);
  }

  async list(params: {
    teacher_id: string;
    page: number;
    limit: number;
    is_active?: boolean;
    subject?: string;
    grade_level?: string;
  }): Promise<PaginationResult<Classroom>> {
    const validLimits = [10, 25, 50, 100];
    if (!validLimits.includes(params.limit)) {
      throw new AppError('Invalid limit. Must be 10, 25, 50, or 100', 400);
    }

    return this.classroomRepository.findAll(params);
  }

  async getById(id: string, teacher_id: string): Promise<ClassroomWithStats | null> {
    const classroom = await this.classroomRepository.findByIdWithStats(id);

    if (!classroom) {
      return null;
    }

    if (classroom.teacher_id !== teacher_id) {
      throw new AppError('You do not have access to this classroom', 403);
    }

    return classroom;
  }

  async update(
    id: string,
    data: Partial<Classroom>,
    teacher_id: string
  ): Promise<Classroom> {
    const classroom = await this.classroomRepository.findById(id);

    if (!classroom) {
      throw new AppError('Classroom not found', 404);
    }

    if (classroom.teacher_id !== teacher_id) {
      throw new AppError('You do not have access to this classroom', 403);
    }

    return this.classroomRepository.update(id, data);
  }

  async softDelete(id: string, teacher_id: string): Promise<void> {
    const classroom = await this.classroomRepository.findById(id);

    if (!classroom) {
      throw new AppError('Classroom not found', 404);
    }

    if (classroom.teacher_id !== teacher_id) {
      throw new AppError('You do not have access to this classroom', 403);
    }

    await this.classroomRepository.softDelete(id);
  }

  async addStudents(
    classroom_id: string,
    student_ids: string[],
    teacher_id: string
  ): Promise<{ successful: string[]; failed: string[] }> {
    const classroom = await this.classroomRepository.findById(classroom_id);

    if (!classroom) {
      throw new AppError('Classroom not found', 404);
    }

    if (classroom.teacher_id !== teacher_id) {
      throw new AppError('You do not have access to this classroom', 403);
    }

    return this.classroomRepository.addStudents(classroom_id, student_ids);
  }

  async removeStudent(
    classroom_id: string,
    student_id: string,
    teacher_id: string
  ): Promise<void> {
    const classroom = await this.classroomRepository.findById(classroom_id);

    if (!classroom) {
      throw new AppError('Classroom not found', 404);
    }

    if (classroom.teacher_id !== teacher_id) {
      throw new AppError('You do not have access to this classroom', 403);
    }

    await this.classroomRepository.removeStudent(classroom_id, student_id);
  }
}
```

#### 2.3.2 Analytics Service

```typescript
// src/modules/teacher/services/analytics.service.ts
import { SubmissionRepository } from '../repositories/submission.repository';
import { CacheService } from '../../../utils/cache';
import { AppError } from '../../../utils/error-handler';

export class AnalyticsService {
  constructor(
    private submissionRepository: SubmissionRepository,
    private cacheService: CacheService
  ) {}

  async getClassroomAnalytics(
    classroom_id: string,
    teacher_id: string,
    options?: { start_date?: string; end_date?: string }
  ) {
    // Check cache first
    const cacheKey = `analytics:classroom:${classroom_id}:${options?.start_date}:${options?.end_date}`;
    const cached = await this.cacheService.get(cacheKey);

    if (cached) {
      return JSON.parse(cached);
    }

    // Verify teacher has access to classroom
    const hasAccess = await this.verifyTeacherClassroomAccess(
      teacher_id,
      classroom_id
    );
    if (!hasAccess) {
      throw new AppError('You do not have access to this classroom', 403);
    }

    // Calculate analytics
    const analytics = await this.calculateClassroomAnalytics(
      classroom_id,
      options
    );

    // Cache for 5 minutes
    await this.cacheService.set(cacheKey, JSON.stringify(analytics), 300);

    return analytics;
  }

  private async calculateClassroomAnalytics(
    classroom_id: string,
    options?: { start_date?: string; end_date?: string }
  ) {
    // Get all submissions for classroom
    const submissions = await this.submissionRepository.findByClassroom(
      classroom_id,
      options
    );

    // Overall performance
    const totalSubmissions = submissions.length;
    const gradedSubmissions = submissions.filter(s => s.status === 'graded');
    const averageGrade = gradedSubmissions.length > 0
      ? gradedSubmissions.reduce((sum, s) => sum + (s.points_earned / s.max_points * 100), 0) / gradedSubmissions.length
      : 0;

    // Grade distribution
    const gradeDistribution = this.calculateGradeDistribution(gradedSubmissions);

    // Top performers (top 5)
    const topPerformers = await this.getTopPerformers(classroom_id, 5);

    // At-risk students
    const atRiskStudents = await this.getAtRiskStudents(classroom_id);

    // Performance trend (last 12 weeks)
    const trend = await this.calculatePerformanceTrend(classroom_id, 12);

    return {
      overall_performance: {
        total_submissions: totalSubmissions,
        graded_submissions: gradedSubmissions.length,
        pending_grading: totalSubmissions - gradedSubmissions.length,
        average_grade: Math.round(averageGrade * 100) / 100,
      },
      grade_distribution: gradeDistribution,
      top_performers: topPerformers,
      at_risk_students: atRiskStudents,
      trend,
    };
  }

  private calculateGradeDistribution(submissions: any[]) {
    const ranges = {
      '90-100': 0,
      '80-89': 0,
      '70-79': 0,
      '60-69': 0,
      '0-59': 0,
    };

    submissions.forEach(sub => {
      const percentage = (sub.points_earned / sub.max_points) * 100;
      if (percentage >= 90) ranges['90-100']++;
      else if (percentage >= 80) ranges['80-89']++;
      else if (percentage >= 70) ranges['70-79']++;
      else if (percentage >= 60) ranges['60-69']++;
      else ranges['0-59']++;
    });

    const total = submissions.length;
    return Object.entries(ranges).map(([range, count]) => ({
      range,
      count,
      percentage: total > 0 ? Math.round((count / total) * 100 * 100) / 100 : 0,
    }));
  }

  private async getTopPerformers(classroom_id: string, limit: number) {
    // Query to get students with highest average grades
    // Implementation depends on your database structure
    return [];
  }

  private async getAtRiskStudents(classroom_id: string) {
    // Query to find students with avg_grade < 70% or completion_rate < 50%
    // Implementation depends on your database structure
    return [];
  }

  private async calculatePerformanceTrend(classroom_id: string, weeks: number) {
    // Calculate weekly average grades for last N weeks
    // Implementation depends on your database structure
    return [];
  }

  private async verifyTeacherClassroomAccess(
    teacher_id: string,
    classroom_id: string
  ): Promise<boolean> {
    // Verify teacher owns this classroom
    // Implementation depends on your database structure
    return true;
  }
}
```

### 2.4 Middleware

#### 2.4.1 Ownership Middleware

```typescript
// src/middleware/ownership.middleware.ts
import { Request, Response, NextFunction } from 'express';
import { AppError } from '../utils/error-handler';
import { ClassroomRepository } from '../modules/teacher/repositories/classroom.repository';
import { AssignmentRepository } from '../modules/teacher/repositories/assignment.repository';

export class OwnershipMiddleware {
  static verifyClassroomOwnership(classroomRepository: ClassroomRepository) {
    return async (req: Request, res: Response, next: NextFunction) => {
      try {
        const { id } = req.params;
        const teacher_id = req.user.id;

        const classroom = await classroomRepository.findById(id);

        if (!classroom) {
          throw new AppError('Classroom not found', 404);
        }

        if (classroom.teacher_id !== teacher_id) {
          throw new AppError(
            'You do not have permission to access this classroom',
            403
          );
        }

        next();
      } catch (error) {
        next(error);
      }
    };
  }

  static verifyAssignmentOwnership(assignmentRepository: AssignmentRepository) {
    return async (req: Request, res: Response, next: NextFunction) => {
      try {
        const { id } = req.params;
        const teacher_id = req.user.id;

        const assignment = await assignmentRepository.findById(id);

        if (!assignment) {
          throw new AppError('Assignment not found', 404);
        }

        if (assignment.teacher_id !== teacher_id) {
          throw new AppError(
            'You do not have permission to access this assignment',
            403
          );
        }

        next();
      } catch (error) {
        next(error);
      }
    };
  }

  static verifySubmissionAccess(submissionRepository: any) {
    return async (req: Request, res: Response, next: NextFunction) => {
      try {
        const { submissionId } = req.params;
        const teacher_id = req.user.id;

        // Verify teacher has access to submission via classroom
        const hasAccess = await submissionRepository.verifyTeacherAccess(
          submissionId,
          teacher_id
        );

        if (!hasAccess) {
          throw new AppError(
            'You do not have permission to access this submission',
            403
          );
        }

        next();
      } catch (error) {
        next(error);
      }
    };
  }
}
```

#### 2.4.2 Rate Limiting

```typescript
// src/middleware/rate-limit.middleware.ts
import rateLimit from 'express-rate-limit';

export const teacherRateLimiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100, // 100 requests per window
  message: {
    success: false,
    error: {
      code: 'RATE_LIMIT_EXCEEDED',
      message: 'Too many requests from this IP, please try again later.',
    },
  },
  standardHeaders: true,
  legacyHeaders: false,
  skip: (req) => {
    // Skip rate limiting for development
    return process.env.NODE_ENV === 'development';
  },
});
```

### 2.5 Validators

```typescript
// src/modules/teacher/validators/classroom.validator.ts
import Joi from 'joi';

export const classroomCreateSchema = Joi.object({
  name: Joi.string().min(1).max(255).required(),
  description: Joi.string().max(1000).optional().allow(''),
  school_id: Joi.string().uuid().optional(),
  grade_level: Joi.string().max(50).optional().allow(''),
  subject: Joi.string().max(100).optional().allow(''),
});

export const classroomUpdateSchema = Joi.object({
  name: Joi.string().min(1).max(255).optional(),
  description: Joi.string().max(1000).optional().allow(''),
  grade_level: Joi.string().max(50).optional().allow(''),
  subject: Joi.string().max(100).optional().allow(''),
});

// src/modules/teacher/validators/assignment.validator.ts
export const assignmentCreateSchema = Joi.object({
  title: Joi.string().min(1).max(255).required(),
  description: Joi.string().max(10000).optional().allow(''),
  type: Joi.string()
    .valid('quiz', 'homework', 'project', 'exam', 'discussion')
    .required(),
  max_points: Joi.number().integer().min(1).max(1000).required(),
  deadline: Joi.date().iso().optional(),
  instructions: Joi.string().max(10000).optional().allow(''),
  resources: Joi.array()
    .items(
      Joi.object({
        url: Joi.string().uri().optional(),
        file_id: Joi.string().uuid().optional(),
      })
    )
    .optional(),
});

export const assignmentUpdateSchema = Joi.object({
  title: Joi.string().min(1).max(255).optional(),
  description: Joi.string().max(10000).optional().allow(''),
  max_points: Joi.number().integer().min(1).max(1000).optional(),
  deadline: Joi.date().iso().optional(),
  instructions: Joi.string().max(10000).optional().allow(''),
});

// src/modules/teacher/validators/grading.validator.ts
export const gradeSubmissionSchema = Joi.object({
  points_earned: Joi.number().min(0).required(),
  feedback: Joi.string().max(2000).optional().allow(''),
  status: Joi.string()
    .valid('graded', 'pending_review', 'needs_revision')
    .default('graded'),
  notify_student: Joi.boolean().default(true),
});
```

### 2.6 Utilities

#### 2.6.1 HTML Sanitizer

```typescript
// src/utils/sanitizer.ts
import DOMPurify from 'isomorphic-dompurify';

export function sanitizeHTML(html: string): string {
  return DOMPurify.sanitize(html, {
    ALLOWED_TAGS: [
      'p',
      'br',
      'strong',
      'em',
      'u',
      'h1',
      'h2',
      'h3',
      'h4',
      'h5',
      'h6',
      'ol',
      'ul',
      'li',
      'a',
      'blockquote',
      'code',
      'pre',
    ],
    ALLOWED_ATTR: ['href', 'target', 'rel'],
    ALLOW_DATA_ATTR: false,
  });
}
```

#### 2.6.2 Cache Service

```typescript
// src/utils/cache.ts
import { createClient, RedisClientType } from 'redis';

export class CacheService {
  private client: RedisClientType;

  constructor() {
    this.client = createClient({
      url: process.env.REDIS_URL || 'redis://localhost:6379',
    });

    this.client.on('error', (err) => {
      console.error('Redis Client Error:', err);
    });
  }

  async connect() {
    if (!this.client.isOpen) {
      await this.client.connect();
    }
  }

  async get(key: string): Promise<string | null> {
    await this.connect();
    return this.client.get(key);
  }

  async set(key: string, value: string, ttlSeconds?: number): Promise<void> {
    await this.connect();
    if (ttlSeconds) {
      await this.client.setEx(key, ttlSeconds, value);
    } else {
      await this.client.set(key, value);
    }
  }

  async del(key: string): Promise<void> {
    await this.connect();
    await this.client.del(key);
  }

  async invalidatePattern(pattern: string): Promise<void> {
    await this.connect();
    const keys = await this.client.keys(pattern);
    if (keys.length > 0) {
      await this.client.del(keys);
    }
  }
}
```

---

## 3. Frontend Implementation

### 3.1 Estructura de Carpetas

```
frontend/
├── src/
│   ├── components/
│   │   ├── teacher/
│   │   │   ├── classrooms/
│   │   │   │   ├── ClassroomList.tsx
│   │   │   │   ├── ClassroomCard.tsx
│   │   │   │   ├── CreateClassroomForm.tsx
│   │   │   │   ├── EditClassroomForm.tsx
│   │   │   │   ├── ClassroomDetails.tsx
│   │   │   │   ├── StudentList.tsx
│   │   │   │   └── AddStudentsForm.tsx
│   │   │   ├── assignments/
│   │   │   │   ├── AssignmentList.tsx
│   │   │   │   ├── AssignmentCard.tsx
│   │   │   │   ├── CreateAssignmentForm.tsx
│   │   │   │   ├── EditAssignmentForm.tsx
│   │   │   │   ├── AssignmentDetails.tsx
│   │   │   │   ├── AssignToClassrooms.tsx
│   │   │   │   └── RichTextEditor.tsx
│   │   │   ├── grading/
│   │   │   │   ├── GradingQueue.tsx
│   │   │   │   ├── GradingInterface.tsx
│   │   │   │   ├── SubmissionViewer.tsx
│   │   │   │   └── FeedbackEditor.tsx
│   │   │   ├── progress/
│   │   │   │   ├── StudentProgress.tsx
│   │   │   │   ├── ProgressChart.tsx
│   │   │   │   ├── PerformanceBreakdown.tsx
│   │   │   │   ├── StudentNotes.tsx
│   │   │   │   └── AtRiskAlert.tsx
│   │   │   └── analytics/
│   │   │       ├── AnalyticsDashboard.tsx
│   │   │       ├── ClassroomAnalytics.tsx
│   │   │       ├── GradeDistributionChart.tsx
│   │   │       ├── PerformanceTrendChart.tsx
│   │   │       ├── EngagementMetrics.tsx
│   │   │       └── ReportGenerator.tsx
│   │   └── ui/
│   │       ├── Button.tsx
│   │       ├── Input.tsx
│   │       ├── Modal.tsx
│   │       ├── Toast.tsx
│   │       └── Pagination.tsx
│   ├── store/
│   │   ├── classroomStore.ts
│   │   ├── assignmentStore.ts
│   │   ├── gradingStore.ts
│   │   ├── progressStore.ts
│   │   └── analyticsStore.ts
│   ├── hooks/
│   │   ├── useClassrooms.ts
│   │   ├── useAssignments.ts
│   │   ├── useGrading.ts
│   │   └── useAnalytics.ts
│   ├── api/
│   │   ├── client.ts
│   │   ├── classrooms.api.ts
│   │   ├── assignments.api.ts
│   │   ├── grading.api.ts
│   │   ├── progress.api.ts
│   │   └── analytics.api.ts
│   ├── types/
│   │   ├── classroom.types.ts
│   │   ├── assignment.types.ts
│   │   ├── grading.types.ts
│   │   └── common.types.ts
│   ├── utils/
│   │   ├── formatters.ts
│   │   ├── validators.ts
│   │   └── constants.ts
│   └── App.tsx
├── package.json
└── tsconfig.json
```

### 3.2 Components

#### 3.2.1 Classroom List

```typescript
// src/components/teacher/classrooms/ClassroomList.tsx
import React, { useEffect, useState } from 'react';
import { useClassroomStore } from '../../../store/classroomStore';
import ClassroomCard from './ClassroomCard';
import Pagination from '../../ui/Pagination';
import Button from '../../ui/Button';

const ClassroomList: React.FC = () => {
  const [page, setPage] = useState(1);
  const [limit, setLimit] = useState(25);
  const [filters, setFilters] = useState({
    subject: '',
    grade_level: '',
    is_active: true,
  });

  const { classrooms, loading, error, meta, fetchClassrooms } = useClassroomStore();

  useEffect(() => {
    fetchClassrooms({ page, limit, ...filters });
  }, [page, limit, filters]);

  if (loading) {
    return <div>Loading classrooms...</div>;
  }

  if (error) {
    return <div className="error">Error: {error}</div>;
  }

  return (
    <div className="classroom-list">
      <div className="header">
        <h1>My Classrooms</h1>
        <Button
          onClick={() => {
            /* Navigate to create form */
          }}
        >
          + Create Classroom
        </Button>
      </div>

      <div className="filters">
        <select
          value={filters.subject}
          onChange={(e) => setFilters({ ...filters, subject: e.target.value })}
        >
          <option value="">All Subjects</option>
          <option value="Math">Math</option>
          <option value="Science">Science</option>
          <option value="History">History</option>
          <option value="English">English</option>
        </select>

        <select
          value={filters.grade_level}
          onChange={(e) => setFilters({ ...filters, grade_level: e.target.value })}
        >
          <option value="">All Grades</option>
          <option value="6">Grade 6</option>
          <option value="7">Grade 7</option>
          <option value="8">Grade 8</option>
        </select>

        <label>
          <input
            type="checkbox"
            checked={filters.is_active}
            onChange={(e) => setFilters({ ...filters, is_active: e.target.checked })}
          />
          Active only
        </label>
      </div>

      <div className="classroom-grid">
        {classrooms.map((classroom) => (
          <ClassroomCard key={classroom.id} classroom={classroom} />
        ))}
      </div>

      {meta && (
        <Pagination
          currentPage={page}
          totalPages={meta.totalPages}
          onPageChange={setPage}
        />
      )}
    </div>
  );
};

export default ClassroomList;
```

#### 3.2.2 Create Assignment Form

```typescript
// src/components/teacher/assignments/CreateAssignmentForm.tsx
import React from 'react';
import { useForm } from 'react-hook-form';
import { zodResolver } from '@hookform/resolvers/zod';
import { z } from 'zod';
import { useAssignmentStore } from '../../../store/assignmentStore';
import RichTextEditor from './RichTextEditor';
import Button from '../../ui/Button';

const assignmentSchema = z.object({
  title: z.string().min(1, 'Title is required').max(255),
  description: z.string().max(10000).optional(),
  type: z.enum(['quiz', 'homework', 'project', 'exam', 'discussion']),
  max_points: z.number().min(1).max(1000),
  deadline: z.string().optional(),
  instructions: z.string().max(10000).optional(),
});

type AssignmentFormData = z.infer<typeof assignmentSchema>;

const CreateAssignmentForm: React.FC = () => {
  const { createAssignment, loading } = useAssignmentStore();

  const {
    register,
    handleSubmit,
    setValue,
    formState: { errors },
  } = useForm<AssignmentFormData>({
    resolver: zodResolver(assignmentSchema),
  });

  const onSubmit = async (data: AssignmentFormData) => {
    try {
      await createAssignment(data);
      // Show success toast
      // Navigate to assignment list
    } catch (error) {
      console.error('Failed to create assignment:', error);
      // Show error toast
    }
  };

  return (
    <form onSubmit={handleSubmit(onSubmit)} className="create-assignment-form">
      <h2>Create Assignment</h2>

      <div className="form-group">
        <label htmlFor="title">Title *</label>
        <input
          id="title"
          type="text"
          {...register('title')}
          placeholder="Chapter 5 Quiz"
        />
        {errors.title && <span className="error">{errors.title.message}</span>}
      </div>

      <div className="form-row">
        <div className="form-group">
          <label htmlFor="type">Type *</label>
          <select id="type" {...register('type')}>
            <option value="quiz">Quiz</option>
            <option value="homework">Homework</option>
            <option value="project">Project</option>
            <option value="exam">Exam</option>
            <option value="discussion">Discussion</option>
          </select>
          {errors.type && <span className="error">{errors.type.message}</span>}
        </div>

        <div className="form-group">
          <label htmlFor="max_points">Max Points *</label>
          <input
            id="max_points"
            type="number"
            {...register('max_points', { valueAsNumber: true })}
            placeholder="100"
            min="1"
            max="1000"
          />
          {errors.max_points && (
            <span className="error">{errors.max_points.message}</span>
          )}
        </div>
      </div>

      <div className="form-group">
        <label htmlFor="deadline">Deadline</label>
        <input
          id="deadline"
          type="datetime-local"
          {...register('deadline')}
        />
        {errors.deadline && (
          <span className="error">{errors.deadline.message}</span>
        )}
      </div>

      <div className="form-group">
        <label>Description</label>
        <RichTextEditor
          content=""
          onChange={(html) => setValue('description', html)}
          placeholder="Add assignment description..."
        />
        {errors.description && (
          <span className="error">{errors.description.message}</span>
        )}
      </div>

      <div className="form-group">
        <label>Instructions</label>
        <RichTextEditor
          content=""
          onChange={(html) => setValue('instructions', html)}
          placeholder="Add detailed instructions..."
        />
      </div>

      <div className="form-actions">
        <Button type="button" variant="secondary" onClick={() => {}}>
          Cancel
        </Button>
        <Button type="submit" disabled={loading}>
          {loading ? 'Creating...' : 'Create Assignment'}
        </Button>
      </div>
    </form>
  );
};

export default CreateAssignmentForm;
```

#### 3.2.3 Grading Interface

```typescript
// src/components/teacher/grading/GradingInterface.tsx
import React, { useState, useEffect } from 'react';
import { useForm } from 'react-hook-form';
import { zodResolver } from '@hookform/resolvers/zod';
import { z } from 'zod';
import { useGradingStore } from '../../../store/gradingStore';
import SubmissionViewer from './SubmissionViewer';
import RichTextEditor from '../assignments/RichTextEditor';
import Button from '../../ui/Button';

const gradeSchema = z.object({
  points_earned: z.number().min(0),
  feedback: z.string().max(2000).optional(),
  status: z.enum(['graded', 'pending_review', 'needs_revision']),
  notify_student: z.boolean(),
});

type GradeFormData = z.infer<typeof gradeSchema>;

interface GradingInterfaceProps {
  submissionId: string;
  onComplete?: () => void;
}

const GradingInterface: React.FC<GradingInterfaceProps> = ({
  submissionId,
  onComplete,
}) => {
  const { submission, loading, gradeSubmission, fetchSubmissionDetails } =
    useGradingStore();

  const {
    register,
    handleSubmit,
    setValue,
    watch,
    formState: { errors },
  } = useForm<GradeFormData>({
    resolver: zodResolver(gradeSchema),
    defaultValues: {
      status: 'graded',
      notify_student: true,
    },
  });

  useEffect(() => {
    fetchSubmissionDetails(submissionId);
  }, [submissionId]);

  const pointsEarned = watch('points_earned');
  const maxPoints = submission?.assignment.max_points || 100;

  // Validate points don't exceed max
  useEffect(() => {
    if (pointsEarned > maxPoints) {
      setValue('points_earned', maxPoints);
    }
  }, [pointsEarned, maxPoints]);

  const onSubmit = async (data: GradeFormData) => {
    try {
      await gradeSubmission(submissionId, data);
      // Show success toast
      onComplete?.();
    } catch (error) {
      console.error('Failed to grade submission:', error);
      // Show error toast
    }
  };

  if (loading || !submission) {
    return <div>Loading submission...</div>;
  }

  return (
    <div className="grading-interface">
      <div className="header">
        <h2>Grade Submission</h2>
        <button onClick={onComplete}>Close</button>
      </div>

      <div className="submission-info">
        <div className="info-row">
          <span className="label">Assignment:</span>
          <span className="value">{submission.assignment.title}</span>
          <span className="points">({maxPoints} points)</span>
        </div>
        <div className="info-row">
          <span className="label">Student:</span>
          <span className="value">{submission.student.name}</span>
          <span className="email">({submission.student.email})</span>
        </div>
        <div className="info-row">
          <span className="label">Submitted:</span>
          <span className="value">
            {new Date(submission.submitted_at).toLocaleString()}
          </span>
          {submission.late && <span className="badge-late">LATE</span>}
        </div>
      </div>

      <SubmissionViewer submission={submission} />

      <form onSubmit={handleSubmit(onSubmit)} className="grading-form">
        <div className="form-group">
          <label htmlFor="points_earned">Points Earned *</label>
          <div className="points-input">
            <input
              id="points_earned"
              type="number"
              {...register('points_earned', { valueAsNumber: true })}
              min="0"
              max={maxPoints}
              placeholder="0"
            />
            <span className="max-points">/ {maxPoints}</span>
          </div>
          {errors.points_earned && (
            <span className="error">{errors.points_earned.message}</span>
          )}
        </div>

        <div className="form-group">
          <label>Feedback</label>
          <RichTextEditor
            content={submission.feedback || ''}
            onChange={(html) => setValue('feedback', html)}
            placeholder="Provide detailed feedback to the student..."
          />
          {errors.feedback && (
            <span className="error">{errors.feedback.message}</span>
          )}
        </div>

        <div className="form-row">
          <div className="form-group">
            <label htmlFor="status">Status</label>
            <select id="status" {...register('status')}>
              <option value="graded">Graded</option>
              <option value="pending_review">Pending Review</option>
              <option value="needs_revision">Needs Revision</option>
            </select>
          </div>

          <div className="form-group checkbox">
            <label>
              <input type="checkbox" {...register('notify_student')} />
              Notify student via email
            </label>
          </div>
        </div>

        <div className="form-actions">
          <Button type="button" variant="secondary" onClick={onComplete}>
            Cancel
          </Button>
          <Button type="submit" disabled={loading}>
            {loading ? 'Submitting...' : 'Submit Grade'}
          </Button>
        </div>
      </form>
    </div>
  );
};

export default GradingInterface;
```

### 3.3 Hooks

```typescript
// src/hooks/useClassrooms.ts
import { useState, useCallback } from 'react';
import { classroomsApi } from '../api/classrooms.api';
import type { Classroom, ClassroomFilters } from '../types/classroom.types';

export const useClassrooms = () => {
  const [classrooms, setClassrooms] = useState<Classroom[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const fetchClassrooms = useCallback(async (filters?: ClassroomFilters) => {
    try {
      setLoading(true);
      setError(null);
      const response = await classroomsApi.list(filters);
      setClassrooms(response.data);
      return response;
    } catch (err: any) {
      setError(err.message || 'Failed to fetch classrooms');
      throw err;
    } finally {
      setLoading(false);
    }
  }, []);

  const createClassroom = useCallback(async (data: Partial<Classroom>) => {
    try {
      setLoading(true);
      setError(null);
      const response = await classroomsApi.create(data);
      setClassrooms((prev) => [response.data, ...prev]);
      return response.data;
    } catch (err: any) {
      setError(err.message || 'Failed to create classroom');
      throw err;
    } finally {
      setLoading(false);
    }
  }, []);

  const updateClassroom = useCallback(
    async (id: string, data: Partial<Classroom>) => {
      try {
        setLoading(true);
        setError(null);
        const response = await classroomsApi.update(id, data);
        setClassrooms((prev) =>
          prev.map((c) => (c.id === id ? response.data : c))
        );
        return response.data;
      } catch (err: any) {
        setError(err.message || 'Failed to update classroom');
        throw err;
      } finally {
        setLoading(false);
      }
    },
    []
  );

  const deleteClassroom = useCallback(async (id: string) => {
    try {
      setLoading(true);
      setError(null);
      await classroomsApi.delete(id);
      setClassrooms((prev) => prev.filter((c) => c.id !== id));
    } catch (err: any) {
      setError(err.message || 'Failed to delete classroom');
      throw err;
    } finally {
      setLoading(false);
    }
  }, []);

  return {
    classrooms,
    loading,
    error,
    fetchClassrooms,
    createClassroom,
    updateClassroom,
    deleteClassroom,
  };
};
```

### 3.4 State Management (Zustand)

```typescript
// src/store/classroomStore.ts
import { create } from 'zustand';
import { classroomsApi } from '../api/classrooms.api';
import type { Classroom, PaginationMeta } from '../types/classroom.types';

interface ClassroomStore {
  classrooms: Classroom[];
  meta: PaginationMeta | null;
  loading: boolean;
  error: string | null;

  fetchClassrooms: (params?: any) => Promise<void>;
  createClassroom: (data: Partial<Classroom>) => Promise<Classroom>;
  updateClassroom: (id: string, data: Partial<Classroom>) => Promise<Classroom>;
  deleteClassroom: (id: string) => Promise<void>;
  clearError: () => void;
}

export const useClassroomStore = create<ClassroomStore>((set, get) => ({
  classrooms: [],
  meta: null,
  loading: false,
  error: null,

  fetchClassrooms: async (params) => {
    set({ loading: true, error: null });
    try {
      const response = await classroomsApi.list(params);
      set({
        classrooms: response.data,
        meta: response.meta,
        loading: false,
      });
    } catch (error: any) {
      set({
        error: error.message || 'Failed to fetch classrooms',
        loading: false,
      });
    }
  },

  createClassroom: async (data) => {
    set({ loading: true, error: null });
    try {
      const response = await classroomsApi.create(data);
      set((state) => ({
        classrooms: [response.data, ...state.classrooms],
        loading: false,
      }));
      return response.data;
    } catch (error: any) {
      set({
        error: error.message || 'Failed to create classroom',
        loading: false,
      });
      throw error;
    }
  },

  updateClassroom: async (id, data) => {
    set({ loading: true, error: null });
    try {
      const response = await classroomsApi.update(id, data);
      set((state) => ({
        classrooms: state.classrooms.map((c) =>
          c.id === id ? response.data : c
        ),
        loading: false,
      }));
      return response.data;
    } catch (error: any) {
      set({
        error: error.message || 'Failed to update classroom',
        loading: false,
      });
      throw error;
    }
  },

  deleteClassroom: async (id) => {
    set({ loading: true, error: null });
    try {
      await classroomsApi.delete(id);
      set((state) => ({
        classrooms: state.classrooms.filter((c) => c.id !== id),
        loading: false,
      }));
    } catch (error: any) {
      set({
        error: error.message || 'Failed to delete classroom',
        loading: false,
      });
      throw error;
    }
  },

  clearError: () => set({ error: null }),
}));
```

---

## 4. Database Migrations

### 4.1 Schema Principal

```sql
-- Migration: 001_create_classrooms.sql
CREATE TABLE IF NOT EXISTS classrooms (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  teacher_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  school_id UUID,
  grade_level VARCHAR(50),
  subject VARCHAR(100),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_classrooms_teacher_id ON classrooms(teacher_id);
CREATE INDEX idx_classrooms_is_active ON classrooms(is_active);
CREATE INDEX idx_classrooms_subject ON classrooms(subject);
CREATE INDEX idx_classrooms_grade_level ON classrooms(grade_level);

-- Trigger para updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_classrooms_updated_at
  BEFORE UPDATE ON classrooms
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

```sql
-- Migration: 002_create_classroom_students.sql
CREATE TABLE IF NOT EXISTS classroom_students (
  classroom_id UUID NOT NULL REFERENCES classrooms(id) ON DELETE CASCADE,
  student_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  enrolled_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (classroom_id, student_id)
);

CREATE INDEX idx_classroom_students_classroom ON classroom_students(classroom_id);
CREATE INDEX idx_classroom_students_student ON classroom_students(student_id);
```

```sql
-- Migration: 003_create_assignments.sql
CREATE TABLE IF NOT EXISTS assignments (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  teacher_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  title VARCHAR(255) NOT NULL,
  description TEXT,
  type VARCHAR(50) NOT NULL CHECK (type IN ('quiz', 'homework', 'project', 'exam', 'discussion')),
  max_points INTEGER NOT NULL CHECK (max_points > 0),
  deadline TIMESTAMP,
  instructions TEXT,
  resources JSONB,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_assignments_teacher_id ON assignments(teacher_id);
CREATE INDEX idx_assignments_type ON assignments(type);
CREATE INDEX idx_assignments_is_active ON assignments(is_active);
CREATE INDEX idx_assignments_deadline ON assignments(deadline);

CREATE TRIGGER update_assignments_updated_at
  BEFORE UPDATE ON assignments
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

```sql
-- Migration: 004_create_assignment_classrooms.sql
CREATE TABLE IF NOT EXISTS assignment_classrooms (
  assignment_id UUID NOT NULL REFERENCES assignments(id) ON DELETE CASCADE,
  classroom_id UUID NOT NULL REFERENCES classrooms(id) ON DELETE CASCADE,
  assigned_at TIMESTAMP DEFAULT NOW(),
  due_date TIMESTAMP,
  PRIMARY KEY (assignment_id, classroom_id)
);

CREATE INDEX idx_assignment_classrooms_assignment ON assignment_classrooms(assignment_id);
CREATE INDEX idx_assignment_classrooms_classroom ON assignment_classrooms(classroom_id);
```

```sql
-- Migration: 005_create_submissions.sql
CREATE TABLE IF NOT EXISTS submissions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  assignment_id UUID NOT NULL REFERENCES assignments(id) ON DELETE CASCADE,
  student_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  content TEXT,
  attachments JSONB,
  status VARCHAR(50) DEFAULT 'pending' CHECK (status IN ('pending', 'graded', 'pending_review', 'needs_revision')),
  points_earned INTEGER CHECK (points_earned >= 0),
  feedback TEXT,
  submitted_at TIMESTAMP DEFAULT NOW(),
  graded_at TIMESTAMP,
  graded_by UUID REFERENCES auth.users(id),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_submissions_assignment_id ON submissions(assignment_id);
CREATE INDEX idx_submissions_student_id ON submissions(student_id);
CREATE INDEX idx_submissions_status ON submissions(status);
CREATE INDEX idx_submissions_graded_at ON submissions(graded_at);
CREATE INDEX idx_submissions_submitted_at ON submissions(submitted_at);

-- Computed column para "late"
ALTER TABLE submissions ADD COLUMN late BOOLEAN GENERATED ALWAYS AS (
  CASE
    WHEN submitted_at > (
      SELECT a.deadline
      FROM assignments a
      WHERE a.id = assignment_id
    )
    THEN true
    ELSE false
  END
) STORED;

CREATE TRIGGER update_submissions_updated_at
  BEFORE UPDATE ON submissions
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

```sql
-- Migration: 006_create_teacher_student_notes.sql
CREATE TABLE IF NOT EXISTS teacher_student_notes (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  teacher_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  student_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  note TEXT NOT NULL,
  is_private BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_teacher_student_notes_teacher ON teacher_student_notes(teacher_id);
CREATE INDEX idx_teacher_student_notes_student ON teacher_student_notes(student_id);
CREATE INDEX idx_teacher_student_notes_composite ON teacher_student_notes(teacher_id, student_id);

CREATE TRIGGER update_teacher_student_notes_updated_at
  BEFORE UPDATE ON teacher_student_notes
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();
```

```sql
-- Migration: 007_create_grading_audit_log.sql
CREATE TABLE IF NOT EXISTS grading_audit_log (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  submission_id UUID NOT NULL REFERENCES submissions(id) ON DELETE CASCADE,
  changed_by UUID NOT NULL REFERENCES auth.users(id),
  old_points INTEGER,
  new_points INTEGER,
  old_status VARCHAR(50),
  new_status VARCHAR(50),
  reason TEXT,
  changed_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_grading_audit_log_submission ON grading_audit_log(submission_id);
CREATE INDEX idx_grading_audit_log_changed_by ON grading_audit_log(changed_by);
```

### 4.2 Seed Data (Desarrollo)

```sql
-- seed.sql
-- Insert test teacher
INSERT INTO auth.users (id, email, username, role)
VALUES
  ('00000000-0000-0000-0000-000000000001', 'teacher@test.com', 'teacher1', 'teacher'),
  ('00000000-0000-0000-0000-000000000002', 'student1@test.com', 'student1', 'student'),
  ('00000000-0000-0000-0000-000000000003', 'student2@test.com', 'student2', 'student');

-- Insert test classrooms
INSERT INTO classrooms (id, teacher_id, name, description, subject, grade_level)
VALUES
  ('00000000-0000-0000-0000-000000000011', '00000000-0000-0000-0000-000000000001', 'Math 101', 'Advanced Mathematics', 'Math', '6'),
  ('00000000-0000-0000-0000-000000000012', '00000000-0000-0000-0000-000000000001', 'Science 201', 'Physical Science', 'Science', '7');

-- Insert classroom students
INSERT INTO classroom_students (classroom_id, student_id)
VALUES
  ('00000000-0000-0000-0000-000000000011', '00000000-0000-0000-0000-000000000002'),
  ('00000000-0000-0000-0000-000000000011', '00000000-0000-0000-0000-000000000003');

-- Insert test assignments
INSERT INTO assignments (id, teacher_id, title, type, max_points, deadline)
VALUES
  ('00000000-0000-0000-0000-000000000021', '00000000-0000-0000-0000-000000000001', 'Chapter 5 Quiz', 'quiz', 100, NOW() + INTERVAL '7 days'),
  ('00000000-0000-0000-0000-000000000022', '00000000-0000-0000-0000-000000000001', 'Homework 10', 'homework', 50, NOW() + INTERVAL '3 days');
```

---

## 5. Testing

### 5.1 Unit Tests (Backend)

```typescript
// tests/unit/services/classroom.service.spec.ts
import { ClassroomService } from '../../../src/modules/teacher/services/classroom.service';
import { ClassroomRepository } from '../../../src/modules/teacher/repositories/classroom.repository';
import { AppError } from '../../../src/utils/error-handler';

describe('ClassroomService', () => {
  let classroomService: ClassroomService;
  let classroomRepository: jest.Mocked<ClassroomRepository>;

  beforeEach(() => {
    classroomRepository = {
      create: jest.fn(),
      findAll: jest.fn(),
      findById: jest.fn(),
      findByIdWithStats: jest.fn(),
      update: jest.fn(),
      softDelete: jest.fn(),
      addStudents: jest.fn(),
      removeStudent: jest.fn(),
    } as any;

    classroomService = new ClassroomService(classroomRepository);
  });

  describe('create', () => {
    it('should create classroom with valid data', async () => {
      const mockClassroom = {
        id: '123',
        teacher_id: 'teacher-1',
        name: 'Math 101',
        description: 'Advanced Math',
        subject: 'Math',
        grade_level: '6',
        is_active: true,
        created_at: new Date(),
        updated_at: new Date(),
      };

      classroomRepository.create.mockResolvedValue(mockClassroom);

      const result = await classroomService.create({
        teacher_id: 'teacher-1',
        name: 'Math 101',
        description: 'Advanced Math',
        subject: 'Math',
        grade_level: '6',
      });

      expect(result).toEqual(mockClassroom);
      expect(classroomRepository.create).toHaveBeenCalledWith({
        teacher_id: 'teacher-1',
        name: 'Math 101',
        description: 'Advanced Math',
        subject: 'Math',
        grade_level: '6',
      });
    });

    it('should throw error if name is empty', async () => {
      await expect(
        classroomService.create({
          teacher_id: 'teacher-1',
          name: '',
        })
      ).rejects.toThrow(AppError);
      await expect(
        classroomService.create({
          teacher_id: 'teacher-1',
          name: '',
        })
      ).rejects.toThrow('Classroom name is required');
    });
  });

  describe('getById', () => {
    it('should return classroom if teacher owns it', async () => {
      const mockClassroom = {
        id: '123',
        teacher_id: 'teacher-1',
        name: 'Math 101',
        stats: {
          total_students: 25,
          active_assignments: 5,
          avg_grade: 85,
        },
      };

      classroomRepository.findByIdWithStats.mockResolvedValue(mockClassroom as any);

      const result = await classroomService.getById('123', 'teacher-1');

      expect(result).toEqual(mockClassroom);
    });

    it('should throw 403 error if teacher does not own classroom', async () => {
      const mockClassroom = {
        id: '123',
        teacher_id: 'teacher-1',
        name: 'Math 101',
      };

      classroomRepository.findByIdWithStats.mockResolvedValue(mockClassroom as any);

      await expect(
        classroomService.getById('123', 'teacher-2')
      ).rejects.toThrow('You do not have access to this classroom');
    });

    it('should return null if classroom does not exist', async () => {
      classroomRepository.findByIdWithStats.mockResolvedValue(null);

      const result = await classroomService.getById('999', 'teacher-1');

      expect(result).toBeNull();
    });
  });

  describe('list', () => {
    it('should return paginated classrooms', async () => {
      const mockResult = {
        data: [
          { id: '1', name: 'Math 101' },
          { id: '2', name: 'Science 201' },
        ],
        meta: {
          total: 2,
          page: 1,
          limit: 25,
          totalPages: 1,
        },
      };

      classroomRepository.findAll.mockResolvedValue(mockResult as any);

      const result = await classroomService.list({
        teacher_id: 'teacher-1',
        page: 1,
        limit: 25,
      });

      expect(result).toEqual(mockResult);
    });

    it('should throw error for invalid limit', async () => {
      await expect(
        classroomService.list({
          teacher_id: 'teacher-1',
          page: 1,
          limit: 15, // Invalid
        })
      ).rejects.toThrow('Invalid limit. Must be 10, 25, 50, or 100');
    });
  });
});
```

### 5.2 Integration Tests (API)

```typescript
// tests/integration/classrooms.api.spec.ts
import request from 'supertest';
import app from '../../src/app';
import { generateTestToken } from '../helpers/auth.helper';
import { cleanDatabase, seedDatabase } from '../helpers/database.helper';

describe('Classrooms API', () => {
  let teacherToken: string;
  let studentToken: string;

  beforeAll(async () => {
    await cleanDatabase();
    const users = await seedDatabase();
    teacherToken = generateTestToken(users.teacher);
    studentToken = generateTestToken(users.student);
  });

  describe('POST /api/teacher/classrooms', () => {
    it('should create classroom when authenticated as teacher', async () => {
      const response = await request(app)
        .post('/api/teacher/classrooms')
        .set('Authorization', `Bearer ${teacherToken}`)
        .send({
          name: 'Math 101',
          description: 'Advanced Mathematics',
          subject: 'Math',
          grade_level: '6',
        });

      expect(response.status).toBe(201);
      expect(response.body.success).toBe(true);
      expect(response.body.data).toHaveProperty('id');
      expect(response.body.data.name).toBe('Math 101');
    });

    it('should return 401 when not authenticated', async () => {
      const response = await request(app)
        .post('/api/teacher/classrooms')
        .send({ name: 'Math 101' });

      expect(response.status).toBe(401);
    });

    it('should return 400 for invalid data', async () => {
      const response = await request(app)
        .post('/api/teacher/classrooms')
        .set('Authorization', `Bearer ${teacherToken}`)
        .send({ name: '' }); // Empty name

      expect(response.status).toBe(400);
      expect(response.body.success).toBe(false);
    });
  });

  describe('GET /api/teacher/classrooms', () => {
    it('should return paginated list of classrooms', async () => {
      const response = await request(app)
        .get('/api/teacher/classrooms')
        .set('Authorization', `Bearer ${teacherToken}`)
        .query({ page: 1, limit: 25 });

      expect(response.status).toBe(200);
      expect(response.body.success).toBe(true);
      expect(Array.isArray(response.body.data)).toBe(true);
      expect(response.body.meta).toHaveProperty('total');
      expect(response.body.meta).toHaveProperty('page');
      expect(response.body.meta).toHaveProperty('totalPages');
    });

    it('should filter by subject', async () => {
      const response = await request(app)
        .get('/api/teacher/classrooms')
        .set('Authorization', `Bearer ${teacherToken}`)
        .query({ subject: 'Math' });

      expect(response.status).toBe(200);
      expect(response.body.data.every((c: any) => c.subject === 'Math')).toBe(true);
    });
  });

  describe('PUT /api/teacher/classrooms/:id', () => {
    it('should update classroom when owner', async () => {
      // First create a classroom
      const createResponse = await request(app)
        .post('/api/teacher/classrooms')
        .set('Authorization', `Bearer ${teacherToken}`)
        .send({ name: 'Science 101' });

      const classroomId = createResponse.body.data.id;

      // Update it
      const response = await request(app)
        .put(`/api/teacher/classrooms/${classroomId}`)
        .set('Authorization', `Bearer ${teacherToken}`)
        .send({ name: 'Science 201' });

      expect(response.status).toBe(200);
      expect(response.body.data.name).toBe('Science 201');
    });

    it('should return 403 when not owner', async () => {
      // Try to update with different teacher token
      const response = await request(app)
        .put('/api/teacher/classrooms/some-id')
        .set('Authorization', `Bearer ${studentToken}`)
        .send({ name: 'Hacked' });

      expect(response.status).toBe(403);
    });
  });

  describe('DELETE /api/teacher/classrooms/:id', () => {
    it('should soft delete classroom', async () => {
      // Create classroom
      const createResponse = await request(app)
        .post('/api/teacher/classrooms')
        .set('Authorization', `Bearer ${teacherToken}`)
        .send({ name: 'To Delete' });

      const classroomId = createResponse.body.data.id;

      // Delete it
      const response = await request(app)
        .delete(`/api/teacher/classrooms/${classroomId}`)
        .set('Authorization', `Bearer ${teacherToken}`);

      expect(response.status).toBe(200);
      expect(response.body.success).toBe(true);

      // Verify it's not in active list
      const listResponse = await request(app)
        .get('/api/teacher/classrooms')
        .set('Authorization', `Bearer ${teacherToken}`)
        .query({ is_active: true });

      expect(listResponse.body.data.find((c: any) => c.id === classroomId)).toBeUndefined();
    });
  });
});
```

### 5.3 E2E Tests (Playwright)

```typescript
// tests/e2e/teacher-portal.spec.ts
import { test, expect } from '@playwright/test';

test.describe('Teacher Portal - Full Flow', () => {
  test.beforeEach(async ({ page }) => {
    // Login as teacher
    await page.goto('http://localhost:3000/login');
    await page.fill('[name=email]', 'teacher@test.com');
    await page.fill('[name=password]', 'password123');
    await page.click('button[type=submit]');
    await expect(page).toHaveURL('http://localhost:3000/dashboard');
  });

  test('Complete workflow: Create classroom → Add students → Create assignment → Grade submission', async ({
    page,
  }) => {
    // Step 1: Create Classroom
    await page.click('a[href="/classrooms"]');
    await page.click('button:has-text("Create Classroom")');

    await page.fill('[name=name]', 'E2E Test Math Class');
    await page.fill('[name=description]', 'Test classroom for E2E');
    await page.selectOption('[name=subject]', 'Math');
    await page.selectOption('[name=grade_level]', '6');
    await page.click('button:has-text("Create")');

    await expect(page.locator('text=Classroom created successfully')).toBeVisible();
    await expect(page.locator('text=E2E Test Math Class')).toBeVisible();

    // Step 2: Add Students
    await page.click('a:has-text("E2E Test Math Class")');
    await page.click('button:has-text("Add Students")');

    // Select 2 students
    await page.check('[value="student-1"]');
    await page.check('[value="student-2"]');
    await page.click('button:has-text("Add")');

    await expect(page.locator('text=2 students')).toBeVisible();

    // Step 3: Create Assignment
    await page.click('a[href="/assignments"]');
    await page.click('button:has-text("Create Assignment")');

    await page.fill('[name=title]', 'E2E Chapter Test');
    await page.selectOption('[name=type]', 'quiz');
    await page.fill('[name=max_points]', '100');

    // Use rich text editor
    await page.click('.tiptap-editor');
    await page.keyboard.type('Complete all questions. Show your work.');

    await page.click('button:has-text("Create")');
    await expect(page.locator('text=Assignment created')).toBeVisible();

    // Step 4: Assign to Classroom
    await page.click('a:has-text("E2E Chapter Test")');
    await page.click('button:has-text("Assign to Classroom")');
    await page.check('text=E2E Test Math Class');
    await page.click('button:has-text("Assign")');

    await expect(page.locator('text=Assigned to 1 classroom')).toBeVisible();

    // Step 5: Grade Submission (simulate student submitted)
    await page.click('a[href="/grading"]');
    await expect(page.locator('.grading-queue')).toBeVisible();

    // Click first pending submission
    await page.click('.submission-row:first-child');

    // Grade it
    await page.fill('[name=points_earned]', '85');
    await page.click('.tiptap-editor');
    await page.keyboard.type('Good work! Minor calculation error on #3.');
    await page.click('button:has-text("Submit Grade")');

    await expect(page.locator('text=Grade submitted successfully')).toBeVisible();
    await expect(page.locator('text=Notification sent')).toBeVisible();
  });

  test('Analytics: View classroom analytics and generate PDF report', async ({
    page,
  }) => {
    await page.click('a[href="/analytics"]');
    await expect(page.locator('text=Analytics Dashboard')).toBeVisible();

    // Select classroom
    await page.selectOption('[name=classroom]', 'Math 101');

    // Verify charts loaded
    await expect(page.locator('.grade-distribution-chart')).toBeVisible();
    await expect(page.locator('.performance-trend-chart')).toBeVisible();

    // Check stats
    await expect(page.locator('text=Average Grade')).toBeVisible();
    await expect(page.locator('text=Completion Rate')).toBeVisible();

    // Generate PDF report
    await page.click('button:has-text("Generate Report")');
    await page.selectOption('[name=report_type]', 'monthly');
    await page.selectOption('[name=format]', 'pdf');

    const [download] = await Promise.all([
      page.waitForEvent('download'),
      page.click('button:has-text("Download")'),
    ]);

    expect(download.suggestedFilename()).toContain('report_monthly');
    expect(download.suggestedFilename()).toContain('.pdf');
  });
});
```

---

## 6. Examples

### 6.1 Complete API Request Examples

#### Create Classroom
```bash
curl -X POST http://localhost:4000/api/teacher/classrooms \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Advanced Mathematics",
    "description": "Grade 6 advanced math class",
    "subject": "Math",
    "grade_level": "6"
  }'
```

#### Create Assignment with Rich Text
```bash
curl -X POST http://localhost:4000/api/teacher/assignments \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Chapter 5 Quiz",
    "description": "<p>Complete <strong>all questions</strong> from Chapter 5.</p>",
    "type": "quiz",
    "max_points": 100,
    "deadline": "2025-11-15T23:59:59Z",
    "instructions": "<p>1. Show your work<br>2. No calculator</p>"
  }'
```

#### Grade Submission
```bash
curl -X POST http://localhost:4000/api/teacher/grading/{submissionId}/grade \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "points_earned": 85,
    "feedback": "<p>Good work! Minor error on question 3.</p>",
    "status": "graded",
    "notify_student": true
  }'
```

#### Get Classroom Analytics
```bash
curl -X GET "http://localhost:4000/api/teacher/analytics/classroom/{classroomId}?start_date=2025-10-01&end_date=2025-10-31" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 6.2 Frontend Component Usage

```typescript
// App.tsx - Route setup
import { BrowserRouter, Routes, Route } from 'react-router-dom';
import ClassroomList from './components/teacher/classrooms/ClassroomList';
import CreateClassroomForm from './components/teacher/classrooms/CreateClassroomForm';
import AssignmentList from './components/teacher/assignments/AssignmentList';
import GradingQueue from './components/teacher/grading/GradingQueue';
import AnalyticsDashboard from './components/teacher/analytics/AnalyticsDashboard';

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/classrooms" element={<ClassroomList />} />
        <Route path="/classrooms/create" element={<CreateClassroomForm />} />
        <Route path="/assignments" element={<AssignmentList />} />
        <Route path="/grading" element={<GradingQueue />} />
        <Route path="/analytics" element={<AnalyticsDashboard />} />
      </Routes>
    </BrowserRouter>
  );
}

export default App;
```

---

## 7. Deployment Checklist

### 7.1 Pre-Deployment

- [ ] Todas las migraciones de BD ejecutadas
- [ ] Variables de entorno configuradas en produccion
- [ ] Redis configurado y accesible
- [ ] Tests pasando (unit, integration, E2E)
- [ ] Code review completado
- [ ] Documentacion API actualizada
- [ ] Rate limiting configurado
- [ ] CORS configurado para frontend URL
- [ ] Logs estructurados implementados
- [ ] Error handling estandarizado
- [ ] HTML sanitization en todos los inputs

### 7.2 Post-Deployment

- [ ] Verificar 29 endpoints funcionando
- [ ] Monitorear logs por errores
- [ ] Verificar cache Redis funcionando
- [ ] Verificar notificaciones email enviandose
- [ ] Realizar smoke tests manuales
- [ ] Monitorear performance (response times)
- [ ] Verificar rate limiting activo

---

## 8. Troubleshooting

### Error: "Classroom not found"
- Verificar que el classroom existe en BD
- Verificar que el teacher_id coincide con el usuario autenticado
- Revisar logs de ownership middleware

### Error: "Points cannot exceed max points"
- Validar que points_earned <= assignment.max_points
- Verificar que max_points esta correctamente guardado en BD

### Performance lento en analytics
- Verificar cache Redis funcionando
- Revisar indexes en BD (EXPLAIN ANALYZE)
- Considerar materialized views para queries complejos

### PDF generation timeout
- Aumentar timeout para PDF generation
- Considerar mover a job queue (Bull)
- Verificar que Puppeteer/PDFKit esta instalado correctamente

---

## 9. Referencias

- **Epica EP009:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/epicas/EP009-teacher-portal/README.md`
- **Historias de Usuario:** `/home/isem/workspace/workspace-gamilit/docs/04-planificacion/epicas/EP009-teacher-portal/historias/`
- **API Reference:** `/home/isem/workspace/workspace-gamilit/docs/02-especificaciones-tecnicas/apis/API-REFERENCE.md`
- **Database Schemas:** `/home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/schemas/`

---

**Ultima actualizacion:** 2025-10-28
**Version:** 1.0
**Estado:** DRAFT - Ready for Implementation
