# Testing Tools Stack - EPIC-006

## Overview

This document details the complete testing tools and frameworks stack for the Gamilit gamification platform, including setup instructions, configuration examples, and best practices for each tool.

---

## Testing Tools Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    Testing Tools Stack                       │
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐           │
│  │   Unit     │  │Integration │  │    E2E     │           │
│  │  Testing   │  │  Testing   │  │  Testing   │           │
│  ├────────────┤  ├────────────┤  ├────────────┤           │
│  │  Vitest    │  │  Supertest │  │ Playwright │           │
│  │    Jest    │  │   Newman   │  │            │           │
│  │   RTL      │  │            │  │            │           │
│  └────────────┘  └────────────┘  └────────────┘           │
│                                                              │
│  ┌────────────┐  ┌────────────┐  ┌────────────┐           │
│  │Performance │  │  Security  │  │Accessibility│           │
│  │  Testing   │  │  Testing   │  │  Testing   │           │
│  ├────────────┤  ├────────────┤  ├────────────┤           │
│  │ Artillery  │  │ OWASP ZAP  │  │  axe-core  │           │
│  │     k6     │  │Burp Suite  │  │ Lighthouse │           │
│  │WebPageTest │  │    Snyk    │  │    WAVE    │           │
│  └────────────┘  └────────────┘  └────────────┘           │
│                                                              │
│  ┌────────────────────────────────────────────┐            │
│  │           CI/CD Integration                 │            │
│  │  GitHub Actions • Jenkins • Docker         │            │
│  └────────────────────────────────────────────┘            │
└─────────────────────────────────────────────────────────────┘
```

---

## Frontend Testing Tools

### 1. Vitest - Unit Testing Framework

**Purpose**: Fast, modern unit testing for frontend code
**License**: MIT
**Documentation**: https://vitest.dev/

#### Installation

```bash
npm install -D vitest @vitest/ui @vitest/coverage-c8
```

#### Configuration

```javascript
// vitest.config.ts

import { defineConfig } from 'vitest/config';
import react from '@vitejs/plugin-react';
import path from 'path';

export default defineConfig({
  plugins: [react()],
  test: {
    globals: true,
    environment: 'jsdom',
    setupFiles: ['./src/test/setup.ts'],
    coverage: {
      provider: 'c8',
      reporter: ['text', 'json', 'html', 'lcov'],
      exclude: [
        'node_modules/',
        'src/test/',
        '**/*.d.ts',
        '**/*.config.*',
        '**/mockData/**',
        'src/main.tsx',
      ],
      statements: 85,
      branches: 85,
      functions: 85,
      lines: 85,
    },
    include: ['**/*.{test,spec}.{js,mjs,cjs,ts,mts,cts,jsx,tsx}'],
    exclude: ['node_modules', 'dist', '.idea', '.git', '.cache'],
  },
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
    },
  },
});
```

#### Setup File

```typescript
// src/test/setup.ts

import { expect, afterEach } from 'vitest';
import { cleanup } from '@testing-library/react';
import matchers from '@testing-library/jest-dom/matchers';

// Extend Vitest's expect with jest-dom matchers
expect.extend(matchers);

// Cleanup after each test
afterEach(() => {
  cleanup();
});

// Mock window.matchMedia
Object.defineProperty(window, 'matchMedia', {
  writable: true,
  value: (query: string) => ({
    matches: false,
    media: query,
    onchange: null,
    addListener: () => {},
    removeListener: () => {},
    addEventListener: () => {},
    removeEventListener: () => {},
    dispatchEvent: () => {},
  }),
});

// Mock IntersectionObserver
global.IntersectionObserver = class IntersectionObserver {
  constructor() {}
  disconnect() {}
  observe() {}
  takeRecords() {
    return [];
  }
  unobserve() {}
};
```

#### Usage Example

```typescript
// src/components/PointsCounter.test.tsx

import { render, screen } from '@testing-library/react';
import { describe, it, expect } from 'vitest';
import { PointsCounter } from './PointsCounter';

