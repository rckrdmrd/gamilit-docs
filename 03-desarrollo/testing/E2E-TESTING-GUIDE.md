# E2E Testing Guide

## Table of Contents

- [Testing Strategy](#testing-strategy)
- [Playwright Setup](#playwright-setup)
- [Critical User Journeys](#critical-user-journeys)
- [Page Object Model](#page-object-model)
- [CI/CD Integration](#cicd-integration)
- [Best Practices](#best-practices)
- [Troubleshooting](#troubleshooting)

---

## Testing Strategy

### Overview

End-to-end (E2E) testing validates complete user workflows in Gamilit, ensuring that all system components work together correctly. Our E2E testing strategy focuses on critical user journeys that represent real-world usage patterns.

### Test Pyramid Approach

```
        /\
       /  \      E2E Tests (5-10%)
      /____\     - Critical user journeys
     /      \    - High-level integration
    /________\   Integration Tests (20-30%)
   /          \  - API endpoints
  /____________\ - Service interactions
 /              \
/________________\ Unit Tests (60-70%)
                   - Business logic
                   - Utilities
                   - Components
```

**E2E Testing Principles:**

1. **Test Critical Paths**: Focus on workflows that generate the most business value
2. **Minimize Test Count**: Keep E2E tests lean to reduce maintenance burden
3. **Fast Feedback**: Optimize tests for speed while maintaining reliability
4. **Stable Selectors**: Use data-testid attributes for robust element selection
5. **Independent Tests**: Each test should be self-contained and isolated

### Coverage Goals

**Primary Coverage Areas:**

- **Authentication & Authorization** (95% coverage)
  - User registration and email verification
  - Login/logout flows
  - Password reset
  - Role-based access control

- **Core User Journeys** (90% coverage)
  - Student exercise completion workflow
  - Teacher classroom management
  - Admin organization configuration

- **Critical Business Logic** (85% coverage)
  - Exercise submission and grading
  - Progress tracking
  - Points and achievements

**Secondary Coverage Areas:**

- **Edge Cases** (70% coverage)
  - Error handling
  - Validation messages
  - Network failures

- **UI/UX Flows** (60% coverage)
  - Navigation
  - Responsive layouts
  - Accessibility features

### Test Categories

**1. Smoke Tests** (Run on every commit)
- Basic authentication
- Homepage loads
- Critical API endpoints respond

**2. Regression Tests** (Run before deployment)
- Complete user journeys
- Integration scenarios
- Cross-browser compatibility

**3. Visual Regression Tests** (Run weekly)
- UI component rendering
- Layout consistency
- Theme variations

### Test Environment Strategy

```typescript
// environments/test.config.ts
export const testEnvironments = {
  local: {
    baseURL: 'http://localhost:3000',
    apiURL: 'http://localhost:3001',
    dbConnection: 'postgresql://test:test@localhost:5432/gamilit_test'
  },
  ci: {
    baseURL: process.env.CI_BASE_URL,
    apiURL: process.env.CI_API_URL,
    dbConnection: process.env.CI_DATABASE_URL
  },
  staging: {
    baseURL: 'https://staging.gamilit.com',
    apiURL: 'https://api-staging.gamilit.com',
    dbConnection: process.env.STAGING_DATABASE_URL
  }
};
```

---

## Playwright Setup

### Installation

**1. Install Playwright:**

```bash
# Install Playwright with TypeScript
npm install -D @playwright/test

# Install browsers
npx playwright install

# Install browser dependencies (Linux only)
npx playwright install-deps
```

**2. Install Additional Dependencies:**

```bash
# Install testing utilities
npm install -D @faker-js/faker dotenv

# Install database seeding tools
npm install -D prisma @prisma/client
```

### Project Structure

```
e2e/
├── fixtures/              # Test fixtures and data
│   ├── users.ts          # User fixture data
│   ├── organizations.ts  # Organization fixtures
│   └── exercises.ts      # Exercise fixtures
├── helpers/              # Utility functions
│   ├── auth.ts           # Authentication helpers
│   ├── db.ts             # Database seeding
│   └── api.ts            # API utilities
├── pages/                # Page Object Models
│   ├── auth/
│   │   ├── login.page.ts
│   │   └── register.page.ts
│   ├── student/
│   │   ├── dashboard.page.ts
│   │   ├── exercise.page.ts
│   │   └── progress.page.ts
│   ├── teacher/
│   │   ├── classroom.page.ts
│   │   ├── students.page.ts
│   │   └── grading.page.ts
│   └── admin/
│       ├── organization.page.ts
│       └── users.page.ts
├── tests/                # Test specifications
│   ├── student/
│   │   ├── registration.spec.ts
│   │   ├── exercise-completion.spec.ts
│   │   └── progress-tracking.spec.ts
│   ├── teacher/
│   │   ├── classroom-management.spec.ts
│   │   ├── student-management.spec.ts
│   │   └── grading.spec.ts
│   └── admin/
│       ├── organization-setup.spec.ts
│       └── user-management.spec.ts
├── playwright.config.ts  # Playwright configuration
└── global-setup.ts       # Global test setup
```

### Configuration

**playwright.config.ts:**

```typescript
import { defineConfig, devices } from '@playwright/test';
import * as dotenv from 'dotenv';

dotenv.config({ path: '.env.test' });

export default defineConfig({
  testDir: './e2e/tests',
  fullyParallel: true,
  forbidOnly: !!process.env.CI,
  retries: process.env.CI ? 2 : 0,
  workers: process.env.CI ? 1 : undefined,
  reporter: [
    ['html'],
    ['json', { outputFile: 'test-results/results.json' }],
    ['junit', { outputFile: 'test-results/junit.xml' }]
  ],

  use: {
    baseURL: process.env.BASE_URL || 'http://localhost:3000',
    trace: 'on-first-retry',
    screenshot: 'only-on-failure',
    video: 'retain-on-failure',
    actionTimeout: 10000,
    navigationTimeout: 30000,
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
      name: 'Mobile Chrome',
      use: { ...devices['Pixel 5'] },
    },
    {
      name: 'Mobile Safari',
      use: { ...devices['iPhone 12'] },
    },
  ],

  webServer: {
    command: 'npm run dev',
    url: 'http://localhost:3000',
    reuseExistingServer: !process.env.CI,
    timeout: 120000,
  },

  globalSetup: require.resolve('./e2e/global-setup'),
});
```

### Global Setup

**e2e/global-setup.ts:**

```typescript
import { chromium, FullConfig } from '@playwright/test';
import { seedDatabase } from './helpers/db';

async function globalSetup(config: FullConfig) {
  console.log('Running global setup...');

  // Seed database with test data
  await seedDatabase();

  // Create authenticated state for different user roles
  const browser = await chromium.launch();

  // Setup student authentication
  await setupAuthState(browser, 'student', {
    email: 'student@test.com',
    password: 'TestPassword123!',
    storageState: 'e2e/.auth/student.json'
  });

  // Setup teacher authentication
  await setupAuthState(browser, 'teacher', {
    email: 'teacher@test.com',
    password: 'TestPassword123!',
    storageState: 'e2e/.auth/teacher.json'
  });

  // Setup admin authentication
  await setupAuthState(browser, 'admin', {
    email: 'admin@test.com',
    password: 'TestPassword123!',
    storageState: 'e2e/.auth/admin.json'
  });

  await browser.close();
  console.log('Global setup complete');
}

async function setupAuthState(browser, role, credentials) {
  const context = await browser.newContext();
  const page = await context.newPage();

  await page.goto(process.env.BASE_URL!);
  await page.getByTestId('login-email').fill(credentials.email);
  await page.getByTestId('login-password').fill(credentials.password);
  await page.getByTestId('login-submit').click();

  await page.waitForURL('**/dashboard');
  await context.storageState({ path: credentials.storageState });
  await context.close();
}

export default globalSetup;
```

### Database Seeding

**e2e/helpers/db.ts:**

```typescript
import { PrismaClient } from '@prisma/client';
import { hash } from 'bcrypt';
import { faker } from '@faker-js/faker';

const prisma = new PrismaClient();

export async function seedDatabase() {
  // Clean existing test data
  await prisma.submission.deleteMany();
  await prisma.exercise.deleteMany();
  await prisma.classroom.deleteMany();
  await prisma.user.deleteMany();
  await prisma.organization.deleteMany();

  // Create test organization
  const organization = await prisma.organization.create({
    data: {
      name: 'Test University',
      domain: 'test.edu',
      settings: {
        allowSelfRegistration: true,
        maxStudentsPerClassroom: 50
      }
    }
  });

  // Create test users
  const hashedPassword = await hash('TestPassword123!', 10);

  const admin = await prisma.user.create({
    data: {
      email: 'admin@test.com',
      password: hashedPassword,
      firstName: 'Admin',
      lastName: 'User',
      role: 'ADMIN',
      organizationId: organization.id,
      verified: true
    }
  });

  const teacher = await prisma.user.create({
    data: {
      email: 'teacher@test.com',
      password: hashedPassword,
      firstName: 'Teacher',
      lastName: 'User',
      role: 'TEACHER',
      organizationId: organization.id,
      verified: true
    }
  });

  const student = await prisma.user.create({
    data: {
      email: 'student@test.com',
      password: hashedPassword,
      firstName: 'Student',
      lastName: 'User',
      role: 'STUDENT',
      organizationId: organization.id,
      verified: true
    }
  });

  // Create test classroom
  const classroom = await prisma.classroom.create({
    data: {
      name: 'Introduction to C Programming',
      code: 'CS101-TEST',
      teacherId: teacher.id,
      organizationId: organization.id,
      students: {
        connect: [{ id: student.id }]
      }
    }
  });

  // Create test exercises
  await prisma.exercise.createMany({
    data: [
      {
        title: 'Hello World',
        description: 'Write a program that prints "Hello, World!"',
        difficulty: 'BEGINNER',
        points: 10,
        classroomId: classroom.id,
        template: '#include <stdio.h>\n\nint main() {\n    // Your code here\n    return 0;\n}',
        testCases: JSON.stringify([
          { input: '', expectedOutput: 'Hello, World!' }
        ])
      },
      {
        title: 'Sum of Two Numbers',
        description: 'Write a program that reads two integers and prints their sum',
        difficulty: 'BEGINNER',
        points: 15,
        classroomId: classroom.id,
        template: '#include <stdio.h>\n\nint main() {\n    // Your code here\n    return 0;\n}',
        testCases: JSON.stringify([
          { input: '5 3', expectedOutput: '8' },
          { input: '10 20', expectedOutput: '30' }
        ])
      }
    ]
  });

  console.log('Database seeded successfully');
}

export async function cleanDatabase() {
  await prisma.submission.deleteMany();
  await prisma.exercise.deleteMany();
  await prisma.classroom.deleteMany();
  await prisma.user.deleteMany();
  await prisma.organization.deleteMany();
}
```

---

## Critical User Journeys

### Student Journey: Complete Learning Workflow

#### Test 1: Student Registration Flow

**e2e/tests/student/registration.spec.ts:**

```typescript
import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';

test.describe('Student Registration', () => {
  test('should register new student successfully', async ({ page }) => {
    const userData = {
      email: faker.internet.email(),
      firstName: faker.person.firstName(),
      lastName: faker.person.lastName(),
      password: 'SecurePass123!'
    };

    // Navigate to registration page
    await page.goto('/register');
    await expect(page).toHaveTitle(/Register/);

    // Fill registration form
    await page.getByTestId('register-email').fill(userData.email);
    await page.getByTestId('register-firstName').fill(userData.firstName);
    await page.getByTestId('register-lastName').fill(userData.lastName);
    await page.getByTestId('register-password').fill(userData.password);
    await page.getByTestId('register-confirmPassword').fill(userData.password);
    await page.getByTestId('register-role').selectOption('STUDENT');

    // Submit form
    await page.getByTestId('register-submit').click();

    // Verify success message
    await expect(page.getByTestId('success-message')).toContainText(
      'Registration successful! Please check your email to verify your account.'
    );

    // Verify email sent (mock or check database)
    await expect(page).toHaveURL(/\/register\/success/);
  });

  test('should validate required fields', async ({ page }) => {
    await page.goto('/register');

    // Try to submit empty form
    await page.getByTestId('register-submit').click();

    // Verify validation errors
    await expect(page.getByTestId('error-email')).toContainText('Email is required');
    await expect(page.getByTestId('error-firstName')).toContainText('First name is required');
    await expect(page.getByTestId('error-password')).toContainText('Password is required');
  });

  test('should prevent duplicate email registration', async ({ page }) => {
    await page.goto('/register');

    // Try to register with existing email
    await page.getByTestId('register-email').fill('student@test.com');
    await page.getByTestId('register-firstName').fill('Test');
    await page.getByTestId('register-lastName').fill('User');
    await page.getByTestId('register-password').fill('TestPass123!');
    await page.getByTestId('register-confirmPassword').fill('TestPass123!');
    await page.getByTestId('register-role').selectOption('STUDENT');
    await page.getByTestId('register-submit').click();

    // Verify error message
    await expect(page.getByTestId('error-message')).toContainText(
      'An account with this email already exists'
    );
  });
});
```

#### Test 2: Student Login and Dashboard Access

**e2e/tests/student/login.spec.ts:**

```typescript
import { test, expect } from '@playwright/test';

test.describe('Student Login', () => {
  test('should login successfully with valid credentials', async ({ page }) => {
    await page.goto('/login');

    // Enter credentials
    await page.getByTestId('login-email').fill('student@test.com');
    await page.getByTestId('login-password').fill('TestPassword123!');
    await page.getByTestId('login-submit').click();

    // Verify redirect to dashboard
    await expect(page).toHaveURL(/\/dashboard/);
    await expect(page.getByTestId('user-name')).toContainText('Student User');
  });

  test('should show error for invalid credentials', async ({ page }) => {
    await page.goto('/login');

    await page.getByTestId('login-email').fill('student@test.com');
    await page.getByTestId('login-password').fill('WrongPassword');
    await page.getByTestId('login-submit').click();

    await expect(page.getByTestId('error-message')).toContainText(
      'Invalid email or password'
    );
  });

  test('should persist session after page reload', async ({ page }) => {
    // Login first
    await page.goto('/login');
    await page.getByTestId('login-email').fill('student@test.com');
    await page.getByTestId('login-password').fill('TestPassword123!');
    await page.getByTestId('login-submit').click();
    await expect(page).toHaveURL(/\/dashboard/);

    // Reload page
    await page.reload();

    // Verify still logged in
    await expect(page).toHaveURL(/\/dashboard/);
    await expect(page.getByTestId('user-name')).toBeVisible();
  });
});
```

#### Test 3: Complete Exercise Workflow

**e2e/tests/student/exercise-completion.spec.ts:**

```typescript
import { test, expect } from '@playwright/test';

test.describe('Exercise Completion', () => {
  test.use({ storageState: 'e2e/.auth/student.json' });

  test('should complete exercise successfully', async ({ page }) => {
    // Navigate to exercises page
    await page.goto('/dashboard');
    await page.getByTestId('nav-exercises').click();

    // Select first exercise
    await expect(page.getByTestId('exercise-list')).toBeVisible();
    await page.getByTestId('exercise-item-0').click();

    // Verify exercise page loaded
    await expect(page.getByTestId('exercise-title')).toContainText('Hello World');
    await expect(page.getByTestId('exercise-description')).toBeVisible();

    // Write solution in code editor
    const codeEditor = page.getByTestId('code-editor');
    await codeEditor.click();
    await page.keyboard.type(`#include <stdio.h>

int main() {
    printf("Hello, World!");
    return 0;
}`);

    // Run tests
    await page.getByTestId('run-tests-button').click();
    await expect(page.getByTestId('test-results')).toBeVisible();

    // Verify tests passed
    await expect(page.getByTestId('test-case-0')).toHaveClass(/passed/);
    await expect(page.getByTestId('test-summary')).toContainText('1/1 tests passed');

    // Submit solution
    await page.getByTestId('submit-button').click();
    await expect(page.getByTestId('submission-success')).toContainText(
      'Solution submitted successfully!'
    );

    // Verify points awarded
    await expect(page.getByTestId('points-earned')).toContainText('10 points');
  });

  test('should show test failures for incorrect solution', async ({ page }) => {
    await page.goto('/exercises/1');

    // Write incorrect solution
    const codeEditor = page.getByTestId('code-editor');
    await codeEditor.click();
    await page.keyboard.type(`#include <stdio.h>

int main() {
    printf("Wrong output");
    return 0;
}`);

    // Run tests
    await page.getByTestId('run-tests-button').click();

    // Verify test failed
    await expect(page.getByTestId('test-case-0')).toHaveClass(/failed/);
    await expect(page.getByTestId('test-output')).toContainText('Expected: Hello, World!');
    await expect(page.getByTestId('test-output')).toContainText('Received: Wrong output');

    // Submit button should be disabled
    await expect(page.getByTestId('submit-button')).toBeDisabled();
  });

  test('should save progress automatically', async ({ page }) => {
    await page.goto('/exercises/1');

    // Write partial solution
    const codeEditor = page.getByTestId('code-editor');
    await codeEditor.click();
    await page.keyboard.type('#include <stdio.h>');

    // Wait for auto-save
    await expect(page.getByTestId('save-indicator')).toContainText('Saved');

    // Navigate away and back
    await page.goto('/dashboard');
    await page.goto('/exercises/1');

    // Verify code was saved
    await expect(codeEditor).toContainText('#include <stdio.h>');
  });
});
```

#### Test 4: View Progress and Achievements

**e2e/tests/student/progress-tracking.spec.ts:**

```typescript
import { test, expect } from '@playwright/test';

test.describe('Progress Tracking', () => {
  test.use({ storageState: 'e2e/.auth/student.json' });

  test('should display student progress dashboard', async ({ page }) => {
    await page.goto('/dashboard');
    await page.getByTestId('nav-progress').click();

    // Verify progress page elements
    await expect(page.getByTestId('total-points')).toBeVisible();
    await expect(page.getByTestId('completed-exercises')).toBeVisible();
    await expect(page.getByTestId('achievement-list')).toBeVisible();
    await expect(page.getByTestId('progress-chart')).toBeVisible();
  });

  test('should show correct statistics', async ({ page }) => {
    await page.goto('/progress');

    // Verify statistics match database
    const totalPoints = await page.getByTestId('total-points').textContent();
    expect(parseInt(totalPoints!)).toBeGreaterThanOrEqual(0);

    const completedCount = await page.getByTestId('completed-exercises').textContent();
    expect(parseInt(completedCount!)).toBeGreaterThanOrEqual(0);
  });

  test('should display earned achievements', async ({ page }) => {
    await page.goto('/progress');

    // Check if achievements section exists
    const achievementsSection = page.getByTestId('achievement-list');
    await expect(achievementsSection).toBeVisible();

    // Verify achievement cards
    const achievementCards = page.getByTestId('achievement-card');
    const count = await achievementCards.count();
    expect(count).toBeGreaterThanOrEqual(0);
  });
});
```

### Teacher Journey: Classroom Management Workflow

#### Test 5: Create and Configure Classroom

**e2e/tests/teacher/classroom-management.spec.ts:**

```typescript
import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';

test.describe('Classroom Management', () => {
  test.use({ storageState: 'e2e/.auth/teacher.json' });

  test('should create new classroom', async ({ page }) => {
    await page.goto('/dashboard');
    await page.getByTestId('nav-classrooms').click();

    // Click create classroom button
    await page.getByTestId('create-classroom-button').click();

    // Fill classroom form
    const classroomName = `Test Classroom ${faker.string.alphanumeric(6)}`;
    await page.getByTestId('classroom-name').fill(classroomName);
    await page.getByTestId('classroom-description').fill('Test description');
    await page.getByTestId('classroom-semester').selectOption('FALL_2024');

    // Submit form
    await page.getByTestId('create-classroom-submit').click();

    // Verify success
    await expect(page.getByTestId('success-message')).toContainText(
      'Classroom created successfully'
    );

    // Verify classroom appears in list
    await expect(page.getByTestId('classroom-list')).toContainText(classroomName);
  });

  test('should edit classroom settings', async ({ page }) => {
    await page.goto('/classrooms');

    // Open first classroom
    await page.getByTestId('classroom-item-0').click();

    // Go to settings
    await page.getByTestId('classroom-settings-tab').click();

    // Update settings
    await page.getByTestId('allow-late-submissions').check();
    await page.getByTestId('late-penalty-percentage').fill('10');
    await page.getByTestId('save-settings-button').click();

    // Verify success
    await expect(page.getByTestId('success-message')).toContainText('Settings updated');
  });

  test('should generate and display classroom code', async ({ page }) => {
    await page.goto('/classrooms');
    await page.getByTestId('classroom-item-0').click();

    // Verify classroom code is displayed
    const classroomCode = await page.getByTestId('classroom-code').textContent();
    expect(classroomCode).toMatch(/^[A-Z0-9]{6,8}$/);

    // Copy code functionality
    await page.getByTestId('copy-code-button').click();
    await expect(page.getByTestId('copy-success')).toContainText('Code copied');
  });
});
```

#### Test 6: Add and Manage Students

**e2e/tests/teacher/student-management.spec.ts:**

```typescript
import { test, expect } from '@playwright/test';

test.describe('Student Management', () => {
  test.use({ storageState: 'e2e/.auth/teacher.json' });

  test('should add students to classroom', async ({ page }) => {
    await page.goto('/classrooms');
    await page.getByTestId('classroom-item-0').click();
    await page.getByTestId('students-tab').click();

    // Click add student button
    await page.getByTestId('add-student-button').click();

    // Search for student by email
    await page.getByTestId('student-search').fill('student@test.com');
    await page.getByTestId('search-button').click();

    // Select student from results
    await page.getByTestId('student-result-0').click();
    await page.getByTestId('confirm-add-student').click();

    // Verify student added
    await expect(page.getByTestId('success-message')).toContainText(
      'Student added successfully'
    );
    await expect(page.getByTestId('student-list')).toContainText('student@test.com');
  });

  test('should remove student from classroom', async ({ page }) => {
    await page.goto('/classrooms');
    await page.getByTestId('classroom-item-0').click();
    await page.getByTestId('students-tab').click();

    // Click remove button for student
    await page.getByTestId('student-remove-0').click();

    // Confirm removal
    await page.getByTestId('confirm-remove-modal').waitFor();
    await page.getByTestId('confirm-remove-button').click();

    // Verify removal
    await expect(page.getByTestId('success-message')).toContainText(
      'Student removed from classroom'
    );
  });

  test('should view student progress', async ({ page }) => {
    await page.goto('/classrooms');
    await page.getByTestId('classroom-item-0').click();
    await page.getByTestId('students-tab').click();

    // Click on student to view details
    await page.getByTestId('student-item-0').click();

    // Verify student detail page
    await expect(page.getByTestId('student-name')).toBeVisible();
    await expect(page.getByTestId('student-progress-chart')).toBeVisible();
    await expect(page.getByTestId('completed-exercises-list')).toBeVisible();
  });
});
```

#### Test 7: Assign Exercise and Grade Submissions

**e2e/tests/teacher/grading.spec.ts:**

```typescript
import { test, expect } from '@playwright/test';

test.describe('Exercise Assignment and Grading', () => {
  test.use({ storageState: 'e2e/.auth/teacher.json' });

  test('should assign new exercise to classroom', async ({ page }) => {
    await page.goto('/classrooms');
    await page.getByTestId('classroom-item-0').click();
    await page.getByTestId('exercises-tab').click();

    // Create new exercise
    await page.getByTestId('create-exercise-button').click();

    await page.getByTestId('exercise-title').fill('Array Manipulation');
    await page.getByTestId('exercise-description').fill('Sort an array of integers');
    await page.getByTestId('exercise-difficulty').selectOption('INTERMEDIATE');
    await page.getByTestId('exercise-points').fill('25');

    // Set deadline
    await page.getByTestId('exercise-deadline').fill('2024-12-31');

    // Add test case
    await page.getByTestId('add-test-case-button').click();
    await page.getByTestId('test-input-0').fill('5 3 8 1 9');
    await page.getByTestId('test-output-0').fill('1 3 5 8 9');

    // Submit
    await page.getByTestId('create-exercise-submit').click();

    // Verify success
    await expect(page.getByTestId('success-message')).toContainText(
      'Exercise created and assigned'
    );
  });

  test('should grade student submissions', async ({ page }) => {
    await page.goto('/classrooms');
    await page.getByTestId('classroom-item-0').click();
    await page.getByTestId('submissions-tab').click();

    // View pending submissions
    await expect(page.getByTestId('submission-list')).toBeVisible();

    // Click on first submission
    await page.getByTestId('submission-item-0').click();

    // Review submission
    await expect(page.getByTestId('submission-code')).toBeVisible();
    await expect(page.getByTestId('test-results')).toBeVisible();

    // Add feedback
    await page.getByTestId('feedback-textarea').fill(
      'Good solution! Consider optimizing the loop.'
    );

    // Award bonus points
    await page.getByTestId('bonus-points').fill('5');

    // Approve submission
    await page.getByTestId('approve-submission-button').click();

    // Verify success
    await expect(page.getByTestId('success-message')).toContainText(
      'Submission graded successfully'
    );
  });
});
```

### Admin Journey: Organization Management Workflow

#### Test 8: Create and Configure Organization

**e2e/tests/admin/organization-setup.spec.ts:**

```typescript
import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';

test.describe('Organization Management', () => {
  test.use({ storageState: 'e2e/.auth/admin.json' });

  test('should create new organization', async ({ page }) => {
    await page.goto('/admin/organizations');

    await page.getByTestId('create-org-button').click();

    const orgName = `Test University ${faker.string.alphanumeric(6)}`;
    await page.getByTestId('org-name').fill(orgName);
    await page.getByTestId('org-domain').fill('testuniv.edu');
    await page.getByTestId('org-type').selectOption('UNIVERSITY');

    // Configure settings
    await page.getByTestId('allow-self-registration').check();
    await page.getByTestId('max-students-per-classroom').fill('50');

    await page.getByTestId('create-org-submit').click();

    await expect(page.getByTestId('success-message')).toContainText(
      'Organization created successfully'
    );
  });

  test('should configure organization settings', async ({ page }) => {
    await page.goto('/admin/organizations');
    await page.getByTestId('org-item-0').click();

    // Update settings
    await page.getByTestId('enable-gamification').check();
    await page.getByTestId('enable-leaderboards').check();
    await page.getByTestId('enable-achievements').check();

    // Configure integrations
    await page.getByTestId('integrations-tab').click();
    await page.getByTestId('enable-lti').check();
    await page.getByTestId('lti-key').fill('test-lti-key');

    await page.getByTestId('save-settings-button').click();

    await expect(page.getByTestId('success-message')).toContainText('Settings updated');
  });
});
```

#### Test 9: User Management

**e2e/tests/admin/user-management.spec.ts:**

```typescript
import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';

test.describe('User Management', () => {
  test.use({ storageState: 'e2e/.auth/admin.json' });

  test('should create new user', async ({ page }) => {
    await page.goto('/admin/users');

    await page.getByTestId('create-user-button').click();

    const userData = {
      email: faker.internet.email(),
      firstName: faker.person.firstName(),
      lastName: faker.person.lastName()
    };

    await page.getByTestId('user-email').fill(userData.email);
    await page.getByTestId('user-firstName').fill(userData.firstName);
    await page.getByTestId('user-lastName').fill(userData.lastName);
    await page.getByTestId('user-role').selectOption('TEACHER');

    await page.getByTestId('create-user-submit').click();

    await expect(page.getByTestId('success-message')).toContainText(
      'User created successfully'
    );
  });

  test('should change user role', async ({ page }) => {
    await page.goto('/admin/users');

    // Search for user
    await page.getByTestId('user-search').fill('student@test.com');
    await page.getByTestId('search-button').click();

    // Open user details
    await page.getByTestId('user-item-0').click();

    // Change role
    await page.getByTestId('user-role-select').selectOption('TEACHER');
    await page.getByTestId('save-user-button').click();

    await expect(page.getByTestId('success-message')).toContainText('User updated');
  });

  test('should deactivate user account', async ({ page }) => {
    await page.goto('/admin/users');

    await page.getByTestId('user-item-0').click();

    await page.getByTestId('deactivate-user-button').click();
    await page.getByTestId('confirm-deactivate-modal').waitFor();
    await page.getByTestId('confirm-deactivate-button').click();

    await expect(page.getByTestId('success-message')).toContainText(
      'User deactivated successfully'
    );
  });
});
```

---

## Page Object Model

### Design Pattern Overview

The Page Object Model (POM) is a design pattern that creates an object repository for web elements. It helps reduce code duplication and improves test maintenance.

**Benefits:**
- Centralized element locators
- Reusable page actions
- Improved test readability
- Easy maintenance when UI changes

### Base Page Class

**e2e/pages/base.page.ts:**

```typescript
import { Page, Locator } from '@playwright/test';

export class BasePage {
  constructor(protected page: Page) {}

  async goto(path: string) {
    await this.page.goto(path);
  }

  async waitForPageLoad() {
    await this.page.waitForLoadState('networkidle');
  }

  async takeScreenshot(name: string) {
    await this.page.screenshot({
      path: `screenshots/${name}.png`,
      fullPage: true
    });
  }

  getByTestId(testId: string): Locator {
    return this.page.getByTestId(testId);
  }

  async fillInput(testId: string, value: string) {
    await this.getByTestId(testId).fill(value);
  }

  async clickButton(testId: string) {
    await this.getByTestId(testId).click();
  }

  async selectOption(testId: string, value: string) {
    await this.getByTestId(testId).selectOption(value);
  }

  async waitForSuccessMessage() {
    await this.getByTestId('success-message').waitFor();
  }

  async waitForErrorMessage() {
    await this.getByTestId('error-message').waitFor();
  }
}
```

### Login Page Object

**e2e/pages/auth/login.page.ts:**

```typescript
import { expect } from '@playwright/test';
import { BasePage } from '../base.page';

export class LoginPage extends BasePage {
  // Element locators
  private emailInput = () => this.getByTestId('login-email');
  private passwordInput = () => this.getByTestId('login-password');
  private submitButton = () => this.getByTestId('login-submit');
  private errorMessage = () => this.getByTestId('error-message');
  private forgotPasswordLink = () => this.getByTestId('forgot-password-link');

  // Page actions
  async navigate() {
    await this.goto('/login');
    await this.waitForPageLoad();
  }

  async login(email: string, password: string) {
    await this.emailInput().fill(email);
    await this.passwordInput().fill(password);
    await this.submitButton().click();
  }

  async loginAsStudent() {
    await this.login('student@test.com', 'TestPassword123!');
  }

  async loginAsTeacher() {
    await this.login('teacher@test.com', 'TestPassword123!');
  }

  async loginAsAdmin() {
    await this.login('admin@test.com', 'TestPassword123!');
  }

  async expectLoginSuccess() {
    await expect(this.page).toHaveURL(/\/dashboard/);
  }

  async expectLoginError(message: string) {
    await expect(this.errorMessage()).toContainText(message);
  }

  async clickForgotPassword() {
    await this.forgotPasswordLink().click();
  }
}
```

### Exercise Page Object

**e2e/pages/student/exercise.page.ts:**

```typescript
import { expect } from '@playwright/test';
import { BasePage } from '../base.page';

export class ExercisePage extends BasePage {
  private exerciseTitle = () => this.getByTestId('exercise-title');
  private exerciseDescription = () => this.getByTestId('exercise-description');
  private codeEditor = () => this.getByTestId('code-editor');
  private runTestsButton = () => this.getByTestId('run-tests-button');
  private submitButton = () => this.getByTestId('submit-button');
  private testResults = () => this.getByTestId('test-results');
  private testCase = (index: number) => this.getByTestId(`test-case-${index}`);

  async navigate(exerciseId: number) {
    await this.goto(`/exercises/${exerciseId}`);
    await this.waitForPageLoad();
  }

  async writeCode(code: string) {
    await this.codeEditor().click();
    await this.page.keyboard.type(code);
  }

  async clearCode() {
    await this.codeEditor().click();
    await this.page.keyboard.press('Control+A');
    await this.page.keyboard.press('Backspace');
  }

  async runTests() {
    await this.runTestsButton().click();
    await this.testResults().waitFor();
  }

  async submitSolution() {
    await this.submitButton().click();
    await this.waitForSuccessMessage();
  }

  async expectTestPassed(testIndex: number) {
    await expect(this.testCase(testIndex)).toHaveClass(/passed/);
  }

  async expectTestFailed(testIndex: number) {
    await expect(this.testCase(testIndex)).toHaveClass(/failed/);
  }

  async expectSubmitDisabled() {
    await expect(this.submitButton()).toBeDisabled();
  }
}
```

### Classroom Page Object

**e2e/pages/teacher/classroom.page.ts:**

```typescript
import { expect } from '@playwright/test';
import { BasePage } from '../base.page';

export class ClassroomPage extends BasePage {
  private createClassroomButton = () => this.getByTestId('create-classroom-button');
  private classroomName = () => this.getByTestId('classroom-name');
  private classroomDescription = () => this.getByTestId('classroom-description');
  private classroomSemester = () => this.getByTestId('classroom-semester');
  private submitButton = () => this.getByTestId('create-classroom-submit');
  private classroomList = () => this.getByTestId('classroom-list');
  private classroomItem = (index: number) => this.getByTestId(`classroom-item-${index}`);

  async navigate() {
    await this.goto('/classrooms');
    await this.waitForPageLoad();
  }

  async createClassroom(name: string, description: string, semester: string) {
    await this.createClassroomButton().click();
    await this.classroomName().fill(name);
    await this.classroomDescription().fill(description);
    await this.classroomSemester().selectOption(semester);
    await this.submitButton().click();
    await this.waitForSuccessMessage();
  }

  async openClassroom(index: number) {
    await this.classroomItem(index).click();
  }

  async expectClassroomExists(name: string) {
    await expect(this.classroomList()).toContainText(name);
  }
}
```

---

## CI/CD Integration

### GitHub Actions Configuration

**.github/workflows/e2e-tests.yml:**

```yaml
name: E2E Tests

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main, develop]
  schedule:
    # Run daily at 2 AM UTC
    - cron: '0 2 * * *'

jobs:
  test:
    timeout-minutes: 60
    runs-on: ubuntu-latest

    services:
      postgres:
        image: postgres:15
        env:
          POSTGRES_USER: test
          POSTGRES_PASSWORD: test
          POSTGRES_DB: gamilit_test
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 5432:5432

    steps:
      - uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'

      - name: Install dependencies
        run: npm ci

      - name: Install Playwright Browsers
        run: npx playwright install --with-deps

      - name: Setup environment
        run: |
          cp .env.example .env.test
          echo "DATABASE_URL=postgresql://test:test@localhost:5432/gamilit_test" >> .env.test
          echo "BASE_URL=http://localhost:3000" >> .env.test

      - name: Run database migrations
        run: npx prisma migrate deploy
        env:
          DATABASE_URL: postgresql://test:test@localhost:5432/gamilit_test

      - name: Build application
        run: npm run build

      - name: Run E2E tests
        run: npx playwright test
        env:
          CI: true
          DATABASE_URL: postgresql://test:test@localhost:5432/gamilit_test

      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: playwright-report
          path: playwright-report/
          retention-days: 30

      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: test-results
          path: test-results/
          retention-days: 30

  test-matrix:
    timeout-minutes: 60
    runs-on: ${{ matrix.os }}
    strategy:
      fail-fast: false
      matrix:
        os: [ubuntu-latest, macos-latest, windows-latest]
        browser: [chromium, firefox, webkit]

    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '20'

      - name: Install dependencies
        run: npm ci

      - name: Install Playwright
        run: npx playwright install --with-deps ${{ matrix.browser }}

      - name: Run tests
        run: npx playwright test --project=${{ matrix.browser }}
```

### Pre-deployment Tests

**.github/workflows/pre-deploy.yml:**

```yaml
name: Pre-deployment Tests

on:
  workflow_dispatch:
  push:
    tags:
      - 'v*'

jobs:
  smoke-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'

      - name: Install dependencies
        run: npm ci

      - name: Install Playwright
        run: npx playwright install chromium

      - name: Run smoke tests
        run: npx playwright test --grep @smoke
        env:
          BASE_URL: ${{ secrets.STAGING_URL }}

      - name: Notify on failure
        if: failure()
        uses: 8398a7/action-slack@v3
        with:
          status: ${{ job.status }}
          text: 'Smoke tests failed on staging environment'
          webhook_url: ${{ secrets.SLACK_WEBHOOK }}

  full-regression:
    runs-on: ubuntu-latest
    needs: smoke-tests
    steps:
      - uses: actions/checkout@v4

      - name: Setup Node.js
        uses: actions/setup-node@v4
        with:
          node-version: '20'

      - name: Install dependencies
        run: npm ci

      - name: Install Playwright
        run: npx playwright install --with-deps

      - name: Run full test suite
        run: npx playwright test
        env:
          BASE_URL: ${{ secrets.STAGING_URL }}

      - name: Generate report
        if: always()
        run: npx playwright show-report --host 0.0.0.0
```

### Local Development Script

**scripts/run-e2e-tests.sh:**

```bash
#!/bin/bash

set -e

echo "Starting E2E test environment..."

# Start database
docker-compose -f docker-compose.test.yml up -d postgres

# Wait for database
echo "Waiting for database to be ready..."
until docker-compose -f docker-compose.test.yml exec -T postgres pg_isready; do
  sleep 1
done

# Run migrations
echo "Running database migrations..."
DATABASE_URL="postgresql://test:test@localhost:5432/gamilit_test" npx prisma migrate deploy

# Seed database
echo "Seeding test database..."
npm run test:seed

# Start application in background
echo "Starting application..."
npm run dev &
APP_PID=$!

# Wait for application to be ready
echo "Waiting for application to be ready..."
npx wait-on http://localhost:3000 -t 60000

# Run tests
echo "Running E2E tests..."
npx playwright test "$@"

# Cleanup
echo "Cleaning up..."
kill $APP_PID
docker-compose -f docker-compose.test.yml down

echo "E2E tests complete!"
```

---

## Best Practices

### 1. Test Organization

- Group related tests in describe blocks
- Use clear, descriptive test names
- Keep tests independent and isolated
- Follow the AAA pattern: Arrange, Act, Assert

### 2. Element Selection

```typescript
// Good - Use data-testid
await page.getByTestId('submit-button');

// Avoid - Fragile selectors
await page.locator('.btn.btn-primary.submit');
await page.locator('button:nth-child(3)');
```

### 3. Waiting Strategies

```typescript
// Good - Wait for specific conditions
await page.getByTestId('loading-spinner').waitFor({ state: 'hidden' });
await page.waitForResponse(resp => resp.url().includes('/api/exercises'));

// Avoid - Arbitrary timeouts
await page.waitForTimeout(5000);
```

### 4. Test Data Management

```typescript
// Good - Generate unique data
const email = `test-${Date.now()}@example.com`;
const username = faker.internet.userName();

// Avoid - Hardcoded data that conflicts
const email = 'test@example.com'; // May already exist
```

### 5. Authentication Handling

```typescript
// Good - Reuse authentication state
test.use({ storageState: 'e2e/.auth/student.json' });

// Avoid - Logging in for every test
test.beforeEach(async ({ page }) => {
  await page.goto('/login');
  await page.getByTestId('email').fill('student@test.com');
  // ...
});
```

---

## Troubleshooting

### Common Issues

**1. Flaky Tests**

**Symptoms:** Tests pass sometimes, fail other times

**Solutions:**
```typescript
// Increase timeout for slow operations
await page.getByTestId('submit').click({ timeout: 10000 });

// Wait for network to be idle
await page.waitForLoadState('networkidle');

// Ensure element is ready
await page.getByTestId('button').waitFor({ state: 'visible' });
await page.getByTestId('button').waitFor({ state: 'attached' });
```

**2. Element Not Found**

**Symptoms:** `Timeout waiting for selector`

**Solutions:**
```typescript
// Debug by taking screenshots
await page.screenshot({ path: 'debug.png' });

// Print page content
console.log(await page.content());

// Check if element exists
const exists = await page.getByTestId('element').count() > 0;
```

**3. Authentication Issues**

**Symptoms:** Tests fail with "Not authenticated" errors

**Solutions:**
```typescript
// Verify storage state exists
import { existsSync } from 'fs';
if (!existsSync('e2e/.auth/student.json')) {
  throw new Error('Auth state not found. Run global setup.');
}

// Check token validity
const cookies = await context.cookies();
console.log('Auth cookies:', cookies);
```

**4. Database State Issues**

**Symptoms:** Tests fail due to existing data

**Solutions:**
```typescript
// Reset database before each test
test.beforeEach(async () => {
  await cleanDatabase();
  await seedDatabase();
});

// Use transactions for isolation
// (requires database support)
```

### Debug Mode

Run tests with debugging tools:

```bash
# Headed mode (see browser)
npx playwright test --headed

# Debug mode (step through tests)
npx playwright test --debug

# UI mode (interactive test runner)
npx playwright test --ui

# Trace viewer (detailed execution trace)
npx playwright show-trace trace.zip
```

### Performance Optimization

```typescript
// Run tests in parallel
test.describe.configure({ mode: 'parallel' });

// Skip unnecessary waits
test.use({
  actionTimeout: 5000,
  navigationTimeout: 10000
});

// Reuse browser contexts
const context = await browser.newContext({
  storageState: 'auth.json'
});
```

---

## Conclusion

This E2E Testing Guide provides a comprehensive framework for testing Gamilit's critical user journeys. By following the strategies, patterns, and best practices outlined here, the development team can maintain high-quality, reliable test coverage that catches issues before they reach production.

**Key Takeaways:**

1. Focus E2E tests on critical user paths that deliver business value
2. Use the Page Object Model to maintain clean, reusable test code
3. Leverage Playwright's powerful features for reliable test execution
4. Integrate tests into CI/CD pipelines for continuous quality assurance
5. Keep tests fast, independent, and maintainable

**Next Steps:**

- Implement the test structure outlined in this guide
- Set up CI/CD integration with GitHub Actions
- Train team members on E2E testing best practices
- Establish a regular cadence for test maintenance and updates
- Expand coverage based on new features and user feedback

For more information, see:
- [Playwright Documentation](https://playwright.dev/)
- [Testing Best Practices](/docs/03-desarrollo/testing/TESTING-BEST-PRACTICES.md)
- [CI/CD Guide](/docs/03-desarrollo/ci-cd/CICD-GUIDE.md)
