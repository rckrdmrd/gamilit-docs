# EPIC-001: Features and User Stories

**Epic:** Foundation and Architecture
**Total Stories:** 6
**Total Story Points:** 125 SP
**Status:** Ready for Sprint 1
**Last Updated:** 2025-10-28

---

## Overview

This document provides a comprehensive list of all user stories (features) included in EPIC-001: Foundation and Architecture. Each story represents a discrete unit of work that delivers value toward establishing the technical foundation for the Gamilit Platform.

---

## Feature Summary

| Story ID | Title | SP | Priority | Sprint | Status | Dependencies |
|----------|-------|----|----|--------|--------|--------------|
| US-001-01 | PostgreSQL Architecture | 13 | CRITICAL | 1 | Todo | None |
| US-001-02 | React + Vite Project | 13 | CRITICAL | 1 | Todo | None |
| US-001-03 | Node.js Backend API | 21 | CRITICAL | 1 | Todo | US-001-01 (partial) |
| US-001-04 | Database Configuration | 13 | HIGH | 1 | Todo | US-001-01, US-001-03 |
| US-001-05 | Development Environment | 13 | HIGH | 2 | Todo | US-001-01, US-001-02, US-001-03 |
| US-001-06 | CI/CD Pipeline | 16 | HIGH | 2 | Todo | US-001-02, US-001-03, US-001-05 |

**Total:** 89 SP (executable stories) + 36 SP (documentation/integration) = 125 SP

---

## User Stories Detail

### US-001-01: PostgreSQL Architecture Setup

**Story ID:** US-001-01
**Title:** PostgreSQL Architecture Setup
**Story Points:** 13 SP
**Priority:** CRITICAL
**Sprint:** Sprint 1 (Days 1-2)
**Assignee:** Backend Developer
**Epic:** EP001 - Foundation and Architecture

#### User Story
```
As a platform developer,
I want a PostgreSQL database with a complete schema design,
So that I can store and retrieve all platform data with proper structure and security.
```

#### Description
Set up PostgreSQL 15+ database server with complete schema design including users, organizations, modules, lessons, and gamification tables. Implement row-level security (RLS) policies for multi-tenant architecture and create a migration system for schema version control.

#### Acceptance Criteria
- [ ] PostgreSQL 15+ installed and configured on development environment
- [ ] Database named "gamilit_platform" created
- [ ] Core tables created:
  - `users` (id, email, username, password_hash, role, created_at, updated_at)
  - `organizations` (id, name, slug, settings, created_at, updated_at)
  - `modules` (id, organization_id, name, description, status, created_at)
  - `lessons` (id, module_id, title, content, order, created_at)
  - `user_progress` (id, user_id, lesson_id, status, score, completed_at)
  - `gamification_points` (id, user_id, points, level, badges, updated_at)
- [ ] Row-level security (RLS) policies implemented for multi-tenancy
- [ ] Database indexes created for performance optimization
- [ ] Migration system configured (using Knex, TypeORM, or similar)
- [ ] Initial migration files created for all tables
- [ ] Seed data scripts created for development
- [ ] Database connection string documented in .env.example
- [ ] Backup and restore procedures documented

#### Technical Details
- **Database:** PostgreSQL 15+
- **Port:** 5432 (default)
- **Schema:** public (with RLS policies)
- **Migration Tool:** Knex.js or TypeORM migrations
- **Connection Pool:** Max 20 connections

#### Dependencies
- **Upstream:** None (foundational story)
- **Downstream:** US-001-03 (Backend API needs database)
- **Downstream:** US-001-04 (Database Configuration)
- **Downstream:** US-001-05 (Docker needs database)

#### Testing Requirements
- [ ] Database connection test
- [ ] Migration up/down test
- [ ] RLS policy test with different user roles
- [ ] Seed data test
- [ ] Performance test for indexed queries

#### Documentation Requirements
- [ ] Database schema diagram (ERD)
- [ ] Table descriptions and relationships
- [ ] RLS policy documentation
- [ ] Migration guide
- [ ] Seed data documentation

#### Estimated Hours: 16 hours
- Schema design: 4 hours
- Table creation and migrations: 4 hours
- RLS policies: 3 hours
- Seed data scripts: 2 hours
- Testing and documentation: 3 hours

---

### US-001-02: React + Vite Project Initialization

