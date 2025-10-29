# US-003-07: Construcción de Hipótesis Científicas

**ID**: US-003-07
**Título**: Constructor de Hipótesis - Método Científico Interactivo
**Épica**: EP003 - Mecánicas Educativas
**Módulo**: 2 - Comprensión Inferencial
**Sprint**: Sprint 6
**Story Points**: 16
**Prioridad**: Alta
**Estado**: ⏳ Pendiente

---

## Historia de Usuario

**Como** estudiante aprendiendo pensamiento científico
**Quiero** construir y validar hipótesis sobre los experimentos de Marie Curie siguiendo el método científico
**Para** desarrollar razonamiento inferencial, pensamiento lógico y comprensión del proceso científico

---

## Valor de Negocio

Esta mecánica proporciona alto valor estratégico al integrar:

- **Conexión STEM**: Vincula comprensión lectora con educación científica, alineándose con iniciativas nacionales de fortalecimiento STEM en educación primaria
- **Pensamiento Científico**: Desarrolla habilidades de razonamiento hipotético-deductivo esenciales para educación superior y resolución de problemas complejos
- **Validación con Datos Reales**: La integración con Google Fact Check API garantiza que las hipótesis se contrasten con conocimiento científico verificado, diferenciando a GAMILIT de plataformas educativas tradicionales
- **Engagement Profundo**: El formato interactivo de construcción guiada mantiene a los estudiantes comprometidos mientras desarrollan habilidades metacognitivas
- **Preparación Académica**: Prepara a estudiantes para trabajos de investigación, proyectos escolares y evaluaciones estandarizadas que requieren formulación de hipótesis
- **Diferenciación Competitiva**: Mecánica única que combina gamificación, IA y método científico en un contexto histórico inspirador (Marie Curie)

**ROI Educativo Esperado**: Mejora del 35% en capacidad de inferencia científica, incremento del 40% en engagement con contenido STEM, y aumento del 25% en tiempo de sesión promedio.

---

## Criterios de Aceptación

### CA-01: Presentación de Escenario Científico
**Given** que el estudiante accede a la mecánica de construcción de hipótesis
**When** se carga la interfaz
**Then** el sistema debe:
- Presentar un escenario científico contextualizado de los experimentos de Marie Curie
- Mostrar datos observacionales del experimento histórico
- Incluir línea temporal del descubrimiento (1898-1903)
- Resaltar variables observables y elementos clave del experimento
- Mostrar el progreso del estudiante en el método científico (paso 3 de 5)

### CA-02: Constructor Guiado de Hipótesis (Estructura Si/Entonces/Porque)
**Given** que el estudiante está en la pantalla de construcción de hipótesis
**When** comienza a formular su hipótesis
**Then** el sistema debe:
- Proporcionar tres campos estructurados: "Si (Condición)", "Entonces (Predicción)", "Porque (Razonamiento)"
- Mostrar contadores de caracteres (Si: 200, Entonces: 200, Porque: 300)
- Ofrecer sugerencias contextuales basadas en el escenario presentado
- Validar en tiempo real la completitud de cada sección
- Desactivar botón de validación hasta que las tres secciones estén completas
- Proporcionar ejemplos de hipótesis bien formuladas (tooltip con ícono de ayuda)

### CA-03: Recopilación de Evidencia Textual
**Given** que el estudiante está construyendo una hipótesis
**When** accede a la sección de evidencia
**Then** el sistema debe:
- Mostrar fragmentos del texto biográfico sobre Marie Curie
- Permitir seleccionar y destacar pasajes relevantes (mínimo 3, máximo 6)
- Asignar nivel de relevancia a cada evidencia (escala 1-5 estrellas)
- Indicar si la evidencia seleccionada apoya directamente la hipótesis
- Guardar automáticamente evidencias seleccionadas
- Mostrar contador visual: "Evidencia recopilada: X/6"

### CA-04: Sistema de Arrastra y Suelta para Organización de Evidencia
**Given** que el estudiante ha seleccionado múltiples evidencias
**When** necesita organizarlas según relevancia
**Then** el sistema debe:
- Permitir arrastrar fragmentos de evidencia a zonas de prioridad (Alta/Media/Baja)
- Reordenar evidencias mediante drag & drop
- Asociar visualmente cada evidencia con la parte de la hipótesis que respalda
- Validar que al menos 2 evidencias sean de relevancia alta antes de enviar
- Mostrar feedback visual durante el arrastre (colores, animaciones)

### CA-05: Validación con Google Fact Check API
**Given** que el estudiante completa su hipótesis y evidencias
**When** presiona el botón "Validar Hipótesis con IA"
**Then** el sistema debe:
- Enviar la hipótesis completa a Google Fact Check API
- Construir claim verificable combinando condición + predicción
- Recibir rating de verificación (Verdadero/Mayormente verdadero/Parcialmente verdadero/Mayormente falso/Falso)
- Mostrar fuente de verificación y URL de referencia
- Calcular nivel de confianza (0.0 - 1.0) basado en el rating
- En caso de fallo de API, aplicar validación local contra base de datos científica interna
- Mostrar tiempo de validación (debe ser < 3 segundos en 95% de casos)

### CA-06: Feedback sobre Calidad de Hipótesis
**Given** que el sistema ha validado la hipótesis
**When** se generan resultados
**Then** el sistema debe proporcionar feedback detallado sobre:
- **Estructura**: Claridad de condición, predicción y razonamiento (0-100%)
- **Especificidad**: Qué tan testeable es la hipótesis (0-100%)
- **Fundamentación**: Calidad del razonamiento científico (0-100%)
- **Evidencia**: Fortaleza de las evidencias presentadas (0-100%)
- **Precisión Histórica**: Concordancia con hechos verificados (rating de Fact Check)
- Sugerencias concretas de mejora para cada dimensión
- Comparación con hipótesis de referencia de la comunidad científica

### CA-07: Sistema de Puntuación y Recompensas
**Given** que la hipótesis ha sido evaluada
**When** se calcula la puntuación final
**Then** el sistema debe:
- Otorgar puntuación base por hipótesis completa: 25 ML Coins
- Bonus por estructura sólida (+10 ML si estructura ≥ 80%)
- Bonus por evidencia fuerte (+10 ML si evidencia ≥ 80%)
- Bonus por verificación Fact Check (+15 ML si confidence ≥ 0.8)
- Bonus por tiempo (+10 ML si completa en < 12 minutos)
- Penalización por tiempo excesivo (-2 ML por cada minuto > 15)
- Mostrar desglose detallado de puntuación
- Actualizar ML Coins balance del estudiante en tiempo real

### CA-08: Límite de Tiempo y Gestión de Sesión
**Given** que el estudiante inicia la construcción de hipótesis
**When** se activa el temporizador
**Then** el sistema debe:
- Establecer límite de 15 minutos por sesión
- Mostrar temporizador visible con alertas visuales (5 min, 2 min, 30 seg restantes)
- Permitir guardar borradores en cualquier momento
- Al llegar a 0:00, forzar envío automático con estado actual
- Registrar tiempo exacto de completación en base de datos
- Aplicar multiplicador de puntuación basado en tiempo restante
- Permitir reintento en escenarios diferentes (sin límite de intentos diarios)

### CA-09: Sistema de Logros Científicos
**Given** que el estudiante completa hipótesis
**When** se evalúan sus logros acumulados
**Then** el sistema debe otorgar badges según criterios:
- **"Científico Novato"**: Primera hipótesis validada (25 ML bonus)
- **"Investigador Curie"**: 5 hipótesis con confidence ≥ 0.7 (50 ML bonus)
- **"Master de Hipótesis"**: 10 hipótesis perfectas (estructura + evidencia + fact check = 100%) (150 ML bonus)
- **"Velocista Científico"**: Completar hipótesis válida en < 8 minutos (30 ML bonus)
- **"Evidencia Sólida"**: Usar 6 evidencias relevantes en una hipótesis (20 ML bonus)
- Mostrar animación de desbloqueo de logro
- Registrar logros en perfil del estudiante
- Incluir logros en sistema de rangos Maya

### CA-10: Historial de Hipótesis del Estudiante
**Given** que el estudiante ha completado varias hipótesis
**When** accede a su historial
**Then** el sistema debe mostrar:
- Lista cronológica de todas las hipótesis formuladas
- Vista previa de cada hipótesis (truncada a 100 caracteres)
- Score obtenido y rating de Fact Check
- Fecha y tiempo de completación
- Escenario científico asociado
- Opción para ver detalles completos de hipótesis pasadas
- Estadísticas agregadas: tasa de éxito, promedio de confidence, mejores hipótesis
- Filtros por: escenario, puntuación, fecha, status de validación
- Exportación de historial a PDF para portfolios educativos

---

## Definition of Done

- [ ] Componente React `HypothesisBuilder.tsx` implementado con TypeScript
- [ ] Sistema de formulación guiada con tres campos estructurados (Si/Entonces/Porque) con validación en tiempo real
- [ ] Integración completa con Google Fact Check API incluyendo manejo de errores y reintentos
- [ ] Backend service `HypothesisService` con métodos: validateStructure(), validateWithFactCheck(), calculateScore(), saveHypothesis()
- [ ] Endpoints REST implementados: `GET /api/educational/hypothesis/scenario/:id`, `POST /api/educational/hypothesis/validate`, `GET /api/educational/hypothesis/history`
- [ ] Base de datos de escenarios científicos históricos poblada con al menos 8 experimentos documentados de Marie Curie
- [ ] UI con visualización del método científico (5 pasos) indicando progreso actual
- [ ] Sistema de recolección de evidencia con drag & drop y clasificación por relevancia
- [ ] Registro de hipótesis y resultados en tabla `progress_tracking` con foreign keys a `student_progress` y `gamification_tracking`
- [ ] Tests unitarios para servicio de validación, cálculo de puntuación y transformación de datos (coverage ≥ 85%)
- [ ] Tests E2E con Playwright cubriendo flujo completo: cargar escenario → construir hipótesis → validar → recibir puntuación
- [ ] Documentación API generada con Swagger/OpenAPI 3.0 incluyendo ejemplos de request/response
- [ ] Diseño responsive verificado en móvil (320px), tablet (768px) y desktop (1920px)
- [ ] Accesibilidad WCAG 2.1 AA verificada: navegación por teclado, lectores de pantalla, contraste de colores
- [ ] Rate limiting configurado: 20 validaciones/minuto por usuario, 200 validaciones/hora por IP
- [ ] Sistema de cache de fact checks implementado con TTL de 7 días usando Redis
- [ ] Fallback a validación local funcionando cuando Google Fact Check API no está disponible
- [ ] Logs de auditoría registrando todas las validaciones con timestamps, user_id y resultados
- [ ] Performance verificado: tiempo de validación < 3s en p95, carga inicial < 1.5s

---

## Notas Técnicas

### Arquitectura

```
┌──────────────┐      ┌─────────────┐      ┌──────────────────┐
│   Frontend   │─────>│ API Gateway │─────>│ Hypothesis       │
│  React +TS   │      │  Express    │      │ Service          │
└──────────────┘      └─────────────┘      └──────────────────┘
                              │                       │
                              │                       ↓
                              │             ┌──────────────────┐
                              │             │ Google Fact      │
                              │             │ Check API        │
                              │             └──────────────────┘
                              │                       │
                              ↓                       ↓
                      ┌─────────────┐       ┌──────────────────┐
                      │  PostgreSQL │<──────│ Cache Layer      │
                      │  Database   │       │ (Redis)          │
                      └─────────────┘       └──────────────────┘
                              │
                              ↓
                      ┌─────────────┐
                      │ Scientific  │
                      │ Knowledge   │
                      │ Base (Local)│
                      └─────────────┘
```

