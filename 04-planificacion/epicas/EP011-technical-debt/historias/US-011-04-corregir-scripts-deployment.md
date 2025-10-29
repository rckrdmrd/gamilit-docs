# US-011-04: Corregir Scripts de Deployment

## Información Básica

- **ID**: US-011-04
- **Título**: Corregir Scripts de Deployment con Issues
- **Epic**: EP011 - Deuda Técnica y Correcciones Críticas
- **Categoría**: DevOps / Scripts
- **Sprint**: Inmediato (Pre-Deploy)
- **Estimación**: 1 hora
- **Complejidad**: Baja-Media
- **Prioridad**: P1 - Alta (Deployment Blocker)
- **Estado**: Pendiente

---

## Historia de Usuario

**Como** DevOps Engineer del proyecto GAMILIT
**Quiero** corregir 2 scripts de deployment con errores identificados
**Para** permitir deployments automatizados y setup de desarrollo sin errores

---

## Contexto y Problema

### Situación Actual

**Scripts con Issues:**

1. **`db-setup.sh`**
   - **Issue:** Ruta hardcodeada incorrecta para archivos DDL
   - **Línea 26:** `DDL_DIR="/ruta/incorrecta"`
   - **Impacto:** Script falla al no encontrar archivos de schema
   - **Ubicación:** `/gamilit-deployment-scripts/scripts/database/db-setup.sh`

2. **`dev-start.sh`**
   - **Issue:** Contraseña hardcodeada en sudo command
   - **Línea 87:** `echo "2023" | sudo -S service postgresql start`
   - **Riesgo de Seguridad:** Contraseña en plain text en repositorio
   - **Impacto:** Script falla si contraseña cambió, mala práctica de seguridad
   - **Ubicación:** `/gamilit-deployment-scripts/scripts/setup/dev-start.sh`

### Impacto del Problema

- ❌ **Deployment Bloqueado:** `db-setup.sh` no puede configurar BD
- ❌ **Setup de Dev Fallido:** Desarrolladores no pueden iniciar entorno local
- ❌ **Riesgo de Seguridad:** Contraseña expuesta en repositorio
- ❌ **Onboarding Difícil:** Nuevos devs no pueden configurar entorno
- ❌ **CI/CD Potencialmente Roto:** Scripts usados en pipelines

---

## Valor de Negocio

### Impacto Inmediato

- **Habilitar Deployments:** Scripts funcionando correctamente
- **Mejorar Seguridad:** Eliminar contraseña hardcodeada
- **Facilitar Onboarding:** Setup de desarrollo sin errores
- **Aumentar Productividad:** Devs pueden iniciar entorno en minutos

### Métricas de Éxito

- ✅ `db-setup.sh` ejecuta sin errores
- ✅ `dev-start.sh` ejecuta sin contraseña hardcodeada
- ✅ Sintaxis bash validada con `bash -n`
- ✅ Scripts testeados en ambiente de desarrollo
- ✅ Documentación de variables de entorno actualizada

---

## Criterios de Aceptación

### CA-01: Corregir db-setup.sh (Ruta DDL)

**Dado** que `db-setup.sh` tiene ruta incorrecta
**Cuando** se corrige la línea 26
**Entonces**
- Ruta apunta a ubicación correcta de archivos DDL
- Ruta usa variable de entorno o ruta absoluta documentada
- Script valida que directorio existe antes de continuar
- Sintaxis bash es válida (`bash -n db-setup.sh`)

**Cambio requerido:**
```bash
# ANTES (Línea 26 - db-setup.sh)
DDL_DIR="/ruta/incorrecta"

# DESPUÉS
DDL_DIR="${DDL_DIR:-/home/isem/workspace/docs/projects/glit-docs-backup/06-database/ddl}"

# O mejor aún, con validación:
DDL_DIR="${DDL_DIR:-/home/isem/workspace/docs/projects/glit-docs-backup/06-database/ddl}"
if [ ! -d "$DDL_DIR" ]; then
  echo "❌ Error: DDL directory not found: $DDL_DIR"
  echo "Set DDL_DIR environment variable or check path"
  exit 1
fi
```

**Validación:**
```bash
# Ejecutar script
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/database
bash db-setup.sh

# Expected: Script ejecuta sin "file not found" errors
```

