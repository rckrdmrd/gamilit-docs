# US-002-04: Recuperación Segura de Contraseña

**ID**: US-002-04
**Épica**: EP002 - Sistema de Autenticación y Autorización
**Fecha Creación**: 2025-10-28
**Última Actualización**: 2025-10-28

---

## Historia de Usuario

**Como** usuario que olvidó su contraseña
**Quiero** recuperar el acceso a mi cuenta de forma segura sin comprometer datos
**Para** restablecer mi contraseña y volver a utilizar la plataforma

---

## Valor de Negocio

Un sistema de recuperación de contraseña seguro es esencial para mantener la experiencia del usuario sin comprometer la seguridad. El uso de tokens criptográficos de 32 bytes con SHA256 previene ataques de adivinación, mientras que la expiración de 15 minutos minimiza la ventana de vulnerabilidad. El rate limiting de 1 intento por hora evita ataques de fuerza bruta y enumeración de usuarios. La verificación de geolocalización IP y device fingerprinting detectan intentos sospechosos de recuperación. Las notificaciones bidireccionales (éxito/fallo) alertan al usuario legítimo sobre actividad no autorizada en su cuenta.

---

## Criterios de Aceptación

### CA-001: Generación de Token Criptográfico
**DADO** que un usuario solicita recuperación de contraseña
**CUANDO** se procesa la solicitud
**ENTONCES** el sistema debe:
- Generar token con 32 bytes de entropía (256 bits) usando `crypto.randomBytes(32)`
- Aplicar hash SHA256 al token antes de almacenar en BD
- Almacenar solo el hash del token (nunca el token plano)
- Generar token único que no colisione con tokens existentes
- Asociar token al user_id y tenant_id
- Retornar token plano solo una vez (para envío por email)

### CA-002: Expiración de 15 Minutos
**DADO** que se genera un token de recuperación
**CUANDO** se almacena en la base de datos
**ENTONCES** el sistema debe:
- Establecer `expires_at = NOW() + 15 minutes`
- Validar expiración al intentar usar el token
- Rechazar token si `NOW() > expires_at`
- Retornar error específico: "Token expirado. Solicita uno nuevo."
- Permitir solicitar nuevo token después de expiración

### CA-003: Validación de Uso Único (One-Time Use)
**DADO** que un token es utilizado exitosamente
**CUANDO** se restablece la contraseña
**ENTONCES** el sistema debe:
- Marcar token como `used: true` en la BD
- Rechazar intentos posteriores de uso del mismo token
- Retornar error: "Este enlace ya fue utilizado"
- Invalidar todos los demás tokens pendientes del usuario
- Registrar timestamp de uso en `used_at`

### CA-004: Rate Limiting Estricto
**DADO** que un usuario solicita recuperación de contraseña
**CUANDO** se verifica el límite de intentos
**ENTONCES** el sistema debe:
- Permitir máximo 1 solicitud por hora por email
- Bloquear solicitudes adicionales durante 60 minutos
- Retornar error 429 Too Many Requests
- Mensaje: "Ya solicitaste recuperación. Revisa tu email o espera 1 hora."
- Almacenar límite en Redis con TTL de 3600 segundos
- NO revelar si el email existe (prevenir enumeración)

### CA-005: Email sin Exposición de Datos
**DADO** que se envía email de recuperación
**CUANDO** se genera el contenido del mensaje
**ENTONCES** el email debe:
- NO incluir nombre de usuario completo (solo primer nombre)
- NO exponer información sensible (tenant, rol, etc.)
- Incluir enlace: `https://app.gamilit.com/reset-password?token={token}`
- Incluir timestamp de solicitud
- Incluir IP de origen de la solicitud (geolocalización aproximada)
- Incluir información del dispositivo detectado
- Incluir instrucciones claras de seguridad
- Mencionar: "Si no solicitaste esto, ignora este email y tu cuenta permanece segura"

