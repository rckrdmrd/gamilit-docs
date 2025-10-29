# API Endpoints del Backend GAMILIT

## Información General

**Base URL:** `http://localhost:3006/api`
**Formato:** JSON
**Autenticación:** Bearer JWT Token
**Total Endpoints:** 205

---

## Tabla de Contenidos

1. [Auth Endpoints](#1-auth-endpoints) (13)
2. [Gamification Endpoints](#2-gamification-endpoints) (43)
3. [Educational Endpoints](#3-educational-endpoints) (40+)
4. [Teacher Endpoints](#4-teacher-endpoints) (35+)
5. [Social Endpoints](#5-social-endpoints) (25+)
6. [Notifications Endpoints](#6-notifications-endpoints) (10)
7. [Admin Endpoints](#7-admin-endpoints) (30+)
8. [Progress Endpoints](#8-progress-endpoints) (8)
9. [Health Endpoints](#9-health-endpoints) (2)

---

## Formato de Respuesta Estándar

### Success Response
```json
{
  "success": true,
  "data": {
    // ... datos específicos del endpoint
  }
}
```

### Error Response
```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human readable message",
    "details": {}  // Opcional
  }
}
```

---

## 1. Auth Endpoints

**Base:** `/api/auth`

### POST `/register`

Registra nuevo usuario en el sistema.

**Autenticación:** No requerida

**Rate Limit:** 5 requests / 15 minutos

**Body:**
```json
{
  "email": "student@gamilit.com",
  "password": "SecurePass123",
  "role": "student",
  "firstName": "John",
  "lastName": "Doe"
}
```

**Response 201:**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "email": "student@gamilit.com",
      "role": "student",
      "firstName": "John",
      "lastName": "Doe",
      "displayName": "John"
    },
    "token": "eyJhbGciOiJIUzI1NiIs...",
    "refreshToken": "eyJhbGciOiJIUzI1NiIs...",
    "expiresIn": "7d"
  }
}
```

**Errores:**
- `409` - `EMAIL_EXISTS`: Email ya registrado
- `400` - `WEAK_PASSWORD`: Contraseña no cumple requisitos
- `400` - `VALIDATION_ERROR`: Datos inválidos

---

### POST `/login`

Autentica usuario existente.

**Autenticación:** No requerida

**Rate Limit:** 5 requests / 15 minutos

**Body:**
```json
{
  "email": "student@gamilit.com",
  "password": "SecurePass123"
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "email": "student@gamilit.com",
      "role": "student",
      "firstName": "John",
      "lastName": "Doe",
      "displayName": "John Doe"
    },
    "token": "eyJhbGciOiJIUzI1NiIs...",
    "refreshToken": "eyJhbGciOiJIUzI1NiIs...",
    "expiresIn": "7d"
  }
}
```

**Errores:**
- `401` - `INVALID_CREDENTIALS`: Credenciales incorrectas
- `401` - `ACCOUNT_INACTIVE`: Cuenta desactivada
- `403` - `ACCOUNT_SUSPENDED`: Cuenta suspendida

---

### POST `/refresh`

Renueva access token usando refresh token.

**Autenticación:** No requerida (usa refresh token)

**Body:**
```json
{
  "refreshToken": "eyJhbGciOiJIUzI1NiIs..."
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIs...",
    "expiresIn": "7d"
  }
}
```

**Errores:**
- `401` - `INVALID_TOKEN`: Token inválido
- `401` - `TOKEN_EXPIRED`: Refresh token expirado

---

### GET `/me`

Obtiene perfil del usuario autenticado.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "email": "student@gamilit.com",
    "role": "student",
    "firstName": "John",
    "lastName": "Doe",
    "displayName": "John Doe",
    "avatarUrl": "https://...",
    "createdAt": "2024-01-01T00:00:00Z"
  }
}
```

---

### PUT `/password`

Actualiza contraseña del usuario.

**Autenticación:** Requerida

**Body:**
```json
{
  "currentPassword": "OldPass123",
  "newPassword": "NewSecurePass456"
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "message": "Password updated successfully"
  }
}
```

**Errores:**
- `401` - `INVALID_PASSWORD`: Contraseña actual incorrecta
- `400` - `WEAK_PASSWORD`: Nueva contraseña no cumple requisitos

---

### POST `/logout`

Cierra sesión del usuario.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "message": "Logged out successfully"
  }
}
```

---

### POST `/forgot-password`

Solicita recuperación de contraseña.

**Autenticación:** No requerida

**Rate Limit:** 1 request / hora

**Body:**
```json
{
  "email": "student@example.com"
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "message": "Password reset email sent"
  }
}
```

---

### POST `/reset-password`

Restablece contraseña con token.

**Autenticación:** No requerida

**Body:**
```json
{
  "token": "reset-token-from-email",
  "newPassword": "NewSecurePass456"
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "message": "Password reset successfully"
  }
}
```

---

### GET `/sessions`

Obtiene sesiones activas del usuario.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "sessions": [
      {
        "id": "uuid",
        "userAgent": "Mozilla/5.0...",
        "ipAddress": "192.168.1.100",
        "createdAt": "2025-10-27T08:00:00Z",
        "expiresAt": "2025-11-03T08:00:00Z",
        "isCurrent": true
      },
      {
        "id": "uuid",
        "userAgent": "Mobile App",
        "ipAddress": "192.168.1.50",
        "createdAt": "2025-10-26T10:00:00Z",
        "expiresAt": "2025-11-02T10:00:00Z",
        "isCurrent": false
      }
    ]
  }
}
```

