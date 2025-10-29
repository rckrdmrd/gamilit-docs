# Monitoreo y Observabilidad

## Overview

Sistema completo de monitoreo, observabilidad y alerting para garantizar SLA 99.95% uptime, performance óptimo y detección proactiva de issues.

---

## Stack de Monitoreo

```
┌─────────────────────────────────────────────────────────────┐
│                    Monitoring Stack                          │
└─────────────────────────────────────────────────────────────┘

Application Layer:
├── Datadog APM: Application Performance Monitoring
│   ├── Request tracing
│   ├── Service maps
│   ├── Custom metrics
│   └── Performance profiling
│
├── Sentry: Error Tracking & Monitoring
│   ├── Exception capture
│   ├── Stack traces
│   ├── Release tracking
│   └── User context
│
└── LogRocket: Session Replay (Frontend)
    ├── User session recording
    ├── Console logs
    ├── Network activity
    └── Performance metrics

Infrastructure Layer:
├── CloudWatch: AWS Native Monitoring
│   ├── EC2 metrics (CPU, memory, disk)
│   ├── RDS metrics (connections, IOPS)
│   ├── ELB metrics (requests, latency)
│   └── Custom application metrics
│
├── CloudWatch Logs: Centralized Logging
│   ├── Application logs
│   ├── Access logs
│   ├── Error logs
│   └── Audit logs
│
└── AWS X-Ray: Distributed Tracing
    ├── Request paths
    ├── Service calls
    ├── External API latency
    └── Database queries

Synthetic Monitoring:
└── CloudWatch Synthetics
    ├── API endpoint monitoring
    ├── User journey validation
    ├── Geographic availability
    └── Performance baselines

Alerting & Incident Response:
├── PagerDuty: On-call management
├── Slack: Team notifications
└── Email: Escalation notifications
```

---

## Datadog APM Configuration

### APM Setup

#### Backend Integration (Python/FastAPI)

`backend/monitoring/datadog.py`

```python
from ddtrace import patch_all, tracer
from ddtrace.contrib.fastapi import TraceMiddleware
import os

# Patch all supported libraries
patch_all()

# Configure tracer
tracer.configure(
    hostname=os.getenv('DD_AGENT_HOST', 'datadog-agent'),
    port=int(os.getenv('DD_TRACE_AGENT_PORT', 8126)),

    # Service configuration
    service='gamilit-api',
    env=os.getenv('ENVIRONMENT', 'production'),
    version=os.getenv('APP_VERSION', '1.0.0'),

    # Sampling
    priority_sampling=True,

    # Analytics
    analytics_enabled=True,
)

def setup_datadog_middleware(app):
    """Add Datadog tracing middleware to FastAPI app"""
    app.add_middleware(
        TraceMiddleware,
        service='gamilit-api',
        distributed_tracing=True,
    )

    return app
```

`backend/main.py`

```python
from fastapi import FastAPI
from monitoring.datadog import setup_datadog_middleware
from datadog import statsd

app = FastAPI()

# Add Datadog middleware
app = setup_datadog_middleware(app)

@app.middleware("http")
async def add_metrics_middleware(request, call_next):
    """Custom metrics for business logic"""

    # Increment request counter
    statsd.increment(
        'gamilit.api.request.count',
        tags=[
            f'endpoint:{request.url.path}',
            f'method:{request.method}',
        ]
    )

    # Track request duration
    with statsd.timed(
        'gamilit.api.request.duration',
        tags=[f'endpoint:{request.url.path}']
    ):
        response = await call_next(request)

    # Track response status
    statsd.increment(
        'gamilit.api.response.status',
        tags=[
            f'status_code:{response.status_code}',
            f'endpoint:{request.url.path}',
        ]
    )

    return response

@app.post("/api/cv/upload")
async def upload_cv(file: UploadFile):
    """Example endpoint with custom metrics"""

    # Track CV upload
    statsd.increment('gamilit.cv.upload.count')

    with statsd.timed('gamilit.cv.upload.duration'):
        # Process CV
        result = await process_cv(file)

    # Track file size
    statsd.histogram(
        'gamilit.cv.upload.size',
        file.size,
        tags=['format:pdf']
    )

    return result
```

#### Frontend Integration (React)

`frontend/src/monitoring/datadog.ts`

