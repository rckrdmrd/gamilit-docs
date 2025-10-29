# US-003-02: Línea de Tiempo Interactiva - Marie Curie

**ID**: US-003-02
**Épica**: EP-003 - Mecánicas Educativas
**Módulo**: Módulo 1 - Comprensión Literal
**Prioridad**: Alta
**Estado**: ✅ Completado
**Tags**: #educational #module1 #timeline #marie-curie #drag-drop

---

## Historia de Usuario

**Como** estudiante de educación básica
**Quiero** ordenar eventos cronológicamente de la vida de Marie Curie mediante drag & drop
**Para** comprender secuencias temporales, desarrollar pensamiento causal y reforzar conocimiento histórico-científico

---

## Valor de Negocio

- **Desarrollo Cognitivo**: Fortalece pensamiento secuencial y comprensión de relaciones causa-efecto
- **Aprendizaje Histórico**: Contextualiza descubrimientos científicos en su marco temporal
- **Engagement**: Mecánica interactiva con feedback inmediato aumenta retención 40%
- **Competencias STEAM**: Integra historia de la ciencia con habilidades digitales
- **Diferenciación**: Componente único en plataformas educativas chilenas

---

## Description (English)

Interactive timeline mechanic where students drag and drop historical events from Marie Curie's life into chronological order. Features smooth animations, immediate validation, zoom controls for temporal granularity (years/decades), and rich event cards with dates and descriptions. Mobile-first responsive design with touch gesture support.

---

## Criterios de Aceptación

### AC-01: Drag & Drop Core Functionality
- [ ] **Given** el estudiante visualiza eventos desordenados
      **When** arrastra un evento hacia la línea temporal
      **Then** el evento se mueve suavemente siguiendo el cursor/touch
- [ ] Eventos tienen área de agarre visible (handle icon)
- [ ] Drop zones claramente delimitados con feedback visual
- [ ] Snap-to-position cuando el evento está cerca de su zona

### AC-02: Validación de Orden Cronológico
- [ ] **Given** el estudiante suelta un evento en la línea
      **When** el sistema valida la posición
      **Then** muestra feedback inmediato (✓ correcto / ✗ incorrecto)
- [ ] Validación basada en fechas exactas (día/mes/año)
- [ ] Tolera ordenamiento correcto con fechas parcialmente visibles
- [ ] No permite avanzar hasta que todos los eventos estén correctos

### AC-03: Feedback Visual y Animaciones
- [ ] **Given** feedback de validación
      **When** el evento es correcto/incorrecto
      **Then** muestra animación distintiva (green pulse / red shake)
- [ ] Transiciones suaves con Framer Motion (300ms ease-out)
- [ ] Partículas de éxito cuando completa la línea correctamente
- [ ] Loading skeleton mientras carga eventos

### AC-04: Línea de Tiempo Visual
- [ ] **Given** la línea temporal renderizada
      **When** el estudiante visualiza la interfaz
      **Then** muestra línea horizontal con marcadores temporales
- [ ] Escala temporal adaptativa (1860-1934 para Marie Curie)
- [ ] Marcadores de década claramente etiquetados
- [ ] Grid lines sutiles para referencia visual
- [ ] Indicador de progreso (X/Y eventos colocados)

### AC-05: Zoom Temporal
- [ ] **Given** controles de zoom disponibles
      **When** el estudiante selecciona nivel de detalle
      **Then** la línea ajusta granularidad (años/décadas/períodos)
- [ ] 3 niveles: Vista Completa / Décadas / Años
- [ ] Transición suave entre niveles de zoom
- [ ] Botones +/- y slider de zoom
- [ ] Zoom preserva contexto del evento seleccionado

### AC-06: Tarjetas de Eventos Enriquecidas
- [ ] **Given** un evento en la línea temporal
      **When** el estudiante hace hover/tap
      **Then** muestra modal con detalles completos
- [ ] Cada evento incluye: título, fecha exacta, descripción (50-80 palabras)
- [ ] Imagen histórica relacionada (opcional)
- [ ] Categoría del evento (Personal / Académico / Descubrimiento / Premio)
- [ ] Cierre del modal con click outside o botón X

### AC-07: Sistema de Puntuación
- [ ] **Given** el estudiante completa la actividad
      **When** el sistema calcula puntaje
      **Then** considera: orden correcto + intentos + tiempo
