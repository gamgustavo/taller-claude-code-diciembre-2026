---
description: Revisa tu cambio, haz commit, súbelo y abre el Pull Request. Sirve desde un fork (taller) o desde el repo del equipo.
argument-hint: [usuario de GitHub del revisor]
---

# Entregar el cambio

Revisor indicado: `$ARGUMENTS`

Explica cada paso en una frase sencilla.

## 0. ¿Taller o equipo?

Ejecuta `git remote -v` y decide el modo. Dilo en una línea ("Entregas desde tu fork" / "Entregas
al repo del equipo").

- **Modo taller**: existe un remoto `fork`, o `origin` NO apunta a `itzdata/taller-claude-code-diciembre-2026`.
  - Remoto de entrega: `fork` si existe; si no, `origin` (clonó su propio fork).
  - Rama: `taller/<nombre>`. Lee `.claude/taller-progreso.local.json` (nombre, usuario de GitHub,
    rama). Si no existe, usa primero la skill `taller`.
- **Modo equipo**: `origin` apunta a `itzdata/taller-claude-code-diciembre-2026` y no hay remoto `fork`
  (la persona tiene permiso de escritura en el repo).
  - Remoto de entrega: `origin`. Rama: `feature/<descripcion>`.

## 1. Rama y cambios

1. `git branch --show-current`.
   - Si es `main`: crea la rama del modo (`git switch -c taller/<nombre>` o
     `git switch -c feature/<descripcion>`); los cambios sin guardar se mueven con ella.
   - Si es otra rama que no sigue el formato del modo, propón renombrarla (`git branch -m ...`).
2. `git status` y `git diff`. Si no hay cambios ni commits nuevos, dilo y termina.

## 2. Revisión

Usa el agente `code-reviewer` para revisar el diff. Si encuentra problemas bloqueantes, muéstralos
y pregunta si corregirlos antes de seguir.

## 3. Commit

`git add` de los archivos del cambio (nunca archivos `*.local.*`, ni archivos ajenos a este cambio:
pregunta si dudas) y `git commit` con un mensaje en español, corto y en imperativo
(ej. "Cambia el color primario a verde").

## 4. Solo en modo equipo: ponerse al día con main

`git fetch origin` y `git merge origin/main`.
- Explica: "Si un compañero ya unió su PR, traemos sus cambios para que el nuestro no choque".
- Si hay conflictos: muestra los archivos, explica qué quería cada lado y propón cómo resolverlo.
  Pregunta antes de decidir. Después `git add` + `git commit`, y recuerda recargar `index.html`.

En modo taller NO se mezcla main: si el PR choca con otro, lo resuelve el facilitador con
`/aceptar-pr`. Así nadie tiene que resolver conflictos durante el taller.

## 5. Push

`git push -u <remoto> <rama>`. El hook PreToolUse lo revisa (nunca a main, nunca `--force`; en modo
equipo, además, que la rama esté al día con main). Si lo bloquea, explica el mensaje y corrígelo.
- Rechazo 403 en modo taller: está subiendo al repo original. Revisa el paso 0 y el remoto `fork`.

## 6. Pull Request

Prepara un título (el mensaje del commit principal) y una descripción breve en español: qué cambia,
por qué y cómo comprobarlo, con "Closes #N" si resuelve un issue, terminando con
"🤖 Generated with [Claude Code](https://claude.com/claude-code)".

- **Modo taller**: da el enlace para que el participante dé el último clic:
  `https://github.com/itzdata/taller-claude-code-diciembre-2026/compare/main...<usuario-github>:taller-claude-code-diciembre-2026:<rama>?expand=1`
  y recuerda dejar marcado "Allow edits by maintainers". Si `gh` está autenticado y el participante
  lo permitió en su `settings.local.json`, ofrece crearlo con
  `gh pr create --repo itzdata/taller-claude-code-diciembre-2026 --base main --head <usuario-github>:<rama>`.
- **Modo equipo**: si ya existe un PR para la rama (`gh pr view`), no crees otro: el push ya lo
  actualizó. Si no, `gh pr create --base main --head <rama>` con `--reviewer <usuario>` (el indicado
  arriba; si no hay, pregunta quién lo revisará). Si `gh` no está disponible, da el enlace
  `https://github.com/itzdata/taller-claude-code-diciembre-2026/compare/main...<rama>?expand=1`.

## 7. Qué pasa después

- Modo taller: tu pareja revisa y aprueba en GitHub; el facilitador lo une con `/aceptar-pr`.
- Modo equipo: el compañero lo revisa con `/revisar-pr`, lo aprueba y lo une. Nadie aprueba su propio PR.
- En los dos casos, AWS Amplify publica main en 1-2 minutos.
