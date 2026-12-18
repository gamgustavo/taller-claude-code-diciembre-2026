#!/usr/bin/env bash
# Revisa si la computadora está lista para el taller. Solo lee: no instala ni cambia nada.
# Uso: bash .claude/skills/preparar-entorno/scripts/revisar.sh [equipo]
#   sin argumento: participante (entrega desde su fork)
#   equipo:        presentador o facilitador (entrega en el repo de itzdata y usa gh)
# Cada línea: ESTADO | qué se revisó | detalle
#   LISTO, FALTA (hay que arreglarlo) o PENDIENTE (se hace más adelante en la bienvenida)

MODO="${1:-taller}"
REPO_TALLER="itzdata/taller-claude-code-diciembre-2026"
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 1

FALTAN=0
linea() {
  [ "$1" = "FALTA" ] && FALTAN=$((FALTAN + 1))
  printf '%s | %s | %s\n' "$1" "$2" "$3"
}
terminar() {
  echo "RESUMEN | faltan $FALTAN"
  exit 0
}

# Git sin ventanas ni preguntas: si falta la sesión, falla en lugar de quedarse esperando.
git_callado() {
  GIT_TERMINAL_PROMPT=0 GCM_INTERACTIVE=never GIT_SSH_COMMAND="ssh -o BatchMode=yes" \
    git -c core.askPass= "$@" >/dev/null 2>&1 </dev/null
}

# 1. Sistema
case "$(uname -s)" in
  Darwin) SISTEMA="macOS" ;;
  MINGW*|MSYS*|CYGWIN*) SISTEMA="Windows" ;;
  *) SISTEMA="Linux" ;;
esac
linea LISTO "Sistema" "$SISTEMA"

# 2. Git. En macOS el comando existe aunque falten las herramientas; por eso se mira xcode-select.
if ! command -v git >/dev/null 2>&1; then
  linea FALTA "Git" "no está instalado"
  terminar
fi
if [ "$SISTEMA" = "macOS" ] && [ "$(command -v git)" = "/usr/bin/git" ] && ! xcode-select -p >/dev/null 2>&1; then
  linea FALTA "Git" "no está instalado"
  terminar
fi
linea LISTO "Git" "$(git --version)"

# 3. Identidad. No se muestra el correo: la pantalla puede estar proyectada.
for DATO in name email; do
  [ "$DATO" = "name" ] && TITULO="Nombre en Git" || TITULO="Correo en Git"
  if [ -n "$(git config "user.$DATO")" ]; then
    linea LISTO "$TITULO" "configurado"
  else
    linea FALTA "$TITULO" "sin configurar"
  fi
done

# 4. Carpeta del taller
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  linea FALTA "Copia del repo" "esta carpeta no se clonó con Git (¿se descargó como ZIP?)"
  terminar
fi
linea LISTO "Copia del repo" "clonada con Git"

# 5. Conexión con GitHub
CONEXION=0
if git_callado ls-remote "https://github.com/$REPO_TALLER.git" HEAD; then
  linea LISTO "Conexión con GitHub" "responde"
  CONEXION=1
else
  linea FALTA "Conexión con GitHub" "no responde (revisa internet, VPN o proxy)"
fi

# 6. A dónde se entrega y si hay permiso. "push --dry-run" es un ensayo: no sube nada.
ORIGEN=$(git remote get-url origin 2>/dev/null)
REMOTO=""
if [ "$MODO" = "equipo" ]; then
  REMOTO="origin"
elif git remote get-url fork >/dev/null 2>&1; then
  REMOTO="fork"
elif [ -n "$ORIGEN" ] && ! printf '%s' "$ORIGEN" | grep -qi "$REPO_TALLER"; then
  REMOTO="origin"
fi

if [ -z "$REMOTO" ]; then
  linea PENDIENTE "Fork" "todavía no está conectado"
  linea PENDIENTE "Sesión de GitHub" "se comprueba después de crear el fork"
elif [ "$CONEXION" = 1 ]; then
  if ! git_callado ls-remote "$REMOTO"; then
    linea FALTA "Repo de entrega ($REMOTO)" "no existe o no tienes acceso"
  else
    linea LISTO "Repo de entrega ($REMOTO)" "existe"
    if git_callado push --no-verify --dry-run "$REMOTO" HEAD:refs/heads/taller/prueba-de-acceso; then
      linea LISTO "Sesión de GitHub" "puedes subir cambios"
    else
      linea FALTA "Sesión de GitHub" "Git no puede subir cambios con tu cuenta"
    fi
  fi
fi

# 7. Rama
RAMA=$(git branch --show-current 2>/dev/null)
case "$RAMA" in
  taller/*|feature/*) linea LISTO "Rama de trabajo" "$RAMA" ;;
  *) linea PENDIENTE "Rama de trabajo" "estás en ${RAMA:-ninguna rama}" ;;
esac

# 8. Hooks: se les describen dos acciones prohibidas, sin ejecutarlas. Deben responder con código 2.
HOOK=".claude/hooks/pre-tool-use.sh"
hook_bloquea() {
  printf '%s' "$1" | bash "$HOOK" >/dev/null 2>&1
  [ $? -eq 2 ]
}
if [ ! -f "$HOOK" ]; then
  linea FALTA "Hooks" "no se encontró $HOOK"
elif hook_bloquea '{"tool_name":"Bash","tool_input":{"command":"git push origin main"}}' \
  && hook_bloquea '{"tool_name":"Edit","tool_input":{"file_path":"C:\\taller\\amplify.yml"}}'; then
  linea LISTO "Hooks" "bloquean lo que deben"
else
  linea FALTA "Hooks" "no bloquean; tu copia puede ser antigua"
fi

# 9. gh: solo lo necesita quien revisa o une Pull Requests.
if [ "$MODO" = "equipo" ]; then
  if ! command -v gh >/dev/null 2>&1; then
    linea FALTA "Programa gh" "no está instalado"
  elif ! gh auth status >/dev/null 2>&1; then
    linea FALTA "Programa gh" "instalado, sin sesión iniciada"
  else
    linea LISTO "Programa gh" "instalado y con sesión"
  fi
fi

terminar