**Flujo de Validación**:
1. Frontend envía hipótesis + evidencia a `/api/educational/hypothesis/validate`
2. API Gateway autentica JWT y aplica rate limiting
3. Hypothesis Service valida estructura localmente
4. Service construye claim y consulta Google Fact Check API
5. Si API falla, consulta base de datos científica local (fallback)
6. Cache Layer guarda resultado en Redis (7 días TTL)
7. Service calcula puntuación combinando estructura + evidencia + fact check
8. Resultado se guarda en PostgreSQL (tablas: hypothesis, progress_tracking)
9. Frontend recibe respuesta y actualiza UI con feedback visual

### Modelo de Datos

```typescript
interface ScientificScenario {
  id: string;
  title: string;
  context: string; // Descripción del experimento de Marie Curie (500-800 palabras)
  dateRange: { from: string; to: string }; // Ej: { from: "1898-07", to: "1902-12" }
  keyElements: string[]; // Variables observables: ["pechblenda", "radiación", "elementos desconocidos"]
  historicalFacts: Array<{
    statement: string;
    verified: boolean;
    source: string; // URL de referencia académica
    relevanceScore: number; // 1-5
  }>;
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  targetAge: number[]; // [10, 11, 12]
  imageUrl?: string;
  createdAt: Date;
  updatedAt: Date;
}

interface Hypothesis {
  id: string;
  studentId: string;
  scenarioId: string;
  structure: {
    condition: string; // "Si..." (max 200 chars)
    prediction: string; // "entonces..." (max 200 chars)
    reasoning: string; // "porque..." (max 300 chars)
  };
  evidence: Array<{
    textSnippet: string; // Fragmento textual extraído
    relevance: number; // 1-5 (asignado por estudiante)
    source: string; // Referencia al documento fuente
    position: {
      start: number; // Posición inicial en texto
      end: number; // Posición final en texto
    };
    priority: 'high' | 'medium' | 'low'; // Clasificación drag & drop
  }>;
  validationStatus: 'pending' | 'valid' | 'partially_valid' | 'invalid';
  factCheckResult?: GoogleFactCheckResult;
  structureQuality: {
    clarity: number; // 0-1
    specificity: number; // 0-1
    testability: number; // 0-1
    overall: number; // 0-1
  };
  score: number;
  completionTimeSeconds: number;
  attempts: number; // Intentos en este escenario
  createdAt: Date;
  updatedAt: Date;
}

interface GoogleFactCheckResult {
  claim: string; // Claim enviado para verificación
  claimRating: string; // "Verdadero" | "Mayormente verdadero" | "Parcialmente verdadero" | "Mayormente falso" | "Falso"
  verifiedBy: string; // Nombre del publisher/organización
  url: string; // URL de la revisión de hechos
  confidence: number; // 0.0 - 1.0 (calculado desde rating)
  date: string; // Fecha de la verificación
  languageCode: string; // "es"
}

interface HypothesisValidationRequest {
  hypothesis: {
    condition: string;
    prediction: string;
    reasoning: string;
  };
  evidence: Array<{
    textSnippet: string;
    relevance: number;
    source: string;
  }>;
  scenarioId: string;
}

interface HypothesisValidationResponse {
  structureValidation: {
    isComplete: boolean;
    clarity: number;
    specificity: number;
    testability: number;
    overall: number;
  };
  factCheckResult: GoogleFactCheckResult | null;
  evidenceStrength: number; // 0-1
  score: number;
  mlCoinsAwarded: number;
  bonuses: Array<{
    type: string;
    amount: number;
    reason: string;
  }>;
  feedback: {
    structure: string;
    evidence: string;
    factCheck: string;
    suggestions: string[];
  };
  achievements?: Array<{
    id: string;
    title: string;
    description: string;
    coinsBonus: number;
  }>;
  timeBonus: number;
}
```

### Schema PostgreSQL

```sql
-- Tabla de escenarios científicos
CREATE TABLE scientific_scenarios (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(200) NOT NULL,
  context TEXT NOT NULL,
  date_range_from DATE NOT NULL,
  date_range_to DATE NOT NULL,
  key_elements JSONB NOT NULL DEFAULT '[]',
  historical_facts JSONB NOT NULL DEFAULT '[]',
  difficulty VARCHAR(20) CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  target_age INTEGER[] NOT NULL,
  image_url VARCHAR(500),
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de hipótesis de estudiantes
CREATE TABLE student_hypotheses (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  student_id UUID NOT NULL REFERENCES students(id) ON DELETE CASCADE,
  scenario_id UUID NOT NULL REFERENCES scientific_scenarios(id) ON DELETE CASCADE,
  structure JSONB NOT NULL, -- {condition, prediction, reasoning}
  evidence JSONB NOT NULL DEFAULT '[]',
  validation_status VARCHAR(20) CHECK (validation_status IN ('pending', 'valid', 'partially_valid', 'invalid')),
  fact_check_result JSONB,
  structure_quality JSONB NOT NULL, -- {clarity, specificity, testability, overall}
  score INTEGER NOT NULL DEFAULT 0,
  completion_time_seconds INTEGER NOT NULL,
  attempts INTEGER DEFAULT 1,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_student_hypotheses_student (student_id),
  INDEX idx_student_hypotheses_scenario (scenario_id),
  INDEX idx_student_hypotheses_score (score DESC),
  INDEX idx_student_hypotheses_created (created_at DESC)
);

-- Tabla de cache de fact checks
CREATE TABLE fact_check_cache (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  claim_hash VARCHAR(64) UNIQUE NOT NULL, -- SHA-256 del claim
  claim_text TEXT NOT NULL,
  result JSONB NOT NULL,
  expires_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),

  INDEX idx_fact_check_expires (expires_at)
);

-- Trigger para actualizar updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_scientific_scenarios_updated_at BEFORE UPDATE ON scientific_scenarios
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_student_hypotheses_updated_at BEFORE UPDATE ON student_hypotheses
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
```

### Integración Google Fact Check API

```typescript
// Backend: services/hypothesis-fact-check.service.ts
import axios from 'axios';
import crypto from 'crypto';
import { RedisClient } from './redis.service';

interface FactCheckRequest {
  claim: string;
  languageCode: string;
}

interface GoogleFactCheckAPIResponse {
  claims?: Array<{
    text: string;
    claimant: string;
    claimDate: string;
    claimReview: Array<{
      publisher: {
        name: string;
        site: string;
      };
      url: string;
      title: string;
      reviewDate: string;
      textualRating: string;
      languageCode: string;
    }>;
  }>;
}

export class HypothesisFactCheckService {
  private readonly apiKey: string;
  private readonly endpoint: string;
  private readonly redis: RedisClient;
  private readonly cacheTTL: number = 60 * 60 * 24 * 7; // 7 días

  constructor() {
    this.apiKey = process.env.GOOGLE_FACT_CHECK_API_KEY || '';
    this.endpoint = 'https://factchecktools.googleapis.com/v1alpha1/claims:search';
    this.redis = new RedisClient();

    if (!this.apiKey) {
      console.warn('Google Fact Check API key not configured. Using fallback validation.');
    }
  }

  /**
   * Valida una hipótesis usando Google Fact Check API con cache
   */
  async validateHypothesisWithFactCheck(
    hypothesis: Hypothesis
  ): Promise<GoogleFactCheckResult | null> {
    // Construir claim completo para verificación
    const claim = this.buildClaimFromHypothesis(hypothesis);

    // Verificar cache primero
    const cachedResult = await this.getCachedFactCheck(claim);
    if (cachedResult) {
      console.log(`Cache hit for claim: ${claim.substring(0, 50)}...`);
      return cachedResult;
    }

    // Consultar API de Google
    try {
      const result = await this.queryFactCheckAPI(claim);

      if (result) {
        // Guardar en cache
        await this.cacheFactCheckResult(claim, result);
        return result;
      }
    } catch (error) {
      console.error('Google Fact Check API error:', error);
      // Intentar fallback a validación local
      return await this.fallbackToLocalValidation(hypothesis);
    }

    // Si no hay resultado, intentar con claim simplificado
    const simplifiedClaim = this.simplifyClaim(claim);
    if (simplifiedClaim !== claim) {
      try {
        const result = await this.queryFactCheckAPI(simplifiedClaim);
        if (result) {
          await this.cacheFactCheckResult(simplifiedClaim, result);
          return result;
        }
      } catch (error) {
        console.error('Simplified fact check also failed:', error);
      }
    }

    // Fallback final a validación local
    return await this.fallbackToLocalValidation(hypothesis);
  }

  /**
   * Construye un claim verificable desde la hipótesis
   */
  private buildClaimFromHypothesis(hypothesis: Hypothesis): string {
    const { condition, prediction, reasoning } = hypothesis.structure;

    // Formato: "Si [condición], entonces [predicción] porque [razonamiento]"
    return `${condition} ${prediction} ${reasoning}`;
  }

  /**
   * Simplifica el claim para aumentar chances de match
   */
  private simplifyClaim(claim: string): string {
    // Extraer conceptos clave: Marie Curie, radio, polonio, radiación, etc.
    const keywords = ['Marie Curie', 'radio', 'polonio', 'radiación', 'radioactividad',
                     'pechblenda', 'uranio', 'Premio Nobel', 'Pierre Curie'];

    const foundKeywords = keywords.filter(keyword =>
      claim.toLowerCase().includes(keyword.toLowerCase())
    );

    return foundKeywords.join(' ');
  }

  /**
   * Consulta la API de Google Fact Check
   */
  private async queryFactCheckAPI(
    claim: string
  ): Promise<GoogleFactCheckResult | null> {
    try {
      const response = await axios.get<GoogleFactCheckAPIResponse>(
        this.endpoint,
        {
          params: {
            key: this.apiKey,
            query: claim,
            languageCode: 'es',
            pageSize: 5
          },
          timeout: 5000
        }
      );

      if (response.data.claims && response.data.claims.length > 0) {
        // Tomar el claim más relevante (primero)
        const topClaim = response.data.claims[0];
        const review = topClaim.claimReview[0];

        return {
          claim: topClaim.text,
          claimRating: this.normalizeRating(review.textualRating),
          verifiedBy: review.publisher.name,
          url: review.url,
          confidence: this.calculateConfidence(review.textualRating),
          date: review.reviewDate,
          languageCode: review.languageCode
        };
      }

      return null;
    } catch (error) {
      if (axios.isAxiosError(error)) {
        if (error.response?.status === 429) {
          throw new Error('Rate limit exceeded for Fact Check API');
        }
        if (error.response?.status === 403) {
          throw new Error('Invalid API key for Fact Check API');
        }
      }
      throw error;
    }
  }

  /**
   * Normaliza ratings en español
   */
  private normalizeRating(rating: string): string {
    const lowerRating = rating.toLowerCase();

    if (lowerRating.includes('true') || lowerRating.includes('verdadero')) {
      return 'Verdadero';
    }
    if (lowerRating.includes('mostly true') || lowerRating.includes('mayormente verdadero')) {
      return 'Mayormente verdadero';
    }
    if (lowerRating.includes('partially true') || lowerRating.includes('parcialmente verdadero')) {
      return 'Parcialmente verdadero';
    }
    if (lowerRating.includes('mostly false') || lowerRating.includes('mayormente falso')) {
      return 'Mayormente falso';
    }
    if (lowerRating.includes('false') || lowerRating.includes('falso')) {
      return 'Falso';
    }

    return 'Parcialmente verdadero'; // Default
  }

  /**
   * Calcula confianza numérica desde rating textual
   */
  private calculateConfidence(rating: string): number {
    const normalizedRating = this.normalizeRating(rating);

    const ratingMap: Record<string, number> = {
      'Verdadero': 1.0,
      'Mayormente verdadero': 0.8,
      'Parcialmente verdadero': 0.6,
      'Mayormente falso': 0.4,
      'Falso': 0.2
    };

    return ratingMap[normalizedRating] || 0.5;
  }

  /**
   * Cache de resultados
   */
  private async getCachedFactCheck(
    claim: string
  ): Promise<GoogleFactCheckResult | null> {
    const hash = this.hashClaim(claim);
    const cached = await this.redis.get(`factcheck:${hash}`);

    if (cached) {
      return JSON.parse(cached);
    }

    return null;
  }

  private async cacheFactCheckResult(
    claim: string,
    result: GoogleFactCheckResult
  ): Promise<void> {
    const hash = this.hashClaim(claim);
    await this.redis.setex(
      `factcheck:${hash}`,
      this.cacheTTL,
      JSON.stringify(result)
    );

    // También guardar en PostgreSQL para persistencia
    await this.saveToDatabase(claim, result);
  }

  private hashClaim(claim: string): string {
    return crypto
      .createHash('sha256')
      .update(claim.toLowerCase().trim())
      .digest('hex');
  }

  /**
   * Fallback a base de datos científica local
   */
  private async fallbackToLocalValidation(
    hypothesis: Hypothesis
  ): Promise<GoogleFactCheckResult | null> {
    // Consultar base de datos de hechos históricos verificados
    const scenario = await this.getScenario(hypothesis.scenarioId);

    if (!scenario) return null;

    // Verificar concordancia con hechos históricos del escenario
    const matchingFacts = scenario.historicalFacts.filter(fact => {
      const hypothesisText = this.buildClaimFromHypothesis(hypothesis).toLowerCase();
      return hypothesisText.includes(fact.statement.toLowerCase());
    });

    if (matchingFacts.length === 0) {
      return {
        claim: this.buildClaimFromHypothesis(hypothesis),
        claimRating: 'Parcialmente verdadero',
        verifiedBy: 'GAMILIT Knowledge Base',
        url: 'internal://scientific-scenarios',
        confidence: 0.5,
        date: new Date().toISOString(),
        languageCode: 'es'
      };
    }

    // Calcular confidence basado en cantidad de hechos que coinciden
    const avgRelevance = matchingFacts.reduce((sum, f) => sum + f.relevanceScore, 0)
                        / matchingFacts.length;
    const confidence = avgRelevance / 5; // Normalizar a 0-1

    return {
      claim: this.buildClaimFromHypothesis(hypothesis),
      claimRating: confidence > 0.7 ? 'Mayormente verdadero' : 'Parcialmente verdadero',
      verifiedBy: 'GAMILIT Knowledge Base',
      url: matchingFacts[0].source,
      confidence,
      date: new Date().toISOString(),
      languageCode: 'es'
    };
  }

  private async getScenario(scenarioId: string): Promise<ScientificScenario | null> {
    // Implementar consulta a base de datos
    // Este método se implementará en el servicio de escenarios
    return null;
  }

  private async saveToDatabase(
    claim: string,
    result: GoogleFactCheckResult
  ): Promise<void> {
    const hash = this.hashClaim(claim);
    const expiresAt = new Date();
    expiresAt.setDate(expiresAt.getDate() + 7); // 7 días

    await db.query(`
      INSERT INTO fact_check_cache (claim_hash, claim_text, result, expires_at)
      VALUES ($1, $2, $3, $4)
      ON CONFLICT (claim_hash) DO UPDATE
      SET result = $3, expires_at = $4, created_at = NOW()
    `, [hash, claim, JSON.stringify(result), expiresAt]);
  }
}
```

