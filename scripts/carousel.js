/*
 * Carrusel de productos sin librerías. Lee window.PRODUCTS (data/products.js).
 */
(function () {
  function formatPrice(value) {
    return "Q" + Number(value).toFixed(2);
  }

  function createCard(product) {
    var card = document.createElement("article");
    card.className = "product-card";

    var img = document.createElement("img");
    img.src = product.image;
    img.alt = product.name;
    img.loading = "lazy";
    card.appendChild(img);

    var body = document.createElement("div");
    body.className = "product-body";

    if (product.badge) {
      var badge = document.createElement("span");
      badge.className = "product-badge";
      badge.textContent = product.badge;
      body.appendChild(badge);
    }

    var title = document.createElement("h3");
    title.textContent = product.name;
    body.appendChild(title);

    var desc = document.createElement("p");
    desc.textContent = product.description;
    body.appendChild(desc);

    var price = document.createElement("span");
    price.className = "product-price";
    price.textContent = formatPrice(product.price);
    body.appendChild(price);

    card.appendChild(body);
    return card;
  }

  window.initCarousel = function () {
    var track = document.getElementById("carousel-track");
    var dots = document.getElementById("carousel-dots");
    if (!track || !Array.isArray(window.PRODUCTS)) return;

    window.PRODUCTS.forEach(function (product, index) {
      track.appendChild(createCard(product));

      var dot = document.createElement("button");
      dot.type = "button";
      dot.setAttribute("aria-label", "Ir a " + product.name);
      dot.addEventListener("click", function () {
        track.children[index].scrollIntoView({ behavior: "smooth", block: "nearest", inline: "start" });
      });
      dots.appendChild(dot);
    });

    function cardWidth() {
      var first = track.children[0];
      return first ? first.getBoundingClientRect().width + 16 : 280;
    }

    function updateDots() {
      var current = Math.round(track.scrollLeft / cardWidth());
      Array.prototype.forEach.call(dots.children, function (dot, i) {
        dot.setAttribute("aria-current", i === current ? "true" : "false");
      });
    }

    document.querySelector(".carousel-btn.prev").addEventListener("click", function () {
      track.scrollBy({ left: -cardWidth(), behavior: "smooth" });
    });
    document.querySelector(".carousel-btn.next").addEventListener("click", function () {
      track.scrollBy({ left: cardWidth(), behavior: "smooth" });
    });
    track.addEventListener("scroll", updateDots, { passive: true });
    updateDots();
  };
})();