describe('PointsCounter', () => {
  it('renders points correctly', () => {
    render(<PointsCounter points={150} />);
    expect(screen.getByText('150')).toBeInTheDocument();
  });

  it('applies correct formatting for large numbers', () => {
    render(<PointsCounter points={1500} />);
    expect(screen.getByText('1,500')).toBeInTheDocument();
  });

  it('shows zero when no points', () => {
    render(<PointsCounter points={0} />);
    expect(screen.getByText('0')).toBeInTheDocument();
  });
});
```

#### NPM Scripts

```json
{
  "scripts": {
    "test": "vitest",
    "test:ui": "vitest --ui",
    "test:run": "vitest run",
    "test:coverage": "vitest run --coverage",
    "test:watch": "vitest watch"
  }
}
```

---

### 2. React Testing Library

**Purpose**: Testing React components from user perspective
**License**: MIT
**Documentation**: https://testing-library.com/react

#### Installation

```bash
npm install -D @testing-library/react @testing-library/user-event @testing-library/jest-dom
```

#### Usage Example

```typescript
// src/components/TaskList.test.tsx

import { render, screen } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import { describe, it, expect, vi } from 'vitest';
import { TaskList } from './TaskList';

describe('TaskList', () => {
  const mockTasks = [
    { id: 1, title: 'Task 1', completed: false, points: 50 },
    { id: 2, title: 'Task 2', completed: true, points: 30 },
  ];

  it('renders task list correctly', () => {
    render(<TaskList tasks={mockTasks} onComplete={() => {}} />);

    expect(screen.getByText('Task 1')).toBeInTheDocument();
    expect(screen.getByText('Task 2')).toBeInTheDocument();
    expect(screen.getByText('50 points')).toBeInTheDocument();
  });

  it('calls onComplete when task completed', async () => {
    const onComplete = vi.fn();
    const user = userEvent.setup();

    render(<TaskList tasks={mockTasks} onComplete={onComplete} />);

    const completeButton = screen.getByRole('button', {
      name: /complete task 1/i,
    });

    await user.click(completeButton);

    expect(onComplete).toHaveBeenCalledWith(1);
  });

  it('shows completed state correctly', () => {
    render(<TaskList tasks={mockTasks} onComplete={() => {}} />);

    const completedTask = screen.getByText('Task 2');
    expect(completedTask).toHaveClass('completed');
  });
});
```

---

### 3. Playwright - E2E Testing

**Purpose**: End-to-end testing across browsers
**License**: Apache 2.0
**Documentation**: https://playwright.dev/

#### Installation

```bash
npm install -D @playwright/test
npx playwright install
```

#### Configuration

```typescript
// playwright.config.ts

import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  testDir: './e2e',
  fullyParallel: true,
  forbidOnly: !!process.env.CI,
  retries: process.env.CI ? 2 : 0,
  workers: process.env.CI ? 1 : 4,
  reporter: [
    ['html'],
    ['json', { outputFile: 'test-results/results.json' }],
    ['junit', { outputFile: 'test-results/junit.xml' }],
  ],
  use: {
    baseURL: 'http://localhost:3000',
    trace: 'on-first-retry',
    screenshot: 'only-on-failure',
    video: 'retain-on-failure',
  },

  projects: [
    {
      name: 'chromium',
      use: { ...devices['Desktop Chrome'] },
    },
    {
      name: 'firefox',
      use: { ...devices['Desktop Firefox'] },
    },
    {
      name: 'webkit',
      use: { ...devices['Desktop Safari'] },
    },
    {
      name: 'mobile-chrome',
      use: { ...devices['Pixel 5'] },
    },
    {
      name: 'mobile-safari',
      use: { ...devices['iPhone 13'] },
    },
  ],

  webServer: {
    command: 'npm run dev',
    url: 'http://localhost:3000',
    reuseExistingServer: !process.env.CI,
  },
});
```

#### Usage Example

```typescript
// e2e/task-completion.spec.ts

import { test, expect } from '@playwright/test';

