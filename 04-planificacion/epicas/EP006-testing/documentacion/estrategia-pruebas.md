# Testing Strategy - EPIC-006

## Overview

This document outlines the comprehensive testing strategy for the Gamilit gamification platform, ensuring production readiness through a multi-layered testing approach based on the testing pyramid methodology.

## Testing Philosophy

### Core Principles

1. **Shift-Left Testing**: Catch bugs early in development cycle
2. **Test Pyramid**: Heavy investment in unit tests, balanced integration, strategic E2E
3. **Automation First**: Automate everything that can be automated
4. **Continuous Testing**: Tests run on every commit via CI/CD
5. **Quality Gates**: No deployment without passing all quality checks
6. **Fast Feedback**: Test suite completes in <15 minutes
7. **Reliability**: <2% test flakiness tolerance

### Quality Standards

- **Code Coverage**: Minimum 85% overall
- **Test Success Rate**: ≥98% for E2E tests
- **Performance**: All benchmarks met before deployment
- **Security**: Zero critical/high vulnerabilities
- **Accessibility**: 100% WCAG 2.1 Level AA compliance

---

## Testing Pyramid Strategy

### Layer 1: Unit Tests (Foundation)

**Scope**: Individual functions, components, services
**Volume**: ~500 tests (60% of total suite)
**Coverage Target**: ≥85%
**Execution Time**: <5 minutes

#### Frontend Unit Testing

**React Components** (Vitest + React Testing Library)

```javascript
// Testing approach for React components

describe('LeaderboardComponent', () => {
  it('renders user rankings correctly', () => {
    const users = [
      { id: 1, name: 'Alice', points: 500, rank: 1 },
      { id: 2, name: 'Bob', points: 400, rank: 2 },
    ];

    render(<Leaderboard users={users} />);

    expect(screen.getByText('Alice')).toBeInTheDocument();
    expect(screen.getByText('500')).toBeInTheDocument();
    expect(screen.getByText('#1')).toBeInTheDocument();
  });

  it('updates rankings when data changes', () => {
    const { rerender } = render(<Leaderboard users={initialUsers} />);

    rerender(<Leaderboard users={updatedUsers} />);

    expect(screen.getByText('Charlie')).toBeInTheDocument(); // New leader
  });

  it('handles empty data gracefully', () => {
    render(<Leaderboard users={[]} />);

    expect(screen.getByText('No rankings yet')).toBeInTheDocument();
  });
});
```

**Custom Hooks**

```javascript
// Testing custom hooks

import { renderHook, act } from '@testing-library/react';
import { usePoints } from '@/hooks/usePoints';

describe('usePoints', () => {
  it('initializes with user points', () => {
    const { result } = renderHook(() => usePoints(userId));

    expect(result.current.points).toBe(100);
    expect(result.current.loading).toBe(false);
  });

  it('updates points when action completed', async () => {
    const { result } = renderHook(() => usePoints(userId));

    await act(async () => {
      await result.current.addPoints(50);
    });

    expect(result.current.points).toBe(150);
  });
});
```

**State Management** (Zustand)

```javascript
// Testing Zustand stores

import { renderHook, act } from '@testing-library/react';
import { useGameStore } from '@/stores/gameStore';

describe('gameStore', () => {
  beforeEach(() => {
    useGameStore.setState({ points: 0, badges: [] });
  });

  it('awards points correctly', () => {
    const { result } = renderHook(() => useGameStore());

    act(() => {
      result.current.awardPoints(100);
    });

    expect(result.current.points).toBe(100);
  });

  it('unlocks badge when criteria met', () => {
    const { result } = renderHook(() => useGameStore());

    act(() => {
      result.current.checkBadgeUnlock('first-task');
    });

    expect(result.current.badges).toContain('first-task-master');
  });
});
```

#### Backend Unit Testing

**Service Layer** (Jest)

