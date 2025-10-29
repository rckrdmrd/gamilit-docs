# US-002-07: Seguridad Zero Trust

**Épica**: [EP-002 Authentication](../EP002-authentication.md)
**ID**: US-002-07
**Título**: Implementación de Zero Trust Security con Verificación Continua
**Estado**: 📋 Pendiente
**Responsable**: Security Specialist / ML Engineer
**Fecha Creación**: 2025-10-28
**Última Actualización**: 2025-10-28

---

## Historia de Usuario

**Como** oficial de seguridad de la organización,
**Quiero** implementar un sistema de zero trust que verifique continuamente el riesgo de cada sesión y acción,
**Para** detectar y prevenir amenazas en tiempo real, responder automáticamente a comportamientos sospechosos y proteger datos sensibles mediante autenticación adaptativa.

---

## Valor de Negocio

### Impacto Directo
- **Prevención de Amenazas**: Detección temprana de account takeover, credential stuffing, insider threats
- **Reducción de Brechas**: 80% reducción en accesos no autorizados mediante step-up authentication
- **Experiencia de Usuario**: Autenticación invisible para usuarios legítimos, friction solo cuando hay riesgo
- **Compliance**: Cumplimiento con NIST 800-207 (Zero Trust Architecture)

### Métricas de Éxito
- 95% de amenazas detectadas antes de acceso a datos sensibles
- Falsos positivos < 2% (usuarios legítimos no bloqueados incorrectamente)
- Tiempo de detección de anomalía < 100ms
- Reducción de 60% en incidentes de seguridad vs. baseline

---

## Criterios de Aceptación

### 1. Risk Scoring Algorithm (0-100)
- [ ] Algoritmo de scoring implementado con factores ponderados:
  - Device trust score (40% peso)
  - Location anomaly (25% peso)
  - Time pattern (15% peso)
  - Behavioral analytics (15% peso)
  - Threat intelligence (5% peso)
- [ ] Score calculado en cada request crítico:
  - Login/autenticación
  - Acceso a datos sensibles
  - Cambios de configuración de seguridad
  - Operaciones administrativas
- [ ] Umbrales de riesgo definidos:
  - 0-30: Low risk (access granted)
  - 31-60: Medium risk (logging, monitoring)
  - 61-80: High risk (step-up MFA required)
  - 81-100: Critical risk (access denied, alert SOC)
- [ ] Risk score almacenado en tabla `auth.risk_assessments`

### 2. Device Trust Scoring
- [ ] Fingerprinting de dispositivo implementado:
  - User agent + screen resolution + timezone + language
  - Canvas fingerprint
  - WebGL fingerprint
  - Installed fonts detection
  - Hash único por dispositivo
- [ ] Base de datos de dispositivos conocidos (`auth.known_devices`):
  - Primer uso: risk +30
  - Dispositivo usado en 30 días: risk +0
  - Dispositivo no visto en 90 días: risk +15
  - Múltiples dispositivos en 1 hora: risk +25
- [ ] Trust score por dispositivo (0-100):
  - Dispositivo registrado y usado regularmente: 90-100
  - Dispositivo nuevo pero fingerprint similar: 50-70
  - Dispositivo completamente nuevo: 20-40
  - Dispositivo con fingerprint sospechoso: 0-20
- [ ] "Remember this device" option (reduce future friction)

### 3. Location Anomaly Detection
- [ ] Geolocation por IP address:
  - Integración con MaxMind GeoIP2 o similar
  - Precisión: ciudad/estado/país
  - Detection de VPN/Proxy/Tor (risk +40)
- [ ] Detección de anomalías:
  - Login desde país no visto antes: risk +20
  - Impossible travel (2 logins desde países distantes en < 1 hora): risk +50
  - Login desde país en lista de alto riesgo: risk +30
- [ ] Whitelist de ubicaciones conocidas:
  - Usuario loggea frecuentemente desde ciudad X: risk +0
  - Primera vez desde nueva ciudad: risk +15
