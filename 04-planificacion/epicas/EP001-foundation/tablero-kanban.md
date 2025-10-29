# EPIC-001: Tablero Kanban

**Epic:** Foundation and Architecture
**Sprint:** 1-2 (Weeks 1-2)
**Total Story Points:** 125 SP
**Last Updated:** 2025-10-28

---

## Kanban Board Status

### Overview Metrics

| Metric | Value | Target | Status |
|--------|-------|--------|--------|
| Total Stories | 6 | 6 | On Track |
| Story Points | 125 SP | 125 SP | On Track |
| Completed | 0 SP | 125 SP | 0% |
| In Progress | 0 SP | - | - |
| Todo | 125 SP | - | 100% |
| Sprint 1 Target | 63 SP | 63 SP | On Track |
| Sprint 2 Target | 62 SP | 62 SP | On Track |

---

## Board Columns

### Backlog (0 stories, 0 SP)
Currently empty - all stories moved to Sprint 1 or 2

---

### Todo (6 stories, 125 SP)

#### Sprint 1 Stories (4 stories, 60 SP)

##### US-001-01: PostgreSQL Architecture Setup
- **Story Points:** 13 SP
- **Priority:** CRITICAL
- **Assignee:** Backend Developer
- **Sprint:** Sprint 1 (Days 1-2)
- **Dependencies:** None
- **Labels:** database, foundation, blocker
- **Estimated Start:** Day 1
- **Estimated Completion:** Day 2

**Description:** Set up PostgreSQL database with complete schema design including users, organizations, modules, and multi-tenant architecture.

**Acceptance Criteria:**
- [ ] PostgreSQL 15+ installed and configured
- [ ] Database schema created with all core tables
- [ ] Row-level security policies implemented
- [ ] Migration system operational
- [ ] Seed data scripts created

---

##### US-001-02: React + Vite Project Initialization
- **Story Points:** 13 SP
- **Priority:** CRITICAL
- **Assignee:** Frontend Developer
- **Sprint:** Sprint 1 (Days 3-4)
- **Dependencies:** None
- **Labels:** frontend, foundation, blocker
- **Estimated Start:** Day 3
- **Estimated Completion:** Day 4

**Description:** Initialize React 18+ project with Vite, TypeScript, and modern development tooling.

**Acceptance Criteria:**
- [ ] React + Vite project created with TypeScript
- [ ] Routing system configured (React Router)
- [ ] State management foundation set up
- [ ] Base component structure created
- [ ] Development server running on port 5173

---

##### US-001-03: Node.js Backend API Setup
- **Story Points:** 21 SP
- **Priority:** CRITICAL
- **Assignee:** Backend Developer
- **Sprint:** Sprint 1 (Days 2-5)
- **Dependencies:** US-001-01 (partial - can start structure)
- **Labels:** backend, api, foundation, blocker
- **Estimated Start:** Day 2
- **Estimated Completion:** Day 5

**Description:** Create Node.js backend with Express framework, API routing, and database integration.

**Acceptance Criteria:**
- [ ] Node.js 20+ project initialized
- [ ] Express.js framework configured
- [ ] API routing structure implemented
- [ ] Database connection established
- [ ] Middleware configured (logging, error handling, CORS)
- [ ] Health check endpoints created
- [ ] API documentation setup (Swagger/OpenAPI)

---

##### US-001-04: Database Connection Configuration
- **Story Points:** 13 SP
- **Priority:** HIGH
- **Assignee:** Backend Developer
- **Sprint:** Sprint 1 (Days 3-4)
- **Dependencies:** US-001-01, US-001-03 (partial)
- **Labels:** database, configuration
- **Estimated Start:** Day 3
- **Estimated Completion:** Day 4

**Description:** Configure database connection pooling, environment variables, and seed data management.

**Acceptance Criteria:**
- [ ] Connection pooling configured
- [ ] Environment variables template created
- [ ] Seed data scripts operational
- [ ] Database backup procedures documented
- [ ] Connection health checks implemented

---