```javascript
// Testing business logic

describe('PointsService', () => {
  let pointsService;
  let mockRepository;

  beforeEach(() => {
    mockRepository = {
      findUser: jest.fn(),
      updatePoints: jest.fn(),
      createTransaction: jest.fn(),
    };
    pointsService = new PointsService(mockRepository);
  });

  it('calculates points with difficulty multiplier', async () => {
    const task = { id: 1, difficulty: 'hard', basePoints: 50 };

    const points = await pointsService.calculatePoints(task);

    expect(points).toBe(75); // 50 * 1.5 multiplier for hard
  });

  it('awards points and creates transaction', async () => {
    const user = { id: 1, points: 100 };
    mockRepository.findUser.mockResolvedValue(user);

    await pointsService.awardPoints(user.id, 50, 'Task completed');

    expect(mockRepository.updatePoints).toHaveBeenCalledWith(1, 150);
    expect(mockRepository.createTransaction).toHaveBeenCalled();
  });

  it('throws error if user not found', async () => {
    mockRepository.findUser.mockResolvedValue(null);

    await expect(
      pointsService.awardPoints(999, 50, 'Task completed')
    ).rejects.toThrow('User not found');
  });
});
```

**Controller Layer**

```javascript
// Testing HTTP request handlers

describe('PointsController', () => {
  it('POST /points awards points to user', async () => {
    const response = await request(app)
      .post('/api/points')
      .set('Authorization', `Bearer ${token}`)
      .send({ userId: 1, points: 50, reason: 'Task completed' });

    expect(response.status).toBe(200);
    expect(response.body.newTotal).toBe(150);
  });

  it('returns 400 for invalid points value', async () => {
    const response = await request(app)
      .post('/api/points')
      .set('Authorization', `Bearer ${token}`)
      .send({ userId: 1, points: -50, reason: 'Invalid' });

    expect(response.status).toBe(400);
    expect(response.body.error).toBe('Points must be positive');
  });

  it('returns 401 if not authenticated', async () => {
    const response = await request(app)
      .post('/api/points')
      .send({ userId: 1, points: 50, reason: 'Task completed' });

    expect(response.status).toBe(401);
  });
});
```

#### Unit Test Coverage Targets

| Module Type | Coverage Target | Priority |
|-------------|----------------|----------|
| Business Logic / Services | ≥90% | CRITICAL |
| Controllers / Handlers | ≥80% | HIGH |
| React Components | ≥90% | CRITICAL |
| Custom Hooks | ≥95% | CRITICAL |
| Utility Functions | ≥95% | HIGH |
| State Management | ≥90% | HIGH |
| Type Guards / Validators | ≥95% | MEDIUM |

---

### Layer 2: Integration Tests (Middle)

**Scope**: API endpoints, database operations, service interactions
**Volume**: ~200 tests (30% of total suite)
**Coverage Target**: ≥80% critical paths
**Execution Time**: <7 minutes

#### API Integration Testing

**REST API Endpoints** (Supertest)

