# US-006-03: Performance Testing

## Información Básica

- **ID**: US-006-03
- **Título**: Performance Testing - Load Testing 10K+ Users y Optimización
- **Epic**: EP006 - Testing and QA Comprehensive
- **Categoría**: Performance Testing
- **Sprint**: Sprint 12
- **Estimación**: 15 Story Points
- **Complejidad**: Alta
- **Prioridad**: Crítica
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** Performance Engineer del equipo Gamilit
**Quiero** ejecutar pruebas de carga, estrés y rendimiento para validar que el sistema soporta 10,000+ usuarios concurrentes
**Para** garantizar una experiencia fluida en producción y detectar cuellos de botella antes del lanzamiento

---

## Valor de Negocio

### Impacto en Experiencia de Usuario
- **Tiempo de Respuesta**: Garantizar <2s de carga de página (p95) para retención de usuarios
- **Escalabilidad**: Validar que el sistema soporta crecimiento de usuarios sin degradación
- **Confiabilidad**: Identificar puntos de fallo bajo alta carga antes de afectar usuarios reales
- **Costos de Infraestructura**: Optimizar recursos para reducir costos operacionales

### Métricas de Éxito
- **Concurrent Users**: Sistema estable con 10,000+ usuarios simultáneos
- **Page Load Time**: <2 segundos (p95), <3 segundos (p99)
- **API Response Time**: <500ms (p95), <1s (p99)
- **Error Rate**: <0.1% bajo carga normal, <1% bajo estrés
- **Lighthouse Score**: ≥90 en Performance

---

## Criterios de Aceptación

### CA-01: Load Testing con k6 - 10K Usuarios Concurrentes
**Dado** que necesitamos validar capacidad del sistema
**Cuando** se ejecuta load testing con k6
**Entonces** debe:
- Simular 10,000 usuarios concurrentes durante 15 minutos
- Mantener tiempo de respuesta promedio <500ms
- Error rate <0.1% durante carga sostenida
- CPU <70%, RAM <80% en servidores
- Database connections <80% del pool máximo

