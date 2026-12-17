/*
 * Productos del carrusel. El orden de esta lista es el orden en que se muestran.
 * Campos obligatorios de cada producto: id, name, description, price, image.
 * Campo opcional: badge (etiqueta corta, por ejemplo "Nuevo").
 * - id: texto en minúsculas y con guiones, único.
 * - price: número en quetzales, sin símbolo.
 * - image: ruta dentro de assets/productos/.
 */
window.PRODUCTS = [
  {
    id: "antigua",
    name: "Café Antigua",
    description: "Notas de chocolate y caramelo. Tueste medio. 340 g.",
    price: 95,
    image: "assets/productos/bolsa-cafe.svg",
    badge: "Más vendido"
  },
  {
    id: "huehuetenango",
    name: "Café Huehuetenango",
    description: "Acidez brillante con notas frutales. Tueste claro. 340 g.",
    price: 105,
    image: "assets/productos/bolsa-cafe.svg"
  },
  {
    id: "atitlan",
    name: "Café Atitlán",
    description: "Cuerpo intenso y final cítrico. Tueste medio-oscuro. 340 g.",
    price: 100,
    image: "assets/productos/bolsa-cafe.svg"
  },
  {
    id: "cafe-coban",
    name: "Café Cobán",
    description: "Notas florales y dulzor suave. Tueste medio. 340 g.",
    price: 98,
    image: "assets/productos/bolsa-cafe.svg",
    badge: "Nuevo"
  },
  {
    id: "taza-itzdata",
    name: "Taza ITZDATA",
    description: "Taza de cerámica de 350 ml con el logo de ITZDATA.",
    price: 60,
    image: "assets/productos/taza.svg",
    badge: "Nuevo"
  },
  {
    id: "prensa-francesa",
    name: "Prensa francesa",
    description: "Cafetera de émbolo de vidrio para 4 tazas.",
    price: 210,
    image: "assets/productos/prensa.svg"
  },
  {
    id: "molino-manual",
    name: "Molino manual",
    description: "Molino de muelas cónicas con molienda ajustable.",
    price: 280,
    image: "assets/productos/molino.svg"
  },
  {
    id: "sandwich-pollo-pesto",
    name: "Sándwich de pollo al pesto",
    description: "Pan ciabatta, pollo a la plancha, pesto, tomate y mozzarella.",
    price: 45,
    image: "assets/productos/sandwich.svg",
    badge: "Nuevo"
  },
  {
    id: "sandwich-jamon-queso",
    name: "Sándwich de jamón y queso",
    description: "Pan de masa madre tostado con jamón de pavo y queso suizo.",
    price: 38,
    image: "assets/productos/sandwich.svg"
  }
];