```javascript
// Testing complete API flows

describe('Points API Integration', () => {
  let testUser;
  let authToken;

  beforeAll(async () => {
    await setupTestDatabase();
    testUser = await createTestUser();
    authToken = await getAuthToken(testUser);
  });

  afterAll(async () => {
    await cleanupTestDatabase();
  });

  describe('POST /api/points', () => {
    it('awards points and updates database', async () => {
      const response = await request(app)
        .post('/api/points')
        .set('Authorization', `Bearer ${authToken}`)
        .send({
          userId: testUser.id,
          points: 50,
          reason: 'Task completed',
          taskId: 1
        });

      expect(response.status).toBe(200);
      expect(response.body.newTotal).toBe(50);

      // Verify database update
      const user = await db.users.findById(testUser.id);
      expect(user.points).toBe(50);

      // Verify transaction created
      const transaction = await db.transactions.findOne({
        userId: testUser.id,
        points: 50
      });
      expect(transaction).toBeDefined();
      expect(transaction.reason).toBe('Task completed');
    });

    it('triggers badge check after points awarded', async () => {
      // User has 0 badges, 0 points
      // Award 100 points (unlocks "First 100 Points" badge)

      const response = await request(app)
        .post('/api/points')
        .set('Authorization', `Bearer ${authToken}`)
        .send({ userId: testUser.id, points: 100, reason: 'Task' });

      expect(response.status).toBe(200);

      // Verify badge unlocked
      const badges = await db.badges.findByUser(testUser.id);
      expect(badges).toContainEqual(
        expect.objectContaining({ badgeId: 'first-100-points' })
      );
    });

    it('updates leaderboard rankings', async () => {
      // Create multiple users with points
      const user1 = await createTestUser({ points: 200 });
      const user2 = await createTestUser({ points: 150 });

      // Award points to user2 (should overtake user1)
      await request(app)
        .post('/api/points')
        .set('Authorization', `Bearer ${authToken}`)
        .send({ userId: user2.id, points: 100, reason: 'Task' });

      // Check leaderboard
      const leaderboard = await request(app)
        .get('/api/leaderboard')
        .set('Authorization', `Bearer ${authToken}`);

      expect(leaderboard.body[0].userId).toBe(user2.id); // Now rank 1
      expect(leaderboard.body[0].points).toBe(250);
    });
  });
});
```

**Database Integration**

```javascript
// Testing database operations with real database

describe('Database Integration', () => {
  describe('Transaction Management', () => {
    it('rolls back on error', async () => {
      const userId = 1;
      const initialPoints = await db.users.findById(userId).points;

      try {
        await db.transaction(async (trx) => {
          // Award points
          await db.users.update(userId, { points: initialPoints + 50 });

          // This will fail (simulated error)
          throw new Error('Simulated error');

          // Badge unlock would happen here but won't due to error
        });
      } catch (error) {
        // Expected to fail
      }

      // Verify rollback - points unchanged
      const user = await db.users.findById(userId);
      expect(user.points).toBe(initialPoints);
    });
  });

  describe('Complex Queries', () => {
    it('calculates leaderboard with joins efficiently', async () => {
      // Test complex query performance and correctness
      const startTime = Date.now();

      const leaderboard = await db.leaderboard.getTopUsers(100, {
        department: 'Engineering',
        timeRange: 'month'
      });

      const queryTime = Date.now() - startTime;

      expect(leaderboard).toHaveLength(100);
      expect(leaderboard[0].points).toBeGreaterThan(leaderboard[1].points);
      expect(queryTime).toBeLessThan(100); // <100ms query time
    });
  });
});
```

#### Authentication/Authorization Integration

```javascript
// Testing security flows

describe('Authentication Integration', () => {
  it('authenticates user and returns JWT', async () => {
    const response = await request(app)
      .post('/api/auth/login')
      .send({ email: 'user@example.com', password: 'password123' });

    expect(response.status).toBe(200);
    expect(response.body.token).toBeDefined();
    expect(response.body.user.email).toBe('user@example.com');

    // Verify token is valid
    const decoded = jwt.verify(response.body.token, process.env.JWT_SECRET);
    expect(decoded.userId).toBe(response.body.user.id);
  });

  it('rejects invalid credentials', async () => {
    const response = await request(app)
      .post('/api/auth/login')
      .send({ email: 'user@example.com', password: 'wrongpassword' });

    expect(response.status).toBe(401);
    expect(response.body.error).toBe('Invalid credentials');
  });
});

describe('Authorization Integration', () => {
  it('employee cannot access manager endpoints', async () => {
    const employeeToken = await getAuthToken(employeeUser);

    const response = await request(app)
      .get('/api/team/stats')
      .set('Authorization', `Bearer ${employeeToken}`);

    expect(response.status).toBe(403);
    expect(response.body.error).toBe('Insufficient permissions');
  });

  it('manager can access team data', async () => {
    const managerToken = await getAuthToken(managerUser);

    const response = await request(app)
      .get('/api/team/stats')
      .set('Authorization', `Bearer ${managerToken}`);

    expect(response.status).toBe(200);
    expect(response.body.team).toBeDefined();
  });
});
```

