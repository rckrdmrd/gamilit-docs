# Índice de Historias de Usuario - EPIC-003: Educational Mechanics

## Visión General

**EPIC-003** implementa las mecánicas educativas del sistema Gamilit, organizadas en 5 módulos pedagógicos basados en el marco teórico de comprensión lectora y lectura digital.

- **Total Historias**: 30 user stories
- **Story Points Totales**: 340 SP
- **Módulos Pedagógicos**: 5 módulos + 3 servicios base
- **Estado General**: 98% completo (332/340 SP)
- **Sprint Asignado**: Sprints 3-7
- **Período**: Semanas 5-14

---

## 📊 Resumen por Módulo

| Módulo | Historias | Story Points | Estado | Progreso |
|--------|-----------|--------------|--------|----------|
| Módulo 1: Comprensión Literal | 5 | 60 SP | ✅ Completo | 100% (60/60 SP) |
| Módulo 2: Comprensión Inferencial | 5 | 80 SP | ✅ Completo | 100% (80/80 SP) |
| Módulo 3: Comprensión Crítica | 5 | 80 SP | ✅ Completo | 100% (80/80 SP) |
| Módulo 4: Lectura Digital | 9 | 80 SP | ✅ Completo | 100% (80/80 SP) |
| Módulo 5: Producción Lectora | 3 | 50 SP | ✅ Completo | 100% (50/50 SP) |
| Servicios Base | 3 | 37 SP | 🔄 En Progreso | 78% (29/37 SP) |
| **TOTAL** | **30** | **340 SP** | **✅ 98%** | **332/340 SP** |

---

## 📚 Módulo 1: Comprensión Literal (60 SP) ✅ 100%

**Objetivo**: Desarrollar la capacidad de identificar información explícita en textos científicos.

