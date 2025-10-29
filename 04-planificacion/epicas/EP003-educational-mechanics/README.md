# EPIC-003: Educational Mechanics System

## Epic Identification

- **Epic ID**: EP003
- **Title**: Educational Mechanics System
- **Status**: 98% Complete (332/340 SP)
- **Priority**: CRITICAL CORE
- **Created**: 2025-01-15
- **Last Updated**: 2025-10-28
- **Owner**: Lead Educational Designer + AI/ML Specialist

---

## Executive Summary

EPIC-003 delivers the core educational mechanics that power Gamilit's gamified reading platform. This epic implements **27 interactive mechanics** across **5 pedagogical modules**, each designed to develop different aspects of reading comprehension skills aligned with educational standards.

The system integrates AI services (OpenAI GPT-4, Google Fact Check, Whisper) to provide intelligent feedback, adaptive difficulty, and personalized learning experiences. All mechanics are themed around Marie Curie's biography to provide consistent, engaging content.

**Current Status**: Frontend implementation 100% complete (31/31 mechanics), Backend 90% complete (18/20 endpoints), with 55 SP remaining for validator implementation and real AI integration.

---

## Objectives

### 1. Implement Complete Pedagogical Framework
Deliver all 27 mechanics across 5 modules covering the full spectrum of reading comprehension:
- Literal Comprehension (5 mechanics)
- Inferential Comprehension (5 mechanics)
- Critical Comprehension (5 mechanics)
- Digital Reading Skills (9 mechanics)
- Reading Production (3 mechanics)

### 2. AI-Powered Adaptive Learning
Integrate AI services to provide:
- Intelligent answer validation with contextual feedback
- Adaptive difficulty based on student performance
- Natural language processing for open responses
- Real-time fact checking and verification

### 3. Gamification Excellence
Create engaging, game-like interactions that:
- Maintain student motivation through progressive challenges
- Provide immediate feedback and rewards
- Support multiple learning styles (visual, auditory, kinesthetic)
- Enable social learning through collaborative mechanics

### 4. Mobile-First Performance
Ensure optimal experience across all devices:
- Responsive design for all mechanics
- Touch-optimized interactions
- Offline capability for core features
- < 3s load times on mobile networks

### 5. Data-Driven Insights
Capture comprehensive learning analytics:
- Per-mechanic performance tracking
- Time-on-task monitoring
- Error pattern analysis
- Progress visualization for students and teachers

### 6. Scalable Architecture
Build foundation for future expansion:
- Modular mechanic system
- Pluggable AI service architecture
- Content-agnostic framework (beyond Marie Curie)
- Multi-language support preparation

---

## Key Performance Indicators (KPIs)

### Technical Performance
- **API Response Time**: < 500ms (95th percentile)
- **AI Service Uptime**: > 99.5%
- **Mobile Lighthouse Score**: > 90
- **Error Rate**: < 0.1% of requests

### Educational Effectiveness
- **Mechanic Completion Rate**: > 85%
- **Student Engagement Time**: > 15 min/session
- **Repeat Usage Rate**: > 60%
- **Learning Gains**: > 20% pre/post assessment

### User Experience
- **User Satisfaction Score**: > 4.5/5
- **Mobile Usability Score**: > 90%
- **Accessibility Compliance**: WCAG 2.1 AA
- **Cross-browser Support**: > 95% compatibility

---

## Scope

### In Scope

#### Module 1: Literal Comprehension (60 SP)
1. Multiple Selection (MC-01)
2. Ordered Sequence (MC-02)
3. Drag Words to Gaps (MC-03)
4. Category Classification (MC-04)
5. Matching Pairs (MC-05)

#### Module 2: Inferential Comprehension (80 SP)
6. Text Analysis (MC-06)
7. Predict Outcomes (MC-07)
8. Cause-Effect Relations (MC-08)
9. Contextualized Inferences (MC-09)
10. Multiple Perspectives (MC-10)

#### Module 3: Critical Comprehension (80 SP)
11. Evaluate Arguments (MC-11)
12. Detect Fallacies (MC-12)
13. Compare Sources (MC-13)
14. Fact vs Opinion (MC-14)
15. Synthesize Information (MC-15)

