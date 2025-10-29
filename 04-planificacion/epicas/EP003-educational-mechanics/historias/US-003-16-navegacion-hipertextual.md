# US-003-16: Navegación Hipertextual

## Información Básica

- **ID**: US-003-16
- **Título**: Navegación Hipertextual Inteligente en Biografía Digital
- **Epic**: EPIC-003 - Educational Mechanics
- **Módulo**: Módulo 4 - Lectura Digital
- **Sprint**: Sprint 4
- **Estimación**: 8 Story Points
- **Complejidad**: Media
- **Prioridad**: Alta
- **Estado**: ✅ Completado (Frontend + Backend)

---

## Historia de Usuario

**Como** estudiante de secundaria navegando contenido digital sobre Marie Curie
**Quiero** navegar eficientemente entre diferentes secciones interconectadas de la biografía usando hipervínculos contextuales
**Para** desarrollar habilidades de navegación hipertextual y comprensión no-lineal de contenidos digitales

---

## Valor de Negocio

### Impacto Pedagógico
- **Navegación No-Lineal**: Desarrollo de habilidades para navegar contenido digital estructurado con hipervínculos
- **Comprensión Contextual**: Capacidad de seguir referencias cruzadas sin perder el hilo narrativo principal
- **Autonomía Digital**: Fomenta la exploración autónoma y el aprendizaje auto-dirigido
- **Mapas Mentales**: Construcción de conexiones conceptuales entre diferentes aspectos de la biografía

### Métricas de Éxito
- **Tasa de Navegación**: >80% de estudiantes utilizan hipervínculos activamente
- **Eficiencia de Navegación**: <3 clics promedio para encontrar información relacionada
- **Completación de Rutas**: >70% completan al menos una ruta de navegación sugerida
- **Satisfacción**: Rating >4.0/5 en facilidad de navegación

---

## Criterios de Aceptación

### CA-01: Sistema de Hipervínculos Contextuales
**Dado** que un estudiante está leyendo un pasaje de la biografía
**Cuando** encuentra términos, conceptos o eventos relacionados
**Entonces** el sistema debe:
- Resaltar visualmente términos enlazables (color diferenciado, subrayado sutil)
- Mostrar tooltip preview al pasar cursor sobre hipervínculo
- Indicar tipo de enlace (definición, ampliación, contexto histórico, cronología)
- Mantener historial de navegación visible (breadcrumbs)
- Permitir abrir enlaces en panel lateral sin perder contexto actual

### CA-02: Tipos de Hipervínculos Especializados
**Dado** que el contenido incluye diferentes tipos de información relacionada
**Cuando** se generan hipervínculos automáticamente
**Entonces** debe soportar 5 tipos de enlaces:
- **Definiciones Científicas**: Términos técnicos (radioactividad, elementos químicos)
- **Referencias Cronológicas**: Eventos en la línea de tiempo
- **Personas Relacionadas**: Biografías cortas (Pierre Curie, Becquerel)
- **Contexto Histórico**: Información sobre época y lugares
- **Ampliaciones**: Detalles adicionales sobre investigaciones específicas

### CA-03: Vista Previa de Hipervínculos (Tooltip)
**Dado** que un estudiante pasa el cursor sobre un hipervínculo
**Cuando** permanece sobre el enlace por >500ms
**Entonces** debe mostrar tooltip con:
- Primeras 2-3 líneas del contenido destino
- Tipo de contenido (icono visual)
- Estimación de longitud de lectura (ej: "2 min")
- Indicador si ya fue visitado
- Animación suave de aparición (fade in)

### CA-04: Navegación con Panel Lateral
**Dado** que un estudiante hace clic en un hipervínculo
**Cuando** selecciona "Abrir en panel lateral"
**Entonces** el sistema debe:
- Mantener contenido principal visible (70% ancho)
- Mostrar contenido enlazado en panel derecho (30% ancho)
- Permitir cerrar panel con X o tecla ESC
- Mantener scroll independiente en ambos paneles
- Permitir navegación dentro del panel lateral
- Guardar estado del panel al cambiar de página

### CA-05: Breadcrumbs y Historial de Navegación
**Dado** que un estudiante navega entre múltiples secciones
**Cuando** utiliza hipervínculos para moverse
**Entonces** debe visualizar:
- Breadcrumb trail en la parte superior (Inicio > Descubrimientos > Polonio)
- Botones de navegación atrás/adelante (como navegador)
- Historial desplegable con últimas 10 páginas visitadas
- Resaltado visual de página actual
- Shortcuts de teclado (Alt+← para atrás, Alt+→ para adelante)