#### Sprint 2 Stories (2 stories, 29 SP)

##### US-001-05: Development Environment with Docker
- **Story Points:** 13 SP
- **Priority:** HIGH
- **Assignee:** DevOps Engineer
- **Sprint:** Sprint 2 (Days 5-7)
- **Dependencies:** US-001-01, US-001-02, US-001-03
- **Labels:** devops, docker, environment
- **Estimated Start:** Day 5
- **Estimated Completion:** Day 7

**Description:** Create Docker Compose environment for local development including database, backend, and frontend containers.

**Acceptance Criteria:**
- [ ] Docker Compose configuration created
- [ ] Database container configured
- [ ] Backend container configured
- [ ] Frontend container configured
- [ ] Volume management for data persistence
- [ ] Network configuration for inter-container communication
- [ ] Environment variable management
- [ ] Documentation for local setup

---

##### US-001-06: CI/CD Pipeline Foundation
- **Story Points:** 16 SP
- **Priority:** HIGH
- **Assignee:** DevOps Engineer
- **Sprint:** Sprint 2 (Days 6-9)
- **Dependencies:** US-001-02, US-001-03, US-001-05
- **Labels:** ci-cd, automation, devops
- **Estimated Start:** Day 6
- **Estimated Completion:** Day 9

**Description:** Implement GitHub Actions workflows for automated testing, building, and deployment.

**Acceptance Criteria:**
- [ ] GitHub Actions workflows created
- [ ] Automated testing on PR/push
- [ ] Code linting and formatting checks
- [ ] Build automation for backend and frontend
- [ ] Docker image building and push to registry
- [ ] Deployment automation to dev environment
- [ ] Rollback procedures documented

---

### In Progress (0 stories, 0 SP)

*No stories currently in progress*

---

### Review (0 stories, 0 SP)

*No stories currently in review*

---

### Done (0 stories, 0 SP)

*No stories completed yet*

---

## Sprint Breakdown

### Sprint 1: Foundation Setup (Week 1)

**Goal:** Establish core technical foundation with database, backend, and frontend projects.

**Target:** 60 SP

| Story ID | Story Title | SP | Assignee | Days | Status |
|----------|-------------|----|----|------|--------|
| US-001-01 | PostgreSQL Architecture | 13 | Backend Dev | 1-2 | Todo |
| US-001-02 | React + Vite Project | 13 | Frontend Dev | 3-4 | Todo |
| US-001-03 | Node.js Backend API | 21 | Backend Dev | 2-5 | Todo |
| US-001-04 | Database Configuration | 13 | Backend Dev | 3-4 | Todo |

**Sprint 1 Velocity Target:** 60 SP / 5 days = 12 SP/day

---

### Sprint 2: Environment and Automation (Week 2)

**Goal:** Complete development environment setup and establish CI/CD automation.

**Target:** 65 SP (includes Day 5 carryover from Sprint 1)

| Story ID | Story Title | SP | Assignee | Days | Status |
|----------|-------------|----|----|------|--------|
| US-001-05 | Development Environment | 13 | DevOps | 5-7 | Todo |
| US-001-06 | CI/CD Pipeline | 16 | DevOps | 6-9 | Todo |
| - | Documentation & Review | 36 SP equiv | All | 10 | Todo |

**Sprint 2 Velocity Target:** 65 SP / 5 days = 13 SP/day

**Note:** Day 10 is dedicated to documentation completion, integration testing, and epic review.

---

## Daily Progress Tracking

### Week 1: Sprint 1

| Day | Date | Stories Active | SP Completed | Cumulative SP | Blockers | Notes |
|-----|------|----------------|--------------|---------------|----------|-------|
| Day 1 | TBD | US-001-01 | 0 | 0 | None | Start PostgreSQL setup |
| Day 2 | TBD | US-001-01, US-001-03 | 13 | 13 | None | PostgreSQL done, backend start |
| Day 3 | TBD | US-001-02, US-001-03, US-001-04 | 0 | 13 | None | Frontend and config start |
| Day 4 | TBD | US-001-02, US-001-03, US-001-04 | 26 | 39 | None | Frontend and config done |
| Day 5 | TBD | US-001-03, US-001-05 | 21 | 60 | None | Backend done, Docker start |