test.describe('Task Completion Flow', () => {
  test.beforeEach(async ({ page }) => {
    // Login before each test
    await page.goto('/login');
    await page.fill('[name="email"]', 'test@example.com');
    await page.fill('[name="password"]', 'password123');
    await page.click('button[type="submit"]');
    await expect(page).toHaveURL('/dashboard');
  });

  test('complete task and earn points', async ({ page }) => {
    // Navigate to tasks
    await page.click('[data-testid="nav-tasks"]');

    // Get initial points
    const initialPoints = await page
      .locator('[data-testid="user-points"]')
      .textContent();

    // Complete task
    await page.click('[data-testid="task-1"] button:has-text("Complete")');

    // Wait for success notification
    await expect(page.locator('[data-testid="notification"]')).toBeVisible();
    await expect(page.locator('[data-testid="notification"]')).toContainText(
      'Task completed'
    );

    // Verify points updated
    const newPoints = parseInt(initialPoints || '0') + 50;
    await expect(page.locator('[data-testid="user-points"]')).toContainText(
      String(newPoints)
    );
  });

  test('unlock badge after completing criteria', async ({ page }) => {
    await page.goto('/tasks');

    // Complete 10th task to unlock badge
    await page.click('[data-testid="task-10"] button:has-text("Complete")');

    // Wait for badge unlock modal
    await expect(
      page.locator('[data-testid="badge-unlock-modal"]')
    ).toBeVisible();

    await expect(
      page.locator('[data-testid="badge-unlock-modal"]')
    ).toContainText('Task Master');

    // Close modal
    await page.click('button:has-text("Awesome!")');

    // Verify badge in profile
    await page.goto('/profile');
    await expect(
      page.locator('[data-testid="badge-task-master"]')
    ).toBeVisible();
  });
});
```

---

## Backend Testing Tools

### 4. Jest - Backend Unit Testing

**Purpose**: JavaScript testing framework for backend
**License**: MIT
**Documentation**: https://jestjs.io/

#### Installation

```bash
npm install -D jest @types/jest ts-jest
```

#### Configuration

```javascript
// jest.config.js

module.exports = {
  preset: 'ts-jest',
  testEnvironment: 'node',
  roots: ['<rootDir>/src'],
  testMatch: ['**/__tests__/**/*.ts', '**/?(*.)+(spec|test).ts'],
  transform: {
    '^.+\\.ts$': 'ts-jest',
  },
  collectCoverageFrom: [
    'src/**/*.ts',
    '!src/**/*.d.ts',
    '!src/**/*.interface.ts',
    '!src/main.ts',
    '!src/test/**',
  ],
  coverageThreshold: {
    global: {
      branches: 85,
      functions: 85,
      lines: 85,
      statements: 85,
    },
  },
  coverageReporters: ['text', 'lcov', 'html'],
  setupFilesAfterEnv: ['<rootDir>/src/test/setup.ts'],
};
```

#### Usage Example

```typescript
// src/services/PointsService.test.ts

import { PointsService } from './PointsService';
import { UserRepository } from '../repositories/UserRepository';

describe('PointsService', () => {
  let pointsService: PointsService;
  let mockUserRepository: jest.Mocked<UserRepository>;

  beforeEach(() => {
    mockUserRepository = {
      findById: jest.fn(),
      updatePoints: jest.fn(),
      createTransaction: jest.fn(),
    } as any;

    pointsService = new PointsService(mockUserRepository);
  });

  describe('calculatePoints', () => {
    it('calculates points with difficulty multiplier', async () => {
      const task = {
        id: 1,
        difficulty: 'hard',
        basePoints: 50,
      };

      const points = await pointsService.calculatePoints(task);

      expect(points).toBe(75); // 50 * 1.5 for hard
    });

    it('applies easy multiplier correctly', async () => {
      const task = {
        id: 1,
        difficulty: 'easy',
        basePoints: 50,
      };

      const points = await pointsService.calculatePoints(task);

      expect(points).toBe(50); // 50 * 1.0 for easy
    });
  });

  describe('awardPoints', () => {
    it('awards points and creates transaction', async () => {
      const user = { id: 1, points: 100 };
      mockUserRepository.findById.mockResolvedValue(user);

      await pointsService.awardPoints(1, 50, 'Task completed');

      expect(mockUserRepository.updatePoints).toHaveBeenCalledWith(1, 150);
      expect(mockUserRepository.createTransaction).toHaveBeenCalledWith({
        userId: 1,
        points: 50,
        reason: 'Task completed',
        type: 'award',
      });
    });

    it('throws error if user not found', async () => {
      mockUserRepository.findById.mockResolvedValue(null);

      await expect(
        pointsService.awardPoints(999, 50, 'Task completed')
      ).rejects.toThrow('User not found');
    });
  });
});
```

---

### 5. Supertest - API Integration Testing

**Purpose**: HTTP assertion library for API testing
**License**: MIT
**Documentation**: https://github.com/visionmedia/supertest

#### Installation

```bash
npm install -D supertest @types/supertest
```

#### Usage Example

```typescript
// src/controllers/PointsController.test.ts