### CA-02: Corregir dev-start.sh (Contraseña Sudo)

**Dado** que `dev-start.sh` tiene contraseña hardcodeada
**Cuando** se corrige la línea 87
**Entonces**
- Contraseña NO está en el script
- Script usa una de las opciones seguras:
  - **Opción 1:** sudo sin password (configurado en sudoers)
  - **Opción 2:** Variable de entorno (si absolutamente necesario)
  - **Opción 3:** Pedir password interactivamente
- Sintaxis bash es válida

**Cambio requerido (Opción 1 - Recomendada):**
```bash
# ANTES (Línea 87 - dev-start.sh)
echo "2023" | sudo -S service postgresql start

# DESPUÉS (Opción 1: Sin password)
sudo service postgresql start

# Configurar en /etc/sudoers (una vez):
# isem ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql start
# isem ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql stop
```

**Alternativa (Opción 2 - Variable de entorno):**
```bash
# Solo si Opción 1 no es posible
if [ -n "$SUDO_PASSWORD" ]; then
  echo "$SUDO_PASSWORD" | sudo -S service postgresql start
else
  # Pedir password interactivamente
  sudo service postgresql start
fi
```

**Validación:**
```bash
# Ejecutar script
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/setup
bash dev-start.sh

# Expected:
# - Si sudoers configurado: Ejecuta sin pedir password
# - Si no configurado: Pide password interactivamente
# - NO usa password hardcodeado
```

### CA-03: Validación de Sintaxis Bash

**Dado** que ambos scripts fueron modificados
**Cuando** se valida sintaxis bash
**Entonces**
- `bash -n db-setup.sh` retorna exit code 0
- `bash -n dev-start.sh` retorna exit code 0
- No hay errores de sintaxis
- ShellCheck no reporta issues críticos

**Comandos de validación:**
```bash
# Validar sintaxis
bash -n /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/database/db-setup.sh
echo "Exit code: $?"
# Expected: Exit code: 0

bash -n /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/setup/dev-start.sh
echo "Exit code: $?"
# Expected: Exit code: 0

# Opcional: ShellCheck (si disponible)
shellcheck db-setup.sh
shellcheck dev-start.sh
# Expected: No critical issues
```

### CA-04: Testing en Ambiente de Desarrollo

**Dado** que los scripts fueron corregidos
**Cuando** se ejecutan en ambiente de desarrollo
**Entonces**
- `db-setup.sh` configura base de datos correctamente
- `dev-start.sh` inicia servicios sin errores
- Scripts generan logs informativos
- Exit codes indican éxito (0) o fallo (!= 0) apropiadamente

**Test de db-setup.sh:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/database

# Ejecutar script
bash db-setup.sh

# Verificar que BD fue configurada
PGPASSWORD='glit_secure_2024' psql \
  -h 74.208.126.102 \
  -p 5432 \
  -U glit_user \
  -d gamilit_platform \
  -c "\dt" | head -20

# Expected: Tablas listadas correctamente
```

**Test de dev-start.sh:**
```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/setup

# Ejecutar script
bash dev-start.sh

# Verificar que PostgreSQL inició
sudo service postgresql status

# Expected: postgresql is running
```

### CA-05: Documentación Actualizada

**Dado** que los scripts fueron modificados
**Cuando** se revisa la documentación
**Entonces**
- README.md incluye instrucciones de configuración de sudoers (si aplica)
- Variables de entorno documentadas (DDL_DIR)
- Ejemplos de uso actualizados
- Troubleshooting común incluido

---

## Especificación Técnica

### Script 1: db-setup.sh

**Ubicación:**
```
/home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/database/db-setup.sh
```

**Problema:** Línea 26 con ruta hardcodeada incorrecta

**Solución:**
```bash
#!/bin/bash
set -e

# Script: db-setup.sh
# Purpose: Setup database schema from DDL files
# Usage: bash db-setup.sh [--env staging|production]

# ============================================================================
# Configuration
# ============================================================================

# DDL directory - can be overridden by environment variable
DDL_DIR="${DDL_DIR:-/home/isem/workspace/docs/projects/glit-docs-backup/06-database/ddl}"

