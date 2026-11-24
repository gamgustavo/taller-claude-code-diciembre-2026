---
name: cambiar-estilo
description: Cambiar colores, fuentes, tamaños, bordes o espaciados de la página Café ITZDATA. Usar cuando se pida "pon el botón verde", "cambia la fuente", "títulos más grandes", "esquinas más redondas", "paleta navideña", etc.
---

# Cambiar el estilo de la página

Todo el aspecto visual se controla desde `styles/tokens.css`. Cambia SOLO ese archivo, salvo que
haya que cargar una fuente nueva (ver más abajo).

## Pasos

1. Lee `styles/tokens.css` y busca qué token afecta a lo que pide el usuario. Si no sabes qué token
   usa un elemento, busca la clase en `styles/main.css` (solo lectura) y mira qué `var(--...)` usa.
   Referencia rápida:
   - Fondo del hero, precios, botones del carrusel: `--color-primary`
   - Botón "Ver productos", etiquetas, borde de testimonios: `--color-accent`
   - Fondo de las tarjetas de imagen y testimonios: `--color-accent-light`
   - Footer y hover: `--color-primary-dark`
   - Textos: `--color-text`, `--color-text-muted`
   - Títulos: `--font-heading`; resto: `--font-body`; tamaños: `--font-size-*`
   - Esquinas: `--radius`; espacios: `--space-*`
2. Si el usuario da un nombre de color ("verde"), elige un tono concreto y agradable y dilo
   ("uso #2e7d32, un verde oscuro"). Si cambias `--color-primary`, ajusta también
   `--color-primary-dark` a un tono más oscuro del mismo color.
3. Comprueba el contraste: el texto sobre ese color debe leerse bien (ratio aproximado >= 4.5:1).
   Si no, ajusta `--color-on-primary` o propón otro tono.
4. Si lo que pide no se puede hacer solo con tokens (por ejemplo, un elemento nuevo), crea un token
   nuevo en `tokens.css` y explica que hay que usarlo en `main.css`; pide confirmación antes de tocar
   `main.css`. Nunca escribas colores directamente en `main.css` (un hook lo rechazará).

## Fuentes

- Usa fuentes de Google Fonts.
- Cambia el token (`--font-heading` o `--font-body`) en `tokens.css` Y el enlace de Google Fonts en
  `index.html` (`<link ... fonts.googleapis.com/css2?family=...>`), manteniendo las que sigan en uso.
  Formato: `family=Nombre+Con+Espacios:wght@400;700`.

## Al terminar

Resume el cambio en una línea (token: antes -> después) y recuerda recargar `index.html`.
