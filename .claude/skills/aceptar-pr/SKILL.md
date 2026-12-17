---
name: aceptar-pr
description: Solo para el facilitador. Acepta un Pull Request de un participante dando prioridad a sus cambios en caso de conflicto, y lo mergea a main.
disable-model-invocation: true
argument-hint: <número del PR>
---

# Aceptar un Pull Request del taller (facilitador)

En el taller queremos ver cada PR reflejado en la página, aunque sobrescriba cambios anteriores.
Esto es intencional y solo para el taller: en un equipo real los conflictos se resuelven
revisándolos con su autor.

Requiere la CLI `gh` autenticada con una cuenta con permiso de escritura en el repo original.

PR a aceptar: `$ARGUMENTS`

## Pasos

1. `gh pr view $ARGUMENTS` y `gh pr diff $ARGUMENTS`: resume en 2-3 líneas qué cambia y de quién es.
2. Comprueba la aprobación de la pareja: `gh pr view $ARGUMENTS --json reviewDecision`.
   Si no es `APPROVED`, dilo ("la pareja todavía no lo aprobó") y pregunta si esperar o unirlo igual.
   No sigas sin respuesta. Ojo: la aprobación de un participante sin permiso de escritura no cuenta
   para el ruleset de `main`, así que puede seguir sin `APPROVED` aunque la pareja haya aprobado.
   Si el ruleset bloquea la unión (`mergeStateStatus` = `BLOCKED`), no uses `--admin` (lo prohíben el
   hook y `settings.json`): resuelve los conflictos con el paso 5 si hace falta y pide al facilitador
   que lo una desde la web de GitHub, con la opción de bypass del ruleset. Da el enlace del PR.
3. Comprueba si se puede mergear directamente: `gh pr view $ARGUMENTS --json mergeable,mergeStateStatus`.
4. Si es `MERGEABLE`: `gh pr merge $ARGUMENTS --merge` y termina.
5. Si hay conflicto (`CONFLICTING`), haz que gane el PR:
   1. `git fetch origin` y `gh pr checkout $ARGUMENTS`
   2. `git merge -X ours origin/main -m "Integra main dando prioridad a los cambios del PR #$ARGUMENTS"`
      (en la rama del PR, "ours" son los cambios del participante; las partes sin conflicto de
      `main` se conservan).
   3. `git push` (funciona si el PR tiene marcado "Allow edits by maintainers"; si falla, avisa y
      sugiere pedir al participante que lo marque).
   4. `gh pr merge $ARGUMENTS --merge`
   5. `git switch main && git pull`
6. Indica que Amplify desplegará `main` en 1-2 minutos y que se puede recargar la URL pública.