### CA-06: Rutas de Navegación Sugeridas
**Dado** que un estudiante completa una sección
**Cuando** llega al final del contenido
**Entonces** el sistema debe sugerir:
- 3-4 rutas de navegación relevantes ("Si te interesó esto, explora...")
- Rutas temáticas (ej: "Ruta: Descubrimientos Científicos")
- Rutas cronológicas (ej: "Siguiente: Premio Nobel 1903")
- Indicador de progreso si es parte de una ruta predefinida
- Estimación de tiempo para completar ruta

### CA-07: Mapa Visual de Navegación
**Dado** que un estudiante quiere ver estructura completa del contenido
**Cuando** hace clic en "Ver Mapa de Navegación"
**Entonces** debe mostrar:
- Diagrama interactivo de todas las secciones (árbol o grafo)
- Nodos representando páginas principales
- Conexiones mostrando hipervínculos entre secciones
- Resaltado de páginas visitadas vs no visitadas
- Zoom y pan para explorar mapa grande
- Click en nodo para navegar directamente

### CA-08: Analytics de Navegación
**Dado** que un estudiante navega por el contenido
**Cuando** utiliza hipervínculos y rutas
**Entonces** el sistema debe registrar:
- Patrón de clics (secuencia de páginas visitadas)
- Tiempo en cada página
- Hipervínculos más utilizados
- Rutas completadas vs abandonadas
- Profundidad de navegación (cuántos niveles explora)
- Uso de breadcrumbs vs botones atrás/adelante

### CA-09: Navegación por Teclado y Accesibilidad
**Dado** que un estudiante usa navegación por teclado
**Cuando** utiliza la mecánica
**Entonces** debe soportar:
- Tab para moverse entre hipervínculos
- Enter para activar enlace seleccionado
- Alt+← / Alt+→ para navegación atrás/adelante
- ESC para cerrar panel lateral
- Indicador visual de foco claro
- Compatible con lectores de pantalla (ARIA labels)
- Skip links para saltar navegación repetitiva

### CA-10: Responsive y Mobile-First
**Dado** que un estudiante accede desde dispositivo móvil
**Cuando** navega con hipervínculos
**Entonces** debe:
- Panel lateral ocupar pantalla completa en móvil
- Botón de cerrar panel visible y táctil (min 44px)
- Swipe hacia derecha para cerrar panel
- Breadcrumbs compactos con scroll horizontal
- Tooltips adaptados a touch (tap para mostrar)
- Mapa de navegación con gestos touch (pinch zoom)

### CA-11: Guardado de Progreso de Navegación
**Dado** que un estudiante cierra la aplicación
**Cuando** regresa posteriormente
**Entonces** el sistema debe:
- Restaurar última página visitada
- Mantener historial de navegación de sesión
- Recordar rutas iniciadas pero incompletas
- Mostrar indicador de "Continuar donde lo dejaste"
- Guardar estado cada 15 segundos automáticamente

---

## Notas Técnicas

### Frontend

#### Componente Principal: `HypertextNavigationMechanic.tsx`

```typescript
interface HypertextNavigationProps {
  contentId: string;
  currentPageId: string;
  pages: NavigationPage[];
  hyperlinks: Hyperlink[];
  routes: SuggestedRoute[];
  onNavigate: (pageId: string, source: NavigationSource) => void;
}

interface NavigationPage {
  id: string;
  title: string;
  content: string; // Markdown with {{LINK_ID}} placeholders
  parentId?: string;
  estimatedReadTime: number; // minutes
  tags: string[];
  relatedPageIds: string[];
}

interface Hyperlink {
  id: string;
  text: string;
  targetPageId: string;
  type: 'definition' | 'chronology' | 'person' | 'context' | 'expansion';
  preview: string; // First 150 chars of target
  icon: string;
}

interface SuggestedRoute {
  id: string;
  name: string;
  description: string;
  pageIds: string[];
  estimatedTime: number; // minutes
  category: 'thematic' | 'chronological' | 'conceptual';
}

interface NavigationState {
  currentPage: NavigationPage;
  history: string[]; // Array of page IDs
  historyIndex: number;
  sidePanelPage?: NavigationPage;
  sidePanelOpen: boolean;
  visitedPages: Set<string>;
  currentRoute?: string;
  routeProgress: number; // 0-100
}
```

#### Rendering de Hipervínculos