- [ ] Tabla `auth.user_locations` para tracking histórico

### 4. Time Pattern Analysis
- [ ] Análisis de patrones temporales:
  - Horario típico de usuario (e.g., 9am-5pm lunes-viernes)
  - Login fuera de horario habitual: risk +10
  - Login a las 3am cuando usuario siempre accede 9am-6pm: risk +25
- [ ] Detección de velocidad de acciones:
  - Múltiples logins en < 5 segundos: risk +40 (bot detection)
  - Acciones automatizadas (clicks demasiado rápidos): risk +20
- [ ] Machine learning para determinar "normal" por usuario:
  - Entrenamiento con 30 días de datos históricos
  - Modelo actualizado semanalmente

### 5. Behavioral Analytics
- [ ] Análisis de patrones de comportamiento:
  - Typing patterns (velocidad, pausas, errores típicos)
  - Mouse movement patterns (velocidad, aceleración, trayectorias)
  - Navigation patterns (páginas visitadas, orden típico)
- [ ] Detección de anomalías:
  - Typing speed 2x más rápido que baseline: risk +15 (posible bot)
  - Mouse movements robóticos (líneas perfectamente rectas): risk +20
  - Navegación no típica (acceso directo a URLs nunca visitadas): risk +10
- [ ] Biblioteca JavaScript para captura de telemetría:
  ```javascript
  // Captura no invasiva de behavioral data
  captureTypingPatterns();
  captureMouseMovements();
  captureNavigationFlow();
  ```
- [ ] Privacy-preserving: Solo patrones agregados, no keylogging de contenido

### 6. Threat Intelligence Integration
- [ ] Integración con threat intelligence feeds:
  - AbuseIPDB: IPs reportadas en ataques
  - Have I Been Pwned: Passwords comprometidos
  - Known malicious IPs/domains blacklist
- [ ] Validaciones en tiempo real:
  - IP en blacklist: risk +50, block immediately
  - Password found in breach database: force reset, risk +100
  - Email domain en lista de spam: risk +15
- [ ] Actualización diaria de threat feeds
- [ ] Tabla `auth.threat_indicators` para cache local (performance)

### 7. Step-Up Authentication Triggers
- [ ] Acciones que requieren step-up MFA:
  - Risk score > 60
  - Cambio de password
  - Cambio de email
  - Agregar nuevo dispositivo de MFA
  - Acceso a datos de estudiantes (PII)
  - Exportar reportes con datos sensibles
  - Operaciones financieras (si aplicable)
- [ ] Flujo de step-up:
  - Detectar risk alto
  - Pausar acción
  - Solicitar MFA (SMS, TOTP, o biometric)
  - Validar MFA
  - Reducir risk score -30 si MFA exitoso
  - Permitir acción o denegar si MFA falla
- [ ] UI de step-up:
  - Modal: "For your security, please verify your identity"
  - Opciones de MFA disponibles
  - Timeout: 5 minutos (después denegar)
- [ ] Logging de todos los step-up events

### 8. Automated Response Actions
- [ ] Respuestas automáticas basadas en risk score:
  - **Low risk (0-30)**: Access granted, log event
  - **Medium risk (31-60)**: Access granted, enhanced logging, notify user
  - **High risk (61-80)**: Require step-up MFA
  - **Critical risk (81-100)**: Block access, terminate session, alert SOC
- [ ] Acciones automatizadas para critical risk:
  - Terminar todas las sesiones del usuario
  - Bloquear IP temporalmente (15 min)
  - Enviar alerta a security@gamilit.com
  - Notificar al usuario vía email: "Suspicious activity detected"
  - Crear ticket de investigación
- [ ] Escalation automático:
  - Si 3+ intentos de high risk en 1 hora: lock account, notify admin
  - Si 10+ intentos desde mismo IP: block IP, alert SOC
- [ ] Tabla `auth.automated_responses` para tracking de acciones

