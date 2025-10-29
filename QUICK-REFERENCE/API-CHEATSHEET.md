# API Cheatsheet - Top 50 Endpoints GLIT Platform

**Quick Reference** | **Version 1.0** | **Base URL:** `http://localhost:3006/api`

---

## Auth (5 endpoints)

| Method | Route | Auth | Descripcion | Request | Response |
|--------|-------|------|-------------|---------|----------|
| POST | `/auth/register` | No | Registro de usuario | `{email, password, role, firstName, lastName}` | `{user, token, refreshToken}` |
| POST | `/auth/login` | No | Login | `{email, password}` | `{user, token, refreshToken}` |
| POST | `/auth/refresh` | Refresh | Renovar token | `{refreshToken}` | `{token, refreshToken}` |
| POST | `/auth/logout` | JWT | Logout (invalida tokens) | `{}` | `{success: true}` |
| GET | `/auth/me` | JWT | Usuario actual | - | `{user, profile, stats}` |

**Rate Limit:** 5 req/15min para register/login

---

## Gamification (10 endpoints)

| Method | Route | Auth | Descripcion | Request | Response |
|--------|-------|------|-------------|---------|----------|
| GET | `/gamification/profile` | JWT | Perfil gamificado del usuario | - | `{rank, xp, mlCoins, level, achievements[]}` |
| GET | `/gamification/stats` | JWT | Estadisticas detalladas | - | `{totalXP, rankProgress, streakDays, totalExercises}` |
| POST | `/gamification/coins/earn` | JWT | Ganar ML Coins | `{amount, reason, exerciseId}` | `{newBalance, transaction}` |
| POST | `/gamification/coins/spend` | JWT | Gastar ML Coins | `{amount, itemId, itemType}` | `{newBalance, transaction}` |
| GET | `/gamification/coins/transactions` | JWT | Historial de transacciones | `?limit=20&offset=0` | `{transactions[], total}` |
| GET | `/gamification/achievements` | JWT | Logros del usuario | - | `{unlocked[], locked[], progress{}}` |
| POST | `/gamification/achievements/unlock/:id` | JWT | Desbloquear logro | - | `{achievement, reward}` |
| GET | `/gamification/leaderboard` | JWT | Tabla de clasificacion | `?scope=global\|guild&limit=50` | `{rankings[], userPosition}` |
| POST | `/gamification/rank/check` | JWT | Verificar subida de rango | - | `{currentRank, nextRank, progress}` |
| GET | `/gamification/multipliers` | JWT | Multiplicadores activos | - | `{xpMultiplier, coinMultiplier, activeUntil}` |

---

## Educational - Modules (15 endpoints)

| Method | Route | Auth | Descripcion | Request | Response |
|--------|-------|------|-------------|---------|----------|
| GET | `/education/modules` | JWT | Listar todos los modulos | - | `{modules[], total: 5}` |
| GET | `/education/modules/:id` | JWT | Detalle de modulo | - | `{module, exercises[], progress}` |
| GET | `/education/modules/:id/progress` | JWT | Progreso en modulo | - | `{completed, total, percentage}` |
| GET | `/education/exercises` | JWT | Listar ejercicios | `?moduleId&type&difficulty` | `{exercises[], total}` |
| GET | `/education/exercises/:id` | JWT | Detalle de ejercicio | - | `{exercise, content, options, hints[]}` |
| POST | `/education/exercises/:id/start` | JWT | Iniciar intento | - | `{attemptId, startedAt, timeLimit}` |
| POST | `/education/exercises/:id/submit` | JWT | Enviar respuesta | `{attemptId, answer, timeSpent}` | `{isCorrect, score, feedback, reward}` |
| GET | `/education/exercises/:id/attempts` | JWT | Historial de intentos | `?limit=10` | `{attempts[], bestScore}` |
| POST | `/education/exercises/:id/hint` | JWT | Pedir pista (cuesta coins) | `{attemptId}` | `{hint, costCoins}` |
| GET | `/education/content/:contentId` | JWT | Obtener contenido educativo | - | `{content, type, media[]}` |
| POST | `/education/progress/save` | JWT | Guardar progreso parcial | `{exerciseId, progress{}}` | `{saved: true}` |
| GET | `/education/recommendations` | JWT | Ejercicios recomendados (IA) | `?limit=5` | `{recommendations[], reasons[]}` |
| GET | `/education/modules/:id/certificate` | JWT | Certificado de modulo | - | `{certificateUrl, unlockedAt}` |
| POST | `/education/feedback` | JWT | Enviar feedback | `{exerciseId, rating, comment}` | `{submitted: true}` |
| GET | `/education/streaks` | JWT | Racha de estudio | - | `{currentStreak, longestStreak, lastActivity}` |

---

## Social - Friends & Guilds (10 endpoints)