import request from 'supertest';
import { app } from '../app';
import { setupTestDatabase, cleanupTestDatabase } from '../test/helpers';

describe('Points API', () => {
  let authToken: string;
  let testUserId: number;

  beforeAll(async () => {
    await setupTestDatabase();
    const loginResponse = await request(app)
      .post('/api/auth/login')
      .send({ email: 'test@example.com', password: 'password123' });

    authToken = loginResponse.body.token;
    testUserId = loginResponse.body.user.id;
  });

  afterAll(async () => {
    await cleanupTestDatabase();
  });

  describe('POST /api/points', () => {
    it('awards points to user', async () => {
      const response = await request(app)
        .post('/api/points')
        .set('Authorization', `Bearer ${authToken}`)
        .send({
          userId: testUserId,
          points: 50,
          reason: 'Task completed',
        });

      expect(response.status).toBe(200);
      expect(response.body.newTotal).toBeGreaterThan(0);
      expect(response.body.transaction).toBeDefined();
    });

    it('returns 400 for invalid points value', async () => {
      const response = await request(app)
        .post('/api/points')
        .set('Authorization', `Bearer ${authToken}`)
        .send({
          userId: testUserId,
          points: -50,
          reason: 'Invalid',
        });

      expect(response.status).toBe(400);
      expect(response.body.error).toBe('Points must be positive');
    });

    it('returns 401 if not authenticated', async () => {
      const response = await request(app).post('/api/points').send({
        userId: testUserId,
        points: 50,
        reason: 'Task completed',
      });

      expect(response.status).toBe(401);
    });
  });

  describe('GET /api/points/history', () => {
    it('returns user point history', async () => {
      const response = await request(app)
        .get('/api/points/history')
        .set('Authorization', `Bearer ${authToken}`);

      expect(response.status).toBe(200);
      expect(Array.isArray(response.body)).toBe(true);
      expect(response.body.length).toBeGreaterThan(0);
    });
  });
});
```

---

## Performance Testing Tools

### 6. Artillery - Load Testing

**Purpose**: Modern load testing toolkit
**License**: MPL-2.0
**Documentation**: https://www.artillery.io/

#### Installation

```bash
npm install -D artillery
```

#### Configuration

```yaml
# load-test.yml

config:
  target: "https://gamilit-staging.example.com"
  phases:
    - duration: 60
      arrivalRate: 10
      name: "Warm up"
    - duration: 300
      arrivalRate: 50
      rampTo: 200
      name: "Ramp to 1K users"
    - duration: 600
      arrivalRate: 200
      name: "Sustain 1K users"
  processor: "./flows.js"
  plugins:
    expect: {}
    metrics-by-endpoint: {}

scenarios:
  - name: "Employee Flow"
    weight: 70
    flow:
      - post:
          url: "/api/auth/login"
          json:
            email: "{{ $randomEmail }}"
            password: "password123"
          capture:
            - json: "$.token"
              as: "authToken"
          expect:
            - statusCode: 200

      - get:
          url: "/api/dashboard"
          headers:
            Authorization: "Bearer {{ authToken }}"
          expect:
            - statusCode: 200
            - contentType: json

      - get:
          url: "/api/leaderboard"
          headers:
            Authorization: "Bearer {{ authToken }}"
          expect:
            - statusCode: 200

      - post:
          url: "/api/tasks/{{ $randomInt(1, 100) }}/complete"
          headers:
            Authorization: "Bearer {{ authToken }}"
          expect:
            - statusCode: 200

  - name: "Manager Flow"
    weight: 20
    flow:
      - post:
          url: "/api/auth/login"
          json:
            email: "manager{{ $randomInt(1, 100) }}@example.com"
            password: "password123"
          capture:
            - json: "$.token"
              as: "authToken"

      - get:
          url: "/api/team/stats"
          headers:
            Authorization: "Bearer {{ authToken }}"
          expect:
            - statusCode: 200