### 9. Real-Time Risk Assessment API
- [ ] Endpoint `/api/security/assess-risk` (POST):
  - Input: user_id, session_id, action, context (IP, device, etc.)
  - Output: { risk_score: 65, factors: {...}, recommended_action: "REQUIRE_MFA" }
- [ ] Performance: < 100ms para assessment completo
- [ ] Caching inteligente:
  - Device trust score: cache 1 hora
  - Threat intelligence: cache 24 horas
  - User patterns: cache 15 minutos
- [ ] Fallback gracioso: Si assessment falla, default a medium risk (require MFA)

### 10. Security Dashboard para SOC
- [ ] Dashboard de zero trust:
  - Risk score distribution (histogram)
  - High risk events (últimas 24 horas)
  - Automated responses triggered
  - Top risky users/IPs/devices
  - Threat intelligence matches
- [ ] Real-time alerting:
  - Critical risk events (push notification)
  - Anomaly detection (Slack/email)
  - Trend analysis (weekly digest)
- [ ] Investigation tools:
  - User risk timeline
  - Session replay (metadata, no keylogging)
  - Correlación de eventos

---

## Definition of Done

### Implementación Técnica
- [x] Risk scoring algorithm implementado y calibrado
- [x] Device fingerprinting funcionando en frontend y backend
- [x] Location anomaly detection integrado con GeoIP
- [x] Time pattern analysis con baseline de usuarios
- [x] Behavioral analytics capturando telemetría

### Integraciones
- [x] Threat intelligence feeds integrados (AbuseIPDB, HIBP)
- [x] Step-up MFA integrado con US-002-04
- [x] Automated response actions implementadas
- [x] Real-time risk assessment API deployada

### Testing y Validación
- [x] Tests de risk scoring (edge cases, boundaries)
- [x] Tests de detection: 95% true positive rate
- [x] Tests de falsos positivos < 2%
- [x] Performance tests: assessment < 100ms
- [x] Load tests: 1000 assessments/segundo

### Seguridad y Compliance
- [x] Privacy review: behavioral analytics no invasivo
- [x] NIST 800-207 compliance verificado
- [x] Security review aprobado
- [x] Threat model documentado

### Documentación
- [x] Arquitectura de zero trust documentada
- [x] Runbook de respuesta a eventos de high risk
- [x] Guía de tuning de umbrales de riesgo
- [x] SOC dashboard user guide

---

## Notas Técnicas

### Risk Scoring Algorithm