#### Module 4: Digital Reading Skills (80 SP)
16. Hypertext Navigation (MC-16)
17. Information Verification (MC-17)
18. Digital Search (MC-18)
19. Multimedia Comprehension (MC-19)
20. Collaborative Annotation (MC-20)
21. Information Curation (MC-21)
22. Credibility Evaluation (MC-22)
23. Cross-Reference Validation (MC-23)
24. Digital Synthesis (MC-24)

#### Module 5: Reading Production (50 SP)
25. Creative Writing (MC-25)
26. Argumentative Writing (MC-26)
27. Reflective Journaling (MC-27)

#### Base Services (37 SP)
28. Scoring & Rewards System
29. AI Integration Layer
30. Performance Monitoring

### Out of Scope
- Content creation for other historical figures (future epics)
- Advanced AI features (GPT-4 Vision, custom models)
- Real-time multiplayer mechanics
- Video/audio content creation tools
- Teacher content authoring interface

---

## Timeline

**Total Duration**: 5 weeks (Jan 15 - Feb 19, 2025)

### Week 1: Module 1 - Literal Comprehension (60 SP)
- **Dates**: Jan 15-19
- **Focus**: Basic comprehension mechanics
- **Deliverables**: 5 mechanics + validators
- **Status**: ✅ COMPLETE

### Week 2: Module 2 - Inferential Comprehension (80 SP)
- **Dates**: Jan 22-26
- **Focus**: Higher-order thinking mechanics
- **Deliverables**: 5 mechanics + AI integration
- **Status**: ✅ COMPLETE

### Week 3: Module 3 - Critical Comprehension (80 SP)
- **Dates**: Jan 29 - Feb 2
- **Focus**: Critical thinking & evaluation
- **Deliverables**: 5 mechanics + complex validators
- **Status**: ✅ COMPLETE

### Week 4: Module 4 - Digital Reading (80 SP)
- **Dates**: Feb 5-9
- **Focus**: Digital literacy mechanics
- **Deliverables**: 9 mechanics + Google Fact Check integration
- **Status**: ✅ COMPLETE

### Week 5: Module 5 + Base Services (87 SP)
- **Dates**: Feb 12-19
- **Focus**: Production mechanics + core services
- **Deliverables**: 3 mechanics + scoring + AI layer + monitoring
- **Status**: 🔄 IN PROGRESS (37% complete, 55 SP remaining)

---

## Team Structure

### Core Team
- **Lead Educational Designer** (40% allocation)
  - Pedagogy design and validation
  - Learning objective alignment
  - User testing coordination

- **AI/ML Specialist** (60% allocation) - **CRITICAL RESOURCE**
  - OpenAI GPT-4 integration
  - NLP validator implementation
  - Model prompt engineering
  - Performance optimization

- **Senior Full-Stack Developer** (100% allocation)
  - Frontend mechanic implementation
  - Backend API development
  - Database schema design
  - Integration testing

- **UI/UX Designer** (30% allocation)
  - Mechanic interaction design
  - Mobile optimization
  - Accessibility review
  - Animation and visual polish

### Supporting Roles
- **QA Engineer** (50% allocation)
  - Automated testing
  - Cross-device validation
  - Performance testing

- **Content Specialist** (20% allocation)
  - Marie Curie content refinement
  - Question quality review
  - Language adaptation

---

## Dependencies

### Upstream Dependencies (Must Complete First)
1. **EPIC-001: Core Infrastructure** ✅ COMPLETE
   - Database schema established
   - API framework operational
   - Authentication system live

2. **EPIC-002: UI Foundation** ✅ COMPLETE
   - Component library available
   - Design system implemented
   - Mobile framework ready

### Downstream Dependencies (Blocked Until Complete)
1. **EPIC-004: Progress Tracking**
   - Requires scoring system (US-003-28)
   - Needs performance data (US-003-30)

2. **EPIC-005: Teacher Dashboard**
   - Depends on all mechanics being functional
   - Requires analytics data structure

3. **EPIC-006: Student Experience**
   - Needs complete mechanic catalog
   - Requires rewards system

### External Dependencies
1. **OpenAI API Access**
   - GPT-4 API key and quota
   - Rate limiting: 3,500 requests/min
   - Budget: $500/month allocated