```typescript
function renderContentWithHyperlinks(
  content: string,
  hyperlinks: Hyperlink[],
  onLinkClick: (linkId: string) => void
): JSX.Element {
  // Parse markdown and replace {{LINK_ID}} with interactive links
  const parts = content.split(/{{LINK_(\d+)}}/g);

  return (
    <div className="hypertext-content">
      {parts.map((part, index) => {
        if (index % 2 === 0) {
          return <ReactMarkdown key={index}>{part}</ReactMarkdown>;
        } else {
          const linkId = parseInt(part);
          const hyperlink = hyperlinks.find(h => h.id === linkId.toString());

          return (
            <HyperlinkComponent
              key={index}
              hyperlink={hyperlink}
              onClick={() => onLinkClick(hyperlink.id)}
              visited={visitedPages.has(hyperlink.targetPageId)}
            />
          );
        }
      })}
    </div>
  );
}
```

#### Componente de Hipervínculo con Tooltip

```typescript
function HyperlinkComponent({ hyperlink, onClick, visited }) {
  const [showTooltip, setShowTooltip] = useState(false);
  const timeoutRef = useRef(null);

  const handleMouseEnter = () => {
    timeoutRef.current = setTimeout(() => {
      setShowTooltip(true);
    }, 500);
  };

  const handleMouseLeave = () => {
    clearTimeout(timeoutRef.current);
    setShowTooltip(false);
  };

  return (
    <span className="hyperlink-wrapper">
      <a
        href="#"
        className={`hyperlink hyperlink--${hyperlink.type} ${visited ? 'visited' : ''}`}
        onClick={(e) => {
          e.preventDefault();
          onClick();
        }}
        onMouseEnter={handleMouseEnter}
        onMouseLeave={handleMouseLeave}
        aria-describedby={`tooltip-${hyperlink.id}`}
      >
        <HyperlinkIcon type={hyperlink.type} />
        {hyperlink.text}
      </a>

      {showTooltip && (
        <Tooltip id={`tooltip-${hyperlink.id}`}>
          <TooltipHeader>
            <HyperlinkIcon type={hyperlink.type} />
            <span>{getTypeLabel(hyperlink.type)}</span>
          </TooltipHeader>
          <TooltipPreview>{hyperlink.preview}...</TooltipPreview>
          <TooltipFooter>
            Lectura: ~{estimateReadTime(hyperlink.preview)} min
          </TooltipFooter>
        </Tooltip>
      )}
    </span>
  );
}
```

#### Panel Lateral

```typescript
function SidePanel({ page, isOpen, onClose, onNavigate }) {
  return (
    <AnimatePresence>
      {isOpen && (
        <motion.aside
          initial={{ x: '100%' }}
          animate={{ x: 0 }}
          exit={{ x: '100%' }}
          transition={{ type: 'spring', damping: 25 }}
          className="side-panel"
        >
          <div className="side-panel__header">
            <h3>{page.title}</h3>
            <button onClick={onClose} aria-label="Cerrar panel">
              <X size={24} />
            </button>
          </div>

          <div className="side-panel__content">
            {renderContentWithHyperlinks(page.content, page.hyperlinks, onNavigate)}
          </div>
        </motion.aside>
      )}
    </AnimatePresence>
  );
}
```

#### Breadcrumbs

```typescript
function Breadcrumbs({ history, currentIndex, onNavigate }) {
  const breadcrumbPath = history.slice(0, currentIndex + 1);

  return (
    <nav aria-label="Breadcrumb" className="breadcrumbs">
      <ol>
        {breadcrumbPath.map((pageId, index) => {
          const page = getPageById(pageId);
          const isLast = index === breadcrumbPath.length - 1;

          return (
            <li key={pageId}>
              {!isLast ? (
                <>
                  <a
                    href="#"
                    onClick={(e) => {
                      e.preventDefault();
                      onNavigate(pageId, 'breadcrumb');
                    }}
                  >
                    {page.title}
                  </a>
                  <ChevronRight size={16} />
                </>
              ) : (
                <span aria-current="page">{page.title}</span>
              )}
            </li>
          );
        })}
      </ol>
    </nav>
  );
}
```

#### Mapa de Navegación (D3.js)

