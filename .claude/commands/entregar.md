---
description: Revisa tu cambio, haz commit, súbelo a tu fork y obtén el enlace para abrir el Pull Request.
---

# Entregar el cambio

Sigue estos pasos explicando cada uno en una frase:

1. Lee `.claude/taller-progreso.local.json` para saber la rama, el usuario de GitHub y el remoto de
   entrega (`fork` u `origin`). Si no existe, usa la skill `taller` primero.
2. Comprueba que la rama actual es `taller/<nombre>` (`git branch --show-current`). Si es `main`,
   crea la rama antes de seguir.
3. `git status` y `git diff`. Si no hay cambios, dilo y termina.
4. Usa el agente `code-reviewer` para revisar el diff. Si encuentra problemas bloqueantes,
   muéstralos y pregunta si corregirlos antes de entregar.
5. `git add` de los archivos modificados (nunca archivos `*.local.*`) y `git commit` con un mensaje
   en español, corto y en imperativo, que describa el cambio (ej. "Cambia el color primario a verde").
6. `git push -u <remoto> taller/<nombre>`.
7. Da al participante el enlace para abrir el Pull Request hacia el repo original:
   `https://github.com/itzdata/taller-claude-code-diciembre-2026/compare/main...<usuario-github>:taller-claude-code-diciembre-2026:taller/<nombre>?expand=1`
   Si `gh` está instalado y autenticado, ofrece crearlo directamente con
   `gh pr create --repo itzdata/taller-claude-code-diciembre-2026 --base main --head <usuario-github>:taller/<nombre>`.
8. Sugiere un título y una descripción para el PR (qué cambia y por qué) y recuerda dejar marcado
   "Allow edits by maintainers".
9. Explica qué pasa después: el facilitador revisa el PR, lo acepta y AWS Amplify publica `main`
   en 1-2 minutos.
