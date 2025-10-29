# Credenciales de Acceso - GLIT Platform

## ⚠️ IMPORTANTE: Contraseñas Actualizadas

Después de los cambios en el sistema de autenticación, se han actualizado las contraseñas de los usuarios de prueba.

---

## 👤 Usuario Estudiante

**Email:** `student@glit.com`
**Contraseña:** `Student123`
**Rol:** `student`
**Estado:** Activo ✅
**Email verificado:** Sí ✅

---

## 🔐 Requisitos de Contraseña

Las contraseñas deben cumplir con:
- Mínimo 8 caracteres
- Al menos 1 letra mayúscula
- Al menos 1 letra minúscula
- Al menos 1 número

---

## 🚀 Inicio de Sesión

### Frontend
1. Navega a: `http://localhost:3000/login`
2. Ingresa las credenciales
3. Click en "Iniciar Sesión"

### API (Pruebas directas)
```bash
curl -X POST http://localhost:3006/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email": "student@glit.com", "password": "Student123"}'
```

---

## ✅ Cambios Aplicados

### 1. Email Verification Deshabilitado
- ✅ Usuarios creados con `email_verified = true`
- ✅ No se requiere verificación de correo
- ✅ Login inmediato después de registro

### 2. Contraseñas Actualizadas
- ✅ Usuario `student@glit.com` con contraseña actualizada
- ✅ Hash bcrypt correctamente almacenado
- ✅ Validación funcionando correctamente

### 3. Estado de Usuario
- ✅ Campo `status` usado en lugar de `is_active`
- ✅ Valores posibles: `active`, `inactive`, `suspended`, `pending`
- ✅ Validación en login funcionando

---

## 🔄 Próximos Pasos

### Para Desarrollo
1. **Reiniciar frontend:** `npm run dev` en `/home/isem/workspace/glit-platform-v2`
2. **Verificar `.env`:** Asegurar que `VITE_USE_MOCK_DATA=false`
3. **Login:** Usar credenciales actualizadas

### Para Nuevos Usuarios
Al registrar un nuevo usuario:
- ✅ Email se verifica automáticamente
- ✅ Usuario puede hacer login inmediatamente
- ✅ Gamificación se inicializa automáticamente (100 ML Coins, rango NACOM)

---

## 🛠️ Troubleshooting

### Error 401 Unauthorized
**Causa:** Token inválido o expirado
**Solución:** Cerrar sesión y volver a iniciar sesión

### Error "Invalid credentials"
**Causa:** Contraseña incorrecta
**Solución:** Verificar que estás usando `Student123` (case-sensitive)

### Error "Account deactivated"
**Causa:** Usuario con status `inactive`
**Solución:** Actualizar status en BD:
```sql
UPDATE auth_management.profiles
SET status = 'active'
WHERE email = 'student@glit.com';
```

### Email no verificado
**Causa:** Usuario antiguo con `email_verified = false`
**Solución:** Actualizar en BD:
```sql
UPDATE auth_management.profiles
SET email_verified = true
WHERE email = 'student@glit.com';
```

---

## 📝 Notas Técnicas

### Backend
- **Puerto:** 3006
- **Base URL:** `http://localhost:3006/api`
- **Health Check:** `http://localhost:3006/api/health`

### Frontend
- **Puerto:** 3000 (por defecto de Vite)
- **Modo:** Desarrollo
- **Mocks:** Deshabilitados (`VITE_USE_MOCK_DATA=false`)

### Base de Datos
- **Host:** localhost
- **Puerto:** 5432
- **Database:** glit_platform
- **User:** glit_user
- **Password:** glit_secure_2024

---

## 🔑 Crear Nuevos Usuarios de Prueba

### Opción 1: Via API
```bash
curl -X POST http://localhost:3006/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "nuevo@ejemplo.com",
    "password": "Nuevo123",
    "firstName": "Nuevo",
    "lastName": "Usuario",
    "role": "student"
  }'
```

### Opción 2: Via Frontend
1. Ir a `http://localhost:3000/register`
2. Llenar el formulario
3. Click en "Registrarse"
4. Serás redirigido automáticamente a login
5. Puedes iniciar sesión inmediatamente

---

## 🎮 Inicialización de Gamificación

Cada nuevo usuario recibe automáticamente:
- **100 ML Coins** (moneda virtual)
- **Rango NACOM** (primer nivel del sistema Maya)
- **Level 1**
- **0 XP** (experiencia)
- **Inventario de power-ups** inicializado

Esto se hace automáticamente via trigger de base de datos al crear el perfil del usuario.

---

**Última actualización:** 21 de octubre de 2025
**Versión:** 1.0.0