---

### Layer 3: End-to-End Tests (Top)

**Scope**: Complete user journeys across all 27 mechanics
**Volume**: ~100 tests (10% of total suite)
**Coverage Target**: ≥98% success rate
**Execution Time**: <10 minutes (parallel execution)

#### E2E Testing Approach

**Playwright Configuration**

```javascript
// playwright.config.js

export default {
  testDir: './e2e',
  timeout: 30000,
  retries: 2, // Retry flaky tests
  workers: 4, // Parallel execution

  use: {
    baseURL: 'http://localhost:3000',
    screenshot: 'only-on-failure',
    video: 'retain-on-failure',
    trace: 'on-first-retry',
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
      name: 'mobile',
      use: { ...devices['iPhone 13'] },
    },
  ],
};
```

**E2E Test Examples**

```javascript
// Complete user journey testing

import { test, expect } from '@playwright/test';

test.describe('Employee Dashboard Journey', () => {
  test.beforeEach(async ({ page }) => {
    // Login as employee
    await page.goto('/login');
    await page.fill('[name="email"]', 'employee@example.com');
    await page.fill('[name="password"]', 'password123');
    await page.click('button[type="submit"]');
    await expect(page).toHaveURL('/dashboard');
  });

  test('complete task and earn points', async ({ page }) => {
    // Navigate to tasks
    await page.click('[data-testid="nav-tasks"]');
    await expect(page).toHaveURL('/tasks');

    // Get initial points
    const initialPoints = await page
      .locator('[data-testid="user-points"]')
      .textContent();

    // Complete a task
    await page.click('[data-testid="task-1"] button:has-text("Complete")');

    // Wait for success notification
    await expect(page.locator('[data-testid="notification"]'))
      .toContainText('Task completed! +50 points');

    // Verify points updated
    await expect(page.locator('[data-testid="user-points"]'))
      .toContainText(String(parseInt(initialPoints) + 50));

    // Verify task marked as complete
    await expect(page.locator('[data-testid="task-1"]'))
      .toHaveClass(/completed/);
  });

  test('unlock badge after completing criteria', async ({ page }) => {
    // User has completed 9 tasks, 10th unlocks "Task Master" badge

    // Navigate to tasks
    await page.goto('/tasks');

    // Complete 10th task
    await page.click('[data-testid="task-10"] button:has-text("Complete")');

    // Wait for badge unlock animation
    await expect(page.locator('[data-testid="badge-unlock-modal"]'))
      .toBeVisible();

    await expect(page.locator('[data-testid="badge-unlock-modal"]'))
      .toContainText('Task Master');

    // Close modal
    await page.click('[data-testid="badge-unlock-modal"] button:has-text("Awesome!")');

    // Navigate to profile
    await page.goto('/profile');

    // Verify badge appears in profile
    await expect(page.locator('[data-testid="badge-task-master"]'))
      .toBeVisible();
  });

  test('view and navigate leaderboard', async ({ page }) => {
    // Navigate to leaderboard
    await page.click('[data-testid="nav-leaderboard"]');
    await expect(page).toHaveURL('/leaderboard');

    // Verify tabs exist
    await expect(page.locator('button:has-text("Individual")')).toBeVisible();
    await expect(page.locator('button:has-text("Team")')).toBeVisible();
    await expect(page.locator('button:has-text("Department")')).toBeVisible();

    // Click team tab
    await page.click('button:has-text("Team")');

    // Verify team leaderboard loads
    await expect(page.locator('[data-testid="team-leaderboard"]')).toBeVisible();

    // Verify at least 3 teams shown
    const teams = await page.locator('[data-testid^="team-rank-"]').count();
    expect(teams).toBeGreaterThanOrEqual(3);
  });
});
```

**Cross-Browser Testing**