### Week 2: Sprint 2

| Day | Date | Stories Active | SP Completed | Cumulative SP | Blockers | Notes |
|-----|------|----------------|--------------|---------------|----------|-------|
| Day 6 | TBD | US-001-05, US-001-06 | 0 | 60 | None | Docker ongoing, CI/CD start |
| Day 7 | TBD | US-001-05, US-001-06 | 13 | 73 | None | Docker done, CI/CD ongoing |
| Day 8 | TBD | US-001-06 | 0 | 73 | None | CI/CD ongoing |
| Day 9 | TBD | US-001-06 | 16 | 89 | None | CI/CD done |
| Day 10 | TBD | Documentation | 36 | 125 | None | Docs and review |

---

## Blockers and Impediments

### Active Blockers (0)

*No active blockers*

### Resolved Blockers (0)

*No resolved blockers yet*

### Potential Risks

| Risk | Impact | Probability | Mitigation | Owner |
|------|--------|-------------|------------|-------|
| Database schema changes needed | HIGH | MEDIUM | Daily reviews with full team | Tech Lead |
| Docker issues on Windows machines | MEDIUM | MEDIUM | Test early on all OS types | DevOps |
| CI/CD complexity exceeds estimate | MEDIUM | HIGH | Start minimal, iterate | DevOps |
| Backend developer overloaded | HIGH | MEDIUM | Frontend dev assists with configuration | Tech Lead |

---

## Story Dependencies Graph

```
US-001-01 (PostgreSQL)
    ├── US-001-03 (Backend API) [partial dependency]
    ├── US-001-04 (DB Configuration) [full dependency]
    └── US-001-05 (Docker) [full dependency]

US-001-02 (Frontend)
    └── US-001-05 (Docker) [full dependency]

US-001-03 (Backend)
    ├── US-001-04 (DB Configuration) [partial dependency]
    ├── US-001-05 (Docker) [full dependency]
    └── US-001-06 (CI/CD) [full dependency]

US-001-04 (DB Config)
    └── US-001-05 (Docker) [partial dependency]

US-001-05 (Docker)
    └── US-001-06 (CI/CD) [full dependency]

US-001-06 (CI/CD)
    └── [No dependencies - final story]
```

---

## Team Capacity

### Sprint 1 Capacity

| Team Member | Role | Capacity | Assigned SP | Utilization |
|-------------|------|----------|-------------|-------------|
| Backend Developer | Backend | 40 hours | 47 SP | 100% |
| Frontend Developer | Frontend | 40 hours | 13 SP | 100% |
| DevOps Engineer | DevOps | 20 hours | 0 SP | 50% (Sprint 2) |
| Tech Lead | Lead | 40 hours | 0 SP | Reviews/Support |

**Total Capacity:** 140 hours
**Planned SP:** 60 SP
**Average SP/hour:** 0.43 SP/hour

### Sprint 2 Capacity

| Team Member | Role | Capacity | Assigned SP | Utilization |
|-------------|------|----------|-------------|-------------|
| Backend Developer | Backend | 40 hours | 0 SP | Support/Review |
| Frontend Developer | Frontend | 40 hours | 0 SP | Support/Review |
| DevOps Engineer | DevOps | 40 hours | 29 SP | 100% |
| Tech Lead | Lead | 40 hours | 0 SP | Reviews/Support |
| Technical Writer | Writer | 20 hours | 36 SP equiv | 100% |

**Total Capacity:** 180 hours
**Planned SP:** 65 SP (includes documentation)
**Average SP/hour:** 0.36 SP/hour

---

## Definition of Done

### Story-Level DoD
- [ ] All acceptance criteria met
- [ ] Code reviewed and approved by Tech Lead
- [ ] Unit tests written and passing
- [ ] Integration tests passing (where applicable)
- [ ] Documentation updated
- [ ] No critical or high bugs
- [ ] Merged to main branch
- [ ] Demo completed