2. **Google Fact Check API**
   - API credentials configured
   - Daily quota: 10,000 requests

3. **Whisper API** (for audio transcription)
   - Required for future voice-based mechanics
   - Currently in staging

---

## Technical Architecture

### Frontend Stack
- **Framework**: React 18.2 with TypeScript
- **State Management**: Redux Toolkit
- **UI Components**: Custom component library from EPIC-002
- **Animations**: Framer Motion
- **Mobile**: Progressive Web App (PWA)

### Backend Stack
- **Runtime**: Node.js 20 LTS
- **Framework**: Express.js
- **API**: RESTful with OpenAPI 3.0 spec
- **Validation**: Joi + custom validators

### AI Integration
- **Primary**: OpenAI GPT-4 (text-davinci-003)
- **Fact Checking**: Google Fact Check Tools API
- **Transcription**: OpenAI Whisper API
- **Prompt Management**: Centralized prompt templates

### Data Layer
- **Database**: PostgreSQL 15 (from EPIC-001)
- **Caching**: Redis for API responses
- **Analytics**: Event stream to data warehouse

---

## Risk Management

### High Priority Risks

#### Risk 1: AI API Rate Limits
- **Probability**: Medium
- **Impact**: High
- **Mitigation**:
  - Implement response caching (Redis, 24hr TTL)
  - Queue system for non-critical requests
  - Fallback to rule-based validation
  - Monitor usage dashboard

#### Risk 2: AI Response Quality
- **Probability**: Medium
- **Impact**: High
- **Mitigation**:
  - Extensive prompt engineering
  - Human validation of sample responses
  - Confidence scoring thresholds
  - Teacher override capability

#### Risk 3: Mobile Performance
- **Probability**: Low
- **Impact**: Medium
- **Mitigation**:
  - Lazy loading of mechanics
  - Image optimization (WebP, responsive)
  - Code splitting by module
  - Performance budgets per route

### Medium Priority Risks

#### Risk 4: Cross-Device Compatibility
- **Probability**: Medium
- **Impact**: Medium
- **Mitigation**:
  - BrowserStack testing matrix
  - Progressive enhancement approach
  - Polyfills for older browsers

#### Risk 5: Content Complexity
- **Probability**: Low
- **Impact**: Medium
- **Mitigation**:
  - Reading level analysis tools
  - Age-appropriate language review
  - Pilot testing with target audience

---

## Budget

### Development Costs
- **Week 1-4**: $30,240 (252 SP @ $120/SP)
- **Week 5**: $8,540 (87 SP @ $120/SP - 37% complete)
- **Total Budget**: $38,780 USD

### Spent to Date
- **Completed**: $31,920 (285 SP executed)
- **Remaining**: $6,860 (55 SP remaining)

### AI Service Costs (Operational)
- **OpenAI GPT-4**: $500/month
- **Google Fact Check**: Free tier (sufficient)
- **Whisper API**: $50/month (future)

---

## Success Criteria

### Completion Criteria
- [ ] All 27 mechanics implemented and tested
- [ ] AI integration functional for all applicable mechanics
- [ ] Mobile Lighthouse score > 90
- [ ] API response time < 500ms (p95)
- [ ] Zero critical bugs in production
- [ ] Accessibility audit passed (WCAG 2.1 AA)
- [ ] Performance monitoring active
- [ ] Documentation complete

### Acceptance Criteria
- [ ] Educational designer sign-off on pedagogy
- [ ] QA approval on all test cases
- [ ] Product owner approval on UX
- [ ] Technical lead approval on architecture
- [ ] Stakeholder demo completed
- [ ] User acceptance testing passed (>80% satisfaction)

---

## Documentation References

- [Kanban Board](./tablero-kanban.md) - Sprint planning and story tracking
- [Feature List](./features.md) - Detailed feature specifications
- [Pedagogical Modules](./documentacion/modulos-pedagogicos.md) - Educational framework
- [Mechanics Detail](./documentacion/mecanicas-detalle.md) - Technical specifications
- [User Stories](./historias/) - Individual story documentation

---

## Notes