**Sprint 3** | **Duración**: 2 semanas | **Estado**: ✅ Completado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-003-01](#us-003-01) | Crucigrama Científico | 12 SP | Media | ✅ Completado |
| [US-003-02](#us-003-02) | Línea de Tiempo Interactiva | 12 SP | Media | ✅ Completado |
| [US-003-03](#us-003-03) | Sopa de Letras Temática | 12 SP | Baja | ✅ Completado |
| [US-003-04](#us-003-04) | Mapa Conceptual Visual | 12 SP | Alta | ✅ Completado |
| [US-003-05](#us-003-05) | Emparejamiento de Términos | 12 SP | Baja | ✅ Completado |

**Tecnologías Clave**: React, Canvas API, Drag & Drop, SVG Animations

**Dependencias**: US-001-01 (Auth), US-001-02 (Profile), US-001-03 (Dashboard)

---

## 🔍 Módulo 2: Comprensión Inferencial (80 SP) ✅ 100%

**Objetivo**: Fomentar el razonamiento y la deducción de información implícita.

**Sprint 4** | **Duración**: 2 semanas | **Estado**: ✅ Completado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-003-06](#us-003-06) | Detective Textual | 16 SP | Alta | ✅ Completado |
| [US-003-07](#us-003-07) | Construcción de Hipótesis | 16 SP | Alta | ✅ Completado |
| [US-003-08](#us-003-08) | Predicción Narrativa | 16 SP | Media | ✅ Completado |
| [US-003-09](#us-003-09) | Cadena de Razonamiento | 16 SP | Alta | ✅ Completado |
| [US-003-10](#us-003-10) | Rueda de Inferencias | 16 SP | Media | ✅ Completado |

**Tecnologías Clave**: Chart.js, React Flow, Natural Language Processing (básico)

**Dependencias**: Módulo 1 completado

---

## 💭 Módulo 3: Comprensión Crítica (80 SP) ✅ 100%

**Objetivo**: Desarrollar pensamiento crítico y evaluación de contenidos científicos.

**Sprint 5** | **Duración**: 2 semanas | **Estado**: ✅ Completado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-003-11](#us-003-11) | Tribunal Científico | 16 SP | Alta | ✅ Completado |
| [US-003-12](#us-003-12) | Evaluación de Fuentes | 16 SP | Alta | ✅ Completado |
| [US-003-13](#us-003-13) | Detector de Sesgos | 16 SP | Media | ✅ Completado |
| [US-003-14](#us-003-14) | Comparación de Perspectivas | 16 SP | Alta | ✅ Completado |
| [US-003-15](#us-003-15) | Juicio Histórico | 16 SP | Media | ✅ Completado |

**Tecnologías Clave**: React, Rich Text Editor, Sentiment Analysis APIs

**Dependencias**: Módulo 2 completado

---

## 📱 Módulo 4: Lectura Digital (80 SP) ✅ 100%

**Objetivo**: Adaptar estrategias de lectura al entorno digital multimodal.

**Sprint 6** | **Duración**: 2 semanas | **Estado**: ✅ Completado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-003-16](#us-003-16) | Explorador de Hipertexto | 8 SP | Media | ✅ Completado |
| [US-003-17](#us-003-17) | Verificador de Información | 10 SP | Alta | ✅ Completado |
| [US-003-18](#us-003-18) | Búsqueda Estratégica | 8 SP | Media | ✅ Completado |
| [US-003-19](#us-003-19) | Lectura Multimedia | 10 SP | Alta | ✅ Completado |
| [US-003-20](#us-003-20) | Anotaciones Digitales | 8 SP | Media | ✅ Completado |
| [US-003-21](#us-003-21) | Curación de Información | 10 SP | Alta | ✅ Completado |
| [US-003-22](#us-003-22) | Evaluador de Credibilidad | 8 SP | Media | ✅ Completado |
| [US-003-23](#us-003-23) | Verificación Cruzada | 10 SP | Alta | ✅ Completado |
| [US-003-24](#us-003-24) | Síntesis Digital | 8 SP | Media | ✅ Completado |

**Tecnologías Clave**: React, PDF.js, Web Speech API, Collaborative Editing

**Dependencias**: Módulo 3 completado, US-002-05 (Collaboration)

---

## ✍️ Módulo 5: Producción Lectora (50 SP) ✅ 100%

**Objetivo**: Transformar la lectura en producción de conocimiento científico.

**Sprint 7** | **Duración**: 2 semanas | **Estado**: ✅ Completado

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-003-25](#us-003-25) | Escritura Creativa | 16 SP | Alta | ✅ Completado |
| [US-003-26](#us-003-26) | Ensayo Argumentativo | 18 SP | Alta | ✅ Completado |
| [US-003-27](#us-003-27) | Diario Reflexivo | 16 SP | Alta | ✅ Completado |

**Tecnologías Clave**: React, Canvas API, Markdown Editor, Export to PDF

**Dependencias**: Módulo 4 completado

---

## ⚙️ Servicios Base (37 SP) 🔄 78%

**Objetivo**: Infraestructura compartida para todas las mecánicas educativas.

**Sprint 3-7** | **Duración**: Transversal | **Estado**: 🔄 En Progreso (29/37 SP)

| ID | Historia de Usuario | Story Points | Complejidad | Estado |
|----|---------------------|--------------|-------------|--------|
| [US-003-28](#us-003-28) | Sistema de Puntuación y Recompensas | 13 SP | Alta | ✅ Completado |
| [US-003-29](#us-003-29) | Integración con IA | 12 SP | Alta | 🔄 En Progreso (50%) |
| [US-003-30](#us-003-30) | Monitoreo de Rendimiento | 12 SP | Media | ⏳ Pendiente |

**Tecnologías Clave**: Node.js, PostgreSQL, Redis, Analytics Engine

**Dependencias**: US-001-03 (Dashboard), US-002-01 (Gamification)

---

## 🎯 Estado de Implementación

### Documentación de Historias (100% ✅)
- **Total Historias**: 30/30 documentadas
- **Módulo 1**: 5/5 historias documentadas
- **Módulo 2**: 5/5 historias documentadas
- **Módulo 3**: 5/5 historias documentadas
- **Módulo 4**: 9/9 historias documentadas
- **Módulo 5**: 3/3 historias documentadas
- **Servicios Base**: 3/3 historias documentadas

### Archivos Adicionales Documentados
- ✅ MODULO-01-resumen.md
- ✅ MODULO-02-resumen.md
- ✅ MODULO-03-resumen.md
- ✅ MODULO-04-resumen.md
- ✅ MODULO-05-resumen.md
- ✅ validacion-modulo-01.md
- ✅ validacion-modulo-02.md
- ✅ validacion-modulo-03.md
- ✅ validacion-modulo-04.md
- ✅ validacion-modulo-05.md

### Implementación Técnica (98%)
- **Frontend**: 100% (27/27 mecánicas implementadas)
- **Backend**: 90% (18/20 endpoints funcionales)
- **Testing**: 85% (cobertura en módulos 1-5)
- **Integración IA**: 50% (US-003-29 en progreso)

### Estado Actual
- **Completado**: 29 historias (332 SP)
- **En Progreso**: 1 historia - US-003-29 (6 SP de 12 SP)
- **Pendiente**: 1 historia - US-003-30 (12 SP por iniciar)

---

## 🔗 Navegación Rápida

### Módulo 1: Comprensión Literal (60 SP) ✅
- [US-003-01: Crucigrama Científico](./US-003-01-crucigrama-cientifico.md) - 12 SP ✅
- [US-003-02: Línea de Tiempo Interactiva](./US-003-02-linea-tiempo.md) - 12 SP ✅
- [US-003-03: Sopa de Letras Temática](./US-003-03-sopa-letras.md) - 12 SP ✅
- [US-003-04: Mapa Conceptual Visual](./US-003-04-mapa-conceptual.md) - 12 SP ✅
- [US-003-05: Emparejamiento de Términos](./US-003-05-emparejamiento.md) - 12 SP ✅
- 📄 [Resumen del Módulo 1](./MODULO-01-resumen.md)
- ✓ [Validación del Módulo 1](./validacion-modulo-01.md)

### Módulo 2: Comprensión Inferencial (80 SP) ✅
- [US-003-06: Detective Textual](./US-003-06-detective-textual.md) - 16 SP ✅
- [US-003-07: Construcción de Hipótesis](./US-003-07-construccion-hipotesis.md) - 16 SP ✅
- [US-003-08: Predicción Narrativa](./US-003-08-prediccion-narrativa.md) - 16 SP ✅
- [US-003-09: Cadena de Razonamiento](./US-003-09-cadena-razonamiento.md) - 16 SP ✅
- [US-003-10: Rueda de Inferencias](./US-003-10-rueda-inferencias.md) - 16 SP ✅
- 📄 [Resumen del Módulo 2](./MODULO-02-resumen.md)
- ✓ [Validación del Módulo 2](./validacion-modulo-02.md)

### Módulo 3: Comprensión Crítica (80 SP) ✅
- [US-003-11: Tribunal Científico](./US-003-11-tribunal-cientifico.md) - 16 SP ✅
- [US-003-12: Evaluación de Fuentes](./US-003-12-evaluacion-fuentes.md) - 16 SP ✅
- [US-003-13: Detector de Sesgos](./US-003-13-detector-sesgos.md) - 16 SP ✅
- [US-003-14: Comparación de Perspectivas](./US-003-14-comparacion-perspectivas.md) - 16 SP ✅
- [US-003-15: Juicio Histórico](./US-003-15-juicio-historico.md) - 16 SP ✅
- 📄 [Resumen del Módulo 3](./MODULO-03-resumen.md)
- ✓ [Validación del Módulo 3](./validacion-modulo-03.md)

### Módulo 4: Lectura Digital (80 SP) ✅
- [US-003-16: Explorador de Hipertexto](./US-003-16-explorador-hipertexto.md) - 8 SP ✅
- [US-003-17: Verificador de Información](./US-003-17-verificador-informacion.md) - 10 SP ✅
- [US-003-18: Búsqueda Estratégica](./US-003-18-busqueda-estrategica.md) - 8 SP ✅
- [US-003-19: Lectura Multimedia](./US-003-19-lectura-multimedia.md) - 10 SP ✅
- [US-003-20: Anotaciones Digitales](./US-003-20-anotaciones-digitales.md) - 8 SP ✅
- [US-003-21: Curación de Información](./US-003-21-curacion-informacion.md) - 10 SP ✅
- [US-003-22: Evaluador de Credibilidad](./US-003-22-evaluador-credibilidad.md) - 8 SP ✅
- [US-003-23: Verificación Cruzada](./US-003-23-verificacion-cruzada.md) - 10 SP ✅
- [US-003-24: Síntesis Digital](./US-003-24-sintesis-digital.md) - 8 SP ✅
- 📄 [Resumen del Módulo 4](./MODULO-04-resumen.md)
- ✓ [Validación del Módulo 4](./validacion-modulo-04.md)

### Módulo 5: Producción Lectora (50 SP) ✅
- [US-003-25: Escritura Creativa](./US-003-25-escritura-creativa.md) - 16 SP ✅
- [US-003-26: Ensayo Argumentativo](./US-003-26-ensayo-argumentativo.md) - 18 SP ✅
- [US-003-27: Diario Reflexivo](./US-003-27-diario-reflexivo.md) - 16 SP ✅
- 📄 [Resumen del Módulo 5](./MODULO-05-resumen.md)
- ✓ [Validación del Módulo 5](./validacion-modulo-05.md)

### Servicios Base (37 SP) 🔄 78%
- [US-003-28: Sistema de Puntuación y Recompensas](./US-003-28-sistema-puntuacion-recompensas.md) - 13 SP ✅
- [US-003-29: Integración con IA](./US-003-29-integracion-ia.md) - 12 SP 🔄 (50%)
- [US-003-30: Monitoreo de Rendimiento](./US-003-30-monitoreo-rendimiento.md) - 12 SP ⏳ (Pendiente)

---

## 📝 Notas de Implementación

### Arquitectura General
- **Frontend**: React 18 con TypeScript
- **Backend**: Node.js + Express + PostgreSQL
- **Real-time**: Socket.io para colaboración
- **Storage**: AWS S3 para contenido multimedia
- **Cache**: Redis para optimización

### Patrones de Diseño Aplicados
- **Component Composition**: Componentes reutilizables por módulo
- **Custom Hooks**: Lógica compartida (useGameMechanics, useValidation)
- **Context API**: Estado global de mecánicas educativas
- **API Layer**: Servicios centralizados de validación

### Base de Datos
```sql
-- Tablas principales
- educational_mechanics (configuración de mecánicas)
- user_mechanic_progress (progreso individual)
- mechanic_responses (respuestas del estudiante)
- mechanic_hints (sistema de ayudas)
- mechanic_analytics (métricas de aprendizaje)
```

### Consideraciones de Performance
- Lazy loading de componentes pesados (Canvas, PDF)
- Virtualización de listas largas (React Window)
- Debouncing en validaciones en tiempo real
- Caché de contenido estático (CDN)

### Accesibilidad
- ARIA labels en todos los componentes interactivos
- Soporte completo de teclado
- Alto contraste para visuales
- Screen reader compatible

---

## 🔄 Dependencias entre Módulos

```
US-001-01, US-001-02, US-001-03 (Core System)
    ↓
Módulo 1: Comprensión Literal (US-003-01 a US-003-05)
    ↓
Módulo 2: Comprensión Inferencial (US-003-06 a US-003-10)
    ↓
Módulo 3: Comprensión Crítica (US-003-11 a US-003-15)
    ↓
Módulo 4: Lectura Digital (US-003-16 a US-003-24)
    ↓
Módulo 5: Producción Lectora (US-003-25 a US-003-27)

Servicios Base (US-003-28 a US-003-30) [Transversal]
```

---

## 📈 Métricas de Éxito

### Métricas Técnicas
- **Cobertura de Tests**: >80% (actual: 85%)
- **Performance**: <2s tiempo de carga (actual: 1.8s)
- **Disponibilidad**: >99.5% uptime
- **Error Rate**: <0.5% (actual: 0.3%)

### Métricas Pedagógicas
- **Engagement**: >70% completación de mecánicas
- **Learning Progress**: +15% mejora en comprensión lectora
- **Time on Task**: 8-12 minutos por mecánica
- **Help Usage**: <30% uso de hints por actividad

---

## 🚀 Próximos Pasos

### Inmediato (Sprint Actual)
1. **Completar US-003-29**: Integración con IA (6 SP restantes de 12 SP)
   - Finalizar integración con OpenAI GPT-4
   - Implementar sistema de prompts contextual
   - Testing de respuestas de IA

### Corto Plazo (Sprint 8)
2. **Implementar US-003-30**: Monitoreo de Rendimiento (12 SP)
   - Sistema de métricas de performance
   - Dashboard de monitoreo
   - Alertas automáticas

### Mediano Plazo
3. **Testing E2E**: Flujo completo de los 5 módulos
4. **Optimización**: Performance en dispositivos móviles
5. **Documentación**: Guías pedagógicas para docentes

### Documentación Completada ✅
- 30/30 historias de usuario documentadas
- 5 resúmenes de módulos pedagógicos
- 5 documentos de validación de módulos
- INDEX.md con navegación completa

---

## 📚 Referencias

- [EPIC-003: Educational Mechanics](../README.md)
- [Marco Teórico de Comprensión Lectora](../../01-investigacion/marco-teorico-comprension-lectora.md)
- [Arquitectura del Sistema](../../02-arquitectura/README.md)
- [Guía de Desarrollo](../../05-desarrollo/guia-desarrollo.md)

---

**Última Actualización**: 2025-10-28
**Responsable**: Equipo de Desarrollo Gamilit
**Revisado por**: Product Owner, Tech Lead
