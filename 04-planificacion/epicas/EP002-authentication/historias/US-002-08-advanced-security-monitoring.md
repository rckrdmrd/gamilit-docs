# US-002-08: Monitoreo Avanzado de Seguridad

**Épica**: [EP-002 Authentication](../EP002-authentication.md)
**ID**: US-002-08
**Título**: Sistema de Monitoreo de Seguridad en Tiempo Real con ML y Alertas Automatizadas
**Estado**: 📋 Pendiente
**Responsable**: Security Analyst / DevOps Engineer / ML Engineer
**Fecha Creación**: 2025-10-28
**Última Actualización**: 2025-10-28

---

## Historia de Usuario

**Como** analista de SOC (Security Operations Center),
**Quiero** un sistema de monitoreo en tiempo real que detecte, alerte y responda automáticamente a amenazas de seguridad,
**Para** identificar y mitigar incidentes antes de que causen daño, reducir tiempo de respuesta a incidentes (MTTR) y mantener visibilidad completa de la postura de seguridad.

---

## Valor de Negocio

### Impacto Directo
- **Detección Temprana**: Identificar ataques en progreso antes de que accedan a datos sensibles
- **Respuesta Automatizada**: Reducir MTTR (Mean Time To Respond) de horas a minutos
- **Reducción de Costos**: Automatización reduce necesidad de monitoreo 24/7 manual
- **Compliance**: Demostrar capacidades de monitoreo y respuesta (SOC 2, ISO 27001)

### Métricas de Éxito
- Detección de anomalías: 95% de ataques detectados en < 5 minutos
- Reducción de MTTR: De 2 horas a 15 minutos
- Falsos positivos: < 5% de alertas
- Disponibilidad del sistema de monitoreo: 99.9%

---

## Criterios de Aceptación

### 1. Real-Time Security Event Streaming (WebSocket)
- [ ] WebSocket server para streaming de eventos de seguridad
- [ ] Eventos enviados en tiempo real a dashboard:
  - Login attempts (exitosos y fallidos)
  - Permission changes
  - High-risk actions
  - Anomaly detections
  - Automated responses triggered
- [ ] Filtros en tiempo real:
  - Por severity (INFO, WARNING, CRITICAL)
  - Por event type
  - Por user/IP/tenant
- [ ] Capacidad de pausar/resumir stream
- [ ] Reconexión automática en caso de desconexión
- [ ] Performance: < 100ms latencia end-to-end

### 2. Anomaly Detection ML Model
- [ ] Modelo de Machine Learning para detectar:
  - **Brute force attacks**: Múltiples fallos de login en corto tiempo
  - **Credential stuffing**: Patrón de intentos con múltiples usernames
  - **Account takeover**: Cambio repentino de patrones de comportamiento
  - **Data exfiltration**: Descarga masiva de datos no típica
  - **Privilege escalation**: Intentos de acceder a recursos no autorizados
  - **Insider threats**: Patrones de acceso sospechosos de usuarios internos
- [ ] Modelo entrenado con:
  - Datos históricos de seguridad (mínimo 60 días)
  - Synthetic attack data (simulaciones)
  - Threat intelligence feeds
- [ ] Características (features) del modelo:
  - Request frequency (requests/minuto)
  - Failed login ratio
  - Geographic diversity (IPs de múltiples países)
  - Time patterns (horarios inusuales)
  - User behavior deviation score
- [ ] Accuracy del modelo: > 95%
- [ ] False positive rate: < 5%
- [ ] Model retraining: Semanal con nuevos datos

### 3. Security Dashboard (Real-Time)
- [ ] Dashboard responsive para SOC analysts:
  - **Overview Panel**:
    - Total events (últimas 24h)
    - Active alerts
    - Automated responses triggered
    - Current threat level (LOW/MEDIUM/HIGH/CRITICAL)
  - **Failed Login Monitoring**:
    - Failed logins por usuario (top 10)
    - Failed logins por IP (top 10)
    - Timeline de failed attempts
    - Geolocation map de failed attempts
  - **Suspicious IPs Panel**:
    - IPs con high risk score
    - IPs en blacklist matches
    - IPs con VPN/Tor detection
    - One-click block functionality
  - **Active Alerts Panel**:
    - Alertas no resueltas (ordenadas por severidad)
    - Tiempo transcurrido desde alerta
    - Acciones disponibles (investigate, dismiss, escalate)
  - **Real-Time Event Feed**:
    - Stream de eventos en vivo (últimos 100)
    - Color-coded por severity
    - Expandible para ver detalles
