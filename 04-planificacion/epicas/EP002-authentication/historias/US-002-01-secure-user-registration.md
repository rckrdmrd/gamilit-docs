# US-002-01: Registro Seguro de Usuarios

**ID**: US-002-01
**Épica**: EP002 - Sistema de Autenticación y Autorización
**Fecha Creación**: 2025-10-28
**Última Actualización**: 2025-10-28

---

## Historia de Usuario

**Como** nuevo usuario de la plataforma
**Quiero** registrarme de forma segura con validaciones robustas
**Para** crear una cuenta protegida y acceder a los servicios del sistema

---

## Valor de Negocio

La implementación de un sistema de registro seguro es crítica para la adquisición de usuarios y la protección de datos desde el primer contacto. Un proceso de registro con hashing Argon2id, validación de email y límites de tasa previene ataques de fuerza bruta, spam y creación de cuentas fraudulentas. La verificación por email garantiza la validez de los contactos y reduce el abuso, mientras que los requisitos de contraseña fuertes minimizan el riesgo de compromiso de cuentas.

---

## Criterios de Aceptación

### CA-001: Hashing de Contraseñas con Argon2id
**DADO** que un usuario proporciona una contraseña válida
**CUANDO** se procesa el registro
**ENTONCES** la contraseña debe hashearse con Argon2id usando:
- Memory cost: 64MB (65536 KB)
- Time cost: 3 iteraciones
- Parallelism: 4 threads
- Hash length: 32 bytes
- Tiempo de hash: 250-1000ms (validar performance)

### CA-002: Validación de Email con Verificación
**DADO** que un usuario proporciona un email
**CUANDO** se envía el formulario de registro
**ENTONCES** el sistema debe:
- Validar formato RFC 5322
- Verificar unicidad en la base de datos (tenant_id + email)
- Enviar email de verificación con token criptográfico
- Marcar cuenta como `email_verified: false` hasta confirmación
- Expirar token de verificación en 24 horas

