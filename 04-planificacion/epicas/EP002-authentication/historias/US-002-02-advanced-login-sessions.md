# US-002-02: Login Avanzado con JWT y Gestión de Sesiones

**ID**: US-002-02
**Épica**: EP002 - Sistema de Autenticación y Autorización
**Fecha Creación**: 2025-10-28
**Última Actualización**: 2025-10-28

---

## Historia de Usuario

**Como** usuario registrado de la plataforma
**Quiero** iniciar sesión de forma segura con tokens JWT y gestión de sesiones
**Para** acceder a mi cuenta protegida y mantener sesiones activas de manera controlada

---

## Valor de Negocio

La implementación de autenticación JWT con RS256 proporciona un sistema stateless escalable que elimina la necesidad de almacenamiento de sesiones en servidor. El uso de access tokens de corta duración (15 minutos) combinado con refresh tokens de 7 días balancea seguridad y experiencia de usuario. La gestión de sesiones concurrentes previene abusos y el session fingerprinting añade una capa adicional de seguridad contra robo de tokens. La rotación automática de claves RSA cada 30 días minimiza el impacto de una posible exposición de claves.

---

## Criterios de Aceptación

### CA-001: Generación de Tokens JWT con RS256
**DADO** que un usuario se autentica exitosamente
**CUANDO** se genera el par de tokens
**ENTONCES** el sistema debe:
- Generar access token JWT firmado con RS256 (2048-bit RSA)
- Incluir claims: `sub` (user_id), `email`, `tenant_id`, `role`, `permissions`, `iat`, `exp`
- Establecer expiración de 15 minutos para access token
- Generar refresh token JWT con expiración de 7 días
- Incluir session fingerprint en ambos tokens
- Firmar con clave privada RSA desde secret management

### CA-002: Almacenamiento Seguro en HttpOnly Cookies
**DADO** que se emiten tokens JWT
**CUANDO** se envían al cliente
**ENTONCES** el sistema debe:
- Almacenar access token en cookie `access_token` con flags:
  - `HttpOnly: true` (no accesible desde JavaScript)
  - `Secure: true` (solo HTTPS en producción)
  - `SameSite: Strict` (previene CSRF)
  - `Path: /api`
  - `Max-Age: 900` (15 minutos)
- Almacenar refresh token en cookie `refresh_token` con:
  - `HttpOnly: true`, `Secure: true`, `SameSite: Strict`
  - `Path: /api/auth/refresh`
  - `Max-Age: 604800` (7 días)

### CA-003: Session Fingerprinting
**DADO** que se crea una nueva sesión
**CUANDO** se generan los tokens
**ENTONCES** el sistema debe:
- Capturar User-Agent del cliente
- Registrar IP de origen
- Generar hash SHA256 de `${userAgent}:${ip}:${salt}`
- Incluir fingerprint en claim `fp` del JWT
- Validar fingerprint en cada request protegido
- Rechazar token si fingerprint no coincide (posible robo)

### CA-004: Límite de Sesiones Concurrentes
**DADO** que un usuario inicia sesión
**CUANDO** ya tiene sesiones activas
**ENTONCES** el sistema debe:
- Permitir máximo 3 sesiones concurrentes por usuario
- Almacenar sesiones activas en Redis con TTL de 7 días
- Invalidar sesión más antigua si se excede límite
- Enviar notificación al usuario sobre nueva sesión
- Mostrar lista de sesiones activas en perfil del usuario

### CA-005: Refresh de Access Token
**DADO** que un access token expira
**CUANDO** el cliente llama a `/api/auth/refresh` con refresh token válido
**ENTONCES** el sistema debe:
- Validar refresh token (firma, expiración, fingerprint)
- Verificar que refresh token no esté en blacklist
- Generar nuevo access token (15 min)
- Mantener mismo refresh token (no rotar)
- Actualizar último acceso en Redis session store
- Retornar nuevo access token en cookie

