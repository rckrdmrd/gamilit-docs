# Glosario de Conceptos - GLIT Platform

**Proyecto:** GLIT (GAMILIT)
**Documento:** Glosario de Términos Clave y Definiciones
**Fecha:** Octubre 2025
**Versión:** 1.0

---

## A

### Achievement (Logro)
Reconocimiento virtual otorgado al estudiante por completar objetivos específicos (ej: "Completa 10 ejercicios", "Mantén 7 días de racha"). Categorizados por tipo (progress, streak, completion, mastery, exploration, special) y rareza (common, rare, epic, legendary). Otorgan ML Coins y XP como recompensa.

### AI (Inteligencia Artificial)
Tecnología integrada en mecánicas educativas avanzadas (Módulos 2 y 3) para proporcionar feedback contextual, generar continuaciones de narrativa, validar hipótesis científicas, y analizar argumentos. Actualmente implementado con respuestas mock; preparado para integración con servicios reales (OpenAI, Google AI).

### API (Application Programming Interface)
Interfaz de programación que permite la comunicación entre frontend y backend de la plataforma. GLIT implementa una API RESTful con 150+ endpoints organizados por módulos (educación, gamificación, autenticación, progreso).

### Auto-gradable
Característica de un ejercicio que permite validación automática de respuestas sin intervención humana. Ejercicios como crucigrama, línea de tiempo, verdadero/falso son 100% auto-gradables. Ejercicios creativos (podcast, ensayo) requieren revisión manual o semi-automática con AI.

---

## B

### Backend
Capa del servidor de la plataforma que gestiona lógica de negocio, acceso a base de datos, autenticación, y comunicación con frontend. Implementado en Node.js + Express + TypeScript + PostgreSQL.

### BATAB
Segundo rango en la jerarquía Maya (Jefe de comunidad). Requisitos: completar 2 módulos con score ≥70%. Otorga multiplicador de ML Coins de 1.25x y bonus de 75 ML Coins al ascender.

### Base Score
Puntuación base de un ejercicio (0-100) calculada por precisión de respuestas antes de aplicar multiplicadores, bonificaciones o penalizaciones.

### Bonus
Incremento adicional en score o rewards por condiciones especiales:
- **Perfect Bonus:** +20% si score = 100
- **First Attempt Bonus:** +15 ML Coins si primer intento correcto
- **Speed Bonus:** +15% si completa en <50% del tiempo límite
- **Streak Bonus:** +2 ML Coins × días consecutivos

---

## C

### Callback
En contexto de ejercicios educativos, se refiere al proceso de validación de respuestas y actualización de progreso después de que el estudiante completa un ejercicio. Requiere corrección en Módulos 2-4 según análisis técnico.

### Caché / Cache
Sistema de almacenamiento temporal de datos frecuentemente accedidos para mejorar performance. GLIT planea implementar Redis cache para leaderboards (Sprint 2) y user stats.

### Churn (Tasa de Abandono)
Porcentaje de usuarios que dejan de usar la plataforma en un período dado. Meta de GLIT: <10% churn mensual post-correcciones.

### Comodín
Ver **Power-up**.

### Comprensión Crítica
Tercera dimensión de comprensión lectora (Módulo 3). Habilidades de evaluar, argumentar, analizar perspectivas, identificar sesgos, y formar juicios fundamentados sobre textos.

### Comprensión Inferencial
Segunda dimensión de comprensión lectora (Módulo 2). Habilidades de deducir información implícita, hacer inferencias, construir hipótesis, y conectar ideas no explícitas en el texto.

### Comprensión Literal
Primera dimensión de comprensión lectora (Módulo 1). Habilidades de identificar información explícita: hechos, datos, fechas, nombres, eventos concretos directamente mencionados en el texto.

### CRUD
Acrónimo de Create, Read, Update, Delete. Operaciones básicas de gestión de datos en base de datos y APIs.

---

## D

### Dashboard
Panel de control visual que muestra métricas, estadísticas y progreso. GLIT incluye dashboards para estudiantes (progreso personal), profesores (desempeño de clase) y administradores (métricas de plataforma).