```typescript
import { datadogRum } from '@datadog/browser-rum';
import { datadogLogs } from '@datadog/browser-logs';

export const initDatadog = () => {
  // RUM (Real User Monitoring)
  datadogRum.init({
    applicationId: process.env.REACT_APP_DD_APPLICATION_ID!,
    clientToken: process.env.REACT_APP_DD_CLIENT_TOKEN!,
    site: 'datadoghq.com',
    service: 'gamilit-frontend',
    env: process.env.REACT_APP_ENVIRONMENT,
    version: process.env.REACT_APP_VERSION,

    // Sampling
    sessionSampleRate: 100,
    sessionReplaySampleRate: 20,

    // Tracking
    trackUserInteractions: true,
    trackResources: true,
    trackLongTasks: true,

    // Privacy
    defaultPrivacyLevel: 'mask-user-input',
  });

  // Logs
  datadogLogs.init({
    clientToken: process.env.REACT_APP_DD_CLIENT_TOKEN!,
    site: 'datadoghq.com',
    service: 'gamilit-frontend',
    env: process.env.REACT_APP_ENVIRONMENT,
    forwardErrorsToLogs: true,
    sessionSampleRate: 100,
  });

  // Start session recording
  datadogRum.startSessionReplayRecording();
};

// Custom tracking helpers
export const trackCVUpload = (fileSize: number, duration: number) => {
  datadogRum.addAction('cv_upload', {
    file_size: fileSize,
    duration_ms: duration,
  });

  datadogLogs.logger.info('CV uploaded', {
    file_size: fileSize,
    duration_ms: duration,
  });
};

export const trackMatchingResult = (score: number, jobCount: number) => {
  datadogRum.addAction('matching_complete', {
    score,
    job_count: jobCount,
  });
};

export const trackError = (error: Error, context?: Record<string, any>) => {
  datadogLogs.logger.error(error.message, {
    error: error.stack,
    ...context,
  });
};
```

### Custom Metrics

#### Application Metrics

```python
# Backend custom metrics
custom_metrics = {
    # User activity
    'gamilit.user.login.count': 'counter',
    'gamilit.user.registration.count': 'counter',
    'gamilit.user.session.duration': 'histogram',

    # CV processing
    'gamilit.cv.upload.count': 'counter',
    'gamilit.cv.upload.duration': 'histogram',
    'gamilit.cv.upload.size': 'histogram',
    'gamilit.cv.parsing.success': 'counter',
    'gamilit.cv.parsing.failure': 'counter',

    # Matching engine
    'gamilit.matching.request.count': 'counter',
    'gamilit.matching.duration': 'histogram',
    'gamilit.matching.score': 'gauge',
    'gamilit.matching.jobs_matched': 'histogram',

    # Job scraping
    'gamilit.scraping.jobs_scraped': 'counter',
    'gamilit.scraping.duration': 'histogram',
    'gamilit.scraping.errors': 'counter',
    'gamilit.scraping.source': 'counter',  # tagged by source

    # API performance
    'gamilit.api.request.count': 'counter',
    'gamilit.api.request.duration': 'histogram',
    'gamilit.api.response.status': 'counter',

    # Database
    'gamilit.db.connection_pool.usage': 'gauge',
    'gamilit.db.query.duration': 'histogram',
    'gamilit.db.query.slow': 'counter',

    # Cache
    'gamilit.cache.hit': 'counter',
    'gamilit.cache.miss': 'counter',
    'gamilit.cache.hit_rate': 'gauge',

    # Queue
    'gamilit.queue.job.enqueued': 'counter',
    'gamilit.queue.job.processing': 'gauge',
    'gamilit.queue.job.completed': 'counter',
    'gamilit.queue.job.failed': 'counter',
    'gamilit.queue.job.duration': 'histogram',

    # Business metrics
    'gamilit.revenue.mrr': 'gauge',
    'gamilit.users.active_monthly': 'gauge',
    'gamilit.users.active_daily': 'gauge',
    'gamilit.conversions.cv_to_match': 'gauge',
}
```

### Dashboards

#### 1. Infrastructure Dashboard

**Widgets**:

```yaml
Infrastructure Overview:
  - Row 1: System Health
    - EC2 CPU Utilization (by AZ)
    - EC2 Memory Utilization
    - Auto Scaling Group Size
    - EC2 Network In/Out

  - Row 2: Load Balancer
    - Request Count (per minute)
    - Target Response Time (P50, P95, P99)
    - Healthy/Unhealthy Target Count
    - HTTP 4xx/5xx Errors

  - Row 3: Database
    - RDS CPU/Memory
    - Database Connections
    - Read/Write IOPS
    - Replication Lag

  - Row 4: Cache
    - Redis Memory Usage
    - Cache Hit Rate
    - Commands Processed/sec
    - Evicted Keys

  - Row 5: Storage
    - S3 Bucket Size
    - S3 Request Count
    - CloudFront Bandwidth
    - CloudFront Cache Hit Ratio
```

#### 2. Application Dashboard