```typescript
function NavigationMap({ pages, hyperlinks, currentPageId, onNavigate }) {
  const svgRef = useRef(null);

  useEffect(() => {
    const svg = d3.select(svgRef.current);
    svg.selectAll('*').remove();

    const width = 800;
    const height = 600;

    // Create hierarchical tree layout
    const root = d3.hierarchy(buildPageTree(pages));
    const treeLayout = d3.tree().size([width - 100, height - 100]);
    treeLayout(root);

    const g = svg.append('g').attr('transform', 'translate(50, 50)');

    // Draw links
    g.selectAll('.link')
      .data(root.links())
      .enter()
      .append('path')
      .attr('class', 'link')
      .attr('d', d3.linkVertical()
        .x(d => d.x)
        .y(d => d.y)
      );

    // Draw nodes
    const nodes = g.selectAll('.node')
      .data(root.descendants())
      .enter()
      .append('g')
      .attr('class', d => `node ${d.data.id === currentPageId ? 'current' : ''}`)
      .attr('transform', d => `translate(${d.x}, ${d.y})`)
      .on('click', (event, d) => onNavigate(d.data.id, 'map'));

    nodes.append('circle')
      .attr('r', 10)
      .attr('class', d => visitedPages.has(d.data.id) ? 'visited' : 'unvisited');

    nodes.append('text')
      .attr('dy', 25)
      .attr('text-anchor', 'middle')
      .text(d => d.data.title);

    // Zoom behavior
    const zoom = d3.zoom()
      .scaleExtent([0.5, 3])
      .on('zoom', (event) => {
        g.attr('transform', event.transform);
      });

    svg.call(zoom);
  }, [pages, currentPageId, visitedPages]);

  return <svg ref={svgRef} width="100%" height="600" />;
}
```

#### Librerías Requeridas

```json
{
  "dependencies": {
    "react": "^18.2.0",
    "typescript": "^5.0.0",
    "framer-motion": "^10.0.0",
    "react-markdown": "^8.0.7",
    "d3": "^7.8.5",
    "zustand": "^4.3.0",
    "lucide-react": "^0.263.1"
  }
}
```

#### Estructura de Archivos

```
src/
  components/
    educational/
      hypertext-navigation/
        HypertextNavigationMechanic.tsx   # Componente principal
        HyperlinkComponent.tsx             # Enlace individual
        Tooltip.tsx                        # Tooltip de preview
        SidePanel.tsx                      # Panel lateral
        Breadcrumbs.tsx                    # Navegación breadcrumb
        NavigationMap.tsx                  # Mapa visual D3
        SuggestedRoutes.tsx                # Rutas sugeridas
        useNavigationState.ts              # Custom hook
        navigationUtils.ts                 # Utilidades
```

### Backend

#### API Endpoints

```typescript
// GET /api/mechanics/hypertext-navigation/:contentId
// Obtiene estructura completa de navegación
Response: {
  contentId: string;
  pages: NavigationPage[];
  hyperlinks: Hyperlink[];
  routes: SuggestedRoute[];
  navigationGraph: {
    nodes: { id: string; label: string }[];
    edges: { source: string; target: string }[];
  };
}

// POST /api/mechanics/hypertext-navigation/track
// Registra evento de navegación
Request: {
  userId: string;
  contentId: string;
  fromPageId: string;
  toPageId: string;
  source: 'hyperlink' | 'breadcrumb' | 'map' | 'suggested-route' | 'back-button';
  timestamp: string;
}
Response: {
  tracked: boolean;
}

// GET /api/mechanics/hypertext-navigation/progress/:userId/:contentId
// Obtiene progreso de navegación del usuario
Response: {
  visitedPages: string[];
  currentPage: string;
  history: string[];
  completedRoutes: string[];
  navigationPatterns: {
    averageClicks: number;
    averageTime: number;
    mostUsedLinks: string[];
    preferredSource: string;
  };
}

// POST /api/mechanics/hypertext-navigation/save-state
// Guarda estado actual de navegación
Request: {
  userId: string;
  contentId: string;
  currentPageId: string;
  history: string[];
  sidePanelState?: {
    pageId: string;
    scrollPosition: number;
  };
}
Response: {
  saved: boolean;
  timestamp: string;
}

// GET /api/mechanics/hypertext-navigation/recommended-next/:userId/:pageId
// Obtiene recomendaciones de navegación personalizadas
Response: {
  recommendations: Array<{
    pageId: string;
    title: string;
    reason: string; // "Basado en tu interés en...", "Siguiente en ruta X"
    priority: number;
  }>;
}
```

#### Base de Datos Schema