**Story ID:** US-001-02
**Title:** React + Vite Project Initialization
**Story Points:** 13 SP
**Priority:** CRITICAL
**Sprint:** Sprint 1 (Days 3-4)
**Assignee:** Frontend Developer
**Epic:** EP001 - Foundation and Architecture

#### User Story
```
As a frontend developer,
I want a modern React project with Vite build system,
So that I can develop the platform UI with fast build times and modern tooling.
```

#### Description
Initialize a React 18+ project using Vite as the build tool, configure TypeScript for type safety, set up routing with React Router, establish state management foundation, and create a base component structure following best practices.

#### Acceptance Criteria
- [ ] React 18+ project created using Vite
- [ ] TypeScript configured with strict mode
- [ ] Project structure organized:
  - `/src/components` - Reusable UI components
  - `/src/pages` - Page-level components
  - `/src/hooks` - Custom React hooks
  - `/src/utils` - Utility functions
  - `/src/services` - API service layer
  - `/src/styles` - Global styles
  - `/src/types` - TypeScript type definitions
- [ ] React Router v6 configured for navigation
- [ ] State management setup (Context API or Redux Toolkit)
- [ ] ESLint and Prettier configured
- [ ] Base components created: Header, Footer, Layout, Button
- [ ] Development server running on port 5173
- [ ] Hot Module Replacement (HMR) working
- [ ] Environment variable management configured (.env.example)
- [ ] Build command producing optimized production bundle

#### Technical Details
- **Framework:** React 18+
- **Build Tool:** Vite 5+
- **Language:** TypeScript 5+
- **Routing:** React Router v6
- **State Management:** Context API (or Redux Toolkit)
- **Styling:** CSS Modules / Tailwind CSS (TBD)
- **Port:** 5173 (Vite default)

#### Dependencies
- **Upstream:** None (independent foundational story)
- **Downstream:** US-001-05 (Docker needs frontend)
- **Downstream:** US-001-06 (CI/CD needs frontend build)

#### Testing Requirements
- [ ] Development server starts successfully
- [ ] Hot reload works correctly
- [ ] Production build completes without errors
- [ ] TypeScript compilation passes
- [ ] ESLint passes with no errors
- [ ] Routing navigation works

#### Documentation Requirements
- [ ] Project structure documentation
- [ ] Component development guide
- [ ] Style guide
- [ ] State management patterns
- [ ] Build and deployment guide

#### Estimated Hours: 16 hours
- Project initialization: 2 hours
- TypeScript and linting setup: 2 hours
- Routing configuration: 2 hours
- State management setup: 3 hours
- Base components: 4 hours
- Testing and documentation: 3 hours

---

### US-001-03: Node.js Backend API Setup

**Story ID:** US-001-03
**Title:** Node.js Backend API Setup
**Story Points:** 21 SP
**Priority:** CRITICAL
**Sprint:** Sprint 1 (Days 2-5)
**Assignee:** Backend Developer
**Epic:** EP001 - Foundation and Architecture

#### User Story
```
As a backend developer,
I want a Node.js API server with Express framework,
So that I can build RESTful endpoints for the platform with proper structure and middleware.
```

#### Description
Create a Node.js 20+ backend application using Express.js framework. Configure API routing structure, implement middleware for logging, error handling, and CORS, establish database connection, create health check endpoints, and set up API documentation with Swagger/OpenAPI.

#### Acceptance Criteria
- [ ] Node.js 20+ project initialized with npm/yarn
- [ ] Express.js framework configured
- [ ] Project structure organized:
  - `/src/routes` - API route definitions
  - `/src/controllers` - Request handlers
  - `/src/services` - Business logic
  - `/src/models` - Database models
  - `/src/middleware` - Custom middleware
  - `/src/utils` - Utility functions
  - `/src/config` - Configuration files
- [ ] Middleware configured:
  - CORS middleware for frontend access
  - Morgan logger for request logging
  - Express JSON body parser
  - Error handling middleware
  - Request validation middleware
- [ ] Database connection established using PostgreSQL client/ORM
- [ ] API versioning strategy implemented (e.g., /api/v1)
- [ ] Health check endpoints:
  - `GET /health` - Basic health check
  - `GET /health/db` - Database connectivity check
- [ ] Swagger/OpenAPI documentation configured at `/api/docs`
- [ ] Environment variable management (.env.example)
- [ ] Server running on port 3000
- [ ] Graceful shutdown handling