```yaml
Application Performance:
  - Row 1: Overview
    - Request Rate (rpm)
    - Error Rate (%)
    - Apdex Score
    - Active Users

  - Row 2: Latency
    - API Latency Heatmap
    - P50/P75/P95/P99 Latency
    - Slowest Endpoints (Top 10)
    - Database Query Time

  - Row 3: Errors
    - Error Count (by type)
    - Error Rate Trend
    - Top Error Messages
    - Failed Requests by Endpoint

  - Row 4: Business Metrics
    - CV Uploads (per hour)
    - Matching Jobs Completed
    - Job Scraping Status
    - User Registrations

  - Row 5: Service Map
    - Request flow visualization
    - Inter-service latency
    - External API dependencies
    - Error hotspots
```

#### 3. User Experience Dashboard

```yaml
Real User Monitoring:
  - Row 1: Core Web Vitals
    - Largest Contentful Paint (LCP)
    - First Input Delay (FID)
    - Cumulative Layout Shift (CLS)
    - Time to Interactive (TTI)

  - Row 2: Page Performance
    - Page Load Time (P50, P95)
    - Time to First Byte (TTFB)
    - DOM Content Loaded
    - Resource Load Time

  - Row 3: User Journey
    - Session Duration
    - Pages per Session
    - Bounce Rate
    - User Actions (CV upload, matching)

  - Row 4: Errors
    - JavaScript Errors
    - AJAX Errors
    - Console Errors
    - Affected Users

  - Row 5: Geographic
    - Response Time by Country
    - Active Sessions by Region
    - Error Rate by Location
```

#### 4. Business Metrics Dashboard

```yaml
Business KPIs:
  - Row 1: Users
    - Daily Active Users (DAU)
    - Monthly Active Users (MAU)
    - New Registrations
    - User Retention Rate

  - Row 2: Engagement
    - CVs Uploaded (daily)
    - Matching Requests
    - Jobs Viewed
    - Application Rate

  - Row 3: Conversion
    - Registration to CV Upload
    - CV Upload to First Match
    - Match to Application
    - Funnel Visualization

  - Row 4: Revenue (if applicable)
    - Monthly Recurring Revenue (MRR)
    - Customer Acquisition Cost (CAC)
    - Lifetime Value (LTV)
    - Churn Rate
```

---

## Distributed Tracing

### Trace Configuration

```python
from ddtrace import tracer
from ddtrace.propagation.http import HTTPPropagator

@app.middleware("http")
async def trace_middleware(request, call_next):
    """Extract trace context from headers"""

    # Extract parent trace context
    propagator = HTTPPropagator()
    context = propagator.extract(request.headers)

    if context:
        tracer.context_provider.activate(context)

    # Create span for this request
    with tracer.trace(
        "http.request",
        service="gamilit-api",
        resource=f"{request.method} {request.url.path}",
    ) as span:
        # Add tags
        span.set_tag("http.method", request.method)
        span.set_tag("http.url", str(request.url))
        span.set_tag("http.user_agent", request.headers.get("user-agent"))

        # Execute request
        response = await call_next(request)

        # Add response tags
        span.set_tag("http.status_code", response.status_code)

        if response.status_code >= 400:
            span.error = 1

        return response
```

### Critical Path Tracing

```python
@tracer.wrap(service="gamilit-api", resource="cv_processing")
async def process_cv(file: UploadFile, user_id: str):
    """CV processing with detailed tracing"""

    # Span 1: Upload to S3
    with tracer.trace("s3.upload") as span:
        span.set_tag("file.size", file.size)
        span.set_tag("file.type", file.content_type)
        s3_key = await upload_to_s3(file)

    # Span 2: Parse CV
    with tracer.trace("cv.parse") as span:
        span.set_tag("parser.version", "2.0")
        parsed_data = await parse_cv(s3_key)
        span.set_tag("cv.sections", len(parsed_data.sections))

    # Span 3: Extract skills
    with tracer.trace("cv.extract_skills") as span:
        skills = await extract_skills(parsed_data)
        span.set_tag("skills.count", len(skills))

    # Span 4: Store in database
    with tracer.trace("db.insert") as span:
        span.set_tag("db.table", "cvs")
        cv_id = await store_cv(user_id, parsed_data, skills)

    # Span 5: Trigger matching
    with tracer.trace("matching.trigger") as span:
        span.set_tag("user_id", user_id)
        span.set_tag("cv_id", cv_id)
        await trigger_matching(cv_id)

    return cv_id
```

---

## Error Tracking (Sentry)

### Sentry Configuration

#### Backend Setup

`backend/monitoring/sentry.py`