---

### DELETE `/sessions/:sessionId`

Revoca sesión específica.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "message": "Session revoked successfully"
  }
}
```

---

### DELETE `/sessions/all`

Revoca todas las sesiones excepto la actual.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "message": "All sessions revoked",
    "count": 3
  }
}
```

---

## 2. Gamification Endpoints

**Base:** `/api/gamification`

### GET `/stats`

Obtiene estadísticas del usuario.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "userId": "uuid",
    "mlCoins": 1500,
    "mlCoinsEarnedTotal": 5000,
    "mlCoinsSpentTotal": 3500,
    "totalXP": 12500,
    "currentLevel": 15,
    "currentRank": "Gold",
    "rankProgress": 75.5,
    "streakDays": 7,
    "longestStreak": 21,
    "lastLoginAt": "2025-10-27T10:00:00Z",
    "totalExercisesCompleted": 150,
    "perfectScores": 45,
    "averageScore": 87.3,
    "updatedAt": "2025-10-27T10:30:00Z"
  }
}
```

---

### POST `/coins/add`

Añade ML Coins al usuario (admin only).

**Autenticación:** Requerida (super_admin)

**Body:**
```json
{
  "userId": "uuid",
  "amount": 100,
  "reason": "Manual adjustment",
  "transactionType": "admin_adjustment"
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "newBalance": 1600,
    "transaction": {
      "amount": 100,
      "reason": "Manual adjustment",
      "balanceAfter": 1600
    }
  }
}
```

---

### GET `/coins/transactions`

Obtiene historial de transacciones ML Coins.

**Autenticación:** Requerida

**Query Params:**
- `limit` (number, default: 20): Número de transacciones

**Response 200:**
```json
{
  "success": true,
  "data": {
    "transactions": [
      {
        "id": "uuid",
        "userId": "uuid",
        "amount": 100,
        "transactionType": "exercise_completion",
        "reason": "Completed exercise: Variables",
        "referenceId": "exercise-uuid",
        "balanceAfter": 1600,
        "createdAt": "2025-10-27T10:30:00Z"
      }
    ]
  }
}
```

---

### GET `/achievements`

Obtiene todos los logros disponibles.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "achievements": [
      {
        "id": "uuid",
        "name": "First Steps",
        "description": "Complete your first exercise",
        "category": "progress",
        "icon": "🎯",
        "rarity": "common",
        "mlCoinsReward": 50,
        "xpReward": 100,
        "isSecret": false
      }
    ]
  }
}
```