#### Technical Details
- **Runtime:** Node.js 20+
- **Framework:** Express.js 4+
- **Database Client:** pg (node-postgres) or TypeORM
- **Port:** 3000
- **API Version:** v1
- **Documentation:** Swagger UI / OpenAPI 3.0

#### Dependencies
- **Upstream:** US-001-01 (needs database, partial dependency)
- **Downstream:** US-001-04 (Database Configuration)
- **Downstream:** US-001-05 (Docker needs backend)
- **Downstream:** US-001-06 (CI/CD needs backend)

#### Testing Requirements
- [ ] Server starts successfully
- [ ] Health check endpoints return 200 OK
- [ ] Database connection test passes
- [ ] CORS headers present in responses
- [ ] Error handling middleware catches errors
- [ ] API documentation accessible at /api/docs

#### Documentation Requirements
- [ ] API architecture documentation
- [ ] Middleware documentation
- [ ] Database connection guide
- [ ] Error handling guide
- [ ] API endpoint documentation (Swagger)

#### Estimated Hours: 24 hours
- Project initialization: 2 hours
- Express and middleware setup: 4 hours
- Database connection: 3 hours
- API routing structure: 4 hours
- Health check endpoints: 2 hours
- Error handling: 3 hours
- Swagger documentation: 3 hours
- Testing and documentation: 3 hours

---

### US-001-04: Database Connection Configuration

**Story ID:** US-001-04
**Title:** Database Connection Configuration
**Story Points:** 13 SP
**Priority:** HIGH
**Sprint:** Sprint 1 (Days 3-4)
**Assignee:** Backend Developer
**Epic:** EP001 - Foundation and Architecture

#### User Story
```
As a backend developer,
I want optimized database connection configuration,
So that the API can efficiently interact with the database with connection pooling and environment-based settings.
```

#### Description
Configure database connection pooling for optimal performance, set up environment-specific configuration, create seed data scripts for development and testing, implement connection health checks, and document backup/restore procedures.

#### Acceptance Criteria
- [ ] Connection pooling configured:
  - Min connections: 2
  - Max connections: 20
  - Idle timeout: 30 seconds
  - Connection timeout: 10 seconds
- [ ] Environment variables properly configured:
  - DATABASE_URL for connection string
  - DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASSWORD
  - DB_POOL_MIN, DB_POOL_MAX
- [ ] .env.example file created with all required variables
- [ ] Seed data scripts created:
  - `seeds/01_users.js` - Sample users
  - `seeds/02_organizations.js` - Sample organizations
  - `seeds/03_modules.js` - Sample modules and lessons
- [ ] Seed command: `npm run db:seed`
- [ ] Reset command: `npm run db:reset` (drop, migrate, seed)
- [ ] Connection health check function implemented
- [ ] Retry logic for failed connections
- [ ] Backup script created: `scripts/backup-db.sh`
- [ ] Restore script created: `scripts/restore-db.sh`
- [ ] Connection monitoring and logging

#### Technical Details
- **Connection Pool:** pg-pool or TypeORM connection options
- **Environment:** Development, Testing, Production configs
- **Seed Data:** Realistic sample data for testing
- **Backup Format:** SQL dump files

#### Dependencies
- **Upstream:** US-001-01 (needs database schema)
- **Upstream:** US-001-03 (needs backend API structure)
- **Downstream:** US-001-05 (Docker needs connection config)

#### Testing Requirements
- [ ] Connection pool limits enforced
- [ ] Environment variables loaded correctly
- [ ] Seed scripts execute without errors
- [ ] Reset script properly clears and reseeds
- [ ] Health check detects connection issues
- [ ] Backup/restore scripts work correctly

#### Documentation Requirements
- [ ] Connection configuration guide
- [ ] Environment variable documentation
- [ ] Seed data documentation
- [ ] Backup and restore procedures
- [ ] Troubleshooting connection issues

#### Estimated Hours: 16 hours
- Connection pooling setup: 3 hours
- Environment configuration: 2 hours
- Seed data scripts: 5 hours
- Health check and retry logic: 2 hours
- Backup/restore scripts: 2 hours
- Testing and documentation: 2 hours

---

### US-001-05: Development Environment with Docker

**Story ID:** US-001-05
**Title:** Development Environment with Docker
**Story Points:** 13 SP
**Priority:** HIGH
**Sprint:** Sprint 2 (Days 5-7)
**Assignee:** DevOps Engineer
**Epic:** EP001 - Foundation and Architecture

#### User Story
```
As a developer,
I want a Docker-based development environment,
So that I can quickly set up and run the entire platform locally with one command.
```