### CA-006: Rotación de Claves RSA
**DADO** que han pasado 30 días desde última rotación
**CUANDO** se ejecuta el job de rotación (cron diario)
**ENTONCES** el sistema debe:
- Generar nuevo par de claves RSA 2048-bit
- Mantener clave anterior activa por 24 horas (grace period)
- Firmar nuevos tokens con clave nueva
- Validar tokens existentes con ambas claves (nueva y anterior)
- Almacenar claves en secret manager (AWS Secrets/Vault)
- Registrar evento de rotación en audit log

### CA-007: Validación de Credenciales en Login
**DADO** que un usuario envía credenciales
**CUANDO** se procesa el login
**ENTONCES** el sistema debe:
- Verificar email existe en tenant
- Validar password con Argon2id
- Verificar que `email_verified: true`
- Verificar que `is_active: true`
- Rechazar login si cuenta bloqueada (`locked_until > now()`)
- Aplicar rate limiting (5 intentos/hora por email)
- Implementar constant-time comparison (prevenir timing attacks)

### CA-008: Manejo de Intentos Fallidos
**DADO** que un usuario falla en el login
**CUANDO** se registran intentos fallidos
**ENTONCES** el sistema debe:
- Incrementar contador de intentos fallidos en Redis
- Bloquear cuenta durante 30 minutos después de 5 intentos
- Registrar evento de seguridad en logs
- Enviar email de alerta al usuario
- Retornar error genérico (no revelar si email existe)

### CA-009: Logout y Revocación de Tokens
**DADO** que un usuario cierra sesión
**CUANDO** se llama a `/api/auth/logout`
**ENTONCES** el sistema debe:
- Agregar refresh token a blacklist en Redis (TTL = 7 días)
- Borrar cookies `access_token` y `refresh_token`
- Remover sesión de lista de sesiones activas
- Registrar evento de logout en audit log
- Retornar status 200 con mensaje de confirmación

### CA-010: Extracción y Validación de JWT en Middleware
**DADO** que se recibe un request a ruta protegida
**CUANDO** el middleware JWT valida la petición
**ENTONCES** el sistema debe:
- Extraer access token de cookie `access_token`
- Verificar firma JWT con clave pública RSA
- Validar expiración (`exp` > now)
- Validar session fingerprint
- Cargar claims en `req.user`
- Rechazar con 401 si token inválido/expirado
- Rechazar con 403 si fingerprint no coincide

---

## Definition of Done

- [ ] **Generación de claves RSA** implementada con almacenamiento seguro
- [ ] **Endpoint `/api/auth/login`** funcional con validación de credenciales
- [ ] **Generación de JWT** (access + refresh) con RS256 y claims correctos
- [ ] **Cookies HttpOnly** configuradas con flags de seguridad (SameSite, Secure)
- [ ] **Session fingerprinting** implementado y validado en cada request
- [ ] **Límite de sesiones concurrentes** (3 max) con almacenamiento en Redis
- [ ] **Endpoint `/api/auth/refresh`** para renovación de access token
- [ ] **Endpoint `/api/auth/logout`** con blacklist de refresh tokens
- [ ] **Middleware de autenticación** que valida JWT en rutas protegidas
- [ ] **Rotación de claves RSA** automatizada con cron job (30 días)
- [ ] **Rate limiting** de login (5 intentos/hora) con bloqueo temporal
- [ ] **Tests unitarios** (>80% coverage):
  - Test: Generación JWT válido con RS256
  - Test: Validación de firma con clave pública
  - Test: Expiración de access token (15 min)
  - Test: Fingerprint inválido rechaza request
  - Test: Sesión 4 invalida la más antigua
  - Test: Refresh token genera nuevo access token
  - Test: Logout agrega refresh token a blacklist
- [ ] **Tests de integración** para flujo completo login → access → refresh → logout
- [ ] **Tests de seguridad**:
  - Timing attack en validación de password
  - Token tampering (modificar claims)
  - Replay attack con token revocado
  - CSRF con cookies SameSite
- [ ] **Documentación API** actualizada (OpenAPI/Swagger)
- [ ] **Code review** aprobado por security lead

---

## Notas Técnicas

### Generación de Claves RSA