---

### GET `/achievements/user`

Obtiene logros desbloqueados del usuario.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "achievements": [
      {
        "id": "uuid",
        "userId": "uuid",
        "achievementId": "uuid",
        "achievement": {
          "name": "First Steps",
          "description": "Complete your first exercise",
          "icon": "🎯",
          "rarity": "common",
          "mlCoinsReward": 50,
          "xpReward": 100
        },
        "unlockedAt": "2025-10-20T15:30:00Z",
        "progress": 100
      }
    ]
  }
}
```

---

### GET `/missions`

Obtiene misiones activas del usuario.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "missions": [
      {
        "id": "uuid",
        "userId": "uuid",
        "templateId": "daily_exercise_3",
        "title": "Daily Practice",
        "description": "Complete 3 exercises today",
        "type": "daily",
        "objectives": [
          {
            "id": "obj1",
            "description": "Complete exercises",
            "target": 3,
            "current": 1,
            "completed": false
          }
        ],
        "rewards": {
          "mlCoins": 100,
          "xp": 200
        },
        "status": "active",
        "startDate": "2025-10-27T00:00:00Z",
        "endDate": "2025-10-27T23:59:59Z"
      }
    ]
  }
}
```

---

### POST `/missions/:id/progress`

Actualiza progreso de misión.

**Autenticación:** Requerida

**Body:**
```json
{
  "objectiveId": "obj1",
  "increment": 1
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "mission": {
      "id": "uuid",
      "status": "completed",
      "objectives": [
        {
          "id": "obj1",
          "current": 3,
          "completed": true
        }
      ],
      "completedAt": "2025-10-27T10:30:00Z"
    }
  }
}
```

---

### POST `/missions/:id/claim`

Reclama recompensas de misión completada.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "mission": {
      "id": "uuid",
      "status": "claimed",
      "claimedAt": "2025-10-27T10:35:00Z"
    },
    "rewards": {
      "mlCoins": 100,
      "xp": 200
    },
    "newBalance": {
      "mlCoins": 1700,
      "totalXP": 12700
    }
  }
}
```

---

### GET `/leaderboards/:type`

Obtiene tabla de clasificación.

**Autenticación:** Requerida

**Rate Limit:** 30 requests / minuto

**Params:**
- `type`: `global` | `friends` | `classroom` | `guild`

**Query Params:**
- `limit` (number, default: 100)
- `classroomId` (uuid, si type=classroom)
- `guildId` (uuid, si type=guild)

**Response 200:**
```json
{
  "success": true,
  "data": {
    "type": "global",
    "leaderboard": [
      {
        "rank": 1,
        "userId": "uuid",
        "displayName": "Top Player",
        "totalXP": 50000,
        "currentLevel": 30,
        "avatarUrl": "https://..."
      },
      {
        "rank": 2,
        "userId": "uuid",
        "displayName": "Second Place",
        "totalXP": 45000,
        "currentLevel": 28,
        "avatarUrl": "https://..."
      }
    ],
    "currentUser": {
      "rank": 45,
      "userId": "uuid",
      "displayName": "You",
      "totalXP": 12500,
      "currentLevel": 15
    }
  }
}
```

**Nota sobre Rendimiento:**
Los leaderboards utilizan vistas materializadas optimizadas que se actualizan cada 5 minutos, reduciendo el tiempo de consulta de ~2000ms a ~50ms. Esto es parte del BUG #4 Fix implementado para mejorar el rendimiento con grandes volúmenes de usuarios.

---

### Maya Ranks System (7 endpoints)

Sistema de rangos Maya que proporciona progresión de usuario basada en la civilización Maya.

#### GET `/ranks`

Obtiene lista de todos los rangos Maya con requisitos.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "ranks": [
      {
        "id": "uuid",
        "name": "Aj K'in",
        "level": 1,
        "description": "Iniciado en el conocimiento Maya",
        "mlCoinsMultiplier": 1.0,
        "xpRequired": 0,
        "requirements": {
          "minLevel": 1,
          "minExercises": 0,
          "minAchievements": 0
        },
        "benefits": {
          "coinsBonus": "0%",
          "specialFeatures": []
        }
      },
      {
        "id": "uuid",
        "name": "Aj Tz'ib",
        "level": 2,
        "description": "Escriba Maya",
        "mlCoinsMultiplier": 1.2,
        "xpRequired": 1000,
        "requirements": {
          "minLevel": 5,
          "minExercises": 10,
          "minAchievements": 2
        }
      }
    ]
  }
}
```

