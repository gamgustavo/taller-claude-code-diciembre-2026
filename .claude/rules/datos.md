---
paths:
  - "data/**"
---

# Reglas para los datos

- `data/*.js` son scripts clásicos que asignan variables globales (`window.PRODUCTS`,
  `window.LAYOUT`). No los conviertas en JSON ni en módulos ES: la página debe abrirse con doble
  clic, sin servidor.
- Productos: campos obligatorios `id`, `name`, `description`, `price`, `image`; opcional `badge`.
  Una propiedad por línea (el hook de revisión cuenta los campos por línea).
- Textos visibles en español; `id` en minúsculas con guiones.