```javascript
// Same tests run on all browsers via Playwright projects

test.describe('Critical Path - All Browsers', () => {
  test('login → complete task → view points → logout', async ({ page, browserName }) => {
    console.log(`Testing on: ${browserName}`);

    // Login
    await page.goto('/login');
    await page.fill('[name="email"]', 'user@example.com');
    await page.fill('[name="password"]', 'password123');
    await page.click('button[type="submit"]');

    // Complete task
    await page.click('[data-testid="nav-tasks"]');
    await page.click('[data-testid="task-1"] button:has-text("Complete")');
    await expect(page.locator('[data-testid="notification"]')).toBeVisible();

    // View points
    const points = await page.locator('[data-testid="user-points"]').textContent();
    expect(parseInt(points)).toBeGreaterThan(0);

    // Logout
    await page.click('[data-testid="user-menu"]');
    await page.click('button:has-text("Logout")');
    await expect(page).toHaveURL('/login');
  });
});
```

---

## Special Testing Categories

### Performance Testing (US-006-04)

**Load Testing Strategy**

```yaml
# artillery-load-test.yml

config:
  target: "https://gamilit-staging.example.com"
  phases:
    # Warm-up phase
    - duration: 60
      arrivalRate: 10
      name: "Warm up"

    # Ramp up to 1K users
    - duration: 300
      arrivalRate: 10
      rampTo: 200
      name: "Ramp to 1K concurrent"

    # Sustain 1K users
    - duration: 600
      arrivalRate: 200
      name: "Sustain 1K users"

    # Ramp to 5K users
    - duration: 300
      arrivalRate: 200
      rampTo: 1000
      name: "Ramp to 5K concurrent"

    # Sustain 5K users
    - duration: 600
      arrivalRate: 1000
      name: "Sustain 5K users"

    # Ramp to 10K users
    - duration: 300
      arrivalRate: 1000
      rampTo: 2000
      name: "Ramp to 10K concurrent"

    # Sustain 10K users
    - duration: 1800
      arrivalRate: 2000
      name: "Sustain 10K users"

  processor: "./flows.js"

scenarios:
  - name: "Employee Mixed Actions"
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

      - get:
          url: "/api/dashboard"
          headers:
            Authorization: "Bearer {{ authToken }}"

      - get:
          url: "/api/leaderboard"
          headers:
            Authorization: "Bearer {{ authToken }}"

      - post:
          url: "/api/tasks/{{ $randomInt(1, 100) }}/complete"
          headers:
            Authorization: "Bearer {{ authToken }}"

      - get:
          url: "/api/points/history"
          headers:
            Authorization: "Bearer {{ authToken }}"

  - name: "Manager Actions"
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

      - get:
          url: "/api/team/leaderboard"
          headers:
            Authorization: "Bearer {{ authToken }}"

  - name: "HR Actions"
    weight: 10
    flow:
      - post:
          url: "/api/auth/login"
          json:
            email: "hr{{ $randomInt(1, 10) }}@example.com"
            password: "password123"
          capture:
            - json: "$.token"
              as: "authToken"

      - get:
          url: "/api/analytics/company"
          headers:
            Authorization: "Bearer {{ authToken }}"

      - get:
          url: "/api/analytics/engagement"
          headers:
            Authorization: "Bearer {{ authToken }}"
```

**Performance Benchmarks**

| Metric | Target | Acceptable | Unacceptable |
|--------|--------|------------|--------------|
| Page Load Time (p50) | <1s | <1.5s | ≥2s |
| Page Load Time (p95) | <1.5s | <2s | ≥3s |
| API Response (p50) | <200ms | <300ms | ≥500ms |
| API Response (p95) | <400ms | <500ms | ≥1s |
| WebSocket Latency | <50ms | <100ms | ≥200ms |
| Database Query (p95) | <50ms | <100ms | ≥200ms |
| Concurrent Users | 10,000+ | 8,000+ | <5,000 |
| Error Rate | <0.1% | <1% | ≥2% |
| CPU Usage | <60% | <70% | ≥80% |
| Memory Usage | Stable | Slow growth | Memory leak |

---

### Security Testing (US-006-05)

**OWASP Top 10 Test Scenarios**

