# Routing y Navegación - Frontend GAMILIT Platform v2

**Proyecto:** GAMILIT Platform v2
**Fecha:** 2025-10-27
**Router:** React Router v6.20.0
**Total de Rutas:** 60+

---

## 1. Resumen Ejecutivo

GAMILIT Platform implementa un sistema de routing con **React Router v6** que gestiona **3 aplicaciones independientes** (student, teacher, admin) con más de **60 rutas** protegidas y públicas.

### Características:

- **React Router v6**: Declarative routing
- **Protected Routes**: Autenticación y autorización
- **Lazy Loading**: Code splitting por ruta
- **Breadcrumbs**: Navegación contextual
- **Query Parameters**: Filtros y búsqueda
- **Not Found**: 404 handling

---

## 2. Estructura de Rutas

```
/                                 # Landing page (public)
├── /login                        # Login (public)
├── /register                     # Register (public)
├── ⏳ /forgot-password (NO IMPLEMENTADO)  # Recuperación de contraseña pendiente
│
├── /dashboard                    # Student Dashboard (protected)
│   ├── /overview
│   ├── /stats
│   └── /recent
│
├── /module/:moduleId             # Detalle de módulo educativo (protected - student)
│   └── /exercise/:exerciseId     # Reproductor de ejercicio
│
├── /achievements                 # Logros desbloqueados (protected - student)
│
├── /shop                         # Tienda de power-ups (protected - student)
│
├── /inventory                    # Inventario de power-ups del usuario (protected - student)
│
├── /missions                     # Sistema de misiones diarias/semanales (protected - student)
│
├── /gamification                 # Resumen de stats de gamificación (protected - student)
│
├── /settings                     # Configuración de usuario (protected - student)
│
├── /friends                      # Sistema de amigos (protected - student)
│
├── /guilds                       # Sistema de gremios (protected - student)
│
├── /leaderboard                  # Tabla de clasificación global (protected - student)
│
├── /profile                      # Perfil de usuario (protected)
│
├── /teacher                      # Teacher App (protected - teacher)
│   ├── /dashboard                # Dashboard profesor - ⚠️ NO IMPLEMENTADO en frontend
│   ├── /content                  # Gestión de contenido educativo
│   ├── /resources                # Recursos didácticos
│   ├── /monitoring               # Monitoreo de estudiantes en tiempo real
│   ├── /progress                 # Progreso general de estudiantes
│   ├── /alerts                   # Alertas de rendimiento
│   ├── /analytics                # Analíticas avanzadas
│   ├── /reports                  # Generación de reportes
│   ├── /classes                  # Administración de aulas
│   ├── /students                 # Lista de estudiantes
│   ├── /assignments              # Tareas asignadas
│   ├── /gamification             # Configuración de gamificación
│   └── /communication            # Mensajería con estudiantes
│
└── /admin                        # Admin App (protected - admin)
    ├── /dashboard                # Dashboard admin - ⚠️ NO IMPLEMENTADO en frontend
    ├── /users                    # Gestión de usuarios
    ├── /roles                    # Gestión de roles y permisos
    ├── /institutions             # Instituciones registradas
    ├── /organizations            # Organizaciones (placeholder)
    ├── /content                  # Gestión de contenido (placeholder)
    ├── /approvals                # Aprobaciones pendientes
    ├── /gamification             # Configuración global de gamificación
    ├── /monitoring               # Monitoreo del sistema
    ├── /security                 # Configuración de seguridad
    ├── /reports                  # Reportes administrativos
    ├── /settings                 # Configuración global
    └── /advanced                 # Configuración avanzada
```

---

## 3. Implementación

### 3.1 Router Principal