```

#### Running Tests

```bash
# Run load test
artillery run load-test.yml

# Run with custom target
artillery run --target https://production.example.com load-test.yml

# Generate HTML report
artillery run load-test.yml --output report.json
artillery report report.json
```

---

### 7. k6 - Performance Testing

**Purpose**: Modern load testing tool with Grafana Cloud integration
**License**: AGPL-3.0
**Documentation**: https://k6.io/

#### Installation

```bash
# macOS
brew install k6

# Linux
sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com:80 --recv-keys C5AD17C747E3415A3642D57D77C6C491D6AC1D69
echo "deb https://dl.k6.io/deb stable main" | sudo tee /etc/apt/sources.list.d/k6.list
sudo apt-get update
sudo apt-get install k6
```

#### Usage Example

```javascript
// load-test.js

import http from 'k6/http';
import { check, sleep } from 'k6';
import { Rate } from 'k6/metrics';

const errorRate = new Rate('errors');

export const options = {
  stages: [
    { duration: '1m', target: 100 },    // Ramp up to 100 users
    { duration: '3m', target: 100 },    // Stay at 100 users
    { duration: '1m', target: 500 },    // Ramp up to 500
    { duration: '5m', target: 500 },    // Stay at 500
    { duration: '1m', target: 1000 },   // Ramp up to 1000
    { duration: '10m', target: 1000 },  // Stay at 1000
    { duration: '2m', target: 0 },      // Ramp down
  ],
  thresholds: {
    http_req_duration: ['p(95)<500'],   // 95% of requests < 500ms
    http_req_failed: ['rate<0.01'],     // Error rate < 1%
    errors: ['rate<0.05'],              // Custom error rate < 5%
  },
};

const BASE_URL = 'https://gamilit-staging.example.com';

export default function () {
  // Login
  let loginRes = http.post(`${BASE_URL}/api/auth/login`, JSON.stringify({
    email: 'test@example.com',
    password: 'password123',
  }), {
    headers: { 'Content-Type': 'application/json' },
  });

  check(loginRes, {
    'login successful': (r) => r.status === 200,
  }) || errorRate.add(1);

  const authToken = loginRes.json('token');

  sleep(1);

  // Get dashboard
  let dashboardRes = http.get(`${BASE_URL}/api/dashboard`, {
    headers: { Authorization: `Bearer ${authToken}` },
  });

  check(dashboardRes, {
    'dashboard loaded': (r) => r.status === 200,
    'dashboard response time OK': (r) => r.timings.duration < 500,
  }) || errorRate.add(1);

  sleep(2);

  // Complete task
  let taskRes = http.post(
    `${BASE_URL}/api/tasks/${Math.floor(Math.random() * 100)}/complete`,
    null,
    {
      headers: { Authorization: `Bearer ${authToken}` },
    }
  );

  check(taskRes, {
    'task completed': (r) => r.status === 200,
  }) || errorRate.add(1);

  sleep(3);

  // View leaderboard
  let leaderboardRes = http.get(`${BASE_URL}/api/leaderboard`, {
    headers: { Authorization: `Bearer ${authToken}` },
  });

  check(leaderboardRes, {
    'leaderboard loaded': (r) => r.status === 200,
  }) || errorRate.add(1);

  sleep(2);
}
```

#### Running Tests

```bash
# Run test locally
k6 run load-test.js

# Run with cloud output
k6 run --out cloud load-test.js

# Run specific stage
k6 run --stage 5m:100,10m:100 load-test.js
```

---

### 8. WebPageTest - Frontend Performance

**Purpose**: Website performance and optimization testing
**License**: Free tier available
**Documentation**: https://www.webpagetest.org/

#### API Usage

```javascript
// webpagetest-check.js

const WebPageTest = require('webpagetest');
const wpt = new WebPageTest('www.webpagetest.org', process.env.WPT_API_KEY);

