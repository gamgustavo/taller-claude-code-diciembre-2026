#!/usr/bin/env bash
# Hook SessionStart: se ejecuta al abrir (o reanudar/compactar) una sesión de Claude Code.
# Lo que este script imprime por stdout se añade como contexto para Claude.
# Aquí: recuerda a Claude el modo taller y le pasa el progreso guardado del participante.

cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

PROGRESO=".claude/taller-progreso.local.json"
ESTADO=".claude/taller-estado.local.md"
RAMA=$(git branch --show-current 2>/dev/null)

echo "Taller Claude Code: repo Café ITZDATA."
echo "Si el usuario saluda o pide contexto, usa la skill 'taller'."
echo "Rama actual: ${RAMA:-desconocida}."

if [ -f "$PROGRESO" ]; then
  echo "Progreso guardado del participante ($PROGRESO):"
  cat "$PROGRESO"
else
  echo "No hay progreso guardado: es la primera sesión de este participante."
fi

if [ -f "$ESTADO" ]; then
  echo "Estado guardado antes de la última compactación ($ESTADO):"
  cat "$ESTADO"
fi

exit 0