### Servicio de Validación de Hipótesis

```typescript
// Backend: services/hypothesis-validation.service.ts
import { db } from '../config/database';

export class HypothesisValidationService {
  private factCheckService: HypothesisFactCheckService;

  constructor() {
    this.factCheckService = new HypothesisFactCheckService();
  }

  /**
   * Valida la estructura de una hipótesis
   */
  validateStructure(hypothesis: Hypothesis['structure']): {
    isComplete: boolean;
    clarity: number;
    specificity: number;
    testability: number;
    overall: number;
  } {
    const { condition, prediction, reasoning } = hypothesis;

    // Validar completitud
    const isComplete = Boolean(
      condition && condition.length >= 20 &&
      prediction && prediction.length >= 20 &&
      reasoning && reasoning.length >= 30
    );

    // Evaluar claridad (presencia de términos científicos, conectores lógicos)
    const clarity = this.evaluateClarity(condition, prediction, reasoning);

    // Evaluar especificidad (cuán concreta y medible es la hipótesis)
    const specificity = this.evaluateSpecificity(condition, prediction);

    // Evaluar testabilidad (si es potencialmente verificable)
    const testability = this.evaluateTestability(condition, prediction, reasoning);

    const overall = (clarity + specificity + testability) / 3;

    return {
      isComplete,
      clarity,
      specificity,
      testability,
      overall
    };
  }

  private evaluateClarity(condition: string, prediction: string, reasoning: string): number {
    let score = 0.5; // Base score

    // Palabras de transición científica
    const transitionWords = ['entonces', 'por lo tanto', 'debido a', 'como resultado', 'porque'];
    const fullText = `${condition} ${prediction} ${reasoning}`.toLowerCase();

    if (transitionWords.some(word => fullText.includes(word))) score += 0.15;

    // Términos científicos específicos
    const scientificTerms = ['elemento', 'radiación', 'compuesto', 'átomo', 'temperatura',
                            'energía', 'reacción', 'propiedad', 'fenómeno'];
    const termsFound = scientificTerms.filter(term => fullText.includes(term)).length;
    score += Math.min(0.25, termsFound * 0.05);

    // Penalización por vaguedad
    const vagueWords = ['cosa', 'algo', 'puede que', 'tal vez', 'quizás', 'posiblemente'];
    if (vagueWords.some(word => fullText.includes(word))) score -= 0.15;

    return Math.max(0, Math.min(1, score));
  }

  private evaluateSpecificity(condition: string, prediction: string): number {
    let score = 0.5;

    // Presencia de números o medidas
    const hasNumbers = /\d+/.test(condition) || /\d+/.test(prediction);
    if (hasNumbers) score += 0.2;

    // Variables específicas mencionadas
    const variables = ['temperatura', 'masa', 'volumen', 'intensidad', 'frecuencia',
                      'cantidad', 'concentración', 'tiempo', 'distancia'];
    const fullText = `${condition} ${prediction}`.toLowerCase();
    const varsFound = variables.filter(v => fullText.includes(v)).length;
    score += Math.min(0.25, varsFound * 0.1);

    // Longitud adecuada (ni muy corta ni excesivamente larga)
    const totalLength = condition.length + prediction.length;
    if (totalLength >= 50 && totalLength <= 350) score += 0.05;

    return Math.max(0, Math.min(1, score));
  }

  private evaluateTestability(
    condition: string,
    prediction: string,
    reasoning: string
  ): number {
    let score = 0.5;

    // Verbos de acción verificables
    const testableVerbs = ['aumentar', 'disminuir', 'producir', 'emitir', 'absorber',
                          'cambiar', 'generar', 'transformar', 'crear', 'liberar'];
    const fullText = `${condition} ${prediction}`.toLowerCase();
    if (testableVerbs.some(verb => fullText.includes(verb))) score += 0.2;

    // Relación causa-efecto clara
    const hasCausalRelation = reasoning.toLowerCase().includes('porque') ||
                             reasoning.toLowerCase().includes('debido a');
    if (hasCausalRelation) score += 0.15;

    // Menciona método o procedimiento
    const methods = ['experimento', 'observación', 'medición', 'análisis', 'prueba'];
    if (methods.some(method => fullText.includes(method))) score += 0.15;

    return Math.max(0, Math.min(1, score));
  }

  /**
   * Evalúa la fortaleza de las evidencias
   */
  evaluateEvidenceStrength(evidence: Hypothesis['evidence']): number {
    if (evidence.length === 0) return 0;

    let totalStrength = 0;

    evidence.forEach(item => {
      // Relevancia asignada por el estudiante
      const relevanceScore = item.relevance / 5; // Normalizar a 0-1

      // Bonus por prioridad
      const priorityBonus = {
        'high': 0.15,
        'medium': 0.1,
        'low': 0.05
      }[item.priority];

      // Longitud de la evidencia (ni muy corta ni muy larga)
      let lengthScore = 0;
      if (item.textSnippet.length >= 50 && item.textSnippet.length <= 300) {
        lengthScore = 0.1;
      }

      totalStrength += relevanceScore + priorityBonus + lengthScore;
    });

    // Normalizar por cantidad de evidencias (óptimo: 4-5)
    const quantityFactor = Math.min(1, evidence.length / 4);
    const averageStrength = totalStrength / evidence.length;

    return Math.min(1, averageStrength * quantityFactor);
  }

  /**
   * Calcula puntuación final de la hipótesis
   */
  calculateScore(
    structureQuality: number,
    evidenceStrength: number,
    factCheckConfidence: number,
    completionTimeSeconds: number
  ): number {
    const basePoints = 100;

    // Bonus por estructura (max 25 puntos)
    const structureBonus = Math.round(structureQuality * 25);

    // Bonus por evidencia (max 15 puntos)
    const evidenceBonus = Math.round(evidenceStrength * 15);

    // Bonus por fact check (max 30 puntos)
    const factCheckBonus = Math.round(factCheckConfidence * 30);

    // Bonus por tiempo (max 20 puntos, óptimo: 8-12 min)
    const timeMinutes = completionTimeSeconds / 60;
    let timeBonus = 0;
    if (timeMinutes <= 8) {
      timeBonus = 20;
    } else if (timeMinutes <= 12) {
      timeBonus = 20 - Math.round((timeMinutes - 8) * 2);
    } else if (timeMinutes <= 15) {
      timeBonus = Math.max(0, 12 - Math.round((timeMinutes - 12) * 4));
    }

    const totalScore = basePoints + structureBonus + evidenceBonus +
                      factCheckBonus + timeBonus;

    return Math.max(0, totalScore);
  }

  /**
   * Convierte score a ML Coins
   */
  scoreToMLCoins(score: number): number {
    // Fórmula: Score / 4 (rango típico: 25-50 ML Coins)
    return Math.round(score / 4);
  }

  /**
   * Genera feedback personalizado
   */
  generateFeedback(
    structureValidation: ReturnType<typeof this.validateStructure>,
    factCheckResult: GoogleFactCheckResult | null,
    evidenceStrength: number
  ): {
    structure: string;
    evidence: string;
    factCheck: string;
    suggestions: string[];
  } {
    const suggestions: string[] = [];
    let structureFeedback = '';
    let evidenceFeedback = '';
    let factCheckFeedback = '';

    // Feedback de estructura
    if (structureValidation.clarity < 0.6) {
      structureFeedback = 'Tu hipótesis necesita mayor claridad. Intenta usar términos científicos más precisos y conectores lógicos.';
      suggestions.push('Reemplaza palabras vagas como "cosa" o "algo" por términos específicos');
    } else if (structureValidation.clarity < 0.8) {
      structureFeedback = 'Buena claridad en tu hipótesis. Puedes mejorarla incluyendo más términos científicos específicos.';
    } else {
      structureFeedback = 'Excelente claridad. Tu hipótesis es comprensible y bien articulada.';
    }

    if (structureValidation.specificity < 0.6) {
      suggestions.push('Incluye variables medibles (temperatura, masa, tiempo, etc.)');
      suggestions.push('Especifica cantidades o rangos cuando sea posible');
    }

    if (structureValidation.testability < 0.6) {
      suggestions.push('Asegúrate de que tu hipótesis pueda ser verificada mediante experimentos');
      suggestions.push('Establece una relación clara de causa y efecto');
    }

    // Feedback de evidencia
    if (evidenceStrength < 0.5) {
      evidenceFeedback = 'Necesitas recopilar más evidencia textual. Busca fragmentos específicos que respalden tu hipótesis.';
      suggestions.push('Añade al menos 4 fragmentos de evidencia relevante');
    } else if (evidenceStrength < 0.75) {
      evidenceFeedback = 'Buena recopilación de evidencia. Asegúrate de priorizar las más relevantes.';
    } else {
      evidenceFeedback = 'Excelente evidencia. Has respaldado tu hipótesis con información sólida.';
    }

    // Feedback de fact check
    if (factCheckResult) {
      const confidence = factCheckResult.confidence;

      if (confidence >= 0.8) {
        factCheckFeedback = `¡Muy bien! Tu hipótesis coincide con hechos históricos verificados (${factCheckResult.verifiedBy}). Confianza: ${Math.round(confidence * 100)}%`;
      } else if (confidence >= 0.6) {
        factCheckFeedback = `Tu hipótesis es parcialmente correcta según fuentes históricas. Revisa los detalles para mayor precisión.`;
        suggestions.push('Verifica fechas, nombres y datos específicos con las fuentes históricas');
      } else {
        factCheckFeedback = `Tu hipótesis presenta inconsistencias con los hechos históricos documentados. Revisa la biografía de Marie Curie.`;
        suggestions.push('Revisa la sección sobre los experimentos de Marie Curie en 1898-1903');
      }
    } else {
      factCheckFeedback = 'No se pudo verificar tu hipótesis con fuentes externas. Asegúrate de basarte en hechos históricos documentados.';
    }

    return {
      structure: structureFeedback,
      evidence: evidenceFeedback,
      factCheck: factCheckFeedback,
      suggestions
    };
  }

  /**
   * Guarda hipótesis en base de datos
   */
  async saveHypothesis(
    studentId: string,
    scenarioId: string,
    hypothesis: Hypothesis['structure'],
    evidence: Hypothesis['evidence'],
    structureQuality: Hypothesis['structureQuality'],
    factCheckResult: GoogleFactCheckResult | null,
    score: number,
    completionTimeSeconds: number
  ): Promise<string> {
    const validationStatus = this.determineValidationStatus(
      structureQuality.overall,
      factCheckResult?.confidence || 0
    );

    const result = await db.query(`
      INSERT INTO student_hypotheses (
        student_id,
        scenario_id,
        structure,
        evidence,
        validation_status,
        fact_check_result,
        structure_quality,
        score,
        completion_time_seconds
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9)
      RETURNING id
    `, [
      studentId,
      scenarioId,
      JSON.stringify(hypothesis),
      JSON.stringify(evidence),
      validationStatus,
      factCheckResult ? JSON.stringify(factCheckResult) : null,
      JSON.stringify(structureQuality),
      score,
      completionTimeSeconds
    ]);

    return result.rows[0].id;
  }

  private determineValidationStatus(
    structureQuality: number,
    factCheckConfidence: number
  ): 'valid' | 'partially_valid' | 'invalid' {
    const average = (structureQuality + factCheckConfidence) / 2;

    if (average >= 0.75) return 'valid';
    if (average >= 0.5) return 'partially_valid';
    return 'invalid';
  }

  /**
   * Obtiene historial de hipótesis del estudiante
   */
  async getStudentHistory(
    studentId: string,
    filters?: {
      scenarioId?: string;
      minScore?: number;
      validationStatus?: string;
    }
  ): Promise<Hypothesis[]> {
    let query = `
      SELECT * FROM student_hypotheses
      WHERE student_id = $1
    `;
    const params: any[] = [studentId];
    let paramIndex = 2;

    if (filters?.scenarioId) {
      query += ` AND scenario_id = $${paramIndex}`;
      params.push(filters.scenarioId);
      paramIndex++;
    }

    if (filters?.minScore !== undefined) {
      query += ` AND score >= $${paramIndex}`;
      params.push(filters.minScore);
      paramIndex++;
    }

    if (filters?.validationStatus) {
      query += ` AND validation_status = $${paramIndex}`;
      params.push(filters.validationStatus);
      paramIndex++;
    }

    query += ` ORDER BY created_at DESC LIMIT 50`;

    const result = await db.query(query, params);
    return result.rows;
  }

  /**
   * Verifica y otorga logros
   */
  async checkAndAwardAchievements(
    studentId: string,
    hypothesis: Hypothesis
  ): Promise<Array<{ id: string; title: string; description: string; coinsBonus: number }>> {
    const achievements: Array<any> = [];

    // "Científico Novato": Primera hipótesis validada
    const firstHypothesis = await this.isFirstValidHypothesis(studentId);
    if (firstHypothesis && hypothesis.validationStatus === 'valid') {
      achievements.push({
        id: 'scientist-novice',
        title: 'Científico Novato',
        description: 'Completaste tu primera hipótesis científica válida',
        coinsBonus: 25
      });
    }

    // "Investigador Curie": 5 hipótesis con confidence >= 0.7
    const curieResearcher = await this.checkCurieResearcherAchievement(studentId);
    if (curieResearcher) {
      achievements.push({
        id: 'curie-researcher',
        title: 'Investigador Curie',
        description: 'Lograste 5 hipótesis con alta confianza científica',
        coinsBonus: 50
      });
    }

    // "Master de Hipótesis": 10 hipótesis perfectas
    const masterHypothesis = await this.checkMasterHypothesisAchievement(studentId);
    if (masterHypothesis) {
      achievements.push({
        id: 'hypothesis-master',
        title: 'Master de Hipótesis',
        description: 'Alcanzaste 10 hipótesis con puntuación perfecta',
        coinsBonus: 150
      });
    }

    // "Velocista Científico": < 8 minutos
    if (hypothesis.completionTimeSeconds < 480 && hypothesis.validationStatus === 'valid') {
      achievements.push({
        id: 'speed-scientist',
        title: 'Velocista Científico',
        description: 'Completaste una hipótesis válida en menos de 8 minutos',
        coinsBonus: 30
      });
    }

    // "Evidencia Sólida": 6 evidencias relevantes
    if (hypothesis.evidence.length === 6) {
      achievements.push({
        id: 'solid-evidence',
        title: 'Evidencia Sólida',
        description: 'Recopilaste 6 evidencias relevantes para tu hipótesis',
        coinsBonus: 20
      });
    }

    // Guardar logros en base de datos si hay nuevos
    if (achievements.length > 0) {
      await this.saveAchievements(studentId, achievements);
    }

    return achievements;
  }

  private async isFirstValidHypothesis(studentId: string): Promise<boolean> {
    const result = await db.query(`
      SELECT COUNT(*) as count
      FROM student_hypotheses
      WHERE student_id = $1 AND validation_status = 'valid'
    `, [studentId]);

    return parseInt(result.rows[0].count) === 1;
  }

  private async checkCurieResearcherAchievement(studentId: string): Promise<boolean> {
    const result = await db.query(`
      SELECT COUNT(*) as count
      FROM student_hypotheses
      WHERE student_id = $1
        AND validation_status = 'valid'
        AND (fact_check_result->>'confidence')::float >= 0.7
    `, [studentId]);

    const count = parseInt(result.rows[0].count);

    // Verificar si ya tiene el logro
    const hasAchievement = await this.hasAchievement(studentId, 'curie-researcher');

    return count >= 5 && !hasAchievement;
  }

  private async checkMasterHypothesisAchievement(studentId: string): Promise<boolean> {
    const result = await db.query(`
      SELECT COUNT(*) as count
      FROM student_hypotheses
      WHERE student_id = $1
        AND score >= 180
        AND (structure_quality->>'overall')::float >= 0.95
    `, [studentId]);

    const count = parseInt(result.rows[0].count);
    const hasAchievement = await this.hasAchievement(studentId, 'hypothesis-master');

    return count >= 10 && !hasAchievement;
  }

  private async hasAchievement(studentId: string, achievementId: string): Promise<boolean> {
    const result = await db.query(`
      SELECT COUNT(*) as count
      FROM student_achievements
      WHERE student_id = $1 AND achievement_id = $2
    `, [studentId, achievementId]);

    return parseInt(result.rows[0].count) > 0;
  }

  private async saveAchievements(
    studentId: string,
    achievements: Array<any>
  ): Promise<void> {
    for (const achievement of achievements) {
      await db.query(`
        INSERT INTO student_achievements (student_id, achievement_id, title, description, coins_bonus)
        VALUES ($1, $2, $3, $4, $5)
        ON CONFLICT (student_id, achievement_id) DO NOTHING
      `, [
        studentId,
        achievement.id,
        achievement.title,
        achievement.description,
        achievement.coinsBonus
      ]);
    }
  }
}
```

