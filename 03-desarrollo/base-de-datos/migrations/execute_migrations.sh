#!/bin/bash

# ============================================================
# GAMILIT Platform - Migration Execution Script
# ============================================================
# Description: Executes all maya_rank standardization migrations
# Author: GAMILIT Team
# Date: 2025-10-28
# Version: 1.0
#
# Usage:
#   ./execute_migrations.sh [environment]
#
# Environments:
#   dev      - Development database
#   staging  - Staging database
#   prod     - Production database (requires confirmation)
#
# Prerequisites:
#   - PostgreSQL client (psql) installed
#   - Database connection configured
#   - Backup completed before running
#
# ============================================================

set -e  # Exit on any error

# ============================================================
# Configuration
# ============================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MIGRATIONS_DIR="${SCRIPT_DIR}"
ROLLBACK_DIR="${SCRIPT_DIR}/rollbacks"

# Default database connection (override with environment variables)
DB_HOST="${DB_HOST:-localhost}"
DB_PORT="${DB_PORT:-5432}"
DB_NAME="${DB_NAME:-gamilit_platform}"
DB_USER="${DB_USER:-postgres}"

# Migration files in execution order
MIGRATIONS=(
    "000_schema_migrations_table.sql"
    "001.5_migrate_user_ranks_to_maya_rank.sql"
    "001.6_rename_modules_maya_columns.sql"
    "001.7_update_functions_to_maya_rank.sql"
    "002_eliminate_legacy_rango_maya_enum.sql"
)

# ============================================================
# Color codes for output
# ============================================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# ============================================================
# Functions
# ============================================================

print_header() {
    echo ""
    echo "============================================================"
    echo "$1"
    echo "============================================================"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

check_prerequisites() {
    print_header "Checking Prerequisites"

    # Check if psql is installed
    if ! command -v psql &> /dev/null; then
        print_error "psql command not found. Please install PostgreSQL client."
        exit 1
    fi
    print_success "psql found: $(psql --version)"

    # Check database connection
    print_info "Testing database connection..."
    if ! psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" -c "SELECT 1;" &> /dev/null; then
        print_error "Cannot connect to database. Please check connection settings."
        exit 1
    fi
    print_success "Database connection successful"

    # Check if migration files exist
    for migration in "${MIGRATIONS[@]}"; do
        if [ ! -f "${MIGRATIONS_DIR}/${migration}" ]; then
            print_error "Migration file not found: ${migration}"
            exit 1
        fi
    done
    print_success "All migration files found"
}

check_migration_status() {
    print_header "Checking Migration Status"

    # Check if schema_migrations table exists
    if ! psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
         -c "SELECT 1 FROM public.schema_migrations LIMIT 1;" &> /dev/null; then
        print_warning "schema_migrations table does not exist (will be created)"
    else
        print_info "Current migration status:"
        psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
             -c "SELECT version, description, status, executed_at FROM public.schema_migrations ORDER BY version;"
    fi
}

execute_migration() {
    local migration_file=$1
    local migration_version=$(echo "$migration_file" | cut -d'_' -f1)

    print_info "Executing migration: $migration_file"

    # Check if already applied
    if psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
         -t -c "SELECT 1 FROM public.schema_migrations WHERE version='$migration_version' AND status='success';" 2>/dev/null | grep -q 1; then
        print_warning "Migration $migration_version already applied (skipping)"
        return 0
    fi

    # Execute migration
    local start_time=$(date +%s)

    if psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
         -f "${MIGRATIONS_DIR}/${migration_file}"; then

        local end_time=$(date +%s)
        local duration=$((end_time - start_time))

        print_success "Migration $migration_version completed in ${duration}s"
        return 0
    else
        print_error "Migration $migration_version failed"
        return 1
    fi
}

execute_all_migrations() {
    print_header "Executing Migrations"

    local failed=0

    for migration in "${MIGRATIONS[@]}"; do
        if ! execute_migration "$migration"; then
            failed=1
            break
        fi
        echo ""
    done

    if [ $failed -eq 1 ]; then
        print_error "Migration execution failed"
        print_warning "Check the error above and consider rolling back"
        return 1
    fi

    print_success "All migrations completed successfully"
    return 0
}

verify_migrations() {
    print_header "Verifying Migrations"

    # Check maya_rank type exists
    if psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
         -t -c "SELECT 1 FROM pg_type WHERE typname = 'maya_rank';" | grep -q 1; then
        print_success "maya_rank type exists"
    else
        print_error "maya_rank type not found"
        return 1
    fi

    # Check rango_maya type does NOT exist (after migration 002)
    if psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
         -t -c "SELECT 1 FROM pg_type WHERE typname = 'rango_maya';" | grep -q 1; then
        print_warning "rango_maya type still exists (migration 002 may not be complete)"
    else
        print_success "rango_maya type removed (migration 002 complete)"
    fi

    # Check columns were renamed
    if psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
         -t -c "SELECT 1 FROM information_schema.columns WHERE table_name='modules' AND column_name='maya_rank_minimum';" | grep -q 1; then
        print_success "modules columns renamed correctly"
    else
        print_error "modules columns not renamed"
        return 1
    fi

    print_success "All verifications passed"
    return 0
}

print_final_status() {
    print_header "Final Migration Status"

    psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
         -c "SELECT version, description, status, executed_at, execution_time_ms FROM public.schema_migrations ORDER BY version;"

    echo ""
    print_success "Migration series complete!"
    print_info "Database version: v1.1 (Maya rank standardized)"
}

# ============================================================
# Main Script
# ============================================================

main() {
    local environment=${1:-dev}

    print_header "GAMILIT Migration Execution Script"
    print_info "Environment: $environment"
    print_info "Database: $DB_NAME on $DB_HOST:$DB_PORT"
    print_info "User: $DB_USER"

    # Production safety check
    if [ "$environment" = "prod" ]; then
        print_warning "You are about to run migrations on PRODUCTION!"
        read -p "Type 'EXECUTE PRODUCTION MIGRATIONS' to continue: " confirmation
        if [ "$confirmation" != "EXECUTE PRODUCTION MIGRATIONS" ]; then
            print_error "Production migration cancelled"
            exit 1
        fi
    fi

    # Execute migration pipeline
    check_prerequisites || exit 1
    check_migration_status

    # Confirm execution
    read -p "Proceed with migration execution? (y/N): " proceed
    if [ "$proceed" != "y" ] && [ "$proceed" != "Y" ]; then
        print_warning "Migration execution cancelled"
        exit 0
    fi

    # Execute migrations
    if execute_all_migrations; then
        verify_migrations
        print_final_status
        exit 0
    else
        print_error "Migration execution failed"
        print_info "Consider running rollback scripts in reverse order"
        exit 1
    fi
}

# Run main function
main "$@"