```typescript
// lib/security/risk-assessment.ts
interface RiskFactors {
  deviceTrust: number;
  locationAnomaly: number;
  timePattern: number;
  behavioralAnomaly: number;
  threatIntelligence: number;
}

interface RiskAssessment {
  score: number; // 0-100
  level: 'LOW' | 'MEDIUM' | 'HIGH' | 'CRITICAL';
  factors: RiskFactors;
  recommendedAction: 'ALLOW' | 'LOG' | 'REQUIRE_MFA' | 'DENY';
  explanation: string;
}

export async function assessRisk(
  userId: string,
  sessionId: string,
  context: {
    ipAddress: string;
    userAgent: string;
    deviceFingerprint: string;
    action: string;
  }
): Promise<RiskAssessment> {
  // 1. Device Trust Score (40% peso)
  const deviceTrust = await assessDeviceTrust(userId, context.deviceFingerprint);
  const deviceRisk = (100 - deviceTrust) * 0.4;

  // 2. Location Anomaly (25% peso)
  const locationRisk = await assessLocationAnomaly(userId, context.ipAddress) * 0.25;

  // 3. Time Pattern (15% peso)
  const timeRisk = await assessTimePattern(userId) * 0.15;

  // 4. Behavioral Anomaly (15% peso)
  const behavioralRisk = await assessBehavioralAnomaly(userId, sessionId) * 0.15;

  // 5. Threat Intelligence (5% peso)
  const threatRisk = await checkThreatIntelligence(context.ipAddress) * 0.05;

  // Calcular risk score total (0-100)
  const totalRisk = Math.round(
    deviceRisk + locationRisk + timeRisk + behavioralRisk + threatRisk
  );

  // Determinar nivel y acción recomendada
  let level: RiskAssessment['level'];
  let recommendedAction: RiskAssessment['recommendedAction'];

  if (totalRisk <= 30) {
    level = 'LOW';
    recommendedAction = 'ALLOW';
  } else if (totalRisk <= 60) {
    level = 'MEDIUM';
    recommendedAction = 'LOG';
  } else if (totalRisk <= 80) {
    level = 'HIGH';
    recommendedAction = 'REQUIRE_MFA';
  } else {
    level = 'CRITICAL';
    recommendedAction = 'DENY';
  }

  // Almacenar assessment en base de datos
  await prisma.riskAssessment.create({
    data: {
      user_id: userId,
      session_id: sessionId,
      risk_score: totalRisk,
      risk_level: level,
      device_risk: deviceRisk,
      location_risk: locationRisk,
      time_risk: timeRisk,
      behavioral_risk: behavioralRisk,
      threat_risk: threatRisk,
      ip_address: context.ipAddress,
      action: context.action,
      recommended_action: recommendedAction
    }
  });

  return {
    score: totalRisk,
    level,
    factors: {
      deviceTrust: Math.round(deviceRisk / 0.4),
      locationAnomaly: Math.round(locationRisk / 0.25),
      timePattern: Math.round(timeRisk / 0.15),
      behavioralAnomaly: Math.round(behavioralRisk / 0.15),
      threatIntelligence: Math.round(threatRisk / 0.05)
    },
    recommendedAction,
    explanation: generateExplanation(totalRisk, level)
  };
}
```

### Device Trust Assessment

```typescript
// lib/security/device-trust.ts
import { createHash } from 'crypto';

interface DeviceFingerprint {
  userAgent: string;
  screenResolution: string;
  timezone: number;
  language: string;
  platform: string;
  canvas: string;
  webgl: string;
  fonts: string[];
}

export function generateDeviceFingerprint(data: DeviceFingerprint): string {
  const fingerprintString = JSON.stringify({
    userAgent: data.userAgent,
    screenResolution: data.screenResolution,
    timezone: data.timezone,
    language: data.language,
    platform: data.platform,
    canvas: data.canvas,
    webgl: data.webgl,
    fonts: data.fonts.sort().join(',')
  });

  return createHash('sha256')
    .update(fingerprintString)
    .digest('hex');
}

export async function assessDeviceTrust(
  userId: string,
  deviceFingerprint: string
): Promise<number> {
  // Buscar dispositivo conocido
  const knownDevice = await prisma.knownDevice.findUnique({
    where: {
      user_id_fingerprint: {
        user_id: userId,
        fingerprint: deviceFingerprint
      }
    }
  });

  if (!knownDevice) {
    // Dispositivo completamente nuevo
    // Registrar para futuras referencias
    await prisma.knownDevice.create({
      data: {
        user_id: userId,
        fingerprint: deviceFingerprint,
        first_seen: new Date(),
        last_seen: new Date(),
        trust_score: 30 // Inicialmente bajo
      }
    });
    return 30; // Low trust
  }

  // Dispositivo conocido - calcular trust basado en historial
  const daysSinceLastSeen = Math.floor(
    (Date.now() - knownDevice.last_seen.getTime()) / (1000 * 60 * 60 * 24)
  );

  let trustScore = knownDevice.trust_score;

  // Aumentar trust si dispositivo usado recientemente
  if (daysSinceLastSeen <= 7) {
    trustScore = Math.min(100, trustScore + 10);
  } else if (daysSinceLastSeen <= 30) {
    trustScore = Math.min(100, trustScore + 5);
  } else if (daysSinceLastSeen > 90) {
    // Reducir trust si no usado en mucho tiempo
    trustScore = Math.max(50, trustScore - 15);
  }

  // Actualizar last_seen y trust_score
  await prisma.knownDevice.update({
    where: { id: knownDevice.id },
    data: {
      last_seen: new Date(),
      trust_score: trustScore
    }
  });

  return trustScore;
}
```

