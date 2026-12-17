---
description: Empieza un cambio nuevo en una rama feature/* creada desde main actualizado.
argument-hint: <descripción corta del cambio>
---

# Empezar una tarea nueva

Descripción del cambio: `$ARGUMENTS`

Explica cada paso en una frase sencilla.

1. `git status --short`. Si hay cambios sin guardar, muéstralos y pregunta qué hacer con ellos
   (llevarlos a la rama nueva, entregarlos primero con `/entregar` o descartarlos). No sigas sin
   respuesta.
2. Actualiza main con lo último de GitHub:
   `git switch main && git pull --ff-only origin main`.
   Explica: "Partimos siempre del main más reciente para no trabajar sobre una versión vieja".
   Si `--ff-only` falla, es que main local tiene commits que no están en GitHub: avisa y no sigas.
3. Elige el nombre de la rama: `feature/<descripcion>` en minúsculas, sin acentos, con guiones y
   corto (ej. "Agregar sándwiches veganos" -> `feature/sandwiches-veganos`). Si no hay
   descripción, pregúntala.
4. `git switch -c feature/<descripcion>`.
   Explica: "Trabajas en tu propia rama; main solo cambia cuando un compañero aprueba tu PR".
5. Di que ya puede pedir el cambio y que, al terminar, use `/entregar`.