- [ ] Refresh rate: Cada 5 segundos (o real-time con WebSocket)
- [ ] Mobile-responsive (usable en tablets)

### 4. Automated Alerting System
- [ ] Canales de alerting configurables:
  - **Email**: Para alertas P2/P3
  - **Slack/Microsoft Teams**: Para alertas P1/P2
  - **PagerDuty**: Para alertas P1 críticas (on-call)
  - **Webhook**: Para integración con otros sistemas
- [ ] Formato de alerta estructurado:
  ```json
  {
    "alert_id": "uuid",
    "severity": "P1_CRITICAL",
    "title": "Brute Force Attack Detected",
    "description": "40 failed login attempts from IP 203.0.113.42 in 2 minutes",
    "affected_user": "user@example.com",
    "ip_address": "203.0.113.42",
    "detection_time": "2025-10-28T14:32:15Z",
    "recommended_actions": ["Block IP", "Lock account", "Investigate"],
    "dashboard_link": "https://dashboard.gamilit.com/alerts/12345"
  }
  ```
- [ ] Deduplicación de alertas (evitar spam):
  - Agrupar alertas similares en 15 minutos
  - "10 more occurrences of this alert"
- [ ] Rate limiting por canal:
  - Email: Max 10/hora
  - Slack: Max 50/hora
  - PagerDuty: No limit (crítico)

### 5. Escalation Policies
- [ ] Niveles de severidad definidos:
  - **P1 - Critical**: Ataque activo en progreso, datos comprometidos
    - Response time: 15 minutos
    - Escalate to: Security Lead, CTO
    - Notification: PagerDuty (immediate)
  - **P2 - High**: Amenaza detectada, no confirmed breach
    - Response time: 1 hora
    - Escalate to: Security Team
    - Notification: Slack, Email
  - **P3 - Medium**: Actividad sospechosa, requiere investigación
    - Response time: 4 horas
    - Escalate to: SOC Analyst
    - Notification: Email
  - **P4 - Low**: Eventos informativos, no amenaza inmediata
    - Response time: 24 horas
    - Escalate to: N/A
    - Notification: Dashboard only
- [ ] Escalation automática:
  - Si alerta P2 no respondida en 1 hora → escalar a P1
  - Si alerta P3 no respondida en 4 horas → escalar a P2
- [ ] On-call schedule integration (PagerDuty rotation)
- [ ] Documentación de escalation procedures

### 6. Automated Response Actions
- [ ] Respuestas automatizadas configurables por tipo de amenaza:
  - **Brute Force Detection**:
    - Bloquear IP temporalmente (15 minutos)
    - Rate limit user (max 5 attempts/15min)
    - Send alert to security team
  - **Account Takeover Suspected**:
    - Terminar todas las sesiones del usuario
    - Require password reset
    - Enable forced MFA
    - Notify user via email/SMS
  - **Suspicious IP (Threat Intelligence Match)**:
    - Block IP permanently
    - Review all actions from this IP
    - Create investigation ticket
  - **Data Exfiltration Pattern**:
    - Suspend user account temporarily
    - Block download actions
    - Alert security lead immediately
    - Trigger forensic investigation
- [ ] Safety checks antes de acción automatizada:
  - Confidence score > 90% para acciones irreversibles
  - Whitelist de IPs críticos (no bloquear oficinas)
  - Manual approval para acciones de alto impacto (account suspension)
- [ ] Rollback capability:
  - Desbloquear IP si fue falso positivo
  - Restaurar sesiones si fue error
- [ ] Logging de todas las acciones automatizadas

