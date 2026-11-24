/*
 * Arranque de la página: ordena las secciones según window.LAYOUT (data/layout.js)
 * y monta el carrusel.
 */
(function () {
  function applyLayout() {
    var main = document.getElementById("secciones");
    var order = Array.isArray(window.LAYOUT) ? window.LAYOUT : [];
    if (!main || order.length === 0) return;

    var sections = {};
    Array.prototype.forEach.call(main.querySelectorAll("[data-section]"), function (section) {
      sections[section.getAttribute("data-section")] = section;
      section.hidden = true;
    });

    order.forEach(function (name) {
      var section = sections[name];
      if (section) {
        section.hidden = false;
        main.appendChild(section);
      } else {
        console.warn("data/layout.js: la sección '" + name + "' no existe en index.html");
      }
    });
  }

  document.addEventListener("DOMContentLoaded", function () {
    applyLayout();
    if (typeof window.initCarousel === "function") window.initCarousel();
  });
})();