### Componente Frontend

```typescript
// components/educational/HypothesisBuilder.tsx
import React, { useState, useEffect } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { useTimer } from '../../hooks/useTimer';
import { useHypothesis } from '../../hooks/useHypothesis';
import { DragDropContext, Droppable, Draggable } from 'react-beautiful-dnd';

interface HypothesisFormData {
  condition: string;
  prediction: string;
  reasoning: string;
}

interface Evidence {
  id: string;
  textSnippet: string;
  relevance: number;
  source: string;
  priority: 'high' | 'medium' | 'low';
}

export const HypothesisBuilder: React.FC<{ scenarioId: string }> = ({ scenarioId }) => {
  const [hypothesis, setHypothesis] = useState<HypothesisFormData>({
    condition: '',
    prediction: '',
    reasoning: ''
  });
  const [evidence, setEvidence] = useState<Evidence[]>([]);
  const [isValidating, setIsValidating] = useState(false);
  const [validationResult, setValidationResult] = useState<any>(null);
  const [showFeedback, setShowFeedback] = useState(false);

  const { timeLeft, formatTime, isExpired } = useTimer(15 * 60); // 15 minutos
  const { scenario, loadScenario, validateHypothesis } = useHypothesis();

  useEffect(() => {
    loadScenario(scenarioId);
  }, [scenarioId]);

  useEffect(() => {
    if (isExpired) {
      handleAutoSubmit();
    }
  }, [isExpired]);

  const handleHypothesisChange = (
    field: keyof HypothesisFormData,
    value: string
  ) => {
    setHypothesis(prev => ({ ...prev, [field]: value }));
  };

  const addEvidence = (textSnippet: string, source: string) => {
    const newEvidence: Evidence = {
      id: `evidence-${Date.now()}`,
      textSnippet,
      relevance: 3,
      source,
      priority: 'medium'
    };
    setEvidence(prev => [...prev, newEvidence]);
  };

  const updateEvidence = (id: string, updates: Partial<Evidence>) => {
    setEvidence(prev =>
      prev.map(e => e.id === id ? { ...e, ...updates } : e)
    );
  };

  const removeEvidence = (id: string) => {
    setEvidence(prev => prev.filter(e => e.id !== id));
  };

  const handleDragEnd = (result: any) => {
    if (!result.destination) return;

    const items = Array.from(evidence);
    const [reorderedItem] = items.splice(result.source.index, 1);
    items.splice(result.destination.index, 0, reorderedItem);

    // Actualizar prioridad basada en nueva posición
    const updatedItems = items.map((item, index) => ({
      ...item,
      priority: index < 2 ? 'high' : index < 4 ? 'medium' : 'low'
    }));

    setEvidence(updatedItems as Evidence[]);
  };

  const handleSubmitHypothesis = async () => {
    if (!isFormValid()) return;

    setIsValidating(true);

    try {
      const startTime = Date.now();
      const result = await validateHypothesis({
        hypothesis,
        evidence,
        scenarioId
      });

      setValidationResult(result);
      setShowFeedback(true);
    } catch (error) {
      console.error('Error validating hypothesis:', error);
      alert('Error al validar hipótesis. Intenta nuevamente.');
    } finally {
      setIsValidating(false);
    }
  };

  const handleAutoSubmit = async () => {
    if (hypothesis.condition || hypothesis.prediction || hypothesis.reasoning) {
      await handleSubmitHypothesis();
    }
  };

  const isFormValid = (): boolean => {
    return (
      hypothesis.condition.length >= 20 &&
      hypothesis.prediction.length >= 20 &&
      hypothesis.reasoning.length >= 30 &&
      evidence.length >= 2
    );
  };

  const getTimeAlertClass = (): string => {
    if (timeLeft <= 30) return 'text-red-600 animate-pulse';
    if (timeLeft <= 120) return 'text-orange-500';
    if (timeLeft <= 300) return 'text-yellow-600';
    return 'text-gray-700';
  };

  if (!scenario) {
    return <div className="flex justify-center items-center h-64">
      <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600"></div>
    </div>;
  }

  return (
    <div className="hypothesis-builder max-w-6xl mx-auto p-6">
      {/* Header con timer */}
      <div className="flex justify-between items-center mb-6">
        <h1 className="text-3xl font-bold text-gray-800">
          🔬 Construcción de Hipótesis
        </h1>
        <div className={`text-2xl font-mono font-bold ${getTimeAlertClass()}`}>
          ⏱ {formatTime(timeLeft)}
        </div>
      </div>

      {/* Método Científico - Progress */}
      <div className="method-steps flex justify-between mb-8 p-4 bg-gradient-to-r from-blue-50 to-purple-50 rounded-lg">
        {[
          { num: 1, label: 'Observación', active: true },
          { num: 2, label: 'Pregunta', active: true },
          { num: 3, label: 'Hipótesis', active: true, current: true },
          { num: 4, label: 'Experimentación', active: false },
          { num: 5, label: 'Conclusión', active: false }
        ].map(step => (
          <div key={step.num} className="flex flex-col items-center">
            <div className={`
              w-12 h-12 rounded-full flex items-center justify-center font-bold
              ${step.active ? 'bg-blue-600 text-white' : 'bg-gray-300 text-gray-600'}
              ${step.current ? 'ring-4 ring-blue-300 animate-pulse' : ''}
            `}>
              {step.num}
            </div>
            <span className={`mt-2 text-sm ${step.active ? 'text-gray-800 font-semibold' : 'text-gray-500'}`}>
              {step.label}
            </span>
          </div>
        ))}
      </div>

      {/* Escenario Científico */}
      <div className="scenario-card mb-8 p-6 bg-white border-2 border-blue-200 rounded-lg shadow-md">
        <h2 className="text-xl font-bold text-blue-800 mb-3">📖 Escenario Científico</h2>
        <h3 className="text-lg font-semibold text-gray-700 mb-2">{scenario.title}</h3>
        <p className="text-gray-600 mb-4 leading-relaxed">{scenario.context}</p>

        <div className="flex items-center gap-4 text-sm text-gray-500">
          <span>📅 {scenario.dateRange.from} - {scenario.dateRange.to}</span>
          <span>•</span>
          <span>🔑 Variables: {scenario.keyElements.join(', ')}</span>
        </div>
      </div>

      {/* Formulario de Hipótesis */}
      <div className="hypothesis-form mb-8 space-y-6">
        <h2 className="text-xl font-bold text-gray-800">📝 Formula tu Hipótesis</h2>

        {/* Si (Condición) */}
        <div className="form-section">
          <label className="block text-lg font-semibold text-gray-700 mb-2">
            Si (Condición):
            <span className="text-sm font-normal text-gray-500 ml-2">
              {hypothesis.condition.length}/200
            </span>
          </label>
          <textarea
            value={hypothesis.condition}
            onChange={(e) => handleHypothesisChange('condition', e.target.value)}
            placeholder="Ej: Si Marie Curie separaba químicamente los minerales de pechblenda..."
            maxLength={200}
            rows={3}
            className="w-full p-4 border-2 border-gray-300 rounded-lg focus:border-blue-500 focus:ring-2 focus:ring-blue-200 transition"
          />
        </div>

        {/* Entonces (Predicción) */}
        <div className="form-section">
          <label className="block text-lg font-semibold text-gray-700 mb-2">
            Entonces (Predicción):
            <span className="text-sm font-normal text-gray-500 ml-2">
              {hypothesis.prediction.length}/200
            </span>
          </label>
          <textarea
            value={hypothesis.prediction}
            onChange={(e) => handleHypothesisChange('prediction', e.target.value)}
            placeholder="Ej: entonces encontraría elementos más radiactivos que el uranio puro..."
            maxLength={200}
            rows={3}
            className="w-full p-4 border-2 border-gray-300 rounded-lg focus:border-blue-500 focus:ring-2 focus:ring-blue-200 transition"
          />
        </div>

        {/* Porque (Razonamiento) */}
        <div className="form-section">
          <label className="block text-lg font-semibold text-gray-700 mb-2">
            Porque (Razonamiento):
            <span className="text-sm font-normal text-gray-500 ml-2">
              {hypothesis.reasoning.length}/300
            </span>
          </label>
          <textarea
            value={hypothesis.reasoning}
            onChange={(e) => handleHypothesisChange('reasoning', e.target.value)}
            placeholder="Ej: porque la radiación total proviene de todos los elementos radiactivos presentes, no solo del uranio conocido..."
            maxLength={300}
            rows={4}
            className="w-full p-4 border-2 border-gray-300 rounded-lg focus:border-blue-500 focus:ring-2 focus:ring-blue-200 transition"
          />
        </div>
      </div>

      {/* Sección de Evidencia */}
      <div className="evidence-section mb-8">
        <div className="flex justify-between items-center mb-4">
          <h2 className="text-xl font-bold text-gray-800">
            📚 Evidencia Recopilada: {evidence.length}/6
          </h2>
          <button
            onClick={() => {/* Abrir modal de selección de evidencia */}}
            className="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition"
          >
            + Añadir Evidencia
          </button>
        </div>

        <DragDropContext onDragEnd={handleDragEnd}>
          <Droppable droppableId="evidence-list">
            {(provided) => (
              <div
                {...provided.droppableProps}
                ref={provided.innerRef}
                className="space-y-3"
              >
                {evidence.map((item, index) => (
                  <Draggable key={item.id} draggableId={item.id} index={index}>
                    {(provided, snapshot) => (
                      <div
                        ref={provided.innerRef}
                        {...provided.draggableProps}
                        {...provided.dragHandleProps}
                        className={`
                          p-4 border-2 rounded-lg transition
                          ${snapshot.isDragging ? 'border-blue-500 shadow-lg' : 'border-gray-300'}
                          ${item.priority === 'high' ? 'bg-green-50' :
                            item.priority === 'medium' ? 'bg-yellow-50' : 'bg-gray-50'}
                        `}
                      >
                        <div className="flex items-start gap-4">
                          <div className="text-2xl">🔹</div>
                          <div className="flex-1">
                            <p className="text-gray-700">{item.textSnippet}</p>
                            <div className="flex items-center gap-4 mt-2">
                              <div className="flex items-center gap-1">
                                {[1, 2, 3, 4, 5].map(star => (
                                  <button
                                    key={star}
                                    onClick={() => updateEvidence(item.id, { relevance: star })}
                                    className={`text-lg ${star <= item.relevance ? 'text-yellow-500' : 'text-gray-300'}`}
                                  >
                                    ⭐
                                  </button>
                                ))}
                              </div>
                              <span className={`
                                px-2 py-1 rounded text-xs font-semibold
                                ${item.priority === 'high' ? 'bg-green-200 text-green-800' :
                                  item.priority === 'medium' ? 'bg-yellow-200 text-yellow-800' :
                                  'bg-gray-200 text-gray-800'}
                              `}>
                                {item.priority === 'high' ? 'Alta' :
                                 item.priority === 'medium' ? 'Media' : 'Baja'}
                              </span>
                            </div>
                          </div>
                          <button
                            onClick={() => removeEvidence(item.id)}
                            className="text-red-500 hover:text-red-700"
                          >
                            ✕
                          </button>
                        </div>
                      </div>
                    )}
                  </Draggable>
                ))}
                {provided.placeholder}
              </div>
            )}
          </Droppable>
        </DragDropContext>

        {evidence.length < 2 && (
          <p className="text-orange-600 text-sm mt-2">
            ⚠️ Necesitas al menos 2 evidencias para validar tu hipótesis
          </p>
        )}
      </div>

      {/* Botones de acción */}
      <div className="flex gap-4 justify-center">
        <button
          onClick={() => {/* Guardar borrador */}}
          className="px-6 py-3 bg-gray-300 text-gray-700 rounded-lg hover:bg-gray-400 transition font-semibold"
        >
          💾 Guardar Borrador
        </button>

        <button
          onClick={handleSubmitHypothesis}
          disabled={!isFormValid() || isValidating}
          className={`
            px-8 py-3 rounded-lg font-semibold transition
            ${isFormValid() && !isValidating
              ? 'bg-blue-600 text-white hover:bg-blue-700'
              : 'bg-gray-300 text-gray-500 cursor-not-allowed'}
          `}
        >
          {isValidating ? (
            <>
              <span className="inline-block animate-spin mr-2">⚙️</span>
              Validando...
            </>
          ) : (
            '🔬 Validar Hipótesis con IA'
          )}
        </button>
      </div>

      {/* Puntuación potencial */}
      <div className="mt-4 text-center">
        <p className="text-gray-600">
          💰 Puntuación potencial: <span className="font-bold text-green-600">25-50 ML Coins</span>
        </p>
      </div>

      {/* Modal de Resultados */}
      <AnimatePresence>
        {showFeedback && validationResult && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50"
            onClick={() => setShowFeedback(false)}
          >
            <motion.div
              initial={{ scale: 0.8, y: 50 }}
              animate={{ scale: 1, y: 0 }}
              exit={{ scale: 0.8, y: 50 }}
              className="bg-white rounded-2xl p-8 max-w-3xl max-h-[90vh] overflow-y-auto"
              onClick={(e) => e.stopPropagation()}
            >
              {/* Contenido del modal de resultados */}
              <h2 className="text-3xl font-bold text-center mb-6">
                {validationResult.score >= 150 ? '🎉' : validationResult.score >= 120 ? '👏' : '💪'}
                {' '}Resultados de Validación
              </h2>

              {/* Puntuación */}
              <div className="text-center mb-8">
                <div className="text-6xl font-bold text-blue-600 mb-2">
                  {validationResult.mlCoinsAwarded}
                </div>
                <div className="text-xl text-gray-600">ML Coins Ganados</div>
              </div>

              {/* Fact Check Result */}
              {validationResult.factCheckResult && (
                <div className="mb-6 p-4 bg-blue-50 border-2 border-blue-200 rounded-lg">
                  <h3 className="font-bold text-lg mb-2">🔍 Verificación Científica</h3>
                  <p className="text-gray-700 mb-2">{validationResult.feedback.factCheck}</p>
                  <div className="flex items-center gap-2 text-sm text-gray-600">
                    <span>Verificado por: {validationResult.factCheckResult.verifiedBy}</span>
                    <span>•</span>
                    <span>Confianza: {Math.round(validationResult.factCheckResult.confidence * 100)}%</span>
                  </div>
                </div>
              )}

              {/* Feedback detallado */}
              <div className="space-y-4 mb-6">
                <div className="p-4 bg-gray-50 rounded-lg">
                  <h4 className="font-semibold mb-2">📐 Estructura</h4>
                  <p className="text-gray-700">{validationResult.feedback.structure}</p>
                </div>

                <div className="p-4 bg-gray-50 rounded-lg">
                  <h4 className="font-semibold mb-2">📚 Evidencia</h4>
                  <p className="text-gray-700">{validationResult.feedback.evidence}</p>
                </div>

                {validationResult.feedback.suggestions.length > 0 && (
                  <div className="p-4 bg-yellow-50 border-2 border-yellow-200 rounded-lg">
                    <h4 className="font-semibold mb-2">💡 Sugerencias de Mejora</h4>
                    <ul className="list-disc list-inside space-y-1">
                      {validationResult.feedback.suggestions.map((suggestion: string, i: number) => (
                        <li key={i} className="text-gray-700">{suggestion}</li>
                      ))}
                    </ul>
                  </div>
                )}
              </div>

              {/* Logros desbloqueados */}
              {validationResult.achievements && validationResult.achievements.length > 0 && (
                <div className="mb-6 p-4 bg-gradient-to-r from-yellow-100 to-orange-100 border-2 border-yellow-400 rounded-lg">
                  <h3 className="font-bold text-lg mb-3">🏆 ¡Logros Desbloqueados!</h3>
                  {validationResult.achievements.map((achievement: any) => (
                    <div key={achievement.id} className="flex items-center gap-3 mb-2">
                      <span className="text-2xl">🎖️</span>
                      <div>
                        <div className="font-semibold">{achievement.title}</div>
                        <div className="text-sm text-gray-600">{achievement.description}</div>
                        <div className="text-sm text-green-600 font-semibold">
                          +{achievement.coinsBonus} ML Coins
                        </div>
                      </div>
                    </div>
                  ))}
                </div>
              )}

              {/* Botones */}
              <div className="flex gap-4">
                <button
                  onClick={() => setShowFeedback(false)}
                  className="flex-1 px-6 py-3 bg-gray-300 text-gray-700 rounded-lg hover:bg-gray-400 transition font-semibold"
                >
                  Ver Historial
                </button>
                <button
                  onClick={() => {
                    setShowFeedback(false);
                    // Cargar nuevo escenario
                  }}
                  className="flex-1 px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition font-semibold"
                >
                  Nuevo Escenario
                </button>
              </div>
            </motion.div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
};
```