### CA-006: Verificación de Geolocalización IP
**DADO** que se solicita recuperación de contraseña
**CUANDO** se detecta la IP de origen
**ENTONCES** el sistema debe:
- Obtener geolocalización de IP usando servicio (MaxMind/IP-API)
- Comparar con última IP de login del usuario
- Marcar como sospechosa si país/ciudad difiere significativamente
- Incluir ubicación aproximada en email: "Solicitud desde: Madrid, España"
- Si ubicación sospechosa: requerir verificación adicional (2FA/email secundario)
- Registrar evento de seguridad en audit log

### CA-007: Device Fingerprinting
**DADO** que se accede al enlace de recuperación
**CUANDO** se valida el token
**ENTONCES** el sistema debe:
- Capturar User-Agent del navegador
- Capturar información del dispositivo (OS, browser)
- Comparar con dispositivos conocidos del usuario
- Si dispositivo nuevo + ubicación nueva: enviar alerta adicional
- Mostrar información del dispositivo en confirmación de cambio
- Almacenar fingerprint en tabla `password_reset_tokens`

### CA-008: Notificación de Éxito
**DADO** que la contraseña se restablece exitosamente
**CUANDO** se completa el proceso
**ENTONCES** el sistema debe:
- Enviar email de confirmación al usuario
- Incluir timestamp del cambio
- Incluir IP y ubicación desde donde se realizó
- Incluir información del dispositivo
- Incluir botón de "No fui yo" para reportar actividad sospechosa
- Invalidar todas las sesiones activas (forzar re-login)
- Revocar todos los refresh tokens existentes

### CA-009: Notificación de Fallo/Sospecha
**DADO** que se detecta actividad sospechosa
**CUANDO** ocurren múltiples intentos o anomalías
**ENTONCES** el sistema debe:
- Enviar email de alerta al usuario legítimo
- Detallar: "Se intentó recuperar tu contraseña desde {ubicación}"
- Incluir timestamp e IP de intento sospechoso
- Recomendar cambio de contraseña si no fue él
- Ofrecer enlace para bloquear temporalmente la cuenta
- Registrar evento en audit log con nivel HIGH

### CA-010: Validación de Nueva Contraseña
**DADO** que el usuario proporciona nueva contraseña
**CUANDO** se procesa el restablecimiento
**ENTONCES** el sistema debe:
- Aplicar mismas validaciones que en registro (US-002-01)
- Mínimo 12 caracteres, mayúscula, minúscula, número, especial
- NO permitir contraseña idéntica a la anterior (comparar hash)
- NO permitir contraseñas de lista de comunes
- Hashear con Argon2id (64MB, time: 3, 250-1000ms)
- Actualizar `password_updated_at` timestamp
- Actualizar `password_hash` en tabla users

---

## Definition of Done

- [ ] **Endpoint `POST /api/auth/forgot-password`** implementado
- [ ] **Endpoint `POST /api/auth/reset-password`** implementado
- [ ] **Generación de token criptográfico** con 32 bytes + SHA256 hash
- [ ] **Tabla `password_reset_tokens`** creada en BD
- [ ] **Expiración de 15 minutos** validada correctamente
- [ ] **One-time use** implementado (token se marca como usado)
- [ ] **Rate limiting** de 1 intento/hora con Redis
- [ ] **Email de recuperación** configurado y enviado
- [ ] **Geolocalización IP** integrada (MaxMind/IP-API)
- [ ] **Device fingerprinting** implementado
- [ ] **Email de confirmación** de cambio exitoso
- [ ] **Email de alerta** para actividad sospechosa
- [ ] **Invalidación de sesiones** al cambiar contraseña
- [ ] **Tests unitarios** (>80% coverage):
  - Test: Token generado es único y criptográfico
  - Test: Token expira después de 15 minutos
  - Test: Token usado no puede reutilizarse
  - Test: Rate limiting bloquea múltiples solicitudes
  - Test: Email no expone datos sensibles
  - Test: Geolocalización detecta ubicación sospechosa
  - Test: Nueva contraseña cumple requisitos
- [ ] **Tests de integración** para flujo completo
- [ ] **Tests de seguridad**:
  - Token timing attack (respuesta constante)
  - Email enumeration (respuesta idéntica para email existente/no existente)
  - Token brute force (imposible adivinar 32 bytes)
  - Replay attack con token usado
- [ ] **Documentación API** actualizada
- [ ] **Code review** aprobado por security lead

---