### DDL (Data Definition Language)
Lenguaje SQL para definir estructura de base de datos (CREATE TABLE, ALTER TABLE, etc.). GLIT necesita crear schema.sql con DDL completo como acción prioritaria (Sprint 0).

### Difficulty Level (Nivel de Dificultad)
Clasificación de ejercicios en tres niveles:
- **Beginner (Fácil):** Multiplier 1.0x
- **Intermediate (Medio):** Multiplier 1.2x
- **Advanced (Difícil):** Multiplier 1.5x

Afecta el scoring de ML Coins y XP ganados.

### Drag & Drop
Interacción de interfaz donde el usuario arrastra elementos con el mouse/touch para reordenarlos o conectarlos. Implementado con Framer Motion en mecánicas como línea de tiempo, mapa conceptual, puzzle de contexto.

---

## E

### Engagement (Compromiso)
Medida del nivel de interacción y actividad del usuario en la plataforma. Métricas clave: sesiones por semana, tiempo de sesión, streak days, ejercicios completados.

### Event-Driven Architecture
Patrón de arquitectura donde componentes se comunican mediante eventos (ej: `ExerciseCompleted`, `RankUp`, `AchievementUnlocked`). Recomendado para GLIT en Sprint 2 para desacoplar módulos.

### Exercise (Ejercicio)
Unidad mínima de contenido educativo. Cada ejercicio implementa una mecánica específica (ej: crucigrama, debate digital) sobre contenido de Marie Curie. GLIT incluye 22 ejercicios implementados en 33 componentes frontend.

### XP (Experience Points)
Puntos de experiencia que acumulan estudiantes por actividades en la plataforma. Usados para progresión en leaderboards y como métrica de actividad total. No se usan para ascenso de rangos (decisión de diseño pedagógico).

---

## F

### Frontend
Capa de interfaz de usuario de la plataforma con la que interactúan estudiantes, profesores y administradores. Implementado en React 19 + TypeScript + Tailwind CSS + Framer Motion.

### Framer Motion
Librería de animaciones para React usada en todas las mecánicas de GLIT para transiciones fluidas, drag & drop, animaciones de confeti, y feedback visual.

---

## G

### Gamificación
Aplicación de elementos de diseño de juegos en contextos no lúdicos para aumentar engagement y motivación. GLIT implementa gamificación mediante rangos Maya, ML Coins, achievements, power-ups, misiones y leaderboards.

### GLIT / GAMILIT
Acrónimo de **Gamified Learning with Intelligent Technology**. Nombre de la plataforma educativa. "GAMILIT" es nombre alternativo usado en documentación interna.

### Grid
Cuadrícula de celdas usada en mecánicas como crucigrama y sopa de letras. Implementado con componentes React + CSS Grid para responsiveness.

### GUERRERO
Cuarto rango en la jerarquía Maya (Guerrero distinguido). Requisitos: completar 4 módulos con score ≥70%. Otorga multiplicador de 1.75x y bonus de 125 ML Coins.

### Guild
Sistema social de equipos/clanes de estudiantes. UI implementada en frontend pero backend NO funcional (0%). Prioridad P2 para implementación futura.

---

## H

### Hint (Pista)
Ayuda textual que revela información para resolver un ejercicio. Sistema de hints disponible en todas las mecánicas:
- Costo: 15 ML Coins por pista
- Penalty: -10% en XP ganado
- Límite: 3 pistas máximo por ejercicio

### HOLCATTE
Tercer rango en la jerarquía Maya (Noble guerrero élite). Requisitos: completar 3 módulos con score ≥70%. Otorga multiplicador de 1.5x y bonus de 100 ML Coins.

---

## I

### IDOR (Insecure Direct Object Reference)
Vulnerabilidad de seguridad donde un usuario puede acceder a datos de otro usuario manipulando IDs en URLs. Detectado en 15+ endpoints de GLIT; requiere corrección urgente (Sprint 0).

### Inferencia
Conclusión lógica derivada de evidencias implícitas en el texto, no explícitamente mencionada. Habilidad central del Módulo 2 (Comprensión Inferencial).