---

#### GET `/ranks/:rank`

Obtiene detalles de un rango específico.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "rank": {
      "id": "uuid",
      "name": "Aj Tz'ib",
      "level": 2,
      "description": "Escriba Maya - Dominas el arte de la escritura",
      "mlCoinsMultiplier": 1.2,
      "xpRequired": 1000,
      "requirements": {
        "minLevel": 5,
        "minExercises": 10,
        "minAchievements": 2
      },
      "benefits": {
        "coinsBonus": "20%",
        "specialFeatures": ["Acceso a ejercicios avanzados"]
      },
      "nextRank": {
        "name": "Aj K'ex",
        "xpRequired": 2500
      }
    }
  }
}
```

---

#### GET `/ranks/user/:userId`

Obtiene el rango actual del usuario y progreso.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "currentRank": {
      "name": "Aj Tz'ib",
      "level": 2,
      "mlCoinsMultiplier": 1.2
    },
    "progress": {
      "currentXP": 1500,
      "nextRankXP": 2500,
      "progressPercentage": 60.0
    },
    "requirements": {
      "level": { "current": 7, "required": 5, "met": true },
      "exercises": { "current": 15, "required": 10, "met": true },
      "achievements": { "current": 3, "required": 2, "met": true }
    },
    "nextRank": {
      "name": "Aj K'ex",
      "level": 3,
      "benefits": "30% bonus ML Coins"
    }
  }
}
```

---

#### POST `/ranks/check-promotion/:userId`

Verifica si el usuario cumple requisitos para promoción.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "eligible": true,
    "currentRank": "Aj Tz'ib",
    "nextRank": "Aj K'ex",
    "missingRequirements": []
  }
}
```

**Response 200 (no elegible):**
```json
{
  "success": true,
  "data": {
    "eligible": false,
    "currentRank": "Aj Tz'ib",
    "nextRank": "Aj K'ex",
    "missingRequirements": [
      {
        "type": "xp",
        "current": 1500,
        "required": 2500,
        "remaining": 1000
      },
      {
        "type": "achievements",
        "current": 2,
        "required": 5,
        "remaining": 3
      }
    ]
  }
}
```

---

#### POST `/ranks/promote/:userId`

Promueve al usuario al siguiente rango.

**Autenticación:** Requerida (super_admin)

**Response 200:**
```json
{
  "success": true,
  "data": {
    "message": "User promoted successfully",
    "previousRank": "Aj Tz'ib",
    "newRank": "Aj K'ex",
    "newMultiplier": 1.3,
    "rewards": {
      "mlCoins": 500,
      "achievements": ["uuid"]
    }
  }
}
```

**Errores:**
- `400` - `NOT_ELIGIBLE`: Usuario no cumple requisitos
- `404` - `MAX_RANK`: Usuario ya está en rango máximo

---

#### GET `/ranks/history/:userId`

Obtiene historial de progresión de rangos.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "history": [
      {
        "id": "uuid",
        "userId": "uuid",
        "rankName": "Aj K'in",
        "achievedAt": "2025-01-15T10:00:00Z",
        "daysInRank": 45
      },
      {
        "id": "uuid",
        "userId": "uuid",
        "rankName": "Aj Tz'ib",
        "achievedAt": "2025-03-01T14:30:00Z",
        "daysInRank": 30
      }
    ]
  }
}
```

