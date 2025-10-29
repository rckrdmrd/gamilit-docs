# CASOS DE USO: STUDENT

**Proyecto:** Gamilit Platform
**Rol:** Student
**Fecha:** 28 de Octubre, 2025
**Versión:** 1.0

---

## Índice

1. [UC-STU-001: Registro de nuevo estudiante](#uc-stu-001-registro-de-nuevo-estudiante)
2. [UC-STU-002: Onboarding y tutorial inicial](#uc-stu-002-onboarding-y-tutorial-inicial)
3. [UC-STU-003: Seleccionar y resolver ejercicio](#uc-stu-003-seleccionar-y-resolver-ejercicio)
4. [UC-STU-004: Usar power-up durante ejercicio](#uc-stu-004-usar-power-up-durante-ejercicio)
5. [UC-STU-005: Ver progreso y logros personales](#uc-stu-005-ver-progreso-y-logros-personales)
6. [UC-STU-006: Ascender de rango Maya](#uc-stu-006-ascender-de-rango-maya)
7. [UC-STU-007: Participar en leaderboard](#uc-stu-007-participar-en-leaderboard)
8. [UC-STU-008: Unirse a aula con código de invitación](#uc-stu-008-unirse-a-aula-con-código-de-invitación)
9. [UC-STU-009: Ver assignments asignados por teacher](#uc-stu-009-ver-assignments-asignados-por-teacher)
10. [UC-STU-010: Enviar submission de tarea](#uc-stu-010-enviar-submission-de-tarea)
11. [UC-STU-011: Comprar power-up con ML Coins](#uc-stu-011-comprar-power-up-con-ml-coins)
12. [UC-STU-012: Mantener streak diario](#uc-stu-012-mantener-streak-diario)

---

## Introducción

Este documento especifica los casos de uso principales para el rol **Student** en la plataforma GLIT. Los estudiantes son los usuarios principales del sistema, interactuando con contenido educativo gamificado sobre Marie Curie a través de 5 módulos de comprensión lectora con 33 mecánicas educativas implementadas. El sistema utiliza rangos inspirados en la cultura Maya, economía de ML Coins, power-ups, achievements y misiones para maximizar el engagement y el aprendizaje.

---

## UC-STU-001: Registro de nuevo estudiante

### 1. Descripción Breve
Estudiante crea una cuenta nueva en la plataforma GLIT para acceder al contenido educativo gamificado.

### 2. Actores

**Actor Principal:**
- **Rol:** student (no autenticado)
- **Descripción:** Usuario nuevo que desea registrarse en la plataforma para comenzar su aprendizaje.

**Actores Secundarios:**
- **Sistema de Notificaciones** - Envía email de bienvenida
- **Sistema de Gamificación** - Inicializa estadísticas de usuario y otorga ML Coins de bienvenida
- **Sistema de Autenticación** - Valida credenciales y crea sesión

### 3. Precondiciones

1. Usuario no está autenticado en el sistema
2. Usuario tiene acceso a navegador web moderno (Chrome, Firefox, Safari, Edge)
3. Sistema de registro está disponible (endpoint /api/auth/register activo)
4. Base de datos tiene capacidad para nuevos usuarios
5. Conexión a internet estable

### 4. Postcondiciones

**Postcondiciones de Éxito:**
- Usuario registrado en tabla `auth_management.profiles` con status 'active'
- Registro de estadísticas inicializado en tabla `gamification_system.user_stats` con 50 ML Coins de bienvenida
- Rango inicial 'nacom' asignado en tabla `gamification_system.user_ranks`
- JWT token y refresh token generados y entregados al cliente
- Sesión creada en tabla `auth_management.sessions`
- Usuario autenticado y redirigido a página de onboarding
- Email de bienvenida enviado a la bandeja de entrada del usuario

**Postcondiciones de Fallo:**
- Usuario NO creado en base de datos
- No se generan tokens de autenticación
- Usuario informado del error específico (email duplicado, password débil, etc.)
- Sistema permanece en estado consistente (rollback de transacción)

### 5. Flujo Principal (Escenario de Éxito)

1. Usuario navega a la página de registro en URL `/register`

2. Sistema muestra formulario de registro con campos:
   - Email (requerido)
   - Contraseña (requerido, mínimo 8 caracteres)
   - Confirmar contraseña (requerido)
   - Nombre completo (requerido)
   - Fecha de nacimiento (opcional)
   - Checkbox de aceptación de términos y condiciones

3. Usuario completa todos los campos requeridos y marca checkbox de términos

4. Usuario hace clic en botón "Registrarse"

5. Sistema Frontend valida datos localmente:
   - Email tiene formato válido
   - Contraseñas coinciden
   - Contraseña cumple requisitos mínimos (8+ caracteres, 1 mayúscula, 1 número)
   - Nombre completo tiene al menos 3 caracteres
   - Términos fueron aceptados

6. Sistema Frontend envía POST request a `/api/auth/register` con datos validados

7. Sistema Backend valida datos recibidos:
   - Email no existe en base de datos
   - Formato de datos es correcto
   - Contraseña cumple política de seguridad

8. Sistema Backend inicia transacción de base de datos (BEGIN)

9. Sistema Backend hashea contraseña con bcrypt (salt rounds: 12)

10. Sistema Backend inserta nuevo usuario en tabla `auth_management.profiles`:
    - Genera UUID para id
    - Guarda password_hash (no password en texto plano)
    - Asigna role = 'student'
    - Asigna status = 'active'
    - Asigna tenant_id predeterminado
    - Establece created_at = NOW()

11. Sistema de Gamificación inicializa estadísticas del usuario en `gamification_system.user_stats`:
    - ml_coins = 50 (bienvenida)
    - total_xp = 0
    - current_rank = 'nacom'
    - current_streak = 0
    - exercises_completed = 0

12. Sistema de Gamificación crea registro inicial de rango en `gamification_system.user_ranks`:
    - rank_name = 'nacom'
    - is_current = true
    - achieved_at = NOW()

13. Sistema de Gamificación registra transacción de ML Coins en `gamification_system.ml_coins_transactions`:
    - amount = 50
    - transaction_type = 'welcome_bonus'
    - balance_after = 50

14. Sistema Backend genera JWT access token (expiración: 7 días)

15. Sistema Backend genera refresh token (expiración: 30 días)

16. Sistema Backend crea sesión en `auth_management.sessions`:
    - Guarda token hasheado
    - Registra user_agent y IP address
    - Establece expires_at = NOW() + 7 days

17. Sistema Backend confirma transacción (COMMIT)

18. Sistema Backend retorna respuesta exitosa 201 Created con:
    - Datos del usuario (sin password_hash)
    - JWT token
    - Refresh token
    - Estadísticas iniciales

19. Sistema Frontend almacena tokens en localStorage:
    - Guarda access token para requests autenticados
    - Guarda refresh token para renovación de sesión

20. Sistema Frontend actualiza estado global de autenticación en Zustand store:
    - isAuthenticated = true
    - user = datos del usuario
    - stats = estadísticas iniciales

21. Sistema de Notificaciones envía email de bienvenida asíncronamente (no bloquea respuesta)

22. Sistema Frontend redirige a usuario a página de onboarding (`/onboarding`)

23. **Fin del caso de uso exitoso**

### 6. Flujos Alternativos

**A1: Usuario ya tiene cuenta y hace clic en "Ya tengo cuenta"**
- **Punto de divergencia:** Paso 2 del flujo principal
- **Condición:** Usuario hace clic en link "Ya tengo cuenta" en formulario de registro
- **Flujo:**
  1. Sistema redirige a usuario a página de login (`/login`)
  2. **Termina caso de uso** (usuario continúa con UC-Login)

**A2: Usuario se registra con cuenta de organización (código institucional)**
- **Punto de divergencia:** Paso 2 del flujo principal
- **Condición:** Usuario ingresa código de institución educativa en campo opcional
- **Flujo:**
  1. Sistema valida código de institución contra tabla `tenant_management.tenants`
  2. Si código es válido:
     - Sistema asigna tenant_id correspondiente al usuario
     - Sistema marca usuario como perteneciente a organización
     - Usuario obtiene acceso a classrooms de la institución
  3. Si código es inválido:
     - Sistema muestra mensaje "Código de institución inválido"
     - Usuario puede continuar sin código (tenant_id predeterminado)
  4. **Continúa en:** Paso 3 del flujo principal

**A3: Usuario activa creación de avatar personalizado**
- **Punto de divergencia:** Paso 22 del flujo principal (después de registro exitoso)
- **Condición:** Usuario completa registro y es redirigido a onboarding
- **Flujo:**
  1. En página de onboarding, sistema muestra wizard de creación de avatar
  2. Usuario selecciona características de avatar (color de piel, cabello, accesorios)
  3. Sistema genera avatar SVG personalizado
  4. Sistema actualiza campo avatar_url en `auth_management.profiles`
  5. **Continúa en:** Flujo de onboarding (UC-STU-002)

**A4: Usuario se registra desde dispositivo móvil**
- **Punto de divergencia:** Paso 1 del flujo principal
- **Condición:** Usuario accede desde dispositivo móvil (viewport < 768px)
- **Flujo:**
  1. Sistema detecta viewport móvil
  2. Sistema renderiza formulario de registro en layout mobile-optimized
  3. Sistema ajusta validaciones para teclados táctiles
  4. Sistema habilita autofill de navegador móvil
  5. **Continúa en:** Paso 2 del flujo principal con UI adaptada

### 7. Flujos de Excepción

**E1: Email ya registrado en el sistema**
- **Punto de ocurrencia:** Paso 7 del flujo principal (validación backend)
- **Condición de error:** Email existe en tabla `auth_management.profiles`
- **Manejo:**
  1. Sistema Backend detecta email duplicado (constraint violation o query previa)
  2. Sistema Backend retorna error 409 Conflict con código 'EMAIL_ALREADY_EXISTS'
  3. Sistema Frontend muestra mensaje específico: "Este email ya está registrado. ¿Quieres iniciar sesión?"
  4. Sistema Frontend muestra botón "Ir a Login"
  5. Sistema Frontend resalta campo de email en rojo
  6. Si usuario hace clic en "Ir a Login": redirige a `/login` con email pre-rellenado
  7. Si usuario corrige email: **Retorna a** Paso 3 del flujo principal

**E2: Contraseña no cumple política de seguridad**
- **Punto de ocurrencia:** Paso 5 del flujo principal (validación frontend) o Paso 7 (validación backend)
- **Condición de error:** Password no cumple requisitos mínimos
- **Manejo:**
  1. Sistema valida contraseña contra política:
     - Mínimo 8 caracteres
     - Al menos 1 letra mayúscula
     - Al menos 1 número
     - Al menos 1 carácter especial (opcional pero recomendado)
  2. Sistema identifica requisito incumplido
  3. Sistema muestra mensaje específico: "Tu contraseña debe tener [requisito faltante]"
  4. Sistema muestra checklist visual con requisitos:
     - ✅ Mínimo 8 caracteres (verde si cumple, gris si no)
     - ✅ Una mayúscula
     - ✅ Un número
  5. Sistema resalta campo de contraseña en amarillo (warning)
  6. Usuario modifica contraseña
  7. Sistema valida en tiempo real y actualiza checklist
  8. Cuando todos los requisitos se cumplen: botón "Registrarse" se habilita
  9. **Retorna a:** Paso 4 del flujo principal

**E3: Error de conexión durante registro**
- **Punto de ocurrencia:** Paso 6 del flujo principal (envío de request)
- **Condición de error:** Network timeout, servidor no responde, o error HTTP 5xx
- **Manejo:**
  1. Sistema Frontend detecta error de red (timeout después de 10 segundos o error HTTP)
  2. Sistema Frontend guarda datos del formulario en sessionStorage (prevenir pérdida de datos)
  3. Sistema Frontend muestra mensaje: "Error de conexión. Verificando..."
  4. Sistema Frontend intenta reconectar automáticamente (retry con backoff exponencial):
     - Intento 1: inmediato
     - Intento 2: después de 2 segundos
     - Intento 3: después de 5 segundos
  5. Si reconexión exitosa:
     - Sistema recupera datos de sessionStorage
     - Sistema reenvía request de registro
     - **Continúa en:** Paso 7 del flujo principal
  6. Si reconexión falla después de 3 intentos:
     - Sistema muestra mensaje: "No pudimos conectar al servidor. Verifica tu conexión a internet."
     - Sistema mantiene datos en formulario (no se pierden)
     - Sistema muestra botón "Reintentar"
     - Usuario puede hacer clic en "Reintentar" para volver a intentar
  7. **Retorna a:** Paso 4 del flujo principal (usuario puede corregir o reintentar)

**E4: Error de base de datos durante transacción**
- **Punto de ocurrencia:** Entre pasos 8-17 del flujo principal (transacción de DB)
- **Condición de error:** Database constraint violation, connection pool exhausted, query timeout
- **Manejo:**
  1. Sistema Backend detecta error de base de datos durante transacción
  2. Sistema Backend ejecuta ROLLBACK automático (ningún cambio se persiste)
  3. Sistema Backend registra error en logs con contexto completo:
     - Stack trace
     - User data (email ofuscado)
     - Query que falló
     - Timestamp
  4. Sistema Backend clasifica error:
     - Si es error de constraint (unique, foreign key): retorna error 400 Bad Request
     - Si es error de conexión/timeout: retorna error 503 Service Unavailable
     - Si es error desconocido: retorna error 500 Internal Server Error
  5. Sistema Backend retorna respuesta de error con código específico
  6. Sistema Frontend muestra mensaje amigable según tipo de error:
     - Constraint: "Hubo un problema con los datos ingresados"
     - Conexión: "El servicio está temporalmente no disponible"
     - Desconocido: "Ocurrió un error inesperado. Intenta de nuevo"
  7. Sistema Frontend mantiene datos del formulario intactos
  8. Sistema Frontend muestra botón "Reintentar"
  9. Sistema de Monitoreo dispara alerta si tasa de errores > 5% (para investigación ops)
  10. **Retorna a:** Paso 4 del flujo principal

**E5: Términos y condiciones no aceptados**
- **Punto de ocurrencia:** Paso 5 del flujo principal (validación frontend)
- **Condición de error:** Checkbox de términos no está marcado
- **Manejo:**
  1. Usuario intenta hacer clic en "Registrarse" sin marcar checkbox
  2. Sistema Frontend previene envío del formulario
  3. Sistema Frontend muestra mensaje cerca del checkbox: "Debes aceptar los términos y condiciones para continuar"
  4. Sistema Frontend resalta checkbox en rojo con animación de shake
  5. Sistema Frontend hace scroll hasta checkbox si no está visible
  6. Usuario marca checkbox
  7. Mensaje de error desaparece
  8. **Retorna a:** Paso 4 del flujo principal

**E6: Campos requeridos vacíos o incompletos**
- **Punto de ocurrencia:** Paso 5 del flujo principal (validación frontend)
- **Condición de error:** Uno o más campos requeridos están vacíos o incompletos
- **Manejo:**
  1. Usuario intenta enviar formulario con campos vacíos
  2. Sistema Frontend identifica todos los campos inválidos
  3. Sistema Frontend muestra mensajes de error inline debajo de cada campo:
     - Email vacío: "El email es requerido"
     - Contraseña vacía: "La contraseña es requerida"
     - Nombre vacío: "El nombre completo es requerido"
     - Contraseñas no coinciden: "Las contraseñas no coinciden"
  4. Sistema Frontend resalta campos inválidos con borde rojo
  5. Sistema Frontend hace focus en el primer campo inválido
  6. Sistema Frontend deshabilita botón "Registrarse" hasta que todos los campos sean válidos
  7. Usuario corrige campos
  8. Sistema Frontend valida en tiempo real (on blur y on input)
  9. Cuando campo es corregido: mensaje de error desaparece y borde rojo se remueve
  10. Cuando todos los campos son válidos: botón "Registrarse" se habilita
  11. **Retorna a:** Paso 4 del flujo principal

### 8. Requisitos No Funcionales

**Performance:**
- Tiempo de respuesta del endpoint de registro: < 1.5 segundos (p95)
- Validación frontend: < 100ms
- Carga de página de registro: < 2 segundos
- Hash de contraseña (bcrypt): 10-12 rounds (balance seguridad/performance)

**Usabilidad:**
- Formulario completamente accesible (WCAG 2.1 nivel AA)
- Labels asociados correctamente con inputs (for/id)
- Mensajes de error descriptivos y accionables
- Soporte para screen readers (ARIA labels, roles)
- Indicadores de campo requerido visibles (* rojo)
- Password strength meter visual
- Confirmación de contraseña en tiempo real
- Autofill compatible (autocomplete attributes)

**Seguridad:**
- Contraseñas hasheadas con bcrypt (NUNCA almacenar en texto plano)
- Validación de email format en backend (prevenir injection)
- Rate limiting: máximo 5 intentos de registro por IP por hora
- Captcha después de 3 intentos fallidos (prevenir bots)
- JWT tokens con expiración corta (7 días access, 30 días refresh)
- Refresh tokens hasheados en base de datos
- HTTPS obligatorio en producción
- Headers de seguridad (HSTS, CSP, X-Frame-Options)
- Password policy enforcement (backend validation)
- SQL injection prevention (prepared statements)

**Disponibilidad:**
- Uptime requerido: 99.5% (permitir ~3.6 horas downtime/mes)
- Degradación graciosa si servicio de email falla (registro continúa, email se encola)
- Database failover automático (replica en standby)
- Sistema debe manejar 100 registros simultáneos sin degradación

**Escalabilidad:**
- Sistema debe soportar 1,000 registros por día sin optimizaciones adicionales
- Connection pool de DB debe manejar picos de tráfico (mínimo 20 conexiones)
- Session storage escalable (Redis en producción, memory en dev)

**Auditabilidad:**
- Todos los registros se logean con timestamp y metadata
- Intentos fallidos de registro se registran (para análisis de fraude)
- Logs incluyen IP address, user agent, email (ofuscado)
- Retención de logs: mínimo 90 días

### 9. Reglas de Negocio

- **RN-001:** Email debe ser único en toda la plataforma (constraint en base de datos)
- **RN-002:** Solo se permite un registro por email (no múltiples cuentas)
- **RN-003:** Contraseña debe tener mínimo 8 caracteres, 1 mayúscula, 1 número
- **RN-004:** Nombre completo debe tener al menos 3 caracteres y máximo 100
- **RN-005:** Usuario inicia siempre con rango 'nacom' (primer rango Maya)
- **RN-006:** Usuario recibe 50 ML Coins de bienvenida al registrarse
- **RN-007:** Edad mínima para registro: 13 años (COPPA compliance - verificar en producción)
- **RN-008:** Usuario debe aceptar términos y condiciones explícitamente
- **RN-009:** Rol predeterminado es 'student' (solo admin puede crear otros roles)
- **RN-010:** Status inicial es 'active' (usuario puede usar sistema inmediatamente)
- **RN-011:** JWT access token expira en 7 días, refresh token en 30 días
- **RN-012:** Email de bienvenida se envía asíncronamente (no bloquea registro)
- **RN-013:** Sesión se crea automáticamente al registrarse (auto-login)
- **RN-014:** Tenant_id predeterminado se asigna si usuario no proporciona código institucional

### 10. Trazabilidad

**Endpoints Involucrados:**
- `POST /api/auth/register` - Endpoint principal de registro
- `POST /api/auth/login` - Usado en flujo alternativo si email existe
- `GET /api/auth/validate-email/:email` - Validación previa de email (opcional, para UX)

**Componentes Frontend:**
- `src/features/auth/pages/RegisterPage.tsx` - Página principal de registro
- `src/features/auth/components/RegisterForm.tsx` - Formulario de registro
- `src/features/auth/store/authStore.ts` - Zustand store de autenticación
- `src/services/api/authAPI.ts` - Cliente API de autenticación
- `src/features/auth/components/PasswordStrengthMeter.tsx` - Indicador de fortaleza de contraseña
- `src/features/auth/utils/validation.ts` - Utilidades de validación
- `src/features/auth/components/TermsCheckbox.tsx` - Checkbox de términos

**Servicios Backend:**
- `src/modules/auth/auth.controller.ts` - Controlador de autenticación
- `src/modules/auth/auth.service.ts` - Lógica de negocio de autenticación
- `src/modules/auth/auth.repository.ts` - Acceso a datos de usuarios
- `src/modules/gamification/stats.service.ts` - Inicialización de estadísticas de gamificación
- `src/modules/gamification/ranks.service.ts` - Asignación de rango inicial
- `src/modules/notifications/email.service.ts` - Envío de email de bienvenida
- `src/middleware/validation.middleware.ts` - Validación de datos de entrada
- `src/utils/encryption.ts` - Hashing de contraseñas con bcrypt

**Tablas de Base de Datos:**
- `auth_management.profiles` - Tabla principal de usuarios
- `auth_management.sessions` - Sesiones activas
- `gamification_system.user_stats` - Estadísticas de gamificación
- `gamification_system.user_ranks` - Historial de rangos
- `gamification_system.ml_coins_transactions` - Transacciones de ML Coins
- `tenant_management.tenants` - Organizaciones (para código institucional)

**Tests Relacionados:**
- `src/modules/auth/__tests__/auth.service.test.ts` - Tests unitarios de servicio de auth
- `src/modules/auth/__tests__/auth.controller.test.ts` - Tests unitarios de controlador
- `src/modules/auth/__tests__/register.integration.test.ts` - Tests de integración de registro
- `tests/e2e/auth/register.e2e.test.ts` - Tests end-to-end de flujo completo de registro
- `tests/e2e/auth/register-validation.e2e.test.ts` - Tests de validaciones de formulario

**User Stories:**
- US-001-01: Registro de usuario con email y contraseña
- US-001-02: Validación de datos de registro
- US-004-01: Inicialización de sistema de gamificación para nuevo usuario

### 11. Diagramas

#### Diagrama de Secuencia (Mermaid)

```mermaid
sequenceDiagram
    actor Student
    participant UI as RegisterPage
    participant Store as authStore
    participant API as authAPI
    participant Backend as Auth Controller
    participant AuthSvc as Auth Service
    participant DB as PostgreSQL
    participant GamifSvc as Gamification Service
    participant EmailSvc as Email Service

    Student->>UI: Ingresa email, password, nombre
    Student->>UI: Click "Registrarse"
    UI->>UI: Valida datos localmente

    alt Validación falla
        UI-->>Student: Muestra errores inline
        Note over Student,UI: Usuario corrige errores
    end

    UI->>Store: register(email, password, name)
    Store->>API: POST /auth/register
    API->>Backend: { email, password, name }

    Backend->>Backend: Valida formato de datos
    Backend->>AuthSvc: register(userData)

    AuthSvc->>DB: SELECT email WHERE email = ?
    DB-->>AuthSvc: null (email no existe)

    AuthSvc->>AuthSvc: Hash password con bcrypt
    AuthSvc->>DB: BEGIN TRANSACTION

    AuthSvc->>DB: INSERT INTO profiles (...)
    DB-->>AuthSvc: User created (UUID)

    AuthSvc->>GamifSvc: initializeUserStats(userId)
    GamifSvc->>DB: INSERT INTO user_stats (ml_coins=50)
    GamifSvc->>DB: INSERT INTO user_ranks (rank='nacom')
    GamifSvc->>DB: INSERT INTO ml_coins_transactions
    DB-->>GamifSvc: Stats initialized

    AuthSvc->>AuthSvc: Generate JWT tokens
    AuthSvc->>DB: INSERT INTO sessions (token_hash)

    AuthSvc->>DB: COMMIT TRANSACTION
    DB-->>AuthSvc: Transaction committed

    AuthSvc-->>Backend: { user, token, refreshToken }
    Backend-->>API: 201 Created { data: {...} }
    API-->>Store: Registration successful

    Store->>Store: Save tokens to localStorage
    Store->>Store: Update auth state
    Store-->>UI: isAuthenticated = true

    par Async Email Sending
        Backend->>EmailSvc: sendWelcomeEmail(email)
        EmailSvc->>EmailSvc: Queue email
        Note over EmailSvc: Email enviado asíncronamente
    end

    UI-->>Student: Redirect to /onboarding
    Student->>Student: Ve pantalla de onboarding
```

#### Diagrama de Estados del Usuario

```mermaid
stateDiagram-v2
    [*] --> NoRegistrado: Usuario visita sitio
    NoRegistrado --> RegistrandoDatos: Completa formulario
    RegistrandoDatos --> ValidandoDatos: Click "Registrarse"

    ValidandoDatos --> ErrorValidacion: Datos inválidos
    ErrorValidacion --> RegistrandoDatos: Corrige errores

    ValidandoDatos --> CreandoCuenta: Datos válidos
    CreandoCuenta --> ErrorCreacion: Error de servidor/DB
    ErrorCreacion --> RegistrandoDatos: Retry

    CreandoCuenta --> CuentaCreada: Transacción exitosa
    CuentaCreada --> SesionIniciada: Auto-login
    SesionIniciada --> [*]: Redirige a onboarding
```

### 12. Mockups / Wireframes

**Pantalla 1: Formulario de Registro**
```
┌─────────────────────────────────────────┐
│  GLIT - Registro de Nueva Cuenta       │
├─────────────────────────────────────────┤
│                                         │
│  Email *                                │
│  [_________________________________]    │
│                                         │
│  Contraseña *                           │
│  [_________________________________] 👁  │
│  ✅ Mínimo 8 caracteres                 │
│  ✅ Una mayúscula                       │
│  ✅ Un número                           │
│                                         │
│  Confirmar Contraseña *                 │
│  [_________________________________] 👁  │
│                                         │
│  Nombre Completo *                      │
│  [_________________________________]    │
│                                         │
│  Código de Institución (opcional)       │
│  [_____________]  [Validar]             │
│                                         │
│  ☐ Acepto términos y condiciones       │
│                                         │
│  [    Registrarse    ]                  │
│                                         │
│  ¿Ya tienes cuenta? Inicia sesión      │
└─────────────────────────────────────────┘
```

**Pantalla 2: Registro Exitoso (antes de redirección)**
```
┌─────────────────────────────────────────┐
│           ¡Bienvenido a GLIT!           │
├─────────────────────────────────────────┤
│                                         │
│              🎉  ✨  🎊                 │
│                                         │
│  Tu cuenta ha sido creada exitosamente │
│                                         │
│  Has recibido:                          │
│  💰 50 ML Coins de bienvenida           │
│  🏆 Rango Nacom (Iniciado)              │
│                                         │
│  [  Comenzar mi aventura  ]             │
│                                         │
│  (Redirigiendo en 3 segundos...)        │
└─────────────────────────────────────────┘
```

**Pantalla 3: Error de Validación**
```
┌─────────────────────────────────────────┐
│  GLIT - Registro de Nueva Cuenta       │
├─────────────────────────────────────────┤
│                                         │
│  Email *                                │
│  [test@example.com________________]    │
│  ❌ Este email ya está registrado      │
│     ¿Quieres iniciar sesión?           │
│                                         │
│  Contraseña *                           │
│  [_________________________________] 👁  │
│  ❌ Tu contraseña debe tener:          │
│  ❌ Mínimo 8 caracteres                │
│  ✅ Una mayúscula                      │
│  ❌ Un número                          │
│                                         │
│  ...                                    │
└─────────────────────────────────────────┘
```

### 13. Criterios de Aceptación

**Funcionales:**
- [ ] Usuario puede completar formulario de registro con todos los campos requeridos
- [ ] Sistema valida email, contraseña y nombre en frontend antes de enviar
- [ ] Sistema muestra mensajes de error descriptivos para cada campo inválido
- [ ] Sistema previene registro con email duplicado
- [ ] Sistema hashea contraseña con bcrypt antes de almacenar
- [ ] Sistema genera JWT access token y refresh token válidos
- [ ] Sistema crea registro en tabla `auth_management.profiles`
- [ ] Sistema inicializa estadísticas de gamificación con 50 ML Coins
- [ ] Sistema asigna rango inicial 'nacom'
- [ ] Sistema crea sesión automáticamente (auto-login)
- [ ] Sistema redirige a página de onboarding después de registro exitoso
- [ ] Sistema envía email de bienvenida (asíncronamente)
- [ ] Checkbox de términos y condiciones es obligatorio
- [ ] Link "Ya tengo cuenta" redirige a página de login
- [ ] Sistema muestra password strength meter visual

**No Funcionales:**
- [ ] Registro completa en menos de 1.5 segundos (p95)
- [ ] Formulario es completamente accesible (WCAG 2.1 AA)
- [ ] Sistema soporta 100 registros simultáneos sin degradación
- [ ] Rate limiting previene más de 5 registros por IP por hora
- [ ] Contraseñas NUNCA se almacenan en texto plano
- [ ] Tokens se guardan hasheados en base de datos
- [ ] Sistema funciona en Chrome, Firefox, Safari, Edge (últimas 2 versiones)
- [ ] Formulario es responsive (mobile, tablet, desktop)
- [ ] Transacción de DB hace rollback automático en caso de error
- [ ] Logs capturan todos los intentos de registro (éxito y fallo)

**Tests:**
- [ ] Tests unitarios de validación de formulario pasan al 100%
- [ ] Tests de integración de endpoint /auth/register pasan al 100%
- [ ] Tests e2e de flujo completo de registro pasan al 100%
- [ ] Tests de seguridad (SQL injection, XSS) pasan al 100%
- [ ] Tests de concurrencia (100 registros simultáneos) pasan
- [ ] Tests de manejo de errores (DB down, email service down) pasan

### 14. Notas Adicionales

**Consideraciones de Diseño:**
- Formulario sigue principio de "progressive disclosure" (campos opcionales colapsados)
- Password strength meter usa librería zxcvbn para análisis robusto
- Email de bienvenida incluye link de verificación (feature futura)
- Avatar predeterminado se genera con librería boring-avatars basado en email hash

**Deuda Técnica Conocida:**
- Email verification no está implementada (usuarios pueden registrarse con emails falsos)
- Captcha solo se activa después de 3 intentos (debería ser desde el inicio en producción)
- Password reset flow no existe aún (blocker para producción)
- Social login (Google, Facebook) no implementado (en backlog)

**Features Futuras Relacionadas:**
- Email verification con link de confirmación
- OAuth/Social login (Google, Microsoft, Apple)
- 2FA opcional para mayor seguridad
- Verificación de edad para COPPA compliance
- Soporte para registro de teachers y admins (requiere código especial)
- Integración con sistema de referral (invita un amigo)

**Lecciones Aprendidas de Implementación:**
- Usar transacciones de DB es CRÍTICO para mantener consistencia
- Validación debe ser tanto frontend (UX) como backend (seguridad)
- Rate limiting previno 500+ intentos de bots en primera semana de beta
- Email service debe ser asíncrono para no bloquear registro

**Consideraciones de Seguridad Adicionales:**
- Implementar honeypot field para prevenir bots (campo invisible)
- Considerar CAPTCHA v3 de Google (invisible, basado en comportamiento)
- Rate limiting debe ser por IP + email (prevenir distributed attacks)
- Logs de registro deben ser monitoreados para detectar patrones de fraude

### 15. Historial de Cambios

| Fecha | Versión | Autor | Cambios |
|-------|---------|-------|---------|
| 2025-10-28 | 1.0 | Claude Code | Creación inicial del caso de uso UC-STU-001 |

---

## UC-STU-002: Onboarding y tutorial inicial

### 1. Descripción Breve
Estudiante completa wizard de onboarding interactivo que explica mecánicas principales de la plataforma y sistema de gamificación Maya.

### 2. Actores

**Actor Principal:**
- **Rol:** student (recién registrado)
- **Descripción:** Usuario nuevo que acaba de completar registro y necesita entender cómo usar la plataforma.

**Actores Secundarios:**
- **Sistema de Tutorial** - Guía paso a paso del onboarding
- **Sistema de Gamificación** - Otorga achievement "Tutorial Completado"
- **Sistema de Progreso** - Marca onboarding como completado

### 3. Precondiciones

1. Usuario completó registro exitosamente (UC-STU-001)
2. Usuario está autenticado con sesión válida
3. Usuario NO ha completado onboarding previamente (flag `onboarding_completed = false`)
4. Usuario fue redirigido a página `/onboarding`
5. Usuario tiene estadísticas inicializadas con rango 'nacom' y 50 ML Coins

### 4. Postcondiciones

**Postcondiciones de Éxito:**
- Campo `onboarding_completed = true` en tabla `auth_management.profiles`
- Usuario comprende conceptos básicos: ML Coins, XP, Rangos Maya, Módulos
- Usuario desbloqueó achievement "Primer Paso" (+10 ML Coins)
- Usuario fue redirigido a dashboard principal (`/dashboard`)
- Sistema registró timestamp de completación de onboarding
- Usuario puede acceder libremente a todas las features de la plataforma

**Postcondiciones de Fallo:**
- Onboarding permanece incompleto (flag = false)
- Usuario puede saltarse onboarding pero verá tooltip prompts en dashboard
- Sistema registra que usuario saltó onboarding (para analytics)

### 5. Flujo Principal (Escenario de Éxito)

1. Usuario llega a página de onboarding (`/onboarding`) después de registro exitoso

2. Sistema muestra pantalla de bienvenida con animación de confeti:
   - Mensaje: "¡Bienvenido a GLIT, [Nombre]!"
   - Ícono de rango Nacom destacado
   - Texto: "Comenzarás tu aventura como Nacom, el primer rango Maya"
   - Botón "Comenzar Tutorial"

3. Usuario hace clic en "Comenzar Tutorial"

4. Sistema muestra Paso 1/5 del wizard: "¿Qué es GLIT?"
   - Video corto animado (30 segundos) explicando concepto general
   - Texto: "GLIT es una plataforma educativa gamificada donde aprenderás sobre Marie Curie"
   - "Completarás ejercicios interactivos y ganarás recompensas"
   - Botón "Siguiente"

5. Usuario hace clic en "Siguiente"

6. Sistema muestra Paso 2/5: "Sistema de Rangos Maya"
   - Diagrama visual de 5 rangos: Nacom → Batab → Holcatte → Guerrero → Mercenario
   - Explicación: "Al completar módulos, ascenderás de rango"
   - Cada rango tiene multiplicador de recompensas mayor
   - Highlight en rango actual (Nacom) con badge
   - Botón "Siguiente"

7. Usuario hace clic en "Siguiente"

8. Sistema muestra Paso 3/5: "ML Coins y XP"
   - Animación de monedas cayendo
   - Explicación: "ML Coins = Machine Learning Coins, nuestra moneda virtual"
   - "Gana ML Coins completando ejercicios y úsalos para comprar power-ups"
   - "XP te ayuda a subir de nivel y desbloquear contenido"
   - Balance actual mostrado: "Tienes 50 ML Coins de bienvenida"
   - Botón "Siguiente"

9. Usuario hace clic en "Siguiente"

10. Sistema muestra Paso 4/5: "Módulos y Ejercicios"
    - Tarjetas de los 5 módulos:
      - Módulo 1: Comprensión Literal
      - Módulo 2: Comprensión Inferencial
      - Módulo 3: Comprensión Crítica
      - Módulo 4: Lectura Digital
      - Módulo 5: Producción de Textos
    - Explicación: "Cada módulo tiene ejercicios interactivos sobre Marie Curie"
    - "Crucigramas, líneas de tiempo, debates digitales y más"
    - Botón "Siguiente"

11. Usuario hace clic en "Siguiente"

12. Sistema muestra Paso 5/5: "Power-ups y Achievements"
    - Íconos de 3 power-ups con descripciones:
      - Pistas (15 ML): Revela hints
      - Visión Lectora (25 ML): Resalta keywords
      - Segunda Oportunidad (40 ML): Reintenta sin penalización
    - Grid de achievements con algunos bloqueados (siluetas)
    - Explicación: "Desbloquea logros especiales completando desafíos"
    - Botón "Completar Tutorial"

13. Usuario hace clic en "Completar Tutorial"

14. Sistema ejecuta POST request a `/api/auth/complete-onboarding` con userId

15. Sistema Backend actualiza tabla `auth_management.profiles`:
    - SET onboarding_completed = true
    - SET onboarding_completed_at = NOW()

16. Sistema de Gamificación desbloquea achievement "Primer Paso":
    - INSERT INTO user_achievements (achievement_id = 'first_step', user_id, unlocked_at = NOW())
    - Otorga +10 ML Coins (INSERT INTO ml_coins_transactions)
    - Actualiza user_stats (ml_coins = 60)

17. Sistema Frontend muestra modal de achievement desbloqueado:
    - Animación de confeti
    - Badge de "Primer Paso" con brillo
    - Texto: "¡Desbloqueaste tu primer logro!"
    - "+10 ML Coins ganados"
    - Botón "¡Genial!"

18. Usuario hace clic en "¡Genial!" en modal

19. Sistema Frontend actualiza estado global:
    - authStore.user.onboarding_completed = true
    - economyStore.mlCoins = 60
    - achievementsStore.achievements.push(newAchievement)

20. Sistema Frontend redirige a usuario a dashboard principal (`/dashboard`)

21. Sistema muestra dashboard con tooltip de ayuda en primer elemento:
    - Flecha apuntando a "Módulo 1"
    - Texto: "¡Comienza aquí tu primera aventura!"
    - Auto-desaparece después de 5 segundos

22. **Fin del caso de uso exitoso**

### 6. Flujos Alternativos

**A1: Usuario hace clic en "Saltar Tutorial"**
- **Punto de divergencia:** Pasos 2, 4, 6, 8, 10 del flujo principal (cada paso del wizard)
- **Condición:** Usuario hace clic en link "Saltar tutorial" visible en todas las pantallas
- **Flujo:**
  1. Sistema muestra modal de confirmación: "¿Seguro que quieres saltar el tutorial?"
  2. Sistema muestra dos opciones:
     - "Sí, ir al dashboard" (botón secundario)
     - "No, continuar tutorial" (botón primario destacado)
  3. Si usuario hace clic en "Sí, ir al dashboard":
     - Sistema registra evento de analytics: `onboarding_skipped`
     - Sistema NO actualiza flag onboarding_completed (permanece false)
     - Sistema registra timestamp de skip en campo `onboarding_skipped_at`
     - Sistema redirige a dashboard
     - Dashboard mostrará tooltips contextuales al interactuar con features
     - **Termina caso de uso**
  4. Si usuario hace clic en "No, continuar tutorial":
     - Modal se cierra
     - **Retorna a:** Paso actual del wizard

**A2: Usuario regresa a paso anterior del wizard**
- **Punto de divergencia:** Pasos 4, 6, 8, 10 del flujo principal (pasos 2-5 del wizard)
- **Condición:** Usuario hace clic en botón "Anterior" visible en wizard
- **Flujo:**
  1. Sistema guarda estado actual del paso
  2. Sistema anima transición hacia la izquierda
  3. Sistema renderiza paso anterior del wizard
  4. Usuario puede revisar contenido nuevamente
  5. **Retorna a:** Paso que usuario desea revisar

**A3: Usuario cierra pestaña/navegador durante onboarding**
- **Punto de divergencia:** Cualquier paso del flujo principal
- **Condición:** Usuario cierra ventana o se desconecta antes de completar
- **Flujo:**
  1. Sistema no actualiza flag onboarding_completed (permanece false)
  2. Al volver a iniciar sesión: Sistema detecta onboarding incompleto
  3. Sistema muestra modal: "¿Quieres continuar con el tutorial?"
  4. Si usuario acepta: Sistema redirige a `/onboarding` en el paso donde lo dejó
  5. Si usuario rechaza: Sistema redirige a dashboard con tooltips contextuales
  6. **Continúa en:** Paso donde usuario lo dejó o Flujo alternativo A1

**A4: Usuario prefiere modo interactivo del tutorial**
- **Punto de divergencia:** Paso 2 del flujo principal (bienvenida)
- **Condición:** Usuario hace clic en "Modo Interactivo" en lugar de "Comenzar Tutorial"
- **Flujo:**
  1. Sistema activa tutorial interactivo guiado
  2. En lugar de wizard estático, sistema redirige a dashboard
  3. Sistema activa overlay de tutorial con máscaras (spotlight)
  4. Sistema resalta primer elemento (Módulo 1) con spotlight
  5. Tooltip aparece con explicación contextual y flecha
  6. Usuario hace clic en elemento resaltado
  7. Sistema avanza al siguiente elemento (ML Coins en header)
  8. Proceso se repite para 8 elementos clave del dashboard
  9. Al completar tour interactivo: Sistema marca onboarding como completado
  10. **Continúa en:** Paso 14 del flujo principal (actualización de onboarding_completed)

### 7. Flujos de Excepción

**E1: Error al desbloquear achievement "Primer Paso"**
- **Punto de ocurrencia:** Paso 16 del flujo principal (otorgar achievement)
- **Condición de error:** Database error al insertar en user_achievements o ml_coins_transactions
- **Manejo:**
  1. Sistema Backend detecta error de DB durante otorgamiento de achievement
  2. Sistema Backend registra error en logs pero NO hace rollback de onboarding_completed
  3. Sistema Backend retorna respuesta exitosa (onboarding completado) pero flag achievement_error = true
  4. Sistema Frontend completa redirección normalmente (usuario no ve error)
  5. Sistema Frontend NO muestra modal de achievement desbloqueado
  6. Sistema Backend encola job de retry para otorgar achievement posteriormente:
     - Retry 1: después de 5 minutos
     - Retry 2: después de 1 hora
     - Retry 3: después de 24 horas
  7. Cuando retry es exitoso: Sistema envía notificación in-app al usuario
  8. Usuario verá achievement desbloqueado en su perfil eventualmente
  9. **Continúa en:** Paso 19 del flujo principal (sin modal de achievement)

**E2: Conexión se pierde durante onboarding**
- **Punto de ocurrencia:** Paso 14 del flujo principal (envío de request de completación)
- **Condición de error:** Network timeout o pérdida de conexión a internet
- **Manejo:**
  1. Sistema Frontend detecta timeout después de 10 segundos
  2. Sistema Frontend guarda estado de completación en localStorage:
     - onboarding_completed_pending = true
     - timestamp = NOW()
  3. Sistema Frontend muestra mensaje: "Conexión perdida. Intentando reconectar..."
  4. Sistema Frontend hace retry con backoff exponencial:
     - Intento 1: inmediato
     - Intento 2: 2 segundos
     - Intento 3: 5 segundos
  5. Si reconexión exitosa:
     - Sistema reenvía request de completación
     - Sistema limpia localStorage
     - **Continúa en:** Paso 15 del flujo principal
  6. Si reconexión falla después de 3 intentos:
     - Sistema mantiene estado en localStorage
     - Sistema redirige a dashboard (usuario puede usar plataforma)
     - En próximo login: Sistema detecta pending completion y reintenta
     - **Termina caso de uso** (completación pendiente)

**E3: Usuario ya completó onboarding pero accede a /onboarding**
- **Punto de ocurrencia:** Paso 1 del flujo principal (carga de página)
- **Condición de error:** Usuario con onboarding_completed = true intenta acceder a URL
- **Manejo:**
  1. Sistema Frontend verifica estado de onboarding en authStore
  2. Sistema detecta que onboarding_completed = true
  3. Sistema muestra mensaje flash: "Ya completaste el tutorial"
  4. Sistema redirige automáticamente a dashboard después de 2 segundos
  5. Usuario puede hacer clic en "Ir al dashboard" para skip inmediato
  6. **Termina caso de uso** (redirección)

**E4: Timeout en video de introducción (Paso 4)**
- **Punto de ocurrencia:** Paso 4 del flujo principal (video explicativo)
- **Condición de error:** Video no carga por CDN down o conexión lenta
- **Manejo:**
  1. Sistema Frontend intenta cargar video desde CDN
  2. Después de 5 segundos sin carga exitosa, sistema detecta timeout
  3. Sistema oculta player de video
  4. Sistema muestra contenido alternativo:
     - Ilustración estática en lugar de video
     - Texto descriptivo más detallado
     - Ícono de "Video no disponible temporalmente"
  5. Sistema registra evento de analytics para monitorear CDN issues
  6. Usuario puede continuar tutorial sin problema
  7. **Continúa en:** Paso 5 del flujo principal (botón "Siguiente" sigue funcional)

### 8. Requisitos No Funcionales

**Performance:**
- Carga inicial de página de onboarding: < 1.5 segundos
- Transición entre pasos del wizard: < 300ms con animación fluida
- Video de introducción: < 3 segundos para primer frame (si disponible)
- Actualización de onboarding_completed en DB: < 500ms
- Animaciones de confeti y celebración: 60 FPS consistentes

**Usabilidad:**
- Tutorial completable en 3-5 minutos (tiempo promedio esperado)
- Cada paso del wizard tiene máximo 100 palabras de texto
- Videos tienen máximo 30 segundos de duración
- Botón "Saltar tutorial" siempre visible pero discreto (no destacado)
- Progress indicator visual muestra "Paso X de 5"
- Mobile-friendly: wizard adaptado a pantallas pequeñas
- Accesibilidad: navegable con teclado (Tab, Enter, Escape)
- Screen readers pueden anunciar cada paso y contenido

**Seguridad:**
- Endpoint /complete-onboarding requiere autenticación JWT
- Sistema valida que userId en token coincida con userId en request
- Rate limiting: usuario puede completar onboarding máximo 1 vez (idempotente)
- No se permite marcar onboarding como completado sin estar autenticado

**Disponibilidad:**
- Onboarding funciona offline si assets fueron pre-cacheados (PWA)
- Degradación graciosa si CDN de videos falla (mostrar contenido estático)
- Sistema registra métricas de completación para detectar issues (tasa < 70%)

### 9. Reglas de Negocio

- **RN-015:** Onboarding solo se puede completar una vez por usuario (idempotente)
- **RN-016:** Achievement "Primer Paso" se otorga automáticamente al completar tutorial
- **RN-017:** Usuario puede saltarse tutorial pero verá tooltips contextuales en dashboard
- **RN-018:** Onboarding skipped se registra en analytics para monitoreo de UX
- **RN-019:** Tiempo mínimo en cada paso del wizard: 2 segundos (prevenir clicks accidentales)
- **RN-020:** Flag onboarding_completed persiste permanentemente (no se puede resetear por usuario)
- **RN-021:** Admin puede resetear onboarding de usuario específico (caso de soporte)
- **RN-022:** Sistema debe funcionar sin JavaScript (progressive enhancement) mostrando versión simplificada

### 10. Trazabilidad

**Endpoints Involucrados:**
- `POST /api/auth/complete-onboarding` - Marca onboarding como completado
- `POST /api/gamification/achievements/unlock` - Desbloquea achievement "Primer Paso"
- `GET /api/auth/me` - Obtiene estado actual de onboarding del usuario

**Componentes Frontend:**
- `src/features/onboarding/pages/OnboardingWizard.tsx` - Wizard principal
- `src/features/onboarding/components/WelcomeScreen.tsx` - Pantalla de bienvenida
- `src/features/onboarding/components/OnboardingStep.tsx` - Componente reutilizable de paso
- `src/features/onboarding/components/RanksExplainer.tsx` - Explicación de rangos Maya
- `src/features/onboarding/components/MLCoinsExplainer.tsx` - Explicación de ML Coins
- `src/features/onboarding/components/ModulesOverview.tsx` - Overview de módulos
- `src/features/onboarding/components/PowerupsShowcase.tsx` - Showcase de power-ups
- `src/features/onboarding/components/SkipTutorialModal.tsx` - Modal de confirmación
- `src/features/onboarding/utils/onboardingProgress.ts` - Utilidad para guardar progreso
- `src/features/onboarding/store/onboardingStore.ts` - Zustand store de onboarding

**Servicios Backend:**
- `src/modules/auth/auth.controller.ts` - Controlador de autenticación
- `src/modules/auth/auth.service.ts` - Lógica de negocio de onboarding
- `src/modules/auth/auth.repository.ts` - Acceso a datos de usuarios
- `src/modules/gamification/achievements.service.ts` - Otorgamiento de achievement
- `src/modules/analytics/events.service.ts` - Registro de eventos de onboarding

**Tablas de Base de Datos:**
- `auth_management.profiles` - Campo onboarding_completed, onboarding_completed_at, onboarding_skipped_at
- `gamification_system.user_achievements` - Achievement "Primer Paso"
- `gamification_system.ml_coins_transactions` - Transacción de +10 ML Coins por achievement
- `analytics.events` - Eventos de onboarding_started, onboarding_completed, onboarding_skipped

**Tests Relacionados:**
- `src/features/onboarding/__tests__/OnboardingWizard.test.tsx` - Tests unitarios de wizard
- `src/modules/auth/__tests__/complete-onboarding.test.ts` - Tests de endpoint
- `tests/e2e/onboarding/complete-tutorial.e2e.test.ts` - Test e2e de flujo completo
- `tests/e2e/onboarding/skip-tutorial.e2e.test.ts` - Test e2e de skip
- `tests/performance/onboarding-load.test.ts` - Tests de performance de carga

**User Stories:**
- US-001-03: Onboarding interactivo para nuevos usuarios
- US-004-02: Sistema de achievements con primer logro

### 11. Diagramas

#### Diagrama de Secuencia (Mermaid)

```mermaid
sequenceDiagram
    actor Student
    participant UI as OnboardingWizard
    participant Store as onboardingStore
    participant API as API Client
    participant Backend as Auth Controller
    participant AuthSvc as Auth Service
    participant DB as PostgreSQL
    participant AchieveSvc as Achievements Service

    Student->>UI: Llega a /onboarding después de registro
    UI->>UI: Renderiza pantalla de bienvenida
    UI-->>Student: Muestra "¡Bienvenido!" con confeti

    Student->>UI: Click "Comenzar Tutorial"
    UI->>Store: startTutorial()

    loop Para cada paso (1-5)
        UI-->>Student: Muestra Paso X de 5
        Student->>Student: Lee contenido
        Student->>UI: Click "Siguiente"
        UI->>UI: Anima transición
        UI->>Store: nextStep()
    end

    Student->>UI: Click "Completar Tutorial" (Paso 5)
    UI->>Store: completeTutorial()
    Store->>API: POST /auth/complete-onboarding

    API->>Backend: { userId }
    Backend->>AuthSvc: completeOnboarding(userId)

    AuthSvc->>DB: UPDATE profiles SET onboarding_completed=true
    DB-->>AuthSvc: Updated

    AuthSvc->>AchieveSvc: unlockAchievement(userId, 'first_step')
    AchieveSvc->>DB: INSERT INTO user_achievements
    AchieveSvc->>DB: INSERT INTO ml_coins_transactions (+10)
    AchieveSvc->>DB: UPDATE user_stats SET ml_coins=60
    DB-->>AchieveSvc: Achievement unlocked

    AchieveSvc-->>AuthSvc: { achievement, mlCoins: 60 }
    AuthSvc-->>Backend: { success: true, achievement }
    Backend-->>API: 200 OK

    API-->>Store: Onboarding completed
    Store->>Store: Update local state
    Store-->>UI: Show achievement modal

    UI-->>Student: Modal "¡Primer logro desbloqueado!" 🎉
    Student->>UI: Click "¡Genial!"

    UI->>UI: Redirect to /dashboard
    UI-->>Student: Dashboard con tooltip de ayuda
```

#### Diagrama de Flujo del Wizard

```mermaid
flowchart TD
    A[Inicio: /onboarding] --> B{Usuario completó onboarding?}
    B -->|Sí| C[Redirect a /dashboard]
    B -->|No| D[Mostrar Bienvenida]

    D --> E[Paso 1: Qué es GLIT?]
    E --> F{Usuario elige acción}
    F -->|Siguiente| G[Paso 2: Rangos Maya]
    F -->|Saltar| Z[Confirmar Skip]

    G --> H{Usuario elige acción}
    H -->|Siguiente| I[Paso 3: ML Coins y XP]
    H -->|Anterior| E
    H -->|Saltar| Z

    I --> J{Usuario elige acción}
    J -->|Siguiente| K[Paso 4: Módulos]
    J -->|Anterior| G
    J -->|Saltar| Z

    K --> L{Usuario elige acción}
    L -->|Siguiente| M[Paso 5: Power-ups]
    L -->|Anterior| I
    L -->|Saltar| Z

    M --> N{Usuario elige acción}
    N -->|Completar| O[POST /complete-onboarding]
    N -->|Anterior| K
    N -->|Saltar| Z

    O --> P[UPDATE onboarding_completed=true]
    P --> Q[Unlock Achievement 'Primer Paso']
    Q --> R[Award +10 ML Coins]
    R --> S[Show Achievement Modal]
    S --> T[Redirect a /dashboard]

    Z --> AA{Confirma skip?}
    AA -->|Sí| AB[Register onboarding_skipped]
    AA -->|No| D
    AB --> T

    T --> END[Fin]
    C --> END
```

### 12. Mockups / Wireframes

**Pantalla 1: Bienvenida**
```
┌─────────────────────────────────────────┐
│         🎉  GLIT Platform  🎊           │
├─────────────────────────────────────────┤
│                                         │
│        ¡Bienvenido a GLIT, Juan!        │
│                                         │
│             🏆 Rango Nacom 🏆            │
│                                         │
│  Comenzarás tu aventura como Nacom,    │
│  el primer rango de la jerarquía Maya  │
│                                         │
│  [ Comenzar Tutorial ]                  │
│  [ Modo Interactivo ]                   │
│                                         │
│  Saltar tutorial →                      │
└─────────────────────────────────────────┘
```

**Pantalla 2: Paso 2/5 - Rangos Maya**
```
┌─────────────────────────────────────────┐
│  GLIT Tutorial          [Paso 2 de 5]   │
├─────────────────────────────────────────┤
│  Sistema de Rangos Maya                 │
│                                         │
│  Nacom ➜ Batab ➜ Holcatte ➜ Guerrero ➜ Mercenario
│   (TÚ)    1.25x    1.5x      1.75x      2.0x
│                                         │
│  Al completar módulos, ascenderás de   │
│  rango y ganarás multiplicadores para  │
│  tus recompensas.                      │
│                                         │
│  ● ● ○ ○ ○  [Progreso]                 │
│                                         │
│  [  Anterior  ]     [  Siguiente  ]     │
│                                         │
│  Saltar tutorial →                      │
└─────────────────────────────────────────┘
```

**Pantalla 3: Achievement Desbloqueado**
```
┌─────────────────────────────────────────┐
│                                         │
│          ✨ 🎉 ACHIEVEMENT 🎊 ✨         │
│                                         │
│              🏆 Primer Paso              │
│                                         │
│  ¡Desbloqueaste tu primer logro!        │
│                                         │
│        💰 +10 ML Coins ganados          │
│                                         │
│  [         ¡Genial!         ]           │
│                                         │
└─────────────────────────────────────────┘
```

### 13. Criterios de Aceptación

- [ ] Usuario ve pantalla de bienvenida con animación al llegar a /onboarding
- [ ] Wizard tiene 5 pasos claramente identificados con progress indicator
- [ ] Usuario puede navegar entre pasos con botones "Anterior" y "Siguiente"
- [ ] Cada paso muestra contenido relevante y visual atractivo
- [ ] Video de introducción carga en menos de 3 segundos (si disponible)
- [ ] Usuario puede saltar tutorial en cualquier momento
- [ ] Modal de confirmación aparece al intentar saltar tutorial
- [ ] Sistema registra onboarding_completed = true al completar
- [ ] Achievement "Primer Paso" se desbloquea automáticamente
- [ ] Usuario recibe +10 ML Coins (balance = 60) al completar
- [ ] Modal de achievement muestra información correcta con animación
- [ ] Usuario es redirigido a /dashboard después de completar
- [ ] Dashboard muestra tooltip de ayuda en primer elemento
- [ ] Sistema registra evento de analytics (onboarding_completed o onboarding_skipped)
- [ ] Si usuario cierra ventana, puede continuar tutorial al volver
- [ ] Tutorial es responsive (funciona en mobile, tablet, desktop)
- [ ] Tutorial es navegable con teclado (Tab, Enter, Escape)
- [ ] Screen readers pueden anunciar contenido de cada paso
- [ ] Animaciones son fluidas a 60 FPS
- [ ] Sistema funciona con JavaScript deshabilitado (versión simplificada)

### 14. Notas Adicionales

**Consideraciones de Diseño:**
- Wizard usa librería react-joyride para tooltips interactivos en modo interactivo
- Confeti implementado con librería canvas-confetti (ligero, 5KB gzipped)
- Videos alojados en CDN con fallback a ilustraciones estáticas
- Progress indicator usa librería framer-motion para animaciones fluidas

**Métricas de Éxito:**
- Tasa de completación de onboarding objetivo: > 85%
- Tiempo promedio de completación: 3-5 minutos
- Tasa de skip: < 15%
- Usuarios que completan sin saltar ganan achievement adicional (feature futura)

**Features Futuras:**
- Onboarding personalizado según rol (student vs. teacher)
- Modo de tutorial avanzado con ejercicio de práctica guiado
- Recordatorio en dashboard para usuarios que saltaron tutorial
- Opción de ver tutorial nuevamente desde configuración de perfil

### 15. Historial de Cambios

| Fecha | Versión | Autor | Cambios |
|-------|---------|-------|---------|
| 2025-10-28 | 1.0 | Claude Code | Creación inicial del caso de uso UC-STU-002 |

---

## UC-STU-003: Seleccionar y resolver ejercicio

### 1. Descripción Breve
Estudiante selecciona un ejercicio disponible del catálogo, completa la mecánica educativa correspondiente y recibe feedback con recompensas (ML Coins, XP).

### 2. Actores

**Actor Principal:**
- **Rol:** student
- **Descripción:** Usuario autenticado que desea practicar comprensión lectora completando ejercicios interactivos sobre Marie Curie.

**Actores Secundarios:**
- **Sistema de Scoring** - Evalúa respuestas y calcula puntuación
- **Sistema de Gamificación** - Otorga ML Coins, XP y verifica rank-up
- **Sistema de Progreso** - Actualiza estadísticas y progreso de módulo
- **Sistema de Achievements** - Verifica si se desbloquearon logros
- **Sistema de Missions** - Actualiza progreso de misiones activas

### 3. Precondiciones

1. Usuario está autenticado con sesión válida (JWT token)
2. Usuario completó onboarding (onboarding_completed = true)
3. Usuario tiene acceso al módulo donde está el ejercicio (rango suficiente)
4. Ejercicio existe en base de datos y está marcado como activo (is_active = true)
5. Usuario no tiene otro ejercicio en progreso (intento activo)
6. Usuario tiene balance de ML Coins ≥ 0 (para usar power-ups opcionalmente)

### 7. Precondiciones

1. Usuario autenticado con rol 'student'
2. Usuario completó onboarding
3. Ejercicio está disponible y desbloqueado para el usuario
4. Módulo del ejercicio está accesible según rango del usuario
5. Sistema de scoring está operativo

### 4. Postcondiciones

**Postcondiciones de Éxito:**
- Intento de ejercicio registrado en tabla `educational_content.exercise_attempts`
- Score calculado y almacenado (ej: 85/100)
- ML Coins y XP otorgados según performance (con multiplicador de rango)
- Transacciones de ML Coins registradas en `ml_coins_transactions`
- Estadísticas de usuario actualizadas en `user_stats` (exercises_completed, total_xp, ml_coins)
- Progreso de módulo actualizado en `user_progress`
- Si score ≥ 70%: ejercicio marcado como completado
- Si hay rank-up: notificación de ascenso de rango mostrada
- Achievements verificados y desbloqueados si aplica
- Misiones activas progresadas si objetivos coinciden
- Usuario redirigido a pantalla de resultados con feedback detallado

**Postcondiciones de Fallo:**
- Intento fallido registrado en `exercise_attempts` con is_correct = false
- NO se otorgan ML Coins ni XP
- Usuario recibe feedback sobre errores cometidos
- Puede reintentar el ejercicio inmediatamente
- Estadísticas NO se actualizan (intentos fallidos no cuentan para progreso)

### 5. Flujo Principal (Escenario de Éxito)

1. Usuario navega a dashboard principal (`/dashboard`) o página de módulo (`/modules/:moduleId`)

2. Sistema muestra grid/lista de ejercicios disponibles:
   - Cada tarjeta muestra: título, tipo de mecánica, dificultad, XP reward, ML Coins reward
   - Ejercicios completados tienen badge verde "✓ Completado"
   - Ejercicios bloqueados tienen ícono de candado con tooltip "Desbloquea con rango [X]"
   - Ejercicios nuevos tienen badge azul "Nuevo"

3. Usuario hace clic en tarjeta de ejercicio específico (ej: "Crucigrama Científico")

4. Sistema Frontend envía GET request a `/api/educational/exercises/:exerciseId`

5. Sistema Backend valida permisos:
   - Verifica que usuario está autenticado
   - Verifica que ejercicio existe y está activo
   - Verifica que usuario tiene rango suficiente para acceder al módulo
   - Aplica Row-Level Security (tenant_id match)

6. Sistema Backend retorna datos completos del ejercicio:
   - Metadata (título, instrucciones, tipo de mecánica, dificultad)
   - Contenido específico de la mecánica (ej: grid de crucigrama con clues)
   - Texto de Marie Curie asociado (lectura base)
   - Configuración (allow_hints, max_attempts, time_limit)
   - User progress (intentos previos, mejor score)

7. Sistema Frontend renderiza interfaz del ejercicio según tipo de mecánica:
   - Para "Crucigrama": Grid interactivo con clues across/down
   - Para "Línea de Tiempo": Eventos arrastrables para ordenar cronológicamente
   - Para "Quiz TikTok": Interfaz estilo TikTok con video vertical y preguntas
   - Etc. (33 mecánicas diferentes implementadas)

8. Sistema Frontend muestra layout de ejercicio con componentes:
   - Panel izquierdo: Texto de Marie Curie (lectura base) con scroll
   - Panel derecho: Interfaz de la mecánica (crucigrama, quiz, etc.)
   - Header: Timer (si ejercicio tiene límite de tiempo), botón de power-ups, botón "Salir"
   - Footer: Progress bar (preguntas respondidas), botón "Enviar Respuestas"

9. Sistema Frontend inicia tracking de tiempo:
   - startTime = Date.now()
   - Timer empieza a contar (si ejercicio tiene time_limit)

10. Usuario lee texto de Marie Curie en panel izquierdo (ej: biografía, descubrimientos científicos)

11. Usuario interactúa con mecánica en panel derecho:
    - Para Crucigrama: Completa palabras horizontales y verticales
    - Para Línea de Tiempo: Arrastra eventos a posiciones correctas
    - Para Verdadero/Falso: Marca checkboxes para cada afirmación
    - Sistema valida algunas respuestas en tiempo real (feedback visual con colores)

12. Usuario completa todas las preguntas/tareas del ejercicio

13. Usuario hace clic en botón "Enviar Respuestas"

14. Sistema Frontend valida que todas las respuestas requeridas están completas:
    - Si faltan respuestas: Muestra mensaje "Completa todas las preguntas antes de enviar"
    - Si todo está completo: Procede con envío

15. Sistema Frontend calcula timeSpent = Math.floor((Date.now() - startTime) / 1000)

16. Sistema Frontend construye objeto de submission:
    ```typescript
    {
      exerciseId: "uuid",
      answers: { "question_1": "respuesta_1", ... },
      timeSpent: 180, // segundos
      hintsUsed: 0,
      powerupsUsed: [], // ["pista", "vision_lectora"]
    }
    ```

17. Sistema Frontend envía POST request a `/api/educational/exercises/:exerciseId/submit`

18. Sistema Backend inicia transacción de base de datos (BEGIN)

19. Sistema de Scoring evalúa respuestas:
    - Obtiene respuestas correctas de exercise.content.correct_answers
    - Compara cada respuesta del usuario con respuesta correcta
    - Calcula correctness: { "question_1": true, "question_2": false, ... }
    - Calcula score base: (respuestas_correctas / total_preguntas) × 100

20. Sistema de Scoring aplica modificadores:
    - Penalización por hints usados: -10 puntos por hint
    - Penalización por power-ups: -5 puntos por "Visión Lectora"
    - Bonus por velocidad: Si timeSpent < 50% de tiempo estimado → +10 puntos
    - Score final = Math.max(0, Math.min(100, score_base + bonuses - penalties))

21. Sistema de Scoring determina si usuario aprobó:
    - passed = (score_final >= exercise.passing_score) // generalmente 70%

22. Sistema de Scoring calcula recompensas si usuario aprobó (passed = true):
    ```typescript
    // Obtener multiplicador de rango del usuario
    const rankMultiplier = await ranksService.getMultiplier(userId);
    // Ej: Nacom = 1.0x, Batab = 1.25x, Holcatte = 1.5x, etc.

    // Calcular ML Coins y XP base
    let mlCoinsEarned = exercise.ml_coins_reward; // ej: 15
    let xpEarned = exercise.xp_reward; // ej: 20

    // Aplicar bonus por score perfecto
    if (scoreFinal === 100) {
      const difficulty = exercise.difficulty;
      const perfectBonus = {
        'beginner': 6,
        'intermediate': 9,
        'advanced': 12
      }[difficulty];
      mlCoinsEarned += perfectBonus;
      xpEarned += perfectBonus * 2;
    }

    // Aplicar bonus por primer intento
    const attemptNumber = await getAttemptNumber(userId, exerciseId);
    if (attemptNumber === 1 && passed) {
      mlCoinsEarned += 15; // First attempt bonus
    }

    // Aplicar multiplicador de rango
    mlCoinsEarned = Math.floor(mlCoinsEarned * rankMultiplier);
    xpEarned = Math.floor(xpEarned * rankMultiplier);

    // Aplicar bonus de streak
    const currentStreak = await streaksService.getUserStreak(userId);
    const streakBonus = 2 * currentStreak;
    mlCoinsEarned += Math.floor(streakBonus * rankMultiplier);
    ```

23. Sistema Backend registra intento en tabla `exercise_attempts`:
    ```sql
    INSERT INTO educational_content.exercise_attempts (
      id, user_id, exercise_id, attempt_number,
      submitted_answers, is_correct, score,
      time_spent_seconds, hints_used, comodines_used,
      xp_earned, ml_coins_earned, tenant_id, created_at
    ) VALUES (
      uuid_generate_v4(), ?, ?, ?,
      ?, ?, ?,
      ?, ?, ?,
      ?, ?, ?, NOW()
    )
    ```

24. Si usuario aprobó (passed = true):
    - Sistema actualiza `user_stats`:
      ```sql
      UPDATE gamification_system.user_stats
      SET
        ml_coins = ml_coins + ?,
        ml_coins_earned_total = ml_coins_earned_total + ?,
        total_xp = total_xp + ?,
        exercises_completed = exercises_completed + 1,
        perfect_scores = perfect_scores + CASE WHEN score = 100 THEN 1 ELSE 0 END,
        updated_at = NOW()
      WHERE user_id = ?
      ```

    - Sistema registra transacción de ML Coins:
      ```sql
      INSERT INTO gamification_system.ml_coins_transactions (
        id, user_id, amount, transaction_type,
        reason, balance_before, balance_after,
        multiplier, bonus_applied, reference_id, created_at
      ) VALUES (...)
      ```

25. Sistema de Progreso actualiza progreso del módulo:
    - Cuenta ejercicios completados del módulo
    - Calcula percentage_completed = (completados / total) × 100
    - UPDATE user_progress SET percentage_completed = ?, updated_at = NOW()

26. Sistema de Streaks registra actividad:
    - Verifica si es primer ejercicio del día
    - Actualiza current_streak si corresponde
    - Actualiza last_activity_at = NOW()

27. Sistema de Achievements verifica logros desbloqueables:
    - Verifica si cumple condiciones para achievements:
      - "Perfeccionista" (5 scores de 100% consecutivos)
      - "Completista" (todos los ejercicios de un módulo)
      - "Velocista" (completar ejercicio en tiempo récord)
      - Etc.
    - Si se desbloquea achievement: Registra en user_achievements y otorga rewards

28. Sistema de Ranks verifica ascenso:
    ```typescript
    await ranksService.autoCheckPromotion(userId);
    // Verifica si modules_completed >= requisitos del siguiente rango
    // Si es elegible: Crea nuevo registro en user_ranks, otorga bonus de ML Coins
    ```

29. Sistema Backend confirma transacción (COMMIT)

30. Sistema Backend construye respuesta detallada:
    ```json
    {
      "success": true,
      "data": {
        "attemptId": "uuid",
        "score": 85,
        "passed": true,
        "correctAnswers": 17,
        "totalQuestions": 20,
        "timeSpent": 180,
        "rewards": {
          "mlCoins": 38,
          "xp": 45,
          "bonuses": {
            "rankMultiplier": 1.5,
            "streakBonus": 14,
            "firstAttemptBonus": 15
          }
        },
        "feedback": {
          "overall": "¡Excelente trabajo! Dominas la comprensión literal.",
          "answerReview": [
            { "questionId": "q1", "isCorrect": true, "feedback": "Correcto. Marie Curie nació en Polonia en 1867." },
            { "questionId": "q2", "isCorrect": false, "feedback": "El elemento descubierto fue el Polonio, no el Platino." },
            ...
          ]
        },
        "rankUp": {
          "happened": true,
          "newRank": "batab",
          "bonus": 75
        },
        "achievementsUnlocked": [
          { "id": "uuid", "name": "Completista Módulo 1", "mlCoinsReward": 50 }
        ],
        "newStats": {
          "mlCoins": 138,
          "totalXP": 465,
          "exercisesCompleted": 15,
          "currentRank": "batab"
        }
      }
    }
    ```

31. Sistema Frontend recibe respuesta exitosa

32. Sistema Frontend actualiza stores locales:
    - economyStore.mlCoins = newStats.mlCoins
    - ranksStore.currentRank = newStats.currentRank
    - ranksStore.totalXP = newStats.totalXP
    - progressStore.exercisesCompleted = newStats.exercisesCompleted

33. Si hubo rank-up:
    - Sistema Frontend muestra animación de confeti full-screen
    - Sistema Frontend muestra modal de celebración con nuevo badge de rango
    - Audio de fanfarria se reproduce
    - Animación dura 5 segundos

34. Si hubo achievements desbloqueados:
    - Sistema Frontend muestra modal de achievement con animación
    - Badge del achievement aparece con efecto de brillo
    - Se informa de ML Coins ganados por el achievement

35. Sistema Frontend renderiza pantalla de resultados (ResultsScreen):
    - Score grande y destacado con color (verde si passed, rojo si failed)
    - Barra de progreso visual mostrando score/100
    - ML Coins y XP ganados con iconos animados
    - Breakdown de bonuses aplicados (multiplicador, streak, primer intento)
    - Feedback textual personalizado según performance
    - Sección de "Revisión de Respuestas" colapsable:
      - Cada pregunta con checkmark verde (correcta) o X roja (incorrecta)
      - Respuesta del usuario vs respuesta correcta
      - Feedback específico por pregunta
    - Botones de acción:
      - "Ver Respuestas Correctas" (expande sección de revisión)
      - "Siguiente Ejercicio" (navega a siguiente ejercicio del módulo)
      - "Volver al Dashboard"
      - "Reintentar" (si usuario quiere mejorar score)

36. Sistema registra evento de analytics:
    - Event: exercise_completed
    - Metadata: exerciseId, score, timeSpent, passed, mlCoinsEarned, xpEarned

37. **Fin del caso de uso exitoso**

### 6. Flujos Alternativos

**A1: Usuario pausa ejercicio y regresa más tarde**
- **Punto de divergencia:** Paso 11 del flujo principal (usuario interactuando con mecánica)
- **Condición:** Usuario hace clic en botón "Guardar y Salir" o cierra pestaña
- **Flujo:**
  1. Sistema Frontend detecta intención de salir (click o beforeunload event)
  2. Sistema Frontend muestra modal de confirmación: "¿Quieres guardar tu progreso?"
  3. Si usuario confirma:
     - Sistema guarda estado actual en localStorage:
       ```json
       {
         "exerciseId": "uuid",
         "answers": { "q1": "respuesta", "q2": "..." },
         "timeSpent": 120,
         "startTime": timestamp,
         "savedAt": timestamp
       }
       ```
     - Sistema muestra mensaje: "Progreso guardado. Puedes continuar más tarde."
  4. Usuario abandona página
  5. Cuando usuario regresa al ejercicio:
     - Sistema detecta estado guardado en localStorage
     - Sistema muestra modal: "¿Quieres continuar donde lo dejaste?"
     - Si usuario acepta:
       - Sistema carga respuestas previas en la interfaz
       - Sistema ajusta startTime para descontar tiempo pausado
       - **Retorna a:** Paso 11 del flujo principal
     - Si usuario rechaza:
       - Sistema limpia localStorage
       - Sistema inicia ejercicio desde cero
       - **Retorna a:** Paso 7 del flujo principal

**A2: Ejercicio tiene límite de tiempo y timer expira**
- **Punto de divergencia:** Paso 11 del flujo principal (usuario respondiendo)
- **Condición:** Timer llega a 0 antes de que usuario envíe respuestas
- **Flujo:**
  1. Sistema Frontend monitorea timer cada segundo
  2. Cuando timer llega a 10 segundos: Sistema muestra alerta visual parpadeante en rojo
  3. Cuando timer llega a 0:
     - Sistema bloquea interfaz del ejercicio (no permite más ediciones)
     - Sistema muestra overlay semi-transparente con mensaje: "Tiempo agotado. Enviando respuestas..."
     - Sistema recopila respuestas actuales (incluyendo preguntas sin responder)
  4. Sistema Frontend auto-envía submission con flag timeout = true
  5. Sistema Backend aplica penalización del 20% al score final
  6. Sistema Backend procesa intento normalmente con score penalizado
  7. En pantalla de resultados, sistema muestra mensaje: "Tiempo agotado. Se aplicó penalización del 20%."
  8. **Continúa en:** Paso 23 del flujo principal (registro de intento con penalty)

**A3: Usuario obtiene score perfecto (100%)**
- **Punto de divergencia:** Paso 20 del flujo principal (cálculo de score)
- **Condición:** score_final === 100 (todas las respuestas correctas)
- **Flujo:**
  1. Sistema de Scoring detecta score perfecto
  2. Sistema aplica bonus adicional según dificultad:
     - Beginner: +6 ML Coins, +12 XP
     - Intermediate: +9 ML Coins, +18 XP
     - Advanced: +12 ML Coins, +24 XP
  3. Sistema verifica si es score perfecto consecutivo (streak de perfectos)
  4. Si usuario tiene 3+ scores perfectos consecutivos:
     - Sistema desbloquea achievement "Perfeccionista"
     - Otorga +50 ML Coins adicionales por achievement
  5. En pantalla de resultados:
     - Animación especial de estrellas doradas
     - Badge "Perfect Score" prominente
     - Audio de fanfarria especial
     - Confeti dorado (no confeti regular)
  6. **Continúa en:** Paso 24 del flujo principal con rewards aumentados

**A4: Usuario completa último ejercicio del módulo**
- **Punto de divergencia:** Paso 25 del flujo principal (actualización de progreso)
- **Condición:** percentage_completed llega a 100% del módulo
- **Flujo:**
  1. Sistema de Progreso detecta que módulo está completo
  2. Sistema marca módulo como completado en user_progress:
     - UPDATE user_progress SET is_completed = true, completed_at = NOW()
  3. Sistema incrementa modules_completed en user_stats
  4. Sistema otorga bonus de completación de módulo:
     - +50 ML Coins (con multiplicador de rango)
     - +100 XP (con multiplicador de rango)
  5. Sistema verifica si hay achievement "Completista Módulo [X]":
     - Si existe y no está desbloqueado: Lo desbloquea (+50 ML Coins adicionales)
  6. Sistema ejecuta autoCheckPromotion (puede resultar en rank-up)
  7. En pantalla de resultados:
     - Banner especial: "¡Módulo Completado!"
     - Confeti full-screen
     - Muestra bonus de completación
     - Botón "Ver Certificado" (si módulo otorga certificado)
  8. **Continúa en:** Paso 28 del flujo principal con verificación de rank-up

### 7. Flujos de Excepción

**E1: Usuario envía respuestas pero falla validación backend**
- **Punto de ocurrencia:** Paso 19 del flujo principal (evaluación de respuestas)
- **Condición de error:** Formato de respuestas inválido o datos corruptos
- **Manejo:**
  1. Sistema Backend detecta error de validación (ej: respuestas en formato incorrecto)
  2. Sistema Backend registra error en logs con contexto
  3. Sistema Backend NO crea registro en exercise_attempts (no penalizar por error del sistema)
  4. Sistema Backend retorna error 400 Bad Request con mensaje: "Formato de respuestas inválido"
  5. Sistema Frontend muestra mensaje al usuario: "Ocurrió un error al procesar tus respuestas. Intenta de nuevo."
  6. Sistema Frontend mantiene respuestas del usuario en la interfaz (no se pierden)
  7. Sistema Frontend ofrece botón "Reenviar"
  8. Usuario hace clic en "Reenviar"
  9. Sistema Frontend valida datos localmente antes de reenviar
  10. **Retorna a:** Paso 17 del flujo principal (reenvío de submission)

**E2: Error de base de datos durante transacción de guardado**
- **Punto de ocurrencia:** Paso 23 del flujo principal (INSERT de exercise_attempt)
- **Condición de error:** Database connection error, constraint violation, timeout
- **Manejo:**
  1. Sistema Backend detecta error de DB durante transacción
  2. Sistema Backend ejecuta ROLLBACK automático (ningún cambio persiste)
  3. Sistema Backend registra error en logs con nivel ERROR:
     - Stack trace completo
     - User ID, exercise ID
     - Query que falló
     - Datos de submission (para debug)
  4. Sistema Backend clasifica error:
     - Si es connection error: retorna 503 Service Unavailable
     - Si es timeout: retorna 504 Gateway Timeout
     - Si es constraint violation: retorna 500 Internal Server Error
  5. Sistema Backend retorna respuesta de error con flag retry = true
  6. Sistema Frontend muestra mensaje: "No pudimos guardar tu intento. Reintentando..."
  7. Sistema Frontend guarda submission en localStorage como backup
  8. Sistema Frontend hace retry automático con backoff exponencial:
     - Intento 1: después de 2 segundos
     - Intento 2: después de 5 segundos
     - Intento 3: después de 10 segundos
  9. Si retry exitoso:
     - Sistema limpia localStorage
     - **Continúa en:** Paso 23 del flujo principal
  10. Si retry falla después de 3 intentos:
      - Sistema muestra mensaje: "No pudimos guardar tu intento. Tu progreso está guardado localmente."
      - Sistema mantiene submission en localStorage
      - Usuario puede intentar reenviar manualmente más tarde
      - Sistema de Monitoreo dispara alerta de alta prioridad
      - **Termina caso de uso** (submission pendiente)

**E3: Pérdida de conexión durante ejercicio**
- **Punto de ocurrencia:** Paso 11 del flujo principal (usuario respondiendo) o Paso 17 (envío de submission)
- **Condición de error:** Network offline o timeout
- **Manejo:**
  1. Sistema Frontend detecta pérdida de conexión (navigator.onLine = false o timeout)
  2. Sistema Frontend guarda estado actual inmediatamente en localStorage
  3. Sistema Frontend muestra banner sticky en top de pantalla:
     - Ícono de WiFi desconectado
     - Mensaje: "Conexión perdida. Tus respuestas están guardadas."
     - Color amarillo (warning)
  4. Sistema Frontend congela timer (si hay) para no penalizar por tiempo offline
  5. Sistema Frontend deshabilita botón "Enviar Respuestas" temporalmente
  6. Usuario puede seguir trabajando offline (respuestas guardadas en memoria)
  7. Sistema Frontend intenta reconectar cada 5 segundos (polling)
  8. Cuando conexión se restaura:
     - Banner cambia a verde: "Conexión restaurada"
     - Timer se descongela
     - Botón "Enviar Respuestas" se habilita
  9. Si usuario intentó enviar mientras offline:
     - Sistema automáticamente reenvía submission cuando hay conexión
     - **Continúa en:** Paso 17 del flujo principal
  10. Banner desaparece después de 3 segundos
  11. **Retorna a:** Paso donde se perdió conexión

**E4: Usuario intenta acceder a ejercicio bloqueado**
- **Punto de ocurrencia:** Paso 5 del flujo principal (validación de permisos)
- **Condición de error:** Rango de usuario insuficiente para acceder al módulo
- **Manejo:**
  1. Sistema Backend detecta que usuario no cumple requisito de rango
  2. Sistema Backend retorna error 403 Forbidden con código 'INSUFFICIENT_RANK'
  3. Sistema Backend incluye en respuesta:
     - Rango actual del usuario
     - Rango requerido para el ejercicio
     - Módulos que debe completar para ascender
  4. Sistema Frontend muestra modal informativo:
     - Ícono de candado
     - Mensaje: "Este ejercicio requiere rango [Batab]"
     - "Tu rango actual: [Nacom]"
     - "Completa [2] módulos más para desbloquear"
     - Barra de progreso visual mostrando path to unlock
  5. Sistema Frontend ofrece botones:
     - "Ver Módulos Disponibles" (redirige a módulos accesibles)
     - "Entendido" (cierra modal)
  6. Usuario hace clic en "Ver Módulos Disponibles"
  7. Sistema redirige a página de módulos con filtro de "Disponibles"
  8. **Termina caso de uso** (usuario no puede acceder al ejercicio)

**E5: Sistema de Scoring falla al evaluar respuestas**
- **Punto de ocurrencia:** Paso 19 del flujo principal (evaluación de respuestas)
- **Condición de error:** Error en lógica de scoring, correct_answers corruptas, o algoritmo falla
- **Manejo:**
  1. Sistema de Scoring detecta excepción durante evaluación
  2. Sistema registra error con nivel CRITICAL en logs:
     - Exercise ID afectado
     - User ID
     - Stack trace completo
     - Respuestas enviadas (para reproducir error)
  3. Sistema Backend NO hace rollback completo (queremos registrar intento)
  4. Sistema Backend registra intento como "needs_manual_review":
     - INSERT attempt con flag needs_review = true
     - Score temporal = NULL
     - Status = 'pending_review'
  5. Sistema Backend encola job para review manual por admin
  6. Sistema Backend retorna respuesta 200 OK pero con flag special_case:
     ```json
     {
       "success": true,
       "data": {
         "status": "pending_review",
         "message": "Tu intento está siendo revisado. Recibirás notificación con resultados.",
         "attemptId": "uuid"
       }
     }
     ```
  7. Sistema Frontend muestra pantalla especial:
     - Mensaje: "Tu intento está siendo revisado manualmente"
     - "Recibirás una notificación con tus resultados pronto"
     - Ícono de reloj de arena
     - Botón "Entendido"
  8. Sistema de Notificaciones dispara alerta a admin/ops team
  9. Admin revisa intento manualmente y asigna score correcto
  10. Sistema envía notificación in-app al usuario cuando review está completa
  11. **Termina caso de uso** (resultado pendiente de review manual)

### 8. Requisitos No Funcionales

**Performance:**
- Carga de ejercicio: < 2 segundos (p95)
- Renderizado de interfaz de mecánica: < 500ms
- Validación de respuestas en tiempo real: < 200ms (para feedback instantáneo)
- Envío y procesamiento de submission completa: < 1.5 segundos (p95)
- Animaciones fluidas a 60 FPS (confeti, transiciones)
- Timer actualiza cada segundo sin lag perceptible

**Usabilidad:**
- Interfaz de ejercicio completamente responsive (mobile, tablet, desktop)
- Teclado shortcuts disponibles:
  - Tab: Navegar entre campos
  - Ctrl+S: Guardar progreso
  - Ctrl+Enter: Enviar respuestas
  - Escape: Salir (con confirmación)
- Accesibilidad WCAG 2.1 nivel AA:
  - Screen readers pueden anunciar preguntas y feedback
  - Alto contraste entre texto y fondo
  - Focus indicators visibles en todos los elementos interactivos
  - Labels descriptivos para todos los inputs
- Tooltips contextuales en elementos complejos
- Confirmación antes de acciones destructivas (salir sin guardar)
- Progress bar visual muestra preguntas completadas
- Feedback instantáneo con colores (verde = correcto, rojo = incorrecto)

**Seguridad:**
- Validación de respuestas SOLO en backend (no confiar en cliente)
- Rate limiting: máximo 100 intentos de ejercicios por usuario por día
- Anti-cheating:
  - Detectar patrones de respuestas demasiado rápidas (posible bot)
  - Detectar intentos de manipular localStorage para alterar scores
  - Validar que timeSpent es realista (no puede ser 1 segundo en ejercicio de 20 preguntas)
- Respuestas correctas NUNCA enviadas al cliente (solo en resultado después de submission)
- SQL injection prevention: prepared statements en todos los queries
- XSS prevention: sanitizar contenido de ejercicios si es user-generated

**Disponibilidad:**
- Ejercicios funcionan offline (PWA) con sync al reconectar
- Degradación graciosa si sistema de gamificación falla (ejercicio completa pero sin rewards)
- Sistema debe soportar 500 estudiantes resolviendo ejercicios simultáneamente sin degradación
- Backup automático de respuestas cada 30 segundos en localStorage

**Escalabilidad:**
- Sistema debe manejar 1,000 submissions por hora sin optimizaciones adicionales
- Connection pool de DB debe escalar para picos de tráfico (ej: clases sincrónicas)
- Redis cache para ejercicios populares (reducir carga en DB)

### 9. Reglas de Negocio

- **RN-023:** Score mínimo para aprobar ejercicio: 70% (configurable por ejercicio)
- **RN-024:** Solo ejercicios aprobados (score ≥ 70%) cuentan para progreso de módulo
- **RN-025:** Usuario puede reintentar ejercicio ilimitadas veces (mejor score se registra)
- **RN-026:** Multiplicador de rango se aplica a ML Coins y XP ganados por ejercicio
- **RN-027:** Bonus de primer intento: +15 ML Coins (solo si aprueba en intento #1)
- **RN-028:** Bonus de score perfecto: +6 a +12 ML Coins según dificultad
- **RN-029:** Bonus de streak: +2 ML Coins × días de streak actual (con multiplicador)
- **RN-030:** Penalización por hints: -10 puntos de score por hint usado
- **RN-031:** Penalización por power-up "Visión Lectora": -5 puntos de score
- **RN-032:** Penalización por timeout: -20% del score final
- **RN-033:** Timeouts NO cuentan como intento fallido (no afectan estadísticas de "fallos")
- **RN-034:** Ejercicios completados actualizan last_activity_at para streak tracking
- **RN-035:** Ascenso de rango se verifica automáticamente después de cada ejercicio aprobado
- **RN-036:** Achievements se verifican en background después de ejercicio (no bloquea respuesta)
- **RN-037:** Usuario NO puede tener dos intentos activos simultáneamente (constraint en UI y backend)

### 10. Trazabilidad

**Endpoints Involucrados:**
- `GET /api/educational/exercises/:exerciseId` - Obtener datos del ejercicio
- `POST /api/educational/exercises/:exerciseId/submit` - Enviar respuestas
- `POST /api/educational/exercises/:exerciseId/start` - Iniciar intento (tracking)
- `GET /api/educational/exercises/:exerciseId/attempts` - Historial de intentos
- `POST /api/gamification/coins/earn` - Otorgar ML Coins (llamado internamente)
- `POST /api/gamification/ranks/check-promotion` - Verificar ascenso de rango
- `POST /api/gamification/achievements/check` - Verificar achievements
- `POST /api/progress/update-module` - Actualizar progreso de módulo

**Componentes Frontend:**
- `src/features/mechanics/ExercisePlayer.tsx` - Contenedor principal del ejercicio
- `src/features/mechanics/ExerciseLayout.tsx` - Layout con paneles izquierdo/derecho
- `src/features/mechanics/Timer.tsx` - Componente de timer
- `src/features/mechanics/PowerUpBar.tsx` - Barra de power-ups
- `src/features/mechanics/SubmitButton.tsx` - Botón de envío
- `src/features/mechanics/ResultsScreen.tsx` - Pantalla de resultados
- `src/features/mechanics/AnswerReview.tsx` - Revisión de respuestas
- `src/features/mechanics/module1/CrucigramaExercise.tsx` - Mecánica de crucigrama
- `src/features/mechanics/module1/LineaTiempoExercise.tsx` - Mecánica de línea de tiempo
- ... (33 mecánicas totales)
- `src/features/gamification/components/RankUpModal.tsx` - Modal de ascenso de rango
- `src/features/gamification/components/AchievementModal.tsx` - Modal de achievement
- `src/features/gamification/components/ConfettiAnimation.tsx` - Animación de confeti
- `src/features/mechanics/hooks/useExerciseSubmission.ts` - Hook para lógica de submission
- `src/features/mechanics/hooks/useExerciseTimer.ts` - Hook para timer
- `src/features/mechanics/store/exerciseStore.ts` - Zustand store de ejercicios

**Servicios Backend:**
- `src/modules/educational/exercises.controller.ts` - Controlador de ejercicios
- `src/modules/educational/exercises.service.ts` - Lógica de negocio de ejercicios
- `src/modules/educational/exercises.repository.ts` - Acceso a datos de ejercicios
- `src/modules/educational/scoring.service.ts` - Evaluación y cálculo de score
- `src/modules/educational/validators/` - Validadores específicos por mecánica
- `src/modules/gamification/ranks.service.ts` - Lógica de rangos y ascensos
- `src/modules/gamification/coins.service.ts` - Lógica de ML Coins
- `src/modules/gamification/achievements.service.ts` - Lógica de achievements
- `src/modules/gamification/streaks.service.ts` - Lógica de streaks
- `src/modules/progress/progress.service.ts` - Lógica de progreso de usuario
- `src/modules/missions/missions.service.ts` - Actualización de misiones

**Tablas de Base de Datos:**
- `educational_content.exercises` - Ejercicios disponibles
- `educational_content.exercise_attempts` - Intentos de ejercicios
- `gamification_system.user_stats` - Estadísticas de usuario
- `gamification_system.ml_coins_transactions` - Transacciones de ML Coins
- `gamification_system.user_ranks` - Historial de rangos
- `gamification_system.user_achievements` - Achievements desbloqueados
- `progress_tracking.user_progress` - Progreso por módulo

**Tests Relacionados:**
- `src/modules/educational/__tests__/exercises.service.test.ts` - Tests unitarios de servicio
- `src/modules/educational/__tests__/scoring.service.test.ts` - Tests unitarios de scoring
- `src/features/mechanics/__tests__/ExercisePlayer.test.tsx` - Tests unitarios de componente
- `tests/integration/exercise-submission.integration.test.ts` - Tests de integración
- `tests/e2e/exercises/complete-crucigrama.e2e.test.ts` - Test e2e de crucigrama
- `tests/e2e/exercises/rank-up-flow.e2e.test.ts` - Test e2e de rank-up
- `tests/e2e/exercises/perfect-score.e2e.test.ts` - Test e2e de score perfecto

**User Stories:**
- US-003-01: Completar ejercicio básico
- US-003-02: Sistema de scoring multi-criterio
- US-004-03: Sistema de power-ups
- US-004-06: Sistema de rangos Maya
- US-005-01: Tracking de progreso por módulo

### 11. Diagramas

#### Diagrama de Secuencia (Mermaid)

```mermaid
sequenceDiagram
    actor Student
    participant UI as ExercisePlayer
    participant Store as exerciseStore
    participant API as exercisesAPI
    participant Backend as Exercises Controller
    participant ExercSvc as Exercises Service
    participant ScoringSvc as Scoring Service
    participant DB as PostgreSQL
    participant GamifSvc as Gamification Service
    participant RanksSvc as Ranks Service
    participant AchieveSvc as Achievements Service

    Student->>UI: Click en ejercicio "Crucigrama"
    UI->>API: GET /exercises/:id
    API->>Backend: Request exercise data
    Backend->>ExercSvc: getExerciseById(id)
    ExercSvc->>DB: SELECT exercise WHERE id=?
    DB-->>ExercSvc: Exercise data
    ExercSvc-->>Backend: Exercise with content
    Backend-->>API: 200 OK { exercise }
    API-->>UI: Exercise data loaded

    UI-->>Student: Renderiza interfaz de crucigrama
    UI->>UI: Start timer (startTime=now)

    Student->>Student: Lee texto de Marie Curie
    Student->>UI: Completa crucigrama
    UI->>UI: Validación en tiempo real (visual)

    Student->>UI: Click "Enviar Respuestas"
    UI->>UI: Validate all fields completed
    UI->>UI: Calculate timeSpent

    UI->>API: POST /exercises/:id/submit
    Note over UI,API: { answers, timeSpent, hintsUsed, powerupsUsed }

    API->>Backend: Submit request
    Backend->>ExercSvc: submitExercise(userId, exerciseId, submission)

    ExercSvc->>DB: BEGIN TRANSACTION

    ExercSvc->>ScoringSvc: evaluate(exercise, answers)
    ScoringSvc->>ScoringSvc: Compare answers vs correct_answers
    ScoringSvc->>ScoringSvc: Calculate base score
    ScoringSvc->>ScoringSvc: Apply modifiers (hints, powerups, speed)
    ScoringSvc-->>ExercSvc: { score: 85, passed: true, feedback }

    ExercSvc->>RanksSvc: getMultiplier(userId)
    RanksSvc-->>ExercSvc: { multiplier: 1.5 } (Holcatte)

    ExercSvc->>ExercSvc: Calculate rewards with multiplier
    Note over ExercSvc: mlCoins=38, xp=45

    ExercSvc->>DB: INSERT INTO exercise_attempts
    ExercSvc->>DB: UPDATE user_stats (ml_coins, xp, exercises_completed)
    ExercSvc->>DB: INSERT INTO ml_coins_transactions
    ExercSvc->>DB: UPDATE user_progress (module percentage)

    ExercSvc->>GamifSvc: streaks.logActivity(userId)
    GamifSvc->>DB: UPDATE user_stats (current_streak)

    ExercSvc->>RanksSvc: autoCheckPromotion(userId)
    RanksSvc->>DB: SELECT modules_completed, current_rank

    alt Rank up conditions met
        RanksSvc->>DB: INSERT INTO user_ranks (new rank)
        RanksSvc->>DB: UPDATE user_stats (current_rank)
        RanksSvc->>DB: INSERT INTO ml_coins_transactions (bonus)
        RanksSvc-->>ExercSvc: { rankUp: true, newRank: 'batab' }
    else No rank up
        RanksSvc-->>ExercSvc: { rankUp: false }
    end

    par Achievements check (async)
        ExercSvc->>AchieveSvc: checkAchievements(userId, event)
        AchieveSvc->>DB: Check conditions for achievements
        opt Achievement unlocked
            AchieveSvc->>DB: INSERT INTO user_achievements
            AchieveSvc->>DB: INSERT INTO ml_coins_transactions
        end
        AchieveSvc-->>ExercSvc: { achievements: [...] }
    end

    ExercSvc->>DB: COMMIT TRANSACTION

    ExercSvc-->>Backend: Submission result with rewards
    Backend-->>API: 200 OK { score, rewards, rankUp, achievements }
    API-->>Store: Update local state

    Store->>Store: Update mlCoins, xp, exercisesCompleted
    Store-->>UI: Render results screen

    alt Rank up happened
        UI->>UI: Show confetti animation
        UI-->>Student: Rank up modal with new badge
    end

    alt Achievements unlocked
        UI-->>Student: Achievement modal with rewards
    end

    UI-->>Student: Results screen with detailed feedback
```

### 12. Mockups / Wireframes

**Pantalla 1: Interfaz de Ejercicio (Crucigrama)**
```
┌───────────────────────────────────────────────────────────────────┐
│  GLIT - Ejercicio: Crucigrama Científico    [💎 138 ML] [Timer: 04:32] │
├───────────────────────────────────────────────────────────────────┤
│                                                                   │
│  ┌─────────────────────────┐  ┌─────────────────────────────────┐  │
│  │ TEXTO DE MARIE CURIE    │  │  CRUCIGRAMA                     │  │
│  │                         │  │                                 │  │
│  │ Marie Curie nació en    │  │    1  M  A  R  I  E          │  │
│  │ Polonia en 1867. Fue    │  │       2  [  ][  ][  ][  ]    │  │
│  │ la primera mujer en     │  │    3  P  O  L  O  N  I  O     │  │
│  │ ganar un Premio Nobel   │  │       [  ][  ][  ]            │  │
│  │ y la primera persona    │  │    4  [  ][  ][  ][  ]        │  │
│  │ en ganar dos en         │  │                                 │  │
│  │ diferentes campos       │  │  CLUES - Across:                │  │
│  │ científicos...          │  │  1. Nombre de pila (5 letras)  │  │
│  │                         │  │  3. Elemento descubierto       │  │
│  │ (scroll para más)       │  │                                 │  │
│  │                         │  │  CLUES - Down:                  │  │
│  │                         │  │  2. País de nacimiento (7)     │  │
│  │                         │  │  4. Premio ganado (5)          │  │
│  └─────────────────────────┘  └─────────────────────────────────┘  │
│                                                                   │
│  [💡 Pista (15 ML)] [👁 Visión Lectora (25 ML)] [🔄 Segunda Oportunidad (40 ML)]  │
│                                                                   │
│  ████████████████░░░░ 80% completado                              │
│                                                                   │
│  [Guardar Progreso]                         [Enviar Respuestas]  │
└───────────────────────────────────────────────────────────────────┘
```

**Pantalla 2: Resultados (Aprobado con Rank Up)**
```
┌───────────────────────────────────────────┐
│         RESULTADOS DEL EJERCICIO          │
├───────────────────────────────────────────┤
│                                           │
│              ✅ 85 / 100                  │
│         ═══════════════════               │
│                                           │
│  ¡Excelente trabajo!                      │
│  Dominas la comprensión literal           │
│                                           │
│  RECOMPENSAS GANADAS:                     │
│  💰 +38 ML Coins                          │
│  ⭐ +45 XP                                │
│                                           │
│  BONUSES APLICADOS:                       │
│  • Multiplicador Holcatte: ×1.5           │
│  • Streak (7 días): +14 coins             │
│  • Primer Intento: +15 coins              │
│                                           │
│  ┌─────────────────────────────────────┐  │
│  │  🎊 ¡ASCENDISTE A RANGO BATAB! 🎊   │  │
│  │                                     │  │
│  │        🏆  Batab (Noble)  🏆        │  │
│  │                                     │  │
│  │    Multiplicador: 1.25x → 1.5x     │  │
│  │    Bonus: +75 ML Coins             │  │
│  │                                     │  │
│  │    [    ¡Genial!    ]               │  │
│  └─────────────────────────────────────┘  │
│                                           │
│  [Ver Respuestas Correctas ▼]             │
│                                           │
│  [Siguiente Ejercicio] [Volver al Dashboard]  │
└───────────────────────────────────────────┘
```

**Pantalla 3: Revisión de Respuestas (Expandida)**
```
┌───────────────────────────────────────────┐
│  REVISIÓN DE RESPUESTAS                   │
├───────────────────────────────────────────┤
│                                           │
│  Pregunta 1 (Across): Nombre de pila     │
│  Tu respuesta: MARIE           ✅         │
│  Feedback: ¡Correcto! Marie Sklodowska   │
│                                           │
│  Pregunta 2 (Down): País de nacimiento   │
│  Tu respuesta: FRANCIA         ❌         │
│  Respuesta correcta: POLONIA              │
│  Feedback: Marie nació en Polonia,        │
│  aunque vivió gran parte de su vida       │
│  en Francia.                              │
│                                           │
│  Pregunta 3 (Across): Elemento           │
│  Tu respuesta: POLONIO         ✅         │
│  Feedback: ¡Perfecto! Nombrado en         │
│  honor a su Polonia natal.                │
│                                           │
│  ...                                      │
│                                           │
│  Respondiste correctamente 17 de 20       │
│  preguntas (85%)                          │
└───────────────────────────────────────────┘
```

### 13. Criterios de Aceptación

**Funcionales:**
- [ ] Usuario puede seleccionar ejercicio desde dashboard o página de módulo
- [ ] Sistema renderiza interfaz correcta según tipo de mecánica (33 tipos)
- [ ] Texto de Marie Curie se muestra en panel izquierdo con scroll
- [ ] Mecánica interactiva funciona correctamente en panel derecho
- [ ] Timer cuenta correctamente si ejercicio tiene límite de tiempo
- [ ] Usuario puede usar power-ups durante ejercicio (si tiene ML Coins)
- [ ] Sistema valida respuestas en tiempo real con feedback visual
- [ ] Botón "Enviar Respuestas" valida completitud antes de enviar
- [ ] Sistema calcula score correctamente según respuestas
- [ ] Sistema aplica modificadores (hints, powerups, velocidad) al score
- [ ] Sistema otorga ML Coins y XP con multiplicador de rango aplicado
- [ ] Sistema registra intento en exercise_attempts con todos los datos
- [ ] Sistema actualiza estadísticas de usuario correctamente
- [ ] Sistema actualiza progreso de módulo (percentage_completed)
- [ ] Sistema verifica y aplica rank-up si corresponde
- [ ] Sistema verifica y desbloquea achievements si corresponde
- [ ] Pantalla de resultados muestra score, rewards, feedback detallado
- [ ] Usuario puede ver revisión de respuestas con feedback por pregunta
- [ ] Sistema muestra animación de confeti si hay rank-up o achievement
- [ ] Usuario puede reintentar ejercicio para mejorar score
- [ ] Sistema guarda progreso en localStorage si usuario sale
- [ ] Al volver, usuario puede continuar donde lo dejó

**No Funcionales:**
- [ ] Carga de ejercicio completa en < 2 segundos
- [ ] Envío y procesamiento de submission en < 1.5 segundos
- [ ] Animaciones fluidas a 60 FPS
- [ ] Timer actualiza sin lag perceptible
- [ ] Interfaz responsive (mobile, tablet, desktop)
- [ ] Accesible con teclado (Tab, Enter, shortcuts)
- [ ] WCAG 2.1 AA compliant
- [ ] Screen readers pueden navegar ejercicio
- [ ] Sistema soporta 500 estudiantes simultáneos
- [ ] Rate limiting previene abuso (100 intentos/día)
- [ ] Validación de respuestas SOLO en backend
- [ ] Anti-cheating: detectar intentos sospechosos
- [ ] Transacción de DB hace rollback en caso de error
- [ ] Sistema funciona offline con sync al reconectar

**Tests:**
- [ ] Tests unitarios de scoring.service pasan al 100%
- [ ] Tests unitarios de exercises.service pasan al 100%
- [ ] Tests unitarios de componente ExercisePlayer pasan al 100%
- [ ] Tests de integración de submission pasan al 100%
- [ ] Tests e2e de flujo completo pasan (33 mecánicas)
- [ ] Tests e2e de rank-up flow pasan
- [ ] Tests e2e de perfect score pasan
- [ ] Tests de performance (< 2s carga) pasan
- [ ] Tests de concurrencia (500 simultáneos) pasan
- [ ] Tests de manejo de errores (DB down, network error) pasan

### 14. Notas Adicionales

**Consideraciones Técnicas:**
- Cada mecánica tiene validador específico en backend (33 validadores)
- Sistema de scoring es extensible para nuevas mecánicas
- Multiplicador de rango se obtiene en tiempo real (no cacheado)
- Transacción de DB asegura consistencia de rewards
- Achievements se verifican en background (no bloquea respuesta)

**Métricas de Éxito:**
- Tasa de completación de ejercicios: > 80%
- Tiempo promedio por ejercicio: 5-10 minutos
- Tasa de abandono durante ejercicio: < 15%
- Score promedio de estudiantes: > 75%
- Tasa de uso de power-ups: 20-30%

**Features Futuras:**
- Modo multijugador cooperativo (resolver ejercicio en equipo)
- Modo competitivo (dos estudiantes resuelven mismo ejercicio, gana el más rápido)
- Hints contextuales con IA (ChatGPT sugiere pistas específicas)
- Análisis de errores comunes para feedback personalizado
- Certificados digitales por completar módulos

### 15. Historial de Cambios

| Fecha | Versión | Autor | Cambios |
|-------|---------|-------|---------|
| 2025-10-28 | 1.0 | Claude Code | Creación inicial del caso de uso UC-STU-003 |

---