---

## J

### JWT (JSON Web Token)
Estándar de token para autenticación. GLIT usa JWT para gestionar sesiones de usuarios. **BUG conocido:** Tokens almacenados en texto plano en DB; requiere hashing (Sprint 0).

---

## K

### Keyword
Palabra clave relevante en un texto. Usada en mecánicas como Verificador de Fake News, Análisis de Memes, y Predicción Narrativa para validación de comprensión.

### KPI (Key Performance Indicator)
Indicador clave de rendimiento. GLIT define KPIs técnicos (uptime, load time), de negocio (retention, CAC), y educativos (score promedio, módulos completados).

---

## L

### Leaderboard (Tabla de Clasificación)
Ranking de estudiantes ordenados por métrica específica (total XP, ML Coins, score promedio). Tipos en GLIT: global, school, classroom, weekly, por módulo. Implementados con vistas materializadas para performance.

### Lectura Digital
Cuarta dimensión de comprensión lectora (Módulo 4). Habilidades de navegar medios digitales, verificar información (fact-checking), interpretar contenido multimodal, y ejercer literacidad mediática.

### Literacidad Mediática
Capacidad de acceder, analizar, evaluar y crear contenido en diversos formatos y plataformas digitales. Objetivo central del Módulo 4.

---

## M

### Marie Curie
Científica polaco-francesa (1867-1934), pionera en radioactividad, primera mujer en ganar Premio Nobel y única en ganar dos Nobels en diferentes categorías (Física 1903, Química 1911). Tema central de todo el contenido educativo de GLIT.

### Mecánica Educativa
Tipo específico de interacción pedagógica implementada como componente de software. GLIT incluye 33 mecánicas: crucigrama, línea de tiempo, detective textual, debate digital, verificador fake news, etc.

### MERCENARIO
Quinto y último rango en la jerarquía Maya (Guerrero élite). Requisitos: completar 5 módulos con score ≥70%. Otorga multiplicador de 2.0x y bonus de 150 ML Coins al ascender.

### Misión
Objetivo temporal con rewards específicos. Tipos:
- **Daily:** 3 simultáneas, expiran en 24h
- **Weekly:** 5 simultáneas, expiran en 7 días
- **Special:** Sin expiración, eventos únicos

### ML Coins
**Machine Learning Coins**. Moneda virtual de GLIT que representa valor acumulado del aprendizaje. Se ganan por actividades (ejercicios, logros, streaks) y se gastan en power-ups. Todos los earnings aplican multiplicador de rango.

### Mock Data
Datos de prueba/simulados usados en desarrollo. GLIT usa mock data para:
- Respuestas AI (hasta integración real)
- Usuarios de prueba
- Ejercicios de ejemplo
- Transcripciones de audio

### Módulo Educativo
Agrupación temática de ejercicios enfocados en una dimensión de comprensión lectora. GLIT tiene 5 módulos planeados (4 implementados):
1. Comprensión Literal (7 mecánicas) ✅
2. Comprensión Inferencial (5 mecánicas) ✅
3. Comprensión Crítica (5 mecánicas) ✅
4. Lectura Digital (9 mecánicas) ✅
5. Producción de Textos (3 mecánicas) ❌

### Multiplier (Multiplicador)
Factor que aumenta rewards ganados. Tipos en GLIT:
- **Rank Multiplier:** 1.0x a 2.0x según rango Maya
- **Difficulty Multiplier:** 1.0x a 1.5x según dificultad
- Aplicados a ML Coins y XP ganados

### Multi-tenant
Arquitectura donde una única instancia de software sirve a múltiples clientes (tenants/escuelas). GLIT implementa multi-tenancy con campo `tenant_id` en tablas principales.

### MVP (Minimum Viable Product)
Producto mínimo viable. Para GLIT: Módulos 1-4 completos, sistema de gamificación funcional, autenticación segura. NO incluye Módulo 5, OAuth, mobile apps nativas.

---

## N