async function runTest() {
  const url = 'https://gamilit.example.com';

  wpt.runTest(url, {
    location: 'Dulles:Chrome',
    connectivity: '4G',
    runs: 3,
    firstViewOnly: false,
  }, (err, result) => {
    if (err) {
      console.error('Test failed:', err);
      return;
    }

    console.log('Test submitted:', result.data.testId);
    console.log('Results URL:', result.data.summaryCSV);

    // Wait for results
    wpt.getTestResults(result.data.testId, (err, data) => {
      if (err) {
        console.error('Failed to get results:', err);
        return;
      }

      const metrics = data.data.median.firstView;

      console.log('Performance Metrics:');
      console.log(`- Time to First Byte: ${metrics.TTFB}ms`);
      console.log(`- First Contentful Paint: ${metrics.firstContentfulPaint}ms`);
      console.log(`- Largest Contentful Paint: ${metrics.chromeUserTiming.LargestContentfulPaint}ms`);
      console.log(`- Time to Interactive: ${metrics.TimeToInteractive}ms`);
      console.log(`- Speed Index: ${metrics.SpeedIndex}`);

      // Check against thresholds
      if (metrics.TTFB > 500) {
        console.error('❌ TTFB exceeds 500ms threshold');
        process.exit(1);
      }

      if (metrics.TimeToInteractive > 3000) {
        console.error('❌ TTI exceeds 3s threshold');
        process.exit(1);
      }

      console.log('✅ All performance thresholds met');
    });
  });
}

runTest();
```

---

## Security Testing Tools

### 9. OWASP ZAP - Security Scanner

**Purpose**: Automated security vulnerability scanning
**License**: Apache 2.0
**Documentation**: https://www.zaproxy.org/

#### Installation

```bash
# Download from https://www.zaproxy.org/download/
# Or via Docker
docker pull owasp/zap2docker-stable
```

#### Usage Example

```bash
# Baseline scan
docker run -t owasp/zap2docker-stable zap-baseline.py \
  -t https://gamilit-staging.example.com \
  -r baseline-report.html

# Full scan
docker run -t owasp/zap2docker-stable zap-full-scan.py \
  -t https://gamilit-staging.example.com \
  -r full-report.html

# API scan
docker run -t owasp/zap2docker-stable zap-api-scan.py \
  -t https://gamilit-staging.example.com/api \
  -f openapi \
  -r api-report.html
```

#### Automation Script

```javascript
// zap-scan.js

const ZapClient = require('zaproxy');

const zapOptions = {
  apiKey: process.env.ZAP_API_KEY,
  proxy: 'http://localhost:8080',
};

const zap = new ZapClient(zapOptions);

async function runSecurityScan() {
  const target = 'https://gamilit-staging.example.com';

  try {
    // Start spider
    console.log('Starting spider...');
    const spiderScanId = await zap.spider.scan(target);

    // Wait for spider to complete
    let spiderProgress = 0;
    while (spiderProgress < 100) {
      await new Promise(resolve => setTimeout(resolve, 5000));
      spiderProgress = await zap.spider.status(spiderScanId);
      console.log(`Spider progress: ${spiderProgress}%`);
    }

    // Start active scan
    console.log('Starting active scan...');
    const activeScanId = await zap.ascan.scan(target);

    // Wait for scan to complete
    let scanProgress = 0;
    while (scanProgress < 100) {
      await new Promise(resolve => setTimeout(resolve, 10000));
      scanProgress = await zap.ascan.status(activeScanId);
      console.log(`Scan progress: ${scanProgress}%`);
    }

    // Get alerts
    const alerts = await zap.core.alerts(target);

    console.log('\nSecurity Scan Results:');
    console.log(`Total alerts: ${alerts.length}`);

    const critical = alerts.filter(a => a.risk === 'High');
    const high = alerts.filter(a => a.risk === 'Medium');
    const medium = alerts.filter(a => a.risk === 'Low');

    console.log(`Critical: ${critical.length}`);
    console.log(`High: ${high.length}`);
    console.log(`Medium: ${medium.length}`);

    if (critical.length > 0) {
      console.error('\n❌ Critical vulnerabilities found!');
      critical.forEach(alert => {
        console.error(`- ${alert.alert} (${alert.url})`);
      });
      process.exit(1);
    }

    console.log('\n✅ No critical vulnerabilities found');

  } catch (error) {
    console.error('Security scan failed:', error);
    process.exit(1);
  }
}