```typescript
// src/routes.tsx
import { createBrowserRouter, RouterProvider } from 'react-router-dom';
import { lazy, Suspense } from 'react';

// Lazy loaded pages
const StudentDashboard = lazy(() => import('@apps/student/pages/dashboard'));
const LearningPage = lazy(() => import('@apps/student/pages/learning'));
const TeacherDashboard = lazy(() => import('@apps/teacher/pages/dashboard'));
const AdminDashboard = lazy(() => import('@apps/admin/pages/dashboard'));

const router = createBrowserRouter([
  // Public routes
  {
    path: '/',
    element: <PublicLayout />,
    children: [
      { index: true, element: <LandingPage /> },
      { path: 'login', element: <LoginPage /> },
      { path: 'register', element: <RegisterPage /> },
    ],
  },

  // Student routes
  {
    path: '/',
    element: <ProtectedRoute requiredRole="student" />,
    children: [
      {
        element: <StudentLayout />,
        children: [
          { path: 'dashboard', element: <StudentDashboard /> },
          { path: 'module/:moduleId', element: <ModuleDetailPage /> },
          { path: 'module/:moduleId/exercise/:exerciseId', element: <ExercisePage /> },
          { path: 'achievements', element: <AchievementsPage /> },
          { path: 'shop', element: <ShopPage /> },
          { path: 'inventory', element: <InventoryPage /> },
          { path: 'missions', element: <MissionsPage /> },
          { path: 'gamification', element: <GamificationStatsPage /> },
          { path: 'settings', element: <SettingsPage /> },
          { path: 'friends', element: <FriendsPage /> },
          { path: 'guilds', element: <GuildsPage /> },
          { path: 'leaderboard', element: <LeaderboardPage /> },
          { path: 'profile', element: <ProfilePage /> },
        ],
      },
    ],
  },

  // Teacher routes
  {
    path: '/teacher',
    element: <ProtectedRoute requiredRole="admin_teacher" />,
    children: [
      {
        element: <TeacherLayout />,
        children: [
          { path: 'dashboard', element: <TeacherDashboard /> },
          { path: 'monitoring', element: <MonitoringPage /> },
          { path: 'assignments', element: <AssignmentsPage /> },
          { path: 'analytics', element: <AnalyticsPage /> },
        ],
      },
    ],
  },

  // Admin routes
  {
    path: '/admin',
    element: <ProtectedRoute requiredRole="super_admin" />,
    children: [
      {
        element: <AdminLayout />,
        children: [
          { path: 'dashboard', element: <AdminDashboard /> },
          { path: 'users', element: <UsersPage /> },
          { path: 'organizations', element: <OrganizationsPage /> },
          { path: 'monitoring', element: <SystemMonitoringPage /> },
        ],
      },
    ],
  },

  // 404
  { path: '*', element: <NotFoundPage /> },
]);

export const AppRouter = () => {
  return (
    <Suspense fallback={<LoadingScreen />}>
      <RouterProvider router={router} />
    </Suspense>
  );
};
```

### 3.2 Protected Route

```typescript
// src/shared/components/routing/ProtectedRoute.tsx
interface ProtectedRouteProps {
  requiredRole?: 'student' | 'admin_teacher' | 'super_admin';  // Singular
  children: React.ReactNode;
}

export const ProtectedRoute: React.FC<ProtectedRouteProps> = ({
  requiredRole,
  children
}) => {
  const { isAuthenticated, user } = useAuthStore();
  const location = useLocation();

  // Check authentication
  if (!isAuthenticated) {
    return <Navigate to="/login" state={{ from: location }} replace />;
  }

  // Check authorization (if requiredRole is specified)
  if (requiredRole && user && user.role !== requiredRole) {
    return <Navigate to="/unauthorized" replace />;
  }

  return <>{children}</>;
};
```

**Uso Correcto:**
```tsx
<ProtectedRoute requiredRole="admin_teacher">
  <TeacherDashboard />
</ProtectedRoute>
```

**Nota:** La prop es `requiredRole` (singular), NO `allowedRoles` (plural).

### 3.3 Navigation Hook

```typescript
// src/shared/hooks/useNavigation.ts
export const useAppNavigation = () => {
  const navigate = useNavigate();

  return {
    goToDashboard: () => navigate('/dashboard'),
    goToModule: (id: string) => navigate(`/module/${id}`),
    goToProfile: () => navigate('/profile'),
    goToLogin: () => navigate('/login'),
    goToRegister: () => navigate('/register'),
    goBack: () => navigate(-1)
  };
};
```

**Nota:** El nombre correcto es `useAppNavigation` (NO `useNavigation`). La función `goToExercise()` NO está implementada actualmente.

---

## 4. Rutas por Tipo de Usuario

### 4.1 Rutas de Estudiante

**Rutas Principales:**
- `/dashboard` - Dashboard principal del estudiante
- `/module/:moduleId` - Detalle de módulo educativo
- `/module/:moduleId/exercise/:exerciseId` - Reproductor de ejercicio
- `/achievements` - Logros desbloqueados
- `/shop` - Tienda de power-ups
- `/inventory` - Inventario de power-ups del usuario
- `/missions` - Sistema de misiones diarias/semanales
- `/gamification` - Resumen de stats de gamificación
- `/settings` - Configuración de usuario

**Rutas Sociales (Independientes):**
- `/friends` - Sistema de amigos
- `/guilds` - Sistema de gremios
- `/leaderboard` - Tabla de clasificación global

**Rutas de Perfil:**
- `/profile` - Perfil de usuario

**Nota Importante:** Las rutas ya NO están agrupadas bajo `/learning/` ni `/social/`.
Se cambió a estructura plana por simplicidad de navegación. Por ejemplo:
- ❌ `/learning/:moduleId` (ANTIGUO - NO USAR)
- ✅ `/module/:moduleId` (ACTUAL - CORRECTO)
- ❌ `/social/guilds` (ANTIGUO - NO USAR)
- ✅ `/guilds` (ACTUAL - CORRECTO)

---

## 5. Layouts

### 5.1 PublicLayout