### NACOM
Primer rango en la jerarquía Maya (Sabio iniciado). Rango inicial obtenido al completar el primer módulo. Requisitos: completar 1 módulo con score ≥70%. Otorga multiplicador de 1.0x (base) y bonus de 50 ML Coins al ascender.

### NPS (Net Promoter Score)
Métrica de satisfacción del cliente basada en probabilidad de recomendar el producto. Meta de GLIT: NPS >50 post-lanzamiento.

---

## O

### Onboarding
Proceso de introducción de nuevos usuarios a la plataforma. Incluye tutorial, configuración inicial, y primeros pasos guiados.

---

## P

### Passing Score
Puntuación mínima requerida para considerar un ejercicio como "aprobado". Default en GLIT: 70%. Configurable por ejercicio.

### Pechblenda
Mineral de uranio del cual Marie Curie extrajo radio y polonio. Mencionado frecuentemente en contenido educativo de GLIT.

### Penalty (Penalización)
Reducción de score por acciones específicas:
- Usar hints: -5 a -10 puntos
- Tiempo excedido: -5% por cada 30s extra
- Power-ups usados: -10% por comodín (excepto Segunda Oportunidad)

### Performance
Medida de velocidad y eficiencia de la plataforma. Métricas clave en GLIT: load time (<2s objetivo), tiempo de query DB (<50ms), usuarios concurrentes soportados (5,000+ objetivo).

### Polonio
Elemento químico (Po) descubierto por Marie Curie en 1898, nombrado en honor a Polonia, su país natal. Concepto frecuente en contenido educativo.

### PostgreSQL
Sistema de gestión de base de datos relacional usado por GLIT. 42 tablas, 11 schemas, 208 índices.

### Power-up (Comodín)
Item consumible que ayuda al estudiante durante ejercicios:
- **Pistas:** Revela hints (15 ML Coins)
- **Visión Lectora:** Resalta keywords (25 ML Coins)
- **Segunda Oportunidad:** Reintentar sin penalty (40 ML Coins)

### Progreso
Avance del estudiante en módulos y ejercicios. Tracked en tres niveles:
1. **Overall:** Progreso general de plataforma
2. **Module:** Progreso en módulo específico
3. **Exercise:** Intentos individuales de ejercicios

---

## R

### Radio
Elemento químico (Ra) descubierto por Marie Curie en 1898. Primer elemento radiactivo aislado. Concepto central en contenido educativo de GLIT.

### Radioactividad
Fenómeno físico estudiado por Marie Curie donde núcleos atómicos inestables emiten radiación. Tema recurrente en ejercicios científicos de GLIT.

### Rango Maya
Sistema de progresión de cinco niveles inspirado en jerarquía de la civilización Maya:
1. MERCENARIO (Guerrero iniciado) - 1.0x - Rango inicial
2. HOLCATTE (Noble guerrero) - 1.25x - 2 módulos
3. GUERRERO (Guerrero distinguido) - 1.5x - 3 módulos
4. BATAB (Jefe) - 1.75x - 4 módulos
5. NACOM (Sabio supremo) - 2.0x - 5 módulos (máximo)

Cada rango otorga multiplicador creciente para ML Coins y XP.

### Rate Limiting
Mecanismo de seguridad que limita el número de requests que un usuario puede hacer en un período de tiempo. Recomendado para GLIT: 10 req/min en endpoints de submission (Sprint 1).

### React
Librería JavaScript para construir interfaces de usuario. GLIT usa React 19 (última versión) con TypeScript.

### Redis
Sistema de base de datos en memoria usado para caching de alto performance. Planeado para GLIT en Sprint 2 para leaderboards y user stats.

### Repository Pattern
Patrón de diseño que abstrae acceso a datos. GLIT implementa `*.repository.ts` files que encapsulan queries SQL.

### RESTful API
Estilo de arquitectura de API basado en HTTP con operaciones CRUD. GLIT implementa API RESTful con 150+ endpoints.

### Retention (Retención)
Porcentaje de usuarios que siguen activos después de un período. Meta de GLIT: >70% retention a 30 días.

### ROI (Return on Investment)
Retorno de inversión. Análisis de GLIT: inversión de $42,550 genera ROI de 1,535% en año 1.