### Lessons Learned
1. **AI Integration Complexity**: Prompt engineering requires more time than estimated. Recommend 20% buffer for future AI features.
2. **Mobile Testing**: Early device testing critical. Caught several touch interaction issues that would have been costly to fix later.
3. **Modular Architecture**: Decision to build modular mechanic system paying dividends. Easy to add new mechanics.

### Future Enhancements
1. **Custom AI Models**: Train domain-specific models for better educational feedback
2. **Voice Interactions**: Expand Whisper integration for accessibility
3. **Multiplayer Mechanics**: Real-time collaborative reading challenges
4. **Content Expansion**: Add more historical figures and themes
5. **Adaptive Difficulty**: ML-based difficulty adjustment per student

---

## Análisis Técnico 2025-10-28

Durante el análisis exhaustivo de migración GLIT→GAMILIT se identificaron **issues de sincronización de tipos** relacionados con esta épica:

### Issues Identificados

**ISSUE-012: Tipos de Ejercicio Desincronizados BD↔Backend**
- **Descripción:** 6 tipos de ejercicio existen en código pero faltan en ENUM de base de datos
- **Impacto:** MEDIO - Ejercicios funcionan por validación en código, pero BD no los reconoce formalmente
- **Prioridad:** P1 - CRÍTICO para integridad de datos
- **Tipos Faltantes en BD:**
  1. `debate_digital`
  2. `podcast_argumentativo`
  3. `infografia_interactiva`
  4. `navegacion_hipertextual_v2`
  5. `chat_literario`
  6. `email_formal`
- **Estimación:** 8h (migración BD + actualizar constraints)
- **Estado:** Pendiente
- **Referencia:** `/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md` - Agente 3

**ISSUE-013: Doble ENUM `rango_maya` en Base de Datos**
- **Descripción:** Dos versiones del ENUM rango_maya coexisten (legacy + nuevo)
- **Impacto:** MEDIO - Confusión en queries, función `award_ml_coins()` usa ENUM legacy
- **Prioridad:** P1 - CRÍTICO
- **Conflicto:**
  - ENUM `maya_rank` (correcto, MAYÚSCULAS)
  - ENUM `rango_maya` (legacy, minúsculas)
- **Estimación:** 16h (migración de columnas + eliminar ENUM legacy)
- **Estado:** Migración 002 creada pero bloqueada
- **Referencia:** `/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md` - Validación 2

**ISSUE-014: Naming Conventions Inconsistentes**
- **Descripción:** Mezcla de camelCase (código) y snake_case (BD) sin normalización
- **Impacto:** BAJO - Requiere conversión manual en cada query
- **Prioridad:** P2 - IMPORTANTE
- **Ejemplos:**
  - Código: `exerciseType` ↔ BD: `exercise_type`
  - Código: `difficultyLevel` ↔ BD: `difficulty_level`
- **Estimación:** 24h (crear capa de normalización o migrar todo a un estándar)
- **Estado:** Pendiente decisión técnica
- **Referencia:** `/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md` - Agente 3

### Documentación Generada en Fase 2

El análisis de Fase 2 generó 3 documentos técnicos relevantes:

1. **SINCRONIZACION-TIPOS-EJERCICIOS.md** - Catálogo completo de 24 ENUMs
2. **NAMING-CONVENTIONS.md** - Guía de conversión camelCase↔snake_case
3. **002_remove_legacy_rango_maya_enum.sql** - Migración para limpiar ENUM duplicado

### Features Técnicas Generadas

- **FT-TECH-012:** Agregar 6 tipos ejercicio faltantes a BD ENUM
- **FT-TECH-013:** Eliminar ENUM `rango_maya` duplicado (migración 002)
- **FT-TECH-014:** Normalización naming conventions (decisión requerida)

**Fuente del Análisis:**
- `/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md` - Agentes 3, Validación 2
- `/workspace-gamilit/projects/gamilit-platform-backend/database/migrations/002_remove_legacy_rango_maya_enum.sql`

---

## Approval

| Role | Name | Signature | Date |
|------|------|-----------|------|
| Product Owner | [Pending] | | |
| Lead Developer | [Pending] | | |
| Educational Lead | [Pending] | | |
| Project Manager | [Pending] | | |

---

**Document Version**: 1.1
**Last Review**: 2025-10-28 (Actualizado con análisis técnico)
**Next Review**: 2025-02-19 (Epic completion)
