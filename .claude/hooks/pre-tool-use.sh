#!/usr/bin/env bash
# Hook PreToolUse: se ejecuta ANTES de que Claude use Bash, Edit o Write.
# Recibe por stdin un JSON con la herramienta y sus parámetros.
# Si sale con código 2, la acción se bloquea y el mensaje de stderr se le muestra a Claude.
# Es un guardarraíl determinista: no depende de que Claude "se acuerde" de una regla.
# Sin jq a propósito, para que funcione en cualquier Git Bash.
#
# Flujo de equipo que protege:
#   main actualizado -> rama feature/<algo> -> commit -> push (rama al día con main) -> Pull Request
# La protección real de main está en GitHub (ruleset). Este hook es la primera barrera, dentro de Claude.

ENTRADA=$(cat)
REPO="${CLAUDE_PROJECT_DIR:-.}"

bloquear() {
  echo "BLOQUEADO por el hook del equipo: $1" >&2
  exit 2
}

# Extrae un campo de texto simple del JSON ("campo":"valor").
campo() {
  printf '%s' "$ENTRADA" | grep -o "\"$1\"[[:space:]]*:[[:space:]]*\"[^\"]*\"" | head -n 1 \
    | sed -E "s/\"$1\"[[:space:]]*:[[:space:]]*\"([^\"]*)\"/\1/"
}

# Ramas de trabajo válidas: feature/* (equipo) y taller/* (participantes del taller).
PREFIJOS='(feature|taller)/'

HERRAMIENTA=$(campo tool_name)

if [ "$HERRAMIENTA" = "Bash" ]; then
  COMANDO=$(campo command)
  RAMA=$(git -C "$REPO" branch --show-current 2>/dev/null)
  # ¿El propio comando crea una rama nueva? (ej. "git switch -c feature/x && git commit ...")
  CREA_RAMA=0
  printf '%s' "$COMANDO" | grep -Eq "(switch[[:space:]]+-c|checkout[[:space:]]+-b)[[:space:]]+$PREFIJOS" && CREA_RAMA=1

  # 1. No se hace commit directamente en main.
  if printf '%s' "$COMANDO" | grep -Eq 'git[[:space:]]+commit' && [ "$RAMA" = "main" ] && [ "$CREA_RAMA" = 0 ]; then
    bloquear "no se hace commit en 'main'. Crea una rama desde main actualizado: /nueva-tarea (equipo) o git switch -c taller/<nombre> (taller)."
  fi

  # 2. Reglas de push.
  if printf '%s' "$COMANDO" | grep -Eq 'git[[:space:]]+push'; then
    if printf '%s' "$COMANDO" | grep -Eq '(^|[[:space:]])(-f|--force|--force-with-lease)([[:space:]]|$)|[[:space:]]\+[^[:space:]]'; then
      bloquear "no se usa 'git push --force': reescribe el historial que otros ya tienen."
    fi
    if printf '%s' "$COMANDO" | grep -Eq '([[:space:]:]|^)main([[:space:]]|$)'; then
      bloquear "no se hace push a 'main'. Sube tu rama (feature/<descripcion>, o taller/<nombre> en el taller) y abre un Pull Request con /entregar."
    fi
    if [ "$RAMA" = "main" ] && ! printf '%s' "$COMANDO" | grep -Eq "$PREFIJOS"; then
      bloquear "estás en la rama 'main'. Crea primero tu rama: git switch -c feature/<descripcion> (en el taller: taller/<nombre>)."
    fi
    if [ "$RAMA" != "main" ] && ! printf '%s' "$RAMA" | grep -Eq "^$PREFIJOS"; then
      bloquear "la rama '$RAMA' no sigue el formato. Renómbrala: git branch -m feature/<descripcion> (en el taller: taller/<nombre>)."
    fi
    # 3. Solo ramas feature/* (equipo): deben incluir el último main de GitHub (así el PR no trae
    #    conflictos). Las ramas taller/* no se comprueban: en el taller los conflictos los resuelve el
    #    facilitador con /aceptar-pr. Si no hay red, no se bloquea: GitHub lo vuelve a comprobar.
    if printf '%s' "$RAMA" | grep -q '^feature/' && git -C "$REPO" fetch -q origin main 2>/dev/null; then
      if ! git -C "$REPO" merge-base --is-ancestor origin/main HEAD 2>/dev/null; then
        bloquear "main cambió en GitHub desde que creaste tu rama. Actualízala antes de subirla: git merge origin/main (resuelve conflictos si aparecen, revisa y vuelve a intentar el push)."
      fi
    fi
  fi

  # 4. Saltarse la protección de main al aceptar un PR.
  if printf '%s' "$COMANDO" | grep -Eq 'gh[[:space:]]+pr[[:space:]]+merge.*--admin'; then
    bloquear "no se usa 'gh pr merge --admin': se salta la revisión obligatoria de main."
  fi

  # 5. Borrados masivos.
  if printf '%s' "$COMANDO" | grep -Eq 'rm[[:space:]]+-[a-zA-Z]*r[a-zA-Z]*f|rm[[:space:]]+-[a-zA-Z]*f[a-zA-Z]*r'; then
    bloquear "no se permite borrar carpetas con 'rm -rf'."
  fi

  # 6. Archivos protegidos: tampoco se modifican desde la terminal (cp, mv, sed -i, >, tee...).
  #    Leerlos (cat, grep) sí está permitido.
  LIMPIO=$(printf '%s' "$COMANDO" | sed -E 's/[0-9]*>[[:space:]]*\/dev\/null//g; s/[0-9]*>&[0-9]//g')
  if printf '%s' "$LIMPIO" | grep -Eq '(\.claude/hooks/|\.claude/settings\.json|amplify\.yml|\.github/)' \
     && printf '%s' "$LIMPIO" | grep -Eq '>|(^|[[:space:];&|])(tee|cp|mv|rm|ln|chmod|truncate|dd|install)[[:space:]]|sed[[:space:]]+(-[a-zA-Z]*[[:space:]]+)*-i|perl[[:space:]]+-[a-zA-Z]*i|git[[:space:]]+(checkout|restore)'; then
    bloquear "ese comando modifica un archivo protegido (infraestructura del equipo). Pide a una persona que haga el cambio."
  fi
  exit 0
fi

# Edit / Write / MultiEdit: protege archivos de infraestructura.
RUTA=$(campo file_path | tr -s '\\' '/')
case "$RUTA" in
  *amplify.yml|*/.github/*|*/.claude/hooks/*|*/.claude/settings.json|*.env|*.env.*)
    bloquear "el archivo '$RUTA' está protegido (infraestructura del equipo). Pide a una persona que haga el cambio."
    ;;
esac

exit 0