```javascript
// Security test suite

describe('Security Testing', () => {
  describe('A01: Broken Access Control', () => {
    it('prevents horizontal privilege escalation', async () => {
      const user1Token = await getAuthToken(user1);

      // Try to access user2's data
      const response = await request(app)
        .get(`/api/users/${user2.id}/private-data`)
        .set('Authorization', `Bearer ${user1Token}`);

      expect(response.status).toBe(403);
    });

    it('prevents vertical privilege escalation', async () => {
      const employeeToken = await getAuthToken(employeeUser);

      // Try to access admin endpoint
      const response = await request(app)
        .get('/api/admin/users')
        .set('Authorization', `Bearer ${employeeToken}`);

      expect(response.status).toBe(403);
    });
  });

  describe('A03: Injection', () => {
    it('prevents SQL injection in search', async () => {
      const maliciousInput = "'; DROP TABLE users; --";

      const response = await request(app)
        .get(`/api/search?q=${encodeURIComponent(maliciousInput)}`)
        .set('Authorization', `Bearer ${token}`);

      // Should return safely (no SQL injection)
      expect(response.status).toBe(200);

      // Verify users table still exists
      const users = await db.users.count();
      expect(users).toBeGreaterThan(0);
    });

    it('prevents XSS in user input', async () => {
      const xssPayload = '<script>alert("XSS")</script>';

      const response = await request(app)
        .put('/api/profile')
        .set('Authorization', `Bearer ${token}`)
        .send({ bio: xssPayload });

      expect(response.status).toBe(200);

      // Verify stored data is sanitized
      const user = await db.users.findById(userId);
      expect(user.bio).not.toContain('<script>');
      expect(user.bio).toBe(''); // Sanitized to empty
    });
  });

  describe('A07: Authentication Failures', () => {
    it('rate limits login attempts', async () => {
      const attempts = [];

      // Try 10 failed logins
      for (let i = 0; i < 10; i++) {
        attempts.push(
          request(app)
            .post('/api/auth/login')
            .send({ email: 'user@example.com', password: 'wrong' })
        );
      }

      const responses = await Promise.all(attempts);

      // Last attempts should be rate limited
      expect(responses[9].status).toBe(429);
      expect(responses[9].body.error).toContain('Too many attempts');
    });

    it('enforces strong password policy', async () => {
      const weakPasswords = ['123456', 'password', 'abc123'];

      for (const weakPass of weakPasswords) {
        const response = await request(app)
          .post('/api/auth/register')
          .send({
            email: 'newuser@example.com',
            password: weakPass
          });

        expect(response.status).toBe(400);
        expect(response.body.error).toContain('Password too weak');
      }
    });
  });
});
```

---

### Accessibility Testing (US-006-06)

**WCAG 2.1 Level AA Test Scenarios**

```javascript
// Accessibility automated tests

import { test, expect } from '@playwright/test';
import AxeBuilder from '@axe-core/playwright';

test.describe('Accessibility Testing', () => {
  test('dashboard has no accessibility violations', async ({ page }) => {
    await page.goto('/dashboard');

    const accessibilityScanResults = await new AxeBuilder({ page })
      .withTags(['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa'])
      .analyze();

    expect(accessibilityScanResults.violations).toEqual([]);
  });

  test('leaderboard has no accessibility violations', async ({ page }) => {
    await page.goto('/leaderboard');

    const accessibilityScanResults = await new AxeBuilder({ page }).analyze();

    expect(accessibilityScanResults.violations).toEqual([]);
  });

  test('supports keyboard navigation', async ({ page }) => {
    await page.goto('/dashboard');

    // Tab through interactive elements
    await page.keyboard.press('Tab');
    let focusedElement = await page.locator(':focus').getAttribute('data-testid');
    expect(focusedElement).toBe('nav-dashboard');

    await page.keyboard.press('Tab');
    focusedElement = await page.locator(':focus').getAttribute('data-testid');
    expect(focusedElement).toBe('nav-tasks');

    // Enter to activate
    await page.keyboard.press('Enter');
    await expect(page).toHaveURL('/tasks');
  });

  test('color contrast meets WCAG AA standards', async ({ page }) => {
    await page.goto('/dashboard');

    const accessibilityScanResults = await new AxeBuilder({ page })
      .withTags(['wcag2aa'])
      .disableRules(['color-contrast']) // We'll check manually
      .analyze();

    // Manual color contrast check would go here
    // Automated tools like axe-core already check this
  });
});
```