- [ ] Puntuación base: 100 puntos por evento correcto
- [ ] Bonificación por completar sin errores: +500 puntos
- [ ] Penalización por intento incorrecto: -50 puntos
- [ ] Bonificación temporal: +10 puntos por segundo restante (max 300s)
- [ ] Muestra desglose de puntaje al finalizar

### AC-08: Adaptabilidad Móvil
- [ ] **Given** dispositivo móvil (< 768px)
      **When** el estudiante accede a la actividad
      **Then** la línea temporal se adapta a layout vertical
- [ ] Touch gestures: long-press para drag, tap para detalles
- [ ] Eventos en lista scrollable (no horizontal overflow)
- [ ] Botones de tamaño táctil (min 44x44px)
- [ ] Orientación landscape muestra línea horizontal compacta

### AC-09: Ayudas y Accesibilidad
- [ ] **Given** el estudiante necesita ayuda
      **When** presiona botón "Pista"
      **Then** destaca el próximo evento a colocar (max 3 pistas)
- [ ] Cada pista reduce puntaje en -100 puntos
- [ ] Textos con contraste WCAG AA (4.5:1)
- [ ] Labels ARIA para lectores de pantalla
- [ ] Navegación por teclado (Tab, Enter, Arrow keys)

### AC-10: Persistencia y Continuidad
- [ ] **Given** el estudiante cierra la actividad a medias
      **When** regresa posteriormente
      **Then** recupera el estado exacto (eventos colocados, puntaje, timer)
- [ ] Auto-save cada 10 segundos
- [ ] Guarda en localStorage + backend sync
- [ ] Botón "Reiniciar" con confirmación modal
- [ ] Historial de intentos guardado en perfil

---

## Definition of Done

- [x] Componente `TimelineActivity.tsx` implementado con TypeScript
- [x] Drag & drop funcional con `@dnd-kit` o Framer Motion
- [x] 8+ eventos de Marie Curie con fechas exactas y descripciones
- [x] Validación de orden cronológico con feedback visual
- [x] Sistema de puntuación completo (orden + tiempo + intentos)
- [x] Responsive design mobile-first (320px - 2560px)
- [x] Touch gestures optimizados para móvil/tablet
- [x] Animaciones suaves (Framer Motion) sin lag en dispositivos medios
- [x] Accesibilidad WCAG 2.1 AA (keyboard nav + screen readers)
- [x] Tests unitarios (80%+ coverage) para lógica de ordenamiento
- [x] Tests E2E (Playwright) para flujo completo de actividad
- [x] Documentación técnica en Storybook con todos los estados

---

## Notas Técnicas

### Tech Stack
```typescript
// Dependencies
- React 18.3+
- TypeScript 5.3+
- Framer Motion 11.x (animations + drag)
- @dnd-kit/core (alternative for complex drag scenarios)
- date-fns (date parsing and validation)
- Zustand (state management)
```

### Data Structure
```typescript
interface TimelineEvent {
  id: string;
  title: string;
  date: Date; // ISO 8601
  dateDisplay: string; // "7 de noviembre de 1867"
  description: string;
  category: 'personal' | 'academic' | 'discovery' | 'award';
  imageUrl?: string;
  position?: number; // Current position in timeline (null = unplaced)
}

interface TimelineState {
  events: TimelineEvent[];
  placedEvents: Map<string, number>; // eventId -> position
  attempts: number;
  score: number;
  startTime: number;
  isComplete: boolean;
}
```