```typescript
// backend/src/auth/services/key-management.service.ts
import { generateKeyPairSync } from 'crypto';
import { Injectable } from '@nestjs/common';

@Injectable()
export class KeyManagementService {
  generateRSAKeyPair(): { privateKey: string; publicKey: string } {
    const { privateKey, publicKey } = generateKeyPairSync('rsa', {
      modulusLength: 2048,
      publicKeyEncoding: {
        type: 'spki',
        format: 'pem',
      },
      privateKeyEncoding: {
        type: 'pkcs8',
        format: 'pem',
      },
    });

    return { privateKey, publicKey };
  }

  async rotateKeys(): Promise<void> {
    const { privateKey, publicKey } = this.generateRSAKeyPair();

    // Guardar en secret manager (AWS Secrets Manager, Vault, etc.)
    await this.secretManager.setSecret('jwt_private_key', privateKey);
    await this.secretManager.setSecret('jwt_public_key', publicKey);

    // Mantener clave anterior por 24h (grace period)
    await this.secretManager.setSecret('jwt_private_key_previous',
      await this.secretManager.getSecret('jwt_private_key'),
      { ttl: 86400 }
    );

    console.log('RSA keys rotated successfully');
  }
}
```

### Generación de JWT

```typescript
// backend/src/auth/services/token.service.ts
import * as jwt from 'jsonwebtoken';
import { Injectable } from '@nestjs/common';
import { createHash } from 'crypto';

interface JWTPayload {
  sub: string;        // user_id
  email: string;
  tenant_id: string;
  role: string;
  permissions: string[];
  fp: string;         // fingerprint
}

@Injectable()
export class TokenService {
  constructor(private keyManagement: KeyManagementService) {}

  async generateTokens(
    user: User,
    fingerprint: string
  ): Promise<{ accessToken: string; refreshToken: string }> {
    const privateKey = await this.keyManagement.getPrivateKey();

    const payload: JWTPayload = {
      sub: user.id,
      email: user.email,
      tenant_id: user.tenant_id,
      role: user.role.name,
      permissions: user.role.permissions.map(p => p.name),
      fp: fingerprint,
    };

    const accessToken = jwt.sign(payload, privateKey, {
      algorithm: 'RS256',
      expiresIn: '15m',
      issuer: 'gamilit-auth',
      audience: 'gamilit-api',
    });

    const refreshToken = jwt.sign(
      { sub: user.id, fp: fingerprint, type: 'refresh' },
      privateKey,
      {
        algorithm: 'RS256',
        expiresIn: '7d',
        issuer: 'gamilit-auth',
      }
    );

    return { accessToken, refreshToken };
  }

  async verifyToken(token: string): Promise<JWTPayload> {
    const publicKey = await this.keyManagement.getPublicKey();

    try {
      return jwt.verify(token, publicKey, {
        algorithms: ['RS256'],
        issuer: 'gamilit-auth',
      }) as JWTPayload;
    } catch (error) {
      // Intentar con clave anterior (grace period de rotación)
      const previousKey = await this.keyManagement.getPreviousPublicKey();
      if (previousKey) {
        return jwt.verify(token, previousKey, {
          algorithms: ['RS256'],
          issuer: 'gamilit-auth',
        }) as JWTPayload;
      }
      throw error;
    }
  }
}
```

### Session Fingerprinting

```typescript
// backend/src/auth/services/fingerprint.service.ts
import { createHash, randomBytes } from 'crypto';
import { Injectable } from '@nestjs/common';

@Injectable()
export class FingerprintService {
  private readonly SALT = process.env.FINGERPRINT_SALT || randomBytes(32).toString('hex');

  generateFingerprint(userAgent: string, ip: string): string {
    const data = `${userAgent}:${ip}:${this.SALT}`;
    return createHash('sha256').update(data).digest('hex');
  }

  validateFingerprint(
    requestFingerprint: string,
    tokenFingerprint: string
  ): boolean {
    // Constant-time comparison (prevenir timing attacks)
    if (requestFingerprint.length !== tokenFingerprint.length) {
      return false;
    }

    let result = 0;
    for (let i = 0; i < requestFingerprint.length; i++) {
      result |= requestFingerprint.charCodeAt(i) ^ tokenFingerprint.charCodeAt(i);
    }

    return result === 0;
  }
}
```

