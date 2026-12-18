# Guía del facilitador

## Preparación (antes del taller)

- [x] Conectar el repo a AWS Amplify Hosting (rama `main`; usa `amplify.yml`, sin build real). App `d16cofpsevwvwo`, región us-east-2, build Standard.
- [x] URL pública de `main`: <https://main.d16cofpsevwvwo.amplifyapp.com>
- [ ] Rulesets de `main`: Pull Request obligatorio con 1 aprobación, rama al día antes de unir, sin
      force-push ni borrado; el facilitador como bypass. Las aprobaciones de participantes externos
      no cuentan para el ruleset: el facilitador une esos PR desde la web de GitHub (bypass), porque
      `gh pr merge --admin` está prohibido por el hook. Referencia visual de la estructura de
      `.claude/`: `docs/taller/img/estructura-inicial-claude-code.jpg`.
- [ ] Crear 4-6 issues de ejercicio para el bloque 3 (ver "Issues sugeridos").
- [ ] Enviar `docs/taller/REQUISITOS.md` a los participantes con una semana de antelación.
- [ ] Ensayo completo con 2-3 personas (al menos una con Windows) desde un fork.
- [ ] Facilitador: tener `gh` instalado y autenticado para usar `/aceptar-pr <N>`.

## Agenda y guion

| Tiempo | Bloque | Qué mostrar | Qué hacen los participantes |
|---|---|---|---|
| 0:00-0:15 | Bienvenida | Demo: "Hola" -> onboarding; un cambio de color -> PR -> URL de Amplify actualizada | Fork + clonar + "Hola" |
| 0:15-0:50 | 1. Repo como fuente de verdad | `CLAUDE.md`, `CLAUDE.local.md`, `.gitignore`, `.claude/rules/`, `.mcp.json` | Ejercicios 1-2 |
| 0:50-1:30 | 2. Estandarizar | skills, `commands/`, hooks, `settings.json`, `agents/`, `output-styles/`, statusline | Ejercicios 3-8 |
| 1:30-1:45 | Break | Aceptar PR en vivo con `/aceptar-pr` mientras tanto | |
| 1:45-2:30 | 3. Del issue al PR | Flujo issue -> rama -> `/entregar` -> PR -> revisión -> merge -> Amplify | Ejercicio 9 en parejas |
| 2:30-2:50 | 4. Gobernanza | permisos allow/deny, hooks de bloqueo, rulesets, settings gestionados de Claude Teams, plugins para distribuir la configuración | Ejercicio 10 + discusión |
| 2:50-3:00 | Cierre | Recap y próximos pasos | |

## Recorrido por la carpeta .claude (bloques 1 y 2)

| Pieza | En este repo | Mensaje clave |
|---|---|---|
| `CLAUDE.md` | Reglas, estructura y "modo taller" | Memoria del equipo versionada. Breve (menos de 200 líneas) |
| `CLAUDE.local.md` | `CLAUDE.local.md.example` | Preferencias personales, ignoradas por git |
| `.gitignore` | Ignora `*.local.*` y `.env` | Lo personal y lo secreto no se sube |
| `.mcp.json` | Vacío | Conectar herramientas externas (GitHub, navegador, bases de datos) para todo el equipo |
| `settings.json` | Permisos, hooks, statusline, estilo | Reglas que aplica el programa, no el modelo |
| `hooks/` | 4 scripts bash | Se registran en `settings.json` por evento; el nombre del archivo no importa |
| `commands/` | `/entregar` | Atajos de flujo de trabajo; hoy se pueden escribir también como skills |
| `skills/` | `taller`, `preparar-entorno`, `cambiar-estilo`, `gestionar-productos`, `reordenar-secciones`, `aceptar-pr` | Conocimiento que Claude carga cuando lo necesita |
| `agents/` | `code-reviewer`, `accesibilidad` | Subagentes con contexto aislado y herramientas limitadas |
| `output-styles/` | `Instructor` | Cambia cómo responde Claude |
| `rules/` | `estilos.md`, `datos.md` | Reglas que solo aplican a ciertas rutas |
| statusline | `.claude/statusline.sh` | Se configura en `settings.json` (`statusLine`) |
| plugins | (demo) | Empaquetar esta carpeta para distribuirla a todos los proyectos del equipo |

Precisiones sobre la infografía:
- Los hooks no se ejecutan por el nombre del archivo (`PostToolUse.sh`): se registran en
  `settings.json` con evento, matcher y comando.
- La statusline no es un archivo especial: se configura en `settings.json`.
- Las skills "carousel" y "drill" y el ejemplo "NM-XXX" son de otro proyecto.
- Verificar contra la documentación vigente antes del taller (plugins, output styles y rules
  han cambiado durante el último año).

## Aceptar Pull Requests

Desde una copia local del repo original: `/aceptar-pr <N>`. Si hay conflicto, gana el cambio del PR
(`git merge -X ours origin/main` en la rama del PR). Explicar a los participantes que esto es un caso
especial del taller.

## Issues sugeridos para el bloque 3

1. Paleta navideña: rojo y verde para color primario y acento.
2. Agregar "Café Cobán" (98 quetzales, etiqueta "Nuevo").
3. Mostrar los testimonios antes que los productos.
4. Cambiar la fuente de los títulos por una con serifa.
5. Agregar una etiqueta "Oferta" a la prensa francesa y bajar su precio a 180 quetzales.
6. Esquinas más redondeadas en tarjetas y botones.