**Script de k6 para Load Testing**:
```javascript
// performance/load-test.js
import http from 'k6/http'
import { check, sleep } from 'k6'
import { Rate, Trend } from 'k6/metrics'

// Custom metrics
const errorRate = new Rate('errors')
const apiResponseTime = new Trend('api_response_time')

export const options = {
  stages: [
    { duration: '2m', target: 1000 },   // Ramp-up to 1K users
    { duration: '3m', target: 5000 },   // Ramp-up to 5K users
    { duration: '5m', target: 10000 },  // Ramp-up to 10K users
    { duration: '15m', target: 10000 }, // Sustain 10K users
    { duration: '3m', target: 5000 },   // Ramp-down to 5K
    { duration: '2m', target: 0 },      // Ramp-down to 0
  ],
  thresholds: {
    http_req_duration: ['p(95)<500', 'p(99)<1000'], // 95% < 500ms, 99% < 1s
    http_req_failed: ['rate<0.01'], // Error rate < 1%
    errors: ['rate<0.01'],
  },
}

const BASE_URL = __ENV.BASE_URL || 'https://staging.gamilit.com'

export function setup() {
  // Authenticate and get token
  const loginRes = http.post(`${BASE_URL}/api/auth/login`, {
    email: 'loadtest@gamilit.com',
    password: 'LoadTest123!',
  })

  return { authToken: loginRes.json('token') }
}

export default function (data) {
  const params = {
    headers: {
      'Authorization': `Bearer ${data.authToken}`,
      'Content-Type': 'application/json',
    },
  }

  // Simulate user journey
  const scenarios = [
    loadDashboard,
    loadMechanics,
    completeCrossword,
    viewLeaderboard,
    updateProfile,
  ]

  const scenario = scenarios[Math.floor(Math.random() * scenarios.length)]
  scenario(params)

  sleep(Math.random() * 5 + 2) // Random think time 2-7s
}

function loadDashboard(params) {
  const res = http.get(`${BASE_URL}/api/dashboard`, params)

  check(res, {
    'dashboard loaded': (r) => r.status === 200,
    'response time OK': (r) => r.timings.duration < 2000,
  }) || errorRate.add(1)

  apiResponseTime.add(res.timings.duration)
}

function loadMechanics(params) {
  const res = http.get(`${BASE_URL}/api/mechanics/user-123`, params)

  check(res, {
    'mechanics loaded': (r) => r.status === 200,
    'has mechanics data': (r) => r.json('mechanics').length > 0,
  }) || errorRate.add(1)

  apiResponseTime.add(res.timings.duration)
}

function completeCrossword(params) {
  const payload = JSON.stringify({
    mechanicId: 'crossword-marie-curie',
    score: Math.floor(Math.random() * 50) + 50, // 50-100
    timeElapsed: Math.floor(Math.random() * 600) + 300, // 5-15 min
    hintsUsed: Math.floor(Math.random() * 3),
  })

  const res = http.post(
    `${BASE_URL}/api/mechanics/complete`,
    payload,
    params
  )

  check(res, {
    'mechanic completed': (r) => r.status === 201,
    'rewards granted': (r) => r.json('rewards.mlCoins') > 0,
  }) || errorRate.add(1)

  apiResponseTime.add(res.timings.duration)
}

function viewLeaderboard(params) {
  const res = http.get(`${BASE_URL}/api/leaderboard/global`, params)

  check(res, {
    'leaderboard loaded': (r) => r.status === 200,
    'has rankings': (r) => r.json().length > 0,
  }) || errorRate.add(1)

  apiResponseTime.add(res.timings.duration)
}

function updateProfile(params) {
  const payload = JSON.stringify({
    displayName: `User${Math.floor(Math.random() * 10000)}`,
    bio: 'Load testing profile',
  })

  const res = http.put(`${BASE_URL}/api/user/profile`, payload, params)

  check(res, {
    'profile updated': (r) => r.status === 200,
  }) || errorRate.add(1)

  apiResponseTime.add(res.timings.duration)
}

export function teardown(data) {
  // Cleanup: logout or clear test data if needed
}
```

**Ejecución**:
```bash
k6 run --out json=results.json performance/load-test.js
```

**Reporte esperado**:
```
     ✓ dashboard loaded
     ✓ response time OK
     ✓ mechanics loaded
     ✓ mechanic completed

     checks.........................: 98.45% ✓ 59070    ✗ 930
     data_received..................: 1.2 GB  4.0 MB/s
     data_sent......................: 450 MB  1.5 MB/s
     http_req_duration..............: avg=385ms min=120ms med=350ms max=2.1s p(95)=480ms p(99)=890ms
     http_req_failed................: 0.08%  ✓ 48       ✗ 59952
     http_reqs......................: 60000  200/s
     iterations.....................: 12000  40/s
     vus............................: 10000  min=0      max=10000
     vus_max........................: 10000  min=10000  max=10000
```

### CA-02: Stress Testing - Determinar Punto de Ruptura
**Dado** que necesitamos conocer los límites del sistema
**Cuando** se ejecuta stress testing
**Entonces** debe:
- Incrementar carga gradualmente hasta fallo (breaking point)
- Identificar a qué nivel de usuarios el sistema se degrada
- Documentar síntomas de degradación (timeouts, errors, crashes)
- Validar recovery después de remover carga

**Script de k6 para Stress Testing**:
```javascript
// performance/stress-test.js
export const options = {
  stages: [
    { duration: '2m', target: 5000 },   // Warm-up
    { duration: '5m', target: 10000 },  // Normal load
    { duration: '5m', target: 15000 },  // Push beyond normal
    { duration: '5m', target: 20000 },  // Stress level
    { duration: '5m', target: 25000 },  // Beyond stress
    { duration: '5m', target: 30000 },  // Breaking point
    { duration: '10m', target: 0 },     // Recovery
  ],
  thresholds: {
    http_req_duration: ['p(95)<2000'], // More lenient under stress
    http_req_failed: ['rate<0.05'],    // 5% error rate acceptable
  },
}

// ... same test scenarios as load test
```