### Gestión de Sesiones Concurrentes

```typescript
// backend/src/auth/services/session.service.ts
import { Injectable } from '@nestjs/common';
import { RedisService } from '@/shared/services/redis.service';

interface Session {
  sessionId: string;
  userId: string;
  userAgent: string;
  ip: string;
  createdAt: Date;
  lastAccessAt: Date;
}

@Injectable()
export class SessionService {
  private readonly MAX_SESSIONS = 3;
  private readonly SESSION_TTL = 7 * 24 * 60 * 60; // 7 días

  constructor(private redis: RedisService) {}

  async createSession(
    userId: string,
    sessionId: string,
    userAgent: string,
    ip: string
  ): Promise<void> {
    const sessionsKey = `sessions:${userId}`;
    const sessions = await this.getActiveSessions(userId);

    // Si excede límite, eliminar la más antigua
    if (sessions.length >= this.MAX_SESSIONS) {
      const oldestSession = sessions.sort(
        (a, b) => a.createdAt.getTime() - b.createdAt.getTime()
      )[0];
      await this.revokeSession(userId, oldestSession.sessionId);
    }

    const session: Session = {
      sessionId,
      userId,
      userAgent,
      ip,
      createdAt: new Date(),
      lastAccessAt: new Date(),
    };

    await this.redis.hset(sessionsKey, sessionId, JSON.stringify(session));
    await this.redis.expire(sessionsKey, this.SESSION_TTL);
  }

  async getActiveSessions(userId: string): Promise<Session[]> {
    const sessionsKey = `sessions:${userId}`;
    const sessionData = await this.redis.hgetall(sessionsKey);

    return Object.values(sessionData).map(s => JSON.parse(s));
  }

  async revokeSession(userId: string, sessionId: string): Promise<void> {
    const sessionsKey = `sessions:${userId}`;
    await this.redis.hdel(sessionsKey, sessionId);
  }

  async updateLastAccess(userId: string, sessionId: string): Promise<void> {
    const sessionsKey = `sessions:${userId}`;
    const sessionData = await this.redis.hget(sessionsKey, sessionId);

    if (sessionData) {
      const session = JSON.parse(sessionData);
      session.lastAccessAt = new Date();
      await this.redis.hset(sessionsKey, sessionId, JSON.stringify(session));
    }
  }
}
```

### Endpoint de Login

```typescript
// backend/src/auth/controllers/auth.controller.ts
import { Controller, Post, Body, Req, Res, HttpCode } from '@nestjs/common';
import { Request, Response } from 'express';
import { randomUUID } from 'crypto';

@Controller('auth')
export class AuthController {
  constructor(
    private authService: AuthService,
    private tokenService: TokenService,
    private fingerprintService: FingerprintService,
    private sessionService: SessionService,
  ) {}

  @Post('login')
  @HttpCode(200)
  async login(
    @Body() dto: LoginDto,
    @Req() req: Request,
    @Res() res: Response,
  ) {
    // 1. Validar credenciales
    const user = await this.authService.validateUser(dto.email, dto.password);

    if (!user) {
      throw new UnauthorizedException('Credenciales inválidas');
    }

    // 2. Generar fingerprint
    const userAgent = req.headers['user-agent'] || '';
    const ip = req.ip;
    const fingerprint = this.fingerprintService.generateFingerprint(userAgent, ip);

    // 3. Generar tokens
    const { accessToken, refreshToken } = await this.tokenService.generateTokens(
      user,
      fingerprint
    );

    // 4. Crear sesión
    const sessionId = randomUUID();
    await this.sessionService.createSession(user.id, sessionId, userAgent, ip);

    // 5. Configurar cookies
    res.cookie('access_token', accessToken, {
      httpOnly: true,
      secure: process.env.NODE_ENV === 'production',
      sameSite: 'strict',
      path: '/api',
      maxAge: 15 * 60 * 1000, // 15 minutos
    });

    res.cookie('refresh_token', refreshToken, {
      httpOnly: true,
      secure: process.env.NODE_ENV === 'production',
      sameSite: 'strict',
      path: '/api/auth/refresh',
      maxAge: 7 * 24 * 60 * 60 * 1000, // 7 días
    });

    // 6. Retornar información del usuario (sin tokens)
    return res.json({
      user: {
        id: user.id,
        email: user.email,
        first_name: user.first_name,
        last_name: user.last_name,
        role: user.role.name,
      },
      message: 'Login exitoso',
    });
  }
}
```

