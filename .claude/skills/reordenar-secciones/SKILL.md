---
name: reordenar-secciones
description: Mover, esconder o volver a mostrar secciones de la página Café ITZDATA (hero, productos, beneficios, testimonios). Usar cuando se pida "pon los testimonios arriba", "mueve los productos al final", "quita la sección de beneficios", etc.
---

# Reordenar secciones

El orden de las secciones está en `data/layout.js`:

```js
window.LAYOUT = ["hero", "productos", "beneficios", "testimonios"];
```

- Mover una sección: cambia su posición en la lista.
- Esconder una sección: quítala de la lista (el HTML sigue en `index.html`, solo deja de mostrarse).
- Volver a mostrarla: añádela de nuevo a la lista.
- Valores válidos: los `data-section` de `index.html`. Un hook comprueba que existan.

Edita SOLO `data/layout.js`. El header y el footer no forman parte de la lista: siempre van
arriba y abajo.

Si piden mover algo que no es una sección (por ejemplo, un producto), usa la skill
`gestionar-productos`; si es un elemento dentro de una sección, explica que eso implica editar
`index.html` y pide confirmación antes.

Al terminar, muestra la lista antes y después y recuerda recargar `index.html`.