```python
import sentry_sdk
from sentry_sdk.integrations.fastapi import FastApiIntegration
from sentry_sdk.integrations.sqlalchemy import SqlalchemyIntegration
from sentry_sdk.integrations.redis import RedisIntegration
import os

def init_sentry():
    """Initialize Sentry error tracking"""

    sentry_sdk.init(
        dsn=os.getenv('SENTRY_DSN'),
        environment=os.getenv('ENVIRONMENT', 'production'),
        release=os.getenv('APP_VERSION', '1.0.0'),

        # Integrations
        integrations=[
            FastApiIntegration(),
            SqlalchemyIntegration(),
            RedisIntegration(),
        ],

        # Performance monitoring
        traces_sample_rate=1.0,

        # Profiling
        profiles_sample_rate=1.0,

        # Context
        send_default_pii=False,
        attach_stacktrace=True,

        # Error filtering
        before_send=before_send_filter,
    )

def before_send_filter(event, hint):
    """Filter out noise before sending to Sentry"""

    # Ignore specific errors
    if 'exc_info' in hint:
        exc_type, exc_value, tb = hint['exc_info']

        # Ignore health check timeouts
        if 'health' in str(exc_value).lower():
            return None

        # Ignore rate limit errors (expected)
        if isinstance(exc_value, RateLimitError):
            return None

    # Add custom context
    event['tags']['deployment'] = os.getenv('DEPLOYMENT_ID')
    event['tags']['region'] = os.getenv('AWS_REGION')

    return event
```

#### Custom Error Capture

```python
from sentry_sdk import capture_exception, capture_message, set_user, set_context

@app.post("/api/matching/start")
async def start_matching(cv_id: str, user: User = Depends(get_current_user)):
    """Matching endpoint with error tracking"""

    # Set user context
    set_user({
        "id": user.id,
        "email": user.email,
        "username": user.username,
    })

    # Set custom context
    set_context("matching", {
        "cv_id": cv_id,
        "user_tier": user.subscription_tier,
    })

    try:
        result = await run_matching(cv_id)
        return result

    except MatchingError as e:
        # Capture with additional context
        capture_exception(e)
        raise HTTPException(status_code=500, detail="Matching failed")

    except ExternalAPIError as e:
        # Log but don't fail request
        capture_message(
            f"External API error: {e}",
            level="warning",
            extras={"cv_id": cv_id}
        )
        # Fallback behavior
        return await run_matching_fallback(cv_id)
```

#### Frontend Setup

`frontend/src/monitoring/sentry.ts`

```typescript
import * as Sentry from '@sentry/react';
import { BrowserTracing } from '@sentry/tracing';

export const initSentry = () => {
  Sentry.init({
    dsn: process.env.REACT_APP_SENTRY_DSN,
    environment: process.env.REACT_APP_ENVIRONMENT,
    release: process.env.REACT_APP_VERSION,

    integrations: [
      new BrowserTracing({
        tracingOrigins: ['localhost', 'gamilit.com', /^\//],
      }),
    ],

    tracesSampleRate: 1.0,

    beforeSend(event, hint) {
      // Filter development errors
      if (process.env.NODE_ENV === 'development') {
        return null;
      }

      // Add custom tags
      event.tags = {
        ...event.tags,
        deployment: process.env.REACT_APP_DEPLOYMENT_ID,
      };

      return event;
    },
  });
};

// Error boundary
export const SentryErrorBoundary = Sentry.ErrorBoundary;

// Custom error capture
export const captureError = (error: Error, context?: Record<string, any>) => {
  Sentry.withScope((scope) => {
    if (context) {
      Object.entries(context).forEach(([key, value]) => {
        scope.setContext(key, value);
      });
    }
    Sentry.captureException(error);
  });
};
```

---

## Alerting Strategy

### Alert Severity Levels

#### P1 - Critical (Immediate Response)

**Response Time**: <5 minutes
**Notification**: PagerDuty + Slack + SMS

```yaml
P1_Alerts:
  - name: API Down
    condition: Error rate >5% for 2 minutes
    impact: Complete service outage

  - name: Database Connection Failure
    condition: Connection errors >10 in 1 minute
    impact: Data access unavailable

  - name: Payment Processing Failed
    condition: Payment errors >5 in 5 minutes
    impact: Revenue loss

  - name: Security Breach Detected
    condition: Unauthorized access attempts >100/min
    impact: Security incident
```

#### P2 - High (15-minute Response)

**Response Time**: <15 minutes
**Notification**: Slack + Email