# Validate DDL directory exists
if [ ! -d "$DDL_DIR" ]; then
  echo "❌ Error: DDL directory not found: $DDL_DIR"
  echo ""
  echo "Please ensure:"
  echo "  1. The path is correct"
  echo "  2. Or set DDL_DIR environment variable:"
  echo "     export DDL_DIR=/path/to/ddl"
  echo ""
  exit 1
fi

echo "✅ DDL directory found: $DDL_DIR"

# Count DDL files
DDL_COUNT=$(find "$DDL_DIR" -name "*.sql" | wc -l)
echo "Found $DDL_COUNT DDL files"

if [ "$DDL_COUNT" -eq 0 ]; then
  echo "⚠️  Warning: No DDL files found in $DDL_DIR"
  exit 1
fi

# ============================================================================
# Database Connection
# ============================================================================

DB_HOST="${DB_HOST:-74.208.126.102}"
DB_PORT="${DB_PORT:-5432}"
DB_USER="${DB_USER:-glit_user}"
DB_NAME="${DB_NAME:-gamilit_platform}"
DB_PASSWORD="${DB_PASSWORD:-glit_secure_2024}"

export PGPASSWORD="$DB_PASSWORD"

echo "Connecting to database: $DB_USER@$DB_HOST:$DB_PORT/$DB_NAME"

# Test connection
if ! psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" -c "SELECT 1" > /dev/null 2>&1; then
  echo "❌ Error: Cannot connect to database"
  exit 1
fi

echo "✅ Database connection successful"

# ============================================================================
# Execute DDL Files
# ============================================================================

echo ""
echo "Executing DDL files..."

