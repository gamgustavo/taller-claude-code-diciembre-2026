---
paths:
  - "styles/**"
---

# Reglas para los estilos

- Todos los colores, fuentes, radios y espaciados se definen como variables en `styles/tokens.css`.
- En `styles/main.css` solo se usan con `var(--nombre)`. Nada de `#hex`, `rgb()` ni nombres de
  fuentes escritos a mano (el hook PostToolUse lo rechaza).
- Nombres de tokens en inglés y en kebab-case: `--color-...`, `--font-...`, `--space-...`.
- Si se añade un token nuevo, va en el grupo que le corresponde dentro de `:root`, con un comentario
  si su uso no es obvio.