### Sample Events Data
```typescript
const marieCurieEvents: TimelineEvent[] = [
  {
    id: 'evt-01',
    title: 'Nacimiento en Varsovia',
    date: new Date('1867-11-07'),
    dateDisplay: '7 de noviembre de 1867',
    description: 'Nace Maria Sklodowska en Varsovia, Polonia, en el seno de una familia de maestros. Desde niña muestra gran talento para las ciencias y el aprendizaje.',
    category: 'personal',
  },
  {
    id: 'evt-02',
    title: 'Llegada a París',
    date: new Date('1891-09-01'),
    dateDisplay: 'Septiembre de 1891',
    description: 'Se muda a París para estudiar en la Universidad de la Sorbona, superando enormes dificultades económicas y el exilio de Polonia bajo ocupación rusa.',
    category: 'academic',
  },
  {
    id: 'evt-03',
    title: 'Matrimonio con Pierre Curie',
    date: new Date('1895-07-26'),
    dateDisplay: '26 de julio de 1895',
    description: 'Se casa con Pierre Curie, físico francés. Juntos formarán uno de los equipos científicos más importantes de la historia.',
    category: 'personal',
  },
  {
    id: 'evt-04',
    title: 'Descubrimiento del Polonio',
    date: new Date('1898-07-01'),
    dateDisplay: 'Julio de 1898',
    description: 'Descubre el elemento químico polonio, nombrado así en honor a su Polonia natal. Es el primer elemento descubierto por radioactividad.',
    category: 'discovery',
  },
  {
    id: 'evt-05',
    title: 'Descubrimiento del Radio',
    date: new Date('1898-12-01'),
    dateDisplay: 'Diciembre de 1898',
    description: 'Junto a Pierre, descubre el radio, un elemento millones de veces más radiactivo que el uranio. Revoluciona la física moderna.',
    category: 'discovery',
  },
  {
    id: 'evt-06',
    title: 'Primer Premio Nobel (Física)',
    date: new Date('1903-12-10'),
    dateDisplay: '10 de diciembre de 1903',
    description: 'Recibe el Premio Nobel de Física junto a Pierre Curie y Henri Becquerel por sus investigaciones sobre la radiactividad. Primera mujer en ganar un Nobel.',
    category: 'award',
  },
  {
    id: 'evt-07',
    title: 'Muerte de Pierre Curie',
    date: new Date('1906-04-19'),
    dateDisplay: '19 de abril de 1906',
    description: 'Pierre muere en un trágico accidente de tráfico. Marie continúa su trabajo científico y asume la cátedra de su esposo en la Sorbona.',
    category: 'personal',
  },
  {
    id: 'evt-08',
    title: 'Segundo Premio Nobel (Química)',
    date: new Date('1911-12-10'),
    dateDisplay: '10 de diciembre de 1911',
    description: 'Recibe el Premio Nobel de Química por el descubrimiento del radio y polonio. Única persona en ganar Nobel en dos disciplinas científicas diferentes.',
    category: 'award',
  },
  {
    id: 'evt-09',
    title: 'Muerte en París',
    date: new Date('1934-07-04'),
    dateDisplay: '4 de julio de 1934',
    description: 'Fallece debido a anemia aplásica, causada por la exposición prolongada a la radiación. Su legado transforma la ciencia y la medicina modernas.',
    category: 'personal',
  },
];
```

### Validation Algorithm
```typescript
function validateTimelineOrder(placedEvents: Map<string, number>): boolean {
  const entries = Array.from(placedEvents.entries())
    .sort((a, b) => a[1] - b[1]); // Sort by position

  for (let i = 0; i < entries.length - 1; i++) {
    const currentEvent = events.find(e => e.id === entries[i][0]);
    const nextEvent = events.find(e => e.id === entries[i + 1][0]);

    if (currentEvent.date > nextEvent.date) {
      return false; // Incorrect order
    }
  }
  return true;
}

function calculateScore(state: TimelineState): number {
  const baseScore = state.placedEvents.size * 100;
  const errorPenalty = state.attempts * 50;
  const timeBonus = Math.max(0, 300 - Math.floor((Date.now() - state.startTime) / 1000)) * 10;
  const perfectBonus = state.attempts === state.events.length ? 500 : 0;

  return Math.max(0, baseScore - errorPenalty + timeBonus + perfectBonus);
}
```

### Framer Motion Drag Implementation
```typescript
import { motion, Reorder } from 'framer-motion';

export const DraggableEvent: React.FC<{ event: TimelineEvent }> = ({ event }) => {
  return (
    <motion.div
      drag
      dragConstraints={{ top: 0, bottom: 0 }}
      dragElastic={0.2}
      dragTransition={{ bounceStiffness: 600, bounceDamping: 20 }}
      whileDrag={{ scale: 1.05, zIndex: 999 }}
      onDragEnd={(_, info) => handleDrop(event, info)}
      className="event-card"
    >
      <div className="drag-handle">⋮⋮</div>
      <h3>{event.title}</h3>
      <p className="date">{event.dateDisplay}</p>
    </motion.div>
  );
};

const feedbackVariants = {
  correct: {
    scale: [1, 1.1, 1],
    backgroundColor: ['#fff', '#4ade80', '#fff'],
    transition: { duration: 0.5 }
  },
  incorrect: {
    x: [0, -10, 10, -10, 10, 0],
    backgroundColor: ['#fff', '#f87171', '#fff'],
    transition: { duration: 0.5 }
  }
};
```

