# FAQ - Preguntas Frecuentes GAMILIT

**Quick Reference** | **Version 1.0** | **Respuestas a preguntas comunes del proyecto**

---

## Indice

- [General](#general)
- [Arquitectura](#arquitectura)
- [Desarrollo](#desarrollo)
- [Gamificacion](#gamificacion)
- [Base de Datos](#base-de-datos)
- [Deployment](#deployment)

---

## General

### Que es GAMILIT?

GAMILIT es la documentacion consolidada del proyecto GLIT (Gamified Literacy Interactive Training), una plataforma educativa innovadora que combina lectura critica, gamificacion con elementos culturales mayas, y tecnologia moderna para crear una experiencia de aprendizaje inmersiva y motivadora.

La plataforma incluye 5 modulos educativos con 33 mecanicas interactivas, un sistema completo de gamificacion con economia de ML Coins, rangos progresivos inspirados en la civilizacion Maya, achievements, power-ups, y funcionalidades sociales como classrooms, teams y competitions.

GLIT esta disenado para estudiantes de secundaria y preparatoria, enfocandose en desarrollar habilidades de comprension literal, inferencial, critica, lectura digital y produccion lectora a traves de contenido curado sobre Marie Curie y temas cientificos.

### Cual es la diferencia entre GLIT y GAMILIT?

**GLIT** es el nombre del proyecto y la plataforma educativa completa (codebase, aplicacion, sistema).

**GAMILIT** es el nombre de la documentacion consolidada del proyecto GLIT. Es un acronimo interno usado exclusivamente para organizar la documentacion tecnica, de requerimientos, planificacion y arquitectura.

En resumen: GLIT = Producto, GAMILIT = Documentacion del producto.

### Que significa GLIT?

**Version oficial:** Gamified Literacy Interactive Training

**Version alternativa (historica):** Gamified Learning with Intelligent Technology

**Resolucion oficial:** Se adopta "Gamified Literacy Interactive Training" como acronimo definitivo porque es mas especifico al enfoque educativo del proyecto (literacy vs learning generico).

**Uso en documentacion:** Todos los documentos deben usar "Gamified Literacy Interactive Training" como expansion oficial de GLIT.

### Cuantos rangos Maya tiene el sistema?

**Respuesta oficial:** 5 rangos operacionales

Los rangos Maya implementados son:

1. **NACOM** - Rango 1 (0-500 XP)
2. **BATAB** - Rango 2 (501-1500 XP)
3. **HOLCATTE** - Rango 3 (1501-3500 XP)
4. **GUERRERO** - Rango 4 (3501-7000 XP)
5. **MERCENARIO** - Rango 5 (7001+ XP)

**Nota historica:** Hubo una propuesta inicial de 11 rangos que incluia ESCLAVO, PLEBEYO, ARTESANO, COMERCIANTE, ESCRIBA, SACERDOTE y HALACH_UINIC, pero se descarto en favor del sistema actual de 5 rangos por razones de simplicidad y balance pedagogico.

### Cuantas mecanicas educativas hay?

**Respuesta oficial:** 33 mecanicas educativas disenadas

**Distribucion por modulo:**
- Modulo 1 (Comprension Literal): 7 mecanicas
- Modulo 2 (Comprension Inferencial): 5 mecanicas
- Modulo 3 (Comprension Critica): 5 mecanicas
- Modulo 4 (Lectura Digital): 9 mecanicas
- Modulo 5 (Produccion Lectora): 3 mecanicas
- Auxiliares: 4 mecanicas

**Estado de implementacion:** El backend documenta 27 mecanicas implementadas. La diferencia se debe a mecanicas planeadas vs implementadas en el codigo actual.

### Que licencia tiene el proyecto?

La documentacion GAMILIT no especifica explicitamente una licencia de software open source o propietaria. El proyecto parece ser desarrollo academico/educativo interno.

Para uso comercial o redistribucion, consultar con los stakeholders del proyecto y el equipo de desarrollo para definir terminos de licenciamiento.

### Quien desarrolla GLIT?

El proyecto GLIT es desarrollado como plataforma educativa. La documentacion GAMILIT no especifica un equipo de desarrollo concreto, pero hace referencia a roles como Product Owner, Tech Lead, Technical Writer, Backend Developer, Frontend Developer, QA/Tester, y Stakeholders.

Para informacion especifica de autoria y creditos, consultar el archivo README.md principal del proyecto o contactar a los administradores del repositorio.

### Cual es el estado actual del proyecto?

**Version actual:** v0.9.0-beta

**Score de calidad global:** 61/100 (segun VALIDACION-COHERENCIA.md, aunque documentacion Backend reporta score 75/100 tras analisis detallado)

**Estado:** Beta - Camino a Produccion v1.0.0

**Timeline:** 7 semanas estimadas hasta lanzamiento de v1.0.0 (objetivo: 11 Diciembre 2025)

**Completitud funcional:**
- Modulos educativos: 82% (27/33 mecanicas implementadas)
- Sistema de gamificacion: 78% (ML Coins, rangos, power-ups funcionales; achievements parciales)
- Arquitectura backend: 90% (470+ endpoints operacionales)
- Frontend: 85% (componentes principales listos, optimizaciones pendientes)
- Base de datos: 95% (9 schemas, 44 tablas, 159+ RLS policies)

### Donde reporto bugs?

Para reportar bugs:

1. **GitHub Issues:** Usar el repositorio del proyecto con templates de issue
2. **Consultar:** `CONTRIBUTING.md` para lineamientos de reporte
3. **Incluir:**
   - Descripcion clara del bug
   - Pasos para reproducir
   - Comportamiento esperado vs actual
   - Logs relevantes (backend/frontend/database)
   - Version del proyecto (v0.9.0-beta)
   - Ambiente (development/staging/production)

**Issues criticos (P0):** Notificar inmediatamente al Tech Lead si afecta seguridad, perdida de datos, o funcionalidad core.

**Bugs conocidos criticos:**
- ISSUE-P0-001: Tablas social_features faltantes en BD
- ISSUE-P0-002: SQL Injection en RLS middleware
- ISSUE-P0-003: IDOR vulnerability en endpoints de user profile
- Maya Ranks case mismatch (backend lowercase, frontend uppercase)
- Achievements auto-detection no funciona

### Como puedo contribuir?

**Pasos para contribuir:**

1. **Leer documentacion:**
   - `CONTRIBUTING.md` (lineamientos de contribucion)
   - `README.md` (vision general del proyecto)
   - Arquitectura y especificaciones tecnicas relevantes

2. **Setup desarrollo:**
   - Clonar repositorio
   - Instalar dependencias (Node 20+, PostgreSQL 16+)
   - Ejecutar migrations y seeds
   - Configurar .env files

3. **Workflow:**
   - Crear feature branch desde `develop`
   - Seguir Conventional Commits (feat, fix, docs, refactor, test, chore)
   - Escribir tests (coverage minimo 80%)
   - Crear Pull Request con descripcion detallada

4. **Code review:**
   - Esperar aprobacion de 1-2 reviewers
   - Atender comentarios y feedback
   - Pasar CI/CD checks (linting, tests, build)

5. **Documentacion:**
   - Actualizar docs relevantes si tu cambio afecta arquitectura o APIs
   - Agregar ejemplos de uso si creas nuevas features

**Areas que necesitan ayuda:**
- Implementar achievements auto-detection (P0)
- Completar mecanicas educativas faltantes (6 mecanicas pendientes)
- Optimizar queries SQL lentas (ver TROUBLESHOOTING-ADVANCED.md)
- Escribir tests para endpoints sin cobertura
- Mejorar documentacion de APIs (OpenAPI/Swagger)

---

## Arquitectura

### Por que usar Clean Architecture?

GLIT usa una adaptacion de Clean Architecture (Arquitectura Hexagonal) por las siguientes razones:

**Beneficios:**

1. **Separacion de responsabilidades:** Cada capa tiene un proposito claro. Controller maneja HTTP, Service contiene logica de negocio, Repository accede a datos. Esto facilita mantenimiento y testing.

2. **Independencia de frameworks:** La logica de negocio no depende de Express, PostgreSQL o React. Puedes cambiar de framework sin reescribir toda la aplicacion.

3. **Testabilidad:** Puedes hacer unit tests de Services sin levantar servidor HTTP ni conectar a base de datos. Repositories se mockean facilmente.

4. **Escalabilidad:** Cuando el proyecto crece, la estructura modular permite que multiples desarrolladores trabajen en paralelo sin conflictos. Cada modulo (Auth, Gamification, Educational, etc.) es independiente.

5. **Onboarding rapido:** Nuevos desarrolladores entienden rapidamente donde va cada cosa. "Necesito cambiar validacion de login? -> auth.service.ts"

**Trade-offs:**
- Mas archivos y boilerplate inicial
- Curva de aprendizaje para desarrolladores junior
- Overhead en proyectos muy pequenos

Para GLIT (470+ endpoints, 11 modulos, equipo distribuido), los beneficios superan ampliamente los trade-offs.

### Por que PostgreSQL y no MongoDB?

**Razones para elegir PostgreSQL:**

1. **Relaciones complejas:** GLIT tiene relaciones muy estructuradas (users → classrooms → teams → competitions, exercises → attempts → scores). PostgreSQL maneja JOINs y foreign keys nativamente. MongoDB requiere lookups manuales o denormalizacion masiva.

2. **ACID garantizado:** Transacciones criticas como "otorgar ML Coins + actualizar balance + crear transaction log" deben ser atomicas. PostgreSQL garantiza esto. MongoDB tiene transacciones pero con limitaciones en sharding.

3. **Row Level Security (RLS):** PostgreSQL permite definir politicas de seguridad a nivel de fila directamente en la BD. Un estudiante solo puede ver sus propios intentos de ejercicios. Esto es nativo en PostgreSQL; en MongoDB requieres logica manual en cada query.

4. **Triggers y stored procedures:** Automatizacion de tareas como "actualizar leaderboard cuando cambia score" o "resetear streaks a medianoche" se hace con triggers SQL. MongoDB requiere codigo aplicacion para esto.

5. **Schemas estrictos:** Datos educativos y gamificacion requieren validacion rigurosa (tipos de datos, constraints, checks). PostgreSQL lo hace nativamente. MongoDB es schema-less, lo que puede causar inconsistencias.

6. **Herramientas maduras:** pgAdmin, psql, DBeaver, extensiones de backup/restore. MongoDB tiene herramientas pero menos maduras para self-hosting.

MongoDB seria mejor para: logs no estructurados, datos altamente denormalizados, escrituras masivas sin transacciones. GLIT no tiene esos casos de uso.

### Que es Row Level Security (RLS)?

**Row Level Security (RLS)** es una feature nativa de PostgreSQL que permite definir politicas de acceso a nivel de fila (row) en una tabla, en lugar de solo a nivel de tabla completa.

**Ejemplo practico:**

Sin RLS (inseguro):
```typescript
// Cualquier usuario puede ver intentos de otros usuarios
const attempts = await db.query('SELECT * FROM attempts WHERE exercise_id = $1', [exerciseId]);
// Devuelve TODOS los intentos de TODOS los usuarios
```

Con RLS (seguro):
```sql
-- Politica RLS en tabla attempts
CREATE POLICY attempts_isolation ON educational_content.attempts
  FOR ALL
  USING (user_id = current_setting('app.user_id')::uuid);

ALTER TABLE educational_content.attempts ENABLE ROW LEVEL SECURITY;
```

```typescript
// Middleware setea user_id en sesion
await client.query('SET LOCAL app.user_id = $1', [req.user.id]);

// Ahora este query SOLO devuelve intentos del usuario autenticado
const attempts = await db.query('SELECT * FROM attempts WHERE exercise_id = $1', [exerciseId]);
// PostgreSQL filtra automaticamente por user_id
```

**Beneficios:**
- Seguridad a nivel de BD (no depende de codigo aplicacion)
- Multi-tenancy facil (cada tenant solo ve sus datos)
- Menos codigo de validacion en backend
- Auditoria clara (politicas SQL documentadas)

**GLIT tiene 159+ politicas RLS** cubriendo todas las tablas sensibles.

### Por que Zustand en vez de Redux?

**Razones para elegir Zustand sobre Redux:**

1. **Simplicidad:** Zustand requiere 5-10 lineas de codigo para crear un store. Redux requiere 50+ lineas (actions, reducers, types, dispatch).

2. **Menos boilerplate:** No necesitas definir action types, action creators, reducers separados. Todo en un solo archivo.

3. **TypeScript-first:** Zustand tiene excelente soporte TypeScript out-of-the-box. Redux necesita configuracion adicional (@reduxjs/toolkit).

4. **Mejor performance:** Zustand usa selectores granulares que evitan re-renders innecesarios. Redux necesita reselect y memoizacion manual.

5. **Tamano:** Zustand es ~1KB minified. Redux es ~8KB + Redux Toolkit ~15KB.

6. **Curva de aprendizaje:** Zustand se aprende en 30 minutos. Redux puede tomar dias entender conceptos (dispatch, middleware, thunks).

**Cuando usar Redux:**
- Aplicaciones enormes (1M+ LOC)
- Time-travel debugging esencial
- DevTools avanzadas requeridas
- Equipo ya experto en Redux

GLIT es grande (~85K LOC frontend) pero no tanto como para necesitar Redux. Zustand es perfecto para el 95% de casos de uso.

### Que es Feature-Sliced Design?

**Feature-Sliced Design (FSD)** es un patron de arquitectura frontend que organiza el codigo por features (funcionalidades) en lugar de por tipo de archivo (components, hooks, utils).

**Estructura tradicional (problematica):**
```
src/
├── components/      # 100+ componentes mezclados
├── hooks/          # 50+ hooks sin contexto
├── utils/          # helpers genericos y especificos mezclados
└── pages/          # paginas que importan de todos lados
```

**Estructura FSD (clara):**
```
src/
├── app/            # Config global, providers, routing
├── pages/          # Paginas (composicion de features)
├── features/       # Features aisladas
│   ├── gamification/
│   │   ├── components/
│   │   ├── hooks/
│   │   ├── stores/
│   │   ├── types/
│   │   └── utils/
│   ├── exercises/
│   └── auth/
├── entities/       # Entidades de negocio (User, Exercise)
├── shared/         # UI kit, helpers realmente compartidos
└── widgets/        # Componentes complejos (Dashboard, Header)
```

**Beneficios para GLIT:**
- Facil encontrar codigo: "Necesito editar Leaderboard? -> features/gamification/components/Leaderboard.tsx"
- Features independientes: Puedes extraer `features/gamification/` y moverlo a otro proyecto
- Colocation: Todo relacionado a una feature esta junto (componente + hook + store + types)
- Evita dependencias circulares: Reglas claras de importacion (shared no importa de features)

### Como se comunican Backend y Frontend?

GLIT usa dos mecanismos de comunicacion:

**1. REST API (comunicacion principal):**
- **Protocolo:** HTTP/HTTPS
- **Endpoints:** 470+ endpoints organizados en 11 modulos
- **Formato:** JSON
- **Auth:** JWT Bearer token en header `Authorization: Bearer <token>`
- **Ejemplo:**
```typescript
// Frontend
const response = await axios.get('/api/gamification/coins/123', {
  headers: { Authorization: `Bearer ${token}` }
});
```

**2. WebSocket (comunicacion real-time):**
- **Libreria:** Socket.IO
- **Puerto:** 3006 (mismo que backend REST)
- **Uso:** Notificaciones en tiempo real, leaderboards live, chat de classrooms
- **Ejemplo:**
```typescript
// Backend emite evento
io.to(`classroom:${classroomId}`).emit('exercise:completed', {
  userId,
  exerciseId,
  score
});

// Frontend escucha evento
socket.on('exercise:completed', (data) => {
  updateLeaderboard(data);
  showNotification(`${data.userId} completo ejercicio!`);
});
```

**Flujo tipico:**
1. Usuario hace login (REST) → recibe JWT token
2. Frontend abre WebSocket connection con token
3. CRUD operations usan REST (GET /exercises, POST /attempts)
4. Updates en tiempo real usan WebSocket (nuevo achievement desbloqueado)

### Por que JWT con RS256 y no HS256?

**Correccion:** GLIT usa **HS256** (HMAC con SHA-256), NO RS256.

**HS256 (usado en GLIT):**
- **Tipo:** Symmetric encryption (misma secret key para sign y verify)
- **Secret:** `JWT_SECRET` en .env
- **Velocidad:** Muy rapido
- **Caso de uso:** Monolito donde backend genera y verifica tokens
- **Implementacion:**
```typescript
const token = jwt.sign(payload, process.env.JWT_SECRET, { expiresIn: '7d' });
```

**RS256 (alternativa):**
- **Tipo:** Asymmetric encryption (private key para sign, public key para verify)
- **Uso:** Microservicios donde multiples servicios verifican tokens pero solo 1 los genera
- **Complejidad:** Mayor (manejo de certificados)

**Por que GLIT usa HS256:**
1. Arquitectura monolitica (un solo backend genera y verifica tokens)
2. Simplicidad operacional (no necesitas manejar certificados)
3. Performance superior para monolitos
4. Seguridad adecuada si `JWT_SECRET` se mantiene seguro (256+ bits, en secrets manager)

**Cuando cambiar a RS256:**
- Si GLIT migra a microservicios
- Si otros servicios externos necesitan verificar tokens
- Si quieres rotar keys sin downtime

### Donde esta el codigo de la gamificacion?

**Backend:**
- **Ubicacion:** `/backend/src/modules/gamification/`
- **Archivos principales:**
  - `gamification.routes.ts` - Rutas HTTP
  - `gamification.controller.ts` - Controladores (45 endpoints)
  - Servicios especializados:
    - `coins.service.ts` - Economia ML Coins
    - `ranks.service.ts` - Rangos Maya
    - `achievements.service.ts` - Logros
    - `powerups.service.ts` - Comodines
    - `leaderboard.service.ts` - Rankings
    - `streaks.service.ts` - Rachas diarias
  - Repositorios correspondientes en `*.repository.ts`

**Frontend:**
- **Ubicacion:** `/frontend/src/features/gamification/`
- **Estructura FSD:**
  - `components/` - Componentes React (RankBadge, CoinBalance, LeaderboardTable, etc.)
  - `stores/` - Zustand stores (useGamificationStore)
  - `hooks/` - Custom hooks (useMLCoins, useRankProgress, useAchievements)
  - `types/` - TypeScript types (ranksTypes.ts, achievementsTypes.ts)
  - `api/` - Llamadas API (gamificationApi.ts)

**Base de Datos:**
- **Schema:** `gamification_system`
- **Tablas principales:**
  - `user_stats` - Estadisticas globales (ML Coins, XP, streaks)
  - `user_ranks` - Historial de rangos
  - `ml_coins_transactions` - Transacciones de monedas
  - `achievements` - Definiciones de logros
  - `user_achievements` - Logros desbloqueados
  - `powerups` - Inventario de comodines
  - `leaderboards` - Rankings (materialized views)

**Documentacion:**
- `SISTEMA-GAMIFICACION.md` - Especificacion completa
- `BACKEND-ARCHITECTURE.md` - Endpoints y servicios
- `ESQUEMA-COMPLETO.md` - Tablas y relaciones

---

## Desarrollo

### Como agrego una nueva mecanica educativa?

**Pasos para crear una nueva mecanica (ej: "Memory Card Game"):**

1. **Definir mecanica (Product/Diseno):**
   - Nombre: `memory_card_game`
   - Modulo: Modulo 3 (Comprension Critica)
   - Objetivo pedagogico: Emparejar conceptos cientificos con definiciones
   - Dificultad: Medium
   - Tiempo estimado: 10 minutos

2. **Backend - Definir tipos:**
```typescript
// backend/src/modules/educational/types/exerciseTypes.ts
export type ExerciseType =
  | 'crucigrama_cientifico'
  | 'memory_card_game'  // NUEVO
  | /* otros tipos */;

export interface MemoryCardData {
  cards: Array<{
    id: string;
    content: string;
    pairId: string; // Cartas con mismo pairId son pareja
    type: 'concept' | 'definition';
  }>;
  maxAttempts: number;
  timeLimit?: number;
}
```

3. **Base de datos - Insertar mecanica:**
```sql
-- Agregar a tabla exercise_types
INSERT INTO educational_content.exercise_types (type_name, description, difficulty, module_id)
VALUES ('memory_card_game', 'Juego de memoria para emparejar conceptos', 'medium', 3);

-- Crear ejercicio ejemplo
INSERT INTO educational_content.exercises (
  module_id,
  type,
  title,
  data,
  points_reward
) VALUES (
  3,
  'memory_card_game',
  'Empareja conceptos de radiactividad',
  '{
    "cards": [
      {"id":"1", "content":"Radio", "pairId":"a", "type":"concept"},
      {"id":"2", "content":"Elemento descubierto por Marie Curie", "pairId":"a", "type":"definition"},
      ...
    ],
    "maxAttempts": 20,
    "timeLimit": 300
  }',
  25
);
```

4. **Backend - Agregar validacion:**
```typescript
// backend/src/modules/educational/validation/exerciseValidation.ts
const memoryCardSchema = z.object({
  cards: z.array(z.object({
    id: z.string(),
    content: z.string(),
    pairId: z.string(),
    type: z.enum(['concept', 'definition'])
  })).min(4),
  maxAttempts: z.number().min(1),
  timeLimit: z.number().optional()
});
```

5. **Frontend - Crear componente:**
```typescript
// frontend/src/features/exercises/components/MemoryCardGame.tsx
export const MemoryCardGame: React.FC<ExerciseProps> = ({ exercise, onSubmit }) => {
  const [flipped, setFlipped] = useState<string[]>([]);
  const [matched, setMatched] = useState<string[]>([]);

  // Logica de juego...

  return (
    <div className="grid grid-cols-4 gap-4">
      {exercise.data.cards.map(card => (
        <MemoryCard
          key={card.id}
          card={card}
          isFlipped={flipped.includes(card.id)}
          isMatched={matched.includes(card.pairId)}
          onClick={() => handleCardClick(card)}
        />
      ))}
    </div>
  );
};
```

6. **Frontend - Registrar en router:**
```typescript
// frontend/src/features/exercises/ExerciseRenderer.tsx
const EXERCISE_COMPONENTS = {
  crucigrama_cientifico: CrucigramaExercise,
  memory_card_game: MemoryCardGame, // NUEVO
  // ...
};
```

7. **Testing:**
```typescript
// backend/tests/exercises/memoryCardGame.test.ts
describe('MemoryCardGame Exercise', () => {
  it('should validate correct pairs', async () => {
    const attempt = {
      exerciseId: '123',
      answers: { pairs: ['a-a', 'b-b', 'c-c'] }
    };
    const result = await exerciseService.submit(attempt);
    expect(result.score).toBe(100);
  });
});
```

8. **Documentacion:**
   - Actualizar `MODULOS-EDUCATIVOS.md` con nueva mecanica
   - Agregar screenshot en `/docs/screenshots/memory_card_game.png`

**Tiempo estimado:** 8-12 horas para mecanica completa (backend + frontend + tests + docs)

### Como creo un nuevo endpoint?

**Pasos para crear endpoint `GET /api/gamification/badges/:userId`:**

1. **Definir ruta (Route):**
```typescript
// backend/src/modules/gamification/gamification.routes.ts
import { Router } from 'express';
import { BadgesController } from './badges.controller';
import { authenticate } from '../../middleware/auth';

const router = Router();
const badgesController = new BadgesController();

router.get('/badges/:userId', authenticate, badgesController.getUserBadges);

export default router;
```

2. **Crear controlador (Controller):**
```typescript
// backend/src/modules/gamification/badges.controller.ts
import { Request, Response } from 'express';
import { BadgesService } from './badges.service';

export class BadgesController {
  private badgesService: BadgesService;

  constructor() {
    this.badgesService = new BadgesService();
  }

  getUserBadges = async (req: Request, res: Response): Promise<void> => {
    try {
      const { userId } = req.params;

      // Validar ownership
      if (userId !== req.user.id && !req.user.isAdmin) {
        res.status(403).json({ error: 'Forbidden' });
        return;
      }

      const badges = await this.badgesService.getBadgesByUser(userId);
      res.json({ badges });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  };
}
```

3. **Crear servicio (Service):**
```typescript
// backend/src/modules/gamification/badges.service.ts
import { BadgesRepository } from './badges.repository';
import { Badge } from './types/badgeTypes';

export class BadgesService {
  private repository: BadgesRepository;

  constructor() {
    this.repository = new BadgesRepository();
  }

  async getBadgesByUser(userId: string): Promise<Badge[]> {
    // Logica de negocio
    const badges = await this.repository.findByUserId(userId);

    // Calcular badges proximos a desbloquear
    const nextBadges = await this.repository.findNextBadges(userId);

    return {
      earned: badges,
      next: nextBadges
    };
  }
}
```

4. **Crear repositorio (Repository):**
```typescript
// backend/src/modules/gamification/badges.repository.ts
import { pool } from '../../config/database';
import { Badge } from './types/badgeTypes';

export class BadgesRepository {
  async findByUserId(userId: string): Promise<Badge[]> {
    const result = await pool.query(
      `SELECT b.*, ub.unlocked_at
       FROM gamification_system.badges b
       INNER JOIN gamification_system.user_badges ub ON b.id = ub.badge_id
       WHERE ub.user_id = $1
       ORDER BY ub.unlocked_at DESC`,
      [userId]
    );
    return result.rows;
  }

  async findNextBadges(userId: string): Promise<Badge[]> {
    // Query para badges no desbloqueados pero cercanos
    // ...
  }
}
```

5. **Agregar validacion (Zod):**
```typescript
// backend/src/modules/gamification/validation/badgesValidation.ts
import { z } from 'zod';

export const getBadgesSchema = z.object({
  params: z.object({
    userId: z.string().uuid()
  })
});
```

6. **Testing:**
```typescript
// backend/tests/gamification/badges.test.ts
describe('GET /api/gamification/badges/:userId', () => {
  it('should return user badges', async () => {
    const response = await request(app)
      .get('/api/gamification/badges/user-123')
      .set('Authorization', `Bearer ${validToken}`);

    expect(response.status).toBe(200);
    expect(response.body.badges).toBeInstanceOf(Array);
  });
});
```

**Resultado:** Endpoint funcionando con arquitectura limpia, testeable y mantenible.

### Como agrego un nuevo tipo de ejercicio?

Ver pregunta "Como agrego una nueva mecanica educativa?" - El proceso es identico ya que "tipo de ejercicio" = "mecanica educativa" en el contexto de GLIT.

### Como funciona el sistema de testing?

**Backend (Jest):**

- **Framework:** Jest 29+
- **Coverage minimo:** 80% (configurado en jest.config.js)
- **Tipos de tests:**
  - **Unit tests:** Servicios, repositories, helpers aislados
  - **Integration tests:** Endpoints completos (request → response)
  - **Database tests:** Queries, transactions, RLS policies

**Ejemplo unit test:**
```typescript
// backend/tests/gamification/coins.service.test.ts
describe('CoinsService', () => {
  let service: CoinsService;
  let mockRepository: jest.Mocked<CoinsRepository>;

  beforeEach(() => {
    mockRepository = {
      getBalance: jest.fn(),
      createTransaction: jest.fn()
    } as any;
    service = new CoinsService(mockRepository);
  });

  it('should award coins with rank multiplier', async () => {
    mockRepository.getBalance.mockResolvedValue(100);
    mockRepository.createTransaction.mockResolvedValue({});

    await service.awardCoins('user-123', 20, 'BATAB');

    expect(mockRepository.createTransaction).toHaveBeenCalledWith(
      expect.objectContaining({
        amount: 25, // 20 * 1.25 (BATAB multiplier)
        userId: 'user-123'
      })
    );
  });
});
```

**Frontend (Vitest):**

- **Framework:** Vitest (compatible con Vite)
- **Testing Library:** React Testing Library
- **Coverage minimo:** 80%
- **Tipos de tests:**
  - **Component tests:** Renderizado, interacciones, props
  - **Hook tests:** Custom hooks (useMLCoins, useAchievements)
  - **Store tests:** Zustand stores

**Ejemplo component test:**
```typescript
// frontend/tests/gamification/CoinBalance.test.tsx
import { render, screen } from '@testing-library/react';
import { CoinBalance } from '@/features/gamification/components/CoinBalance';

describe('CoinBalance', () => {
  it('should display coin balance', () => {
    render(<CoinBalance balance={150} />);
    expect(screen.getByText('150 ML')).toBeInTheDocument();
  });

  it('should show multiplier for rank', () => {
    render(<CoinBalance balance={150} rank="BATAB" />);
    expect(screen.getByText('1.25x')).toBeInTheDocument();
  });
});
```

**Comandos:**
```bash
# Backend
cd backend
npm run test              # Run all tests
npm run test:watch        # Watch mode
npm run test:coverage     # Coverage report

# Frontend
cd frontend
npm run test
npm run test:ui          # Vitest UI
npm run test:coverage
```

**CI/CD:** Tests se ejecutan automaticamente en GitHub Actions en cada PR y push a develop/main.

### Puedo usar JavaScript en vez de TypeScript?

**Respuesta:** NO recomendado. El proyecto esta 100% TypeScript.

**Razones:**

1. **Consistencia de codigo:** Todo el proyecto (backend 45K LOC, frontend 85K LOC) esta en TypeScript. Mezclar JavaScript romperia consistencia y dificultaria mantenimiento.

2. **Type safety:** TypeScript previene bugs en tiempo de compilacion (typos, propiedades inexistentes, tipos incorrectos). Especialmente critico en proyecto grande con 11 modulos backend y estructura FSD en frontend.

3. **Shared types:** GLIT usa tipos compartidos entre backend y frontend (User, Exercise, Achievement, etc.). JavaScript no puede aprovechar esto.

4. **Refactoring seguro:** Renombrar propiedades, cambiar interfaces, mover codigo es 10x mas seguro con TypeScript (IDE encuentra todos los usos).

5. **Documentacion implicita:** Types sirven como documentacion (`function awardCoins(userId: string, amount: number, rank: MayaRank)`). JavaScript requiere JSDoc manual.

6. **Tooling superior:** Autocomplete, intellisense, error detection en tiempo real. JavaScript tiene soporte limitado.

**Si absolutamente necesitas JavaScript:**
- Desactiva strict mode en tsconfig.json
- Usa archivos .js con JSDoc comments
- Espera resistencia en code reviews

**Mejor alternativa:** Aprender TypeScript (curva de aprendizaje: 1-2 semanas para JavaScript developers).

### Como debuggeo el backend?

**VSCode Launch Configuration:**

Crear `.vscode/launch.json`:
```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "type": "node",
      "request": "launch",
      "name": "Debug Backend",
      "runtimeArgs": ["-r", "ts-node/register"],
      "args": ["${workspaceFolder}/backend/src/server.ts"],
      "cwd": "${workspaceFolder}/backend",
      "env": {
        "NODE_ENV": "development"
      },
      "console": "integratedTerminal",
      "internalConsoleOptions": "neverOpen",
      "skipFiles": ["<node_internals>/**"]
    },
    {
      "type": "node",
      "request": "attach",
      "name": "Attach to Backend",
      "port": 9229,
      "restart": true,
      "skipFiles": ["<node_internals>/**"]
    }
  ]
}
```

**Uso:**
1. Poner breakpoints en codigo (click en margen izquierdo)
2. Presionar F5 o ir a Run → Start Debugging
3. Backend inicia en modo debug
4. Cuando codigo llega a breakpoint, ejecucion se pausa
5. Inspeccionar variables, call stack, step over/into

**Debug con npm script:**
```bash
# backend/package.json
"scripts": {
  "dev:debug": "NODE_OPTIONS='--inspect' ts-node-dev src/server.ts"
}
```

```bash
npm run dev:debug
# Abrir chrome://inspect en Chrome
# Click "Open dedicated DevTools for Node"
```

**Console debugging (rapido):**
```typescript
console.log('userId:', userId);
console.log('coins before:', balance);
```

**Production debugging:**
- Usar logs estructurados (Winston)
- Ver `COMANDOS-DESARROLLO.md` para comandos de log parsing
- Sentry para error tracking

### Como debuggeo el frontend?

**React DevTools:**

1. **Instalar extension:**
   - Chrome: React Developer Tools
   - Firefox: React Developer Tools

2. **Uso:**
   - Abrir DevTools (F12)
   - Tab "Components" - Ver arbol de componentes, props, state
   - Tab "Profiler" - Analizar re-renders, performance

3. **Inspeccionar componente:**
   - Click en componente en tab Components
   - Ver props, hooks, state actual
   - Editar valores en vivo

**Zustand DevTools:**

```typescript
// stores/useGamificationStore.ts
import { devtools } from 'zustand/middleware';

const useGamificationStore = create(
  devtools(
    (set) => ({
      coins: 0,
      rank: 'NACOM',
      addCoins: (amount) => set((state) => ({ coins: state.coins + amount }))
    }),
    { name: 'GamificationStore' } // Nombre en DevTools
  )
);
```

Instalar Redux DevTools extension → Ver estado Zustand en tiempo real.

**Network debugging:**

1. Abrir DevTools → Tab Network
2. Filtrar por "XHR" o "Fetch"
3. Ver requests a backend:
   - URL, method, headers
   - Request payload
   - Response data, status code
   - Timing (cuanto tardo)

**Console debugging:**
```typescript
console.log('User data:', user);
console.table(exercises); // Tabla bonita
console.error('API call failed:', error);
```

**Breakpoints:**
- Chrome DevTools → Sources tab
- Encontrar archivo TypeScript (webpack://src/...)
- Click en numero de linea para breakpoint
- Reload pagina → ejecucion se pausa

**Performance Profiling:**
- DevTools → Performance tab
- Click Record → Interactuar con app → Stop
- Analizar flamegraph de renders

Ver `TROUBLESHOOTING.md` para problemas comunes de debugging.

### Donde estan los tipos compartidos?

**Backend:**
- **Ubicacion:** `/backend/src/types/` (tipos internos backend)
- **Estructura:**
  - `userTypes.ts` - User, UserProfile, UserRole
  - `exerciseTypes.ts` - Exercise, ExerciseType, ExerciseData
  - `achievementTypes.ts` - Achievement, AchievementCategory
  - `gamificationTypes.ts` - MayaRank, MLCoinsTransaction
  - `commonTypes.ts` - Paginacion, respuestas API

**Frontend:**
- **Ubicacion:** `/frontend/src/shared/types/` (tipos internos frontend)
- **Estructura similar a backend**

**Tipos compartidos (Backend ↔ Frontend):**

**IMPORTANTE:** No hay libreria de tipos compartidos actualmente. Tipos estan duplicados entre backend y frontend, lo que causa riesgo de desincronizacion.

**Solucion recomendada (no implementada):**

Crear paquete `@glit/shared-types`:
```bash
# Estructura propuesta
packages/
└── shared-types/
    ├── package.json
    ├── tsconfig.json
    └── src/
        ├── user.ts
        ├── exercise.ts
        ├── gamification.ts
        └── index.ts
```

```json
// backend/package.json
{
  "dependencies": {
    "@glit/shared-types": "workspace:*"
  }
}
```

**Workaround actual:**
1. Definir tipos en backend como source of truth
2. Copiar manualmente a frontend cuando cambian
3. Usar codegen (opcional): openapi-typescript para generar tipos desde OpenAPI spec

Ver `SHARED-TYPES-LIBRARY.md` para propuesta completa (si existe).

**Estado actual:** Issue conocido, prioridad P2 (Sprint 2-3).

### Como valido datos de entrada?

**Backend:**

**Zod (recomendado para nuevos endpoints):**
```typescript
// backend/src/modules/auth/validation/authValidation.ts
import { z } from 'zod';

export const registerSchema = z.object({
  email: z.string().email(),
  password: z.string().min(8).max(100),
  name: z.string().min(2).max(50),
  role: z.enum(['student', 'teacher', 'admin'])
});

// Uso en controller
app.post('/register', async (req, res) => {
  try {
    const validData = registerSchema.parse(req.body);
    // validData es type-safe
    await authService.register(validData);
    res.json({ success: true });
  } catch (error) {
    if (error instanceof z.ZodError) {
      res.status(400).json({ errors: error.errors });
    }
  }
});
```

**Joi (legacy, algunos endpoints viejos):**
```typescript
import Joi from 'joi';

const loginSchema = Joi.object({
  email: Joi.string().email().required(),
  password: Joi.string().required()
});

const { error, value } = loginSchema.validate(req.body);
if (error) {
  return res.status(400).json({ error: error.details });
}
```

**Frontend:**

**Zod + react-hook-form:**
```typescript
import { useForm } from 'react-hook-form';
import { zodResolver } from '@hookform/resolvers/zod';
import { z } from 'zod';

const loginSchema = z.object({
  email: z.string().email('Email invalido'),
  password: z.string().min(8, 'Minimo 8 caracteres')
});

type LoginForm = z.infer<typeof loginSchema>;

function LoginForm() {
  const { register, handleSubmit, formState: { errors } } = useForm<LoginForm>({
    resolver: zodResolver(loginSchema)
  });

  const onSubmit = (data: LoginForm) => {
    // data es validado y type-safe
    authApi.login(data);
  };

  return (
    <form onSubmit={handleSubmit(onSubmit)}>
      <input {...register('email')} />
      {errors.email && <span>{errors.email.message}</span>}

      <input type="password" {...register('password')} />
      {errors.password && <span>{errors.password.message}</span>}

      <button type="submit">Login</button>
    </form>
  );
}
```

**Validacion doble (recomendado):**
- Backend: Validacion obligatoria (seguridad)
- Frontend: Validacion para UX (feedback inmediato sin esperar response)

### Como manejo errores?

**Backend - Patron centralizado:**

```typescript
// backend/src/middleware/errorHandler.ts
export class AppError extends Error {
  constructor(
    public message: string,
    public statusCode: number,
    public isOperational: boolean = true
  ) {
    super(message);
  }
}

export const errorHandler = (err: Error, req: Request, res: Response, next: NextFunction) => {
  if (err instanceof AppError) {
    return res.status(err.statusCode).json({
      status: 'error',
      message: err.message
    });
  }

  // Errors inesperados
  console.error('CRITICAL ERROR:', err);
  res.status(500).json({
    status: 'error',
    message: 'Internal server error'
  });
};

// Uso en servicios
if (!user) {
  throw new AppError('User not found', 404);
}

if (balance < cost) {
  throw new AppError('Insufficient ML Coins', 400);
}
```

**Frontend - Patron con try/catch:**

```typescript
// features/exercises/hooks/useSubmitExercise.ts
import { toast } from 'sonner';

export const useSubmitExercise = () => {
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const submit = async (exerciseId: string, answers: any) => {
    setLoading(true);
    setError(null);

    try {
      const result = await exercisesApi.submit(exerciseId, answers);
      toast.success('Ejercicio completado!');
      return result;
    } catch (err) {
      const message = err.response?.data?.message || 'Error al enviar ejercicio';
      setError(message);
      toast.error(message);
      throw err;
    } finally {
      setLoading(false);
    }
  };

  return { submit, loading, error };
};
```

**Tipos de errores custom:**
```typescript
export class UnauthorizedError extends AppError {
  constructor(message = 'Unauthorized') {
    super(message, 401);
  }
}

export class NotFoundError extends AppError {
  constructor(resource: string) {
    super(`${resource} not found`, 404);
  }
}

export class ValidationError extends AppError {
  constructor(message: string) {
    super(message, 400);
  }
}
```

### Que convencion de commits usamos?

**Conventional Commits:**

Formato: `<type>(<scope>): <subject>`

**Types permitidos:**
- `feat` - Nueva feature
- `fix` - Bug fix
- `docs` - Cambios en documentacion
- `refactor` - Refactoring (sin cambio funcional)
- `test` - Agregar/modificar tests
- `chore` - Tareas de mantenimiento (deps, configs)
- `perf` - Mejoras de performance
- `style` - Formateo (no afecta codigo)

**Ejemplos:**
```bash
feat(gamification): add badges system
fix(auth): resolve JWT expiration bug
docs(readme): update installation steps
refactor(exercises): extract validation logic to service
test(coins): add tests for multiplier calculation
chore(deps): upgrade React to v19
perf(leaderboard): add Redis caching
```

**Scope:** Modulo afectado (gamification, auth, exercises, frontend, backend, db)

**Subject:**
- Imperativo ("add" no "added")
- Lowercase
- Sin punto final
- Max 72 caracteres

**Breaking changes:**
```bash
feat(api)!: change response format for /exercises endpoint

BREAKING CHANGE: Response now returns {data, meta} instead of flat array
```

**Body y footer (opcional):**
```bash
feat(achievements): implement auto-detection system

- Add achievement_triggers table
- Implement checkAchievements() in service
- Add CRON job for daily checks

Closes #42
```

Ver `CONTRIBUTING.md` para detalles completos.

### Como creo una migracion de BD?

**Creacion manual:**

```bash
# Crear archivo de migracion
cd backend/database/migrations
touch $(date +%Y%m%d%H%M%S)_add_badges_table.sql
```

**Contenido de migracion:**
```sql
-- Migration: 20251027120000_add_badges_table.sql
-- Description: Add badges system tables
-- Author: Dev Team
-- Date: 2025-10-27

-- UP Migration
BEGIN;

CREATE TABLE gamification_system.badges (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name VARCHAR(100) NOT NULL,
  description TEXT,
  icon VARCHAR(255),
  rarity VARCHAR(20) CHECK (rarity IN ('common', 'rare', 'epic', 'legendary')),
  ml_coins_reward INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE gamification_system.user_badges (
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  badge_id UUID REFERENCES gamification_system.badges(id) ON DELETE CASCADE,
  unlocked_at TIMESTAMP DEFAULT NOW(),
  PRIMARY KEY (user_id, badge_id)
);

-- RLS Policies
ALTER TABLE gamification_system.badges ENABLE ROW LEVEL SECURITY;
ALTER TABLE gamification_system.user_badges ENABLE ROW LEVEL SECURITY;

CREATE POLICY user_badges_isolation ON gamification_system.user_badges
  FOR ALL
  USING (user_id = current_setting('app.user_id')::uuid);

-- Indices
CREATE INDEX idx_badges_rarity ON gamification_system.badges(rarity);
CREATE INDEX idx_user_badges_user ON gamification_system.user_badges(user_id);

-- Registrar migracion
INSERT INTO public.migrations (name, executed_at)
VALUES ('20251027120000_add_badges_table', NOW());

COMMIT;
```

**Rollback (DOWN migration):**
```sql
-- Rollback: 20251027120000_add_badges_table_rollback.sql
BEGIN;

DROP TABLE IF EXISTS gamification_system.user_badges;
DROP TABLE IF EXISTS gamification_system.badges;

DELETE FROM public.migrations WHERE name = '20251027120000_add_badges_table';

COMMIT;
```

**Ejecutar migracion:**
```bash
# Development
psql -U glit_user -d glit_platform_dev -f migrations/20251027120000_add_badges_table.sql

# Production (con backup primero!)
pg_dump -U glit_prod_user glit_platform > backup_pre_migration.sql
psql -U glit_prod_user -d glit_platform -f migrations/20251027120000_add_badges_table.sql
```

**Tracking de migraciones:**
```sql
-- Ver migraciones ejecutadas
SELECT * FROM public.migrations ORDER BY executed_at DESC;

-- Verificar si migracion ya ejecutada
SELECT EXISTS(SELECT 1 FROM migrations WHERE name = '20251027120000_add_badges_table');
```

**Mejores practicas:**
- Siempre crear UP y DOWN migration
- Testear en development primero
- Backup antes de ejecutar en production
- Migraciones atomicas (BEGIN/COMMIT)
- Registrar en tabla migrations
- Incluir indices y RLS policies en misma migracion

Ver `DEPLOYMENT-GUIDE.md` seccion Database Deployment para detalles de produccion.

---

## Gamificacion

### Como se ganan ML Coins?

**7 formas principales de ganar ML Coins:**

1. **Completar ejercicio (15 ML base)**
   - Multiplicador de rango aplicado
   - Ejemplo: BATAB (1.25x) → 15 × 1.25 = 18 ML

2. **Score perfecto - 100% (6-12 ML bonus)**
   - Easy: +6 ML
   - Medium: +9 ML
   - Hard: +12 ML
   - Con multiplicador de rango

3. **Primer intento exitoso (+15 ML bonus)**
   - Sin usar hints ni power-ups
   - Con multiplicador de rango
   - Fomenta aprendizaje efectivo

4. **Daily streak (2 × dias)**
   - 7 dias consecutivos = +14 ML
   - 30 dias = +60 ML
   - Con multiplicador de rango
   - Maximo razonable: ~30 dias

5. **Completar modulo completo (+50 ML)**
   - One-time por modulo
   - Con multiplicador de rango
   - 5 modulos × 50 = 250 ML total

6. **Desbloquear achievement (25-200 ML)**
   - Common: +25 ML
   - Rare: +50 ML
   - Epic: +100 ML
   - Legendary: +200 ML
   - Con multiplicador de rango

7. **Daily login (+10 ML)**
   - Una vez al dia
   - SIN multiplicador de rango
   - Recompensa por actividad constante

**Bonuses adicionales:**
- **Promocion de rango:** 50-150 ML (segun rango alcanzado, sin multiplicador)
- **Misiones diarias:** 50-200 ML (predefinido en template, sin multiplicador)
- **Misiones semanales:** 300-500 ML (predefinido, sin multiplicador)

**Ejemplo de calculo completo:**
```
Estudiante: HOLCATTE (1.5x multiplier)
Accion: Completa ejercicio hard, score 100%, primer intento, dia 10 de streak

Base ejercicio:     15 ML
Perfect (hard):    +12 ML
Primer intento:    +15 ML
Streak (2 × 10):   +20 ML
───────────────────────
Subtotal:           62 ML
Multiplicador:      × 1.5
═══════════════════════
TOTAL:              93 ML
```

### Como se gastan ML Coins?

**3 formas de gastar ML Coins:**

1. **Power-up "Pistas" (20 ML)**
   - Revela 1 hint del ejercicio actual
   - Maximo 3 hints por ejercicio
   - Penalizacion: -10 puntos por hint usado
   - Sin limite de compra

2. **Power-up "Vision Lectora" (30 ML)**
   - Resalta keywords importantes en texto del ejercicio
   - Duracion: 60 segundos
   - Penalizacion: -5 puntos
   - 1 uso por ejercicio
   - Sin limite de compra

3. **Power-up "Segunda Oportunidad" (40 ML)**
   - Permite reintentar ejercicio sin penalizacion en score
   - No afecta puntaje final
   - 1 uso por ejercicio
   - Sin limite de compra

**Sistema de shop (v1.1 planeado):**
- Temas custom para interfaz (100-300 ML)
- Avatares especiales (50-150 ML)
- Emotes para chat de classroom (25-75 ML)
- Banners de perfil (100-200 ML)

**No se puede comprar (diseño intencional):**
- XP directamente (solo ganando con ejercicios)
- Rangos directos (solo por progreso)
- Achievements (solo desbloqueando)
- Puntos de score (solo jugando bien)

**Balance filosofico:**
ML Coins son para ayudas y personalizacion, NO para "pay to win" academico.

### Que son los multiplicadores de rango?

**Multiplicadores por rango Maya:**

Los multiplicadores aumentan las ML Coins ganadas en CIERTAS acciones (no todas):

| Rango | Multiplicador | ML Coins ganadas con multiplier |
|-------|---------------|--------------------------------|
| MERCENARIO | 1.0x | Base sin bonus (rango inicial) |
| HOLCATTE | 1.25x | +25% |
| GUERRERO | 1.5x | +50% |
| BATAB | 1.75x | +75% |
| NACOM | 2.0x | +100% (doble - rango máximo) |

**Acciones CON multiplicador:**
- Completar ejercicio (15 ML base)
- Perfect score bonus (6-12 ML)
- Primer intento bonus (15 ML)
- Daily streak (2 × dias)
- Completar modulo (50 ML)
- Achievements (25-200 ML)

**Acciones SIN multiplicador:**
- Daily login (10 ML fijo)
- Promocion de rango (50-150 ML fijo)
- Misiones diarias/semanales (definido en template)

**Razon del diseño:**

Multiplicadores recompensan PROGRESO y ESFUERZO (hacer ejercicios bien, mantener streaks, desbloquear achievements). NO recompensan simplemente "existir" (login diario) ni eventos one-time (promociones).

Esto incentiva a estudiantes avanzados a seguir activos, ya que ganan mas coins por las mismas acciones que principiantes.

### Como subo de rango?

**Sistema de promocion:**

**Criterios (ambos requeridos):**
1. **Modulos completados** (80% del peso)
2. **Average score ≥70%** (20% del peso)

**Umbrales por rango:**

| Rango Actual | Rango Siguiente | Modulos Requeridos | Score Minimo |
|--------------|-----------------|-------------------|--------------|
| (Nuevo) | NACOM | 1 | 70% |
| NACOM | BATAB | 2 | 70% |
| BATAB | HOLCATTE | 3 | 70% |
| HOLCATTE | GUERRERO | 4 | 70% |
| GUERRERO | MERCENARIO | 5 | 70% |

**Calculo de progreso:**
```
progress = (modulesCompleted / modulesRequired) × 0.8 + (averageScore / 70) × 0.2

Promocion ocurre cuando: progress >= 1.0
```

**Ejemplo:**
```
Estudiante en NACOM, necesita llegar a BATAB

Requisito: 2 modulos, score ≥70%
Estado actual:
- 2 modulos completados ✓
- Average score: 85%

Calculo:
progress = (2 / 2) × 0.8 + (85 / 70) × 0.2
         = 1.0 × 0.8 + 1.21 × 0.2
         = 0.8 + 0.24
         = 1.04 ≥ 1.0 ✓

→ PROMOCION AUTOMATICA A BATAB
```

**Proceso automatico:**
1. Usuario completa ejercicio → modulo se marca completo si termina todos los ejercicios
2. Backend ejecuta `ranks.autoCheckPromotion(userId)` (trigger automatico)
3. Si cumple requisitos:
   - Crea registro en `user_ranks` con nuevo rango
   - Otorga ML Coins bonus (BATAB = 75 ML)
   - Actualiza `user_stats.current_rank`
   - Envia notificacion frontend via WebSocket
   - Muestra modal "Rank Up!" con animacion

**No se puede:**
- Comprar rangos con ML Coins
- Saltar rangos
- Bajar de rango (permanente)
- Resetear progreso de rango

### Cuantos tipos de logros hay?

**7 categorias de achievements:**

1. **Progress (Progreso)**
   - Logros acumulativos por actividad
   - Ejemplos:
     - "Primer Ejercicio" (completa 1 ejercicio)
     - "Maratonista" (completa 50 ejercicios)
     - "Millonario ML" (gana 1000 ML Coins totales)
   - Rareza tipica: Common/Rare

2. **Streak (Rachas)**
   - Dias consecutivos de actividad
   - Ejemplos:
     - "Semana Completa" (7 dias consecutivos)
     - "Mes Dedicado" (30 dias consecutivos)
     - "Ano Imparable" (365 dias consecutivos)
   - Rareza tipica: Rare/Epic

3. **Completion (Completitud)**
   - Finalizar modulos, secciones, sets
   - Ejemplos:
     - "Maestro Modulo 1" (completa Modulo 1 con 90%+)
     - "Graduado GLIT" (completa todos los modulos)
     - "Coleccionista" (completa todos los tipos de ejercicio)
   - Rareza tipica: Common/Legendary

4. **Mastery (Maestria)**
   - Perfeccion y dominio
   - Ejemplos:
     - "Perfeccionista" (5 scores 100% seguidos)
     - "Mente Brillante" (completa modulo sin errores)
     - "Velocista" (completa ejercicio en tiempo record)
   - Rareza tipica: Epic

5. **Exploration (Exploracion)**
   - Descubrimiento de contenido
   - Ejemplos:
     - "Curioso" (prueba 10 tipos de ejercicios diferentes)
     - "Explorador" (visita todas las secciones de Marie Curie)
   - Rareza tipica: Rare

6. **Social (Social)**
   - Interacciones sociales
   - Ejemplos:
     - "Miembro Activo" (unete a un classroom)
     - "Lider" (crea un team)
     - "Popular" (10 amigos agregados)
   - Rareza tipica: Common

7. **Special (Especiales)**
   - Eventos, easter eggs, aniversarios
   - Ejemplos:
     - "Fundador" (registro en primer mes)
     - "Aniversario 1 Ano" (activo en aniversario)
     - "Descubridor de Secretos" (encuentra easter egg)
   - Rareza tipica: Legendary

**4 niveles de rareza:**

| Rareza | ML Coins | XP | Frecuencia | Color |
|--------|----------|-----|-----------|-------|
| **Common** | 25 | 50 | ~30% | Gris |
| **Rare** | 50 | 100 | ~40% | Azul |
| **Epic** | 100 | 250 | ~20% | Purpura |
| **Legendary** | 200 | 500 | ~10% | Dorado |

**Total planeado:** 50+ achievements diferentes

**Estado actual:** Solo 2 achievements funcionan (auto-detection roto). Ver seccion Desarrollo para bug critico.

### Como funcionan los leaderboards?

**5 tipos de leaderboards:**

1. **Global Leaderboard**
   - Ranking de TODOS los usuarios de la plataforma
   - Ordenado por: Total XP
   - Top 100 visible
   - Actualizacion: Cada 5 minutos (materialized view refresh)

2. **Semanal (Weekly)**
   - XP ganado en ultimos 7 dias
   - Reset cada Lunes 00:00
   - Premios semanales (badges, ML Coins)
   - Top 50 visible

3. **Diario (Daily)**
   - XP ganado hoy
   - Reset cada dia 00:00
   - Motivacion corto plazo
   - Top 25 visible

4. **Amigos (Friends)**
   - Solo amigos del usuario (social graph)
   - Ordenado por total XP
   - Fomenta competencia amistosa
   - Todos los amigos visibles

5. **Salon de Clases (Classroom)**
   - Solo miembros del classroom
   - Ordenado por total XP o XP semanal (configurable)
   - Profesor puede ver ranking completo
   - Estudiantes ven top 20 + su posicion

**Estructura de datos:**

```typescript
interface LeaderboardEntry {
  rank: number;           // Posicion (1, 2, 3...)
  userId: string;
  userName: string;
  avatar?: string;
  xp: number;             // XP total o periodo
  mayaRank: MayaRank;     // NACOM, BATAB, etc.
  badge?: string;         // Badge del top (gold, silver, bronze)
  isCurrentUser: boolean; // Highlight para usuario actual
}
```

**Optimizaciones:**

1. **Materialized Views:** Leaderboards pre-calculados en DB
```sql
CREATE MATERIALIZED VIEW gamification_system.leaderboard_global AS
SELECT
  user_id,
  ROW_NUMBER() OVER (ORDER BY total_xp DESC) as rank,
  total_xp,
  current_rank
FROM gamification_system.user_stats
ORDER BY total_xp DESC
LIMIT 100;
```

2. **Redis Cache (planeado):** Cache de 5 minutos para leaderboards
3. **Paginacion:** Solo cargar top 50-100, resto on-demand
4. **Real-time updates:** WebSocket notifica cambios de ranking

**Problemas conocidos:**
- Leaderboards tardan >2 segundos en production (ver TROUBLESHOOTING-ADVANCED.md)
- Materialized views no se refrescan automaticamente (CRON job faltante)

### Que son las misiones?

**Misiones** son objetivos temporales con recompensas que incentivan actividades especificas.

**3 tipos de misiones:**

1. **Misiones Diarias (Daily Quests)**
   - Disponibles 24 horas
   - Reset cada dia 00:00
   - Dificultad: Facil/Media
   - Ejemplos:
     - "Completa 3 ejercicios hoy" (50 ML)
     - "Gana 100 XP hoy" (75 ML)
     - "Usa un power-up" (25 ML)
   - Cantidad: 3 misiones por dia

2. **Misiones Semanales (Weekly Quests)**
   - Disponibles 7 dias
   - Reset cada Lunes 00:00
   - Dificultad: Media/Alta
   - Ejemplos:
     - "Completa 20 ejercicios esta semana" (300 ML)
     - "Alcanza top 10 en leaderboard semanal" (500 ML)
     - "Completa un modulo completo" (400 ML)
   - Cantidad: 5 misiones por semana

3. **Misiones Especiales (Special Events)**
   - Eventos temporales (aniversarios, celebraciones)
   - Duracion variable (3-14 dias)
   - Dificultad: Variable
   - Recompensas unicas (badges exclusivos, ML Coins premium)
   - Ejemplos:
     - "Evento Marie Curie: Completa 10 ejercicios sobre radiactividad"
     - "Aniversario GLIT: Invita 5 amigos"

**Sistema de progreso:**

```typescript
interface Mission {
  id: string;
  type: 'daily' | 'weekly' | 'special';
  title: string;
  description: string;
  target: number;          // Objetivo (ej: 3 ejercicios)
  progress: number;        // Progreso actual (ej: 1/3)
  reward: {
    mlCoins: number;
    xp?: number;
    badge?: string;
  };
  expiresAt: Date;
  isCompleted: boolean;
}
```

**Auto-tracking:**

Misiones se trackean automaticamente via triggers:
- `onExerciseComplete` → actualiza "Completa X ejercicios"
- `onXPGain` → actualiza "Gana X XP"
- `onPowerupUse` → actualiza "Usa power-up"

**Recompensas:**

Al completar mision:
- ML Coins depositados automaticamente
- XP sumado (si aplica)
- Badge agregado a coleccion (si aplica)
- Notificacion in-app + email opcional

**Estado:** 90% implementado. Falta auto-progress tracking para algunas misiones (P2).

### Puedo resetear mis estadisticas?

**Respuesta corta:** NO en MVP actual.

**Razon:**

Sistema educativo requiere persistencia de progreso para:
1. Tracking pedagogico (profesores monitoreando estudiantes)
2. Integridad de leaderboards
3. Auditoria de achievements
4. Analytics de aprendizaje

**Que NO se puede resetear:**
- XP total
- Rangos Maya alcanzados
- Achievements desbloqueados
- Historial de intentos de ejercicios
- Estadisticas de classroom

**Que SI se resetea automaticamente:**
- Daily streak (si faltas >24h)
- Leaderboards semanales/diarios (cada periodo)
- Misiones diarias/semanales (cada periodo)

**Feature futura (v1.2 planeada):**

"Soft reset" para estudiantes que quieren reintentar modulos:
- Permite re-hacer ejercicios sin afectar historico
- Stats "current semester" vs "all time"
- Profesores pueden resetear progreso de classroom (nuevo ciclo escolar)

**Workaround actual (solo admin):**

Contactar administrador para:
- Eliminar usuario y re-crear (pierde TODO)
- Ajuste manual de stats especificas (casos excepcionales)

**Politica de datos:**

Segun GDPR/privacidad, usuario puede solicitar:
- **Exportacion de datos:** JSON con todo su progreso
- **Eliminacion de cuenta:** Borra TODOS los datos permanentemente

Ver configuracion de usuario → Privacidad → "Exportar/Eliminar datos"

---

## Base de Datos

### Cuantos schemas tiene la BD?

**Total: 12 schemas (9 custom + 3 de Supabase)**

**9 Schemas custom de GLIT:**

1. **auth** - Autenticacion y usuarios
   - users, user_profiles, sessions, password_resets

2. **educational_content** - Contenido educativo
   - modules, exercises, marie_curie_content, exercise_types

3. **educational_interactions** - Interacciones de aprendizaje
   - attempts, learning_sessions, user_progress, hints_used

4. **gamification_system** - Sistema de gamificacion
   - user_stats, user_ranks, ml_coins_transactions, achievements, powerups, leaderboards

5. **social_features** - Features sociales
   - schools, classrooms, teams, competitions, friendships, events

6. **content_management** - Gestion de contenido
   - media_files, file_categories, content_metadata

7. **system_config** - Configuracion del sistema
   - feature_flags, system_settings, tenant_config

8. **notifications** - Sistema de notificaciones
   - notifications, notification_preferences, notification_templates

9. **analytics** - Analytics y metricas
   - user_analytics, exercise_analytics, engagement_metrics

**3 Schemas de Supabase (si se usa):**

10. **public** - Schema default PostgreSQL
    - migrations (tracking de migraciones)
    - Tablas genericas

11. **storage** - File storage de Supabase
12. **auth** (Supabase) - Sistema auth de Supabase (si no usas custom)

**Organizacion por dominio:**

Separacion de schemas facilita:
- **RLS policies:** Aplicar seguridad por schema
- **Backup selectivo:** Backup de educational_content separado de analytics
- **Multi-tenancy:** Cada tenant puede tener schemas separados
- **Migraciones:** Migrar schemas independientemente
- **Permisos:** Usuarios read-only en analytics, full en su schema

**Tamaño aprox (production estimado):**
```
educational_content:    ~500 MB (ejercicios, contenido)
educational_interactions: ~2 GB (intentos, sesiones)
gamification_system:    ~300 MB (stats, transacciones)
social_features:        ~100 MB (classrooms, teams)
analytics:              ~1 GB (metricas agregadas)
```

### Cuantas tablas?

**Respuesta oficial consolidada: 44 tablas operacionales**

**Discrepancia en documentacion (42 vs 43 vs 44):**
- Diferencia debido a tablas social_features faltantes en desarrollo (ISSUE-P0-001)
- 44 es el numero correcto de tablas definidas en DDL completo
- Algunas instancias de desarrollo tienen 42-43 (social_features incompleto)

**Distribucion por schema:**

```
auth (5):
├── users
├── user_profiles
├── sessions
├── refresh_tokens
└── password_resets

educational_content (6):
├── modules
├── exercises
├── exercise_types
├── marie_curie_content
├── content_sections
└── difficulty_levels

educational_interactions (5):
├── attempts
├── learning_sessions
├── user_progress
├── hints_used
└── powerups_used

gamification_system (8):
├── user_stats
├── user_ranks
├── rank_definitions
├── ml_coins_transactions
├── achievements
├── user_achievements
├── powerups
└── leaderboards (materialized view)

social_features (6):
├── schools
├── classrooms
├── classroom_members
├── teams
├── competitions
└── events

content_management (4):
├── media_files
├── file_uploads
├── content_categories
└── content_tags

system_config (3):
├── feature_flags
├── system_settings
└── tenant_config

notifications (3):
├── notifications
├── notification_preferences
└── notification_templates

analytics (4):
├── user_analytics
├── exercise_analytics
├── daily_metrics
└── engagement_stats
```

**Total: 44 tablas**

**Adicionalmente:**
- 5+ materialized views (leaderboards, analytics aggregations)
- 30 triggers
- 159+ RLS policies
- 208-279 indices (discrepancia en docs, verificar con `SELECT COUNT(*) FROM pg_indexes`)

### Por que tantos schemas separados?

**6 razones principales:**

1. **Organizacion logica**
   - Codigo backend tiene 11 modulos → BD tiene 9 schemas
   - Encontrar tablas es facil: "Quiero ver achievements? → Schema gamification_system"
   - Evita "sopa de tablas" con 44 tablas en un solo schema

2. **Row Level Security (RLS) granular**
   - Politicas RLS se aplican por schema
   - `gamification_system.*` tiene RLS estricto (solo tus stats)
   - `educational_content.*` tiene RLS de lectura publica (todos ven ejercicios)
   - `analytics.*` solo admin puede leer
   - Mas facil auditar seguridad schema por schema

3. **Multi-tenancy**
   - Escuelas pueden tener schemas dedicados: `school_123_data`
   - Isolacion completa de datos entre tenants
   - Migrations independientes por tenant
   - Backup/restore por tenant

4. **Permisos granulares (DB roles)**
```sql
-- Profesor solo lee analytics, no modifica
GRANT SELECT ON SCHEMA analytics TO teacher_role;

-- Estudiante full access a educational_interactions
GRANT ALL ON SCHEMA educational_interactions TO student_role;

-- Admin read-only en produccion
GRANT SELECT ON ALL TABLES IN SCHEMA gamification_system TO admin_readonly;
```

5. **Backup/Restore selectivo**
```bash
# Backup solo contenido educativo (500 MB) en vez de todo (5 GB)
pg_dump -n educational_content -U postgres glit_platform > content_backup.sql

# Restore solo gamification si hubo corrupcion
pg_restore -n gamification_system backup.dump
```

6. **Performance y maintenance**
   - `VACUUM` y `ANALYZE` por schema
   - Indices se organizan por schema (evita colisiones de nombres)
   - Queries mas rapidos con fully qualified names (`SELECT * FROM gamification_system.user_stats`)

**Trade-offs:**
- Mas complejidad inicial (definir 9 schemas vs 1)
- Joins cross-schema son posibles pero menos optimizados
- Migrations requieren ejecutarse en orden correcto de dependencias

Para proyecto pequeno (5-10 tablas): 1 schema suficiente.
Para GLIT (44 tablas, multiple roles, multi-tenancy): schemas separados son esenciales.

### Como funciona el multi-tenancy?

**Implementacion: Row Level Security (RLS) + tenant_id**

GLIT usa multi-tenancy a nivel de **fila** (row-level), no schema-level.

**Concepto:**

Cada usuario/escuela pertenece a un **tenant** (inquilino). Usuarios de un tenant NO pueden ver datos de otros tenants.

**Campo clave: `tenant_id`**

```sql
-- user_profiles tiene tenant_id
CREATE TABLE auth.user_profiles (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id),
  tenant_id UUID REFERENCES system_config.tenants(id), -- KEY!
  name VARCHAR(100),
  role VARCHAR(20)
);

-- Tabla de tenants
CREATE TABLE system_config.tenants (
  id UUID PRIMARY KEY,
  name VARCHAR(100), -- "Escuela Primaria Benito Juarez"
  subdomain VARCHAR(50), -- "benito-juarez" → benito-juarez.glit.com
  settings JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);
```

**RLS Policy con tenant_id:**

```sql
-- Policy: Usuario solo ve perfiles de su tenant
CREATE POLICY tenant_isolation ON auth.user_profiles
  FOR ALL
  USING (
    tenant_id = (
      SELECT tenant_id
      FROM auth.user_profiles
      WHERE user_id = current_setting('app.user_id')::uuid
    )
  );

ALTER TABLE auth.user_profiles ENABLE ROW LEVEL SECURITY;
```

**Flujo de request:**

1. Usuario de tenant "Escuela A" hace login
2. Backend setea session variables:
```typescript
await client.query('SET LOCAL app.user_id = $1', [userId]);
await client.query('SET LOCAL app.tenant_id = $1', [tenantId]);
```

3. Usuario query `SELECT * FROM user_profiles`:
```sql
-- PostgreSQL automaticamente filtra por tenant_id
SELECT * FROM user_profiles
WHERE tenant_id = current_setting('app.tenant_id')::uuid;
```

4. Usuario de "Escuela A" NO puede ver datos de "Escuela B"

**Tablas multi-tenant vs globales:**

**Multi-tenant (tienen tenant_id):**
- `auth.user_profiles` ✓
- `educational_interactions.attempts` ✓
- `gamification_system.user_stats` ✓
- `social_features.classrooms` ✓

**Globales (compartidas entre todos):**
- `educational_content.exercises` ✗ (mismo catalogo para todos)
- `educational_content.modules` ✗
- `gamification_system.achievements` ✗ (definiciones globales)

**Beneficios:**

1. **Isolacion de datos:** Escuela A no ve estudiantes de Escuela B
2. **Single database:** No necesitas BD separada por tenant (simplicidad operacional)
3. **Sharing de contenido:** Ejercicios y modulos compartidos, pero progreso aislado
4. **Escalabilidad:** Agregar tenant = insertar fila en `tenants`, no crear nueva BD

**Limitaciones:**

- Todos los tenants en misma BD (si uno causa load, afecta a otros)
- Queries mas complejos (siempre filtrar por tenant_id)
- Riesgo de "data leakage" si RLS mal configurada

**Alternativa (no usada en GLIT):** Schema-per-tenant
```
school_a.user_profiles
school_b.user_profiles
```
Mas isolacion pero mucho mas complejo (44 tablas × 100 schools = 4400 tablas).

### Que son los triggers en la BD?

**Triggers** son funciones que se ejecutan automaticamente ANTES o DESPUES de eventos en tablas (INSERT, UPDATE, DELETE).

**GLIT tiene 30 triggers** para automatizar tareas criticas.

**Ejemplos de triggers en GLIT:**

1. **Auto-update de ML Coins balance:**
```sql
-- Trigger: Actualizar user_stats.ml_coins cuando hay nueva transaccion
CREATE OR REPLACE FUNCTION update_ml_coins_balance()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE gamification_system.user_stats
  SET ml_coins = ml_coins + NEW.amount,
      ml_coins_earned_total = ml_coins_earned_total + GREATEST(NEW.amount, 0),
      ml_coins_spent_total = ml_coins_spent_total + GREATEST(-NEW.amount, 0)
  WHERE user_id = NEW.user_id;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_ml_coins_balance
AFTER INSERT ON gamification_system.ml_coins_transactions
FOR EACH ROW
EXECUTE FUNCTION update_ml_coins_balance();
```

**Resultado:** Cuando insertas transaccion de +50 ML, `user_stats.ml_coins` se actualiza automaticamente.

2. **Auto-check de rank promotion:**
```sql
-- Trigger: Verificar promocion de rango al completar modulo
CREATE OR REPLACE FUNCTION check_rank_promotion()
RETURNS TRIGGER AS $$
DECLARE
  current_rank INTEGER;
  modules_completed INTEGER;
  avg_score DECIMAL;
BEGIN
  SELECT current_rank_id INTO current_rank
  FROM gamification_system.user_stats
  WHERE user_id = NEW.user_id;

  SELECT COUNT(*), AVG(score) INTO modules_completed, avg_score
  FROM educational_interactions.user_progress
  WHERE user_id = NEW.user_id AND status = 'completed';

  -- Logica de promocion...
  IF modules_completed >= next_rank_threshold AND avg_score >= 70 THEN
    -- Promover rango
    INSERT INTO gamification_system.user_ranks (user_id, rank_id)
    VALUES (NEW.user_id, current_rank + 1);
  END IF;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

3. **Auditoria automatica:**
```sql
-- Trigger: Log de cambios en tabla critica
CREATE TRIGGER audit_user_profile_changes
AFTER UPDATE ON auth.user_profiles
FOR EACH ROW
EXECUTE FUNCTION log_audit_trail();
-- Guarda OLD values y NEW values en tabla audit_log
```

4. **Validaciones complejas:**
```sql
-- Trigger: Prevenir ML Coins negativos
CREATE OR REPLACE FUNCTION prevent_negative_coins()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.amount < 0 THEN
    DECLARE
      current_balance INTEGER;
    BEGIN
      SELECT ml_coins INTO current_balance
      FROM gamification_system.user_stats
      WHERE user_id = NEW.user_id;

      IF current_balance + NEW.amount < 0 THEN
        RAISE EXCEPTION 'Insufficient ML Coins balance';
      END IF;
    END;
  END IF;

  RETURN NEW;
END;
$$ LANGUAGE plpgsql;
```

**Categorias de triggers en GLIT:**

- **Gamificacion (12 triggers):** Coins, XP, ranks, achievements
- **Auditoria (8 triggers):** Log de cambios en tablas sensibles
- **Validacion (5 triggers):** Constraints complejos
- **Denormalizacion (4 triggers):** Actualizar stats pre-calculados
- **Notificaciones (2 triggers):** Disparar notificaciones in-app

**Beneficios:**

1. **Consistencia:** Balance de coins SIEMPRE correcto (no depende de logica backend)
2. **Performance:** Calculos en DB (mas rapido que backend → query → backend)
3. **Atomicidad:** Trigger ejecuta en misma transaccion (ACID garantizado)
4. **DRY:** Logica de auditoria en 1 lugar (trigger), no en 50 endpoints

**Cuidado:**

- Triggers complejos pueden hacer queries lentos (overhead)
- Debugging es mas dificil (logica "invisible" en BD)
- Triggers recursivos pueden causar infinite loops

Ver DDL completo en `/backend/database/01_ddl/05_triggers.sql`

### Como hago backup de la BD?

Ver `DEPLOYMENT-GUIDE.md` → seccion "Database Deployment" → "Backup Strategy"

**Comandos rapidos:**

```bash
# Backup completo (manual)
pg_dump -U glit_prod_user -h db-host glit_platform > backup_$(date +%Y%m%d_%H%M%S).sql

# Backup con compresion
pg_dump -U glit_prod_user -h db-host glit_platform | gzip > backup.sql.gz

# Backup custom format (mas rapido para restore)
pg_dump -U glit_prod_user -Fc glit_platform > backup.dump

# Restore
psql -U glit_prod_user -d glit_platform < backup.sql
# O con custom format:
pg_restore -U glit_prod_user -d glit_platform backup.dump
```

**Backups automaticos (recomendado):**

CRON job diario:
```bash
# /etc/cron.d/glit-backup
0 2 * * * postgres /usr/local/bin/backup-glit.sh
```

**Estrategia 3-2-1:**
- 3 copias (original + 2 backups)
- 2 medios diferentes (disco + S3)
- 1 offsite (AWS S3 en region diferente)

**Retention:**
- Daily backups: 7 dias
- Weekly backups: 4 semanas
- Monthly backups: 12 meses

### Como conecto a la BD de desarrollo?

**Credenciales development (ejemplo):**

```bash
# .env.development
DB_HOST=localhost
DB_PORT=5432
DB_NAME=glit_platform_dev
DB_USER=glit_user
DB_PASSWORD=dev_password_local
```

**Conexion con psql:**

```bash
# Opcion 1: Command line
psql -U glit_user -d glit_platform_dev -h localhost

# Opcion 2: Connection string
psql postgresql://glit_user:dev_password_local@localhost:5432/glit_platform_dev

# Si hay error de auth, editar pg_hba.conf:
sudo nano /etc/postgresql/16/main/pg_hba.conf
# Cambiar:
# local   all   all   peer
# A:
# local   all   all   md5
sudo systemctl restart postgresql
```

**Conexion con GUI (pgAdmin/DBeaver):**

```
Host: localhost
Port: 5432
Database: glit_platform_dev
Username: glit_user
Password: dev_password_local
SSL: Disable (development only)
```

**Conexion desde backend (Node.js):**

```typescript
// backend/src/config/database.ts
import { Pool } from 'pg';

export const pool = new Pool({
  host: process.env.DB_HOST || 'localhost',
  port: parseInt(process.env.DB_PORT || '5432'),
  database: process.env.DB_NAME || 'glit_platform_dev',
  user: process.env.DB_USER || 'glit_user',
  password: process.env.DB_PASSWORD,
  max: 10, // Development pool
  ssl: false
});

// Test connection
pool.query('SELECT NOW()', (err, res) => {
  if (err) {
    console.error('DB connection failed:', err);
  } else {
    console.log('DB connected:', res.rows[0].now);
  }
});
```

**Troubleshooting:**

Ver `TROUBLESHOOTING.md` → "Database connection failed"

### Puedo usar un ORM como Prisma?

**Respuesta:** No actualmente. GLIT usa pg driver directo.

**Razones para NO usar Prisma en GLIT:**

1. **Row Level Security (RLS)**
   - GLIT depende de RLS nativo de PostgreSQL (159+ policies)
   - RLS requiere session variables: `SET LOCAL app.user_id = '...'`
   - Prisma NO soporta session variables nativamente
   - Workaround complicado: raw queries para session vars + Prisma queries

2. **Control fino de transacciones**
   - ML Coins system necesita transacciones complejas con locks:
```sql
BEGIN;
SELECT ml_coins FROM user_stats WHERE user_id = $1 FOR UPDATE; -- Lock row
-- Calcular, validar...
UPDATE user_stats SET ml_coins = ...;
INSERT INTO ml_coins_transactions ...;
COMMIT;
```
   - Prisma tiene transacciones pero menos control sobre locking

3. **Triggers y stored procedures**
   - GLIT usa 30 triggers que manipulan datos automaticamente
   - Prisma genera schema desde codigo (code-first) → conflicts con triggers
   - Database-first approach de GLIT (DDL es source of truth) no es ideal para Prisma

4. **Performance para queries complejos**
   - Leaderboards, analytics, aggregations requieren queries SQL optimizados
   - Prisma genera SQL que puede ser suboptimo
   - Queries raw en Prisma pierden type-safety (principal beneficio de Prisma)

5. **Curva de aprendizaje del equipo**
   - Equipo ya domina SQL y pg driver
   - Migrar a Prisma requiere re-escribir 30+ repositories
   - Riesgo de bugs en migracion

**Prisma seria bueno si:**
- No usaras RLS (permisos en application layer)
- Queries simples (CRUD basico)
- Proyecto nuevo desde cero
- Equipo prefiere abstracciones vs SQL raw

**Alternativas consideradas:**

- **TypeORM:** Soporta session variables, pero menos type-safe que Prisma
- **Kysely:** Query builder type-safe, mas cercano a SQL, mejor para GLIT
- **Slonik:** Type-safe PostgreSQL client, mas control que Prisma

**Conclusion:** Para GLIT, pg driver + SQL raw + tipos TypeScript manuales es la mejor opcion dado RLS, triggers, y complejidad de queries.

---

## Deployment

### Donde se hostea produccion?

La documentacion GAMILIT no especifica un proveedor de hosting concreto (AWS, Google Cloud, Azure, DigitalOcean, etc.).

**Opciones recomendadas segun DEPLOYMENT-GUIDE.md:**

**Backend:**
- VPS/Cloud (Ubuntu 22.04 LTS)
- PM2 cluster mode (4 instances)
- Nginx reverse proxy
- HTTPS con Let's Encrypt

**Frontend:**
- Static hosting (Netlify, Vercel, Cloudflare Pages)
- O Nginx sirviendo build estatico

**Base de datos:**
- PostgreSQL 16 (self-hosted o managed)
- Opciones managed: AWS RDS, DigitalOcean Managed DB, Supabase

**Configuracion ejemplo (DigitalOcean):**
```
- Backend: Droplet 4 GB RAM, 2 vCPUs ($24/mes)
- DB: Managed PostgreSQL 2 GB RAM ($30/mes)
- Frontend: Cloudflare Pages (gratis para static)
Total: ~$55/mes
```

Consultar con equipo de DevOps/Infraestructura para detalles de produccion actual.

### Como deploya el backend?

**Proceso con PM2 + Nginx:**

1. **Build TypeScript:**
```bash
cd backend
npm run build  # Compila src/ → dist/
```

2. **PM2 ecosystem config:**
```javascript
// ecosystem.config.js
module.exports = {
  apps: [{
    name: 'glit-backend',
    script: './dist/server.js',
    instances: 4,  // Cluster mode (4 CPU cores)
    exec_mode: 'cluster',
    env_production: {
      NODE_ENV: 'production',
      PORT: 3001
    },
    error_file: '/var/log/glit/error.log',
    out_file: '/var/log/glit/out.log',
    max_memory_restart: '500M'
  }]
};
```

3. **Deploy con PM2:**
```bash
pm2 start ecosystem.config.js --env production
pm2 save          # Guarda proceso list
pm2 startup       # Auto-start en boot
```

4. **Nginx reverse proxy:**
```nginx
# /etc/nginx/sites-available/glit-api
server {
  listen 80;
  server_name api.gamilit.com;

  location / {
    proxy_pass http://localhost:3001;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection 'upgrade';
    proxy_set_header Host $host;
    proxy_cache_bypass $http_upgrade;
  }
}
```

5. **SSL con Certbot:**
```bash
sudo certbot --nginx -d api.gamilit.com
```

**Actualizaciones:**
```bash
git pull origin main
npm install  # Si hay nuevas deps
npm run build
pm2 reload glit-backend  # Zero-downtime reload
```

Ver `DEPLOYMENT-GUIDE.md` seccion "Backend Deployment" para detalles completos.

### Como deploya el frontend?

**Build de produccion:**

```bash
cd frontend
npm run build  # Vite build → dist/

# Output:
# dist/
# ├── index.html
# ├── assets/
# │   ├── index-abc123.js   (code-split chunks)
# │   ├── vendor-xyz789.js
# │   └── index-def456.css
# └── favicon.ico
```

**Opcion 1: Static hosting (Netlify/Vercel):**

```bash
# Netlify
netlify deploy --prod --dir=dist

# Vercel
vercel --prod
```

**Opcion 2: Nginx static files:**

```nginx
# /etc/nginx/sites-available/glit-frontend
server {
  listen 80;
  server_name gamilit.com www.gamilit.com;
  root /var/www/glit/frontend/dist;
  index index.html;

  # SPA fallback
  location / {
    try_files $uri $uri/ /index.html;
  }

  # Cache assets
  location /assets/ {
    expires 1y;
    add_header Cache-Control "public, immutable";
  }
}
```

```bash
# Deploy
scp -r dist/* user@server:/var/www/glit/frontend/dist/
sudo systemctl reload nginx
```

**Opcion 3: Docker:**

```dockerfile
FROM nginx:alpine
COPY dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
```

**Optimizaciones:**

- **CDN:** Cloudflare/CloudFront para assets estaticos
- **Gzip/Brotli:** Comprimir JS/CSS
- **Cache-busting:** Vite agrega hash a filenames automaticamente
- **Preload:** `<link rel="preload">` para chunks criticos

### Hay CI/CD?

**Si, GitHub Actions.**

**Pipeline tipico (.github/workflows/deploy.yml):**

```yaml
name: CI/CD Pipeline

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

jobs:
  test-backend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: 20
      - run: cd backend && npm install
      - run: cd backend && npm run lint
      - run: cd backend && npm run test
      - run: cd backend && npm run build

  test-frontend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: 20
      - run: cd frontend && npm install
      - run: cd frontend && npm run lint
      - run: cd frontend && npm run test
      - run: cd frontend && npm run build

  deploy-staging:
    needs: [test-backend, test-frontend]
    if: github.ref == 'refs/heads/develop'
    runs-on: ubuntu-latest
    steps:
      - name: Deploy to Staging
        run: |
          # SSH deploy commands
          # Or webhook to deployment service

  deploy-production:
    needs: [test-backend, test-frontend]
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-latest
    steps:
      - name: Deploy to Production
        run: |
          # Production deploy (requires manual approval)
```

**Checks ejecutados:**
- Linting (ESLint)
- Type checking (tsc)
- Unit tests (Jest/Vitest)
- Integration tests
- Build verification

**Deployment flow:**
1. Push a `develop` → CI tests → Auto-deploy a Staging
2. Merge PR a `main` → CI tests → Manual approval → Deploy a Production

Ver `DEPLOYMENT-GUIDE.md` seccion "CI/CD Pipeline" para configuracion completa.

### Cuantos ambientes hay?

**3 ambientes:**

1. **Development (local)**
   - Desarrolladores individuales
   - BD local con seeds
   - Hot-reload, debug mode
   - URL: localhost:3005 (frontend), localhost:3006 (backend)

2. **Staging**
   - QA testing, demos
   - Replica de produccion
   - Datos de prueba realistas
   - URL: staging.gamilit.com

3. **Production**
   - Usuarios finales
   - Datos reales
   - Alta disponibilidad
   - URL: gamilit.com

**Variables por ambiente:** Ver pregunta "Ambientes" en seccion Deployment.

### Como rollback un deploy?

**Backend (PM2):**

```bash
# Opcion 1: PM2 rollback (si usas pm2 deploy)
pm2 deploy ecosystem.config.js production revert 1

# Opcion 2: Git rollback + rebuild
cd backend
git log --oneline  # Ver commits
git checkout <commit-hash-anterior>
npm run build
pm2 reload glit-backend

# Opcion 3: Restore backup de dist/
cp -r dist.backup dist/
pm2 reload glit-backend
```

**Frontend (Netlify/Vercel):**

```bash
# Netlify: UI → Deploys → Click deploy anterior → "Publish deploy"

# Vercel: UI → Deployments → Click deployment → "Promote to Production"

# Manual (Nginx):
ssh user@server
cd /var/www/glit/frontend
rm -rf dist
cp -r dist.backup dist
sudo systemctl reload nginx
```

**Base de datos (CUIDADO!):**

```bash
# Solo si migracion causo problema
psql -U glit_prod_user -d glit_platform < backup_pre_migration.sql

# O ejecutar rollback migration:
psql -U glit_prod_user -d glit_platform -f migrations/XXXXXX_rollback.sql
```

**Proceso recomendado:**

1. **Identificar problema:** Logs, Sentry, monitoreo
2. **Notificar equipo:** Slack/Discord
3. **Rollback codigo:** Backend y/o frontend
4. **Verificar funcionalidad:** Smoke tests
5. **Post-mortem:** Documentar causa y prevencion

**Prevenir necesidad de rollback:**

- Staging testing exhaustivo
- Feature flags (deshabilitar feature sin re-deploy)
- Canary deployments (deploy gradual a 5% → 50% → 100% usuarios)
- Blue-green deployments (2 ambientes, swap trafico)

Ver `DEPLOYMENT-GUIDE.md` seccion "Rollback Strategy" para detalles.

---

## Referencias

**Documentos relacionados:**
- `TROUBLESHOOTING.md` - Problemas comunes y soluciones basicas
- `TROUBLESHOOTING-ADVANCED.md` - Problemas avanzados de produccion
- `CONTRIBUTING.md` - Guia de contribucion al proyecto
- `DEPLOYMENT-GUIDE.md` - Guia completa de deployment
- `SISTEMA-GAMIFICACION.md` - Especificacion detallada de gamificacion
- `BACKEND-ARCHITECTURE.md` - Arquitectura y endpoints backend
- `ARQUITECTURA-GENERAL.md` - Vision general de arquitectura
- `VALIDACION-COHERENCIA.md` - Analisis de coherencia de documentacion

**Links externos:**
- Clean Architecture: https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html
- PostgreSQL RLS: https://www.postgresql.org/docs/16/ddl-rowsecurity.html
- Zustand: https://github.com/pmndrs/zustand
- Feature-Sliced Design: https://feature-sliced.design/
- Conventional Commits: https://www.conventionalcommits.org/

---

**Ultima actualizacion:** 27 de Octubre, 2025
**Version:** 1.0
**Mantenedor:** Equipo GLIT

**Feedback:** Si tienes preguntas no respondidas en este FAQ, abre un issue en GitHub o contacta al equipo de documentacion.
