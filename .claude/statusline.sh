#!/usr/bin/env bash
# Barra de estado de Claude Code: muestra la rama y el ejercicio actual del taller.
# Claude Code ejecuta este script y muestra su primera línea de salida.

cat > /dev/null  # Claude Code envía un JSON por stdin; aquí no lo necesitamos.
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0

RAMA=$(git branch --show-current 2>/dev/null)
EJERCICIO=""
if [ -f .claude/taller-progreso.local.json ]; then
  EJERCICIO=$(grep -oE '"ejercicio"[[:space:]]*:[[:space:]]*[0-9]+' .claude/taller-progreso.local.json | grep -oE '[0-9]+$')
fi

printf 'Café ITZDATA | rama: %s | ejercicio: %s' "${RAMA:-sin rama}" "${EJERCICIO:--}"