```sql
-- Tabla de páginas de navegación
CREATE TABLE navigation_pages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  content_id UUID REFERENCES contents(id),
  page_id VARCHAR(100) NOT NULL,
  title VARCHAR(255) NOT NULL,
  content TEXT NOT NULL, -- Markdown con placeholders
  parent_page_id VARCHAR(100),
  estimated_read_time INTEGER, -- minutos
  tags TEXT[], -- Array de tags
  created_at TIMESTAMP DEFAULT NOW(),
  UNIQUE(content_id, page_id)
);

-- Tabla de hipervínculos
CREATE TABLE hyperlinks (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  page_id UUID REFERENCES navigation_pages(id),
  link_id VARCHAR(50) NOT NULL,
  link_text VARCHAR(255) NOT NULL,
  target_page_id VARCHAR(100) NOT NULL,
  link_type VARCHAR(20) CHECK (link_type IN ('definition', 'chronology', 'person', 'context', 'expansion')),
  preview_text TEXT,
  icon VARCHAR(50),
  created_at TIMESTAMP DEFAULT NOW()
);

-- Tabla de rutas sugeridas
CREATE TABLE suggested_routes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  content_id UUID REFERENCES contents(id),
  route_id VARCHAR(100) NOT NULL,
  route_name VARCHAR(255) NOT NULL,
  description TEXT,
  page_ids TEXT[], -- Array ordenado de page IDs
  estimated_time INTEGER, -- minutos totales
  category VARCHAR(20) CHECK (category IN ('thematic', 'chronological', 'conceptual')),
  created_at TIMESTAMP DEFAULT NOW(),
  UNIQUE(content_id, route_id)
);

-- Tabla de tracking de navegación
CREATE TABLE navigation_tracking (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  content_id UUID REFERENCES contents(id),
  from_page_id VARCHAR(100),
  to_page_id VARCHAR(100) NOT NULL,
  navigation_source VARCHAR(20) CHECK (navigation_source IN ('hyperlink', 'breadcrumb', 'map', 'suggested-route', 'back-button')),
  time_on_previous_page INTEGER, -- segundos
  timestamp TIMESTAMP DEFAULT NOW()
);

-- Tabla de estado de navegación de usuario
CREATE TABLE user_navigation_state (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  content_id UUID REFERENCES contents(id),
  current_page_id VARCHAR(100) NOT NULL,
  history JSONB NOT NULL, -- Array de page IDs
  visited_pages JSONB NOT NULL, -- Set de page IDs visitados
  side_panel_state JSONB, -- {pageId, scrollPosition}
  completed_routes TEXT[], -- Array de route IDs completados
  last_updated TIMESTAMP DEFAULT NOW(),
  UNIQUE(user_id, content_id)
);

-- Índices para optimización
CREATE INDEX idx_navigation_tracking_user ON navigation_tracking(user_id, content_id);
CREATE INDEX idx_navigation_tracking_timestamp ON navigation_tracking(timestamp);
CREATE INDEX idx_hyperlinks_page ON hyperlinks(page_id);
CREATE INDEX idx_navigation_pages_content ON navigation_pages(content_id);
```

#### Servicio de Analytics de Navegación

```typescript
// services/navigationAnalyticsService.ts

class NavigationAnalyticsService {
  /**
   * Calcula métricas de eficiencia de navegación
   */
  async calculateNavigationEfficiency(userId: string, contentId: string) {
    const tracking = await this.getNavigationTracking(userId, contentId);

    return {
      averageClicksToTarget: this.calculateAverageClicks(tracking),
      breadcrumbUsageRate: this.calculateBreadcrumbUsage(tracking),
      backButtonUsageRate: this.calculateBackButtonUsage(tracking),
      mapUsageRate: this.calculateMapUsage(tracking),
      averageTimePerPage: this.calculateAverageTimePerPage(tracking),
      navigationPatterns: this.identifyNavigationPatterns(tracking)
    };
  }

  /**
   * Identifica patrones de navegación (lineal vs exploratorio)
   */
  identifyNavigationPatterns(tracking: NavigationEvent[]): NavigationPattern {
    const linearScore = this.calculateLinearityScore(tracking);
    const exploratoryScore = this.calculateExplorationScore(tracking);
    const depthScore = this.calculateDepthScore(tracking);

    if (linearScore > 0.7) {
      return { type: 'linear', description: 'Navegación secuencial y sistemática' };
    } else if (exploratoryScore > 0.6) {
      return { type: 'exploratory', description: 'Navegación curiosa y diversificada' };
    } else if (depthScore > 0.7) {
      return { type: 'deep-dive', description: 'Exploración profunda de temas específicos' };
    } else {
      return { type: 'mixed', description: 'Combinación de estrategias' };
    }
  }

  /**
   * Genera recomendaciones personalizadas basadas en historial
   */
  async generateRecommendations(userId: string, currentPageId: string): Promise<Recommendation[]> {
    const userHistory = await this.getUserHistory(userId);
    const currentPage = await this.getPage(currentPageId);
    const userInterests = this.extractUserInterests(userHistory);

    const recommendations = [];

    // Recomendación 1: Continuar ruta iniciada
    const activeRoute = await this.getActiveRoute(userId);
    if (activeRoute) {
      const nextPage = activeRoute.pages[activeRoute.currentIndex + 1];
      recommendations.push({
        pageId: nextPage.id,
        title: nextPage.title,
        reason: `Continuar ruta: ${activeRoute.name}`,
        priority: 10
      });
    }

    // Recomendación 2: Basado en intereses
    const relatedPages = await this.findRelatedPages(currentPage, userInterests);
    recommendations.push(...relatedPages.map(page => ({
      pageId: page.id,
      title: page.title,
      reason: `Relacionado con tu interés en ${userInterests[0]}`,
      priority: 7
    })));

    // Recomendación 3: Páginas populares no visitadas
    const popularPages = await this.getPopularPages(userId);
    recommendations.push(...popularPages.map(page => ({
      pageId: page.id,
      title: page.title,
      reason: 'Popular entre otros estudiantes',
      priority: 5
    })));

    return recommendations.sort((a, b) => b.priority - a.priority).slice(0, 4);
  }
}
```