### API Endpoints

```typescript
// Backend: routes/hypothesis.routes.ts
import { Router } from 'express';
import { authenticate } from '../middleware/auth.middleware';
import { rateLimit } from '../middleware/rate-limit.middleware';
import { HypothesisValidationService } from '../services/hypothesis-validation.service';
import { ScenarioService } from '../services/scenario.service';

const router = Router();
const hypothesisService = new HypothesisValidationService();
const scenarioService = new ScenarioService();

/**
 * GET /api/educational/hypothesis/scenario/:scenarioId
 * Obtiene un escenario científico específico
 */
router.get(
  '/api/educational/hypothesis/scenario/:scenarioId',
  authenticate,
  async (req, res) => {
    try {
      const { scenarioId } = req.params;
      const scenario = await scenarioService.getScenario(scenarioId);

      if (!scenario) {
        return res.status(404).json({
          success: false,
          message: 'Escenario no encontrado'
        });
      }

      res.json({
        success: true,
        data: scenario
      });
    } catch (error) {
      console.error('Error fetching scenario:', error);
      res.status(500).json({
        success: false,
        message: 'Error al obtener escenario'
      });
    }
  }
);

/**
 * GET /api/educational/hypothesis/scenarios
 * Lista todos los escenarios disponibles
 */
router.get(
  '/api/educational/hypothesis/scenarios',
  authenticate,
  async (req, res) => {
    try {
      const { difficulty, limit = 10 } = req.query;

      const scenarios = await scenarioService.listScenarios({
        difficulty: difficulty as string,
        limit: parseInt(limit as string)
      });

      res.json({
        success: true,
        data: scenarios
      });
    } catch (error) {
      console.error('Error listing scenarios:', error);
      res.status(500).json({
        success: false,
        message: 'Error al listar escenarios'
      });
    }
  }
);

/**
 * POST /api/educational/hypothesis/validate
 * Valida una hipótesis con Fact Check API
 */
router.post(
  '/api/educational/hypothesis/validate',
  authenticate,
  rateLimit({ windowMs: 60000, max: 20 }), // 20 validaciones por minuto
  async (req, res) => {
    try {
      const { hypothesis, evidence, scenarioId } = req.body;
      const studentId = req.user.id;

      // Validar input
      if (!hypothesis?.condition || !hypothesis?.prediction || !hypothesis?.reasoning) {
        return res.status(400).json({
          success: false,
          message: 'Hipótesis incompleta. Se requieren condición, predicción y razonamiento.'
        });
      }

      if (!evidence || evidence.length < 2) {
        return res.status(400).json({
          success: false,
          message: 'Se requieren al menos 2 evidencias.'
        });
      }

      // Calcular tiempo de completación
      const session = await getActiveSession(studentId, scenarioId);
      const completionTimeSeconds = Math.floor((Date.now() - session.startTime) / 1000);

      // 1. Validar estructura
      const structureValidation = hypothesisService.validateStructure(hypothesis);

      // 2. Validar con Fact Check API
      const factCheckResult = await hypothesisService.factCheckService.validateHypothesisWithFactCheck({
        id: '',
        studentId,
        scenarioId,
        structure: hypothesis,
        evidence,
        validationStatus: 'pending',
        structureQuality: structureValidation,
        score: 0,
        completionTimeSeconds: 0,
        attempts: 1,
        createdAt: new Date(),
        updatedAt: new Date()
      });

      // 3. Evaluar evidencia
      const evidenceStrength = hypothesisService.evaluateEvidenceStrength(evidence);

      // 4. Calcular puntuación
      const score = hypothesisService.calculateScore(
        structureValidation.overall,
        evidenceStrength,
        factCheckResult?.confidence || 0,
        completionTimeSeconds
      );

      const mlCoinsAwarded = hypothesisService.scoreToMLCoins(score);

      // 5. Calcular bonuses
      const bonuses = [];

      if (structureValidation.overall >= 0.8) {
        bonuses.push({ type: 'structure', amount: 10, reason: 'Estructura excelente' });
      }

      if (evidenceStrength >= 0.8) {
        bonuses.push({ type: 'evidence', amount: 10, reason: 'Evidencia sólida' });
      }

      if (factCheckResult && factCheckResult.confidence >= 0.8) {
        bonuses.push({ type: 'factcheck', amount: 15, reason: 'Verificación científica exitosa' });
      }

      if (completionTimeSeconds < 480) { // < 8 min
        bonuses.push({ type: 'time', amount: 10, reason: 'Completado rápidamente' });
      }

      // 6. Guardar hipótesis
      const hypothesisId = await hypothesisService.saveHypothesis(
        studentId,
        scenarioId,
        hypothesis,
        evidence,
        structureValidation,
        factCheckResult,
        score,
        completionTimeSeconds
      );

      // 7. Verificar logros
      const achievements = await hypothesisService.checkAndAwardAchievements(
        studentId,
        {
          id: hypothesisId,
          studentId,
          scenarioId,
          structure: hypothesis,
          evidence,
          validationStatus: structureValidation.overall >= 0.75 && (factCheckResult?.confidence || 0) >= 0.75
            ? 'valid'
            : 'partially_valid',
          factCheckResult,
          structureQuality: structureValidation,
          score,
          completionTimeSeconds,
          attempts: 1,
          createdAt: new Date(),
          updatedAt: new Date()
        }
      );

      // 8. Actualizar ML Coins del estudiante
      let totalCoins = mlCoinsAwarded;
      bonuses.forEach(b => totalCoins += b.amount);
      achievements.forEach(a => totalCoins += a.coinsBonus);

      await updateStudentCoins(studentId, totalCoins);

      // 9. Generar feedback
      const feedback = hypothesisService.generateFeedback(
        structureValidation,
        factCheckResult,
        evidenceStrength
      );

      res.json({
        success: true,
        data: {
          hypothesisId,
          structureValidation,
          factCheckResult,
          evidenceStrength,
          score,
          mlCoinsAwarded: totalCoins,
          bonuses,
          feedback,
          achievements,
          timeBonus: completionTimeSeconds < 480 ? 10 : 0
        }
      });

    } catch (error) {
      console.error('Error validating hypothesis:', error);
      res.status(500).json({
        success: false,
        message: 'Error al validar hipótesis'
      });
    }
  }
);

/**
 * GET /api/educational/hypothesis/history
 * Historial de hipótesis del estudiante
 */
router.get(
  '/api/educational/hypothesis/history',
  authenticate,
  async (req, res) => {
    try {
      const studentId = req.user.id;
      const { scenarioId, minScore, validationStatus, limit = 50 } = req.query;

      const filters: any = {};
      if (scenarioId) filters.scenarioId = scenarioId;
      if (minScore) filters.minScore = parseInt(minScore as string);
      if (validationStatus) filters.validationStatus = validationStatus;

      const history = await hypothesisService.getStudentHistory(studentId, filters);

      // Calcular estadísticas
      const stats = {
        totalHypotheses: history.length,
        validCount: history.filter(h => h.validationStatus === 'valid').length,
        averageScore: history.length > 0
          ? Math.round(history.reduce((sum, h) => sum + h.score, 0) / history.length)
          : 0,
        averageConfidence: history.length > 0
          ? history
              .filter(h => h.factCheckResult)
              .reduce((sum, h) => sum + (h.factCheckResult?.confidence || 0), 0) / history.length
          : 0,
        bestScore: history.length > 0 ? Math.max(...history.map(h => h.score)) : 0
      };

      res.json({
        success: true,
        data: {
          history: history.slice(0, parseInt(limit as string)),
          stats
        }
      });
    } catch (error) {
      console.error('Error fetching hypothesis history:', error);
      res.status(500).json({
        success: false,
        message: 'Error al obtener historial'
      });
    }
  }
);

/**
 * POST /api/educational/hypothesis/draft/save
 * Guarda un borrador de hipótesis
 */
router.post(
  '/api/educational/hypothesis/draft/save',
  authenticate,
  async (req, res) => {
    try {
      const { scenarioId, hypothesis, evidence } = req.body;
      const studentId = req.user.id;

      // Guardar en Redis con TTL de 24 horas
      const draftKey = `hypothesis:draft:${studentId}:${scenarioId}`;
      await redis.setex(draftKey, 86400, JSON.stringify({ hypothesis, evidence, savedAt: Date.now() }));

      res.json({
        success: true,
        message: 'Borrador guardado exitosamente'
      });
    } catch (error) {
      console.error('Error saving draft:', error);
      res.status(500).json({
        success: false,
        message: 'Error al guardar borrador'
      });
    }
  }
);

/**
 * GET /api/educational/hypothesis/draft/:scenarioId
 * Recupera un borrador guardado
 */
router.get(
  '/api/educational/hypothesis/draft/:scenarioId',
  authenticate,
  async (req, res) => {
    try {
      const { scenarioId } = req.params;
      const studentId = req.user.id;

      const draftKey = `hypothesis:draft:${studentId}:${scenarioId}`;
      const draft = await redis.get(draftKey);

      if (!draft) {
        return res.status(404).json({
          success: false,
          message: 'No hay borrador guardado'
        });
      }

      res.json({
        success: true,
        data: JSON.parse(draft)
      });
    } catch (error) {
      console.error('Error fetching draft:', error);
      res.status(500).json({
        success: false,
        message: 'Error al recuperar borrador'
      });
    }
  }
);

// Helper functions
async function getActiveSession(studentId: string, scenarioId: string) {
  // Implementar lógica para obtener sesión activa
  return { startTime: Date.now() - 600000 }; // Mock: 10 minutos atrás
}

async function updateStudentCoins(studentId: string, coins: number) {
  await db.query(`
    UPDATE students
    SET ml_coins = ml_coins + $1
    WHERE id = $2
  `, [coins, studentId]);

  // Registrar transacción
  await db.query(`
    INSERT INTO coin_transactions (student_id, amount, type, source, created_at)
    VALUES ($1, $2, 'earned', 'hypothesis_validation', NOW())
  `, [studentId, coins]);
}

export default router;
```

