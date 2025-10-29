# Índice de Triggers - gamilit_platform

**Fecha de extracción:** 2025-10-27  
**Total de triggers:** 30

## Resumen por Schema

| Schema | Cantidad | Porcentaje |
|--------|----------|------------|
| auth_management | 6 | 20.0% |
| gamification_system | 6 | 20.0% |
| social_features | 5 | 16.7% |
| educational_content | 4 | 13.3% |
| content_management | 3 | 10.0% |
| progress_tracking | 3 | 10.0% |
| system_configuration | 2 | 6.7% |
| audit_logging | 1 | 3.3% |

## Triggers Críticos

### 1. Gamificación y Estadísticas
- **trg_initialize_user_stats** (auth_management.profiles)
  - Inicializa estadísticas al crear un perfil
  - AFTER INSERT
  - Función: `initialize_user_stats()`

- **trg_update_user_stats_on_exercise** (progress_tracking.exercise_attempts)
  - Actualiza estadísticas al completar ejercicios
  - AFTER INSERT
  - Función: `update_user_stats_on_exercise_complete()`

### 2. Auditoría
- **trg_audit_profile_changes** (auth_management.profiles)
  - Registra cambios en perfiles para auditoría
  - AFTER UPDATE
  - Función: `audit_profile_changes()`

### 3. Contadores Automáticos
- **trg_update_classroom_count** (social_features.classroom_members)
  - Actualiza contador de miembros en aulas
  - AFTER INSERT OR DELETE
  - Función: `update_classroom_member_count()`

## Triggers por Tipo de Evento

### BEFORE UPDATE (24 triggers)
Mayormente para actualizar campos `updated_at`:
- audit_logging: trg_system_alerts_updated_at
- auth_management: trg_memberships_updated_at, trg_profiles_updated_at, trg_tenants_updated_at, trg_user_roles_updated_at
- content_management: trg_content_templates_updated_at, trg_marie_curie_content_updated_at, trg_media_files_updated_at
- educational_content: trg_assessment_rubrics_updated_at, trg_exercises_updated_at, trg_media_resources_updated_at, trg_modules_updated_at
- gamification_system: trg_achievements_updated_at, trg_comodines_inventory_updated_at, missions_updated_at, notifications_updated_at, trg_user_ranks_updated_at, trg_user_stats_updated_at
- progress_tracking: exercise_submissions_updated_at, trg_module_progress_updated_at
- social_features: trg_classroom_members_updated_at, trg_classrooms_updated_at, trg_schools_updated_at, trg_teams_updated_at
- system_configuration: trg_feature_flags_updated_at, trg_system_settings_updated_at

### AFTER INSERT (2 triggers)
- auth_management.profiles: trg_initialize_user_stats
- progress_tracking.exercise_attempts: trg_update_user_stats_on_exercise

### AFTER UPDATE (1 trigger)
- auth_management.profiles: trg_audit_profile_changes

### AFTER INSERT OR DELETE (1 trigger)
- social_features.classroom_members: trg_update_classroom_count

## Detalle por Schema

### audit_logging (1 trigger)
1. `01-trg_system_alerts_updated_at.sql` - system_alerts

### auth_management (6 triggers)
2. `02-trg_memberships_updated_at.sql` - memberships
3. `03-trg_audit_profile_changes.sql` - profiles (AUDITORÍA)
4. `04-trg_initialize_user_stats.sql` - profiles (GAMIFICACIÓN)
5. `05-trg_profiles_updated_at.sql` - profiles
6. `06-trg_tenants_updated_at.sql` - tenants
7. `07-trg_user_roles_updated_at.sql` - user_roles

### content_management (3 triggers)
8. `08-trg_content_templates_updated_at.sql` - content_templates
9. `09-trg_marie_curie_content_updated_at.sql` - marie_curie_content
10. `10-trg_media_files_updated_at.sql` - media_files

### educational_content (4 triggers)
11. `11-trg_assessment_rubrics_updated_at.sql` - assessment_rubrics
12. `12-trg_exercises_updated_at.sql` - exercises
13. `13-trg_media_resources_updated_at.sql` - media_resources
14. `14-trg_modules_updated_at.sql` - modules

### gamification_system (6 triggers)
15. `15-trg_achievements_updated_at.sql` - achievements
16. `16-trg_comodines_inventory_updated_at.sql` - comodines_inventory
17. `17-missions_updated_at.sql` - missions
18. `18-notifications_updated_at.sql` - notifications
19. `19-trg_user_ranks_updated_at.sql` - user_ranks
20. `20-trg_user_stats_updated_at.sql` - user_stats

### progress_tracking (3 triggers)
21. `21-trg_update_user_stats_on_exercise.sql` - exercise_attempts (GAMIFICACIÓN)
22. `22-exercise_submissions_updated_at.sql` - exercise_submissions
23. `23-trg_module_progress_updated_at.sql` - module_progress

### social_features (5 triggers)
24. `24-trg_classroom_members_updated_at.sql` - classroom_members
25. `25-trg_update_classroom_count.sql` - classroom_members (CONTADOR)
26. `26-trg_classrooms_updated_at.sql` - classrooms
27. `27-trg_schools_updated_at.sql` - schools
28. `28-trg_teams_updated_at.sql` - teams

### system_configuration (2 triggers)
29. `29-trg_feature_flags_updated_at.sql` - feature_flags
30. `30-trg_system_settings_updated_at.sql` - system_settings

## Notas

### Triggers de ML Coins
No se encontraron triggers específicos para auto-creditar ML Coins en `exercise_submissions`. 
La lógica de crédito de monedas podría estar implementada a nivel de aplicación o en la función `update_user_stats_on_exercise_complete()` que se ejecuta en `exercise_attempts`.

### Funciones Trigger Más Utilizadas
1. `update_updated_at_column()` - 24 triggers (80%)
2. Funciones especializadas - 6 triggers (20%)

### Schemas Sin Triggers
Ninguno. Todos los schemas principales tienen al menos un trigger.

## Estructura de Archivos

```
schemas/
├── audit_logging/triggers/
├── auth_management/triggers/
├── content_management/triggers/
├── educational_content/triggers/
├── gamification_system/triggers/
├── progress_tracking/triggers/
├── social_features/triggers/
└── system_configuration/triggers/
```

Cada archivo sigue el formato: `NN-trigger_name.sql`