## Notas Técnicas

### Esquema de Base de Datos

```sql
CREATE TABLE auth_management.password_reset_tokens (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth_management.users(id) ON DELETE CASCADE,
  token_hash VARCHAR(64) NOT NULL, -- SHA256 hash (siempre 64 chars hex)
  expires_at TIMESTAMPTZ NOT NULL,
  used BOOLEAN DEFAULT false,
  used_at TIMESTAMPTZ,
  ip_address INET,
  user_agent TEXT,
  geolocation JSONB, -- { country, city, lat, lon }
  device_fingerprint TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(token_hash)
);

CREATE INDEX idx_password_reset_tokens_user ON auth_management.password_reset_tokens(user_id);
CREATE INDEX idx_password_reset_tokens_expiry ON auth_management.password_reset_tokens(expires_at);
CREATE INDEX idx_password_reset_tokens_used ON auth_management.password_reset_tokens(used);
```

### Generación de Token

```typescript
// backend/src/auth/services/password-reset.service.ts
import { randomBytes, createHash } from 'crypto';
import { Injectable } from '@nestjs/common';

@Injectable()
export class PasswordResetService {
  async generateResetToken(userId: string, ip: string, userAgent: string): Promise<string> {
    // 1. Generar token criptográfico
    const token = randomBytes(32).toString('hex'); // 64 caracteres hex
    const tokenHash = createHash('sha256').update(token).digest('hex');

    // 2. Obtener geolocalización
    const geolocation = await this.getGeolocation(ip);

    // 3. Almacenar en BD
    await this.db.passwordResetTokens.create({
      user_id: userId,
      token_hash: tokenHash,
      expires_at: new Date(Date.now() + 15 * 60 * 1000), // 15 minutos
      ip_address: ip,
      user_agent: userAgent,
      geolocation,
      device_fingerprint: this.generateDeviceFingerprint(userAgent, ip),
    });

    // 4. Retornar token plano (solo se usa para email)
    return token;
  }

  async validateToken(token: string): Promise<PasswordResetToken | null> {
    const tokenHash = createHash('sha256').update(token).digest('hex');

    const record = await this.db.passwordResetTokens.findOne({
      where: {
        token_hash: tokenHash,
        used: false,
        expires_at: { $gt: new Date() },
      },
      include: 'user',
    });

    return record;
  }

  async markTokenAsUsed(tokenHash: string): Promise<void> {
    await this.db.passwordResetTokens.update(
      { token_hash: tokenHash },
      { used: true, used_at: new Date() }
    );
  }

  async invalidateUserTokens(userId: string): Promise<void> {
    await this.db.passwordResetTokens.updateMany(
      { user_id: userId, used: false },
      { used: true }
    );
  }

  private generateDeviceFingerprint(userAgent: string, ip: string): string {
    const data = `${userAgent}:${ip}`;
    return createHash('sha256').update(data).digest('hex');
  }

  private async getGeolocation(ip: string): Promise<any> {
    // Integración con MaxMind GeoIP2 o IP-API
    try {
      const response = await fetch(`http://ip-api.com/json/${ip}`);
      const data = await response.json();

      return {
        country: data.country,
        city: data.city,
        lat: data.lat,
        lon: data.lon,
      };
    } catch (error) {
      return null;
    }
  }
}
```

### Endpoint de Solicitud de Recuperación

```typescript
// backend/src/auth/controllers/auth.controller.ts
import { Controller, Post, Body, Req, HttpCode } from '@nestjs/common';
import { Request } from 'express';

@Controller('auth')
export class AuthController {
  constructor(
    private passwordResetService: PasswordResetService,
    private emailService: EmailService,
    private redis: RedisService,
  ) {}