| Method | Route | Auth | Descripcion | Request | Response |
|--------|-------|------|-------------|---------|----------|
| GET | `/social/friends` | JWT | Lista de amigos | `?status=accepted` | `{friends[], pendingRequests}` |
| POST | `/social/friends/request` | JWT | Enviar solicitud de amistad | `{targetUserId}` | `{request}` |
| PUT | `/social/friends/accept/:id` | JWT | Aceptar solicitud | - | `{friendship}` |
| PUT | `/social/friends/reject/:id` | JWT | Rechazar solicitud | - | `{success: true}` |
| DELETE | `/social/friends/:id` | JWT | Eliminar amigo | - | `{success: true}` |
| GET | `/social/guilds` | JWT | Listar guilds | `?search&limit=20` | `{guilds[], total}` |
| GET | `/social/guilds/:id` | JWT | Detalle de guild | - | `{guild, members[], stats}` |
| POST | `/social/guilds/:id/join` | JWT | Unirse a guild | - | `{membership}` |
| POST | `/social/guilds/:id/leave` | JWT | Salir de guild | - | `{success: true}` |
| GET | `/social/feed` | JWT | Feed social de actividades | `?limit=20&offset=0` | `{activities[], hasMore}` |

---

## Teacher - Classroom Management (10 endpoints)

| Method | Route | Auth | Descripcion | Request | Response |
|--------|-------|------|-------------|---------|----------|
| GET | `/teacher/classrooms` | Teacher | Listar salones | - | `{classrooms[], total}` |
| POST | `/teacher/classrooms` | Teacher | Crear salon | `{name, grade, year, maxStudents}` | `{classroom, inviteCode}` |
| GET | `/teacher/classrooms/:id` | Teacher | Detalle de salon | - | `{classroom, students[], stats}` |
| POST | `/teacher/classrooms/:id/students` | Teacher | Agregar estudiante | `{studentEmail or inviteCode}` | `{student, added: true}` |
| DELETE | `/teacher/classrooms/:id/students/:userId` | Teacher | Remover estudiante | - | `{success: true}` |
| GET | `/teacher/classrooms/:id/progress` | Teacher | Progreso de salon | - | `{studentProgress[], averages}` |
| POST | `/teacher/assignments` | Teacher | Crear tarea | `{classroomId, exerciseIds[], dueDate}` | `{assignment}` |
| GET | `/teacher/assignments` | Teacher | Listar tareas | `?classroomId&status` | `{assignments[], total}` |
| GET | `/teacher/assignments/:id/submissions` | Teacher | Ver entregas | - | `{submissions[], pending, completed}` |
| POST | `/teacher/reports/generate` | Teacher | Generar reporte | `{classroomId, studentIds[], type, dateRange}` | `{reportUrl, expiresAt}` |

---

## Admin - Platform Management (10 endpoints)

| Method | Route | Auth | Descripcion | Request | Response |
|--------|-------|------|-------------|---------|----------|
| GET | `/admin/users` | Admin | Listar usuarios | `?role&status&search&limit=50` | `{users[], total}` |
| GET | `/admin/users/:id` | Admin | Detalle de usuario | - | `{user, profile, stats, activity[]}` |
| PUT | `/admin/users/:id/status` | Admin | Cambiar estado | `{status: 'active'\|'suspended'\|'banned'}` | `{user}` |
| PUT | `/admin/users/:id/role` | Admin | Cambiar rol | `{role: 'student'\|'admin_teacher'\|'super_admin'}` | `{user}` |
| GET | `/admin/analytics/dashboard` | Admin | Dashboard principal | `?dateRange` | `{users, exercises, revenue, engagement}` |
| GET | `/admin/analytics/users` | Admin | Analitica de usuarios | `?metric&dateRange` | `{data[], trends}` |
| GET | `/admin/analytics/exercises` | Admin | Analitica de ejercicios | `?moduleId&dateRange` | `{exerciseStats[]}` |
| POST | `/admin/content/exercises` | Admin | Crear ejercicio | `{type, moduleId, content{}, difficulty}` | `{exercise}` |
| PUT | `/admin/content/exercises/:id` | Admin | Editar ejercicio | `{content{}, difficulty}` | `{exercise}` |
| DELETE | `/admin/content/exercises/:id` | Admin | Eliminar ejercicio (soft) | - | `{success: true}` |

---

## Additional Frequently Used Endpoints

### Progress Tracking

| Method | Route | Auth | Descripcion |
|--------|-------|------|-------------|
| GET | `/progress/summary` | JWT | Resumen global de progreso del usuario |
| GET | `/progress/modules/:id` | JWT | Progreso especifico de modulo |
| GET | `/progress/history` | JWT | Historial de actividad (ultimos 30 dias) |

### Notifications

| Method | Route | Auth | Descripcion |
|--------|-------|------|-------------|
| GET | `/notifications` | JWT | Notificaciones (unread + read) |
| PUT | `/notifications/:id/read` | JWT | Marcar como leida |
| PUT | `/notifications/read-all` | JWT | Marcar todas como leidas |
| DELETE | `/notifications/:id` | JWT | Eliminar notificacion |

### Health & Monitoring