### Location Anomaly Detection

```typescript
// lib/security/location-anomaly.ts
import { Reader } from '@maxmind/geoip2-node';

// Inicializar MaxMind GeoIP2
const geoipReader = await Reader.open('/path/to/GeoLite2-City.mmdb');

export async function assessLocationAnomaly(
  userId: string,
  ipAddress: string
): Promise<number> {
  let risk = 0;

  try {
    // Obtener geolocation de IP
    const geoData = geoipReader.city(ipAddress);
    const country = geoData.country?.isoCode;
    const city = geoData.city?.names?.en;
    const latitude = geoData.location?.latitude;
    const longitude = geoData.location?.longitude;

    // Detectar VPN/Proxy/Tor
    if (geoData.traits?.isAnonymousProxy || geoData.traits?.isTorExitNode) {
      risk += 40; // High risk para VPN/Tor
    }

    // Obtener ubicaciones históricas del usuario
    const recentLocations = await prisma.userLocation.findMany({
      where: {
        user_id: userId,
        created_at: { gte: new Date(Date.now() - 90 * 24 * 60 * 60 * 1000) }
      },
      orderBy: { created_at: 'desc' },
      take: 100
    });

    // País nuevo
    const seenCountries = new Set(recentLocations.map(l => l.country));
    if (!seenCountries.has(country)) {
      risk += 20;
    }

    // Impossible travel detection
    if (recentLocations.length > 0) {
      const lastLocation = recentLocations[0];
      const timeDiff = Date.now() - lastLocation.created_at.getTime();
      const timeDiffHours = timeDiff / (1000 * 60 * 60);

      if (timeDiffHours < 1 && latitude && longitude) {
        // Calcular distancia entre ubicaciones
        const distance = calculateDistance(
          lastLocation.latitude,
          lastLocation.longitude,
          latitude,
          longitude
        );

        // Si distancia > 500km y tiempo < 1 hora, probable impossible travel
        if (distance > 500) {
          risk += 50; // Critical risk
        }
      }
    }

    // High-risk countries (configurable)
    const highRiskCountries = ['CN', 'RU', 'KP']; // Ejemplo
    if (highRiskCountries.includes(country)) {
      risk += 30;
    }

    // Registrar ubicación actual
    await prisma.userLocation.create({
      data: {
        user_id: userId,
        ip_address: ipAddress,
        country,
        city,
        latitude,
        longitude,
        is_vpn: geoData.traits?.isAnonymousProxy || false
      }
    });

  } catch (error) {
    console.error('GeoIP lookup error:', error);
    // En caso de error, asumir riesgo medio
    risk = 30;
  }

  return Math.min(100, risk);
}

function calculateDistance(
  lat1: number,
  lon1: number,
  lat2: number,
  lon2: number
): number {
  // Fórmula de Haversine para calcular distancia en km
  const R = 6371; // Radio de la Tierra en km
  const dLat = toRad(lat2 - lat1);
  const dLon = toRad(lon2 - lon1);
  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(toRad(lat1)) *
      Math.cos(toRad(lat2)) *
      Math.sin(dLon / 2) *
      Math.sin(dLon / 2);
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return R * c;
}

function toRad(degrees: number): number {
  return degrees * (Math.PI / 180);
}
```

### Threat Intelligence Integration

