(function () {
  try {
    var mode = localStorage.getItem("gritstudio-theme");
    var sys = window.matchMedia && window.matchMedia("(prefers-color-scheme: light)").matches;
    if (mode === "light" || (mode === "system" && sys)) document.documentElement.setAttribute("data-theme", "light");
  } catch (e) {}
})();
