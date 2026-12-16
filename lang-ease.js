/* lang-ease.js — switching 中 / EN without the jump.
   The page's own toggle still does the switch; this wraps it: the content fades out (opacity only),
   the language changes, the new fonts arrive, the line you were reading is put back where it was,
   and the content fades in. Works with any button whose id is langToggle, langBtn or lang. */
(function () {
  var SEL = "#langToggle,#langBtn,#lang,[data-lang-toggle]";
  var still = window.matchMedia && matchMedia("(prefers-reduced-motion: reduce)").matches;
  var pass = false, busy = false;
  var OUT = 170, IN = 420;

  var css = document.createElement("style");
  css.textContent =
    ".lx-fade{transition:opacity " + OUT + "ms ease!important;opacity:0!important}" +
    ".lx-back{transition:opacity " + IN + "ms cubic-bezier(.2,.7,.2,1)!important}";
  document.head.appendChild(css);

  // fetch the Chinese faces early, so the first switch does not wait on the network
  var warmed = false;
  function warm() {
    if (warmed || !document.fonts || !document.fonts.load) return; warmed = true;
    var sample = "山海作品演出其他聯絡時辰節氣聲境息殿身表達近於印象形式前衛讓音樂消融邊界";
    ["400 1em 'Noto Serif TC'", "500 1em 'Noto Serif TC'", "300 1em 'Noto Sans TC'", "400 1em 'Noto Sans TC'", "600 1em 'Chiron Sung HK'"]
      .forEach(function (f) { try { document.fonts.load(f, sample); } catch (_) {} });
  }
  document.addEventListener("pointerover", function (e) { if (e.target.closest && e.target.closest(SEL)) warm(); }, true);
  document.addEventListener("focusin", function (e) { if (e.target.closest && e.target.closest(SEL)) warm(); }, true);
  document.addEventListener("touchstart", function (e) { if (e.target.closest && e.target.closest(SEL)) warm(); }, { capture: true, passive: true });
  if ((document.documentElement.lang || "").indexOf("zh") === 0) warmed = true;

  // what fades: the page's top-level blocks, except the one holding the button and anything pinned to the screen
  function layers(btn) {
    return [].slice.call(document.body.children).filter(function (el) {
      if (el.tagName === "SCRIPT" || el.tagName === "STYLE" || el.contains(btn)) return false;
      var cs = getComputedStyle(el);
      return cs.position !== "fixed" && cs.display !== "none";
    });
  }
  // the line being read: first block whose top sits in the upper part of the screen
  function anchor() {
    var c = document.querySelectorAll("h1,h2,h3,p,li,.row,.wt,.orm,.p,article,section");
    for (var i = 0; i < c.length; i++) {
      var r = c[i].getBoundingClientRect();
      if (r.height > 0 && r.top >= 0 && r.top < innerHeight * 0.6) return { el: c[i], top: r.top };
    }
    return null;
  }
  function settle() {
    var t = new Promise(function (r) { setTimeout(r, 900); });
    var f = document.fonts && document.fonts.ready ? document.fonts.ready : Promise.resolve();
    var frames = new Promise(function (r) { requestAnimationFrame(function () { requestAnimationFrame(r); }); });
    return Promise.race([Promise.all([f, frames]), t]);
  }

  document.addEventListener("click", function (e) {
    var btn = e.target.closest && e.target.closest(SEL);
    if (!btn || pass) return;
    e.stopImmediatePropagation(); e.preventDefault();
    if (busy) return; busy = true; warm();
    var a = window.scrollY > 40 ? anchor() : null, ls = layers(btn);
    if (!still) ls.forEach(function (el) { el.classList.remove("lx-back"); el.classList.add("lx-fade"); });
    setTimeout(function () {
      pass = true; try { btn.click(); } finally { pass = false; }
      settle().then(function () {
        if (a && a.el.isConnected) {
          var d = a.el.getBoundingClientRect().top - a.top;
          if (Math.abs(d) > 1) window.scrollTo({ top: window.scrollY + d, behavior: "instant" });
        }
        ls.forEach(function (el) { el.classList.add("lx-back"); el.classList.remove("lx-fade"); });
        setTimeout(function () { ls.forEach(function (el) { el.classList.remove("lx-back"); }); busy = false; }, IN + 40);
      });
    }, still ? 0 : OUT);
  }, true);
})();