---

#### GET `/ranks/multiplier/:userId`

Obtiene el multiplicador de ML Coins según rango actual.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "userId": "uuid",
    "currentRank": "Aj Tz'ib",
    "mlCoinsMultiplier": 1.2,
    "effectiveBonus": "20%"
  }
}
```

---

### Power-ups System (4 endpoints)

Sistema de power-ups comprados con ML Coins para mejorar la experiencia de aprendizaje.

#### GET `/powerups/:userId`

Obtiene inventario de power-ups del usuario.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "inventory": [
      {
        "id": "uuid",
        "userId": "uuid",
        "powerupType": "pistas",
        "quantity": 3,
        "lastUsedAt": "2025-10-27T09:00:00Z"
      },
      {
        "id": "uuid",
        "userId": "uuid",
        "powerupType": "vision_lectora",
        "quantity": 1,
        "lastUsedAt": null
      }
    ]
  }
}
```

---

#### POST `/powerups/purchase`

Compra un power-up con ML Coins.

**Autenticación:** Requerida

**Body:**
```json
{
  "userId": "uuid",
  "powerupType": "pistas",
  "quantity": 1
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "purchase": {
      "powerupType": "pistas",
      "quantity": 1,
      "totalCost": 50,
      "newBalance": 1450
    },
    "inventory": {
      "pistas": 4,
      "vision_lectora": 1,
      "segunda_oportunidad": 0
    }
  }
}
```

**Errores:**
- `400` - `INSUFFICIENT_COINS`: No hay suficientes ML Coins
- `400` - `INVALID_POWERUP_TYPE`: Tipo de power-up no válido

**Power-up Types:**
- `pistas` - Revela pistas en ejercicios (50 ML Coins)
- `vision_lectora` - Aumenta tiempo disponible (100 ML Coins)
- `segunda_oportunidad` - Permite reintentar ejercicio sin penalización (75 ML Coins)

---

#### POST `/powerups/use`

Usa un power-up en un ejercicio.

**Autenticación:** Requerida

**Body:**
```json
{
  "userId": "uuid",
  "powerupType": "pistas",
  "exerciseId": "uuid"
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "message": "Power-up activated successfully",
    "powerupType": "pistas",
    "remainingQuantity": 3,
    "exerciseId": "uuid",
    "effect": {
      "type": "hint_revealed",
      "hintText": "Piensa en cómo se almacenan datos en memoria..."
    }
  }
}
```

**Errores:**
- `400` - `NO_POWERUPS`: No hay power-ups de ese tipo en inventario
- `400` - `ALREADY_USED`: Power-up ya usado en este ejercicio

---

#### GET `/powerups/available`