**Objetivos**:
- Identificar breaking point (ej: 25,000 usuarios)
- Validar que el sistema se recupera gracefully
- Documentar comportamiento bajo estrés extremo

### CA-03: Spike Testing - Tráfico Súbito
**Dado** que pueden haber picos de tráfico repentinos
**Cuando** se ejecuta spike testing
**Entonces** debe:
- Simular aumento súbito de 1K a 10K usuarios en 1 minuto
- Sistema debe mantenerse estable durante spike
- Auto-scaling debe activarse si está configurado
- Recovery rápida después del spike

**Script de k6 para Spike Testing**:
```javascript
// performance/spike-test.js
export const options = {
  stages: [
    { duration: '5m', target: 1000 },   // Normal load
    { duration: '1m', target: 10000 },  // Spike to 10K!
    { duration: '5m', target: 10000 },  // Sustain spike
    { duration: '1m', target: 1000 },   // Drop to normal
    { duration: '5m', target: 1000 },   // Recovery
  ],
}
```

### CA-04: Lighthouse Performance Audits - Frontend
**Dado** que necesitamos optimizar carga de páginas frontend
**Cuando** se ejecutan audits de Lighthouse
**Entonces** debe:
- Performance score ≥90
- First Contentful Paint (FCP) <1.8s
- Largest Contentful Paint (LCP) <2.5s
- Time to Interactive (TTI) <3.8s
- Cumulative Layout Shift (CLS) <0.1
- Total Blocking Time (TBT) <300ms

**Lighthouse CI Configuration**:
```javascript
// lighthouserc.js
module.exports = {
  ci: {
    collect: {
      url: [
        'https://staging.gamilit.com/',
        'https://staging.gamilit.com/dashboard',
        'https://staging.gamilit.com/mechanics/crossword',
        'https://staging.gamilit.com/leaderboard',
      ],
      numberOfRuns: 5, // Run 5 times and average
      settings: {
        preset: 'desktop',
      },
    },
    assert: {
      assertions: {
        'categories:performance': ['error', { minScore: 0.9 }],
        'categories:accessibility': ['warn', { minScore: 0.95 }],
        'first-contentful-paint': ['error', { maxNumericValue: 1800 }],
        'largest-contentful-paint': ['error', { maxNumericValue: 2500 }],
        'cumulative-layout-shift': ['error', { maxNumericValue: 0.1 }],
        'total-blocking-time': ['error', { maxNumericValue: 300 }],
      },
    },
    upload: {
      target: 'temporary-public-storage',
    },
  },
}
```

**Ejecución en CI**:
```yaml
# .github/workflows/lighthouse-ci.yml
- name: Run Lighthouse CI
  run: |
    npm install -g @lhci/cli
    lhci autorun
```

**Reporte esperado**:
```
Performance: 92/100 ✓
Accessibility: 96/100 ✓
Best Practices: 95/100 ✓
SEO: 90/100 ✓

Metrics:
  First Contentful Paint: 1.4s ✓
  Largest Contentful Paint: 2.2s ✓
  Time to Interactive: 3.1s ✓
  Cumulative Layout Shift: 0.05 ✓
  Total Blocking Time: 180ms ✓
```

### CA-05: Database Performance Testing
**Dado** que las queries de BD pueden ser cuellos de botella
**Cuando** se analizan queries de PostgreSQL
**Entonces** debe:
- Identificar queries lentas (>100ms)
- Validar que índices están siendo usados
- Verificar que no hay N+1 queries
- Connection pool optimizado (max connections)

