# Guía de Contribución - Documentación GLIT

## 📋 Convenciones de Nombres

### Archivos Markdown
- **Formato:** `lowercase-with-hyphens.md`
- **Evitar:** MAYÚSCULAS, guiones_bajos, CamelCase
- **Excepción:** `README.md` (siempre en mayúsculas)

**Ejemplos:**
- ✅ `gamification-comprehensive-guide.md`
- ✅ `api-integration.md`
- ❌ `GAMIFICATION_GUIDE.md`
- ❌ `ApiIntegration.md`

### Carpetas
- **Formato:** `lowercase-with-hyphens` o `NN-topic-name` (con numeración)
- **Numeración:** Usar cuando hay orden lógico (00-09)

**Ejemplos:**
- ✅ `01-architecture/`
- ✅ `backend/modules/gamification/`
- ❌ `Architecture_Docs/`

### Archivos SQL
- **DDL:** `/database/clean_ddl/NN_description.sql` (00-12)
- **Migrations:** `/database/migrations/NNN_description.sql` (001-999)
- **Seed data:** `/database/seed_data/NN_category_seed.sql` (01-99)

**Ejemplos:**
- ✅ `001_auth_advanced_tables.sql`
- ✅ `01_achievements_seed.sql`
- ❌ `auth_tables.sql` (sin numeración)
- ❌ `001-auth-tables.sql` (guiones en vez de guiones bajos)

---

## 📁 Dónde Colocar Nuevos Documentos

### Documentación de Análisis
📂 **Ubicación:** `/09-analysis/`

**Subcategorías:**
- `/09-analysis/backend-analysis/` - Análisis de backend
- `/09-analysis/database-analysis/` - Análisis de base de datos
- `/09-analysis/gamification/` - Análisis de sistema de gamificación
- `/09-analysis/` (raíz) - Índices y análisis generales

**Cuándo usar:** Reportes de análisis técnico, estudios de código existente, evaluaciones de rendimiento.

---

### Documentación Frontend
📂 **Ubicación:** `/03-frontend/`

**Estructura:**
```
03-frontend/
├── 00-architecture-analysis.md
├── apps/
│   ├── admin/
│   ├── student/
│   └── teacher/
├── features/
│   ├── auth/
│   ├── gamification/
│   ├── mechanics/
│   └── notifications/
├── gamification/
└── accessibility/
```

**Cuándo usar:** Documentación de componentes React, arquitectura frontend, guías de UI/UX.

---

### Documentación Backend
📂 **Ubicación:** `/backend/modules/`

**Estructura:**
```
backend/modules/
├── admin/
├── educational/
├── gamification/
└── teacher/
```

**Cuándo usar:** Documentación de APIs, endpoints, servicios, lógica de negocio.

---

### Documentación de Base de Datos
📂 **Ubicación:** `/06-database/`

**Estructura:**
```
06-database/
├── 00-start-here.md
├── setup-checklist.md
├── ddl/                    # Dumps de documentación
├── migrations/             # Docs de migraciones
└── seed-data/              # Docs de datos semilla
```

**Cuándo usar:** Documentación de schema, migraciones, queries comunes, procedimientos.

---

### Reportes de Implementación
📂 **Ubicación:** `/implementation-reports/`

**Ejemplos:**
- `EPIC-001-report.md`
- `fase-2-summary.md`

**Cuándo usar:** Reportes post-implementación de EPICs, fases del proyecto, features grandes.

---

### Documentación de Sprints
📂 **Ubicación:** `/06-sprints/SPRINT-N/`

**Estructura por sprint:**
```
SPRINT-N/
├── completion-summary.md
├── sprint-plan.md
├── implementation-report.md
└── [otros docs específicos]
```

**Cuándo usar:** Documentación relacionada con sprints específicos.

---

### Arquitectura y Diseño
📂 **Ubicación:** `/01-architecture/`

**Cuándo usar:** Documentos de arquitectura del sistema, diagramas, decisiones de diseño, patrones.

---

### Configuración y Setup
📂 **Ubicación:** `/02-setup/`

**Cuándo usar:** Guías de instalación, configuración de entornos, DevOps, deployment.

---

## 🚫 Dónde NO Colocar Documentación

### ❌ NO en `/home/isem/workspace/projects/glit/backend/` (excepto READMEs)
**Razón:** El código del backend debe estar separado de la documentación extensa.

**Permitido:**
- `README.md` (overview del módulo)
- `QUICK_START.md` / `QUICKSTART.md` (inicio rápido)
- `TESTING_GUIDE.md` (guía de testing)
- `QUICK_REFERENCE.md` (referencia rápida)

**No permitido:**
- Reportes de implementación
- Análisis extensos
- Documentación de APIs (va en `/docs/backend/modules/`)

---