### Epic-Level DoD
- [ ] All 6 stories completed
- [ ] All 125 SP delivered
- [ ] CI/CD pipeline operational
- [ ] Development environment validated by team
- [ ] Technical documentation complete
- [ ] Architecture diagrams created
- [ ] Sprint retrospective completed
- [ ] Stakeholder demo completed

---

## Kanban Metrics

### Cycle Time Target
- **Average:** 2.5 days per story
- **Target:** < 3 days per story

### Lead Time Target
- **Average:** 3 days per story
- **Target:** < 4 days per story

### Work in Progress (WIP) Limits
- **Todo:** Unlimited (backlog)
- **In Progress:** 3 stories max (prevents context switching)
- **Review:** 2 stories max (ensures quick review)
- **Done:** Unlimited

### Throughput Target
- **Sprint 1:** 4 stories / 5 days = 0.8 stories/day
- **Sprint 2:** 2 stories / 5 days = 0.4 stories/day
- **Overall:** 6 stories / 10 days = 0.6 stories/day

---

## Communication Plan

### Daily Standups
- **Time:** 9:00 AM daily
- **Duration:** 15 minutes
- **Format:** Each person answers:
  1. What did I complete yesterday?
  2. What will I work on today?
  3. Are there any blockers?

### Sprint Reviews
- **Sprint 1 Review:** End of Day 5
- **Sprint 2 Review:** End of Day 9
- **Final Epic Review:** Day 10

### Retrospectives
- **Sprint 1 Retrospective:** End of Day 5 (30 min)
- **Sprint 2 Retrospective:** End of Day 9 (30 min)
- **Epic Retrospective:** Day 10 (60 min)

---

## Tools and Access

### Project Management
- **Tool:** GitHub Projects / Jira
- **Board URL:** [Link to be added]

### Version Control
- **Tool:** GitHub
- **Repository:** workspace-gamilit
- **Branch Strategy:** feature/US-XXX-XX branches

### Communication
- **Daily Updates:** Slack #gamilit-dev channel
- **Blockers:** Escalate immediately in Slack
- **Code Reviews:** GitHub Pull Requests

### Documentation
- **Location:** /docs/04-planificacion/epicas/EP001-foundation/
- **Format:** Markdown
- **Updates:** Real-time

---

## Status Legend

### Story Status
- **Todo:** Story not started, ready to be picked up
- **In Progress:** Story actively being worked on
- **Review:** Story complete, awaiting code review
- **Done:** Story complete, reviewed, merged, and validated

### Priority Levels
- **CRITICAL:** Blocking other work, must be completed first
- **HIGH:** Important for epic success, high priority
- **MEDIUM:** Should be completed, normal priority
- **LOW:** Nice to have, can be deferred if needed

### Labels
- **foundation:** Core infrastructure work
- **blocker:** Blocking other stories or epics
- **database:** Database-related work
- **backend:** Backend API work
- **frontend:** Frontend UI work
- **devops:** Infrastructure and automation
- **documentation:** Documentation work

---

## Change Log

| Date | Change | Author | Notes |
|------|--------|--------|-------|
| 2025-10-28 | Initial Kanban board created | Tech Lead | All stories in Todo status |

---

## Quick Actions

### Move Story to In Progress
1. Update story status in board
2. Assign to team member
3. Create feature branch: `feature/US-XXX-XX-description`
4. Update daily progress tracking
5. Announce in Slack standup

### Move Story to Review
1. Create Pull Request
2. Request review from Tech Lead
3. Update story status to Review
4. Link PR in story description
5. Notify reviewers in Slack

### Move Story to Done
1. Merge PR to main branch
2. Update story status to Done
3. Update cumulative SP in progress tracking
4. Archive branch
5. Celebrate in Slack

---

**Board managed by:** Tech Lead
**Last review:** 2025-10-28
**Next review:** Daily at standup