for ddl_file in "$DDL_DIR"/*.sql; do
  if [ -f "$ddl_file" ]; then
    echo "  - $(basename "$ddl_file")"

    if psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" -f "$ddl_file" > /dev/null 2>&1; then
      echo "    ✅ Success"
    else
      echo "    ❌ Failed"
      echo "    Check file: $ddl_file"
      exit 1
    fi
  fi
done

echo ""
echo "═══════════════════════════════════════"
echo "✅ Database setup completed successfully"
echo "═══════════════════════════════════════"

unset PGPASSWORD
```

### Script 2: dev-start.sh

**Ubicación:**
```
/home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/setup/dev-start.sh
```

**Problema:** Línea 87 con contraseña hardcodeada

**Solución (Opción 1 - Sin Password):**
```bash
#!/bin/bash
set -e

# Script: dev-start.sh
# Purpose: Start development environment services
# Usage: bash dev-start.sh

# ============================================================================
# Configuration
# ============================================================================

echo "Starting GAMILIT Development Environment..."
echo ""

# ============================================================================
# Start PostgreSQL
# ============================================================================

echo "Starting PostgreSQL service..."

# Check if PostgreSQL is already running
if sudo service postgresql status > /dev/null 2>&1; then
  echo "✅ PostgreSQL is already running"
else
  # Start PostgreSQL (requires sudo without password configured)
  # To configure: sudo visudo
  # Add: isem ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql *

  if sudo service postgresql start; then
    echo "✅ PostgreSQL started successfully"

    # Wait for PostgreSQL to be ready
    echo "Waiting for PostgreSQL to be ready..."
    sleep 3

    # Verify connection
    if PGPASSWORD='glit_secure_2024' psql -h localhost -U glit_user -d gamilit_platform -c "SELECT 1" > /dev/null 2>&1; then
      echo "✅ PostgreSQL is ready"
    else
      echo "⚠️  PostgreSQL started but not ready yet. Please wait a moment."
    fi
  else
    echo "❌ Failed to start PostgreSQL"
    echo ""
    echo "Please ensure:"
    echo "  1. PostgreSQL is installed"
    echo "  2. Sudo is configured for postgresql service"
    echo "     Run: sudo visudo"
    echo "     Add: $(whoami) ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql *"
    echo ""
    exit 1
  fi
fi

# ============================================================================
# Start Backend
# ============================================================================

echo ""
echo "Starting Backend service..."

BACKEND_DIR="/home/isem/workspace/workspace-gamilit/projects/gamilit-platform-backend"

if [ ! -d "$BACKEND_DIR" ]; then
  echo "❌ Backend directory not found: $BACKEND_DIR"
  exit 1
fi

cd "$BACKEND_DIR"

# Check if already running
if pgrep -f "node.*gamilit-backend" > /dev/null; then
  echo "✅ Backend is already running"
else
  npm run dev > /tmp/gamilit-backend.log 2>&1 &
  BACKEND_PID=$!

  echo "✅ Backend started (PID: $BACKEND_PID)"
  echo "   Logs: tail -f /tmp/gamilit-backend.log"
fi

# ============================================================================
# Start Frontend
# ============================================================================

echo ""
echo "Starting Frontend service..."

FRONTEND_DIR="/home/isem/workspace/workspace-gamilit/projects/gamilit-platform-web"

if [ ! -d "$FRONTEND_DIR" ]; then
  echo "❌ Frontend directory not found: $FRONTEND_DIR"
  exit 1
fi

cd "$FRONTEND_DIR"

# Check if already running
if pgrep -f "vite" > /dev/null; then
  echo "✅ Frontend is already running"
else
  npm run dev > /tmp/gamilit-frontend.log 2>&1 &
  FRONTEND_PID=$!

  echo "✅ Frontend started (PID: $FRONTEND_PID)"
  echo "   Logs: tail -f /tmp/gamilit-frontend.log"
fi

# ============================================================================
# Summary
# ============================================================================

echo ""
echo "═══════════════════════════════════════"
echo "✅ Development environment started"
echo "═══════════════════════════════════════"
echo ""
echo "Services:"
echo "  PostgreSQL: Running"
echo "  Backend:    http://localhost:3006"
echo "  Frontend:   http://localhost:5173"
echo ""
echo "Logs:"
echo "  Backend:  tail -f /tmp/gamilit-backend.log"
echo "  Frontend: tail -f /tmp/gamilit-frontend.log"
echo ""
```

### Configuración de Sudoers (Para dev-start.sh)

**Archivo:** `/etc/sudoers.d/gamilit-dev` (crear con `sudo visudo -f /etc/sudoers.d/gamilit-dev`)

```bash
# Allow user to manage PostgreSQL service without password
# For GAMILIT development environment

isem ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql start
isem ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql stop
isem ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql restart
isem ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql status
```

**Aplicar configuración:**
```bash
# Crear archivo de configuración
sudo visudo -f /etc/sudoers.d/gamilit-dev

# Pegar contenido arriba

# Guardar y salir (Ctrl+X, Y, Enter)

# Validar sintaxis
sudo visudo -c

# Expected: parsed OK
```

---

## Pasos de Implementación

### Paso 1: Preparación (10 minutos)

#### 1.1 Backup de Scripts

```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts

# Backup de db-setup.sh
cp database/db-setup.sh database/db-setup.sh.backup.$(date +%Y%m%d_%H%M%S)

# Backup de dev-start.sh
cp setup/dev-start.sh setup/dev-start.sh.backup.$(date +%Y%m%d_%H%M%S)

echo "✅ Backups created"
```

#### 1.2 Verificar Estado Actual

```bash
# Verificar línea problemática en db-setup.sh
grep -n "DDL_DIR" /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/database/db-setup.sh

# Verificar línea problemática en dev-start.sh
grep -n "sudo -S" /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/setup/dev-start.sh
```

### Paso 2: Corregir db-setup.sh (20 minutos)

#### 2.1 Editar Archivo

```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/database

# Opción 1: Edición manual
nano db-setup.sh
# O: code db-setup.sh

# Reemplazar línea 26 según especificación técnica arriba
```

#### 2.2 Validar Sintaxis

```bash
# Validar sintaxis bash
bash -n db-setup.sh

if [ $? -eq 0 ]; then
  echo "✅ Sintaxis válida"
else
  echo "❌ Error de sintaxis - revisar archivo"
fi
```

#### 2.3 Testing

```bash
# Test dry-run (si script soporta)
bash db-setup.sh --dry-run

# O ejecutar en ambiente de test
DDL_DIR="/home/isem/workspace/docs/projects/glit-docs-backup/06-database/ddl" \
bash db-setup.sh

# Expected: Script ejecuta sin "file not found"
```

### Paso 3: Corregir dev-start.sh (30 minutos)

#### 3.1 Configurar Sudoers (Opción Recomendada)

```bash
# Crear archivo de configuración sudoers
sudo visudo -f /etc/sudoers.d/gamilit-dev

# Agregar contenido (ver especificación técnica arriba)

# Validar configuración
sudo visudo -c

# Expected: parsed OK
```

#### 3.2 Editar Archivo

```bash
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/setup

# Editar dev-start.sh
nano dev-start.sh
# O: code dev-start.sh

# Reemplazar línea 87 según especificación técnica
# ANTES: echo "2023" | sudo -S service postgresql start
# DESPUÉS: sudo service postgresql start
```

#### 3.3 Validar Sintaxis

```bash
# Validar sintaxis bash
bash -n dev-start.sh

if [ $? -eq 0 ]; then
  echo "✅ Sintaxis válida"
else
  echo "❌ Error de sintaxis - revisar archivo"
fi
```

#### 3.4 Testing

```bash
# Test script completo
bash dev-start.sh

# Expected:
# ✅ PostgreSQL started (sin pedir password)
# ✅ Backend started
# ✅ Frontend started

# Verificar servicios
sudo service postgresql status
pgrep -a node | grep gamilit
pgrep -a vite
```

### Paso 4: Documentación (10 minutos)

#### 4.1 Actualizar README

```bash
# Actualizar documentación
cat >> /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/README.md << 'EOF'

## Setup de Desarrollo

### Prerequisitos

1. **Configurar Sudoers (para dev-start.sh)**

```bash
sudo visudo -f /etc/sudoers.d/gamilit-dev

# Agregar:
isem ALL=(ALL) NOPASSWD: /usr/sbin/service postgresql *
```

2. **Variables de Entorno (opcionales)**

```bash
export DDL_DIR="/path/to/ddl"  # Para db-setup.sh
export DB_HOST="74.208.126.102"
export DB_USER="glit_user"
```

### Uso

#### Configurar Base de Datos

```bash
cd scripts/database
bash db-setup.sh
```

#### Iniciar Ambiente de Desarrollo

```bash
cd scripts/setup
bash dev-start.sh
```

### Troubleshooting

**db-setup.sh: DDL directory not found**
- Verificar ruta: `/home/isem/workspace/docs/projects/glit-docs-backup/06-database/ddl`
- O configurar: `export DDL_DIR=/path/to/ddl`

**dev-start.sh: sudo requires password**
- Configurar sudoers (ver prerequisitos arriba)
- O ejecutar script con: `sudo bash dev-start.sh`
EOF
```

---

## Testing y Validación

### Test 1: db-setup.sh

```bash
# Full test de db-setup.sh
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/database

# Ejecutar script
time bash db-setup.sh

# Expected output:
# ✅ DDL directory found: /home/isem/workspace/docs/projects/glit-docs-backup/06-database/ddl
# Found X DDL files
# Connecting to database...
# ✅ Database connection successful
# Executing DDL files...
#   - file1.sql
#     ✅ Success
# ...
# ✅ Database setup completed successfully

# Verificar exit code
echo "Exit code: $?"
# Expected: 0
```

### Test 2: dev-start.sh

```bash
# Full test de dev-start.sh
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/setup

# Ejecutar script
bash dev-start.sh

# Expected output:
# Starting GAMILIT Development Environment...
# Starting PostgreSQL service...
# ✅ PostgreSQL started successfully
# ✅ PostgreSQL is ready
# Starting Backend service...
# ✅ Backend started (PID: XXXX)
# Starting Frontend service...
# ✅ Frontend started (PID: YYYY)
# ═══════════════════════════════════════
# ✅ Development environment started
# ═══════════════════════════════════════

# Verificar servicios
sudo service postgresql status  # Running
curl http://localhost:3006/api/health  # Backend OK
curl http://localhost:5173  # Frontend OK
```

### Test 3: Validación con ShellCheck

```bash
# Si ShellCheck está disponible
shellcheck /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/database/db-setup.sh
shellcheck /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts/setup/dev-start.sh

# Expected: No critical issues
```

---

## Checklist de Validación

### Pre-Corrección
- [ ] Backups de scripts originales creados
- [ ] Issues identificados claramente
- [ ] Soluciones documentadas

### Corrección de db-setup.sh
- [ ] Línea 26 corregida (DDL_DIR con variable de entorno)
- [ ] Validación de directorio agregada
- [ ] Sintaxis bash validada: ✅
- [ ] Script ejecuta sin errores: ✅
- [ ] Archivos DDL encontrados: ✅

### Corrección de dev-start.sh
- [ ] Sudoers configurado (si aplica)
- [ ] Línea 87 corregida (sin contraseña hardcodeada)
- [ ] Sintaxis bash validada: ✅
- [ ] Script ejecuta sin pedir password: ✅
- [ ] Servicios inician correctamente: ✅

### Testing
- [ ] db-setup.sh ejecuta completamente: ✅
- [ ] dev-start.sh ejecuta completamente: ✅
- [ ] PostgreSQL inicia: ✅
- [ ] Backend inicia: ✅
- [ ] Frontend inicia: ✅
- [ ] Exit codes correctos (0 para éxito): ✅

### Documentación
- [ ] README actualizado con instrucciones
- [ ] Variables de entorno documentadas
- [ ] Troubleshooting incluido
- [ ] Ejemplos de uso claros

### Seguridad
- [ ] No hay contraseñas hardcodeadas en scripts
- [ ] Sudoers configurado correctamente
- [ ] Permisos de archivos apropiados

---

## Rollback Plan

### Si Scripts No Funcionan

```bash
# Restaurar desde backup
cd /home/isem/workspace/workspace-gamilit/projects/gamilit-deployment-scripts/scripts

# Restaurar db-setup.sh
cp database/db-setup.sh.backup.TIMESTAMP database/db-setup.sh

# Restaurar dev-start.sh
cp setup/dev-start.sh.backup.TIMESTAMP setup/dev-start.sh

# Verificar restauración
bash -n database/db-setup.sh
bash -n setup/dev-start.sh
```

### Si Sudoers Causa Problemas

```bash
# Remover configuración de sudoers
sudo rm /etc/sudoers.d/gamilit-dev

# Validar que sudoers está OK
sudo visudo -c
```

---

## Dependencias

### Prerequisitos
- Bash shell disponible
- Sudo configurado (para dev-start.sh)
- PostgreSQL instalado
- Node.js y npm disponibles

### Dependencias de Otros US
- **US-011-01, 02, 03:** No bloqueantes (independientes)
- **US-011-05:** Puede beneficiarse de scripts corregidos

---

## Riesgos

### Riesgo 1: Configuración de Sudoers Incorrecta
**Probabilidad:** BAJA
**Impacto:** MEDIO
**Mitigación:** Usar `sudo visudo -c` para validar, tener acceso root alternativo
**Plan B:** Remover configuración, usar script sin sudo

### Riesgo 2: Scripts Rompen Otros Procesos
**Probabilidad:** MUY BAJA
**Impacto:** BAJO
**Mitigación:** Backups de scripts originales, testing en ambiente aislado
**Plan B:** Restaurar desde backup

---

## Definición de Hecho

- [x] db-setup.sh corregido y funcionando
- [x] dev-start.sh corregido y funcionando
- [x] No hay contraseñas hardcodeadas
- [x] Sintaxis bash validada para ambos scripts
- [x] Scripts testeados en ambiente de desarrollo
- [x] PostgreSQL inicia correctamente
- [x] Backend y Frontend inician sin errores
- [x] Documentación actualizada (README)
- [x] Variables de entorno documentadas
- [x] Troubleshooting incluido

---

## Referencias

- [Análisis GLIT→GAMILIT](/home/isem/workspace/docs/projects/glit-analisys/REPORTE-FINAL-COMPLETO.md)
- [Acciones Inmediatas - Acción 4](/home/isem/workspace/docs/projects/glit-analisys/ACCIONES-INMEDIATAS.md#4-corregir-scripts-con-issues-1-hora)
- [Bash Best Practices](https://google.github.io/styleguide/shellguide.html)

---

**Creado:** 2025-10-28
**Origen:** Análisis técnico GLIT→GAMILIT
**Asignado A:** DevOps Engineer
**Tiempo Real Estimado:** 1 hora
**Complejidad Real:** Baja-Media