### RLS (Row Level Security)
Mecanismo de seguridad de PostgreSQL que filtra rows de tablas según políticas. GLIT implementa RLS con middleware, pero tiene vulnerabilidad SQL injection detectada (Sprint 0).

---

## S

### Sanitización
Proceso de remover información sensible (ej: respuestas correctas) de ejercicios antes de enviarlos al frontend. Implementado en `sanitizeExercise()` utility.

### Schema
Organización lógica de base de datos. GLIT usa 11 schemas:
- `educational_content`: Módulos y ejercicios
- `progress_tracking`: Avance de estudiantes
- `gamification_system`: Rangos, coins, achievements
- `auth_management`: Usuarios y sesiones
- `social_features`: Amigos y guilds (parcial)
- Y otros 6...

### Score (Puntuación)
Resultado numérico (0-100) que mide desempeño en un ejercicio. Componentes:
- **Base Score:** Precisión de respuestas
- **Time Bonus:** Por velocidad
- **Accuracy Bonus:** Por alta precisión (>90%)
- **Penalties:** Por hints, tiempo extra, etc.
- **Total Score:** Suma de componentes

### Scoring Service
Servicio backend que calcula puntuaciones finales aplicando multiplicadores, bonuses y penalties. Core del sistema de rewards de GLIT.

### Sprint
Período de desarrollo intensivo (1-2 semanas) con objetivos específicos. Roadmap de GLIT incluye 5 sprints (Sprint 0 a Sprint 4) para llegar a production-ready.

### SQL Injection
Vulnerabilidad de seguridad donde código SQL malicioso se inyecta en queries. Detectado en RLS middleware de GLIT (CVSS 8.2); corrección urgente requerida (Sprint 0).

### Stack Tecnológico
Conjunto de tecnologías usadas en la plataforma:
- **Frontend:** React 19, TypeScript, Tailwind CSS, Framer Motion
- **Backend:** Node.js, Express, TypeScript, PostgreSQL
- **Tools:** Zod, Zustand, Vite

### Streak (Racha)
Días consecutivos de actividad en la plataforma. Rewards: +2 ML Coins × streak days. Métricas: `current_streak`, `longest_streak`.

### Supabase
Plataforma backend-as-a-service mencionada 200+ veces en documentación legacy pero **NO usada** en GLIT. Causa confusión; documentación debe actualizarse (Sprint post-producción).

---

## T

### Tailwind CSS
Framework de CSS utility-first usado para estilos en GLIT. Versión 4.

### Tenant
Cliente de una plataforma multi-tenant. En GLIT: cada escuela/institución es un tenant con datos aislados vía `tenant_id`.

### TikTok UI
Interfaz de usuario inspirada en TikTok con scroll/swipe vertical entre contenidos. Implementado en mecánica "Quiz TikTok" del Módulo 4.

### Trigger (Disparador)
Función de base de datos que se ejecuta automáticamente en respuesta a eventos (INSERT, UPDATE, DELETE). GLIT usa trigger `trg_update_user_stats_on_exercise` para actualizar ML Coins y XP, pero NO está documentado en código (BUG crítico).

### TypeScript
Superset de JavaScript con tipado estático. Usado en 100% del código frontend y backend de GLIT. Versión 5.9.

---

## U

### User Stats
Tabla central `gamification_system.user_stats` que almacena métricas agregadas de cada estudiante:
- `ml_coins`, `total_xp`
- `current_rank`, `current_streak`
- `modules_completed`, `average_score`
- `achievements_earned`, `exercises_completed`

---

## V

### Validación Server-side
Principio de seguridad donde todas las respuestas de ejercicios se validan en el backend, no en el frontend. Implementado en GLIT con `validateAnswers()` en `exercises.service.ts`.

### Vista Materializada
Tabla de base de datos que almacena resultados de una query compleja para mejorar performance. GLIT usa vistas materializadas para leaderboards (30x más rápido).

---

## W

### WebSocket
Protocolo de comunicación bidireccional en tiempo real. GLIT usa WebSocket para chat en vivo (Debate Digital) y notificaciones push.