```yaml
P2_Alerts:
  - name: High Latency
    condition: P95 latency >500ms for 5 minutes
    impact: Poor user experience

  - name: Error Rate Elevated
    condition: Error rate >1% for 10 minutes
    impact: Degraded service quality

  - name: Auto Scaling Max Capacity
    condition: ASG at max size for 5 minutes
    impact: Cannot scale to demand

  - name: Database CPU High
    condition: RDS CPU >80% for 10 minutes
    impact: Potential performance degradation

  - name: Cache Miss Rate High
    condition: Cache hit rate <60% for 10 minutes
    impact: Increased database load
```

#### P3 - Medium (1-hour Response)

**Response Time**: <1 hour
**Notification**: Slack

```yaml
P3_Alerts:
  - name: Slow Queries
    condition: Query time >1s count >100 in 15 minutes
    impact: Performance degradation

  - name: Disk Space Warning
    condition: Disk usage >70%
    impact: Potential storage issues

  - name: Background Job Backlog
    condition: Queue depth >1000 for 30 minutes
    impact: Delayed processing

  - name: Certificate Expiring Soon
    condition: SSL cert expires in <30 days
    impact: Potential service disruption
```

#### P4 - Low (4-hour Response)

**Response Time**: <4 hours
**Notification**: Email

```yaml
P4_Alerts:
  - name: Unusual Traffic Pattern
    condition: Request rate deviation >50% from baseline
    impact: Potential anomaly

  - name: Backup Duration Long
    condition: Backup taking >2x normal time
    impact: Backup window concern

  - name: Cost Anomaly
    condition: Daily AWS cost >20% above forecast
    impact: Budget overrun risk
```

### CloudWatch Alarms

#### Application Alarms

```python
import boto3

cloudwatch = boto3.client('cloudwatch')

# API Error Rate
cloudwatch.put_metric_alarm(
    AlarmName='gamilit-api-error-rate-high',
    ComparisonOperator='GreaterThanThreshold',
    EvaluationPeriods=2,
    MetricName='HTTPCode_Target_5XX_Count',
    Namespace='AWS/ApplicationELB',
    Period=60,
    Statistic='Sum',
    Threshold=50,
    ActionsEnabled=True,
    AlarmActions=['arn:aws:sns:us-east-1:ACCOUNT:critical-alerts'],
    AlarmDescription='Alert when API error rate is high',
    Dimensions=[
        {'Name': 'LoadBalancer', 'Value': 'app/gamilit-alb/xxx'},
        {'Name': 'TargetGroup', 'Value': 'targetgroup/gamilit-backend-tg/yyy'},
    ]
)

# API Latency
cloudwatch.put_metric_alarm(
    AlarmName='gamilit-api-latency-high',
    ComparisonOperator='GreaterThanThreshold',
    EvaluationPeriods=3,
    Metrics=[
        {
            'Id': 'latency',
            'MetricStat': {
                'Metric': {
                    'Namespace': 'AWS/ApplicationELB',
                    'MetricName': 'TargetResponseTime',
                    'Dimensions': [
                        {'Name': 'LoadBalancer', 'Value': 'app/gamilit-alb/xxx'},
                    ]
                },
                'Period': 60,
                'Stat': 'p95',
            },
            'ReturnData': True,
        },
    ],
    Threshold=0.5,  # 500ms
    ActionsEnabled=True,
    AlarmActions=['arn:aws:sns:us-east-1:ACCOUNT:high-priority-alerts'],
    AlarmDescription='Alert when API P95 latency >500ms',
)

# Database Connections
cloudwatch.put_metric_alarm(
    AlarmName='gamilit-db-connections-high',
    ComparisonOperator='GreaterThanThreshold',
    EvaluationPeriods=2,
    MetricName='DatabaseConnections',
    Namespace='AWS/RDS',
    Period=300,
    Statistic='Average',
    Threshold=150,  # 75% of max 200
    ActionsEnabled=True,
    AlarmActions=['arn:aws:sns:us-east-1:ACCOUNT:medium-priority-alerts'],
    AlarmDescription='Alert when DB connections are high',
    Dimensions=[
        {'Name': 'DBInstanceIdentifier', 'Value': 'gamilit-db-production'},
    ]
)
```

### Datadog Monitors

```python
from datadog_api_client import ApiClient, Configuration
from datadog_api_client.v1.api.monitors_api import MonitorsApi
from datadog_api_client.v1.model.monitor import Monitor
from datadog_api_client.v1.model.monitor_type import MonitorType

configuration = Configuration()
with ApiClient(configuration) as api_client:
    api_instance = MonitorsApi(api_client)

    # Apdex score monitor
    monitor = Monitor(
        name="Low Apdex Score",
        type=MonitorType.METRIC_ALERT,
        query="avg(last_5m):avg:trace.fastapi.request.apdex{env:production} < 0.9",
        message="""
        Apdex score has dropped below 0.9

        This indicates user experience degradation.

        @slack-ops-alerts
        @pagerduty-critical
        """,
        tags=["env:production", "service:gamilit-api"],
        priority=1,
        options={
            "notify_no_data": True,
            "no_data_timeframe": 10,
            "notify_audit": True,
            "require_full_window": False,
            "include_tags": True,
            "escalation_message": "Apdex still low after 15 minutes",
            "thresholds": {
                "critical": 0.9,
                "warning": 0.95,
            }
        }
    )

    api_instance.create_monitor(body=monitor)
```