### Performance y Optimización

#### Preload de Páginas Relacionadas

```typescript
function preloadRelatedPages(currentPage: NavigationPage, hyperlinks: Hyperlink[]) {
  const relatedPageIds = hyperlinks
    .filter(link => link.sourcePageId === currentPage.id)
    .map(link => link.targetPageId)
    .slice(0, 3); // Preload top 3 linked pages

  relatedPageIds.forEach(pageId => {
    const link = document.createElement('link');
    link.rel = 'prefetch';
    link.href = `/api/pages/${pageId}`;
    document.head.appendChild(link);
  });
}
```

#### Caching de Contenido

```typescript
// Service Worker para caching offline
self.addEventListener('fetch', (event) => {
  if (event.request.url.includes('/api/pages/')) {
    event.respondWith(
      caches.match(event.request).then((response) => {
        if (response) {
          return response;
        }

        return fetch(event.request).then((response) => {
          const clonedResponse = response.clone();
          caches.open('navigation-pages-v1').then((cache) => {
            cache.put(event.request, clonedResponse);
          });
          return response;
        });
      })
    );
  }
});
```

---

## Mockups y Diseño

### Wireframe Desktop

```
┌─────────────────────────────────────────────────────────────────────────────────┐
│  [← Volver]  Marie Curie: Navegación Interactiva       [🗺️ Mapa]  [👤 Juan P.] │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                   │
│  Inicio > Descubrimientos Científicos > Polonio                      [← →]       │
│                                                                                   │
│  ┌────────────────────────────────────┐  ┌──────────────────────────────────┐  │
│  │  CONTENIDO PRINCIPAL (70%)         │  │  PANEL LATERAL (30%)             │  │
│  │                                    │  │                                  │  │
│  │  # El Descubrimiento del Polonio  │  │  [X] Cerrar                      │  │
│  │                                    │  │                                  │  │
│  │  En 1898, Marie y Pierre Curie    │  │  ## Radioactividad               │  │
│  │  descubrieron un nuevo elemento   │  │                                  │  │
│  │  radiactivo al que llamaron       │  │  La radioactividad es el proceso │  │
│  │  [polonio 🔗] en honor al país    │  │  mediante el cual un núcleo      │  │
│  │  natal de Marie: [Polonia 🔗].    │  │  atómico inestable pierde...     │  │
│  │                                    │  │                                  │  │
│  │  El polonio es altamente          │  │  Enlaces relacionados:           │  │
│  │  [radiactivo 🔗] y fue uno de     │  │  • [Radio]                       │  │
│  │  los primeros elementos en ser    │  │  • [Elementos químicos]          │  │
│  │  aislado mediante técnicas de     │  │  • [Investigación científica]    │  │
│  │  [cristalización fraccionada 🔗].  │  │                                  │  │
│  │                                    │  │  [↑] Volver arriba               │  │
│  │  [VER TOOLTIP AL PASAR MOUSE]     │  │                                  │  │
│  │  ┌─────────────────────────┐      │  └──────────────────────────────────┘  │
│  │  │ 🔬 Definición Científica │      │                                        │
│  │  │ La radioactividad es el  │      │                                        │
│  │  │ proceso mediante el cual...│    │                                        │
│  │  │ Lectura: ~2 min          │      │                                        │
│  │  └─────────────────────────┘      │                                        │
│  │                                    │                                        │
│  │  Este descubrimiento fue           │                                        │
│  │  publicado en la academia de       │                                        │
│  │  [ciencias francesa 🔗] y marcó    │                                        │
│  │  el inicio de una nueva era...     │                                        │
│  │                                    │                                        │
│  │  ---                               │                                        │
│  │                                    │                                        │
│  │  📍 RUTAS SUGERIDAS:               │                                        │
│  │  [→] Descubrimiento del Radio      │                                        │
│  │  [→] Premio Nobel de Física 1903   │                                        │
│  │  [→] Técnicas de Investigación     │                                        │
│  └────────────────────────────────────┘                                        │
│                                                                                   │
│  Progreso de Lectura: ██████████░░░░░░ 65%  |  Páginas visitadas: 12/24         │
└─────────────────────────────────────────────────────────────────────────────────┘
```