### Whisper
Modelo de AI de OpenAI para transcripción de audio. Planeado para integración en mecánica "Podcast Argumentativo" (actualmente mock).

---

## X

### XP (Experience Points)
Ver **Experience Points**.

### XSS (Cross-Site Scripting)
Vulnerabilidad de seguridad donde código JavaScript malicioso se inyecta en páginas web. Detectado en Content Editor de GLIT (CVSS 6.9); requiere sanitización con DOMPurify (Sprint 0).

---

## Z

### Zod
Librería de validación de esquemas TypeScript-first. Usada en GLIT para validar estructuras de contenido de ejercicios (`*Schemas.ts` files).

### Zustand
Librería de gestión de estado para React. GLIT usa 10+ stores Zustand para economía, rangos, achievements, leaderboards, etc. Más ligero que Redux.

---

## SÍMBOLOS Y ACRÓNIMOS

### API
Application Programming Interface

### B2B2C
Business-to-Business-to-Consumer (modelo de negocio multi-tenant)

### CRON
Comando/servicio de Unix para ejecutar tareas programadas (ej: reset de streaks diarios)

### CRUD
Create, Read, Update, Delete

### CVSS
Common Vulnerability Scoring System (escala 0-10 para severidad de vulnerabilidades)

### DDL
Data Definition Language (SQL para crear tablas, schemas)

### E2E
End-to-End (testing de flujo completo de usuario)

### GDPR
General Data Protection Regulation (regulación europea de protección de datos)

### HTTP
Hypertext Transfer Protocol

### HTTPS
HTTP Secure

### IDOR
Insecure Direct Object Reference

### JWT
JSON Web Token

### LATAM
Latinoamérica

### LGPD
Lei Geral de Proteção de Dados (ley brasileña de protección de datos)

### ML
Machine Learning (en contexto de "ML Coins")

### MVC
Model-View-Controller (patrón de arquitectura)

### MVP
Minimum Viable Product

### NPS
Net Promoter Score

### OWASP
Open Web Application Security Project

### P0, P1, P2, P3
Niveles de prioridad (P0 = crítico, P3 = bajo)

### REST
Representational State Transfer

### ROI
Return on Investment

### RLS
Row Level Security

### SQL
Structured Query Language

### STEM
Science, Technology, Engineering, Mathematics

### TTL
Time To Live (tiempo de expiración de cache)

### UI
User Interface

### URL
Uniform Resource Locator

### UX
User Experience

### WCAG
Web Content Accessibility Guidelines

### WebSocket
Protocolo de comunicación bidireccional

### XP
Experience Points

### XSS
Cross-Site Scripting

---

## TÉRMINOS CULTURALES Y EDUCATIVOS

### Civilización Maya
Civilización mesoamericana precolombina conocida por avances en matemáticas, astronomía, arquitectura y sistema de escritura jeroglífica. Base cultural para sistema de rangos de GLIT.

### Comprensión Lectora
Habilidad de entender, interpretar, analizar y evaluar textos escritos. GLIT trabaja 5 dimensiones: literal, inferencial, crítica, digital, producción.

### Gamificación Educativa
Aplicación de mecánicas de juego en contextos educativos para aumentar motivación, engagement y aprendizaje. GLIT gamifica mediante rangos, economía virtual, logros y competencias.

### Pedagogía Digital
Ciencia de enseñar y aprender usando tecnologías digitales. GLIT implementa pedagogía digital mediante mecánicas interactivas, feedback inmediato, y personalización por nivel.

### Pensamiento Crítico
Habilidad de analizar, evaluar y sintetizar información de manera objetiva. Objetivo central del Módulo 3 de GLIT.

---

**Documento preparado por:** Equipo de Documentación Técnica
**Fecha:** Octubre 2025
**Versión:** 1.0
**Total de términos definidos:** 150+

**Fuentes:**
- Análisis técnicos ciclos 1-3
- Documentación de módulos educativos
- Documentación de sistema de gamificación
- Código fuente backend y frontend
- Estándares de industria (OWASP, WCAG, etc.)