---

## Synthetic Monitoring

### CloudWatch Synthetics Canaries

```python
import boto3

synthetics = boto3.client('synthetics')

# API Health Check Canary
synthetics.create_canary(
    Name='gamilit-api-health-check',
    Code={
        'S3Bucket': 'gamilit-synthetics',
        'S3Key': 'canaries/api-health-check.zip',
        'Handler': 'apiCanary.handler',
    },
    ArtifactS3Location='s3://gamilit-synthetics/results/',
    ExecutionRoleArn='arn:aws:iam::ACCOUNT:role/CloudWatchSyntheticsRole',
    Schedule={
        'Expression': 'rate(5 minutes)',
        'DurationInSeconds': 0,
    },
    RunConfig={
        'TimeoutInSeconds': 60,
        'MemoryInMB': 960,
        'ActiveTracing': True,
    },
    SuccessRetentionPeriodInDays=31,
    FailureRetentionPeriodInDays=31,
    RuntimeVersion='syn-nodejs-puppeteer-3.9',
    Tags={
        'Environment': 'production',
        'Service': 'gamilit-api',
    }
)
```

### Canary Script

`canaries/api-health-check.js`

```javascript
const synthetics = require('Synthetics');
const log = require('SyntheticsLogger');
const https = require('https');

const apiCanary = async function () {
  // API endpoints to monitor
  const endpoints = [
    { url: 'https://gamilit.com/api/health', expectedStatus: 200 },
    { url: 'https://gamilit.com/api/v1/jobs', expectedStatus: 200 },
    { url: 'https://gamilit.com/api/v1/cv/status', expectedStatus: 401 }, // Requires auth
  ];

  for (const endpoint of endpoints) {
    log.info(`Checking ${endpoint.url}`);

    const startTime = Date.now();

    const response = await new Promise((resolve, reject) => {
      https.get(endpoint.url, (res) => {
        let data = '';
        res.on('data', (chunk) => { data += chunk; });
        res.on('end', () => resolve({ status: res.statusCode, data }));
      }).on('error', reject);
    });

    const duration = Date.now() - startTime;

    // Validate response
    if (response.status !== endpoint.expectedStatus) {
      throw new Error(
        `Unexpected status code: ${response.status} (expected ${endpoint.expectedStatus})`
      );
    }

    // Check latency
    if (duration > 1000) {
      log.warn(`High latency detected: ${duration}ms`);
    }

    // Publish custom metrics
    await synthetics.addUserAgent(
      `CloudWatchSynthetics/${synthetics.getRuntimeVersion()}`
    );

    log.info(`✓ ${endpoint.url} responded in ${duration}ms`);
  }

  log.info('All health checks passed');
};

exports.handler = async () => {
  return await synthetics.executeHttpStep('API Health Check', apiCanary);
};
```

---

## Runbooks

### Runbook Template

```markdown
# Runbook: [Alert Name]

## Alert Details
- **Severity**: P1/P2/P3/P4
- **Service**: gamilit-api/gamilit-frontend
- **Component**: Database/API/Cache/etc.

## Symptoms
- [What the user experiences]
- [Observable symptoms]

## Detection
- **Alert Name**: [CloudWatch/Datadog alert name]
- **Condition**: [Threshold that triggered]
- **Dashboard**: [Link to relevant dashboard]

## Impact Assessment
- **User Impact**: [High/Medium/Low]
- **Business Impact**: [Revenue/Reputation/etc.]
- **Affected Users**: [All/Subset/None]

## Investigation Steps
1. Check dashboard: [Link]
2. Review logs: [CloudWatch Logs query]
3. Verify metrics: [Specific metrics to check]
4. Check recent deploys: [GitHub/CI-CD]

## Resolution Steps

### Immediate Actions
1. [Step 1 with command]
2. [Step 2 with command]

### Root Cause Fix
1. [Step 1]
2. [Step 2]

## Rollback Procedure
```bash
# Command to rollback if needed
```

## Validation
- [ ] Alert cleared
- [ ] Metrics returned to normal
- [ ] User impact resolved

## Escalation
- **L1**: On-call DevOps (PagerDuty)
- **L2**: Senior SRE
- **L3**: Engineering Manager

## Post-Incident
- [ ] Update runbook if steps changed
- [ ] Create Jira ticket for root cause
- [ ] Schedule post-mortem if P1/P2

## Related Documentation
- [Architecture doc]
- [Deployment guide]
```