| Method | Route | Auth | Descripcion |
|--------|-------|------|-------------|
| GET | `/health` | No | Health check (DB, Redis, API) |
| GET | `/health/detailed` | Admin | Health detallado con metricas |

---

## Response Format Standard

### Success (200/201)

```json
{
  "success": true,
  "data": {
    // ... endpoint specific data
  }
}
```

### Error (4xx/5xx)

```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human readable message",
    "details": {}
  }
}
```

---

## Common Error Codes

| Code | Status | Descripcion |
|------|--------|-------------|
| `UNAUTHORIZED` | 401 | Token invalido o faltante |
| `FORBIDDEN` | 403 | Sin permisos para el recurso |
| `NOT_FOUND` | 404 | Recurso no encontrado |
| `VALIDATION_ERROR` | 400 | Datos de entrada invalidos |
| `EMAIL_EXISTS` | 409 | Email ya registrado |
| `INVALID_CREDENTIALS` | 401 | Credenciales incorrectas |
| `INSUFFICIENT_COINS` | 400 | No hay suficientes ML Coins |
| `RATE_LIMIT_EXCEEDED` | 429 | Demasiadas peticiones |
| `INTERNAL_SERVER_ERROR` | 500 | Error del servidor |

---

## Authentication

### JWT Token

Incluir en header:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### Token Expiration

- **Access Token:** 7 dias
- **Refresh Token:** 30 dias

### Refresh Flow

1. `POST /auth/login` → recibe `token` + `refreshToken`
2. Usar `token` en requests
3. Si `401` → `POST /auth/refresh` con `refreshToken`
4. Obtener nuevo `token` + `refreshToken`
5. Repetir desde paso 2

---

## Rate Limiting

| Endpoint | Limit | Window |
|----------|-------|--------|
| `/auth/register` | 5 | 15 min |
| `/auth/login` | 5 | 15 min |
| `/auth/refresh` | 10 | 15 min |
| General API | 100 | 1 min |
| Admin endpoints | 200 | 1 min |

**Header response:**
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 87
X-RateLimit-Reset: 1698765432
```

---

## Pagination

### Query Params

```
GET /api/education/exercises?limit=20&offset=40&sortBy=difficulty&order=asc
```

| Param | Default | Descripcion |
|-------|---------|-------------|
| `limit` | 20 | Items por pagina (max: 100) |
| `offset` | 0 | Items a saltar |
| `sortBy` | `createdAt` | Campo para ordenar |
| `order` | `desc` | `asc` o `desc` |

### Response

```json
{
  "success": true,
  "data": {
    "items": [...],
    "pagination": {
      "total": 156,
      "limit": 20,
      "offset": 40,
      "hasNext": true,
      "hasPrev": true
    }
  }
}
```

---

## Filtering

### Common Filters

```
GET /api/education/exercises?moduleId=1&difficulty=medium&type=crucigrama_cientifico
GET /api/admin/users?role=student&status=active&search=john
GET /api/gamification/transactions?type=earn&dateFrom=2025-01-01&dateTo=2025-12-31
```

---

## Tips de Uso

1. **Siempre verifica el token antes de requests** - Si `401`, refresh primero
2. **Usa limit/offset para grandes conjuntos** - Evita traer todo de una vez
3. **Maneja rate limits** - Implementa exponential backoff
4. **Cache respuestas estaticas** - Modules, achievements no cambian seguido
5. **Usa WebSocket para real-time** - Notificaciones, leaderboard updates

---

## Testing con cURL

```bash
# Register
curl -X POST http://localhost:3006/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"Test123!","role":"student","firstName":"Test","lastName":"User"}'

# Login
curl -X POST http://localhost:3006/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"Test123!"}'

# Get profile (requires token)
curl -X GET http://localhost:3006/api/auth/me \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"

# Submit exercise
curl -X POST http://localhost:3006/api/education/exercises/123/submit \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -H "Content-Type: application/json" \
  -d '{"attemptId":"uuid","answer":{"selectedOptions":[1,3]},"timeSpent":120}'
```

---

## WebSocket Events

**URL:** `ws://localhost:3006`

### Client → Server

| Event | Payload | Descripcion |
|-------|---------|-------------|
| `authenticate` | `{token}` | Autenticar conexion WS |
| `join_room` | `{roomId, roomType}` | Unirse a sala (guild, classroom) |
| `leave_room` | `{roomId}` | Salir de sala |

### Server → Client

| Event | Payload | Descripcion |
|-------|---------|-------------|
| `notification` | `{type, message, data}` | Nueva notificacion |
| `rank_up` | `{newRank, reward}` | Usuario subio de rango |
| `achievement_unlocked` | `{achievement}` | Logro desbloqueado |
| `leaderboard_update` | `{rankings[]}` | Actualizacion de leaderboard |
| `friend_online` | `{friendId, displayName}` | Amigo se conecto |

---

**Tip:** Usa Postman o Insomnia para importar estas rutas y probar rapidamente. Guarda el token en variables de entorno.
