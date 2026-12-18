---
name: preparar-entorno
description: Revisa que la computadora tenga lo necesario para el taller (Git, nombre y correo, sesión de GitHub, fork, hooks) y ayuda a instalar o configurar lo que falte. Usar al empezar el taller o cuando se pida "revisa mi entorno", "¿tengo todo instalado?", "instala lo que falta", "no puedo subir cambios", etc.
argument-hint: [equipo]
---

# Preparar la computadora para el taller

Objetivo: que la persona pueda hacer un cambio y entregarlo. Muchas no son programadoras: una cosa
a la vez, en frases cortas.

## 1. Revisar

Explica: "Voy a revisar tu computadora. Esto no instala ni cambia nada". Ejecuta:

`bash .claude/skills/preparar-entorno/scripts/revisar.sh`

Agrega `equipo` al final solo si la persona presenta, facilita o dice que revisará Pull Requests.

**Si el comando no se puede ejecutar porque no existe `bash`** (Windows sin Git), Git no está
instalado: ve directo a "Git" en la tabla de abajo.

## 2. Mostrar el resultado

Muestra una tabla corta: qué se revisó, estado y qué significa. Estados:
- `LISTO`: no hay que hacer nada.
- `FALTA`: hay que arreglarlo ahora.
- `PENDIENTE`: es normal al principio; se hace en los siguientes pasos de la skill `taller`.

Si no falta nada, dilo en una línea y continúa.

## 3. Arreglar lo que falta, de uno en uno

Para cada `FALTA`: explica qué es y para qué sirve, muestra el comando exacto y **pide permiso antes
de ejecutarlo**. Después vuelve al paso 1 para comprobarlo.

| Falta | Windows | macOS | Linux (Ubuntu o Debian) |
|---|---|---|---|
| Git | `winget install --id Git.Git -e --source winget` | `xcode-select --install` | `sudo apt install git` |
| Programa gh | `winget install --id GitHub.cli -e --source winget` | `brew install gh`, o el instalador de <https://cli.github.com> | `sudo apt install gh` |

- **Git:** si `winget` no existe, da el enlace <https://git-scm.com/download/win>. Los comandos con
  `sudo` piden la contraseña de la computadora: los ejecuta la persona en su terminal, no tú.
  Al terminar la instalación hay que cerrar y abrir la app de Claude Code.
- **Programa gh:** lo necesita quien revisa Pull Requests (modo `equipo`), y en macOS o Linux
  también sirve para iniciar sesión en GitHub. La persona ejecuta `gh auth login` en su terminal.
- **Nombre y correo en Git:** pregúntalos y propón `git config --global user.name "..."` y
  `git config --global user.email "..."`. Avisa que el correo queda visible en los commits públicos;
  quien prefiera ocultarlo puede usar el correo `noreply` que da GitHub en
  <https://github.com/settings/emails>.
- **Copia del repo (ZIP):** hay que clonar el fork desde la app de Claude Code. No muevas ni borres
  la carpeta actual.
- **Conexión con GitHub:** pide abrir <https://github.com> en el navegador. Si abre ahí pero no en
  Git, suele ser la VPN o el proxy de la empresa: pide ayuda al facilitador.
- **Repo de entrega:** el fork no existe o el usuario está mal escrito. Muestra `git remote -v`,
  confirma el usuario y pide crearlo en
  <https://github.com/itzdata/taller-claude-code-diciembre-2026/fork>.
- **Sesión de GitHub:**
  - Windows: ejecuta `git push --dry-run <remoto> HEAD:refs/heads/taller/prueba-de-acceso`. Es un
    ensayo que no sube nada, y abre la ventana de GitHub para iniciar sesión.
  - macOS y Linux: instala `gh` (tabla de arriba). La persona ejecuta en su terminal
    `gh auth login`, elige HTTPS y acepta usar esa sesión en Git.
- **Hooks:** lo más probable es que la copia sea antigua. Pide sincronizar el fork en GitHub (botón
  "Sync fork") y después trae los cambios. Nunca edites los hooks.

## Reglas

- Nunca pidas, escribas ni guardes contraseñas, códigos ni tokens. La persona inicia sesión en la
  ventana de GitHub.
- No instales nada fuera de la tabla. El taller no necesita Node, npm ni Docker.
- Si algo falla dos veces, no insistas: resume el error en una línea y sugiere levantar la mano.

## 4. Cerrar

Di "Tu computadora está lista" solo si la última revisión muestra `faltan 0` y ningún `PENDIENTE`.
Si la persona aún no tiene progreso guardado, sigue con la skill `taller`.