### Example Runbook: High API Latency

```markdown
# Runbook: High API Latency

## Alert Details
- **Severity**: P2
- **Service**: gamilit-api
- **Component**: Backend API

## Symptoms
- API requests taking >500ms (P95)
- Users experiencing slow page loads
- Matching jobs timing out

## Detection
- **Alert**: "gamilit-api-latency-high"
- **Condition**: P95 latency >500ms for 5 minutes
- **Dashboard**: https://app.datadoghq.com/dashboard/abc123

## Impact Assessment
- **User Impact**: Medium (slow but functional)
- **Business Impact**: User satisfaction, potential churn
- **Affected Users**: All users

## Investigation Steps

1. **Check APM Dashboard**
   - https://app.datadoghq.com/apm/services/gamilit-api
   - Identify slow endpoints

2. **Review Database Performance**
   ```bash
   # Check slow queries
   aws rds describe-db-log-files \
     --db-instance-identifier gamilit-db-production
   ```

3. **Check Auto Scaling**
   ```bash
   aws autoscaling describe-auto-scaling-groups \
     --auto-scaling-group-names gamilit-backend-asg
   ```

4. **Verify Cache Hit Rate**
   ```bash
   # Check Redis metrics
   aws cloudwatch get-metric-statistics \
     --namespace AWS/ElastiCache \
     --metric-name CacheHitRate \
     --start-time $(date -u -d '1 hour ago' +%Y-%m-%dT%H:%M:%S) \
     --end-time $(date -u +%Y-%m-%dT%H:%M:%S) \
     --period 300 \
     --statistics Average
   ```

## Resolution Steps

### Immediate Actions

1. **Scale up backend instances**
   ```bash
   aws autoscaling set-desired-capacity \
     --auto-scaling-group-name gamilit-backend-asg \
     --desired-capacity 6
   ```

2. **Warm up cache** (if cache miss rate high)
   ```bash
   # Run cache warming script
   python scripts/warm_cache.py
   ```

3. **Kill long-running queries** (if database issue)
   ```sql
   SELECT pg_terminate_backend(pid)
   FROM pg_stat_activity
   WHERE state = 'active'
     AND query_start < NOW() - INTERVAL '5 minutes';
   ```

### Root Cause Fix

1. **Optimize slow queries**
   - Identify from RDS Performance Insights
   - Add missing indexes
   - Optimize query logic

2. **Increase cache TTL**
   - Review cache configuration
   - Adjust TTL for frequently accessed data

3. **Review recent deployments**
   - Check if new code introduced inefficiency
   - Consider rollback if regression

## Validation
- [ ] P95 latency <200ms
- [ ] No timeout errors in logs
- [ ] Apdex score >0.95
- [ ] User complaints stopped

## Escalation
- **L1**: On-call DevOps
- **L2**: Backend Lead Engineer
- **L3**: CTO

## Post-Incident
- [ ] Identify root cause
- [ ] Implement permanent fix
- [ ] Add monitoring to prevent recurrence
- [ ] Update capacity planning
```

---

## Log Aggregation

### Structured Logging

```python
import structlog
import logging

# Configure structured logging
structlog.configure(
    processors=[
        structlog.stdlib.filter_by_level,
        structlog.stdlib.add_logger_name,
        structlog.stdlib.add_log_level,
        structlog.stdlib.PositionalArgumentsFormatter(),
        structlog.processors.TimeStamper(fmt="iso"),
        structlog.processors.StackInfoRenderer(),
        structlog.processors.format_exc_info,
        structlog.processors.UnicodeDecoder(),
        structlog.processors.JSONRenderer()
    ],
    context_class=dict,
    logger_factory=structlog.stdlib.LoggerFactory(),
    cache_logger_on_first_use=True,
)

logger = structlog.get_logger()

# Usage
logger.info(
    "cv_uploaded",
    user_id=user.id,
    cv_id=cv.id,
    file_size=file.size,
    duration_ms=duration,
)

logger.error(
    "matching_failed",
    user_id=user.id,
    cv_id=cv.id,
    error=str(error),
    stack_trace=traceback.format_exc(),
)
```

### CloudWatch Logs Insights Queries