runSecurityScan();
```

---

### 10. Snyk - Dependency Vulnerability Scanning

**Purpose**: Find and fix vulnerabilities in dependencies
**License**: Free tier available
**Documentation**: https://snyk.io/

#### Installation

```bash
npm install -D snyk
```

#### Usage

```bash
# Authenticate
snyk auth

# Test for vulnerabilities
snyk test

# Monitor project
snyk monitor

# Fix vulnerabilities
snyk fix

# Generate HTML report
snyk test --json | snyk-to-html -o snyk-report.html
```

#### CI/CD Integration

```yaml
# .github/workflows/security.yml

name: Security Scan

on: [push, pull_request]

jobs:
  snyk:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Run Snyk to check for vulnerabilities
        uses: snyk/actions/node@master
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}
        with:
          args: --severity-threshold=high
```

---

## Accessibility Testing Tools

### 11. axe-core - Accessibility Testing Engine

**Purpose**: Automated accessibility testing
**License**: MPL-2.0
**Documentation**: https://github.com/dequelabs/axe-core

#### Installation

```bash
npm install -D @axe-core/playwright
```

#### Usage with Playwright

```typescript
// e2e/accessibility.spec.ts

import { test, expect } from '@playwright/test';
import AxeBuilder from '@axe-core/playwright';

test.describe('Accessibility Tests', () => {
  test('dashboard should not have accessibility violations', async ({ page }) => {
    await page.goto('/dashboard');

    const accessibilityScanResults = await new AxeBuilder({ page })
      .withTags(['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa'])
      .analyze();

    expect(accessibilityScanResults.violations).toEqual([]);
  });

  test('leaderboard should be accessible', async ({ page }) => {
    await page.goto('/leaderboard');

    const accessibilityScanResults = await new AxeBuilder({ page })
      .exclude('#third-party-widget') // Exclude third-party content
      .analyze();

    expect(accessibilityScanResults.violations).toEqual([]);
  });

  test('forms should be accessible', async ({ page }) => {
    await page.goto('/profile/edit');

    const accessibilityScanResults = await new AxeBuilder({ page })
      .withTags(['wcag2aa'])
      .analyze();

    const violations = accessibilityScanResults.violations;

    // Log violations for debugging
    if (violations.length > 0) {
      console.log('Accessibility Violations:', JSON.stringify(violations, null, 2));
    }

    expect(violations.filter(v => v.impact === 'critical')).toEqual([]);
    expect(violations.filter(v => v.impact === 'serious')).toEqual([]);
  });
});
```

---

### 12. Lighthouse - Web Performance & Accessibility Audits

**Purpose**: Comprehensive web quality audits
**License**: Apache 2.0
**Documentation**: https://github.com/GoogleChrome/lighthouse

#### Installation

```bash
npm install -D lighthouse
```

#### Usage Example

```javascript
// lighthouse-audit.js

const lighthouse = require('lighthouse');
const chromeLauncher = require('chrome-launcher');
const fs = require('fs');

async function runLighthouse(url) {
  const chrome = await chromeLauncher.launch({ chromeFlags: ['--headless'] });

  const options = {
    logLevel: 'info',
    output: 'html',
    onlyCategories: ['performance', 'accessibility', 'best-practices', 'seo'],
    port: chrome.port,
  };

  const runnerResult = await lighthouse(url, options);

  // Generate report
  const reportHtml = runnerResult.report;
  fs.writeFileSync('lighthouse-report.html', reportHtml);

  // Check scores
  const scores = {
    performance: runnerResult.lhr.categories.performance.score * 100,
    accessibility: runnerResult.lhr.categories.accessibility.score * 100,
    bestPractices: runnerResult.lhr.categories['best-practices'].score * 100,
    seo: runnerResult.lhr.categories.seo.score * 100,
  };

  console.log('Lighthouse Scores:');
  console.log(`- Performance: ${scores.performance}`);
  console.log(`- Accessibility: ${scores.accessibility}`);
  console.log(`- Best Practices: ${scores.bestPractices}`);
  console.log(`- SEO: ${scores.seo}`);

  await chrome.kill();

  // Fail if accessibility score below threshold
  if (scores.accessibility < 95) {
    console.error('❌ Accessibility score below 95 threshold');
    process.exit(1);
  }

  console.log('✅ All Lighthouse checks passed');
}