### Middleware de Autenticación

```typescript
// backend/src/auth/middleware/jwt-auth.middleware.ts
import { Injectable, NestMiddleware, UnauthorizedException } from '@nestjs/common';
import { Request, Response, NextFunction } from 'express';

@Injectable()
export class JwtAuthMiddleware implements NestMiddleware {
  constructor(
    private tokenService: TokenService,
    private fingerprintService: FingerprintService,
  ) {}

  async use(req: Request, res: Response, next: NextFunction) {
    try {
      // 1. Extraer token de cookie
      const token = req.cookies?.access_token;

      if (!token) {
        throw new UnauthorizedException('Token no proporcionado');
      }

      // 2. Verificar y decodificar token
      const payload = await this.tokenService.verifyToken(token);

      // 3. Validar fingerprint
      const userAgent = req.headers['user-agent'] || '';
      const ip = req.ip;
      const requestFingerprint = this.fingerprintService.generateFingerprint(
        userAgent,
        ip
      );

      if (!this.fingerprintService.validateFingerprint(requestFingerprint, payload.fp)) {
        throw new UnauthorizedException('Sesión sospechosa detectada');
      }

      // 4. Cargar usuario en request
      req.user = {
        id: payload.sub,
        email: payload.email,
        tenant_id: payload.tenant_id,
        role: payload.role,
        permissions: payload.permissions,
      };

      next();
    } catch (error) {
      throw new UnauthorizedException('Token inválido o expirado');
    }
  }
}
```

### Refresh Token Endpoint

```typescript
// backend/src/auth/controllers/auth.controller.ts
@Controller('auth')
export class AuthController {
  @Post('refresh')
  @HttpCode(200)
  async refresh(@Req() req: Request, @Res() res: Response) {
    const refreshToken = req.cookies?.refresh_token;

    if (!refreshToken) {
      throw new UnauthorizedException('Refresh token no proporcionado');
    }

    // 1. Verificar refresh token
    const payload = await this.tokenService.verifyToken(refreshToken);

    // 2. Verificar que no esté en blacklist
    const isBlacklisted = await this.redis.exists(`blacklist:${refreshToken}`);
    if (isBlacklisted) {
      throw new UnauthorizedException('Token revocado');
    }

    // 3. Cargar usuario
    const user = await this.userService.findById(payload.sub);

    // 4. Generar nuevo access token
    const fingerprint = payload.fp;
    const { accessToken } = await this.tokenService.generateTokens(user, fingerprint);

    // 5. Actualizar cookie
    res.cookie('access_token', accessToken, {
      httpOnly: true,
      secure: process.env.NODE_ENV === 'production',
      sameSite: 'strict',
      path: '/api',
      maxAge: 15 * 60 * 1000,
    });

    return res.json({ message: 'Token renovado' });
  }
}
```

### Logout Endpoint

```typescript
// backend/src/auth/controllers/auth.controller.ts
@Controller('auth')
export class AuthController {
  @Post('logout')
  @HttpCode(200)
  async logout(@Req() req: Request, @Res() res: Response) {
    const refreshToken = req.cookies?.refresh_token;

    if (refreshToken) {
      // Agregar refresh token a blacklist (TTL = 7 días)
      await this.redis.setex(
        `blacklist:${refreshToken}`,
        7 * 24 * 60 * 60,
        '1'
      );
    }

    // Borrar cookies
    res.clearCookie('access_token', { path: '/api' });
    res.clearCookie('refresh_token', { path: '/api/auth/refresh' });

    return res.json({ message: 'Logout exitoso' });
  }
}
```