```sql
-- Find errors in last hour
fields @timestamp, @message, level, error
| filter level = "ERROR"
| sort @timestamp desc
| limit 100

-- Slow API requests
fields @timestamp, endpoint, duration_ms, user_id
| filter duration_ms > 1000
| sort duration_ms desc
| limit 50

-- User journey tracking
fields @timestamp, user_id, action, details
| filter user_id = "user_123"
| sort @timestamp asc

-- Error rate by endpoint
stats count(*) as error_count by endpoint, error_type
| filter level = "ERROR"
| sort error_count desc
```

---

## Performance Baselines

### Baseline Metrics

```yaml
API_Performance_Baselines:
  Latency:
    P50: 50ms
    P75: 100ms
    P95: 200ms
    P99: 500ms

  Throughput:
    Requests_Per_Minute: 1000-5000
    Peak_RPM: 10000

  Error_Rate:
    Target: <0.1%
    Warning: >0.5%
    Critical: >1%

  Apdex_Score:
    Target: >0.95
    Warning: <0.9
    Critical: <0.8

Database_Performance_Baselines:
  Query_Time:
    P95: 50ms
    P99: 200ms

  Connection_Pool:
    Utilization: 30-70%
    Max_Connections: 200

  IOPS:
    Average: 1000-5000
    Peak: 12000

Infrastructure_Baselines:
  CPU_Utilization:
    Normal: 40-70%
    Warning: >80%
    Critical: >90%

  Memory_Utilization:
    Normal: 50-70%
    Warning: >80%
    Critical: >90%

  Disk_Usage:
    Normal: <70%
    Warning: >80%
    Critical: >90%
```

---

## Cost Monitoring

### Cost Allocation Tags

```yaml
Tags:
  Environment: production/staging/development
  Service: gamilit-api/gamilit-frontend
  Team: backend/frontend/devops
  CostCenter: engineering
  Project: gamilit
```

### Budget Alerts

```python
import boto3

budgets = boto3.client('budgets')

# Monthly budget
budgets.create_budget(
    AccountId='ACCOUNT_ID',
    Budget={
        'BudgetName': 'gamilit-monthly-budget',
        'BudgetLimit': {
            'Amount': '3000',
            'Unit': 'USD'
        },
        'TimeUnit': 'MONTHLY',
        'BudgetType': 'COST',
        'CostFilters': {
            'TagKeyValue': ['user:Project$gamilit']
        }
    },
    NotificationsWithSubscribers=[
        {
            'Notification': {
                'NotificationType': 'ACTUAL',
                'ComparisonOperator': 'GREATER_THAN',
                'Threshold': 80,
                'ThresholdType': 'PERCENTAGE'
            },
            'Subscribers': [
                {
                    'SubscriptionType': 'EMAIL',
                    'Address': 'devops@gamilit.com'
                }
            ]
        }
    ]
)
```

---

## SLA Tracking

### SLA Definition

```yaml
Service_Level_Agreement:
  Uptime:
    Target: 99.95%
    Monthly_Downtime_Allowed: 21.6 minutes

  Performance:
    API_Latency_P95: <200ms
    Page_Load_Time: <2s

  Availability:
    API_Success_Rate: >99.9%
    Error_Rate: <0.1%

  Support:
    Response_Time_P1: <15 minutes
    Response_Time_P2: <1 hour
    Response_Time_P3: <4 hours
```

### SLA Monitoring Dashboard

```python
# Calculate SLA compliance
def calculate_sla_compliance(start_date, end_date):
    """Calculate SLA compliance for period"""

    # Get uptime metrics
    uptime_metrics = cloudwatch.get_metric_statistics(
        Namespace='AWS/ApplicationELB',
        MetricName='HealthyHostCount',
        StartTime=start_date,
        EndTime=end_date,
        Period=300,
        Statistics=['Average']
    )

    # Calculate uptime percentage
    total_minutes = (end_date - start_date).total_seconds() / 60
    downtime_minutes = calculate_downtime(uptime_metrics)
    uptime_percentage = ((total_minutes - downtime_minutes) / total_minutes) * 100

    # Get error rate
    error_rate = calculate_error_rate(start_date, end_date)

    # Get latency P95
    latency_p95 = get_latency_p95(start_date, end_date)

    return {
        'uptime_percentage': uptime_percentage,
        'uptime_sla_met': uptime_percentage >= 99.95,
        'error_rate': error_rate,
        'error_rate_sla_met': error_rate < 0.1,
        'latency_p95': latency_p95,
        'latency_sla_met': latency_p95 < 200,
        'overall_sla_met': all([
            uptime_percentage >= 99.95,
            error_rate < 0.1,
            latency_p95 < 200,
        ])
    }
```

---

**Última Actualización**: 2025-10-28
**Mantenido Por**: DevOps & SRE Team
**Revisión**: Mensual