### 7. SIEM Integration Ready
- [ ] Logs estructurados en formato JSON:
  ```json
  {
    "timestamp": "2025-10-28T14:32:15.123Z",
    "event_type": "security.login_failed",
    "severity": "WARNING",
    "user_id": "uuid",
    "ip_address": "203.0.113.42",
    "user_agent": "Mozilla/5.0...",
    "tenant_id": "uuid",
    "reason": "invalid_password",
    "metadata": {
      "attempts_in_last_hour": 15,
      "is_known_device": false,
      "location": "Beijing, China"
    }
  }
  ```
- [ ] Export a sistemas SIEM:
  - Splunk (via HTTP Event Collector)
  - Elastic SIEM (via Elasticsearch)
  - Azure Sentinel (via Log Analytics)
  - Chronicle (via ingestion API)
- [ ] Configuración de retention en SIEM: 1 año
- [ ] Campos estandarizados (Common Event Format - CEF)
- [ ] Documentación de integration guides

### 8. Incident Tracking System
- [ ] Creación automática de tickets de investigación:
  - Triggered por alertas P1/P2
  - Integración con Jira/GitHub Issues/Linear
- [ ] Información incluida en ticket:
  - Alert details
  - Timeline de eventos relacionados
  - Affected users/resources
  - Automated actions taken
  - Recommended investigation steps
- [ ] Estados de incident:
  - NEW → INVESTIGATING → MITIGATED → RESOLVED → CLOSED
- [ ] Assignment automático:
  - P1: Security Lead
  - P2: On-call SOC Analyst
  - P3: Security Team queue
- [ ] Investigation notes y collaboration:
  - Comments en ticket
  - Tagging de colaboradores
  - Attachment de evidencia (logs, screenshots)
- [ ] Post-mortem template para incidents cerrados

### 9. Threat Intelligence Dashboard
- [ ] Visualización de threat landscape:
  - Mapa geográfico de ataques (heatmap)
  - Top attacking IPs (últimas 24h/7d/30d)
  - Attack types distribution (pie chart)
  - Timeline de ataques (line chart)
- [ ] Threat trends analysis:
  - Aumento/disminución de ataques por tipo
  - Emerging threat patterns
  - Seasonal attack patterns
- [ ] Integration con threat feeds:
  - Display de latest threat intelligence
  - Matching de internal events con global threats
- [ ] Exportable reports (PDF/CSV)

### 10. Performance Monitoring del Sistema de Seguridad
- [ ] Métricas de health del sistema:
  - Event processing latency (p50, p95, p99)
  - WebSocket connection stability
  - ML model inference time
  - Alert delivery success rate
  - Database query performance
- [ ] Dashboards de SLI/SLO:
  - Availability: 99.9% uptime
  - Latency: p95 < 200ms
  - Error rate: < 0.1%
- [ ] Alerting si sistema de monitoreo falla:
  - "Monitoring is down" meta-alert
  - Fallback notification mechanisms

---

## Definition of Done

### Implementación Técnica
- [x] WebSocket server para real-time streaming deployado
- [x] ML model de anomaly detection entrenado y deployado
- [x] Security dashboard frontend completado
- [x] Alerting system con múltiples canales configurado
- [x] Automated response actions implementadas

### Integraciones
- [x] PagerDuty integration configurada
- [x] Slack/Teams webhooks funcionando
- [x] SIEM export habilitado (al menos 1 sistema)
- [x] Incident tracking integration (Jira/GitHub)

### Testing y Validación
- [x] Tests de ML model: accuracy > 95%, FPR < 5%
- [x] Load tests: 10,000 events/segundo procesados
- [x] End-to-end tests de alerting (email, Slack, PagerDuty)
- [x] Chaos engineering: System resiliente a fallos

### Documentación
- [x] Runbook de respuesta a incidentes
- [x] Guía de uso de security dashboard
- [x] Documentación de escalation policies
- [x] Playbooks para tipos de ataque comunes

### Compliance y Seguridad
- [x] Security review del sistema de monitoreo
- [x] Privacy review (logs no contienen PII innecesario)
- [x] SOC 2 compliance validado
- [x] Incident response plan aprobado

---

## Notas Técnicas

### WebSocket Server Implementation