#### Description
Create a Docker Compose configuration that orchestrates database, backend, and frontend containers for local development. Configure volume management for data persistence, set up inter-container networking, and provide documentation for setup and troubleshooting.

#### Acceptance Criteria
- [ ] Docker Compose file created (`docker-compose.yml`)
- [ ] Services configured:
  - `database`: PostgreSQL 15 container
  - `backend`: Node.js API container
  - `frontend`: React + Vite dev server container
- [ ] Volume management:
  - Database data persisted in named volume
  - Backend source code mounted for hot reload
  - Frontend source code mounted for hot reload
- [ ] Network configuration:
  - All services on same Docker network
  - Database accessible only to backend
  - Frontend accessible on host port 5173
  - Backend accessible on host port 3000
- [ ] Environment variables:
  - `.env.example` file provided
  - Variables injected into containers
  - Secrets management documented
- [ ] Commands documented:
  - `docker-compose up -d` - Start all services
  - `docker-compose down` - Stop all services
  - `docker-compose logs -f [service]` - View logs
  - `docker-compose restart [service]` - Restart service
- [ ] Health checks configured for all services
- [ ] Setup documentation in `/docs/development-setup.md`
- [ ] Troubleshooting guide for common Docker issues

#### Technical Details
- **Docker Compose Version:** 3.8+
- **Database Image:** postgres:15-alpine
- **Backend:** Node:20-alpine with hot reload
- **Frontend:** Node:20-alpine with Vite dev server
- **Volumes:** Named volumes for persistence
- **Networks:** Bridge network for inter-service communication

#### Dependencies
- **Upstream:** US-001-01 (needs database)
- **Upstream:** US-001-02 (needs frontend)
- **Upstream:** US-001-03 (needs backend)
- **Downstream:** US-001-06 (CI/CD uses Docker)

#### Testing Requirements
- [ ] `docker-compose up` starts all services
- [ ] Database accessible from backend
- [ ] Frontend accessible at localhost:5173
- [ ] Backend accessible at localhost:3000
- [ ] Hot reload works for backend and frontend
- [ ] Data persists after restart
- [ ] Health checks pass for all services

#### Documentation Requirements
- [ ] Docker Compose architecture diagram
- [ ] Setup guide for Mac, Windows, Linux
- [ ] Environment variables documentation
- [ ] Volume management guide
- [ ] Troubleshooting common issues
- [ ] Performance optimization tips

#### Estimated Hours: 16 hours
- Docker Compose configuration: 4 hours
- Volume and network setup: 2 hours
- Environment variable management: 2 hours
- Health checks: 2 hours
- Testing on multiple OS: 3 hours
- Documentation: 3 hours

---

### US-001-06: CI/CD Pipeline Foundation

**Story ID:** US-001-06
**Title:** CI/CD Pipeline Foundation
**Story Points:** 16 SP
**Priority:** HIGH
**Sprint:** Sprint 2 (Days 6-9)
**Assignee:** DevOps Engineer
**Epic:** EP001 - Foundation and Architecture

#### User Story
```
As a developer,
I want automated CI/CD pipelines,
So that code is automatically tested, built, and deployed when I push changes.
```

#### Description
Implement GitHub Actions workflows for continuous integration and deployment. Configure automated testing on pull requests and pushes, set up code linting and formatting checks, automate Docker image building and publishing, and create deployment automation for development and staging environments.

#### Acceptance Criteria
- [ ] GitHub Actions workflows created:
  - `.github/workflows/ci.yml` - Continuous integration
  - `.github/workflows/deploy.yml` - Deployment
  - `.github/workflows/tests.yml` - Test suite
- [ ] CI workflow triggers:
  - On pull request to main branch
  - On push to main branch
  - On push to develop branch
- [ ] CI workflow steps:
  - Checkout code
  - Install dependencies (backend and frontend)
  - Run ESLint (backend and frontend)
  - Run Prettier format check
  - Run unit tests with coverage
  - Build backend (ensure no errors)
  - Build frontend (ensure no errors)
  - Run security audit (npm audit)
- [ ] Docker image building:
  - Build backend Docker image
  - Build frontend Docker image
  - Tag images with commit SHA
  - Push images to container registry (Docker Hub / GitHub Container Registry)
- [ ] Deployment workflow:
  - Deploy to dev environment on push to develop branch
  - Deploy to staging on push to main branch
  - Deployment status notifications