### Wireframe ASCII

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  🔬 CONSTRUCCIÓN DE HIPÓTESIS - Experimento del Radio            ⏱ 13:20    │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                               │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│  │ Método Científico - Tu Progreso:                                      │  │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│                                                                               │
│      ●━━━━━●━━━━━●━━━━━○━━━━━○                                             │
│      ✓       ✓       ⚡                                                      │
│   Observar  Preguntar  HIPÓTESIS  Experimentar  Concluir                    │
│                                                                               │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│                                                                               │
│  📖 Escenario Científico:                                                    │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │ DESCUBRIMIENTO DEL POLONIO Y EL RADIO (1898-1902)                    │  │
│  │                                                                       │  │
│  │ En 1898, Marie Curie observó un fenómeno intrigante: algunos         │  │
│  │ minerales de uranio, particularmente la pechblenda, emitían una      │  │
│  │ radiación más intensa que el uranio puro. Esta observación la        │  │
│  │ llevó a sospechar la existencia de nuevos elementos radiactivos      │  │
│  │ desconocidos en el mineral. Junto con Pierre Curie, inició un        │  │
│  │ arduo proceso de separación química procesando toneladas de          │  │
│  │ pechblenda para aislar estas sustancias misteriosas.                 │  │
│  │                                                                       │  │
│  │ 📅 Periodo: Julio 1898 - Diciembre 1902                              │  │
│  │ 🔑 Variables clave: pechblenda, radiación, separación química        │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                                                               │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│                                                                               │
│  📝 Formula tu Hipótesis Científica:                                         │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │ Si (Condición):                                           [185/200]   │  │
│  │ ┌─────────────────────────────────────────────────────────────────┐  │  │
│  │ │ Si los minerales de pechblenda contienen elementos              │  │  │
│  │ │ radiactivos desconocidos además del uranio                      │  │  │
│  │ └─────────────────────────────────────────────────────────────────┘  │  │
│  │                                                                       │  │
│  │ Entonces (Predicción):                                    [192/200]   │  │
│  │ ┌─────────────────────────────────────────────────────────────────┐  │  │
│  │ │ entonces al realizar una separación química sistemática,        │  │  │
│  │ │ obtendremos fracciones con radiación superior al uranio puro    │  │  │
│  │ └─────────────────────────────────────────────────────────────────┘  │  │
│  │                                                                       │  │
│  │ Porque (Razonamiento):                                    [285/300]   │  │
│  │ ┌─────────────────────────────────────────────────────────────────┐  │  │
│  │ │ porque la radiación total emitida por un mineral es la suma     │  │  │
│  │ │ de las radiaciones de todos sus elementos radiactivos, y si     │  │  │
│  │ │ existen elementos más radiactivos que el uranio, estos          │  │  │
│  │ │ producirán lecturas más altas en el electrómetro               │  │  │
│  │ └─────────────────────────────────────────────────────────────────┘  │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                                                               │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│                                                                               │
│  📚 Evidencia Recopilada: 4/6                         [+ Añadir Evidencia]  │
│  ┌───────────────────────────────────────────────────────────────────────┐  │
│  │ 🟢 ALTA    │ 🔹 "La pechblenda emite radiación 4 veces mayor que      │  │
│  │             el uranio puro" ⭐⭐⭐⭐⭐                                  │  │
│  ├───────────────────────────────────────────────────────────────────────┤  │
│  │ 🟢 ALTA    │ 🔹 "Marie Curie desarrolló un método de fraccionamiento  │  │
│  │             químico sistemático" ⭐⭐⭐⭐⭐                             │  │
│  ├───────────────────────────────────────────────────────────────────────┤  │
│  │ 🟡 MEDIA   │ 🔹 "El polonio fue aislado en julio de 1898"            │  │
│  │             ⭐⭐⭐⭐☆                                                    │  │
│  ├───────────────────────────────────────────────────────────────────────┤  │
│  │ 🟡 MEDIA   │ 🔹 "El radio resultó ser un millón de veces más         │  │
│  │             radiactivo que el uranio" ⭐⭐⭐⭐☆                        │  │
│  └───────────────────────────────────────────────────────────────────────┘  │
│                                                                               │
│  💡 Tip: Arrastra las evidencias para reorganizarlas por prioridad           │
│                                                                               │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│                                                                               │
│                  [💾 Guardar Borrador]   [🔬 Validar Hipótesis con IA]      │
│                                                                               │
│  💰 Puntuación Potencial: 35-45 ML Coins                                     │
│  📊 Calidad Actual: Estructura 85% • Evidencia 80% • Testabilidad 90%       │
│                                                                               │
└─────────────────────────────────────────────────────────────────────────────┘

     ┌─────────────────────────────────────────────────────────────┐
     │         🎉 RESULTADOS DE VALIDACIÓN CIENTÍFICA              │
     ├─────────────────────────────────────────────────────────────┤
     │                                                             │
     │                        42 ML COINS                          │
     │                    ══════════════                           │
     │                                                             │
     │  🔍 Verificación Científica con IA:                        │
     │  ┌───────────────────────────────────────────────────────┐ │
     │  │ ✅ Tu hipótesis coincide con hechos históricos        │ │
     │  │    verificados sobre los experimentos de Marie Curie  │ │
     │  │                                                        │ │
     │  │ Verificado por: Wikipedia Science Review              │ │
     │  │ Confianza: 92%                                        │ │
     │  │ Rating: Verdadero                                     │ │
     │  └───────────────────────────────────────────────────────┘ │
     │                                                             │
     │  📊 Evaluación Detallada:                                  │
     │  ┌───────────────────────────────────────────────────────┐ │
     │  │ Claridad:        ████████████████░░ 85%              │ │
     │  │ Especificidad:   ███████████████░░░ 78%              │ │
     │  │ Testabilidad:    █████████████████░ 92%              │ │
     │  │ Evidencia:       ███████████████░░░ 80%              │ │
     │  └───────────────────────────────────────────────────────┘ │
     │                                                             │
     │  💰 Desglose de Puntuación:                                │
     │  • Base:              25 ML Coins                          │
     │  • Estructura:        +10 ML (Excelente)                   │
     │  • Fact Check:        +15 ML (Alta confianza)              │
     │  • Evidencia:         +10 ML (Bien fundamentada)           │
     │  • Tiempo:            +7 ML (13:20 minutos)                │
     │                      ──────────────                        │
     │  TOTAL:              42 ML Coins                           │
     │                                                             │
     │  🏆 ¡LOGRO DESBLOQUEADO!                                   │
     │  ┌───────────────────────────────────────────────────────┐ │
     │  │ 🎖️ INVESTIGADOR CURIE                                 │ │
     │  │ Lograste 5 hipótesis con alta confianza científica    │ │
     │  │ +50 ML Coins Bonus                                    │ │
     │  └───────────────────────────────────────────────────────┘ │
     │                                                             │
     │  💡 Sugerencias de Mejora:                                 │
     │  • Incluye rangos numéricos específicos cuando sea posible │
     │  • Excelente uso de terminología científica                │
     │                                                             │
     │            [Ver Historial]    [Nuevo Escenario]            │
     │                                                             │
     └─────────────────────────────────────────────────────────────┘