```typescript
// server/websocket/security-events.ts
import { WebSocketServer, WebSocket } from 'ws';
import { EventEmitter } from 'events';

// Event emitter global para security events
export const securityEventEmitter = new EventEmitter();

// WebSocket server para streaming
const wss = new WebSocketServer({ port: 8080 });

interface SecurityEvent {
  event_id: string;
  timestamp: Date;
  event_type: string;
  severity: 'INFO' | 'WARNING' | 'CRITICAL';
  user_id?: string;
  ip_address?: string;
  description: string;
  metadata: Record<string, any>;
}

// Mantener registro de clientes conectados
const connectedClients = new Set<WebSocket>();

wss.on('connection', (ws: WebSocket, req) => {
  console.log('New security dashboard connection');

  // Autenticar conexión
  const token = new URL(req.url, 'http://localhost').searchParams.get('token');
  if (!authenticateWebSocketToken(token)) {
    ws.close(1008, 'Unauthorized');
    return;
  }

  connectedClients.add(ws);

  // Enviar eventos históricos recientes
  getRecentSecurityEvents(100).then(events => {
    ws.send(JSON.stringify({
      type: 'INITIAL_EVENTS',
      events
    }));
  });

  // Manejar mensajes del cliente (filtros, comandos)
  ws.on('message', (message: string) => {
    try {
      const data = JSON.parse(message);

      if (data.type === 'SET_FILTER') {
        // Aplicar filtros de eventos
        ws.metadata = { ...ws.metadata, filters: data.filters };
      } else if (data.type === 'PING') {
        ws.send(JSON.stringify({ type: 'PONG' }));
      }
    } catch (error) {
      console.error('WebSocket message error:', error);
    }
  });

  ws.on('close', () => {
    connectedClients.delete(ws);
    console.log('Security dashboard disconnected');
  });
});

// Función para broadcast de eventos a todos los clientes
export function broadcastSecurityEvent(event: SecurityEvent) {
  const message = JSON.stringify({
    type: 'SECURITY_EVENT',
    event
  });

  connectedClients.forEach(client => {
    if (client.readyState === WebSocket.OPEN) {
      // Aplicar filtros si existen
      const filters = client.metadata?.filters;
      if (!filters || matchesFilters(event, filters)) {
        client.send(message);
      }
    }
  });
}

// Listener de security events
securityEventEmitter.on('security_event', (event: SecurityEvent) => {
  // Broadcast a dashboards
  broadcastSecurityEvent(event);

  // Almacenar en base de datos
  storeSecurityEvent(event);

  // Triggear alertas si necesario
  evaluateAlertRules(event);
});
```

### ML Anomaly Detection Model

