---
name: gestionar-productos
description: Añadir, quitar, editar o reordenar productos del carrusel de Café ITZDATA (data/products.js). Usar cuando se pida "agrega un producto", "cambia el precio", "pon el molino primero", "quita la taza", "agrega una etiqueta de oferta", etc.
---

# Gestionar los productos del carrusel

Los productos viven en `data/products.js`, dentro de `window.PRODUCTS = [...]`. El orden de la lista
es el orden del carrusel. Edita SOLO ese archivo.

## Esquema de cada producto

```js
{
  id: "cafe-coban",                      // obligatorio: minúsculas y guiones, único
  name: "Café Cobán",                    // obligatorio
  description: "Notas florales. 340 g.", // obligatorio: una frase corta
  price: 98,                             // obligatorio: número en quetzales, sin "Q"
  image: "assets/productos/bolsa-cafe.svg", // obligatorio: archivo existente
  badge: "Nuevo"                         // opcional: etiqueta corta
}
```

Imágenes disponibles en `assets/productos/`: `bolsa-cafe.svg` (cafés en grano), `taza.svg`,
`prensa.svg`, `molino.svg`. Si el producto no encaja con ninguna, usa la más parecida y dilo.

## Reglas

- Mantén el formato del archivo: una propiedad por línea, comillas dobles, coma entre productos.
- Si falta un dato obligatorio, invéntalo de forma razonable y dilo (por ejemplo, un precio
  similar al de productos parecidos), o pregunta si el usuario lo prefiere.
- Para reordenar, mueve el objeto completo dentro de la lista.
- Un hook revisa el archivo tras cada edición (campos obligatorios, ids únicos, imagen existente).
  Si rechaza el cambio, corrígelo según su mensaje.

## Al terminar

Resume el cambio (qué producto, qué campo) y recuerda recargar `index.html`.