Lista todos los power-ups disponibles con costos.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "powerups": [
      {
        "type": "pistas",
        "name": "Pistas Mágicas",
        "description": "Revela pistas ocultas en ejercicios difíciles",
        "cost": 50,
        "icon": "💡",
        "rarity": "common"
      },
      {
        "type": "vision_lectora",
        "name": "Visión Lectora",
        "description": "Aumenta el tiempo disponible en ejercicios",
        "cost": 100,
        "icon": "⏱️",
        "rarity": "rare"
      },
      {
        "type": "segunda_oportunidad",
        "name": "Segunda Oportunidad",
        "description": "Reintenta un ejercicio sin penalización",
        "cost": 75,
        "icon": "🔄",
        "rarity": "uncommon"
      }
    ]
  }
}
```

---

## 3. Educational Endpoints

**Base:** `/api/educational`

### GET `/modules`

Obtiene módulos educativos.

**Autenticación:** Opcional (con auth, incluye progreso)

**Query Params:**
- `category` (string): Filtrar por categoría
- `difficulty` (string): `beginner` | `intermediate` | `advanced`

**Response 200:**
```json
{
  "success": true,
  "data": {
    "modules": [
      {
        "id": "uuid",
        "title": "Introduction to Python",
        "description": "Learn Python basics",
        "category": "programming",
        "difficulty": "beginner",
        "estimatedHours": 10,
        "lessonsCount": 12,
        "exercisesCount": 30,
        "isPublished": true,
        "order": 1,
        "progress": 45.5  // Si autenticado
      }
    ]
  }
}
```

---

### GET `/modules/:id`

Obtiene detalles de módulo específico.

**Autenticación:** Opcional

**Response 200:**
```json
{
  "success": true,
  "data": {
    "module": {
      "id": "uuid",
      "title": "Introduction to Python",
      "description": "Learn Python basics...",
      "category": "programming",
      "difficulty": "beginner",
      "estimatedHours": 10,
      "prerequisites": ["uuid"],
      "learningObjectives": [
        "Understand Python syntax",
        "Write simple programs"
      ],
      "lessons": [
        {
          "id": "uuid",
          "title": "Variables and Types",
          "order": 1,
          "contentType": "video",
          "duration": 600,
          "isCompleted": false  // Si autenticado
        }
      ]
    }
  }
}
```

---

### GET `/exercises`

Obtiene lista de ejercicios.

**Autenticación:** Requerida

**Query Params:**
- `moduleId` (uuid): Filtrar por módulo
- `difficulty` (string)
- `status` (string): `pending` | `completed`

**Response 200:**
```json
{
  "success": true,
  "data": {
    "exercises": [
      {
        "id": "uuid",
        "title": "Variables Quiz",
        "moduleId": "uuid",
        "lessonId": "uuid",
        "type": "multiple_choice",
        "difficulty": "beginner",
        "points": 10,
        "estimatedMinutes": 5,
        "isCompleted": false,
        "bestScore": null
      }
    ]
  }
}
```

---

### GET `/exercises/:id`

Obtiene detalles de ejercicio específico.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "exercise": {
      "id": "uuid",
      "title": "Variables Quiz",
      "description": "Test your knowledge...",
      "type": "multiple_choice",
      "difficulty": "beginner",
      "points": 10,
      "questions": [
        {
          "id": "q1",
          "text": "What is a variable?",
          "type": "multiple_choice",
          "options": [
            { "id": "a", "text": "A container for data" },
            { "id": "b", "text": "A function" },
            { "id": "c", "text": "A loop" }
          ]
        }
      ],
      "hints": [
        "Think about data storage"
      ],
      "timeLimit": 300  // segundos
    }
  }
}
```

---

### POST `/exercises/:id/submit`

Envía respuesta de ejercicio.

**Autenticación:** Requerida

**Body:**
```json
{
  "answers": {
    "q1": "a",
    "q2": ["a", "c"]
  },
  "timeSpent": 180
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "submissionId": "uuid",
    "score": 90,
    "maxScore": 100,
    "percentage": 90,
    "passed": true,
    "feedback": {
      "overall": "Great job!",
      "byQuestion": {
        "q1": {
          "correct": true,
          "feedback": "Perfect!"
        },
        "q2": {
          "correct": false,
          "feedback": "Review arrays..."
        }
      }
    },
    "rewards": {
      "mlCoins": 150,
      "xp": 300
    },
    "achievements": ["uuid"],
    "newStats": {
      "totalExercisesCompleted": 151,
      "averageScore": 87.5
    }
  }
}
```

---

## 4. Teacher Endpoints

**Base:** `/api/teacher`

### POST `/classrooms`

Crea aula virtual.

**Autenticación:** Requerida (teacher, admin)