---

## Mockups/Diseños

### Pantalla de Login

```
┌─────────────────────────────────────────┐
│         Iniciar Sesión                  │
├─────────────────────────────────────────┤
│                                         │
│  Email                                  │
│  ┌───────────────────────────────────┐ │
│  │ usuario@ejemplo.com               │ │
│  └───────────────────────────────────┘ │
│                                         │
│  Contraseña                             │
│  ┌───────────────────────────────────┐ │
│  │ ••••••••••••                  👁  │ │
│  └───────────────────────────────────┘ │
│                                         │
│  [ ] Mantener sesión iniciada          │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │      INICIAR SESIÓN               │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ¿Olvidaste tu contraseña?             │
│  ¿No tienes cuenta? Regístrate         │
└─────────────────────────────────────────┘
```

### Panel de Sesiones Activas (Perfil de Usuario)

```
┌─────────────────────────────────────────┐
│     Sesiones Activas (2/3)              │
├─────────────────────────────────────────┤
│                                         │
│  🖥️  Sesión Actual                     │
│  Chrome en Windows                      │
│  IP: 192.168.1.100                      │
│  Última actividad: Hace 5 minutos       │
│  ┌───────────────────────────────────┐ │
│  │   (Sesión actual - no cerrable)   │ │
│  └───────────────────────────────────┘ │
│                                         │
│  📱 iPhone Safari                       │
│  IP: 192.168.1.50                       │
│  Última actividad: Hace 2 horas         │
│  ┌───────────────────────────────────┐ │
│  │      CERRAR SESIÓN                │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ⚠️ Límite: 3 sesiones concurrentes     │
│     Si inicias sesión en otro          │
│     dispositivo, se cerrará la sesión  │
│     más antigua automáticamente.       │
└─────────────────────────────────────────┘
```

---

## Dependencias

### Depende de:
- **US-002-01**: Registro de Usuarios (debe haber usuarios para login)
- **US-001-03**: API Backend Base (estructura de proyecto)

### Bloquea a:
- **US-002-03**: Sistema RBAC (requiere JWT con claims de rol/permisos)
- **US-003-01**: Dashboard Multi-Tenant (requiere autenticación)

---

## Estimación

- **Story Points**: 15 SP
- **Horas Estimadas**: 20 horas (2.5 días)
- **Complejidad**: Alta
- **Riesgo**: Alto (funcionalidad crítica de seguridad)

### Desglose:
- Generación y gestión de claves RSA: 3 horas
- Generación de JWT (access + refresh): 4 horas
- Session fingerprinting: 2 horas
- Gestión de sesiones concurrentes (Redis): 3 horas
- Middleware de autenticación: 2 horas
- Endpoints (login, refresh, logout): 3 horas
- Tests (unit + integration + security): 3 horas

---

## Información Adicional

- **Prioridad**: CRÍTICA
- **Sprint**: Sprint 2 (Week 2)
- **Asignado a**: Backend Security Engineer
- **Estado**: TODO
- **Tags**: `#authentication` `#jwt` `#sessions` `#security` `#rs256` `#fingerprinting`
- **Fecha Límite**: 2025-11-10

---

## Progreso

- [ ] **0% - Análisis**: Revisión de requisitos JWT y diseño de seguridad
- [ ] **15% - Setup**: Generación de claves RSA + almacenamiento seguro
- [ ] **30% - JWT Service**: Implementación de generación y validación de tokens
- [ ] **50% - Sessions**: Redis + gestión de sesiones concurrentes
- [ ] **65% - Endpoints**: Login, refresh, logout implementados
- [ ] **80% - Middleware**: Autenticación en rutas protegidas
- [ ] **95% - Tests**: Unit + integration + security testing
- [ ] **100% - Completado**: Code review aprobado, en producción

---

## Comentarios

<!-- Espacio para comentarios del equipo durante el desarrollo -->