```python
# ml/models/anomaly_detection.py
import numpy as np
import pandas as pd
from sklearn.ensemble import IsolationForest
from sklearn.preprocessing import StandardScaler
import joblib

class SecurityAnomalyDetector:
    def __init__(self):
        self.model = IsolationForest(
            contamination=0.05,  # 5% de datos son anomalías
            random_state=42,
            n_estimators=100
        )
        self.scaler = StandardScaler()
        self.is_trained = False

    def extract_features(self, events_df):
        """
        Extrae features relevantes para detección de anomalías
        """
        features = pd.DataFrame()

        # Request frequency
        features['requests_per_minute'] = events_df.groupby('user_id').size() / \
                                          events_df['timestamp'].nunique()

        # Failed login ratio
        features['failed_login_ratio'] = events_df[
            events_df['event_type'] == 'login_failed'
        ].groupby('user_id').size() / events_df.groupby('user_id').size()

        # Geographic diversity (número de países únicos)
        features['unique_countries'] = events_df.groupby('user_id')['country'].nunique()

        # Time pattern deviation (accesos fuera de horario normal)
        features['night_access_ratio'] = events_df[
            events_df['timestamp'].dt.hour.between(0, 6)
        ].groupby('user_id').size() / events_df.groupby('user_id').size()

        # Device diversity
        features['unique_devices'] = events_df.groupby('user_id')['device_fingerprint'].nunique()

        # VPN usage
        features['vpn_usage_ratio'] = events_df[
            events_df['is_vpn'] == True
        ].groupby('user_id').size() / events_df.groupby('user_id').size()

        # Fill NaN con 0
        features = features.fillna(0)

        return features

    def train(self, historical_events):
        """
        Entrena el modelo con datos históricos
        """
        events_df = pd.DataFrame(historical_events)
        features = self.extract_features(events_df)

        # Normalizar features
        features_scaled = self.scaler.fit_transform(features)

        # Entrenar modelo
        self.model.fit(features_scaled)
        self.is_trained = True

        print(f"Model trained on {len(features)} samples")

    def detect_anomaly(self, user_events):
        """
        Detecta si los eventos de un usuario son anómalos
        Returns: (is_anomaly, anomaly_score, confidence)
        """
        if not self.is_trained:
            raise ValueError("Model not trained yet")

        events_df = pd.DataFrame([user_events])
        features = self.extract_features(events_df)
        features_scaled = self.scaler.transform(features)

        # Predicción: -1 = anomalía, 1 = normal
        prediction = self.model.predict(features_scaled)[0]

        # Score: valores negativos = anomalía
        anomaly_score = self.model.score_samples(features_scaled)[0]

        # Convertir score a confidence (0-100)
        confidence = int((1 - abs(anomaly_score)) * 100)

        is_anomaly = prediction == -1

        return {
            'is_anomaly': is_anomaly,
            'anomaly_score': float(anomaly_score),
            'confidence': confidence,
            'features': features.to_dict('records')[0]
        }

    def save_model(self, path='models/security_anomaly_detector.pkl'):
        """Guarda el modelo entrenado"""
        joblib.dump({
            'model': self.model,
            'scaler': self.scaler,
            'is_trained': self.is_trained
        }, path)

    def load_model(self, path='models/security_anomaly_detector.pkl'):
        """Carga un modelo pre-entrenado"""
        data = joblib.load(path)
        self.model = data['model']
        self.scaler = data['scaler']
        self.is_trained = data['is_trained']

# Uso
detector = SecurityAnomalyDetector()

# Entrenar con datos históricos (60 días)
historical_events = fetch_security_events(days=60)
detector.train(historical_events)

# Detectar anomalías en tiempo real
user_events = fetch_recent_user_events(user_id='uuid')
result = detector.detect_anomaly(user_events)

if result['is_anomaly'] and result['confidence'] > 90:
    trigger_alert('ANOMALY_DETECTED', user_id, result)
```

### Automated Alerting System

