# Row Level Security (RLS) Policies Guide

**Plataforma:** GAMILIT Platform
**PostgreSQL:** 14+
**Total Policies:** 90+
**Ultima actualizacion:** 2025-10-28

---

## Estrategia RLS

### Context Setting

**Middleware para setear contexto:**

```typescript
// Middleware en NestJS
app.use(async (req, res, next) => {
  if (req.user) {
    await db.query(
      'SELECT auth.set_user_context($1, $2, $3)',
      [req.user.id, req.user.role, req.user.tenant_id]
    );
  }
  next();
});
```

**Funcion PostgreSQL:**

```sql
CREATE FUNCTION auth.set_user_context(
    p_user_id UUID,
    p_role TEXT,
    p_tenant_id UUID
) RETURNS VOID AS $$
BEGIN
    PERFORM set_config('app.user_id', p_user_id::TEXT, false);
    PERFORM set_config('app.role', p_role, false);
    PERFORM set_config('app.tenant_id', p_tenant_id::TEXT, false);
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
```

---

## Politicas por Rol

### Student - Ver solo datos propios

```sql
CREATE POLICY student_view_own_stats
ON gamification_system.user_stats
FOR SELECT
USING (user_id = current_setting('app.user_id')::UUID);
```

### Teacher - Ver estudiantes de sus aulas

```sql
CREATE POLICY teacher_view_classroom_students
ON auth_management.profiles
FOR SELECT
USING (
  id IN (
    SELECT cm.student_id
    FROM social_features.classroom_members cm
    JOIN social_features.classrooms c ON cm.classroom_id = c.id
    WHERE c.teacher_id = current_setting('app.user_id')::UUID
  )
);
```

### Admin - Acceso completo a tenant

```sql
CREATE POLICY admin_all_access
ON gamification_system.user_stats
FOR ALL
USING (
  tenant_id = current_setting('app.tenant_id')::UUID
  AND current_setting('app.role') IN ('admin_teacher', 'super_admin')
);
```

---

## Troubleshooting

**Error: "current_setting not found"**
- Causa: Contexto no seteado
- Solucion: Verificar middleware de autenticacion

**Error: "Permission denied"**
- Causa: Politica RLS bloqueando acceso
- Debug: `SET app.user_id = 'uuid'; SET app.role = 'student';`

---

## Referencias

- [ARQUITECTURA-BACKEND.md](./ARQUITECTURA-BACKEND.md)
- [DATABASE-SCHEMA.md](./DATABASE-SCHEMA.md)

**Documento generado:** 2025-10-28