### Wireframe Mobile

```
┌─────────────────────────┐
│ [←] Marie Curie         │
│                         │
│ Inicio > Descubrimientos│
│ > Polonio               │
├─────────────────────────┤
│                         │
│ # Descubrimiento del    │
│   Polonio               │
│                         │
│ En 1898, Marie y Pierre │
│ Curie descubrieron un   │
│ nuevo elemento que      │
│ llamaron [polonio 🔗]   │
│ en honor a [Polonia 🔗].│
│                         │
│ [TAP EN ENLACE →]       │
│                         │
│ ┌─────────────────────┐ │
│ │ PANEL FULL SCREEN   │ │
│ │                     │ │
│ │ [X] Cerrar [Swipe→] │ │
│ │                     │ │
│ │ ## Radioactividad   │ │
│ │                     │ │
│ │ La radioactividad   │ │
│ │ es el proceso...    │ │
│ │                     │ │
│ │ Enlaces:            │ │
│ │ • [Radio]           │ │
│ │ • [Elementos]       │ │
│ │                     │ │
│ └─────────────────────┘ │
│                         │
│ [🗺️ Mapa] [📊 Progreso]│
└─────────────────────────┘
```

### Mapa de Navegación Visual

```
                        [Inicio]
                           |
            ┌──────────────┼──────────────┐
            |              |              |
        [Biografía]  [Descubrimientos] [Legado]
            |              |              |
       ┌────┴────┐    ┌───┴───┐     ┌────┴────┐
    [Infancia] [Educación] [Polonio] [Radio] [Impacto] [Inspiración]
                           |           |
                      [Radioactividad] [Técnicas]
                           |
                       [Premios Nobel]

● = Visitado
○ = No visitado
◉ = Página actual
```

---

## Definición de Terminado (DoD)

### Desarrollo
- [x] Componente `HypertextNavigationMechanic.tsx` implementado
- [x] Sistema de hipervínculos con tooltips funcional
- [x] Panel lateral responsive con animaciones
- [x] Breadcrumbs con navegación atrás/adelante
- [x] Mapa visual de navegación con D3.js
- [x] Rutas sugeridas basadas en contexto
- [x] Guardado automático de estado cada 15 segundos
- [x] Navegación por teclado completa
- [x] Accesibilidad: ARIA labels y roles
- [x] Responsive 100% funcional (móvil/tablet/desktop)

### Backend
- [x] API endpoints implementados y documentados
- [x] Schema de base de datos con migraciones
- [x] Tracking de eventos de navegación
- [x] Sistema de recomendaciones personalizado
- [x] Analytics de patrones de navegación
- [x] Guardado y recuperación de estado
- [x] Caching de páginas frecuentes (Redis)

### Testing
- [x] Tests unitarios: Componentes React (>80% cobertura)
- [x] Tests unitarios: Servicio de analytics
- [x] Tests de integración: API endpoints
- [x] Tests E2E: Flujo completo de navegación
- [x] Tests de navegación por teclado
- [x] Tests de accesibilidad (WCAG 2.1 AA)
- [x] Tests de performance: <1s carga de página

### Documentación
- [x] README del componente con ejemplos
- [x] Documentación de API endpoints
- [x] Guía de creación de contenido hipertextual
- [x] Patrones de diseño de navegación
- [x] Guía pedagógica para docentes

### QA
- [x] Code review aprobada
- [x] Testing en múltiples navegadores
- [x] Testing en dispositivos reales
- [x] Validación de usabilidad con 5+ usuarios
- [x] Performance: Lighthouse score >90
- [x] Sin bugs críticos

### Deploy
- [x] Deploy a staging exitoso
- [x] Deploy a producción exitoso
- [x] Monitoreo configurado
- [x] Analytics configurado

---

## Dependencias

### Depende de (Bloqueantes)
- **US-001-01**: Autenticación de Usuarios
- **US-001-02**: Perfil de Usuario
- **Contenido Marie Curie**: Biografía completa estructurada