```typescript
// lib/alerting/alert-manager.ts
import { sendEmail } from './email';
import { sendSlackMessage } from './slack';
import { createPagerDutyIncident } from './pagerduty';

interface Alert {
  alert_id: string;
  severity: 'P1_CRITICAL' | 'P2_HIGH' | 'P3_MEDIUM' | 'P4_LOW';
  title: string;
  description: string;
  affected_user?: string;
  ip_address?: string;
  detection_time: Date;
  recommended_actions: string[];
  metadata: Record<string, any>;
}

export class AlertManager {
  private recentAlerts: Map<string, Alert[]> = new Map();

  async sendAlert(alert: Alert) {
    // Deduplicación
    if (this.isDuplicate(alert)) {
      console.log('Alert deduplicated:', alert.alert_id);
      return;
    }

    // Almacenar en DB
    await prisma.securityAlert.create({
      data: {
        alert_id: alert.alert_id,
        severity: alert.severity,
        title: alert.title,
        description: alert.description,
        status: 'ACTIVE',
        metadata: alert.metadata
      }
    });

    // Enviar notificaciones según severidad
    switch (alert.severity) {
      case 'P1_CRITICAL':
        await this.sendP1Alert(alert);
        break;
      case 'P2_HIGH':
        await this.sendP2Alert(alert);
        break;
      case 'P3_MEDIUM':
        await this.sendP3Alert(alert);
        break;
      case 'P4_LOW':
        // Solo dashboard, no notificaciones
        break;
    }

    // Broadcast a dashboard en tiempo real
    securityEventEmitter.emit('security_event', {
      event_id: alert.alert_id,
      timestamp: alert.detection_time,
      event_type: 'ALERT_CREATED',
      severity: alert.severity,
      description: alert.description,
      metadata: alert
    });

    // Agregar a cache de recientes (para deduplicación)
    this.addToRecentCache(alert);
  }

  private async sendP1Alert(alert: Alert) {
    // PagerDuty (on-call)
    await createPagerDutyIncident({
      title: alert.title,
      description: alert.description,
      severity: 'critical',
      details: alert
    });

    // Slack con @channel mention
    await sendSlackMessage({
      channel: '#security-alerts',
      text: `🚨 @channel CRITICAL ALERT: ${alert.title}`,
      attachments: [{
        color: 'danger',
        fields: [
          { title: 'Description', value: alert.description },
          { title: 'Affected User', value: alert.affected_user || 'N/A' },
          { title: 'IP Address', value: alert.ip_address || 'N/A' },
          { title: 'Actions', value: alert.recommended_actions.join(', ') }
        ]
      }]
    });

    // Email a security team
    await sendEmail({
      to: ['security-team@gamilit.com', 'cto@gamilit.com'],
      subject: `[P1 CRITICAL] ${alert.title}`,
      html: this.generateAlertEmail(alert)
    });
  }

  private async sendP2Alert(alert: Alert) {
    // Slack (no @channel)
    await sendSlackMessage({
      channel: '#security-alerts',
      text: `⚠️ HIGH PRIORITY: ${alert.title}`,
      attachments: [{
        color: 'warning',
        fields: [
          { title: 'Description', value: alert.description },
          { title: 'Detection Time', value: alert.detection_time.toISOString() }
        ]
      }]
    });

    // Email a security team
    await sendEmail({
      to: ['security-team@gamilit.com'],
      subject: `[P2 HIGH] ${alert.title}`,
      html: this.generateAlertEmail(alert)
    });
  }

  private async sendP3Alert(alert: Alert) {
    // Solo email
    await sendEmail({
      to: ['security-team@gamilit.com'],
      subject: `[P3 MEDIUM] ${alert.title}`,
      html: this.generateAlertEmail(alert)
    });
  }

  private isDuplicate(alert: Alert): boolean {
    // Verificar si alerta similar en últimos 15 minutos
    const alertKey = `${alert.title}:${alert.affected_user}:${alert.ip_address}`;
    const recent = this.recentAlerts.get(alertKey) || [];

    const fifteenMinutesAgo = new Date(Date.now() - 15 * 60 * 1000);
    const duplicates = recent.filter(a => a.detection_time > fifteenMinutesAgo);

    return duplicates.length > 0;
  }

  private addToRecentCache(alert: Alert) {
    const alertKey = `${alert.title}:${alert.affected_user}:${alert.ip_address}`;
    const recent = this.recentAlerts.get(alertKey) || [];
    recent.push(alert);

    // Limpiar alertas > 15 minutos
    const fifteenMinutesAgo = new Date(Date.now() - 15 * 60 * 1000);
    this.recentAlerts.set(
      alertKey,
      recent.filter(a => a.detection_time > fifteenMinutesAgo)
    );
  }

  private generateAlertEmail(alert: Alert): string {
    return `
      <h2 style="color: red;">Security Alert: ${alert.title}</h2>
      <p><strong>Severity:</strong> ${alert.severity}</p>
      <p><strong>Detection Time:</strong> ${alert.detection_time.toISOString()}</p>
      <p><strong>Description:</strong> ${alert.description}</p>
      ${alert.affected_user ? `<p><strong>Affected User:</strong> ${alert.affected_user}</p>` : ''}
      ${alert.ip_address ? `<p><strong>IP Address:</strong> ${alert.ip_address}</p>` : ''}
      <h3>Recommended Actions:</h3>
      <ul>
        ${alert.recommended_actions.map(action => `<li>${action}</li>`).join('')}
      </ul>
      <p><a href="https://dashboard.gamilit.com/alerts/${alert.alert_id}">View in Dashboard</a></p>
    `;
  }
}

export const alertManager = new AlertManager();
```