  @Post('forgot-password')
  @HttpCode(200)
  async forgotPassword(@Body() dto: ForgotPasswordDto, @Req() req: Request) {
    const { email } = dto;
    const ip = req.ip;
    const userAgent = req.headers['user-agent'] || '';

    // 1. Verificar rate limiting (no revelar si email existe)
    const rateLimitKey = `password_reset:${email}`;
    const lastAttempt = await this.redis.get(rateLimitKey);

    if (lastAttempt) {
      // Retornar mismo mensaje genérico (prevenir enumeración)
      return {
        message: 'Si el email existe, recibirás instrucciones de recuperación.',
      };
    }

    // 2. Buscar usuario (sin revelar si existe)
    const user = await this.userService.findByEmail(email);

    if (user) {
      // 3. Generar token
      const token = await this.passwordResetService.generateResetToken(
        user.id,
        ip,
        userAgent
      );

      // 4. Enviar email
      await this.emailService.sendPasswordResetEmail(user, token, ip);

      // 5. Establecer rate limit
      await this.redis.setex(rateLimitKey, 3600, Date.now().toString());
    }

    // Siempre retornar mismo mensaje (timing-attack safe)
    await this.constantTimeDelay();

    return {
      message: 'Si el email existe, recibirás instrucciones de recuperación.',
    };
  }

  private async constantTimeDelay(): Promise<void> {
    // Delay constante para prevenir timing attacks
    await new Promise(resolve => setTimeout(resolve, 200));
  }
}
```

### Endpoint de Restablecimiento

```typescript
// backend/src/auth/controllers/auth.controller.ts
@Controller('auth')
export class AuthController {
  @Post('reset-password')
  @HttpCode(200)
  async resetPassword(@Body() dto: ResetPasswordDto, @Req() req: Request) {
    const { token, newPassword } = dto;
    const ip = req.ip;
    const userAgent = req.headers['user-agent'] || '';

    // 1. Validar token
    const resetRecord = await this.passwordResetService.validateToken(token);

    if (!resetRecord) {
      throw new BadRequestException('Token inválido o expirado');
    }

    // 2. Validar nueva contraseña (mismas reglas que registro)
    await this.passwordService.validatePasswordStrength(newPassword);

    // 3. Verificar que no sea la misma contraseña
    const isSamePassword = await this.passwordService.verifyPassword(
      resetRecord.user.password_hash,
      newPassword
    );

    if (isSamePassword) {
      throw new BadRequestException('La nueva contraseña debe ser diferente a la anterior');
    }

    // 4. Hashear nueva contraseña
    const newHash = await this.passwordService.hashPassword(newPassword);

    // 5. Actualizar contraseña
    await this.userService.updatePassword(resetRecord.user.id, newHash);

    // 6. Marcar token como usado
    await this.passwordResetService.markTokenAsUsed(
      createHash('sha256').update(token).digest('hex')
    );

    // 7. Invalidar otros tokens pendientes
    await this.passwordResetService.invalidateUserTokens(resetRecord.user.id);

    // 8. Invalidar todas las sesiones activas
    await this.sessionService.revokeAllUserSessions(resetRecord.user.id);

    // 9. Enviar email de confirmación
    await this.emailService.sendPasswordChangedEmail(
      resetRecord.user,
      ip,
      userAgent
    );

    return {
      message: 'Contraseña restablecida exitosamente. Inicia sesión con tu nueva contraseña.',
    };
  }
}
```

### Template de Email de Recuperación

```typescript
// backend/src/auth/services/email.service.ts
import { Injectable } from '@nestjs/common';