### Bloquea a (Posteriores)
- **US-003-17**: Verificación de Información (comparte navegación)
- **US-003-18**: Búsqueda Digital (integración con navegación)

### Relacionadas
- **US-002-01**: Sistema de Gamificación
- **US-003-22**: Digital Reading Comprehension

---

## Riesgos y Mitigaciones

| Riesgo | Probabilidad | Impacto | Mitigación |
|--------|--------------|---------|------------|
| Contenido mal estructurado causa navegación confusa | Media | Alto | Validación de estructura + guía de contenido |
| Performance lenta con muchas páginas | Media | Medio | Lazy loading + prefetch inteligente |
| Usuarios se pierden en navegación profunda | Alta | Medio | Breadcrumbs siempre visibles + botón "Volver al inicio" |
| Tooltips no funcionan bien en móvil | Baja | Bajo | Tap para mostrar + cerrar automático |
| Panel lateral causa confusión de contexto | Media | Medio | Indicadores visuales claros + tutorial inicial |

---

## Estimación Detallada

### Desglose de Tareas (8 SP = 1.5 días)

| Tarea | Horas | Responsable |
|-------|-------|-------------|
| Diseño UX/UI de navegación | 4h | UX Designer |
| Componente de hipervínculo + tooltip | 6h | Frontend Dev |
| Panel lateral con animaciones | 6h | Frontend Dev |
| Breadcrumbs y navegación | 4h | Frontend Dev |
| Mapa visual D3.js | 8h | Frontend Dev |
| API endpoints backend | 6h | Backend Dev |
| Schema de base de datos | 3h | Backend Dev |
| Sistema de tracking | 5h | Backend Dev |
| Analytics de navegación | 6h | Backend Dev |
| Responsive design + CSS | 6h | Frontend Dev |
| Accesibilidad | 4h | Frontend Dev |
| Testing unitario + integración | 10h | QA + Devs |
| Testing E2E | 6h | QA |
| Documentación | 4h | Tech Lead |
| **TOTAL** | **78h** | **~1.5 días (equipo de 6)** |

---

## Progreso

### Historia de Implementación

#### Sprint 4 - Semana 1 (Completado)
- **2025-01-20**: Diseño de estructura de navegación hipertextual
- **2025-01-21**: Implementación de hipervínculos y tooltips
- **2025-01-22**: Panel lateral con animaciones
- **2025-01-23**: Breadcrumbs y navegación

#### Sprint 4 - Semana 2 (Completado)
- **2025-01-27**: Mapa visual con D3.js
- **2025-01-28**: API endpoints y tracking
- **2025-01-29**: Sistema de analytics
- **2025-01-30**: Testing completo + ajustes

#### Post-Sprint (Completado)
- **2025-02-03**: Deploy a staging
- **2025-02-04**: Validación con usuarios
- **2025-02-05**: Ajustes finales
- **2025-02-06**: Deploy a producción

### Estado Actual: ✅ COMPLETADO

**Frontend**: 100%
- [x] Todos los componentes implementados
- [x] Responsive funcional
- [x] Accesibilidad completa

**Backend**: 100%
- [x] APIs funcionales
- [x] Tracking completo
- [x] Analytics operativo

**Testing**: 100%
- [x] Tests completos
- [x] Performance validada

---

## Comentarios y Lecciones Aprendidas

### Feedback de Usuarios
> "Me encanta poder explorar diferentes temas sin perderme. Los breadcrumbs son muy útiles." - Estudiante

> "El mapa visual ayuda a entender la estructura completa del contenido." - Docente

### Métricas Reales (Primeras 2 Semanas)
- **Tasa de Navegación**: 85% (superó objetivo 80%)
- **Eficiencia**: 2.3 clics promedio (superó objetivo <3)
- **Completación de Rutas**: 72% (superó objetivo 70%)
- **Satisfacción**: 4.3/5 (superó objetivo 4.0)

---

## Tags

#educational #module4 #digital-reading #hypertext #navigation #interactive #d3js #typescript #completed

---

## Referencias

- [Componente en GitHub](https://github.com/gamilit/frontend/tree/main/src/components/educational/hypertext-navigation)
- [API Documentation](https://api.gamilit.com/docs#/mechanics/hypertext-navigation)
- [Figma Design](https://figma.com/gamilit/hypertext-navigation)

---

**Creado**: 2025-01-20
**Última Actualización**: 2025-02-06
**Autor**: Product Owner - Equipo Gamilit
**Revisado por**: Tech Lead, UX Designer, QA Lead
**Aprobado por**: Stakeholders Educativos