**Herramientas**:
- `EXPLAIN ANALYZE` en queries críticas
- `pg_stat_statements` para análisis de queries
- pgAdmin Query Tool para profiling

**Ejemplo de análisis**:
```sql
-- Habilitar pg_stat_statements
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

-- Top 10 queries más lentas
SELECT
  query,
  mean_exec_time,
  calls,
  total_exec_time
FROM pg_stat_statements
ORDER BY mean_exec_time DESC
LIMIT 10;

-- Queries con más llamadas
SELECT
  query,
  calls,
  mean_exec_time,
  total_exec_time
FROM pg_stat_statements
ORDER BY calls DESC
LIMIT 10;

-- EXPLAIN ANALYZE en query crítica
EXPLAIN ANALYZE
SELECT u.id, u.name, COUNT(m.id) as completed_mechanics
FROM users u
LEFT JOIN user_mechanics_progress m ON u.id = m.user_id AND m.is_completed = true
GROUP BY u.id, u.name
ORDER BY completed_mechanics DESC
LIMIT 100;
```

**Optimizaciones esperadas**:
- Crear índices en columnas filtradas/ordenadas
- Usar partial indexes para queries específicas
- Implementar caching con Redis para queries frecuentes
- Optimizar JOINs y evitar subqueries innecesarias

### CA-06: WebSocket Performance Testing
**Dado** que las funcionalidades real-time deben escalar
**Cuando** se testea Socket.io bajo carga
**Entonces** debe:
- Soportar 10,000+ conexiones concurrentes
- Latencia de mensajes <100ms
- Broadcasting eficiente (rooms/namespaces)
- Memory usage estable bajo carga

**Herramienta**: Artillery con plugin de Socket.io

**Script de Artillery**:
```yaml
# performance/websocket-test.yml
config:
  target: "wss://staging.gamilit.com"
  phases:
    - duration: 300 # 5 minutes
      arrivalRate: 100 # 100 new connections per second
      maxVusers: 10000
  engines:
    socketio:
      transports: ["websocket"]

scenarios:
  - engine: socketio
    flow:
      - emit:
          channel: "join:leaderboard"
          data:
            userId: "{{ $randomString() }}"
      - think: 2
      - emit:
          channel: "score:submit"
          data:
            mechanicId: "crossword-1"
            score: "{{ $randomNumber(50, 100) }}"
      - think: 5
      - emit:
          channel: "disconnect"
```

**Ejecución**:
```bash
artillery run performance/websocket-test.yml
```

**Métricas esperadas**:
- Connections: 10,000+
- Message latency: p95 < 100ms
- Memory per connection: <50KB
- CPU usage: <80%

### CA-07: CDN and Caching Performance
**Dado** que usamos CDN para assets estáticos
**Cuando** se valida caching
**Entonces** debe:
- Assets servidos desde CDN (cache HIT >95%)
- Cache headers correctos (max-age, immutable)
- Brotli/Gzip compression habilitada
- Image optimization (WebP, AVIF)

**Validación con WebPageTest**:
```javascript
// performance/webpagetest.js
const WebPageTest = require('webpagetest')
const wpt = new WebPageTest('www.webpagetest.org', process.env.WPT_API_KEY)

const testConfig = {
  url: 'https://staging.gamilit.com',
  location: 'Dulles:Chrome',
  runs: 3,
  firstViewOnly: false,
  connectivity: '4G',
  video: true,
}

wpt.runTest(testConfig, (err, result) => {
  if (err) return console.error(err)

  console.log(`Test ID: ${result.data.testId}`)
  console.log(`Test URL: ${result.data.summary}`)

  wpt.getTestResults(result.data.testId, (err, data) => {
    const { median } = data.data

    console.log('Performance Metrics:')
    console.log(`  First Byte: ${median.firstView.TTFB}ms`)
    console.log(`  Start Render: ${median.firstView.render}ms`)
    console.log(`  Load Time: ${median.firstView.loadTime}ms`)
    console.log(`  Fully Loaded: ${median.firstView.fullyLoaded}ms`)
    console.log(`  Speed Index: ${median.firstView.SpeedIndex}`)
    console.log(`  Bytes In: ${median.firstView.bytesIn}`)
    console.log(`  Requests: ${median.firstView.requests}`)
  })
})
```