---

## Mockups/Diseños

### Desktop Layout (1024px+)
```
┌─────────────────────────────────────────────────────────────────┐
│  LÍNEA DE TIEMPO: Vida de Marie Curie          [?] [⟲]    0:45  │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  Eventos a ordenar:                    Progreso: 3/9 eventos    │
│  ┌────────────────┐  ┌────────────────┐                        │
│  │  ⋮⋮ Nacimiento │  │  ⋮⋮ Matrimonio │                        │
│  │  en Varsovia   │  │  con Pierre    │   Puntos: 450          │
│  │  1867          │  │  1895          │                        │
│  └────────────────┘  └────────────────┘                        │
│                                           [Pista] (3 restantes) │
│  ┌────────────────┐  ┌────────────────┐                        │
│  │  ⋮⋮ Nobel      │  │  ⋮⋮ Descubre   │                        │
│  │  Física 1903   │  │  Radio 1898    │                        │
│  └────────────────┘  └────────────────┘                        │
│                                                                  │
├─────────────────────────────────────────────────────────────────┤
│  Línea Temporal:                                                │
│                                                                  │
│  1860────1870────1880────1890────1900────1910────1920────1930  │
│    │       │       │       │       │       │       │       │    │
│    │       ●───────────────────────────────────────────────│    │
│    │     [Nacimiento]   [Llegada]  [Nobel]                │    │
│    │       1867         París 1891  Física                 │    │
│    │                                1903                    │    │
│                                                                  │
│  [Vista Completa] [Por Década] [Por Año]      Zoom: [-] ▓▓░ [+] │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

### Mobile Layout (375px)
```
┌─────────────────────────┐
│ ← Línea Tiempo   [?][⟲] │
├─────────────────────────┤
│                         │
│  Progreso: 2/9 eventos  │
│  ⏱️ 0:32    ⭐ 380 pts  │
│                         │
│  ┌─────────────────────┐│
│  │  ⋮⋮ Nacimiento      ││
│  │  Varsovia, 1867     ││
│  │  [Personal]         ││
│  └─────────────────────┘│
│  ┌─────────────────────┐│
│  │  ⋮⋮ Nobel Física    ││
│  │  1903               ││
│  │  [Premio]           ││
│  └─────────────────────┘│
│  ┌─────────────────────┐│
│  │  ⋮⋮ Descubre Radio  ││
│  │  Diciembre 1898     ││
│  │  [Descubrimiento]   ││
│  └─────────────────────┘│
│                         │
├─────────────────────────┤
│  LÍNEA TEMPORAL         │
│                         │
│  1867 ●                 │
│       │                 │
│       │                 │
│  1890 │                 │
│       │                 │
│       ●─── Nobel (1903) │
│  1910 │                 │
│       │                 │
│       │                 │
│  1930 ●                 │
│                         │
│  [ Pista ]  [ Validar ] │
│                         │
└─────────────────────────┘
```

### Event Detail Modal
```
┌────────────────────────────────────────┐
│  Descubrimiento del Radio          [X] │
├────────────────────────────────────────┤
│  📅 Diciembre de 1898                  │
│  🏷️ Descubrimiento Científico         │
│                                        │
│  ┌──────────────────────────────────┐ │
│  │  [Imagen: Marie Curie en lab]   │ │
│  └──────────────────────────────────┘ │
│                                        │
│  Junto a Pierre Curie, descubre el    │
│  radio, un elemento millones de       │
│  veces más radiactivo que el uranio.  │
│  Este hallazgo revoluciona la física  │
│  moderna y abre el camino a la        │
│  medicina nuclear.                    │
│                                        │
│  ℹ️ Este descubrimiento le valió el  │
│  Premio Nobel de Física en 1903.      │
│                                        │
│         [ Entendido ]                  │
└────────────────────────────────────────┘
```

---

## Dependencias

### Técnicas
- ✅ Sistema de autenticación (login estudiante)
- ✅ Base de datos para guardar progreso
- ✅ API de actividades (`/api/activities`)
- ✅ Componente base `ActivityLayout`
- ✅ Sistema de puntuación y badges
- ✅ Librería de animaciones (Framer Motion)

### Contenido
- ✅ Texto biográfico de Marie Curie (Módulo 1)
- ✅ Lista de eventos históricos validados pedagógicamente
- ✅ Imágenes históricas (dominio público)

### UX/UI
- ✅ Design system con componentes drag & drop
- ✅ Iconografía para categorías de eventos
- ✅ Paleta de colores para feedback (success/error)

---

## Estimación

- **Story Points**: 12 SP
- **Tiempo Estimado**: 2 días (16 horas)
- **Complejidad**: Media-Alta
- **Riesgo**: Bajo

### Desglose de Esfuerzo
- Componente Timeline + Drag Logic: 6h
- Sistema de validación y scoring: 3h
- Responsive + Touch gestures: 3h
- Animaciones y feedback: 2h
- Testing + Accesibilidad: 2h

---

## Información Adicional

### Referencias Pedagógicas
- **Bloom's Taxonomy**: Nivel "Comprender" (Understanding) - secuencias causales
- **Piaget**: Operaciones concretas - ordenamiento y seriación
- **Currículo Chileno**: Historia 6° básico - Pensamiento temporal y espacial

### Alternativas Consideradas
1. **Quiz de fechas**: Descartado - menos interactivo
2. **Línea temporal estática**: Descartado - no desarrolla habilidades motrices digitales
3. **Matching de fechas-eventos**: Considerado para variante futura

### Métricas de Éxito
- Tasa de completación: >85%
- Tiempo promedio: 3-5 minutos
- Reintentos promedio: <2
- NPS de estudiantes: >8/10
- Mejora en evaluaciones temporales: +25%

### Accesibilidad
- Keyboard navigation: Tab, Enter, Arrows, Escape
- Screen reader: Eventos anunciados con fecha y categoría
- Reducción de movimiento: `prefers-reduced-motion` deshabilita animaciones
- Alto contraste: Modo alternativo con bordes gruesos

---

## Progreso

**Fecha Inicio**: 2024-11-15
**Fecha Fin**: 2024-11-17
**Desarrollador**: Equipo Frontend + UX

- [x] **Análisis y Diseño** (2024-11-15)
  - Definición de mecánica de drag & drop
  - Selección de eventos históricos
  - Wireframes mobile + desktop

- [x] **Implementación Core** (2024-11-15)
  - Componente `TimelineActivity.tsx`
  - Drag & drop con Framer Motion
  - Estado con Zustand

- [x] **Validación y Scoring** (2024-11-16)
  - Algoritmo de ordenamiento cronológico
  - Sistema de puntuación completo
  - Feedback visual (animaciones)

- [x] **Responsive y Mobile** (2024-11-16)
  - Layout adaptativo (vertical en mobile)
  - Touch gestures optimizados
  - Testing en dispositivos reales

- [x] **Accesibilidad** (2024-11-17)
  - Keyboard navigation
  - ARIA labels y roles
  - Contrast compliance WCAG AA

- [x] **Testing** (2024-11-17)
  - Tests unitarios (Jest + React Testing Library)
  - Tests E2E (Playwright)
  - Cross-browser testing

- [x] **Documentación** (2024-11-17)
  - Storybook con ejemplos interactivos
  - Documentación técnica en Confluence
  - Video tutorial para docentes

---

## Comentarios

### Notas de Implementación
- **Framer Motion** resultó ideal para drag & drop fluido sin configuración compleja
- Touch gestures requirieron ajustes en `touchAction: 'none'` para evitar scroll simultáneo
- Validación en tiempo real vs. botón "Verificar": optamos por validación al soltar para feedback inmediato
- Imágenes históricas optimizadas con Next.js Image (WebP, lazy loading)

### Feedback de Testing con Usuarios (2024-11-18)
- ✅ Estudiantes 5°-6° completaron actividad en 4.2 min promedio
- ✅ Mecánica intuitiva: 92% completó sin instrucciones adicionales
- ⚠️ Sugerencia: agregar "modo historia" con más contexto entre eventos
- ⚠️ Algunos confundieron orden de eventos del mismo año (ej: julio vs diciembre 1898)

### Mejoras Futuras
- [ ] Modo "Desafío": timer más corto, más eventos, sin pistas
- [ ] Líneas temporales temáticas: descubrimientos, premios, vida personal
- [ ] Integración con módulo de escritura: redactar biografía cronológica post-actividad
- [ ] Comparación con líneas temporales de otros científicos (Einstein, Newton)

---

**Última Actualización**: 2024-11-20
**Actualizado Por**: Product Owner
**Próxima Revisión**: Sprint Review - 2024-12-01