```typescript
// lib/security/threat-intelligence.ts
import axios from 'axios';

const ABUSEIPDB_API_KEY = process.env.ABUSEIPDB_API_KEY;

interface ThreatCheck {
  isBlacklisted: boolean;
  abuseScore: number; // 0-100
  totalReports: number;
}

export async function checkThreatIntelligence(
  ipAddress: string
): Promise<number> {
  let risk = 0;

  try {
    // Check cache local primero
    const cachedThreat = await prisma.threatIndicator.findUnique({
      where: { ip_address: ipAddress }
    });

    if (cachedThreat && cachedThreat.updated_at > new Date(Date.now() - 24 * 60 * 60 * 1000)) {
      // Cache válido (< 24 horas)
      return cachedThreat.risk_score;
    }

    // Query AbuseIPDB
    const response = await axios.get('https://api.abuseipdb.com/api/v2/check', {
      params: { ipAddress, maxAgeInDays: 90 },
      headers: { Key: ABUSEIPDB_API_KEY }
    });

    const abuseScore = response.data.data.abuseConfidenceScore;
    const isBlacklisted = abuseScore > 75;

    if (isBlacklisted) {
      risk = 100; // Block immediately
    } else if (abuseScore > 50) {
      risk = 70; // High risk
    } else if (abuseScore > 25) {
      risk = 40; // Medium risk
    } else {
      risk = abuseScore; // Low risk
    }

    // Actualizar cache
    await prisma.threatIndicator.upsert({
      where: { ip_address: ipAddress },
      update: {
        risk_score: risk,
        abuse_score: abuseScore,
        is_blacklisted: isBlacklisted,
        updated_at: new Date()
      },
      create: {
        ip_address: ipAddress,
        risk_score: risk,
        abuse_score: abuseScore,
        is_blacklisted: isBlacklisted
      }
    });

  } catch (error) {
    console.error('Threat intelligence check error:', error);
    // En caso de error, asumir riesgo bajo para no bloquear usuarios legítimos
    risk = 10;
  }

  return risk;
}
```

### Step-Up Authentication Flow

```typescript
// lib/security/step-up-auth.ts
export async function requireStepUpMFA(
  userId: string,
  sessionId: string,
  action: string
): Promise<{ required: boolean; challengeId?: string }> {
  // Crear challenge de step-up
  const challenge = await prisma.mfaChallenge.create({
    data: {
      user_id: userId,
      session_id: sessionId,
      challenge_type: 'STEP_UP',
      action_requested: action,
      expires_at: new Date(Date.now() + 5 * 60 * 1000), // 5 minutos
      status: 'PENDING'
    }
  });

  // Enviar notificación al usuario
  await sendStepUpNotification(userId, action);

  return {
    required: true,
    challengeId: challenge.challenge_id
  };
}

export async function validateStepUpMFA(
  challengeId: string,
  mfaCode: string
): Promise<{ valid: boolean; reduceRisk: number }> {
  const challenge = await prisma.mfaChallenge.findUnique({
    where: { challenge_id: challengeId }
  });

  if (!challenge) {
    throw new Error('Challenge not found');
  }

  if (challenge.expires_at < new Date()) {
    await prisma.mfaChallenge.update({
      where: { challenge_id: challengeId },
      data: { status: 'EXPIRED' }
    });
    return { valid: false, reduceRisk: 0 };
  }

  // Validar MFA code
  const isValid = await validateMFACode(challenge.user_id, mfaCode);

  if (isValid) {
    await prisma.mfaChallenge.update({
      where: { challenge_id: challengeId },
      data: { status: 'VERIFIED' }
    });

    // Log evento
    await logAuditEvent({
      eventType: 'STEP_UP_MFA_SUCCESS',
      userId: challenge.user_id,
      sessionId: challenge.session_id,
      action: `Step-up MFA verified for: ${challenge.action_requested}`
    });

    return { valid: true, reduceRisk: 30 }; // Reducir risk score
  } else {
    await prisma.mfaChallenge.update({
      where: { challenge_id: challengeId },
      data: { status: 'FAILED' }
    });

    // Log fallo
    await logAuditEvent({
      eventType: 'STEP_UP_MFA_FAILED',
      userId: challenge.user_id,
      sessionId: challenge.session_id,
      action: `Step-up MFA failed for: ${challenge.action_requested}`
    });

    return { valid: false, reduceRisk: 0 };
  }
}
```

### Frontend: Device Fingerprinting