**Body:**
```json
{
  "name": "Programming 101",
  "description": "Introduction to programming",
  "subject": "Computer Science",
  "grade": "10th",
  "academicYear": "2024-2025"
}
```

**Response 201:**
```json
{
  "success": true,
  "data": {
    "classroom": {
      "id": "uuid",
      "teacherId": "uuid",
      "name": "Programming 101",
      "code": "PROG101",
      "description": "...",
      "subject": "Computer Science",
      "grade": "10th",
      "academicYear": "2024-2025",
      "isActive": true,
      "studentsCount": 0,
      "createdAt": "2025-10-27T10:30:00Z"
    }
  }
}
```

---

### POST `/classrooms/:id/students`

Añade estudiante al aula.

**Autenticación:** Requerida (teacher del aula, admin)

**Body:**
```json
{
  "studentId": "uuid"
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "message": "Student added to classroom",
    "enrollment": {
      "classroomId": "uuid",
      "studentId": "uuid",
      "enrolledAt": "2025-10-27T10:35:00Z"
    }
  }
}
```

---

### GET `/classrooms/:id/progress`

Obtiene progreso agregado del aula.

**Autenticación:** Requerida (teacher del aula, admin)

**Response 200:**
```json
{
  "success": true,
  "data": {
    "classroomId": "uuid",
    "totalStudents": 25,
    "averageProgress": 67.5,
    "averageScore": 82.3,
    "completionRate": 45.2,
    "studentsProgress": [
      {
        "studentId": "uuid",
        "studentName": "John Doe",
        "progress": 75.5,
        "averageScore": 88.0,
        "exercisesCompleted": 45,
        "lastActivity": "2025-10-27T09:00:00Z"
      }
    ]
  }
}
```

---

### POST `/assignments`

Crea tarea para estudiantes.

**Autenticación:** Requerida (teacher, admin)

**Body:**
```json
{
  "classroomId": "uuid",
  "title": "Python Variables Assignment",
  "description": "Complete exercises 1-5",
  "moduleId": "uuid",
  "exerciseIds": ["uuid1", "uuid2"],
  "dueDate": "2025-11-05T23:59:59Z",
  "points": 100
}
```

**Response 201:**
```json
{
  "success": true,
  "data": {
    "assignment": {
      "id": "uuid",
      "classroomId": "uuid",
      "teacherId": "uuid",
      "title": "Python Variables Assignment",
      "description": "...",
      "dueDate": "2025-11-05T23:59:59Z",
      "points": 100,
      "status": "draft",
      "createdAt": "2025-10-27T10:40:00Z"
    }
  }
}
```

---

### POST `/assignments/:id/publish`

Publica tarea (la hace visible a estudiantes).

**Autenticación:** Requerida (teacher del aula, admin)

**Response 200:**
```json
{
  "success": true,
  "data": {
    "assignment": {
      "id": "uuid",
      "status": "published",
      "publishedAt": "2025-10-27T10:45:00Z"
    },
    "notificationsSent": 25
  }
}
```

---

## 5. Social Endpoints

**Base:** `/api/social`

### POST `/friends/request`

Envía solicitud de amistad.

**Autenticación:** Requerida

**Body:**
```json
{
  "recipientId": "uuid"
}
```

**Response 200:**
```json
{
  "success": true,
  "data": {
    "request": {
      "id": "uuid",
      "senderId": "uuid",
      "recipientId": "uuid",
      "status": "pending",
      "createdAt": "2025-10-27T10:50:00Z"
    }
  }
}
```

---

### PUT `/friends/:requestId/accept`

Acepta solicitud de amistad.

**Autenticación:** Requerida

**Response 200:**
```json
{
  "success": true,
  "data": {
    "friendship": {
      "id": "uuid",
      "user1Id": "uuid",
      "user2Id": "uuid",
      "createdAt": "2025-10-27T10:55:00Z"
    }
  }
}
```

---

### GET `/friendships/:id`

