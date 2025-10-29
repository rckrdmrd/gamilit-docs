# Changelog - 28 de Octubre 2025

## Correcciones en API de Ejercicios

### Problema Identificado

Los ejercicios mostraban errores en el frontend:
1. **Error NaN**: "Received NaN for the `children` attribute" en ejercicio 3 (emparejamiento)
2. **Ejercicios incompletos**: Faltaban campos `content` y `hints` en la respuesta de la API
3. **Campo faltante**: Frontend esperaba `estimatedTime` en segundos, pero backend solo retornaba `estimatedTimeMinutes`

### Archivos Modificados en Backend

#### 1. `/src/modules/educational/modules.repository.ts`

**Línea 148-149**: Expandida consulta para incluir campos completos
```typescript
e.content,
e.hints,
```

**Línea 169-172**: Agregada transformación de datos
```typescript
// Transform exercises to add estimatedTime in seconds
const exercises = exercisesResult.rows.map(ex => ({
  ...ex,
  estimatedTime: ex.estimatedTimeMinutes ? ex.estimatedTimeMinutes * 60 : 600
}));
```

**Línea 195**: Actualizado retorno para usar ejercicios transformados
```typescript
// ANTES:
exercises: exercisesResult.rows,

// DESPUÉS:
exercises: exercises,
```

#### 2. `/src/modules/educational/exercises.repository.ts`

**Línea 79-83**: Agregada transformación en `getAllExercises`
```typescript
const exercises = exercisesResult.rows.map(ex => ({
  ...ex,
  estimatedTime: ex.estimatedTimeMinutes ? ex.estimatedTimeMinutes * 60 : 600
}));
```

**Línea 140-149**: Agregada transformación en `getExerciseById`
```typescript
return {
  ...exercise,
  estimatedTime: exercise.estimatedTimeMinutes ? exercise.estimatedTimeMinutes * 60 : 600,
  estimatedTimeMinutes: exercise.estimatedTimeMinutes,
  availablePowerups: exercise.comodinesAllowed || [],
  completed: exercise.completed || false
};
```

### Archivos de Seed Data Actualizados

#### `05-seed-module1-complete.sql`

Archivo nuevo que contiene los 5 ejercicios completos del Módulo 1:

1. **Ejercicio 1**: Línea de Tiempo de Marie Curie (linea_tiempo)
   - 4 eventos históricos
   - estimatedTimeMinutes: 5 min

2. **Ejercicio 2**: Verdadero o Falso sobre Marie Curie (verdadero_falso)
   - 5 afirmaciones
   - estimatedTimeMinutes: 5 min

3. **Ejercicio 3**: Empareja los Conceptos Científicos (emparejamiento)
   - 8 tarjetas (4 pares)
   - Formato corregido: `cards` en lugar de `pairs`
   - estimatedTimeMinutes: 10 min

4. **Ejercicio 4**: Completa el Texto sobre Marie Curie (completar_espacios)
   - Texto con espacios en blanco
   - estimatedTimeMinutes: 8 min

5. **Ejercicio 5**: Crucigrama Científico (crucigrama)
   - 5 pistas (3 horizontales, 2 verticales)
   - estimatedTimeMinutes: 15 min

### Resultado de las Correcciones

✅ **Todos los ejercicios ahora retornan**:
- `estimatedTime` en segundos (calculado desde `estimatedTimeMinutes * 60`)
- `estimatedTimeMinutes` en minutos (original)
- `content` con la estructura completa del ejercicio
- `hints` con las pistas disponibles

✅ **Error NaN resuelto**: El frontend ahora recibe `estimatedTime` correctamente

✅ **Ejercicios completos**: Los 5 ejercicios del Módulo 1 cargan con toda su información

### Pruebas Realizadas

```bash
# Test de ejercicio 3 (emparejamiento)
bash /tmp/test_ex3_simple.sh

# Resultado:
# estimatedTime: 600 seg ✅
# estimatedTimeMinutes: 10 min ✅
# Has content: True ✅
# Has hints: True ✅
# Number of cards: 8 ✅

# Test de todos los ejercicios
bash /tmp/test_all_exercises.sh

# Resultado: 5/5 ejercicios funcionando correctamente
```

### Próximos Pasos

- [ ] Crear ejercicios completos para Módulo 2 (Galileo Galilei)
- [ ] Crear ejercicios completos para Módulo 3 (Isaac Newton)
- [ ] Crear ejercicios completos para Módulo 4 (Albert Einstein)
- [ ] Verificar que el frontend muestre correctamente todos los ejercicios sin warnings de React

### Notas Técnicas

**Mapeo de campos backend → frontend**:
- `estimated_time_minutes` (DB) → `estimatedTimeMinutes` (backend) → `estimatedTime` (frontend, en segundos)
- `exercise_type` (DB) → `exerciseType` (backend)
- `difficulty_level` (DB) → `difficulty` (backend)
- `max_points` (DB) → `pointsReward` (backend)

**Valores por defecto**:
- `estimatedTime`: 600 segundos (10 minutos) si no se especifica
- `comodinesAllowed`: ['pistas', 'vision_lectora', 'segunda_oportunidad']
