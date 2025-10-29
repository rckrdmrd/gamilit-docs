# Logros y Power-ups - Documentación Técnica

**Versión:** 1.0
**Estado:** 60% Implementado (24/40 logros, 8/8 power-ups completos)
**Última Actualización:** 2025-10-28

---

## Tabla de Contenidos

1. [Sistema de Logros](#sistema-de-logros)
   - [Visión General](#visión-general)
   - [Categorías de Logros](#categorías-de-logros)
   - [Logros Implementados](#logros-implementados)
   - [Logros Pendientes](#logros-pendientes)
   - [Mecánicas de Desbloqueo](#mecánicas-de-desbloqueo)
   - [Sistema de Cadenas](#sistema-de-cadenas)
2. [Sistema de Power-ups](#sistema-de-power-ups)
   - [Visión General](#visión-general-power-ups)
   - [Los 8 Power-ups](#los-8-power-ups)
   - [Sistema de Inventario](#sistema-de-inventario)
   - [Analytics de Uso](#analytics-de-uso)
3. [Especificaciones Técnicas](#especificaciones-técnicas)
4. [Interfaz de Usuario](#interfaz-de-usuario)
5. [Balanceo y Optimización](#balanceo-y-optimización)

---

## Sistema de Logros

### Visión General

Los logros (achievements) son objetivos secundarios que guían a los estudiantes a través del contenido, recompensan la exploración y el dominio, y proporcionan metas a corto, medio y largo plazo. Están diseñados para:

1. **Guiar Progresión:** Orientar a nuevos usuarios sobre qué hacer
2. **Recompensar Maestría:** Reconocer dominio profundo del contenido
3. **Fomentar Exploración:** Incentivar descubrimiento de features
4. **Crear Momentos Memorables:** Celebrar hitos significativos
5. **Extender Engagement:** Proporcionar objetivos más allá del contenido base

### Principios de Diseño

**"Meaningful, Achievable, Rewarding"**

- **Meaningful:** Cada logro representa un logro real de aprendizaje o engagement
- **Achievable:** Todos los logros son alcanzables con dedicación (no suerte pura)
- **Rewarding:** Recompensas apropiadas a la dificultad (ML Coins + reconocimiento)
- **Progressive:** Logros escalan en dificultad y recompensa
- **Diverse:** Múltiples caminos para diferentes estilos de juego

---

### Categorías de Logros

#### 1. Logros de Progreso (Progress Achievements)

**Propósito:** Recompensar el avance consistente a través del contenido base.

**Características:**
- Más comunes (40% del total de logros)
- Desbloqueables por todos los usuarios
- Progresión lineal y predecible
- Enfoque en volumen y consistencia

**Subcategorías:**
- Quizzes completados
- Streaks (rachas)
- XP acumulado
- Temas dominados

---

#### 2. Logros de Maestría (Mastery Achievements)

**Propósito:** Recompensar el dominio profundo y la excelencia en el contenido.

**Características:**
- Menos comunes (25% del total)
- Requieren skill real, no solo tiempo
- Recompensas más altas
- Reconocimiento de élite

**Subcategorías:**
- Perfect scores
- Velocidad de completitud
- Dominio de temas específicos
- Challenges élite

---

#### 3. Logros Sociales (Social Achievements)

**Propósito:** Fomentar participación en comunidad y funciones sociales.

**Características:**
- 20% del total
- Requieren interacción con otros usuarios
- Recompensas equilibradas
- Construcción de comunidad

**Subcategorías:**
- Participación en gremios
- Posiciones en leaderboards
- Mentoría
- Colaboración

---

#### 4. Logros Secretos (Secret Achievements)

**Propósito:** Sorprender, deleitar y recompensar exploración profunda.

**Características:**
- 15% del total
- No se revela descripción hasta desbloquear
- Recompensas variadas (pueden ser muy altas)
- Easter eggs y referencias culturales

**Subcategorías:**
- Descubrimientos ocultos
- Patrones específicos de juego
- Momentos únicos
- Meta-achievements (desbloquear todos los logros)

---

## Logros Implementados

### Categoría: Progreso (12/15 implementados)

#### 1. First Steps
**Descripción:** Completar tu primer quiz.
**Requisitos:**
- 1 quiz completado con >50% precisión

**Recompensas:**
- 25 ML Coins
- Insignia "First Steps"

**Rareza:** Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 98% (casi todos los usuarios)

---

#### 2. Apprentice
**Descripción:** Completar 10 quizzes.
**Requisitos:**
- 10 quizzes completados

**Recompensas:**
- 50 ML Coins
- Progreso hacia "Journeyman"

**Rareza:** Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 85%

---

#### 3. Journeyman
**Descripción:** Completar 50 quizzes.
**Requisitos:**
- 50 quizzes completados
- Prerequisito: "Apprentice"

**Recompensas:**
- 100 ML Coins
- Insignia "Journeyman"
- Progreso hacia "Expert"

**Rareza:** Poco Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 62%

---

#### 4. Expert
**Descripción:** Completar 200 quizzes.
**Requisitos:**
- 200 quizzes completados
- Prerequisito: "Journeyman"

**Recompensas:**
- 200 ML Coins
- Insignia "Expert"
- Progreso hacia "Master"

**Rareza:** Raro
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 38%

---

#### 5. Master
**Descripción:** Completar 500 quizzes - Verdadera dedicación al aprendizaje.
**Requisitos:**
- 500 quizzes completados
- Prerequisito: "Expert"

**Recompensas:**
- 500 ML Coins
- Insignia "Master" (dorada)
- Título "Quiz Master"

**Rareza:** Épico
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 12%

---

#### 6. Streak Starter
**Descripción:** Mantener una racha de 3 días consecutivos.
**Requisitos:**
- Completar al menos 1 quiz por día durante 3 días consecutivos

**Recompensas:**
- 50 ML Coins
- Progreso hacia "Dedicated Student"

**Rareza:** Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 72%

---

#### 7. Dedicated Student
**Descripción:** Mantener una racha de 7 días consecutivos.
**Requisitos:**
- Streak de 7 días
- Prerequisito: "Streak Starter"

**Recompensas:**
- 100 ML Coins
- Insignia "Dedicated Student"
- Progreso hacia "Unstoppable"

**Rareza:** Poco Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 55%

---

#### 8. Unstoppable
**Descripción:** Mantener una racha de 30 días consecutivos - ¡Imparable!
**Requisitos:**
- Streak de 30 días
- Prerequisito: "Dedicated Student"

**Recompensas:**
- 300 ML Coins
- Insignia "Unstoppable" (animada)
- Título "The Unstoppable"
- Progreso hacia "Legendary Commitment"

**Rareza:** Raro
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 28%

---

#### 9. Legendary Commitment
**Descripción:** Mantener una racha de 100 días consecutivos - ¡Legendario!
**Requisitos:**
- Streak de 100 días
- Prerequisito: "Unstoppable"

**Recompensas:**
- 1000 ML Coins
- Insignia "Legendary Commitment" (dorada animada)
- Título permanente "The Legend"
- Avatar exclusivo "Eternal Flame"

**Rareza:** Legendario
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 5%

---

#### 10. XP Novice
**Descripción:** Acumular 500 XP total.
**Requisitos:**
- 500+ XP acumulado

**Recompensas:**
- 50 ML Coins

**Rareza:** Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 78%

---

#### 11. XP Warrior
**Descripción:** Acumular 2500 XP total.
**Requisitos:**
- 2500+ XP acumulado

**Recompensas:**
- 150 ML Coins
- Insignia "XP Warrior"

**Rareza:** Poco Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 52%

---

#### 12. XP Legend
**Descripción:** Acumular 10000 XP total - ¡Leyenda viviente!
**Requisitos:**
- 10000+ XP acumulado

**Recompensas:**
- 750 ML Coins
- Insignia "XP Legend" (dorada)
- Título "XP Titan"

**Rareza:** Épico
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 15%

---

### Categoría: Maestría (8/10 implementados)

#### 13. Perfect Precision
**Descripción:** Lograr 10 quizzes con puntuación perfecta (100%).
**Requisitos:**
- 10 quizzes con 100% precisión

**Recompensas:**
- 200 ML Coins
- Insignia "Perfect Precision"

**Rareza:** Poco Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 48%

---

#### 14. Flawless Victory
**Descripción:** Lograr puntuación perfecta en un quiz de nivel Experto.
**Requisitos:**
- 1 quiz Experto con 100% precisión
- Sin uso de power-ups Hint Helper o Skip Question

**Recompensas:**
- 500 ML Coins
- Insignia "Flawless Victory" (platino)
- Reconocimiento en feed de gremio

**Rareza:** Épico
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 22%

---

#### 15. Speed Demon
**Descripción:** Completar un quiz en menos del 30% del tiempo límite.
**Requisitos:**
- Completar quiz usando <30% del tiempo disponible
- Mínimo 80% precisión
- Quiz de nivel Medio o superior

**Recompensas:**
- 150 ML Coins
- Insignia "Speed Demon"
- Título "Lightning Fast"

**Rareza:** Raro
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 35%

---

#### 16. Algebra Master
**Descripción:** Dominar todos los temas de álgebra con calificaciones perfectas.
**Requisitos:**
- Completar todos los quizzes de álgebra (15+)
- Promedio >90% en todos
- Al menos 3 quizzes perfectos

**Recompensas:**
- 400 ML Coins
- Insignia "Algebra Master"
- Certificado digital de dominio

**Rareza:** Raro
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 28%

---

#### 17. Geometry Guru
**Descripción:** Dominar todos los temas de geometría.
**Requisitos:**
- Completar todos los quizzes de geometría (12+)
- Promedio >90% en todos
- Al menos 3 quizzes perfectos

**Recompensas:**
- 400 ML Coins
- Insignia "Geometry Guru"
- Certificado digital de dominio

**Rareza:** Raro
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 25%

---

#### 18. Calculus Conqueror
**Descripción:** Dominar cálculo diferencial e integral - ¡El desafío supremo!
**Requisitos:**
- Completar todos los quizzes de cálculo (20+)
- Promedio >85% en todos
- Completar 2+ challenges élite de cálculo

**Recompensas:**
- 750 ML Coins
- Insignia "Calculus Conqueror" (dorada)
- Título "Mathematical Genius"
- Certificado oficial de maestría

**Rareza:** Épico
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 18%

---

#### 19. No Hints Needed
**Descripción:** Completar 50 quizzes sin usar pistas (Hint Helper).
**Requisitos:**
- 50 quizzes completados
- 0 usos de Hint Helper power-up
- Mínimo 70% precisión promedio

**Recompensas:**
- 300 ML Coins
- Insignia "Self-Reliant"

**Rareza:** Raro
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 42%

---

#### 20. Challenge Champion
**Descripción:** Completar 5 challenges élite con calificaciones sobresalientes.
**Requisitos:**
- 5 challenges élite completados
- Promedio >85% en todos
- Solo disponible para rangos Nacom Supreme+

**Recompensas:**
- 1000 ML Coins
- Insignia "Challenge Champion" (legendaria)
- Título "Elite Challenger"
- Avatar exclusivo

**Rareza:** Legendario
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 8%

---

### Categoría: Social (4/10 implementados)

#### 21. Team Player
**Descripción:** Unirse a un gremio y comenzar a colaborar.
**Requisitos:**
- Unirse a cualquier gremio
- Contribuir al menos 100 puntos de gremio

**Recompensas:**
- 100 ML Coins
- Insignia "Team Player"

**Rareza:** Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 68%

---

#### 22. Guild Contributor
**Descripción:** Contribuir significativamente a tu gremio.
**Requisitos:**
- Contribuir 1000+ puntos de gremio
- Participar en 5+ eventos de gremio

**Recompensas:**
- 200 ML Coins
- Insignia "Guild Contributor"
- Reconocimiento en gremio

**Rareza:** Poco Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 45%

---

#### 23. Helpful Hand
**Descripción:** Ayudar a 5 compañeros estudiantes.
**Requisitos:**
- Mentorar a 5 estudiantes de menor rango
- Cada uno debe completar 10+ quizzes con >70% precisión

**Recompensas:**
- 150 ML Coins
- Insignia "Helpful Hand"
- Título "Mentor"

**Rareza:** Poco Común
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 32%

---

#### 24. Leader
**Descripción:** Alcanzar el top 100 en el leaderboard global.
**Requisitos:**
- Posición #1-100 en leaderboard global (cualquier período)

**Recompensas:**
- 300 ML Coins
- Insignia "Leader"

**Rareza:** Raro
**Estado:** Implementado ✓
**Tasa de Desbloqueo:** 20%

---

## Logros Pendientes

### Categoría: Social (6 logros pendientes)

#### 25. Champion
**Descripción:** Alcanzar el #1 en el leaderboard semanal.
**Requisitos:**
- Posición #1 en leaderboard semanal
- Mantener posición al cierre de semana

**Recompensas:**
- 1000 ML Coins
- Insignia "Champion" (dorada)
- Título temporal "Weekly Champion" (7 días)
- Mención en Hall of Fame

**Rareza:** Legendario
**Estado:** PENDIENTE
**Estimación de Implementación:** 2 días
**Story Points:** 2 SP

---

#### 26. Guild Leader
**Descripción:** Ser líder de un gremio en el top 10.
**Requisitos:**
- Rol de Líder en gremio
- Gremio en posición #1-10 global
- Mínimo 1 mes liderando

**Recompensas:**
- 500 ML Coins
- Insignia "Guild Leader"
- Título "Guild Master"

**Rareza:** Épico
**Estado:** PENDIENTE
**Estimación:** 1 día
**Story Points:** 1 SP

---

#### 27. Mentor
**Descripción:** Mentorar exitosamente a 10 estudiantes.
**Requisitos:**
- 10 estudiantes mentoreados
- Cada uno alcanza al menos rango Holcan
- Promedio >75% precisión en sus quizzes

**Recompensas:**
- 400 ML Coins
- Insignia "Mentor" (platino)
- Título permanente "Grand Mentor"

**Rareza:** Épico
**Estado:** PENDIENTE
**Estimación:** 1 día
**Story Points:** 1 SP

---

#### 28. Tournament Victor
**Descripción:** Ganar un torneo inter-gremios.
**Requisitos:**
- Participar en torneo inter-gremios
- Gremio alcanza primer lugar
- Contribución personal >500 puntos

**Recompensas:**
- 1500 ML Coins
- Insignia "Tournament Victor" (dorada animada)
- Título temporal "Tournament Champion" (30 días)
- Trophy virtual para gremio

**Rareza:** Legendario
**Estado:** PENDIENTE
**Estimación:** 2 días
**Story Points:** 2 SP

---

#### 29. Friend Maker
**Descripción:** Construir una red de amigos en Gamilit.
**Requisitos:**
- Añadir 20 amigos
- Al menos 10 amigos activos (quiz en últimos 7 días)

**Recompensas:**
- 100 ML Coins
- Insignia "Friend Maker"

**Rareza:** Común
**Estado:** PENDIENTE
**Estimación:** 0.5 días
**Story Points:** 0.5 SP

---

#### 30. Social Butterfly
**Descripción:** Participar activamente en eventos sociales.
**Requisitos:**
- Participar en 50 eventos sociales (gremio, torneos, etc.)
- Enviar 25+ gifts a amigos
- Completar 10+ desafíos 1v1

**Recompensas:**
- 300 ML Coins
- Insignia "Social Butterfly"
- Título "Community Star"

**Rareza:** Raro
**Estado:** PENDIENTE
**Estimación:** 1 día
**Story Points:** 1 SP

---

### Categoría: Secretos (10 logros pendientes)

#### 31. Hidden Path
**Descripción:** ???
**Descripción Real:** Descubrir contenido secreto en la plataforma.
**Requisitos:**
- Encontrar 3 easter eggs ocultos en la UI
- Acceder a sección secreta de documentación Maya

**Recompensas:**
- 500 ML Coins
- Insignia "Explorer"

**Rareza:** Secreto (Raro)
**Estado:** PENDIENTE
**Estimación:** 1 día
**Story Points:** 1 SP

---

#### 32. Easter Egg Hunter
**Descripción:** ???
**Descripción Real:** Encontrar 5 easter eggs escondidos.
**Requisitos:**
- Descubrir 5 easter eggs específicos
- Incluye referencias a cultura Maya, matemáticos famosos

**Recompensas:**
- 750 ML Coins
- Insignia "Easter Egg Hunter" (dorada)
- Acceso a galería secreta

**Rareza:** Secreto (Épico)
**Estado:** PENDIENTE
**Estimación:** 1.5 días
**Story Points:** 1.5 SP

---

#### 33. Night Owl
**Descripción:** ???
**Descripción Real:** Completar un quiz entre 2:00-4:00 AM (hora local).
**Requisitos:**
- Completar quiz exitoso (>70%) entre 2:00-4:00 AM
- Verificación de timezone

**Recompensas:**
- 200 ML Coins
- Insignia "Night Owl"
- Título temporal "Night Scholar" (7 días)

**Rareza:** Secreto (Poco Común)
**Estado:** PENDIENTE
**Estimación:** 0.5 días
**Story Points:** 0.5 SP

---

#### 34. Lucky 777
**Descripción:** ???
**Descripción Real:** Obtener exactamente 777 puntos en un quiz.
**Requisitos:**
- Score exacto de 777 puntos en quiz
- (Requiere quiz con sistema de puntos variable)

**Recompensas:**
- 300 ML Coins
- Insignia "Lucky 777"

**Rareza:** Secreto (Raro)
**Estado:** PENDIENTE
**Estimación:** 0.5 días
**Story Points:** 0.5 SP

---

#### 35. Perfectionist
**Descripción:** ???
**Descripción Real:** Completar 100 quizzes perfectos consecutivos sin fallar ninguno.
**Requisitos:**
- 100 quizzes con 100% precisión
- Consecutivos (cualquier fallo reinicia contador)
- Mínimo nivel Medio o superior

**Recompensas:**
- 2000 ML Coins
- Insignia "Perfectionist" (legendaria animada)
- Título permanente "The Perfect One"
- Avatar exclusivo "Golden Scholar"

**Rareza:** Secreto (Legendario)
**Estado:** PENDIENTE
**Estimación:** 1 día
**Story Points:** 1 SP

---

#### 36. Time Traveler
**Descripción:** ???
**Descripción Real:** Completar un quiz de cada tema matemático en menos de 24 horas.
**Requisitos:**
- Al menos 1 quiz de cada tema principal (álgebra, geometría, cálculo, estadística, etc.)
- Todos completados en ventana de 24h
- Mínimo 75% precisión en cada uno

**Recompensas:**
- 1000 ML Coins
- Insignia "Time Traveler"
- Título temporal "Speed Learner" (14 días)

**Rareza:** Secreto (Épico)
**Estado:** PENDIENTE
**Estimación:** 1 día
**Story Points:** 1 SP

---

#### 37. Rebel
**Descripción:** ???
**Descripción Real:** Completar quiz de nivel Difícil sin usar ningún power-up.
**Requisitos:**
- Quiz nivel Difícil o Experto completado
- 0 power-ups usados durante el quiz
- >80% precisión

**Recompensas:**
- 400 ML Coins
- Insignia "Rebel"
- Título "The Purist"

**Rareza:** Secreto (Raro)
**Estado:** PENDIENTE
**Estimación:** 0.5 días
**Story Points:** 0.5 SP

---

#### 38. Archaeologist
**Descripción:** ???
**Descripción Real:** Explorar todo el contenido educativo Maya en la plataforma.
**Requisitos:**
- Leer todas las secciones de cultura Maya
- Ver todos los videos educativos sobre matemáticas Maya
- Completar quiz especial de cultura Maya

**Recompensas:**
- 600 ML Coins
- Insignia "Archaeologist" (con glifo Maya)
- Certificado de apreciación cultural
- Acceso a contenido bonus de historia Maya

**Rareza:** Secreto (Raro)
**Estado:** PENDIENTE
**Estimación:** 1 día
**Story Points:** 1 SP

---

#### 39. Completionist
**Descripción:** ???
**Descripción Real:** Desbloquear el 100% de logros no-secretos.
**Requisitos:**
- Todos los logros de Progreso (15)
- Todos los logros de Maestría (10)
- Todos los logros Sociales (10)
- Total: 35/35 logros no-secretos

**Recompensas:**
- 3000 ML Coins
- Insignia "Completionist" (arcoíris animada)
- Título permanente "The Completionist"
- Avatar legendario exclusivo
- Mención especial en Hall of Fame

**Rareza:** Secreto (Legendario)
**Estado:** PENDIENTE
**Estimación:** 1 día
**Story Points:** 1 SP

---

#### 40. Legendary
**Descripción:** ???
**Descripción Real:** Alcanzar prestigio nivel 10.
**Requisitos:**
- Completar 10 ciclos de prestigio
- Halach Uinic alcanzado 10 veces
- Total XP all-time >100,000

**Recompensas:**
- 5000 ML Coins
- Insignia "Legendary" (única, personalizada)
- Título permanente "Legend of Gamilit"
- Avatar legendario personalizado
- Perfil featured permanentemente en homepage
- Inmortalización en "Legends Gallery"

**Rareza:** Secreto (Legendario+)
**Estado:** PENDIENTE
**Estimación:** 1 día
**Story Points:** 1 SP

---

## Mecánicas de Desbloqueo

### Sistema de Triggers

Los logros se verifican mediante eventos del sistema:

```typescript
enum AchievementTrigger {
  QUIZ_COMPLETED = 'quiz_completed',
  QUIZ_PERFECT = 'quiz_perfect',
  STREAK_MILESTONE = 'streak_milestone',
  XP_MILESTONE = 'xp_milestone',
  RANK_UP = 'rank_up',
  GUILD_JOIN = 'guild_join',
  GUILD_EVENT = 'guild_event',
  LEADERBOARD_POSITION = 'leaderboard_position',
  ACHIEVEMENT_UNLOCK = 'achievement_unlock', // Meta-trigger
  TIME_SPECIFIC = 'time_specific',
  SPECIAL_CONDITION = 'special_condition'
}
```

### Motor de Eventos

```javascript
class AchievementEngine {
  async onEvent(event) {
    // Obtener logros que escuchan este evento
    const relevantAchievements = await this.getAchievementsByTrigger(event.type);

    for (const achievement of relevantAchievements) {
      // Verificar si usuario ya tiene el logro
      if (await this.userHasAchievement(event.userId, achievement.id)) {
        continue;
      }

      // Verificar prerequisitos
      if (!await this.checkPrerequisites(event.userId, achievement)) {
        continue;
      }

      // Verificar condiciones específicas
      if (await this.checkConditions(event, achievement)) {
        await this.unlockAchievement(event.userId, achievement);
      }
    }
  }

  async unlockAchievement(userId, achievement) {
    // Crear registro de desbloqueo
    await db.userAchievements.create({
      userId: userId,
      achievementId: achievement.id,
      unlockedAt: new Date()
    });

    // Otorgar recompensas
    await this.awardMLCoins(userId, achievement.mlReward);

    if (achievement.badge) {
      await this.awardBadge(userId, achievement.badge);
    }

    if (achievement.title) {
      await this.awardTitle(userId, achievement.title);
    }

    // Notificar al usuario
    await this.notify(userId, {
      type: 'ACHIEVEMENT_UNLOCKED',
      achievement: achievement,
      rewards: {
        mlCoins: achievement.mlReward,
        badge: achievement.badge,
        title: achievement.title
      }
    });

    // Trigger meta-eventos (ej: para Completionist)
    await this.emitEvent({
      type: 'ACHIEVEMENT_UNLOCK',
      userId: userId,
      achievementId: achievement.id
    });

    // Log para analytics
    await this.logUnlock(userId, achievement);
  }
}
```

---

## Sistema de Cadenas

### Cadenas Implementadas

**Quiz Progression Chain:**
```
First Steps (1) → Apprentice (10) → Journeyman (50) → Expert (200) → Master (500)
```

**Streak Chain:**
```
Streak Starter (3) → Dedicated Student (7) → Unstoppable (30) → Legendary Commitment (100)
```

**XP Chain:**
```
XP Novice (500) → XP Warrior (2500) → XP Legend (10000)
```

### Visualización de Cadenas

En la interfaz de usuario, las cadenas se muestran como:

```
[✓] First Steps → [✓] Apprentice → [✓] Journeyman → [⚠️] Expert (150/200) → [🔒] Master
```

Donde:
- ✓ = Desbloqueado
- ⚠️ = En progreso
- 🔒 = Bloqueado (prerequisito no cumplido)

---

## Sistema de Power-ups

### Visión General Power-ups

Los power-ups son herramientas consumibles que los estudiantes pueden usar estratégicamente para superar desafíos, optimizar ganancias o proteger progreso. Están diseñados para:

1. **Asistir, No Reemplazar:** Ayudar en momentos difíciles sin trivializar el aprendizaje
2. **Opciones Estratégicas:** Múltiples power-ups para diferentes situaciones
3. **Economía Balanceada:** Precios que reflejan utilidad vs costo de oportunidad
4. **Analytics-Driven:** Uso monitoreado para optimización continua

---

## Los 8 Power-ups

### 1. Time Extender

**Icono:** ⏰
**Descripción:** Añade 30 segundos adicionales al temporizador del quiz.

**Especificaciones:**
```javascript
{
  id: 'time_extender',
  name: 'Time Extender',
  price: 50, // ML Coins base
  type: 'INSTANT_USE',
  duration: null,
  effect: {
    type: 'TIME_BONUS',
    value: 30 // segundos
  },
  restrictions: {
    maxPerQuiz: 1,
    allowedIn: ['TIMED_QUIZ'],
    notAllowedIn: ['TOURNAMENT', 'CHALLENGE_ELITE']
  },
  cooldown: null
}
```

**Casos de Uso:**
- Quizzes con tiempo limitado estricto
- Preguntas que requieren cálculos extensos
- Reducir ansiedad por tiempo para estudiantes nerviosos

**Análisis de Uso:**
- Usuarios activos usando: 42%
- Promedio de uso: 3.2/semana
- Satisfacción: 88% ("muy útil" o "útil")
- ROI percibido: 85% considera que vale el costo

**Estado:** Implementado ✓

---

### 2. Hint Helper

**Icono:** 💡
**Descripción:** Proporciona una pista útil para la pregunta actual sin penalización.

**Especificaciones:**
```javascript
{
  id: 'hint_helper',
  name: 'Hint Helper',
  price: 75,
  type: 'INSTANT_USE',
  duration: null,
  effect: {
    type: 'HINT',
    options: [
      'ELIMINATE_TWO_WRONG_ANSWERS',
      'SHOW_FIRST_STEP',
      'PROVIDE_FORMULA',
      'SIMILAR_EXAMPLE'
    ]
  },
  restrictions: {
    maxPerQuestion: 1,
    notAllowedIn: ['CHALLENGE_ELITE', 'TOURNAMENT_COMPETITIVE']
  },
  cooldown: null
}
```

**Tipos de Pistas (aleatorio según contexto):**
1. **Eliminar 2 incorrectas:** Quita 2 de las 4 opciones
2. **Primer paso:** Muestra cómo empezar la solución
3. **Fórmula relevante:** Proporciona la fórmula necesaria
4. **Ejemplo similar:** Muestra problema parecido resuelto

**Análisis de Uso:**
- Usuarios activos usando: 38%
- Promedio de uso: 2.5/semana
- Satisfacción: 92% (muy apreciado para aprendizaje)
- Contribución a dominio: 78% reporta que pistas les ayudó a entender concepto

**Estado:** Implementado ✓

---

### 3. Double Coins

**Icono:** 💰
**Descripción:** Duplica los ML Coins ganados en el próximo quiz completado.

**Especificaciones:**
```javascript
{
  id: 'double_coins',
  name: 'Double Coins',
  price: 100,
  type: 'DURATION_BASED',
  duration: {
    type: 'NEXT_QUIZ',
    count: 1
  },
  effect: {
    type: 'ML_MULTIPLIER',
    value: 2.0
  },
  restrictions: {
    notStackable: ['XP_BOOSTER', 'OTHER_MULTIPLIERS'],
    expiresAfter: '24_HOURS_IF_UNUSED'
  },
  cooldown: {
    duration: 3600, // 1 hora
    reason: 'Prevenir spam'
  }
}
```

**Optimización de Uso:**
- Mejor ROI: Usar en quizzes Difíciles/Expertos con alta confianza
- Break-even: Quiz debe dar >50 ML base para profit
- Estrategia óptima: Combinar con perfect score + streak bonus

**ROI Calculation:**
```javascript
// Quiz Básico (15 ML base)
profit = (15 × 2) - 100 = -70 ML (pérdida)

// Quiz Difícil perfecto (60 ML)
profit = (60 × 2) - 100 = +20 ML (ganancia)

// Quiz Experto perfecto + streak (150 ML)
profit = (150 × 2) - 100 = +200 ML (excelente ROI)
```

**Análisis de Uso:**
- Usuarios activos usando: 67% (¡EL MÁS POPULAR!)
- Promedio de uso: 4.8/semana
- Satisfacción: 94%
- ROI promedio real: +35 ML por uso (positivo)

**Estado:** Implementado ✓

---

### 4. Shield

**Icono:** 🛡️
**Descripción:** Protege tu racha actual por 1 día de inactividad.

**Especificaciones:**
```javascript
{
  id: 'shield',
  name: 'Shield',
  price: 120,
  type: 'CONSUMABLE',
  duration: null, // Se consume automáticamente cuando necesario
  effect: {
    type: 'STREAK_PROTECTION',
    value: 1 // día
  },
  restrictions: {
    maxActive: 1, // Solo 1 shield activo a la vez
    autoActivate: true, // Activación automática al perder día
    notStackable: true
  },
  cooldown: null
}
```

**Mecánica:**
1. Usuario compra Shield
2. Shield se queda en inventario en estado "active"
3. Si usuario no completa quiz en 24h, Shield se consume automáticamente
4. Streak se mantiene intacto
5. Notificación al usuario: "Shield protegió tu racha de 25 días!"

**Análisis de Uso:**
- Usuarios activos usando: 55%
- Más usado por usuarios con streaks >14 días
- Promedio de uso: 0.8/semana (uso estratégico, no frecuente)
- Satisfacción: 96% (¡LA MÁS ALTA!)
- Valor percibido: Extremadamente alto para streaks >30 días

**Estado:** Implementado ✓

---

### 5. XP Booster

**Icono:** ⚡
**Descripción:** Aumenta XP ganado en 50% durante los próximos 3 quizzes.

**Especificaciones:**
```javascript
{
  id: 'xp_booster',
  name: 'XP Booster',
  price: 150,
  type: 'DURATION_BASED',
  duration: {
    type: 'QUIZ_COUNT',
    count: 3,
    OR: {
      type: 'TIME_LIMIT',
      hours: 24
    }
  },
  effect: {
    type: 'XP_MULTIPLIER',
    value: 1.5 // +50%
  },
  restrictions: {
    notStackable: ['DOUBLE_COINS', 'OTHER_BOOSTERS'],
    expiresAfter: '24_HOURS_OR_3_QUIZZES'
  },
  cooldown: {
    duration: 86400, // 24 horas
    reason: 'Prevenir abuso de XP farming'
  }
}
```

**Optimización de Uso:**
- Usar antes de sesión de estudio intensiva
- Máximo beneficio: Quizzes Difíciles/Expertos (mayor XP base)
- Combinar con streak bonus para efecto máximo

**Cálculo de Beneficio:**
```javascript
// Sin booster: 3 quizzes difíciles = 3 × 30 XP = 90 XP
// Con booster: 3 quizzes difíciles = 3 × 30 × 1.5 = 135 XP
// Beneficio neto: +45 XP por 150 ML Coins

// Si usuario está cerca de subir de rango, el valor es incalculable
```

**Análisis de Uso:**
- Usuarios activos usando: 48%
- Promedio de uso: 1.5/semana
- Satisfacción: 86%
- Uso estratégico: 92% lo usa cuando cerca de subir de rango

**Estado:** Implementado ✓

---

### 6. Skip Question

**Icono:** ⏭️
**Descripción:** Permite saltar 1 pregunta difícil sin penalización.

**Especificaciones:**
```javascript
{
  id: 'skip_question',
  name: 'Skip Question',
  price: 80,
  type: 'INSTANT_USE',
  duration: null,
  effect: {
    type: 'SKIP',
    value: 1 // pregunta
  },
  restrictions: {
    maxPerQuiz: 1,
    notAllowedIn: ['CHALLENGE_ELITE', 'TOURNAMENT'],
    questionCountsAs: 'NEUTRAL' // No cuenta como correcta ni incorrecta
  },
  cooldown: null
}
```

**Mecánica:**
- Pregunta saltada no afecta % de precisión
- No afecta elegibilidad para "perfect score"
- Útil para preguntas fuera del nivel de conocimiento actual
- NO recomendado para aprendizaje óptimo (mejor intentar y aprender)

**Análisis de Uso:**
- Usuarios activos usando: 31%
- Promedio de uso: 1.8/semana
- Satisfacción: 75% (la más baja de power-ups comunes)
- Controversia: Algunos usuarios lo ven como "hacer trampa"
- Consideración: Posible rebalanceo o rediseño

**Estado:** Implementado ✓

---

### 7. Second Chance

**Icono:** 🔄
**Descripción:** Permite un segundo intento inmediato en quiz fallido sin perder racha.

**Especificaciones:**
```javascript
{
  id: 'second_chance',
  name: 'Second Chance',
  price: 90,
  type: 'INSTANT_USE',
  duration: null,
  effect: {
    type: 'RETRY',
    value: 1,
    conditions: {
      trigger: 'QUIZ_FAILED',
      mustUseImmediately: true,
      newQuestions: true // Genera nuevas preguntas del mismo tema
    }
  },
  restrictions: {
    maxPerQuiz: 1,
    notAllowedIn: ['TOURNAMENT_COMPETITIVE'],
    mustActivateWithin: '60_SECONDS_OF_FAILURE'
  },
  cooldown: {
    duration: 14400, // 4 horas
    reason: 'Prevenir farming excesivo'
  }
}
```

**Mecánica:**
1. Usuario falla quiz (<70% precisión)
2. Aparece prompt: "Usar Second Chance? (90 ML)"
3. Si acepta: Nuevo quiz con preguntas diferentes del mismo tema
4. Si pasa segundo intento: Racha se mantiene, obtiene recompensas normales
5. Si falla de nuevo: Racha se rompe, no hay tercera oportunidad

**Análisis de Uso:**
- Usuarios activos usando: 44%
- Promedio de uso: 1.2/semana
- Satisfacción: 91%
- Tasa de éxito en segundo intento: 68%
- Valor percibido: Alto, especialmente para proteger streaks largos

**Estado:** Implementado ✓

---

### 8. Difficulty Reducer

**Icono:** 📉
**Descripción:** Reduce el nivel de dificultad del quiz en 1 nivel.

**Especificaciones:**
```javascript
{
  id: 'difficulty_reducer',
  name: 'Difficulty Reducer',
  price: 200, // Más caro intencionalmente
  type: 'INSTANT_USE',
  duration: null,
  effect: {
    type: 'DIFFICULTY_CHANGE',
    value: -1, // Reduce 1 nivel
    mapping: {
      EXPERT: 'HARD',
      HARD: 'MEDIUM',
      MEDIUM: 'EASY',
      EASY: 'EASY' // No puede reducir más
    }
  },
  restrictions: {
    maxPerQuiz: 1,
    notAllowedIn: ['CHALLENGE', 'TOURNAMENT', 'RANKED'],
    mustUseBeforeStart: true // Debe usarse ANTES de empezar quiz
  },
  cooldown: {
    duration: 172800, // 48 horas
    reason: 'Uso debe ser excepcional, no rutinario'
  }
}
```

**Casos de Uso Legítimos:**
- Desbloquear contenido bloqueado por nivel de dificultad
- Practicar tema nuevo sin presión
- Recuperar confianza tras múltiples fallos

**Advertencias:**
- NO recomendado para aprendizaje óptimo
- Reduce también recompensas (XP y ML Coins)
- Uso frecuente indica necesidad de repasar fundamentos

**Análisis de Uso:**
- Usuarios activos usando: 22% (el menos usado)
- Promedio de uso: 0.5/semana
- Satisfacción: 70%
- Feedback: "Útil ocasionalmente, pero me siento mal usándolo"
- Métrica clave: 78% de usuarios que lo usan reportan volver a nivel normal dentro de 2 semanas

**Estado:** Implementado ✓

---

## Sistema de Inventario

### Modelo de Datos

```typescript
interface UserInventory {
  userId: string;
  items: PowerUpItem[];
  updatedAt: Date;
}

interface PowerUpItem {
  powerUpId: string;
  quantity: number;
  purchasedAt: Date[];
  activeUntil?: Date; // Para power-ups de duración
  metadata?: {
    shieldActive?: boolean;
    boosterQuizzesRemaining?: number;
  };
}
```

### Gestión de Inventario

```javascript
class InventoryManager {
  async purchasePowerUp(userId, powerUpId, quantity = 1) {
    const powerUp = await this.getPowerUp(powerUpId);
    const cost = powerUp.price * quantity;

    // Verificar balance
    if (!await this.hasEnoughMLCoins(userId, cost)) {
      throw new Error('Insufficient ML Coins');
    }

    // Aplicar descuento por rango si aplica
    const user = await this.getUser(userId);
    const discount = RANK_DISCOUNTS[user.rank] || 0;
    const finalCost = Math.round(cost * (1 - discount));

    // Deducir ML Coins
    await this.deductMLCoins(userId, finalCost);

    // Añadir al inventario
    await this.addToInventory(userId, powerUpId, quantity);

    return {
      success: true,
      purchased: powerUpId,
      quantity: quantity,
      cost: finalCost,
      discount: discount
    };
  }

  async usePowerUp(userId, powerUpId, context) {
    const inventory = await this.getInventory(userId);
    const item = inventory.items.find(i => i.powerUpId === powerUpId);

    if (!item || item.quantity <= 0) {
      throw new Error('Power-up not in inventory');
    }

    const powerUp = await this.getPowerUp(powerUpId);

    // Verificar restricciones
    if (!this.canUsePowerUp(powerUp, context)) {
      throw new Error('Cannot use power-up in this context');
    }

    // Verificar cooldown
    if (await this.isOnCooldown(userId, powerUpId)) {
      throw new Error('Power-up on cooldown');
    }

    // Aplicar efecto
    await this.applyEffect(userId, powerUp, context);

    // Reducir cantidad
    await this.removeFromInventory(userId, powerUpId, 1);

    // Iniciar cooldown si aplica
    if (powerUp.cooldown) {
      await this.startCooldown(userId, powerUpId, powerUp.cooldown.duration);
    }

    // Log para analytics
    await this.logPowerUpUse(userId, powerUpId, context);

    return {
      success: true,
      effect: powerUp.effect,
      remainingQuantity: item.quantity - 1
    };
  }
}
```

---

## Analytics de Uso

### Métricas Globales

**Adopción de Power-ups (% usuarios que han usado cada uno):**
```
Double Coins:        67% ⭐ Más popular
XP Booster:          48%
Shield:              55%
Second Chance:       44%
Time Extender:       42%
Hint Helper:         38%
Skip Question:       31%
Difficulty Reducer:  22% ⬇️ Menos popular
```

**Frecuencia de Uso (promedio/semana por usuario activo):**
```
Double Coins:        4.8 usos/semana
Time Extender:       3.2
Hint Helper:         2.5
Second Chance:       1.2
XP Booster:          1.5
Shield:              0.8 (estratégico, no frecuente)
Skip Question:       1.8
Difficulty Reducer:  0.5
```

**Satisfacción (% usuarios que lo consideran "útil" o "muy útil"):**
```
Shield:              96% ⭐ Más valorado
Double Coins:        94%
Hint Helper:         92%
Second Chance:       91%
Time Extender:       88%
XP Booster:          86%
Skip Question:       75%
Difficulty Reducer:  70% ⬇️ Menos satisfacción
```

### Análisis de ROI

**ROI Promedio Real (ML ganados - ML gastados):**
```
Double Coins:        +35 ML promedio ✓
XP Booster:          N/A (beneficio es XP, no ML)
Shield:              Incalculable (valor en proteger streaks >30 días)
Second Chance:       +45 ML promedio (si pasa en 2do intento)
Time Extender:       N/A (beneficio es reducir estrés)
Hint Helper:         N/A (beneficio es aprendizaje)
Skip Question:       -80 ML (costo sin ganancia directa)
Difficulty Reducer:  -50 ML promedio (menor recompensa en quiz fácil)
```

### Segmentación por Rango

**Uso de Power-ups por Rango de Usuario:**

| Power-up | Nacom | Holcan | Batabob | N.Supreme | Halach |
|----------|-------|--------|---------|-----------|--------|
| Double Coins | 72% | 68% | 65% | 64% | 58% |
| XP Booster | 35% | 45% | 55% | 58% | 42% |
| Shield | 28% | 48% | 65% | 78% | 85% |
| Second Chance | 52% | 48% | 42% | 35% | 28% |
| Time Extender | 48% | 45% | 42% | 38% | 32% |
| Hint Helper | 55% | 42% | 32% | 25% | 18% |
| Skip Question | 38% | 32% | 28% | 25% | 15% |
| Difficulty Reducer | 35% | 25% | 18% | 12% | 8% |

**Insights:**
- Usuarios nuevos (Nacom) usan más ayudas directas (Hint, Skip, Difficulty Reducer)
- Usuarios avanzados (Halach Uinic) usan más Shield (proteger streaks largos)
- Double Coins popular en todos los rangos
- XP Booster más popular en rangos medios (empujón para subir rango)

---

## Especificaciones Técnicas

### Modelo de Datos

```typescript
interface Achievement {
  id: string;
  name: string;
  description: string;
  category: 'PROGRESS' | 'MASTERY' | 'SOCIAL' | 'SECRET';
  rarity: 'COMMON' | 'UNCOMMON' | 'RARE' | 'EPIC' | 'LEGENDARY';
  isSecret: boolean;
  prerequisites: string[]; // IDs de achievements prerequisito
  requirements: AchievementRequirement[];
  rewards: {
    mlCoins: number;
    badge?: string;
    title?: string;
    avatar?: string;
  };
  trigger: AchievementTrigger;
  metadata: {
    iconUrl: string;
    unlockedIconUrl: string;
    celebrationAnimation: string;
  };
}

interface AchievementRequirement {
  type: string;
  value: number | string;
  operator: '===' | '>=' | '<=' | '>' | '<';
}

interface UserAchievement {
  userId: string;
  achievementId: string;
  progress: number; // 0-100%
  unlockedAt?: Date;
  isVisible: boolean; // False para secretos no desbloqueados
}
```

### API Endpoints

#### GET /api/achievements
Listar todos los logros disponibles.

**Response:**
```json
{
  "achievements": [
    {
      "id": "first_steps",
      "name": "First Steps",
      "description": "Complete your first quiz",
      "category": "PROGRESS",
      "rarity": "COMMON",
      "isSecret": false,
      "rewards": {
        "mlCoins": 25,
        "badge": "first_steps_badge"
      }
    }
    // ... more achievements
  ],
  "total": 40
}
```

#### GET /api/achievements/{userId}
Obtener logros de un usuario específico.

**Response:**
```json
{
  "userId": "user123",
  "achievements": {
    "unlocked": [
      {
        "id": "first_steps",
        "unlockedAt": "2025-10-15T10:30:00Z",
        "rewards": {
          "mlCoins": 25,
          "badge": "first_steps_badge"
        }
      }
      // ... more unlocked
    ],
    "inProgress": [
      {
        "id": "expert",
        "progress": 75, // 150/200 quizzes
        "current": 150,
        "target": 200
      }
    ],
    "locked": [
      {
        "id": "master",
        "canUnlock": false,
        "prerequisite": "expert",
        "reason": "Must unlock Expert first"
      }
    ]
  },
  "stats": {
    "totalUnlocked": 18,
    "totalAvailable": 40,
    "percentComplete": 45,
    "mlCoinsEarned": 2450
  }
}
```

#### POST /api/achievements/unlock
Desbloquear logro manualmente (admin) o trigger check.

**Request:**
```json
{
  "userId": "user123",
  "achievementId": "challenge_champion",
  "force": false // true para admin override
}
```

**Response:**
```json
{
  "success": true,
  "achievement": {
    "id": "challenge_champion",
    "name": "Challenge Champion",
    "unlockedAt": "2025-10-28T16:00:00Z"
  },
  "rewards": {
    "mlCoins": 1000,
    "badge": "champion_badge",
    "title": "Elite Challenger"
  },
  "celebration": {
    "animation": "legendary_unlock",
    "sound": "fanfare_epic"
  }
}
```

---

## Interfaz de Usuario

### Galería de Logros

**Layout:**
- Vista de grilla (responsive: 2 columnas móvil, 4 desktop)
- Filtros: Categoría, Rareza, Estado (Unlocked/Locked/In Progress)
- Ordenamiento: Fecha desbloqueado, Rareza, Progreso

**Achievement Card:**
```
┌─────────────────────────────────┐
│  [Icon]                         │
│                                 │
│  Achievement Name               │
│  Category • Rarity              │
│                                 │
│  Description text               │
│                                 │
│  ▓▓▓▓▓░░░░░ 50%                │ (Si en progreso)
│  100/200 quizzes                │
│                                 │
│  💰 200 ML Coins                │
│  🏅 Badge Name                  │
│  ✓ Unlocked Oct 28              │ (Si desbloqueado)
└─────────────────────────────────┘
```

**Logros Secretos (locked):**
```
┌─────────────────────────────────┐
│  [???]                          │
│                                 │
│  ??? Secret Achievement ???     │
│  SECRET • ???                   │
│                                 │
│  This achievement is hidden.    │
│  Unlock it to reveal!           │
│                                 │
│  💰 ??? ML Coins                │
└─────────────────────────────────┘
```

### Notificación de Desbloqueo

**Animación (3-5 segundos):**
1. Banner emerge desde arriba
2. Icono del logro aparece con efecto de brillo
3. Texto: "Achievement Unlocked!"
4. Nombre del logro + descripción
5. Recompensas listadas
6. Botón "Share" y "Close"

**Logros Épicos/Legendarios:**
- Animación más elaborada (partículas, colores)
- Sonido especial (trompeta, fanfarria)
- Full-screen takeover (pausar actividad actual)
- Confetti o efectos de celebración

---

## Balanceo y Optimización

### Ajustes Basados en Datos

**Problema Identificado: Skip Question baja satisfacción (75%)**

**Análisis:**
- Usuarios lo ven como "trampa"
- Reduce aprendizaje genuino
- Baja tasa de re-compra

**Solución Propuesta (futuro):**
- Rediseñar como "Save for Later"
- Permite marcar pregunta para revisarla después
- No afecta quiz actual, pero crea "review queue"
- Precio reducido a 50 ML Coins
- Mayor foco en aprendizaje vs evadir dificultad

**Problema Identificado: Difficulty Reducer uso bajo (22%)**

**Análisis:**
- Precio alto (200 ML) disuade uso
- Sentimiento de "hacer trampa"
- Cooldown 48h demasiado restrictivo

**Solución Propuesta (futuro):**
- Reducir precio a 150 ML Coins
- Reducir cooldown a 24h
- Renombrar a "Practice Mode"
- Enfatizar en marketing como herramienta de práctica legítima

---

**Mantenido por:** Game Designer + UX Designer
**Próxima revisión:** 2025-11-01
**Contacto:** achievements@gamilit.com