### Automated Response Implementation

```typescript
// lib/security/automated-response.ts
export async function executeAutomatedResponse(
  threatType: string,
  context: {
    userId?: string;
    ipAddress?: string;
    sessionId?: string;
  }
) {
  const actions = [];

  switch (threatType) {
    case 'BRUTE_FORCE_DETECTED':
      // Bloquear IP temporalmente
      await blockIPTemporarily(context.ipAddress, 15); // 15 minutos
      actions.push(`Blocked IP ${context.ipAddress} for 15 minutes`);

      // Rate limit user
      if (context.userId) {
        await setUserRateLimit(context.userId, 5, 15); // 5 attempts / 15 min
        actions.push(`Rate limited user ${context.userId}`);
      }

      // Alertar
      await alertManager.sendAlert({
        alert_id: generateUUID(),
        severity: 'P2_HIGH',
        title: 'Brute Force Attack Detected',
        description: `40+ failed login attempts from IP ${context.ipAddress}`,
        ip_address: context.ipAddress,
        detection_time: new Date(),
        recommended_actions: ['Investigate IP', 'Check for other affected accounts'],
        metadata: context
      });
      break;

    case 'ACCOUNT_TAKEOVER_SUSPECTED':
      // Terminar todas las sesiones
      await terminateAllUserSessions(context.userId);
      actions.push(`Terminated all sessions for user ${context.userId}`);

      // Require password reset
      await setPasswordResetRequired(context.userId);
      actions.push('Password reset required');

      // Enable forced MFA
      await enableForcedMFA(context.userId);
      actions.push('MFA enforcement enabled');

      // Notify user
      await sendSecurityNotification(context.userId, 'ACCOUNT_TAKEOVER_SUSPECTED');
      actions.push('User notified via email');

      // Critical alert
      await alertManager.sendAlert({
        alert_id: generateUUID(),
        severity: 'P1_CRITICAL',
        title: 'Possible Account Takeover',
        description: `Suspicious activity detected on account ${context.userId}`,
        affected_user: context.userId,
        detection_time: new Date(),
        recommended_actions: ['Contact user', 'Review access logs', 'Forensic analysis'],
        metadata: context
      });
      break;

    case 'THREAT_INTELLIGENCE_MATCH':
      // Block IP permanentemente
      await blockIPPermanently(context.ipAddress);
      actions.push(`Permanently blocked malicious IP ${context.ipAddress}`);

      // Review all actions from this IP
      const suspiciousActions = await getActionsByIP(context.ipAddress);
      actions.push(`Found ${suspiciousActions.length} actions to review`);

      // Create investigation ticket
      await createInvestigationTicket({
        title: `Threat Intelligence Match: ${context.ipAddress}`,
        description: `IP ${context.ipAddress} matched threat intelligence blacklist`,
        priority: 'HIGH',
        assignee: 'security-team'
      });
      actions.push('Investigation ticket created');
      break;

    case 'DATA_EXFILTRATION_PATTERN':
      // Suspend account temporarily
      await suspendUserAccount(context.userId, 'PENDING_INVESTIGATION');
      actions.push(`Suspended account ${context.userId}`);

      // Block download actions
      await blockUserDownloads(context.userId);
      actions.push('Download capability disabled');

      // Alert security lead
      await alertManager.sendAlert({
        alert_id: generateUUID(),
        severity: 'P1_CRITICAL',
        title: 'Possible Data Exfiltration',
        description: `Unusual data download pattern detected for user ${context.userId}`,
        affected_user: context.userId,
        detection_time: new Date(),
        recommended_actions: [
          'Immediate forensic investigation',
          'Review downloaded data',
          'Contact user',
          'Legal consultation if confirmed'
        ],
        metadata: context
      });
      actions.push('Security lead alerted');
      break;
  }

  // Log todas las acciones automatizadas
  await prisma.automatedResponse.create({
    data: {
      threat_type: threatType,
      user_id: context.userId,
      ip_address: context.ipAddress,
      actions_taken: actions,
      timestamp: new Date()
    }
  });

  return { success: true, actions };
}
```

---

