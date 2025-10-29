# SOLUCIÓN: JWT Tokens Sin Hash (P0-004)

**CVSS Score:** 8.1 (High)
**Fecha de Identificación:** Octubre 2025
**Estado:** MIGRACIÓN LISTA (pendiente ejecución)
**Prioridad:** P0 - CRÍTICA

---

## Problema

Los refresh tokens JWT se almacenan en **texto plano** en la tabla `sessions`, lo cual permite que un atacante con acceso a la base de datos pueda usar directamente los tokens.

**Ubicación:** Tabla `auth_management.sessions`

**Schema Vulnerable:**

```sql
CREATE TABLE auth_management.sessions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  refresh_token TEXT NOT NULL,  -- Texto plano
  expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now_mexico()
);
```

**Riesgo:**
- Atacante con acceso a BD puede leer tokens directamente
- Tokens comprometidos pueden usarse sin detección
- Rotación de tokens no protege sesiones existentes

---

## Solución

**Hash los refresh tokens con bcrypt** antes de almacenarlos en base de datos.

**Schema Seguro:**

```sql
-- Ya existe migración: migrations/013_hash_refresh_tokens_security_fix.sql
ALTER TABLE auth_management.sessions
ALTER COLUMN refresh_token TYPE TEXT;

COMMENT ON COLUMN auth_management.sessions.refresh_token IS
  'Hashed refresh token (bcrypt). NO almacenar en texto plano.';
```

---

## Archivos A Modificar

### 1. Backend - Crear Sesión

**Archivo:** `/backend/src/modules/auth/auth.service.ts`

```typescript
import bcrypt from 'bcrypt';

async createSession(userId: string, refreshToken: string): Promise<void> {
  // Hash el token antes de guardar
  const hashedToken = await bcrypt.hash(refreshToken, 10);

  await this.sessionRepository.create({
    user_id: userId,
    refresh_token: hashedToken,  // Guardar hash, no texto plano
    expires_at: new Date(Date.now() + 30 * 24 * 60 * 60 * 1000) // 30 días
  });
}
```

### 2. Backend - Validar Refresh Token

**Archivo:** `/backend/src/modules/auth/auth.service.ts`

```typescript
async validateRefreshToken(token: string, userId: string): Promise<boolean> {
  const session = await this.sessionRepository.findByUserId(userId);

  if (!session) {
    return false;
  }

  // Comparar token recibido con hash almacenado
  const isValid = await bcrypt.compare(token, session.refresh_token);

  if (!isValid) {
    return false;
  }

  // Verificar expiración
  if (new Date() > session.expires_at) {
    await this.sessionRepository.delete(session.id);
    return false;
  }

  return true;
}
```

### 3. Backend - Revocar Sesión

```typescript
async revokeSession(userId: string, refreshToken: string): Promise<void> {
  const sessions = await this.sessionRepository.findAllByUserId(userId);

  // Buscar sesión que coincida con el token
  for (const session of sessions) {
    const matches = await bcrypt.compare(refreshToken, session.refresh_token);
    if (matches) {
      await this.sessionRepository.delete(session.id);
      return;
    }
  }

  throw new NotFoundError('Session not found');
}
```

---

## Migración De Base De Datos

**Archivo:** `migrations/013_hash_refresh_tokens_security_fix.sql` (YA EXISTE)

```sql
-- Migración: Hash Refresh Tokens Security Fix
-- Fecha: 2025-10-XX
-- CVSS: 8.1 (High)

BEGIN;

-- Paso 1: Eliminar todas las sesiones existentes (tokens en texto plano)
DELETE FROM auth_management.sessions;

-- Paso 2: Agregar comentario al schema
COMMENT ON COLUMN auth_management.sessions.refresh_token IS
  'Hashed refresh token using bcrypt (salt rounds: 10).
   NEVER store tokens in plain text.
   Use bcrypt.compare() to validate tokens.';

-- Paso 3: Crear índice para búsquedas eficientes
CREATE INDEX IF NOT EXISTS idx_sessions_user_id_expires
ON auth_management.sessions(user_id, expires_at)
WHERE expires_at > NOW();

COMMIT;
```

**Ejecutar migración:**

```bash
# Development
npm run migrate:up 013

# Production
PGPASSWORD='xxx' psql -h [host] -U [user] -d gamilit_platform \
  -f migrations/013_hash_refresh_tokens_security_fix.sql
```