@Injectable()
export class EmailService {
  async sendPasswordResetEmail(user: User, token: string, ip: string): Promise<void> {
    const resetUrl = `${process.env.FRONTEND_URL}/reset-password?token=${token}`;
    const geolocation = await this.getGeolocation(ip);
    const location = geolocation ? `${geolocation.city}, ${geolocation.country}` : 'Ubicación desconocida';

    const htmlContent = `
      <!DOCTYPE html>
      <html>
      <head>
        <meta charset="UTF-8">
        <title>Recuperación de Contraseña</title>
      </head>
      <body style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
        <div style="background-color: #f4f4f4; padding: 20px;">
          <h1 style="color: #333;">Recuperación de Contraseña</h1>

          <p>Hola ${user.first_name},</p>

          <p>Recibimos una solicitud para restablecer la contraseña de tu cuenta.</p>

          <div style="background-color: #fff; padding: 15px; border-left: 4px solid #007bff; margin: 20px 0;">
            <p><strong>Detalles de la solicitud:</strong></p>
            <ul style="list-style: none; padding: 0;">
              <li>📍 Ubicación: ${location}</li>
              <li>🌐 IP: ${ip}</li>
              <li>🕐 Fecha: ${new Date().toLocaleString('es-ES')}</li>
            </ul>
          </div>

          <p>Haz clic en el siguiente botón para restablecer tu contraseña:</p>

          <div style="text-align: center; margin: 30px 0;">
            <a href="${resetUrl}"
               style="background-color: #007bff;
                      color: white;
                      padding: 12px 30px;
                      text-decoration: none;
                      border-radius: 5px;
                      display: inline-block;">
              Restablecer Contraseña
            </a>
          </div>

          <p style="color: #666; font-size: 14px;">
            Este enlace expirará en <strong>15 minutos</strong> por seguridad.
          </p>

          <div style="background-color: #fff3cd; padding: 15px; border-left: 4px solid #ffc107; margin: 20px 0;">
            <p style="margin: 0; color: #856404;">
              ⚠️ <strong>¿No solicitaste esto?</strong><br>
              Si no fuiste tú, ignora este email. Tu cuenta permanece segura y no se realizará ningún cambio.
            </p>
          </div>

          <p style="color: #999; font-size: 12px; margin-top: 30px;">
            Si tienes problemas con el botón, copia y pega este enlace en tu navegador:<br>
            <a href="${resetUrl}" style="color: #007bff;">${resetUrl}</a>
          </p>
        </div>
      </body>
      </html>
    `;

    await this.mailer.send({
      to: user.email,
      subject: 'Recuperación de Contraseña - Gamilit',
      html: htmlContent,
    });
  }

  async sendPasswordChangedEmail(user: User, ip: string, userAgent: string): Promise<void> {
    const geolocation = await this.getGeolocation(ip);
    const location = geolocation ? `${geolocation.city}, ${geolocation.country}` : 'Ubicación desconocida';
    const device = this.parseUserAgent(userAgent);

    const htmlContent = `
      <!DOCTYPE html>
      <html>
      <head>
        <meta charset="UTF-8">
        <title>Contraseña Modificada</title>
      </head>
      <body style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
        <div style="background-color: #f4f4f4; padding: 20px;">
          <h1 style="color: #333;">Contraseña Modificada Exitosamente</h1>

          <p>Hola ${user.first_name},</p>

          <p>Tu contraseña ha sido modificada exitosamente.</p>

          <div style="background-color: #d4edda; padding: 15px; border-left: 4px solid #28a745; margin: 20px 0;">
            <p style="margin: 0; color: #155724;">
              ✓ Tu contraseña fue actualizada el ${new Date().toLocaleString('es-ES')}
            </p>
          </div>

          <div style="background-color: #fff; padding: 15px; border-left: 4px solid #6c757d; margin: 20px 0;">
            <p><strong>Detalles del cambio:</strong></p>
            <ul style="list-style: none; padding: 0;">
              <li>📍 Ubicación: ${location}</li>
              <li>🌐 IP: ${ip}</li>
              <li>💻 Dispositivo: ${device}</li>
              <li>🕐 Fecha: ${new Date().toLocaleString('es-ES')}</li>
            </ul>
          </div>

          <div style="background-color: #f8d7da; padding: 15px; border-left: 4px solid #dc3545; margin: 20px 0;">
            <p style="margin: 0; color: #721c24;">
              ⚠️ <strong>¿No fuiste tú?</strong><br>
              Si no realizaste este cambio, tu cuenta puede estar comprometida.
            </p>
            <div style="text-align: center; margin-top: 15px;">
              <a href="${process.env.FRONTEND_URL}/security/report"
                 style="background-color: #dc3545;
                        color: white;
                        padding: 10px 20px;
                        text-decoration: none;
                        border-radius: 5px;
                        display: inline-block;">
                Reportar Actividad Sospechosa
              </a>
            </div>
          </div>

          <p style="color: #666; font-size: 14px;">
            Por seguridad, todas tus sesiones activas han sido cerradas.
            Deberás iniciar sesión nuevamente con tu nueva contraseña.
          </p>
        </div>
      </body>
      </html>
    `;

    await this.mailer.send({
      to: user.email,
      subject: 'Contraseña Modificada - Gamilit',
      html: htmlContent,
    });
  }