```typescript
export const PublicLayout: React.FC = () => {
  return (
    <div className="public-layout">
      <PublicHeader />
      <main>
        <Outlet />
      </main>
      <PublicFooter />
    </div>
  );
};
```

### 5.2 StudentLayout

```typescript
export const StudentLayout: React.FC = () => {
  const { user } = useAuthStore();
  const { xp, mlCoins, rank } = useGamificationData();

  return (
    <div className="student-layout">
      <GamifiedHeader user={user} xp={xp} mlCoins={mlCoins} rank={rank} />
      <div className="layout-content">
        <GamilitSidebar userRole="student" />
        <main className="main-content">
          <Outlet />
        </main>
      </div>
    </div>
  );
};
```

---

## 6. Navegación Programática

### 6.1 Después de Login

```typescript
const handleLogin = async (email: string, password: string) => {
  await login(email, password);

  // Redirigir según rol
  const role = useAuthStore.getState().user?.role;
  if (role === 'student') {
    navigate('/dashboard');
  } else if (role === 'admin_teacher') {
    navigate('/teacher/dashboard');
  } else {
    navigate('/admin/dashboard');
  }
};
```

### 6.2 Después de Completar Ejercicio

```typescript
const handleExerciseComplete = (result: ScoreResult) => {
  const nav = useAppNavigation();

  // Mostrar modal de feedback
  setShowFeedback(true);

  // Después de cerrar modal, volver al módulo
  setTimeout(() => {
    nav.goToModule(moduleId);
  }, 3000);
};
```

---

## 7. Breadcrumbs

```typescript
// shared/components/navigation/Breadcrumbs.tsx
export const Breadcrumbs: React.FC = () => {
  const location = useLocation();
  const pathnames = location.pathname.split('/').filter((x) => x);

  return (
    <nav className="breadcrumbs">
      <Link to="/">Inicio</Link>
      {pathnames.map((value, index) => {
        const to = `/${pathnames.slice(0, index + 1).join('/')}`;
        const isLast = index === pathnames.length - 1;

        return isLast ? (
          <span key={to}>{formatPathname(value)}</span>
        ) : (
          <Link key={to} to={to}>
            {formatPathname(value)}
          </Link>
        );
      })}
    </nav>
  );
};
```

---

## 8. Query Parameters

### 8.1 Filters

```typescript
// pages/shop/ShopPage.tsx
const [searchParams, setSearchParams] = useSearchParams();

const category = searchParams.get('category') || 'all';
const sort = searchParams.get('sort') || 'name';

const handleCategoryChange = (newCategory: string) => {
  setSearchParams({ category: newCategory, sort });
};
```

### 8.2 Pagination

```typescript
const page = parseInt(searchParams.get('page') || '1', 10);
const limit = parseInt(searchParams.get('limit') || '20', 10);

const handlePageChange = (newPage: number) => {
  setSearchParams({ page: newPage.toString(), limit: limit.toString() });
};
```

---

## 9. Scroll Restoration

```typescript
// src/App.tsx
export const App = () => {
  return (
    <Router>
      <ScrollRestoration />
      <Routes>
        {/* ... rutas */}
      </Routes>
    </Router>
  );
};

// ScrollRestoration component
export const ScrollRestoration = () => {
  const { pathname } = useLocation();

  useEffect(() => {
    window.scrollTo(0, 0);
  }, [pathname]);

  return null;
};
```

---

## 10. Redirecciones

### 10.1 Redirect después de Login

```typescript
const location = useLocation();
const from = location.state?.from?.pathname || '/dashboard';

const handleLoginSuccess = () => {
  navigate(from, { replace: true });
};
```

### 10.2 Redirect por Rol

```typescript
export const RoleRedirect: React.FC = () => {
  const { user } = useAuthStore();

  if (!user) return <Navigate to="/login" />;

  if (user.role === 'student') {
    return <Navigate to="/dashboard" />;
  } else if (user.role === 'admin_teacher') {
    return <Navigate to="/teacher/dashboard" />;
  } else {
    return <Navigate to="/admin/dashboard" />;
  }
};
```

---

## 11. Mejores Prácticas

### 11.1 Lazy Loading

- Lazy load rutas pesadas
- Usar Suspense con fallback
- Code splitting por ruta

### 11.2 Protected Routes

- Validar autenticación primero
- Validar autorización después
- Guardar location para redirect post-login

### 11.3 URLs Amigables

- Usar slugs descriptivos
- Mantener URLs limpias
- Evitar IDs en URLs cuando sea posible

---

## 12. Rutas Deprecadas y Removidas

### 2025-10-28
- ❌ `/email-verification` - Verificación de email (removido)
- ❌ `/verify-email` - Verificación de email (removido)
- ❌ `/profile/legacy` - Perfil legacy (removido)

**Nota:** Estas rutas retornan 404. No usar en nueva funcionalidad.

---

**Documento generado:** 2025-10-27
**Versión:** 1.0
**Total de Rutas:** 60+
