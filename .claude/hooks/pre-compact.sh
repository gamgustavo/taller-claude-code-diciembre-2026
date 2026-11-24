#!/usr/bin/env bash
# Hook PreCompact: se ejecuta antes de que Claude Code compacte (resuma) la conversación.
# Guarda el estado del trabajo en un archivo local para que no se pierda;
# el hook SessionStart lo vuelve a cargar al continuar.

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

{
  echo "# Estado del taller guardado el $(date '+%Y-%m-%d %H:%M')"
  echo "Rama: $(git branch --show-current 2>/dev/null)"
  echo "Archivos modificados sin commit:"
  git status --short 2>/dev/null
  echo "Últimos commits de la rama:"
  git log --oneline -5 2>/dev/null
} > .claude/taller-estado.local.md

exit 0
