/* Điều khiển màn hình Credits */
(function () {
  "use strict";

  function screen() {
    return document.getElementById("credits_screen");
  }

  window.showCredits = function () {
    var s = screen();
    if (!s) return;
    s.classList.add("show");
  };

  window.hideCredits = function () {
    var s = screen();
    if (!s) return;
    s.classList.remove("show");
  };

  function ensureClose() {
    var s = screen();
    if (!s || document.getElementById("credits_close")) return;
    var b = document.createElement("div");
    b.id = "credits_close";
    b.textContent = "✕ Đóng";
    b.addEventListener("click", window.hideCredits);
    s.appendChild(b);
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", ensureClose);
  } else {
    ensureClose();
  }

  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape") window.hideCredits();
    if (e.key === "F9") { e.preventDefault(); window.showCredits(); }
  }, true);
})();