## Mockups/Diseños

### Security Monitoring Dashboard

```
┌────────────────────────────────────────────────────────────────┐
│ Security Operations Center (SOC)        [Auto-refresh: ON ⚡]  │
├────────────────────────────────────────────────────────────────┤
│                                                                 │
│ ┌─────────────┐ ┌─────────────┐ ┌─────────────┐ ┌───────────┐│
│ │ 🔵 Events   │ │ 🔴 Alerts   │ │ ⚡ Actions  │ │ 🎯 Threat │││
│ │ 1,245 (24h) │ │ 12 Active   │ │ 45 Auto     │ │ MEDIUM    │││
│ └─────────────┘ └─────────────┘ └─────────────┘ └───────────┘││
│                                                                 │
│ 🔴 Active Alerts (12)                         [View All]       │
│ ┌─────────────────────────────────────────────────────────┐   │
│ │ P1 14:32 - Brute Force from 203.0.113.42   [Investigate]│   │
│ │ P2 14:15 - Account Takeover user@ex.com    [Investigate]│   │
│ │ P2 13:45 - VPN from Russia 198.51.100.15   [Block IP]   │   │
│ └─────────────────────────────────────────────────────────┘   │
│                                                                 │
│ Failed Login Attempts (Last Hour)                              │
│ ┌───────────────────────────────────────────┐                 │
│ │    ▂▃▅▇█▇▅▃▂                              │                 │
│ │ 14:00  14:15  14:30  14:45  15:00         │                 │
│ │ Total: 234 attempts                       │                 │
│ └───────────────────────────────────────────┘                 │
│                                                                 │
│ Top Suspicious IPs                        [Block All]          │
│ ┌─────────────────────────────────────────────────────────┐   │
│ │ 1. 203.0.113.42 (CN)   45 attempts  Risk:95 [Block]     │   │
│ │ 2. 198.51.100.15 (RU)  32 attempts  Risk:87 [Block]     │   │
│ │ 3. 192.0.2.100 (VPN)   18 attempts  Risk:72 [Investigate]│   │
│ └─────────────────────────────────────────────────────────┘   │
│                                                                 │
│ 📡 Live Event Stream                          [Pause]          │
│ ┌─────────────────────────────────────────────────────────┐   │
│ │ 15:02:15 🔴 CRITICAL Login failed user@ex.com            │   │
│ │ 15:02:10 🟡 WARNING  New device detected                 │   │
│ │ 15:02:05 🔵 INFO     Session created                      │   │
│ │ 15:01:58 🔴 CRITICAL Automated response: IP blocked      │   │
│ └─────────────────────────────────────────────────────────┘   │
└────────────────────────────────────────────────────────────────┘
```

---

## Dependencias

### Dependencias Técnicas (Requeridas)
- **US-002-06**: Sistema de Auditoría
  - *Razón*: Audit logs son fuente de datos para monitoreo
  - *Impacto*: Bloqueante

- **US-002-07**: Zero Trust Security
  - *Razón*: Risk scores se muestran en dashboard
  - *Impacto*: Deseable pero no bloqueante

---

## Estimación

**Story Points**: 10 SP
**Horas Estimadas**: 16 horas (2 días)
**Complejidad**: 🔴 Alta
**Riesgo**: 🟡 Medio

---

## Información Adicional

**Prioridad**: 🟡 Alta
**Sprint**: Sprint 2
**Asignado a**: Security Analyst + DevOps Engineer + ML Engineer
**Etiquetas**: `#monitoring` `#security` `#alerts` `#dashboard` `#ml` `#soc`

---

## Progreso

- [ ] 0% - Historia refinada
- [ ] 15% - WebSocket streaming implementado
- [ ] 30% - ML model entrenado
- [ ] 50% - Dashboard completado
- [ ] 70% - Alerting system funcionando
- [ ] 85% - Automated responses implementadas
- [ ] 100% - Deployado y monitoreado

**Progreso Actual**: 0% - Pendiente

---

**Última Revisión**: 2025-10-28
**Próxima Revisión**: Sprint Planning - Sprint 2
**Aprobado por**: Pendiente