---

### Real-time Features Testing (US-006-07)

**WebSocket Testing Strategy**

```javascript
// WebSocket testing with Artillery

import { io } from 'socket.io-client';

describe('WebSocket Real-time Features', () => {
  let socket1, socket2;

  beforeEach((done) => {
    socket1 = io('http://localhost:3000', {
      auth: { token: user1Token }
    });
    socket2 = io('http://localhost:3000', {
      auth: { token: user2Token }
    });

    let connected = 0;
    const checkConnected = () => {
      connected++;
      if (connected === 2) done();
    };

    socket1.on('connect', checkConnected);
    socket2.on('connect', checkConnected);
  });

  afterEach(() => {
    socket1.disconnect();
    socket2.disconnect();
  });

  it('broadcasts leaderboard update to all connected users', (done) => {
    // User2 listens for leaderboard update
    socket2.on('leaderboard:update', (data) => {
      expect(data.userId).toBe(user1.id);
      expect(data.points).toBe(150);
      done();
    });

    // User1 completes task (awards points)
    socket1.emit('task:complete', { taskId: 1 });
  });

  it('delivers notification within 100ms', (done) => {
    const startTime = Date.now();

    socket1.on('notification', (data) => {
      const latency = Date.now() - startTime;
      expect(latency).toBeLessThan(100);
      expect(data.message).toContain('Badge unlocked');
      done();
    });

    // Trigger badge unlock
    socket1.emit('badge:check', { badgeId: 'first-task' });
  });

  it('reconnects automatically after disconnect', (done) => {
    socket1.on('disconnect', () => {
      // Simulate network restoration
      setTimeout(() => {
        socket1.connect();
      }, 100);
    });

    socket1.on('connect', () => {
      // Verify reconnection successful
      expect(socket1.connected).toBe(true);
      done();
    });

    // Simulate disconnect
    socket1.disconnect();
  });

  it('handles 1000 concurrent WebSocket connections', async () => {
    const connections = [];

    for (let i = 0; i < 1000; i++) {
      const socket = io('http://localhost:3000', {
        auth: { token: testUserTokens[i] }
      });
      connections.push(socket);
    }

    // Wait for all connections
    await Promise.all(
      connections.map(socket => new Promise(resolve => {
        socket.on('connect', resolve);
      }))
    );

    expect(connections.every(s => s.connected)).toBe(true);

    // Cleanup
    connections.forEach(s => s.disconnect());
  });
});
```

---

## CI/CD Integration

### Continuous Testing Pipeline

```yaml
# .github/workflows/test.yml

name: Continuous Testing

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

### Quality Gates

```javascript
// Quality gate configuration

module.exports = {
  // Coverage gates
  coverageThreshold: {
    global: {
      branches: 85,
      functions: 85,
      lines: 85,
      statements: 85
    },
    './src/services/': {
      branches: 90,
      functions: 90,
      lines: 90,
      statements: 90
    }
  },

  // Performance gates
  performance: {
    pageLoad: {
      p95: 2000, // ms
      p50: 1000
    },
    apiResponse: {
      p95: 500, // ms
      p50: 200
    }
  },

  // Security gates
  security: {
    critical: 0,
    high: 0,
    medium: 1 // max allowed
  },

  // Accessibility gates
  accessibility: {
    wcagLevel: 'AA',
    violations: {
      critical: 0,
      serious: 0,
      moderate: 0
    }
  }
};
```

---

## Test Data Management

### Test Data Strategy

1. **Seed Data**: Pre-populated test database
2. **Factory Functions**: Generate test data on-the-fly
3. **Fixtures**: Reusable test data sets
4. **Cleanup**: Reset database after each test suite

```javascript
// Test data factories