runLighthouse('https://gamilit.example.com');
```

---

## CI/CD Integration

### GitHub Actions Workflow

```yaml
# .github/workflows/test.yml

name: Comprehensive Testing

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]

jobs:
  unit-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Run unit tests
        run: npm run test:unit -- --coverage

      - name: Upload coverage
        uses: codecov/codecov-action@v3
        with:
          files: ./coverage/coverage-final.json

      - name: Check coverage threshold
        run: |
          COVERAGE=$(cat coverage/coverage-summary.json | jq '.total.lines.pct')
          if (( $(echo "$COVERAGE < 85" | bc -l) )); then
            echo "Coverage $COVERAGE% is below 85% threshold"
            exit 1
          fi

  integration-tests:
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:15
        env:
          POSTGRES_PASSWORD: postgres
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 5432:5432

    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'

      - name: Install dependencies
        run: npm ci

      - name: Run migrations
        run: npm run db:migrate
        env:
          DATABASE_URL: postgresql://postgres:postgres@localhost:5432/test

      - name: Run integration tests
        run: npm run test:integration
        env:
          DATABASE_URL: postgresql://postgres:postgres@localhost:5432/test

  e2e-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'

      - name: Install dependencies
        run: npm ci

      - name: Install Playwright
        run: npx playwright install --with-deps

      - name: Build application
        run: npm run build

      - name: Start application
        run: npm run start:test &

      - name: Wait for app
        run: npx wait-on http://localhost:3000

      - name: Run E2E tests
        run: npm run test:e2e

      - name: Upload test results
        if: always()
        uses: actions/upload-artifact@v3
        with:
          name: playwright-report
          path: playwright-report/

  security-scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Run Snyk security scan
        uses: snyk/actions/node@master
        env:
          SNYK_TOKEN: ${{ secrets.SNYK_TOKEN }}

      - name: Run npm audit
        run: npm audit --audit-level=moderate

  accessibility-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'

      - name: Install dependencies
        run: npm ci

      - name: Run accessibility tests
        run: npm run test:a11y

      - name: Check for violations
        run: |
          VIOLATIONS=$(cat a11y-results.json | jq '.violations | length')
          if [ $VIOLATIONS -gt 0 ]; then
            echo "Found $VIOLATIONS accessibility violations"
            exit 1
          fi
```

---

## Testing Tools Budget Breakdown

| Tool Category | Tool | License/Cost | Purpose |
|--------------|------|--------------|---------|
| **Unit Testing** | Vitest | Free (MIT) | Frontend unit tests |
| | Jest | Free (MIT) | Backend unit tests |
| | React Testing Library | Free (MIT) | Component testing |
| **Integration** | Supertest | Free (MIT) | API testing |
| | Postman/Newman | Free tier | API collections |
| **E2E Testing** | Playwright | Free (Apache 2.0) | Browser automation |
| **Performance** | Artillery | Free (MPL-2.0) | Load testing |
| | k6 | Free (AGPL-3.0) | Performance testing |
| | WebPageTest | $200 (API credits) | Frontend performance |
| **Security** | OWASP ZAP | Free (Apache 2.0) | Security scanning |
| | Burp Suite | $200 (license) | Manual testing |
| | Snyk | Free tier | Dependency scanning |
| **Accessibility** | axe-core | Free (MPL-2.0) | A11y engine |
| | Lighthouse | Free (Apache 2.0) | Audits |
| | axe DevTools Pro | $100 (license) | Advanced testing |

**Total Tool Costs**: $500

---

## Conclusion

This comprehensive testing tools stack provides:

- **Unit Testing**: Vitest + Jest for fast, reliable unit tests
- **Integration Testing**: Supertest for API validation
- **E2E Testing**: Playwright for cross-browser automation
- **Performance Testing**: Artillery + k6 for load testing
- **Security Testing**: OWASP ZAP + Snyk for vulnerability scanning
- **Accessibility Testing**: axe-core + Lighthouse for WCAG compliance
- **CI/CD Integration**: GitHub Actions for continuous testing

All tools are production-ready, well-documented, and actively maintained.

---

**Last Updated**: December 2024
**Owner**: QA Lead
**Review Frequency**: Quarterly