### CA-003: Requisitos de Fortaleza de Contraseña
**DADO** que un usuario ingresa una contraseña
**CUANDO** se valida el formulario
**ENTONCES** la contraseña debe cumplir:
- Mínimo 12 caracteres
- Al menos 1 letra mayúscula (A-Z)
- Al menos 1 letra minúscula (a-z)
- Al menos 1 número (0-9)
- Al menos 1 carácter especial (!@#$%^&*()_+-=[]{}|;:,.<>?)
- No estar en lista de contraseñas comunes (top 10,000)
- No contener datos del usuario (nombre, email)

### CA-004: Rate Limiting por IP
**DADO** que se detectan intentos de registro desde una IP
**CUANDO** se exceden los límites configurados
**ENTONCES** el sistema debe:
- Permitir máximo 5 intentos por hora por IP
- Bloquear temporalmente la IP durante 1 hora
- Registrar evento de seguridad en logs
- Retornar error 429 Too Many Requests

### CA-005: CAPTCHA Después de Fallos
**DADO** que un usuario falla en el registro 2 veces
**CUANDO** intenta registrarse por tercera vez
**ENTONCES** el sistema debe:
- Mostrar desafío CAPTCHA (reCAPTCHA v3 o hCaptcha)
- Validar token CAPTCHA en backend
- Rechazar registro si CAPTCHA falla
- Resetear contador después de 30 minutos sin actividad

### CA-006: Asignación Multi-Tenant
**DADO** que un usuario completa el registro
**CUANDO** se crea la cuenta
**ENTONCES** el sistema debe:
- Asignar `tenant_id` basado en contexto (subdominio o parámetro)
- Validar unicidad de email dentro del tenant
- Crear registro en tabla `auth_management.users`
- Asignar rol predeterminado "User" (role_id = 5)

### CA-007: Validación de Email Único
**DADO** que un usuario intenta registrarse con un email
**CUANDO** el email ya existe en el tenant
**ENTONCES** el sistema debe:
- Retornar error 409 Conflict
- Mensaje: "Este email ya está registrado"
- NO revelar si el email existe (prevenir enumeración)
- Sugerir recuperación de contraseña

### CA-008: Respuesta de Registro Exitoso
**DADO** que todos los criterios son válidos
**CUANDO** se completa el registro
**ENTONCES** el sistema debe:
- Crear usuario con `is_active: true`, `email_verified: false`
- Enviar email de verificación
- Retornar status 201 Created
- NO incluir contraseña en respuesta
- Incluir mensaje: "Verifica tu email para activar la cuenta"

### CA-009: Validación de Campos Requeridos
**DADO** que un usuario envía el formulario de registro
**CUANDO** faltan campos obligatorios
**ENTONCES** el sistema debe validar:
- `email` (required, formato válido)
- `password` (required, cumple requisitos)
- `first_name` (required, 2-50 caracteres)
- `last_name` (required, 2-50 caracteres)
- `tenant_id` (auto-asignado o requerido)

### CA-010: Sanitización de Entradas
**DADO** que un usuario proporciona datos de registro
**CUANDO** se procesan los inputs
**ENTONCES** el sistema debe:
- Escapar caracteres especiales HTML
- Prevenir inyección SQL (usar prepared statements)
- Validar tipos de datos (Zod/Joi schema)
- Rechazar payloads > 10KB

---

## Definition of Done

- [ ] **Backend API implementado** con endpoint `POST /api/v1/auth/register`
- [ ] **Hashing Argon2id configurado** con parámetros de seguridad validados
- [ ] **Validación de email** con regex RFC 5322 y verificación de unicidad
- [ ] **Requisitos de contraseña** implementados y testeados (12+ chars, etc.)
- [ ] **Rate limiting** configurado (Redis/memoria) con 5 intentos/hora
- [ ] **CAPTCHA integrado** (reCAPTCHA v3 o hCaptcha) después de 2 fallos
- [ ] **Tests unitarios** escritos y pasando (>80% coverage)
  - Test: Hashing Argon2id correcto
  - Test: Validación de contraseña débil rechazada
  - Test: Email duplicado retorna 409
  - Test: Rate limiting bloquea después de 5 intentos
  - Test: CAPTCHA requerido después de 2 fallos
- [ ] **Tests de integración** para flujo completo de registro
- [ ] **Tests de seguridad** ejecutados:
  - Fuzzing de inputs (caracteres especiales, Unicode, NULL bytes)
  - Prueba de timing attacks (respuesta constante para email existente/no existente)
  - Validación de CAPTCHA bypass
- [ ] **Email de verificación** enviado correctamente con token seguro
- [ ] **Documentación API** actualizada (OpenAPI/Swagger)
- [ ] **Logs de auditoría** implementados (registro exitoso, fallos, rate limiting)
- [ ] **Code review** completado y aprobado por lead de seguridad
- [ ] **Performance validado** (hash Argon2id en 250-1000ms, endpoint <500ms p95)

---

## Notas Técnicas

### Configuración Argon2id

```typescript
// backend/src/auth/services/password.service.ts
import * as argon2 from 'argon2';

export class PasswordService {
  private readonly ARGON2_CONFIG = {
    type: argon2.argon2id, // Hybrid (resistente a GPU y timing attacks)
    memoryCost: 65536,     // 64 MB
    timeCost: 3,           // 3 iteraciones
    parallelism: 4,        // 4 threads
    hashLength: 32,        // 256-bit hash
  };

  async hashPassword(password: string): Promise<string> {
    const startTime = Date.now();
    const hash = await argon2.hash(password, this.ARGON2_CONFIG);
    const duration = Date.now() - startTime;

    // Validar que el hash tome 250-1000ms (security requirement)
    if (duration < 250 || duration > 1000) {
      console.warn(`Argon2 hash time ${duration}ms outside recommended range`);
    }

    return hash;
  }

  async verifyPassword(hash: string, password: string): Promise<boolean> {
    try {
      return await argon2.verify(hash, password);
    } catch (error) {
      return false;
    }
  }
}
```

### Schema de Validación (Zod)

```typescript
// backend/src/auth/dto/register.dto.ts
import { z } from 'zod';

const PASSWORD_REGEX = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{12,}$/;

export const RegisterSchema = z.object({
  email: z.string()
    .email('Email inválido')
    .max(255, 'Email demasiado largo')
    .transform(val => val.toLowerCase().trim()),

  password: z.string()
    .min(12, 'La contraseña debe tener al menos 12 caracteres')
    .max(128, 'Contraseña demasiado larga')
    .regex(PASSWORD_REGEX, 'La contraseña debe contener mayúscula, minúscula, número y carácter especial')
    .refine(async (pwd) => !await isCommonPassword(pwd), {
      message: 'Contraseña demasiado común, elige otra',
    }),

  first_name: z.string()
    .min(2, 'Nombre demasiado corto')
    .max(50, 'Nombre demasiado largo')
    .regex(/^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$/, 'El nombre solo puede contener letras'),

  last_name: z.string()
    .min(2, 'Apellido demasiado corto')
    .max(50, 'Apellido demasiado largo')
    .regex(/^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$/, 'El apellido solo puede contener letras'),

  tenant_id: z.string().uuid().optional(), // Auto-asignado si no se provee
});

export type RegisterDto = z.infer<typeof RegisterSchema>;
```

### Rate Limiting con Redis

```typescript
// backend/src/auth/middleware/rate-limit.middleware.ts
import { Injectable, HttpException, HttpStatus } from '@nestjs/common';
import { RedisService } from '@/shared/services/redis.service';

@Injectable()
export class RegistrationRateLimiter {
  constructor(private redis: RedisService) {}

  async checkLimit(ip: string): Promise<void> {
    const key = `rate_limit:registration:${ip}`;
    const attempts = await this.redis.get(key);

    if (attempts && parseInt(attempts) >= 5) {
      throw new HttpException(
        'Demasiados intentos de registro. Intenta en 1 hora.',
        HttpStatus.TOO_MANY_REQUESTS
      );
    }

    // Incrementar contador con expiración de 1 hora
    await this.redis.multi()
      .incr(key)
      .expire(key, 3600)
      .exec();
  }
}
```

### Contador de Fallos para CAPTCHA

```typescript
// backend/src/auth/services/captcha-trigger.service.ts
import { Injectable } from '@nestjs/common';
import { RedisService } from '@/shared/services/redis.service';

@Injectable()
export class CaptchaTriggerService {
  constructor(private redis: RedisService) {}

  async incrementFailures(identifier: string): Promise<void> {
    const key = `captcha_failures:${identifier}`;
    await this.redis.incr(key);
    await this.redis.expire(key, 1800); // 30 minutos
  }

  async shouldRequireCaptcha(identifier: string): Promise<boolean> {
    const key = `captcha_failures:${identifier}`;
    const failures = await this.redis.get(key);
    return failures ? parseInt(failures) >= 2 : false;
  }

  async resetFailures(identifier: string): Promise<void> {
    const key = `captcha_failures:${identifier}`;
    await this.redis.del(key);
  }
}
```

### Endpoint de Registro

```typescript
// backend/src/auth/controllers/auth.controller.ts
import { Controller, Post, Body, Req, HttpCode, HttpStatus } from '@nestjs/common';
import { Request } from 'express';

@Controller('auth')
export class AuthController {
  constructor(
    private authService: AuthService,
    private rateLimiter: RegistrationRateLimiter,
    private captchaService: CaptchaTriggerService,
  ) {}

  @Post('register')
  @HttpCode(HttpStatus.CREATED)
  async register(
    @Body() dto: RegisterDto,
    @Req() req: Request,
  ) {
    const ip = req.ip;
    const identifier = `${ip}:${dto.email}`;

    // 1. Verificar rate limiting
    await this.rateLimiter.checkLimit(ip);

    // 2. Verificar si requiere CAPTCHA
    const requiresCaptcha = await this.captchaService.shouldRequireCaptcha(identifier);
    if (requiresCaptcha && !dto.captchaToken) {
      throw new HttpException('CAPTCHA requerido', HttpStatus.FORBIDDEN);
    }

    try {
      const user = await this.authService.register(dto);
      await this.captchaService.resetFailures(identifier);

      return {
        message: 'Registro exitoso. Verifica tu email para activar la cuenta.',
        userId: user.id,
      };
    } catch (error) {
      await this.captchaService.incrementFailures(identifier);
      throw error;
    }
  }
}
```

### Verificación de Email

```typescript
// backend/src/auth/services/email-verification.service.ts
import { Injectable } from '@nestjs/common';
import { randomBytes, createHash } from 'crypto';

@Injectable()
export class EmailVerificationService {
  async generateVerificationToken(userId: string): Promise<string> {
    // Generar token criptográfico
    const token = randomBytes(32).toString('hex');
    const hashedToken = createHash('sha256').update(token).digest('hex');

    // Guardar hash en DB con expiración de 24h
    await this.db.verificationTokens.create({
      user_id: userId,
      token_hash: hashedToken,
      expires_at: new Date(Date.now() + 24 * 60 * 60 * 1000),
    });

    return token; // Enviar solo el token plano por email
  }

  async verifyEmail(token: string): Promise<boolean> {
    const hashedToken = createHash('sha256').update(token).digest('hex');

    const record = await this.db.verificationTokens.findOne({
      where: {
        token_hash: hashedToken,
        expires_at: { $gt: new Date() },
        used: false,
      },
    });

    if (!record) return false;

    // Marcar token como usado y verificar email
    await this.db.transaction(async (trx) => {
      await trx.verificationTokens.update(record.id, { used: true });
      await trx.users.update(record.user_id, { email_verified: true });
    });

    return true;
  }
}
```

---

## Mockups/Diseños

### Formulario de Registro

```
┌─────────────────────────────────────────┐
│         Crear Nueva Cuenta              │
├─────────────────────────────────────────┤
│                                         │
│  Nombre *                               │
│  ┌───────────────────────────────────┐ │
│  │                                   │ │
│  └───────────────────────────────────┘ │
│                                         │
│  Apellido *                             │
│  ┌───────────────────────────────────┐ │
│  │                                   │ │
│  └───────────────────────────────────┘ │
│                                         │
│  Email *                                │
│  ┌───────────────────────────────────┐ │
│  │                                   │ │
│  └───────────────────────────────────┘ │
│                                         │
│  Contraseña *                           │
│  ┌───────────────────────────────────┐ │
│  │                              👁   │ │
│  └───────────────────────────────────┘ │
│  ✓ Al menos 12 caracteres              │
│  ✓ Mayúscula, minúscula                │
│  ✓ Número y carácter especial          │
│                                         │
│  [reCAPTCHA placeholder]                │
│  (Aparece después de 2 intentos)        │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │      CREAR CUENTA                 │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ¿Ya tienes cuenta? Inicia sesión      │
└─────────────────────────────────────────┘
```

---

## Dependencias

### Depende de:
- **US-001-01**: Esquema de Base de Datos (tabla `auth_management.users` debe existir)
- **US-001-03**: API Backend Base (estructura de proyecto, middlewares)

### Bloquea a:
- **US-002-02**: Login y Sesiones (requiere usuarios registrados)
- **US-002-04**: Recuperación de Contraseña (requiere usuarios existentes)

---

## Estimación

- **Story Points**: 12 SP
- **Horas Estimadas**: 16 horas (2 días)
- **Complejidad**: Alta
- **Riesgo**: Alto (funcionalidad crítica de seguridad)

### Desglose:
- Backend API + validaciones: 6 horas
- Argon2id + password requirements: 3 horas
- Rate limiting + CAPTCHA: 3 horas
- Tests (unit + integration + security): 3 horas
- Email verification: 1 hora

---

## Información Adicional

- **Prioridad**: CRÍTICA
- **Sprint**: Sprint 2 (Week 2)
- **Asignado a**: Backend Team Lead
- **Estado**: TODO
- **Tags**: `#authentication` `#security` `#argon2id` `#registration` `#rate-limiting` `#captcha`
- **Fecha Límite**: 2025-11-08

---

## Progreso

- [ ] **0% - Análisis**: Revisión de requisitos y diseño técnico
- [ ] **15% - Setup**: Instalación de dependencias (argon2, redis, captcha)
- [ ] **35% - Implementación**: Código de registro + validaciones
- [ ] **50% - Rate Limiting**: Redis + CAPTCHA trigger
- [ ] **70% - Tests**: Unit + integration tests
- [ ] **85% - Security Testing**: Fuzzing, timing attacks, bypass attempts
- [ ] **100% - Completado**: Code review aprobado, en producción

---

## Comentarios

<!-- Espacio para comentarios del equipo durante el desarrollo -->

