# Café ITZDATA — repo del taller "Claude Code en Equipo: del Prompt al Pull Request"

Landing page estática de una cafetería ficticia. Sirve para practicar Claude Code en equipo:
cambios pequeños (colores, fuentes, productos, orden de secciones) que terminan en un Pull Request.

## Modo taller (IMPORTANTE)

- Si el usuario saluda o pide orientación ("Hola", "dame contexto", "¿por dónde empiezo?",
  "¿qué hago?", "ayuda"), usa la skill `taller`. Es el punto de entrada del participante.
- Habla siempre en español, en lenguaje sencillo: muchos participantes no son programadores.
- Antes de editar, di en una frase qué archivo vas a tocar y por qué.
- Después de cada cambio, recuerda cómo verlo: recargar `index.html` en el navegador.
- Cuando el participante diga que terminó o quiera entregar, sugiere `/entregar`.

## Estructura

| Ruta | Qué contiene |
|---|---|
| `index.html` | Estructura de la página (secciones con `data-section`) |
| `styles/tokens.css` | ÚNICO lugar con colores, fuentes, radios y espaciados (variables CSS) |
| `styles/main.css` | Estilos; solo usa `var(--token)` |
| `data/products.js` | Productos del carrusel (`window.PRODUCTS`) |
| `data/layout.js` | Orden de las secciones (`window.LAYOUT`) |
| `scripts/` | Carrusel y arranque; normalmente no hay que tocarlos |
| `assets/` | Logo e ilustraciones de productos |
| `docs/taller/` | Requisitos, ejercicios y guía del facilitador |

## Cómo ver la página

- Local: abrir `index.html` con doble clic (no hace falta servidor, ni Node, ni npm).
- Publicada: AWS Amplify despliega la rama `main` automáticamente en cada merge.

## Reglas del proyecto

1. Colores y fuentes: solo en `styles/tokens.css`. Nunca escribas colores (`#hex`, `rgb()`)
   en otro CSS. Un hook lo comprueba y rechaza el cambio.
2. Productos: solo en `data/products.js`; orden de secciones: solo en `data/layout.js`
   (skills `gestionar-productos` y `reordenar-secciones`).
3. Nada de `fetch()`, módulos ES ni dependencias de npm: la página debe funcionar con doble clic.
4. Git: cada cambio va en una rama `feature/<descripcion>` creada desde `main` actualizado
   (`/nueva-tarea`). Nunca hagas commit ni push en `main`, ni `--force`. Antes de subir una rama
   `feature/`, trae lo último de `main` (`git merge origin/main`). El cambio llega a `main` con un
   Pull Request que aprueba otra persona del equipo (`/entregar` y `/revisar-pr`). Un hook y las
   reglas de GitHub lo comprueban. Los participantes del taller usan `taller/<nombre>` desde su fork,
   no usan `/nueva-tarea` ni mezclan `main`: entregan con `/entregar` y el facilitador une con `/aceptar-pr`.
5. Mensajes de commit en español, cortos y en imperativo ("Cambia el color primario a verde").
6. No edites `amplify.yml`, `.github/` ni `.claude/hooks/` (están protegidos por un hook).

## Skills y comandos disponibles

- `taller`: bienvenida y guía de ejercicios.
- `preparar-entorno`: revisa Git, GitHub y los hooks, y ayuda a instalar o configurar lo que falte.
- `cambiar-estilo`: colores y fuentes.
- `gestionar-productos`: añadir, quitar, editar u ordenar productos.
- `reordenar-secciones`: mover o esconder secciones.
- `/nueva-tarea`: actualiza `main` y crea la rama `feature/<descripcion>`.
- `/entregar`: revisa el cambio, lo pone al día con `main`, hace commit y push y abre el Pull Request.
- `/revisar-pr`: revisa el PR de un compañero, lo aprueba o pide cambios y lo une a `main`.
- `/aceptar-pr`: solo para el facilitador.