**Optimizaciones**:
- Implementar Cache-Control headers
- Configurar CDN (CloudFlare, CloudFront)
- Habilitar Brotli compression
- Lazy load de imágenes
- Code splitting en bundles JS

### CA-08: Performance Regression Detection
**Dado** que cambios en código pueden degradar performance
**Cuando** se implementa CI para performance
**Entonces** debe:
- Ejecutar benchmarks en cada PR
- Comparar con baseline
- Alertar si degradación >10%
- Bloquear merge si regresión crítica

**GitHub Action para Performance Regression**:
```yaml
# .github/workflows/performance-regression.yml
name: Performance Regression Tests

on: [pull_request]

jobs:
  performance:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
        with:
          fetch-depth: 0 # Need history for comparison

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'

      - name: Install dependencies
        run: npm ci

      - name: Run performance benchmarks
        run: npm run benchmark

      - name: Compare with baseline
        run: |
          node scripts/compare-performance.js \
            --baseline origin/main \
            --current HEAD \
            --threshold 10

      - name: Comment PR with results
        uses: actions/github-script@v6
        with:
          script: |
            const fs = require('fs')
            const results = JSON.parse(fs.readFileSync('perf-results.json'))

            github.rest.issues.createComment({
              issue_number: context.issue.number,
              owner: context.repo.owner,
              repo: context.repo.repo,
              body: `## Performance Results\n\n${results.summary}\n\n${results.table}`
            })
```

### CA-09: Infrastructure Monitoring durante Load Tests
**Dado** que necesitamos visibilidad de recursos durante tests
**Cuando** se ejecutan load tests
**Entonces** debe monitorear:
- CPU usage (target <70%)
- Memory usage (target <80%)
- Network I/O
- Disk I/O
- Database connections
- Response times por endpoint

**Herramientas**:
- Grafana + Prometheus para métricas
- DataDog o New Relic como APM
- CloudWatch para AWS resources

**Dashboard de Grafana**:
```yaml
# grafana-dashboard.json (simplified)
{
  "title": "Load Test Monitoring",
  "panels": [
    {
      "title": "API Response Time",
      "targets": [{ "expr": "histogram_quantile(0.95, http_request_duration_seconds)" }]
    },
    {
      "title": "Request Rate",
      "targets": [{ "expr": "rate(http_requests_total[1m])" }]
    },
    {
      "title": "Error Rate",
      "targets": [{ "expr": "rate(http_requests_errors_total[1m])" }]
    },
    {
      "title": "CPU Usage",
      "targets": [{ "expr": "node_cpu_usage_percent" }]
    },
    {
      "title": "Memory Usage",
      "targets": [{ "expr": "node_memory_usage_percent" }]
    }
  ]
}
```

### CA-10: Performance Testing Report
**Dado** que stakeholders necesitan visibilidad de resultados
**Cuando** se completa performance testing
**Entonces** debe generar reporte con:
- Executive summary (pass/fail)
- Key metrics (response time, throughput, errors)
- Gráficas de performance
- Cuellos de botella identificados
- Recomendaciones de optimización

**Template de Reporte**:
```markdown
# Performance Testing Report - Gamilit Platform

**Date**: 2024-12-15
**Environment**: Staging
**Test Duration**: 30 minutes
**Max Concurrent Users**: 10,000

## Executive Summary

✅ **PASSED** - System meets performance requirements

- Load Test: 10K users sustained for 15 min ✓
- Response Time: p95 = 480ms (<500ms target) ✓
- Error Rate: 0.08% (<0.1% target) ✓
- Lighthouse Score: 92/100 (≥90 target) ✓

