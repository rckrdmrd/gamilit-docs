# SOLUCIÓN: SQL Injection en RLS Middleware (P0-005)

**CVSS Score:** 8.2 (High)
**Fecha de Identificación:** Octubre 2025
**Estado:** DOCUMENTADO (implementación pendiente)
**Prioridad:** P0 - CRÍTICA

---

## PROBLEMA

El middleware RLS (Row-Level Security) construye queries dinámicas concatenando strings, lo cual es vulnerable a SQL injection.

**Ubicación:** `/backend/src/middleware/rls.middleware.ts`

**Código Vulnerable:**

```typescript
// ❌ VULNERABLE - String concatenation
export const rlsMiddleware = async (req: Request, res: Response, next: NextFunction) => {
  const tenantId = req.user.tenant_id;
  const query = `SET LOCAL rls.tenant_id = '${tenantId}'`;
  await pool.query(query);
  next();
};
```

**Ataque Potencial:**

```typescript
// Si un atacante puede manipular tenant_id:
const maliciousInput = "'; DROP TABLE users; --";
// Query resultante: SET LOCAL rls.tenant_id = ''; DROP TABLE users; --'
```

---

## SOLUCIÓN

Usar **parameterized queries** (prepared statements) para prevenir SQL injection.

**Código Seguro:**

```typescript
// ✅ SEGURO - Parameterized query
export const rlsMiddleware = async (req: Request, res: Response, next: NextFunction) => {
  const tenantId = req.user.tenant_id;

  // PostgreSQL trata $1 como valor literal, no SQL
  await pool.query('SET LOCAL rls.tenant_id = $1', [tenantId]);

  next();
};
```

---

## ARCHIVOS A MODIFICAR

### 1. `/backend/src/middleware/rls.middleware.ts`

**Cambios requeridos:**

```diff
// Línea 23-25 (aproximada)
- const query = `SET LOCAL rls.tenant_id = '${tenantId}'`;
- await pool.query(query);
+ await pool.query('SET LOCAL rls.tenant_id = $1', [tenantId]);

// Línea 45-47 (aproximada) - Si existe configuración de user_id
- const userQuery = `SET LOCAL rls.user_id = '${userId}'`;
- await pool.query(userQuery);
+ await pool.query('SET LOCAL rls.user_id = $1', [userId]);
```

### 2. Validación Adicional (Opcional pero Recomendado)

```typescript
// Agregar validación de UUID antes de ejecutar query
import { validate as isUUID } from 'uuid';

export const rlsMiddleware = async (req: Request, res: Response, next: NextFunction) => {
  const tenantId = req.user.tenant_id;

  // Validar formato UUID
  if (!isUUID(tenantId)) {
    throw new BadRequestError('Invalid tenant_id format');
  }

  await pool.query('SET LOCAL rls.tenant_id = $1', [tenantId]);
  next();
};
```

---

## VALIDACIÓN

### Test de Seguridad

```typescript
// test: rls.middleware.test.ts
describe('RLS Middleware - SQL Injection Protection', () => {
  it('should prevent SQL injection in tenant_id', async () => {
    const maliciousInput = "'; DROP TABLE users; --";
    const req = { user: { tenant_id: maliciousInput } } as Request;

    // Con parameterized queries, PostgreSQL trata como valor literal
    await rlsMiddleware(req, res, next);

    // Verificar que la tabla users sigue existiendo
    const result = await pool.query('SELECT COUNT(*) FROM users');
    expect(result.rows).toBeDefined();
  });

  it('should reject invalid UUID format', async () => {
    const invalidUUID = 'not-a-uuid';
    const req = { user: { tenant_id: invalidUUID } } as Request;

    await expect(rlsMiddleware(req, res, next)).rejects.toThrow('Invalid tenant_id format');
  });
});
```

---

## IMPACTO Y RIESGO

| Aspecto | Antes | Después |
|---------|-------|---------|
| **Vulnerabilidad** | SQL Injection (CVSS 8.2) | Mitigado |
| **Ataque posible** | Ejecución de SQL arbitrario | Bloqueado |
| **Acceso cross-tenant** | Posible | Imposible |
| **Pérdida de datos** | Alta probabilidad | Protegido |

**Escenario de Ataque Mitigado:**
- Atacante NO puede ejecutar DROP TABLE
- Atacante NO puede leer datos de otros tenants
- Atacante NO puede modificar configuración RLS

---

## IMPLEMENTACIÓN

### Paso 1: Modificar Código (30 min)
1. Abrir `/backend/src/middleware/rls.middleware.ts`
2. Reemplazar string concatenation con parameterized queries
3. Agregar validación UUID (opcional)

### Paso 2: Testing (1 hora)
1. Crear test unitario de SQL injection
2. Ejecutar test suite completo
3. Validar que RLS sigue funcionando correctamente

### Paso 3: Code Review (30 min)
1. Revisión por Security Engineer
2. Revisión por Tech Lead
3. Aprobación para merge

### Paso 4: Deploy (1 hora)
1. Merge a develop
2. Deploy a staging
3. Smoke tests en staging
4. Deploy a production

**Estimado Total:** 2-3 horas

---

## CHECKLIST

- [ ] Código modificado con parameterized queries
- [ ] Validación UUID agregada
- [ ] Tests de SQL injection creados
- [ ] Tests pasan sin errores
- [ ] Code review completado
- [ ] Documentación actualizada
- [ ] Deploy a staging exitoso
- [ ] Smoke tests pasan
- [ ] Deploy a production

---

## REFERENCIAS

- OWASP SQL Injection: https://owasp.org/www-community/attacks/SQL_Injection
- PostgreSQL Prepared Statements: https://node-postgres.com/features/queries
- CVSS Calculator: https://www.first.org/cvss/calculator/3.1

---

**Creado:** 28 de Octubre, 2025
**Responsable:** Security Engineer + Backend Lead
**Estado:** Pendiente de implementación
