---
description: Revisa el Pull Request de un compañero, apruébalo o pide cambios y, si está aprobado, únelo a main.
argument-hint: [número del PR]
---

# Revisar el Pull Request de un compañero

PR: `$ARGUMENTS`

Explica cada paso en una frase sencilla.

1. Si no hay número, `gh pr list --search "review-requested:@me"` (y si sale vacío, `gh pr list`)
   y pregunta cuál revisar.
2. `gh pr view <n>` y `gh pr diff <n>`: resume en 2-3 líneas qué cambia, quién lo hizo y por qué.
   Si el autor es la misma persona que revisa, avisa: GitHub no deja aprobar tu propio PR.
3. Para verlo funcionando: guarda en qué rama estás, `gh pr checkout <n>` y pide recargar
   `index.html`. Al terminar la revisión, vuelve a la rama anterior.
4. Usa el agente `code-reviewer` sobre el diff y muestra el resultado junto con tu resumen.
5. Pregunta la decisión y no la tomes por tu cuenta:
   - Aprobar: `gh pr review <n> --approve --body "<comentario breve>"`.
   - Pedir cambios: `gh pr review <n> --request-changes --body "<qué cambiar y por qué>"` y termina.
6. Si se aprobó, comprueba si se puede unir: `gh pr view <n> --json mergeable,mergeStateStatus`.
   - `BEHIND` o `CONFLICTING`: main cambió. No lo fuerces: pide al autor que ejecute `/entregar`
     de nuevo (trae main a su rama y resuelve conflictos con su criterio).
   - `CLEAN`: pregunta si unirlo ya y, con un sí, `gh pr merge <n> --squash --delete-branch`.
7. Tras unirlo: `git switch main && git pull --ff-only origin main` y explica que AWS Amplify
   publicará main en 1-2 minutos.