## Key Metrics

| Metric | Target | Actual | Status |
|--------|--------|--------|--------|
| Concurrent Users | 10,000 | 10,000 | ✅ |
| Avg Response Time | <500ms | 385ms | ✅ |
| p95 Response Time | <500ms | 480ms | ✅ |
| p99 Response Time | <1s | 890ms | ✅ |
| Error Rate | <0.1% | 0.08% | ✅ |
| Throughput | >200 RPS | 200 RPS | ✅ |
| CPU Usage | <70% | 62% | ✅ |
| Memory Usage | <80% | 71% | ✅ |

## Performance by Endpoint

| Endpoint | Avg (ms) | p95 (ms) | p99 (ms) | Error % |
|----------|----------|----------|----------|---------|
| GET /api/dashboard | 320 | 410 | 780 | 0.05% |
| GET /api/mechanics | 280 | 380 | 650 | 0.02% |
| POST /api/mechanics/complete | 450 | 520 | 980 | 0.15% |
| GET /api/leaderboard | 510 | 690 | 1200 | 0.12% |

## Bottlenecks Identified

1. **Leaderboard Endpoint**: p99 = 1.2s (slightly high)
   - Recommendation: Implement Redis caching for top 100
   - Expected improvement: Reduce p99 to <800ms

2. **Database Connection Pool**: Peak usage at 75%
   - Recommendation: Increase pool size from 20 to 30
   - Expected improvement: Better concurrency handling

3. **Image Assets**: Some images not compressed
   - Recommendation: Implement WebP format + lazy loading
   - Expected improvement: Reduce page load by 30%

## Recommendations

1. **High Priority**:
   - Cache leaderboard data in Redis (TTL: 30s)
   - Increase DB connection pool size
   - Enable Brotli compression on CDN

2. **Medium Priority**:
   - Implement code splitting for frontend bundles
   - Optimize images (WebP conversion)
   - Add database indexes for leaderboard queries

3. **Low Priority**:
   - Implement HTTP/2 server push for critical assets
   - Evaluate moving to HTTP/3

## Conclusion

The Gamilit platform successfully handles 10,000 concurrent users with acceptable performance. Minor optimizations recommended to improve p99 latency and reduce resource usage.

**Approved for Production**: ✅ YES (with recommended optimizations)
```

---

## Definición de Terminado (DoD)

### Testing
- [ ] Load test ejecutado con 10K usuarios concurrentes
- [ ] Stress test identificó breaking point
- [ ] Spike test validó respuesta a tráfico súbito
- [ ] Lighthouse audits ≥90 en todas las páginas críticas
- [ ] Database queries optimizadas (<100ms)
- [ ] WebSocket performance validado
- [ ] CDN caching validado

### Métricas
- [ ] p95 response time <500ms
- [ ] p99 response time <1s
- [ ] Error rate <0.1%
- [ ] CPU usage <70%
- [ ] Memory usage <80%
- [ ] Lighthouse score ≥90

### Documentación
- [ ] Performance testing report generado
- [ ] Bottlenecks documentados
- [ ] Recomendaciones de optimización
- [ ] Runbooks de k6/Artillery

### CI/CD
- [ ] Performance tests integrados en pipeline
- [ ] Regression detection configurado
- [ ] Alertas de performance configuradas

---

## Referencias

- [k6 Documentation](https://k6.io/docs/)
- [Artillery Documentation](https://artillery.io/docs/)
- [Lighthouse CI](https://github.com/GoogleChrome/lighthouse-ci)
- [Web Vitals](https://web.dev/vitals/)
- [PostgreSQL Performance Tuning](https://wiki.postgresql.org/wiki/Performance_Optimization)

---

**Creado**: 2025-10-28
**Última Actualización**: 2025-10-28
**Autor**: QA Lead - Equipo Gamilit
**Estado**: Pendiente - Listo para Sprint 12
