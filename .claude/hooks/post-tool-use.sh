#!/usr/bin/env bash
# Hook PostToolUse: se ejecuta DESPUÉS de que Claude edita o crea un archivo.
# Revisa que el cambio cumpla las reglas del proyecto. Si no las cumple, sale con
# código 2: el mensaje de stderr le llega a Claude, que debe corregirlo.

ENTRADA=$(cat)
RAIZ="${CLAUDE_PROJECT_DIR:-.}"

RUTA=$(printf '%s' "$ENTRADA" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n 1 \
  | sed -E 's/"file_path"[[:space:]]*:[[:space:]]*"([^"]*)"/\1/' | tr -s '\\' '/')

[ -z "$RUTA" ] && exit 0
[ -f "$RUTA" ] || exit 0

ERRORES=""

# Regla 1: colores solo en styles/tokens.css.
case "$RUTA" in
  *styles/tokens.css) ;;
  *.css)
    COLORES=$(grep -nEo '#[0-9a-fA-F]{3,8}\b|rgba?\([^)]*\)|hsla?\([^)]*\)' "$RUTA")
    if [ -n "$COLORES" ]; then
      ERRORES="${ERRORES}- $RUTA tiene colores escritos a mano. Define el color en styles/tokens.css y usa var(--token):
$COLORES
"
    fi
    ;;
esac

# Regla 2: cada producto de data/products.js tiene los campos obligatorios.
case "$RUTA" in
  *data/products.js)
    IDS=$(grep -cE '^[[:space:]]*id:' "$RUTA")
    for CAMPO in name description price image; do
      N=$(grep -cE "^[[:space:]]*$CAMPO:" "$RUTA")
      if [ "$N" -ne "$IDS" ]; then
        ERRORES="${ERRORES}- data/products.js: hay $IDS productos pero $N tienen el campo '$CAMPO'. Todos necesitan id, name, description, price e image.
"
      fi
    done
    DUPLICADOS=$(grep -oE '^[[:space:]]*id:[[:space:]]*"[^"]*"' "$RUTA" | sort | uniq -d)
    if [ -n "$DUPLICADOS" ]; then
      ERRORES="${ERRORES}- data/products.js: ids repetidos: $DUPLICADOS
"
    fi
    for IMG in $(grep -oE '^[[:space:]]*image:[[:space:]]*"[^"]*"' "$RUTA" | sed -E 's/.*"([^"]*)"/\1/'); do
      if [ ! -f "$RAIZ/$IMG" ]; then
        ERRORES="${ERRORES}- data/products.js: la imagen '$IMG' no existe. Usa una de assets/productos/.
"
      fi
    done
    ;;
esac

# Regla 3: las secciones de data/layout.js existen en index.html.
case "$RUTA" in
  *data/layout.js)
    for S in $(grep -oE '"[a-z-]+"' "$RUTA" | tr -d '"'); do
      if ! grep -q "data-section=\"$S\"" "$RAIZ/index.html"; then
        ERRORES="${ERRORES}- data/layout.js: la sección '$S' no existe en index.html. Valores válidos: $(grep -oE 'data-section="[a-z-]+"' "$RAIZ/index.html" | sed -E 's/data-section="(.*)"/\1/' | tr '\n' ' ')
"
      fi
    done
    ;;
esac

if [ -n "$ERRORES" ]; then
  echo "El hook de revisión del taller encontró problemas. Corrígelos:" >&2
  printf '%s' "$ERRORES" >&2
  exit 2
fi

exit 0