```

### Fórmula de Puntuación

```typescript
/**
 * Fórmula completa de puntuación para hipótesis científicas
 *
 * Score Total = Base + Estructura + Evidencia + Fact Check + Tiempo
 * ML Coins = Score / 4
 */

function calculateHypothesisScore(
  structureQuality: number,    // 0-1 (promedio de clarity, specificity, testability)
  evidenceStrength: number,    // 0-1 (cantidad, relevancia, prioridad)
  factCheckConfidence: number, // 0-1 (de Google Fact Check API)
  completionTimeSeconds: number // Tiempo total de completación
): { score: number; mlCoins: number; breakdown: any } {

  // 1. Puntos base
  const basePoints = 100;

  // 2. Bonus por estructura (max 25 puntos)
  const structureBonus = Math.round(structureQuality * 25);

  // 3. Bonus por evidencia (max 15 puntos)
  const evidenceBonus = Math.round(evidenceStrength * 15);

  // 4. Bonus por fact check (max 30 puntos)
  const factCheckBonus = Math.round(factCheckConfidence * 30);

  // 5. Bonus por tiempo (max 20 puntos)
  const timeMinutes = completionTimeSeconds / 60;
  let timeBonus = 0;

  if (timeMinutes <= 8) {
    // Óptimo: ≤ 8 minutos
    timeBonus = 20;
  } else if (timeMinutes <= 12) {
    // Bueno: 8-12 minutos
    timeBonus = 20 - Math.round((timeMinutes - 8) * 2);
  } else if (timeMinutes <= 15) {
    // Aceptable: 12-15 minutos
    timeBonus = Math.max(0, 12 - Math.round((timeMinutes - 12) * 4));
  }
  // > 15 minutos: 0 puntos

  // Score total
  const totalScore = basePoints + structureBonus + evidenceBonus +
                     factCheckBonus + timeBonus;

  // Conversión a ML Coins (rango típico: 25-50 ML)
  const mlCoins = Math.round(totalScore / 4);

  return {
    score: totalScore,
    mlCoins,
    breakdown: {
      base: basePoints,
      structure: structureBonus,
      evidence: evidenceBonus,
      factCheck: factCheckBonus,
      time: timeBonus
    }
  };
}