  private parseUserAgent(userAgent: string): string {
    // Parsear User-Agent para extraer browser y OS
    // Usar librería como 'ua-parser-js'
    const parser = require('ua-parser-js');
    const ua = parser(userAgent);
    return `${ua.browser.name} en ${ua.os.name}`;
  }
}
```

---

## Mockups/Diseños

### Formulario de Recuperación

```
┌─────────────────────────────────────────┐
│      ¿Olvidaste tu Contraseña?          │
├─────────────────────────────────────────┤
│                                         │
│  Ingresa tu email y te enviaremos      │
│  instrucciones para recuperar el       │
│  acceso a tu cuenta.                   │
│                                         │
│  Email                                  │
│  ┌───────────────────────────────────┐ │
│  │ usuario@ejemplo.com               │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │      ENVIAR INSTRUCCIONES         │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ← Volver a Iniciar Sesión             │
└─────────────────────────────────────────┘
```

### Formulario de Nueva Contraseña

```
┌─────────────────────────────────────────┐
│      Restablecer Contraseña             │
├─────────────────────────────────────────┤
│                                         │
│  Nueva Contraseña                       │
│  ┌───────────────────────────────────┐ │
│  │                              👁   │ │
│  └───────────────────────────────────┘ │
│  ✓ Al menos 12 caracteres              │
│  ✓ Mayúscula, minúscula                │
│  ✓ Número y carácter especial          │
│                                         │
│  Confirmar Contraseña                   │
│  ┌───────────────────────────────────┐ │
│  │                              👁   │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │   RESTABLECER CONTRASEÑA          │ │
│  └───────────────────────────────────┘ │
│                                         │
└─────────────────────────────────────────┘
```

### Confirmación Exitosa

```
┌─────────────────────────────────────────┐
│             ✓ ¡Listo!                   │
├─────────────────────────────────────────┤
│                                         │
│  Tu contraseña ha sido restablecida    │
│  exitosamente.                          │
│                                         │
│  Por seguridad, hemos cerrado todas    │
│  tus sesiones activas. Debes iniciar   │
│  sesión nuevamente.                     │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │      INICIAR SESIÓN               │ │
│  └───────────────────────────────────┘ │
│                                         │
└─────────────────────────────────────────┘
```

---

## Dependencias

### Depende de:
- **US-002-01**: Registro de Usuarios (debe haber usuarios con emails)
- **US-001-03**: API Backend Base (estructura de proyecto)
- **Servicio de Email**: Configuración de SMTP/SendGrid/SES

### Bloquea a:
- Ninguna (funcionalidad independiente)

---

## Estimación

- **Story Points**: 8 SP
- **Horas Estimadas**: 12 horas (1.5 días)
- **Complejidad**: Media
- **Riesgo**: Medio (funcionalidad de seguridad)

### Desglose:
- Generación de tokens criptográficos: 2 horas
- Endpoints (forgot + reset): 3 horas
- Email templates + envío: 2 horas
- Geolocalización + fingerprinting: 2 horas
- Rate limiting: 1 hora
- Tests (unit + integration + security): 2 horas

---

## Información Adicional

- **Prioridad**: Alta
- **Sprint**: Sprint 2 (Week 2)
- **Asignado a**: Backend Developer
- **Estado**: TODO
- **Tags**: `#password-recovery` `#security` `#email` `#cryptography` `#rate-limiting`
- **Fecha Límite**: 2025-11-11

---

## Progreso

- [ ] **0% - Análisis**: Revisión de requisitos de seguridad
- [ ] **15% - Database**: Tabla de tokens + índices
- [ ] **30% - Token Generation**: Generación criptográfica + SHA256
- [ ] **50% - Endpoints**: Forgot password + reset password
- [ ] **65% - Email**: Templates + geolocalización + fingerprinting
- [ ] **80% - Rate Limiting**: Redis + validaciones
- [ ] **95% - Tests**: Unit + integration + security testing
- [ ] **100% - Completado**: Code review aprobado, en producción

---

## Comentarios

<!-- Espacio para comentarios del equipo durante el desarrollo -->