---

## Validación

### Test Unitario

```typescript
// test: session.service.test.ts
describe('Session Service - Token Hashing', () => {
  it('should hash refresh token before saving', async () => {
    const plainToken = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
    const userId = 'user-uuid';

    await authService.createSession(userId, plainToken);

    // Verificar que el token en BD está hasheado
    const session = await sessionRepository.findByUserId(userId);
    expect(session.refresh_token).not.toBe(plainToken);
    expect(session.refresh_token).toMatch(/^\$2[aby]\$\d{2}\$/); // bcrypt hash format
  });

  it('should validate hashed token correctly', async () => {
    const plainToken = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
    const userId = 'user-uuid';

    await authService.createSession(userId, plainToken);

    // Validar con token original
    const isValid = await authService.validateRefreshToken(plainToken, userId);
    expect(isValid).toBe(true);
  });

  it('should reject invalid token', async () => {
    const plainToken = 'valid-token';
    const invalidToken = 'invalid-token';
    const userId = 'user-uuid';

    await authService.createSession(userId, plainToken);

    const isValid = await authService.validateRefreshToken(invalidToken, userId);
    expect(isValid).toBe(false);
  });
});
```

---

## Impacto Y Riesgo

| Aspecto | Antes | Después |
|---------|-------|---------|
| **Token storage** | Texto plano | Bcrypt hash |
| **DB compromise** | Tokens usables | Hash inútil sin rainbow tables |
| **Token visibility** | Cualquiera con acceso DB | No legible |
| **Validación** | Comparación string | bcrypt.compare() |

**Protecciones Implementadas:**
- Tokens hasheados con bcrypt (10 salt rounds)
- Rainbow tables inefectivas
- Comparación segura con bcrypt.compare()
- Sesiones antiguas eliminadas en migración

---

## Consideraciones

### Impacto en Usuarios

**Al ejecutar migración:**
- Todas las sesiones existentes serán ELIMINADAS
- Usuarios deben hacer login nuevamente
- Tokens futuros estarán protegidos

**Recomendación:**
- Ejecutar en horario de bajo tráfico
- Notificar a usuarios con anticipación
- Implementar mensaje amigable: "Por seguridad, necesitas iniciar sesión nuevamente"

### Performance

**bcrypt.hash():**
- Tiempo: ~100ms por token
- Acceptable para login (operación poco frecuente)
- NO usar en endpoints de alta frecuencia

**bcrypt.compare():**
- Tiempo: ~100ms por validación
- Acceptable para refresh token (cada 15 min)

---

## Implementación

### Paso 1: Preparación (30 min)
1. Revisar migración existente (013)
2. Backup de tabla sessions
3. Notificar a usuarios (email/banner)

### Paso 2: Código (2 horas)
1. Modificar auth.service.ts (createSession)
2. Modificar auth.service.ts (validateRefreshToken)
3. Modificar auth.service.ts (revokeSession)
4. Actualizar tests

### Paso 3: Testing (1 hora)
1. Tests unitarios
2. Tests de integración
3. Validar performance (<150ms)

### Paso 4: Deploy (1 hora)
1. Merge código a develop
2. Deploy a staging
3. Ejecutar migración en staging
4. Smoke tests
5. Deploy a production con migración

**Estimado Total:** 4-5 horas

---

## Checklist

- [ ] Migración 013 revisada
- [ ] Backup de tabla sessions
- [ ] Usuarios notificados
- [ ] Código modificado (hash en createSession)
- [ ] Código modificado (compare en validateRefreshToken)
- [ ] Código modificado (revokeSession)
- [ ] Tests unitarios creados
- [ ] Tests pasan sin errores
- [ ] Performance validada (<150ms)
- [ ] Code review completado
- [ ] Deploy a staging
- [ ] Migración ejecutada en staging
- [ ] Smoke tests en staging
- [ ] Deploy a production
- [ ] Migración ejecutada en production

---

## Referencias

- Bcrypt Documentation: https://www.npmjs.com/package/bcrypt
- OWASP Token Storage: https://cheatsheetseries.owasp.org/cheatsheets/JSON_Web_Token_for_Java_Cheat_Sheet.html
- CVSS Calculator: https://www.first.org/cvss/calculator/3.1

---

**Creado:** 28 de Octubre, 2025
**Responsable:** Backend Lead + Security Engineer
**Estado:** Migración lista, pendiente de ejecución