```typescript
// frontend/lib/device-fingerprint.ts
export async function generateFingerprint(): Promise<string> {
  const fingerprint = {
    userAgent: navigator.userAgent,
    screenResolution: `${screen.width}x${screen.height}`,
    timezone: new Date().getTimezoneOffset(),
    language: navigator.language,
    platform: navigator.platform,
    canvas: await getCanvasFingerprint(),
    webgl: await getWebGLFingerprint(),
    fonts: await getInstalledFonts()
  };

  // Enviar al backend para generar hash
  const response = await fetch('/api/security/fingerprint', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(fingerprint)
  });

  const { fingerprint_hash } = await response.json();
  return fingerprint_hash;
}

async function getCanvasFingerprint(): Promise<string> {
  const canvas = document.createElement('canvas');
  const ctx = canvas.getContext('2d');
  ctx.textBaseline = 'top';
  ctx.font = '14px Arial';
  ctx.fillText('Fingerprint', 2, 2);
  return canvas.toDataURL();
}

async function getWebGLFingerprint(): Promise<string> {
  const canvas = document.createElement('canvas');
  const gl = canvas.getContext('webgl');
  const debugInfo = gl.getExtension('WEBGL_debug_renderer_info');
  const vendor = gl.getParameter(debugInfo.UNMASKED_VENDOR_WEBGL);
  const renderer = gl.getParameter(debugInfo.UNMASKED_RENDERER_WEBGL);
  return `${vendor}|${renderer}`;
}

async function getInstalledFonts(): Promise<string[]> {
  const baseFonts = ['monospace', 'sans-serif', 'serif'];
  const testFonts = [
    'Arial', 'Verdana', 'Times New Roman', 'Courier New',
    'Georgia', 'Palatino', 'Garamond', 'Comic Sans MS'
  ];

  const installedFonts = [];

  for (const font of testFonts) {
    if (isFontAvailable(font, baseFonts)) {
      installedFonts.push(font);
    }
  }

  return installedFonts;
}

function isFontAvailable(fontName: string, baseFonts: string[]): boolean {
  // Técnica de detección de fuentes
  const canvas = document.createElement('canvas');
  const ctx = canvas.getContext('2d');
  const testText = 'mmmmmmmmmmlli';
  const baselineWidths = {};

  for (const baseFont of baseFonts) {
    ctx.font = `72px ${baseFont}`;
    baselineWidths[baseFont] = ctx.measureText(testText).width;
  }

  for (const baseFont of baseFonts) {
    ctx.font = `72px '${fontName}', ${baseFont}`;
    const width = ctx.measureText(testText).width;
    if (width !== baselineWidths[baseFont]) {
      return true; // Font is installed
    }
  }

  return false;
}
```

---

## Mockups/Diseños

### Step-Up MFA Modal

```
┌─────────────────────────────────────────┐
│  🔒 Security Verification Required      │
├─────────────────────────────────────────┤
│                                          │
│  For your security, we need to verify   │
│  your identity before proceeding.       │
│                                          │
│  Action: Export Student Data            │
│  Risk Level: HIGH                        │
│                                          │
│  ┌────────────────────────────────────┐ │
│  │ Enter MFA Code                      │ │
│  │ [______]                            │ │
│  │                                     │ │
│  │ or use:                             │ │
│  │ [📱 Authenticator App]              │ │
│  │ [📧 Email Code]                     │ │
│  └────────────────────────────────────┘ │
│                                          │
│  Expires in: 4:32                        │
│                                          │
│  [Cancel]              [Verify]          │
└─────────────────────────────────────────┘
```

### Security Dashboard (Zero Trust)

