# Contenido Educativo - Seed Data

Este directorio contiene los scripts SQL para poblar el contenido educativo de la plataforma Gamilit.

## Estructura de Archivos

```
educational_content/
├── 00-apply-all-educational-content.sh  # Script consolidado para aplicar todo
├── 01-seed-modules.sql                  # 4 módulos educativos
├── 02-seed-assessment_rubrics.sql       # Rúbricas de evaluación
├── 05-seed-module1-complete.sql         # 5 ejercicios completos del Módulo 1
├── 03-seed-exercises.sql                # [DEPRECADO] Ejercicios antiguos
├── 03-seed-exercises-simple.sql         # [DEPRECADO] Versión simplificada
└── 04-seed-exercises-basic.sql          # [DEPRECADO] Versión básica
```

## Uso Rápido

### Aplicar Todo el Contenido Educativo

```bash
cd /home/isem/workspace/workspace-gamilit/docs/03-desarrollo/base-de-datos/backup-ddl/gamilit_platform/seed-data/educational_content

DB_PASSWORD='mhXk+upgHBLuNNnRqWEzNo4i9RUvIhrj' \
  bash 00-apply-all-educational-content.sh
```

### Aplicar Archivos Individuales

```bash
# Solo módulos
PGPASSWORD='mhXk+upgHBLuNNnRqWEzNo4i9RUvIhrj' \
  psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f 01-seed-modules.sql

# Solo ejercicios del Módulo 1
PGPASSWORD='mhXk+upgHBLuNNnRqWEzNo4i9RUvIhrj' \
  psql -h localhost -p 5432 -U gamilit_user -d gamilit_platform \
  -f 05-seed-module1-complete.sql
```

## Contenido Detallado

### Módulos (01-seed-modules.sql)

Crea 4 módulos educativos:

1. **Módulo 1**: Marie Curie - Pionera de la Radiactividad
   - Dificultad: beginner
   - Duración: 45 minutos
   - XP: 100, ML Coins: 50
   - Estado: ✅ 5 ejercicios completos

2. **Módulo 2**: Galileo Galilei - El Padre de la Ciencia Moderna
   - Dificultad: beginner
   - Duración: 50 minutos
   - XP: 120, ML Coins: 60
   - Estado: ⏳ Ejercicios pendientes

3. **Módulo 3**: Isaac Newton - Las Leyes del Movimiento
   - Dificultad: intermediate
   - Duración: 60 minutos
   - XP: 150, ML Coins: 75
   - Estado: ⏳ Ejercicios pendientes

4. **Módulo 4**: Albert Einstein - La Teoría de la Relatividad
   - Dificultad: advanced
   - Duración: 75 minutos
   - XP: 200, ML Coins: 100
   - Estado: ⏳ Ejercicios pendientes

### Ejercicios del Módulo 1 (05-seed-module1-complete.sql)

5 ejercicios completos sobre Marie Curie:

1. **Línea de Tiempo** (linea_tiempo)
   - 4 eventos históricos de la vida de Marie Curie
   - Tiempo estimado: 5 minutos
   - Puntos: 100

2. **Verdadero o Falso** (verdadero_falso)
   - 5 afirmaciones sobre Marie Curie
   - Tiempo estimado: 5 minutos
   - Puntos: 100

3. **Emparejamiento** (emparejamiento)
   - 8 tarjetas (4 pares) de conceptos científicos
   - Tiempo estimado: 10 minutos
   - Puntos: 100

4. **Completar Espacios** (completar_espacios)
   - Texto sobre los descubrimientos de Marie Curie
   - Tiempo estimado: 8 minutos
   - Puntos: 100

5. **Crucigrama** (crucigrama)
   - 5 pistas sobre elementos y conceptos científicos
   - Tiempo estimado: 15 minutos
   - Puntos: 100

## Correcciones Aplicadas (28 Oct 2025)

### Problema Resuelto: Error NaN en Frontend

**Causa**: El backend retornaba solo `estimatedTimeMinutes` pero el frontend esperaba `estimatedTime` en segundos.

**Solución Implementada**:

1. **Backend - modules.repository.ts**:
   - Línea 148-149: Agregados campos `content` y `hints` a la query
   - Línea 169-172: Transformación para calcular `estimatedTime = estimatedTimeMinutes * 60`
   - Línea 195: Retornar ejercicios transformados

2. **Backend - exercises.repository.ts**:
   - Línea 79-83: Transformación en `getAllExercises`
   - Línea 140-149: Transformación en `getExerciseById`

3. **Base de Datos - 05-seed-module1-complete.sql**:
   - Corregido formato de ejercicio de emparejamiento: `cards` en lugar de `pairs`
   - Agregados todos los campos necesarios para cada tipo de ejercicio

### Resultado

✅ Todos los ejercicios del Módulo 1 funcionan correctamente
✅ Error NaN resuelto
✅ Campos `content`, `hints`, `estimatedTime` presentes en todas las respuestas

## Verificación

### Desde la Base de Datos

```sql
-- Ver módulos
SELECT id, title, difficulty_level, total_exercises
FROM educational_content.modules
WHERE is_published = true;

-- Ver ejercicios del Módulo 1
SELECT
    order_index,
    title,
    exercise_type,
    estimated_time_minutes,
    max_points
FROM educational_content.exercises
WHERE module_id = '11111111-1111-1111-1111-111111111111'
  AND is_active = true
ORDER BY order_index;
```

### Desde el Backend

```bash
# Probar todos los ejercicios
bash /tmp/test_all_exercises.sh

# Probar ejercicio específico
bash /tmp/test_ex3_simple.sh
```

### Desde el Frontend

1. Iniciar sesión con: `student@gamilit.com` / `Test1234`
2. Navegar a la sección de módulos
3. Abrir Módulo 1: Marie Curie
4. Verificar que los 5 ejercicios carguen sin errores

## Archivos Deprecados

Los siguientes archivos están obsoletos y se mantienen solo como referencia histórica:

- `03-seed-exercises.sql` - Versión antigua con formato incorrecto
- `03-seed-exercises-simple.sql` - Versión simplificada incompleta
- `04-seed-exercises-basic.sql` - Versión básica sin contenido completo

**NO usar estos archivos**. Usar `05-seed-module1-complete.sql` en su lugar.

## Próximos Pasos

- [ ] Crear ejercicios completos para Módulo 2 (Galileo Galilei)
- [ ] Crear ejercicios completos para Módulo 3 (Isaac Newton)
- [ ] Crear ejercicios completos para Módulo 4 (Albert Einstein)
- [ ] Agregar más tipos de ejercicios (diálogos, simulaciones, etc.)

## Mapeo de Campos

| Base de Datos | Backend | Frontend | Notas |
|--------------|---------|----------|-------|
| `estimated_time_minutes` | `estimatedTimeMinutes` | - | Original en minutos |
| - | `estimatedTime` | `estimatedTime` | Calculado: minutos * 60 |
| `exercise_type` | `exerciseType` | `type` | Enum español |
| `difficulty_level` | `difficulty` | `difficulty` | beginner/intermediate/advanced |
| `max_points` | `pointsReward` | `maxPoints` | Puntos máximos |
| `ml_coins_reward` | `mlCoinsReward` | - | Recompensa en monedas |
| `xp_reward` | `xpReward` | - | Recompensa en XP |

## Soporte

Para reportar problemas o sugerencias, consultar:
- Changelog: `/docs/03-desarrollo/base-de-datos/backup-ddl/gamilit_platform/CHANGELOG-2025-10-28.md`
- Documentación backend: `/projects/gamilit-platform-backend/src/modules/educational/`
