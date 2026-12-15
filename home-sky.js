// home-sky.js — the home page's light follows the real sky.
// Reads true solar time and the sun's longitude from the Engine's sky.js (the same math the Engine uses),
// then tints the hero's light by the 時辰 and leans it by the 節氣. A reading, not a claim.
// Preview any moment with ?sky=<solar hour 0–24> and ?term=<0–23, 立春 = 0>.
import { sunLongitude, sunTimes, solarHours, jieqiIndexOf, DEFAULT_PLACE } from "./circadian/sky.js?v=1";

const SHICHEN = [["子", "Zi"], ["丑", "Chou"], ["寅", "Yin"], ["卯", "Mao"], ["辰", "Chen"], ["巳", "Si"],
                 ["午", "Wu"], ["未", "Wei"], ["申", "Shen"], ["酉", "You"], ["戌", "Xu"], ["亥", "Hai"]];
const JIEQI = [["立春", "Beginning of Spring"], ["雨水", "Rain Water"], ["驚蟄", "Awakening of Insects"], ["春分", "Spring Equinox"],
               ["清明", "Clear and Bright"], ["穀雨", "Grain Rain"], ["立夏", "Beginning of Summer"], ["小滿", "Grain Buds"],
               ["芒種", "Grain in Ear"], ["夏至", "Summer Solstice"], ["小暑", "Minor Heat"], ["大暑", "Major Heat"],
               ["立秋", "Beginning of Autumn"], ["處暑", "End of Heat"], ["白露", "White Dew"], ["秋分", "Autumn Equinox"],
               ["寒露", "Cold Dew"], ["霜降", "Frost's Descent"], ["立冬", "Beginning of Winter"], ["小雪", "Minor Snow"],
               ["大雪", "Major Snow"], ["冬至", "Winter Solstice"], ["小寒", "Minor Cold"], ["大寒", "Major Cold"]];

// The light through one day, on a sky clock where sunrise is always 6 and sunset always 18.
// Five lights (the hero's five orbs) and an overall gain. 18 is the page's original palette: the site was born at dusk.
// how wet each 節氣 is drawn, 立春 first (a drawing's weather, not a forecast); 小雪 to 大寒 fall as snow
const WET = [.3, .7, .5, .55, .6, .85, .5, .6, .9, .7, .6, .8, .4, .35, .4, .3, .3, .25, .2, .3, .45, .3, .35, .4];
const DAY = [
  [0,    ["#4B4590", "#1F6F78", "#5A4A8A", "#2E3A8C", "#3A4E8C"], 0.80],   // 子  the hinge of the night
  [4.5,  ["#4A5AA8", "#2A7F8C", "#7A5E9A", "#3A4AA0", "#6C6FB5"], 0.84],   // 寅  first breath before light
  [6,    ["#8A78C0", "#5FB5B0", "#F0A090", "#6A7AD0", "#F2C27E"], 1.00],   // 卯  the clearing
  [9,    ["#7E9AD8", "#5CC8B8", "#E8B4A8", "#6E8EDC", "#F0DC9A"], 1.00],   // 巳  steady light
  [12,   ["#9AB0E0", "#7AD4C4", "#F0D0B0", "#88A4E4", "#F6E8B0"], 1.04],   // 午  the still point
  [15,   ["#8E8AD0", "#4FB8A8", "#E8A888", "#6C7CD0", "#EFC078"], 1.00],   // 申  second clarity
  [18,   ["#7C6BB3", "#3FA89C", "#CE7E8E", "#5664C6", "#E2AC6E"], 1.00],   // 酉  the descent (original)
  [20,   ["#6A5AA8", "#2F8F8C", "#A8688E", "#4452B0", "#B8865E"], 0.92],   // 戌  guarded dusk
  [22,   ["#54489A", "#257A80", "#6E548C", "#36429A", "#6A5A8C"], 0.84],   // 亥  the deep
  [24,   ["#4B4590", "#1F6F78", "#5A4A8A", "#2E3A8C", "#3A4E8C"], 0.80]
];
// The year leans the light: by the sun's longitude (春分 0°, 夏至 90°, 秋分 180°, 冬至 270°).
const YEAR = [["#8FD8A8", 1.00], ["#F0B070", 1.04], ["#D89A5A", 0.98], ["#7FA6D8", 0.94]];
const LEAN = 0.11;

const hex = h => [1, 3, 5].map(i => parseInt(h.slice(i, i + 2), 16));
const mix = (a, b, t) => a.map((v, i) => v + (b[i] - v) * t);
const css = c => `rgb(${c.map(v => Math.round(v)).join(" ")})`;