/**
 * Ejemplos de puntuación:
 *
 * EXCELENTE (180 puntos = 45 ML Coins):
 * - Estructura: 0.9 → 22 pts
 * - Evidencia: 0.85 → 13 pts
 * - Fact Check: 0.95 → 28 pts
 * - Tiempo: 7 min → 20 pts
 * Total: 100 + 22 + 13 + 28 + 20 = 183 pts = 45 ML Coins
 *
 * BUENO (140 puntos = 35 ML Coins):
 * - Estructura: 0.75 → 19 pts
 * - Evidencia: 0.7 → 10 pts
 * - Fact Check: 0.7 → 21 pts
 * - Tiempo: 11 min → 14 pts
 * Total: 100 + 19 + 10 + 21 + 14 = 164 pts = 41 ML Coins
 *
 * ACEPTABLE (110 puntos = 27 ML Coins):
 * - Estructura: 0.6 → 15 pts
 * - Evidencia: 0.5 → 7 pts
 * - Fact Check: 0.5 → 15 pts
 * - Tiempo: 14 min → 8 pts
 * Total: 100 + 15 + 7 + 15 + 8 = 145 pts = 36 ML Coins
 */
```

---

## Dependencias

### Dependencias Técnicas
- **US-001-02**: Base de datos `gamilit_platform` (PostgreSQL)
- **US-002-01/02**: Sistema de autenticación JWT
- **US-004-02**: Sistema de ML Coins y transacciones
- **US-003-01**: Framework base de mecánicas educativas
- **Módulo 1 (EP003)**: Sistema de puntuación y gamificación base

### Dependencias Externas
- **Google Fact Check API**: Servicio principal de verificación científica
  - Requiere: API key válida
  - Rate limits: Verificar limits del plan
  - Documentación: https://developers.google.com/fact-check/tools/api
- **Wikipedia API** (Fallback): Backup cuando Fact Check API no disponible
- **Redis**: Cache de fact checks (7 días TTL)

### Servicios Backend
- Hypothesis Validation Service
- Hypothesis Fact Check Service
- Scenario Service
- Achievement Service

---

## Consideraciones de Seguridad

### Protección de API Keys
- Variables de entorno para `GOOGLE_FACT_CHECK_API_KEY`
- Rotación periódica de keys (cada 90 días)
- Nunca exponer keys en frontend
- Logs sin información sensible

### Rate Limiting
- **Por usuario**: 20 validaciones/minuto
- **Por IP**: 200 validaciones/hora
- **Global**: 10,000 validaciones/día (según plan de Google)
- Respuesta 429 con Retry-After header

### Validación de Input
- Sanitización de texto ingresado por usuarios
- Límites de longitud: 700 caracteres totales
- Escape de SQL injection en queries
- Validación de UUIDs en parámetros

### Cache de Seguridad
- Hash SHA-256 de claims para keys de cache
- TTL de 7 días para evitar datos obsoletos
- Invalidación manual si se detectan errores

---

## Performance

### Métricas Objetivo
- **Carga inicial**: < 1.5s (componente + escenario)
- **Validación completa**: < 3s en p95
- **Tiempo de respuesta API**: < 500ms (sin fact check externo)
- **Cache hit rate**: > 60% después de 1 semana

### Optimizaciones
- **Frontend**:
  - Debouncing de validación de estructura (1 segundo)
  - Lazy loading de evidencias
  - Optimistic UI updates

- **Backend**:
  - Cache Redis para fact checks (TTL 7 días)
  - Connection pooling para PostgreSQL
  - Índices en tablas: student_id, scenario_id, created_at, score

- **API Externa**:
  - Timeout de 5 segundos
  - Retry con exponential backoff (3 intentos)
  - Circuit breaker si tasa de error > 50%

### Monitoreo
- Log de tiempos de validación
- Alertas si p95 > 5s
- Dashboard con métricas de cache hit/miss
- Tracking de errores de Fact Check API

---

## Testing

### Tests Unitarios
```typescript
// hypothesis-validation.service.spec.ts
describe('HypothesisValidationService', () => {
  describe('validateStructure', () => {
    it('should validate complete hypothesis', () => {
      const result = service.validateStructure({
        condition: 'Si Marie Curie separaba químicamente la pechblenda',
        prediction: 'entonces obtendría elementos más radiactivos que el uranio',
        reasoning: 'porque la radiación total es la suma de todos los elementos presentes'
      });

      expect(result.isComplete).toBe(true);
      expect(result.overall).toBeGreaterThan(0.6);
    });

    it('should reject incomplete hypothesis', () => {
      const result = service.validateStructure({
        condition: 'Si',
        prediction: 'entonces',
        reasoning: ''
      });

      expect(result.isComplete).toBe(false);
    });
  });

  describe('calculateScore', () => {
    it('should calculate score with all bonuses', () => {
      const score = service.calculateScore(0.9, 0.85, 0.95, 420); // 7 min
      expect(score).toBeGreaterThan(170);
    });

    it('should penalize slow completion', () => {
      const score1 = service.calculateScore(0.8, 0.8, 0.8, 480); // 8 min
      const score2 = service.calculateScore(0.8, 0.8, 0.8, 900); // 15 min
      expect(score1).toBeGreaterThan(score2);
    });
  });
});
```

### Tests de Integración
```typescript
// hypothesis.routes.spec.ts
describe('POST /api/educational/hypothesis/validate', () => {
  it('should validate hypothesis and return results', async () => {
    const response = await request(app)
      .post('/api/educational/hypothesis/validate')
      .set('Authorization', `Bearer ${validToken}`)
      .send({
        hypothesis: {
          condition: 'Si los minerales contienen elementos desconocidos',
          prediction: 'entonces la radiación será mayor',
          reasoning: 'porque cada elemento aporta radiación'
        },
        evidence: [
          { textSnippet: 'La pechblenda emite...', relevance: 5, source: 'bio' },
          { textSnippet: 'Marie Curie observó...', relevance: 4, source: 'bio' }
        ],
        scenarioId: 'scenario-123'
      });

    expect(response.status).toBe(200);
    expect(response.body.success).toBe(true);
    expect(response.body.data.score).toBeGreaterThan(0);
    expect(response.body.data.mlCoinsAwarded).toBeGreaterThan(0);
  });

  it('should enforce rate limiting', async () => {
    for (let i = 0; i < 21; i++) {
      await request(app)
        .post('/api/educational/hypothesis/validate')
        .set('Authorization', `Bearer ${validToken}`)
        .send(validHypothesisData);
    }

    const response = await request(app)
      .post('/api/educational/hypothesis/validate')
      .set('Authorization', `Bearer ${validToken}`)
      .send(validHypothesisData);

    expect(response.status).toBe(429);
  });
});
```

### Tests E2E
```typescript
// hypothesis-builder.e2e.spec.ts
test.describe('Hypothesis Builder', () => {
  test('complete hypothesis validation flow', async ({ page }) => {
    await page.goto('/educational/hypothesis/scenario-123');

    // Esperar carga de escenario
    await expect(page.locator('h1')).toContainText('Construcción de Hipótesis');

    // Completar formulario
    await page.fill('textarea[placeholder*="condición"]',
      'Si los minerales de pechblenda contienen elementos radiactivos desconocidos');
    await page.fill('textarea[placeholder*="predicción"]',
      'entonces al separarlos químicamente obtendremos fracciones más radiactivas');
    await page.fill('textarea[placeholder*="razonamiento"]',
      'porque la radiación total es la suma de todos los elementos presentes');

    // Añadir evidencias
    await page.click('button:has-text("Añadir Evidencia")');
    // ... seleccionar evidencias

    // Validar
    await page.click('button:has-text("Validar Hipótesis")');

    // Verificar resultados
    await expect(page.locator('.validation-result')).toBeVisible();
    await expect(page.locator('text=ML Coins Ganados')).toBeVisible();
  });
});
```

---

## Progreso Actual

**Estado**: ⏳ Pendiente
**Implementación**: 0%
**Testing**: 0%

### Próximos Pasos
1. **Setup Inicial**:
   - [ ] Obtener y configurar Google Fact Check API key
   - [ ] Crear tablas PostgreSQL: `scientific_scenarios`, `student_hypotheses`, `fact_check_cache`
   - [ ] Configurar Redis para cache

2. **Backend Development**:
   - [ ] Implementar `HypothesisFactCheckService` con integración Google API
   - [ ] Desarrollar `HypothesisValidationService` con algoritmos de scoring
   - [ ] Crear `ScenarioService` y poblar base de datos con 8 escenarios de Marie Curie
   - [ ] Implementar endpoints REST

3. **Frontend Development**:
   - [ ] Desarrollar componente `HypothesisBuilder` con formulario guiado
   - [ ] Implementar sistema drag & drop para evidencias
   - [ ] Crear visualización del método científico
   - [ ] Desarrollar modal de resultados con animaciones

4. **Integration & Testing**:
   - [ ] Tests unitarios de servicios (target: 85% coverage)
   - [ ] Tests de integración de API endpoints
   - [ ] Tests E2E de flujo completo
   - [ ] Pruebas de carga con Fact Check API

5. **Deployment & Monitoring**:
   - [ ] Configurar rate limiting y circuit breakers
   - [ ] Setup de monitoring (tiempos de respuesta, errores API)
   - [ ] Documentación completa en Swagger
   - [ ] Capacitación a equipo QA

### Riesgos Identificados
- **Google Fact Check API**: Puede no tener suficiente cobertura de hechos históricos en español
  - *Mitigación*: Implementar fallback robusto con base de datos científica interna
- **Performance**: Validaciones lentas si API externa tiene alta latencia
  - *Mitigación*: Cache agresivo, timeouts cortos, circuit breaker
- **Complejidad del scoring**: Algoritmo puede ser muy estricto o laxo
  - *Mitigación*: Calibrar con datos de beta testing, ajustar pesos

---

## Notas Adicionales

### Datos de Escenarios Científicos
Se requiere crear al menos 8 escenarios basados en la vida y experimentos de Marie Curie:

1. **Descubrimiento de la Radioactividad de la Pechblenda** (1898)
2. **Aislamiento del Polonio** (Julio 1898)
3. **Descubrimiento del Radio** (Diciembre 1898)
4. **Procesamiento de Toneladas de Pechblenda** (1899-1902)
5. **Medición de la Radiación con Electrómetro** (1898-1900)
6. **Propiedades Químicas del Radio** (1902-1903)
7. **Producción de Radio Metálico Puro** (1910)
8. **Efectos de la Radiación en Organismos** (1903-1906)

### Referencias Históricas
- Biografía oficial de Marie Curie (Musée Curie)
- Papers originales de Marie y Pierre Curie (dominio público)
- Línea temporal de descubrimientos (Instituto Curie)
- Documentación científica verificada (Wikipedia, Encyclopedia Britannica)

### Internacionalización (i18n)
- Contenido actual en español
- Preparar para futura expansión:
  - Inglés (en)
  - Francés (fr) - idioma nativo de Marie Curie
  - Portugués (pt)

---

**Última actualización**: 2025-10-28
**Autor**: GAMILIT Development Team
**Revisores**: Product Owner, Tech Lead, Educational Content Specialist