Obtiene detalles de una amistad específica incluyendo estadísticas de interacción.

**Autenticación:** Requerida

**Path Params:**
- `id` (uuid): ID de la amistad

**Response 200:**
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "user_id": "uuid",
    "friend_id": "uuid",
    "status": "accepted",
    "created_at": "2025-10-28T10:00:00Z",
    "last_interaction": "2025-10-28T15:30:00Z",
    "mutual_friends_count": 5
  }
}
```

**Campos:**
- `id`: ID único de la relación de amistad
- `user_id`: ID del usuario que inició la amistad
- `friend_id`: ID del amigo
- `status`: Estado de la amistad (accepted, pending, blocked)
- `created_at`: Fecha cuando se estableció la amistad
- `last_interaction`: Fecha de última interacción entre usuarios (mensaje, juego compartido, kudos, etc.)
- `mutual_friends_count`: Cantidad de amigos en común entre ambos usuarios

**Errores:**
- `404` - `FRIENDSHIP_NOT_FOUND`: Amistad no encontrada
- `403` - `FORBIDDEN`: Usuario no autorizado para ver esta amistad

---

### GET `/guilds`

Obtiene lista de gremios.

**Autenticación:** Requerida

**Query Params:**
- `search` (string): Buscar por nombre
- `limit` (number)

**Response 200:**
```json
{
  "success": true,
  "data": {
    "guilds": [
      {
        "id": "uuid",
        "name": "Code Warriors",
        "description": "Elite coders guild",
        "iconUrl": "https://...",
        "leaderId": "uuid",
        "membersCount": 50,
        "maxMembers": 100,
        "isPublic": true,
        "totalXP": 500000,
        "createdAt": "2025-01-01T00:00:00Z"
      }
    ]
  }
}
```

---

### POST `/guilds`

Crea nuevo gremio.

**Autenticación:** Requerida

**Body:**
```json
{
  "name": "Code Warriors",
  "description": "Elite coders guild",
  "isPublic": true,
  "maxMembers": 100
}
```

**Response 201:**
```json
{
  "success": true,
  "data": {
    "guild": {
      "id": "uuid",
      "name": "Code Warriors",
      "leaderId": "uuid",
      "membersCount": 1,
      "createdAt": "2025-10-27T11:00:00Z"
    }
  }
}
```

---

## 6-9. Endpoints Adicionales

Por brevedad, los endpoints de **Notifications**, **Admin**, **Progress** y **Health** siguen el mismo patrón de estructura y respuesta.

---

## Códigos HTTP Estándar

| Código | Significado | Uso |
|--------|-------------|-----|
| 200 | OK | Operación exitosa |
| 201 | Created | Recurso creado |
| 204 | No Content | Operación exitosa sin contenido |
| 400 | Bad Request | Datos inválidos |
| 401 | Unauthorized | No autenticado |
| 403 | Forbidden | Sin permisos |
| 404 | Not Found | Recurso no existe |
| 409 | Conflict | Conflicto (ej: email duplicado) |
| 429 | Too Many Requests | Rate limit excedido |
| 500 | Internal Server Error | Error del servidor |

---

## Headers Requeridos

**Autenticación:**
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIs...
```

**Content-Type:**
```
Content-Type: application/json
```

---

## Curl Examples

**Register:**
```bash
curl -X POST http://localhost:3006/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "student@gamilit.com",
    "password": "SecurePass123",
    "role": "student"
  }'
```

**Login:**
```bash
curl -X POST http://localhost:3006/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "student@gamilit.com",
    "password": "SecurePass123"
  }'
```

**Get User Stats (autenticado):**
```bash
curl -X GET http://localhost:3006/api/gamification/stats \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

---

## Próximos Documentos

- `WEBSOCKET-REALTIME.md` - WebSocket y eventos en tiempo real
- `CRON-JOBS.md` - Tareas programadas y mantenimiento