function place() {
  const jan = new Date(new Date().getFullYear(), 0, 1).getTimezoneOffset(), jul = new Date(new Date().getFullYear(), 6, 1).getTimezoneOffset();
  return { lat: DEFAULT_PLACE.lat, lon: -Math.max(jan, jul) / 4 };            // standard-time meridian: within about half an hour of the true sun
}
// true solar hour → sky clock (sunrise 6, sunset 18), so dawn and dusk land on the real sun
function skyClock(h, rise, set) {
  if (rise == null || set == null || set - rise < 1) return h;
  if (h >= rise && h <= set) return 6 + 12 * (h - rise) / (set - rise);
  const night = 24 - (set - rise), since = h > set ? h - set : h + 24 - set;
  return (18 + 12 * since / night) % 24;
}
function lightAt(s, lambda) {
  let i = 0; while (i < DAY.length - 2 && s >= DAY[i + 1][0]) i++;
  const [t0, c0, g0] = DAY[i], [t1, c1, g1] = DAY[i + 1], t = (s - t0) / (t1 - t0);
  const q = lambda / 90, a = Math.floor(q) % 4, f = q - Math.floor(q), ya = YEAR[a], yb = YEAR[(a + 1) % 4];
  const lean = mix(hex(ya[0]), hex(yb[0]), f), yg = ya[1] + (yb[1] - ya[1]) * f;
  return { cols: c0.map((c, k) => mix(mix(hex(c), hex(c1[k]), t), lean, LEAN)), gain: (g0 + (g1 - g0) * t) * yg };
}

const q = new URLSearchParams(location.search);
function read(now = new Date()) {
  const p = place(), times = sunTimes(now, p.lat, p.lon);
  let h = solarHours(now, p.lon), lambda = sunLongitude(now);
  const rise = times.rise ? solarHours(times.rise, p.lon) : null, set = times.set ? solarHours(times.set, p.lon) : null;
  if (q.has("sky")) h = ((parseFloat(q.get("sky")) % 24) + 24) % 24;
  if (q.has("term")) lambda = (315 + 15 * (parseInt(q.get("term"), 10) || 0) + 7) % 360;
  const i = Math.floor(((h + 1) % 24) / 2), from = (2 * i + 23) % 24;
  return { h, lambda, s: skyClock(h, rise, set), sc: SHICHEN[i], span: `${from}–${(from + 2) % 24}`, term: JIEQI[jieqiIndexOf(lambda)] };
}

const root = document.documentElement, line = document.getElementById("skyline");
function paint() {
  const m = read(), L = lightAt(m.s, m.lambda);
  L.cols.forEach((c, k) => root.style.setProperty(`--sk${k + 1}`, css(c)));
  root.style.setProperty("--skg", L.gain.toFixed(3));
  if (line) {
    line.querySelector(".sk-zh").textContent = `${m.sc[0]}時 · ${m.term[0]}`;
    line.querySelector(".sk-en").textContent = `${m.span} by the sun · ${m.term[1]}`;
    line.setAttribute("aria-label", `Now, by the sun: the hour of ${m.sc[1]} (${m.sc[0]}時), ${m.term[1]} (${m.term[0]}). Hear this hour in the Engine.`);
    line.hidden = false;
  }
  // the rooms read the same clock: hour angle (子 at the top), and the season's weather over the eave
  const omt = document.getElementById("omt");
  if (omt) {
    const ti = jieqiIndexOf(m.lambda), w = WET[ti], snow = ti >= 19 && ti <= 23;
    const sh = omt.querySelector(".orm-eng .shadow");        // the gnomon's shadow on the dial: noon toward you
    if (sh) { const r = (m.h - 12) * Math.PI / 12; sh.setAttribute("x2", (60 + 33 * Math.sin(r)).toFixed(1)); sh.setAttribute("y2", (94 + 12.5 * Math.cos(r)).toFixed(1)); }
    omt.style.setProperty("--rain-o", (0.22 + 0.6 * w).toFixed(2));
    omt.style.setProperty("--rain-t", (snow ? 16 : 8.8 - 5.2 * w).toFixed(1) + "s");
    omt.style.setProperty("--rain-dx", (snow ? 10 : -4 - 14 * w).toFixed(0) + "px");
    const site = omt.querySelector(".orm-site"); if (site) site.classList.toggle("snow", snow);
  }
  const n = SHICHEN.indexOf(m.sc);
  document.querySelectorAll(".orm .tk").forEach(t => t.classList.toggle("now", +t.dataset.i === n));
}
try { paint(); setInterval(() => { if (!document.hidden) paint(); }, 60000); document.addEventListener("visibilitychange", () => { if (!document.hidden) paint(); }); }
catch (e) { console.warn("sky", e); }