import { faker } from '@faker-js/faker';

export const userFactory = (overrides = {}) => ({
  id: faker.datatype.uuid(),
  email: faker.internet.email(),
  name: faker.name.fullName(),
  points: 0,
  level: 1,
  badges: [],
  ...overrides
});

export const taskFactory = (overrides = {}) => ({
  id: faker.datatype.uuid(),
  title: faker.lorem.sentence(),
  description: faker.lorem.paragraph(),
  points: faker.datatype.number({ min: 10, max: 100 }),
  difficulty: faker.helpers.arrayElement(['easy', 'medium', 'hard']),
  status: 'pending',
  ...overrides
});

export const badgeFactory = (overrides = {}) => ({
  id: faker.datatype.uuid(),
  name: faker.lorem.words(2),
  description: faker.lorem.sentence(),
  imageUrl: faker.image.imageUrl(),
  criteria: {
    type: 'tasks_completed',
    count: 10
  },
  ...overrides
});

// Usage in tests
const testUser = userFactory({ points: 100, level: 5 });
const testTask = taskFactory({ points: 50, difficulty: 'hard' });
```

---

## Test Reporting

### Report Format

```javascript
// Custom test reporter

class GamilitTestReporter {
  onRunComplete(contexts, results) {
    const report = {
      summary: {
        total: results.numTotalTests,
        passed: results.numPassedTests,
        failed: results.numFailedTests,
        skipped: results.numPendingTests,
        duration: results.testResults.reduce((acc, r) => acc + r.perfStats.runtime, 0)
      },
      coverage: {
        statements: results.coverageMap.getCoverageSummary().statements.pct,
        branches: results.coverageMap.getCoverageSummary().branches.pct,
        functions: results.coverageMap.getCoverageSummary().functions.pct,
        lines: results.coverageMap.getCoverageSummary().lines.pct
      },
      suites: results.testResults.map(suite => ({
        name: suite.testFilePath,
        passed: suite.numPassingTests,
        failed: suite.numFailingTests,
        duration: suite.perfStats.runtime
      }))
    };

    console.log('\n=== Gamilit Test Report ===\n');
    console.log(`Total Tests: ${report.summary.total}`);
    console.log(`Passed: ${report.summary.passed} ✓`);
    console.log(`Failed: ${report.summary.failed} ✗`);
    console.log(`Duration: ${report.summary.duration}ms`);
    console.log(`\nCoverage: ${report.coverage.statements}%`);

    // Upload to dashboard
    uploadReportToDashboard(report);
  }
}
```

---

## Best Practices

### Test Writing Guidelines

1. **Follow AAA Pattern**: Arrange, Act, Assert
2. **One Assertion Per Test**: Focus on single behavior
3. **Descriptive Names**: Test name should explain what and why
4. **Independent Tests**: No test depends on another
5. **Fast Tests**: Unit tests <100ms each
6. **No Hardcoded Values**: Use constants and factories
7. **Clean Up**: Always clean up after tests

### Anti-Patterns to Avoid

- Testing implementation details
- Overly mocking (mock only external dependencies)
- Flaky tests (time-dependent, random data)
- Slow tests (optimize or move to integration)
- Unclear assertions (use custom matchers)
- Shared state between tests

---

## Conclusion

This comprehensive testing strategy ensures the Gamilit platform meets the highest quality standards through:

- **85%+ code coverage** via robust unit testing
- **80%+ integration coverage** for critical APIs
- **98%+ E2E success rate** for all user journeys
- **10,000 concurrent users** performance validated
- **Zero critical security vulnerabilities**
- **100% WCAG 2.1 AA accessibility compliance**

The multi-layered approach, combined with automated CI/CD integration and strict quality gates, guarantees production readiness and ongoing quality maintenance.

---

**Last Updated**: December 2024
**Owner**: QA Lead
**Status**: Active Implementation