- [ ] Environment-specific configurations:
  - Dev environment variables
  - Staging environment variables
  - Secrets stored in GitHub Secrets
- [ ] Rollback procedures documented
- [ ] Build status badge in README
- [ ] Notification setup (Slack/email for failures)

#### Technical Details
- **CI/CD Platform:** GitHub Actions
- **Container Registry:** GitHub Container Registry (ghcr.io)
- **Deployment Target:** Cloud VM / Kubernetes (TBD)
- **Secrets Management:** GitHub Secrets
- **Notifications:** GitHub Actions notifications

#### Dependencies
- **Upstream:** US-001-02 (needs frontend build)
- **Upstream:** US-001-03 (needs backend build)
- **Upstream:** US-001-05 (needs Docker configuration)
- **Downstream:** None (final story in epic)

#### Testing Requirements
- [ ] CI workflow runs on PR creation
- [ ] All checks pass on sample PR
- [ ] Docker images build successfully
- [ ] Images pushed to registry
- [ ] Deployment workflow triggers correctly
- [ ] Rollback procedure tested
- [ ] Notifications sent on failure

#### Documentation Requirements
- [ ] CI/CD architecture diagram
- [ ] Workflow documentation
- [ ] Deployment guide
- [ ] Rollback procedures
- [ ] Secrets management guide
- [ ] Troubleshooting CI/CD issues

#### Estimated Hours: 20 hours
- GitHub Actions workflow setup: 4 hours
- CI pipeline configuration: 4 hours
- Docker image building automation: 3 hours
- Deployment automation: 4 hours
- Environment and secrets management: 2 hours
- Testing and debugging: 2 hours
- Documentation: 1 hour

---

## Story Dependencies

### Dependency Graph

```
                    START
                      |
        +-------------+-------------+
        |             |             |
   US-001-01      US-001-02    [Independent]
   (Database)     (Frontend)
        |             |
        +------+------+
               |
           US-001-03
           (Backend)
               |
        +------+------+
        |             |
   US-001-04      [Continue]
   (DB Config)
        |             |
        +------+------+
               |
           US-001-05
           (Docker)
               |
           US-001-06
           (CI/CD)
               |
             DONE
```

### Critical Path
US-001-01 → US-001-03 → US-001-05 → US-001-06

**Critical Path Duration:** 13 + 21 + 13 + 16 = 63 SP (approximately 7 working days)

---

## Story Point Estimation

### Estimation Scale (Fibonacci)
- **1 SP:** Trivial task (< 1 hour)
- **2 SP:** Very simple task (1-2 hours)
- **3 SP:** Simple task (2-4 hours)
- **5 SP:** Small task (4-8 hours)
- **8 SP:** Medium task (1 day)
- **13 SP:** Large task (2 days)
- **21 SP:** Very large task (3 days)
- **34 SP:** Should be broken down

### Story Complexity Breakdown

| Story ID | Complexity | Risk | Unknowns | Final SP |
|----------|------------|------|----------|----------|
| US-001-01 | Medium | Low | Few | 13 SP |
| US-001-02 | Medium | Low | Few | 13 SP |
| US-001-03 | High | Medium | Some | 21 SP |
| US-001-04 | Medium | Low | Few | 13 SP |
| US-001-05 | Medium | Medium | Some | 13 SP |
| US-001-06 | High | Medium | Some | 16 SP |

---

## Acceptance Testing

### Epic-Level Acceptance Test
```gherkin
Feature: Complete Foundation Setup
  As a developer
  I want to verify the entire foundation is working
  So that I can start building features

  Scenario: Full stack running locally
    Given I have cloned the repository
    When I run "docker-compose up"
    Then the database should be accessible
    And the backend API should respond at localhost:3000
    And the frontend should render at localhost:5173
    And I can create a test user via API
    And I can log in via the frontend

  Scenario: CI/CD pipeline working
    Given I have created a feature branch
    When I push a commit
    Then the CI pipeline should run
    And all tests should pass
    And the build should succeed
    And I should receive a success notification
```

---

## Related Documents

- [EPIC-001 README](./README.md)
- [EPIC-001 Kanban Board](./tablero-kanban.md)
- [User Stories Directory](./historias/) - Individual story details

---

## Change Log

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2025-10-28 | Tech Lead | Initial features list created |

---

**Document Owner:** Tech Lead
**Last Review:** 2025-10-28
**Next Review:** After Sprint 1 completion