### ❌ NO en `/home/isem/workspace/glit-platform-v2/` (excepto READMEs)
**Razón:** El código del frontend debe estar separado de la documentación.

**Permitido:**
- `README.md` (overview del proyecto)
- `public/README.md`, `dist/README.md` (README de carpetas específicas)
- `INSTALLATION.md`, `SETUP.md`, `SUMMARY.md` (dentro de apps)

**No permitido:**
- Análisis de componentes
- Reportes de implementación
- Guías de features (van en `/docs/03-frontend/`)

---

### ❌ NO archivos SQL fuera de `/database/`
**Razón:** Todos los archivos SQL deben estar centralizados.

**Ubicación correcta:**
- DDL → `/database/clean_ddl/`
- Migrations → `/database/migrations/`
- Seeds → `/database/seed_data/`

---

## ✅ Proceso de Contribución

### 1. Crear nueva documentación

```bash
# 1. Ubicar la carpeta correcta según las guías arriba
cd /home/isem/workspace/workspace-gamilit/docs/historico-glit/[carpeta-apropiada]

# 2. Crear archivo con convención de nombres
touch mi-nuevo-documento.md

# 3. Escribir contenido con estructura clara:
#    - Título principal (# H1)
#    - Tabla de contenido si es largo
#    - Secciones bien organizadas
#    - Ejemplos de código cuando aplique
#    - Links a archivos relacionados
```

### 2. Actualizar documentación existente

```bash
# 1. Localizar el archivo
find /home/isem/workspace/docs/projects/glit -name "*keyword*.md"

# 2. Editar contenido
# 3. Actualizar fecha de última modificación en el archivo
# 4. Actualizar índices si corresponde
```

### 3. Mover/Reorganizar documentación

```bash
# IMPORTANTE: Crear backup primero
cp archivo.md archivo.md.backup

# Mover con mv (no copiar)
mv origen/archivo.md destino/archivo.md

# Buscar referencias al archivo movido
grep -r "origen/archivo.md" /home/isem/workspace/docs/

# Actualizar referencias encontradas
```

---

## 🔍 Verificar Estructura

Antes de hacer commit de cambios en documentación, ejecutar:

```bash
cd /home/isem/workspace/docs/projects/glit
./scripts/verify-structure.sh
```

El script verificará:
- ✅ No hay carpetas vacías
- ✅ No hay archivos .md mal ubicados en proyectos
- ✅ No hay archivos .sql fuera de /database
- ✅ Migrations están numeradas correctamente

---

## 📝 Template para Nuevo Documento

```markdown
# Título del Documento

**Fecha:** YYYY-MM-DD
**Autor:** [Tu nombre]
**Última actualización:** YYYY-MM-DD

## Tabla de Contenido

- [Resumen](#resumen)
- [Sección 1](#sección-1)
- [Sección 2](#sección-2)
- [Referencias](#referencias)

---

## Resumen

Breve descripción del contenido (2-3 oraciones).

---

## Sección 1

Contenido...

### Subsección 1.1

Contenido...

---

## Referencias

- [Link a documento relacionado](./otro-documento.md)
- [Link a código fuente](../../projects/glit/backend/src/...)
```

---

## 🎯 Mejores Prácticas

### ✅ Hacer

1. **Usar paths relativos** en links entre documentos
2. **Actualizar índices** cuando agregues documentos nuevos
3. **Incluir ejemplos de código** cuando sea relevante
4. **Mantener documentos concisos** (< 500 líneas idealmente)
5. **Usar tablas** para comparaciones y listados estructurados
6. **Incluir diagramas** cuando ayuden a explicar (Mermaid, imágenes)
7. **Referenciar archivos de código** con paths completos: `src/file.ts:123`

### ❌ Evitar

1. **Duplicar contenido** entre documentos
2. **Usar paths absolutos** que dependan de tu máquina
3. **Documentos monolíticos** de miles de líneas (dividir en varios)
4. **Capturas de pantalla** sin texto alternativo
5. **Links rotos** - siempre verificar antes de commit
6. **Información desactualizada** - marcar claramente si algo es legacy

---

## 📞 Preguntas

Si tienes dudas sobre dónde colocar documentación:

1. **Revisa esta guía** primero
2. **Busca documentos similares** existentes
3. **Consulta el CHANGELOG** para ver decisiones pasadas
4. **Pregunta al equipo** si aún no está claro

---

## 📚 Recursos Relacionados

- [CHANGELOG de limpieza 2025](./CHANGELOG-CLEANUP-2025.md) - Cambios recientes
- [README principal](./README.md) - Overview del proyecto
- [INDEX.md](./INDEX.md) - Índice maestro de documentación
- [Script de verificación](./scripts/verify-structure.sh) - Validar estructura

---

**Última actualización:** 2025-10-21
**Versión:** 1.0