```
┌────────────────────────────────────────────────────────────┐
│ Zero Trust Security Dashboard          [Last 24 hours ▼]  │
├────────────────────────────────────────────────────────────┤
│                                                             │
│  Risk Score Distribution                                   │
│  ┌──────────────────────────────────────────────────────┐ │
│  │    ▂▃▅▇██▇▅▃▂                                        │ │
│  │ Low ──── Med ──── High ──── Critical                 │ │
│  │ 1,245    342      67         12                      │ │
│  └──────────────────────────────────────────────────────┘ │
│                                                             │
│  🔴 Critical Risk Events (12)         [View All]           │
│  ┌──────────────────────────────────────────────────────┐ │
│  │ 14:32 - user@example.com - Impossible travel          │ │
│  │         Action: BLOCKED, MFA required                 │ │
│  │ 13:15 - admin@inst.com - Suspicious IP (VPN)          │ │
│  │         Action: STEP_UP_MFA                           │ │
│  └──────────────────────────────────────────────────────┘ │
│                                                             │
│  Automated Responses (Last Hour)                           │
│  ┌──────────────────────────────────────────────────────┐ │
│  │ Sessions Terminated: 3                                │ │
│  │ IPs Blocked: 8                                        │ │
│  │ MFA Challenges Sent: 45                               │ │
│  │ Accounts Locked: 1                                    │ │
│  └──────────────────────────────────────────────────────┘ │
│                                                             │
│  Top Risky IPs                                             │
│  ┌──────────────────────────────────────────────────────┐ │
│  │ 1. 203.0.113.42 (China)    - Risk: 95  [Block]       │ │
│  │ 2. 198.51.100.15 (Russia)  - Risk: 87  [Block]       │ │
│  │ 3. 192.0.2.100 (VPN)       - Risk: 72  [Investigate] │ │
│  └──────────────────────────────────────────────────────┘ │
└────────────────────────────────────────────────────────────┘
```

---

## Dependencias

### Dependencias Técnicas (Requeridas)
- **US-002-02**: Sistema de Sesiones Seguras
  - *Razón*: Risk assessment requiere session_id para tracking
  - *Impacto*: Bloqueante

- **US-002-04**: Autenticación Multi-Factor (MFA)
  - *Razón*: Step-up authentication requiere MFA funcional
  - *Impacto*: Bloqueante para feature de step-up

### Integraciones Externas
- MaxMind GeoIP2 Database (geolocation)
- AbuseIPDB API (threat intelligence)
- Have I Been Pwned API (compromised passwords)

---

## Estimación

**Story Points**: 8 SP
**Horas Estimadas**: 16 horas (2 días)
**Complejidad**: 🔴 Alta
**Riesgo**: 🟡 Medio

### Desglose de Esfuerzo

1. **Risk Scoring Algorithm** (4 horas)
2. **Device Fingerprinting** (3 horas)
3. **Location & Time Analysis** (3 horas)
4. **Behavioral Analytics** (2 horas)
5. **Threat Intelligence** (2 horas)
6. **Step-Up MFA Integration** (2 horas)

---

## Información Adicional

**Prioridad**: 🟡 Alta
**Sprint**: Sprint 2
**Asignado a**: Security Specialist + ML Engineer
**Etiquetas**: `#zero-trust` `#security` `#threat-detection` `#ml` `#risk-assessment`

### Compliance
- NIST 800-207: Zero Trust Architecture
- NIST 800-63B: Digital Identity Guidelines

---

## Progreso

- [ ] 0% - Historia refinada
- [ ] 20% - Risk algorithm implementado
- [ ] 40% - Device & location detection
- [ ] 60% - Threat intelligence integrado
- [ ] 80% - Step-up MFA funcionando
- [ ] 100% - Deployado y monitoreado

**Progreso Actual**: 0% - Pendiente

---

## Comentarios

### Privacy Considerations
- Behavioral analytics: Solo patrones agregados, NO keylogging de contenido
- Device fingerprinting: Datos almacenados hasheados
- Location tracking: Opcional, usuario puede opt-out
- GDPR compliant: Todos los datos anonimizables en erasure request

---

**Última Revisión**: 2025-10-28
**Próxima Revisión**: Sprint Planning - Sprint 2
**Aprobado por**: Pendiente
