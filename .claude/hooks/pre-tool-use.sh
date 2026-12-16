#!/usr/bin/env bash
# Hook PreToolUse: se ejecuta ANTES de que Claude use Bash, Edit o Write.
# Recibe por stdin un JSON con la herramienta y sus parámetros.
# Si sale con código 2, la acción se bloquea y el mensaje de stderr se le muestra a Claude.
# Es un guardarraíl determinista: no depende de que Claude "se acuerde" de una regla.
# Sin jq a propósito, para que funcione en cualquier Git Bash.

ENTRADA=$(cat)

bloquear() {
  echo "BLOQUEADO por el hook del taller: $1" >&2
  exit 2
}

# Extrae un campo de texto simple del JSON ("campo":"valor").
campo() {
  printf '%s' "$ENTRADA" | grep -o "\"$1\"[[:space:]]*:[[:space:]]*\"[^\"]*\"" | head -n 1 \
    | sed -E "s/\"$1\"[[:space:]]*:[[:space:]]*\"([^\"]*)\"/\1/"
}

HERRAMIENTA=$(campo tool_name)

if [ "$HERRAMIENTA" = "Bash" ]; then
  COMANDO=$(campo command)

  if printf '%s' "$COMANDO" | grep -Eq 'git[[:space:]]+push'; then
    if printf '%s' "$COMANDO" | grep -Eq '(^|[[:space:]])(-f|--force|--force-with-lease)([[:space:]]|$)'; then
      bloquear "en el taller no se usa 'git push --force'."
    fi
    if printf '%s' "$COMANDO" | grep -Eq '([[:space:]:]|^)main([[:space:]]|$)'; then
      bloquear "no se hace push a 'main'. Sube tu rama taller/<nombre> a tu fork y abre un Pull Request (usa /entregar)."
    fi
    RAMA=$(git -C "${CLAUDE_PROJECT_DIR:-.}" branch --show-current 2>/dev/null)
    if [ "$RAMA" = "main" ] && ! printf '%s' "$COMANDO" | grep -q 'taller/'; then
      bloquear "estás en la rama 'main'. Crea primero tu rama con: git switch -c taller/<tu-nombre>"
    fi
  fi

  if printf '%s' "$COMANDO" | grep -Eq 'rm[[:space:]]+-[a-zA-Z]*r[a-zA-Z]*f|rm[[:space:]]+-[a-zA-Z]*f[a-zA-Z]*r'; then
    bloquear "no se permite borrar carpetas con 'rm -rf' en el taller."
  fi
  exit 0
fi

# Edit / Write / MultiEdit: protege archivos de infraestructura.
RUTA=$(campo file_path | tr -s '\\' '/')
case "$RUTA" in
  *amplify.yml|*/.github/*|*/.claude/hooks/*|*/.claude/settings.json|*.env|*.env.*)
    bloquear "el archivo '$RUTA' está protegido (infraestructura del taller). Pide ayuda al facilitador."
    ;;
esac

exit 0
