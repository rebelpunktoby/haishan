// now.js — 此刻: the four rooms on the real clock of one place, and one breath for everyone.
// The hour and season come from the Engine's own sky.js; the sound is the Engine itself (engine_v3.js),
// given that place's moment. Nothing is stored except the language choice.
import { sunLongitude, sunTimes, solarHours, jieqiIndexOf } from "../circadian/sky.js?v=2";
import { ICHING, SEASON_OCT } from "../circadian/engine_v3.js?v=8";

const SHICHEN = [["子", "Zi"], ["丑", "Chou"], ["寅", "Yin"], ["卯", "Mao"], ["辰", "Chen"], ["巳", "Si"],
                 ["午", "Wu"], ["未", "Wei"], ["申", "Shen"], ["酉", "You"], ["戌", "Xu"], ["亥", "Hai"]];
const JIEQI = [["立春", "Beginning of Spring"], ["雨水", "Rain Water"], ["驚蟄", "Awakening of Insects"], ["春分", "Spring Equinox"],
               ["清明", "Clear and Bright"], ["穀雨", "Grain Rain"], ["立夏", "Beginning of Summer"], ["小滿", "Grain Buds"],
               ["芒種", "Grain in Ear"], ["夏至", "Summer Solstice"], ["小暑", "Minor Heat"], ["大暑", "Major Heat"],
               ["立秋", "Beginning of Autumn"], ["處暑", "End of Heat"], ["白露", "White Dew"], ["秋分", "Autumn Equinox"],
               ["寒露", "Cold Dew"], ["霜降", "Frost's Descent"], ["立冬", "Beginning of Winter"], ["小雪", "Minor Snow"],
               ["大雪", "Major Snow"], ["冬至", "Winter Solstice"], ["小寒", "Minor Cold"], ["大寒", "Major Cold"]];
// how wet each 節氣 is drawn over the hall, 立春 first (a drawing's weather, not a forecast); 小雪 to 大寒 fall as snow
const WET = [.3, .7, .5, .55, .6, .85, .5, .6, .9, .7, .6, .8, .4, .35, .4, .3, .3, .25, .2, .3, .45, .3, .35, .4];
// the same 25 places, names and coordinates as the Engine's time-travel page (circadian/travel/travel.js)
const CITIES = [
  [19.43, -99.13, "Mexico City", "墨西哥城", "America/Mexico_City"], [23.13, 113.26, "Guangzhou", "廣州", "Asia/Shanghai"],
  [40.71, -74.01, "New York", "紐約", "America/New_York"], [34.05, -118.24, "Los Angeles", "洛杉磯", "America/Los_Angeles"],
  [49.28, -123.12, "Vancouver", "溫哥華", "America/Vancouver"], [41.88, -87.63, "Chicago", "芝加哥", "America/Chicago"],
  [43.65, -79.38, "Toronto", "多倫多", "America/Toronto"], [-23.55, -46.63, "São Paulo", "聖保羅", "America/Sao_Paulo"],
  [51.51, -0.13, "London", "倫敦", "Europe/London"], [48.86, 2.35, "Paris", "巴黎", "Europe/Paris"],
  [52.52, 13.41, "Berlin", "柏林", "Europe/Berlin"], [40.42, -3.70, "Madrid", "馬德里", "Europe/Madrid"],
  [69.65, 18.96, "Tromsø", "特羅姆瑟", "Europe/Oslo"], [64.15, -21.94, "Reykjavík", "雷克雅維克", "Atlantic/Reykjavik"],
  [31.23, 121.47, "Shanghai", "上海", "Asia/Shanghai"], [39.90, 116.40, "Beijing", "北京", "Asia/Shanghai"],
  [22.32, 114.17, "Hong Kong", "香港", "Asia/Hong_Kong"], [25.03, 121.57, "Taipei", "台北", "Asia/Taipei"],
  [35.68, 139.69, "Tokyo", "東京", "Asia/Tokyo"], [37.57, 126.98, "Seoul", "首爾", "Asia/Seoul"],
  [1.35, 103.82, "Singapore", "新加坡", "Asia/Singapore"], [13.76, 100.50, "Bangkok", "曼谷", "Asia/Bangkok"],
  [28.61, 77.21, "Delhi", "德里", "Asia/Kolkata"], [25.20, 55.27, "Dubai", "杜拜", "Asia/Dubai"],
  [-26.20, 28.05, "Johannesburg", "約翰尼斯堡", "Africa/Johannesburg"], [-33.87, 151.21, "Sydney", "雪梨", "Australia/Sydney"],
  [-36.85, 174.76, "Auckland", "奧克蘭", "Pacific/Auckland"],
  // beyond the travel page: one city for each other common time zone, so fewer visitors land on "by your clock"
  [38.72, -9.14, "Lisbon", "里斯本", "Europe/Lisbon"], [41.90, 12.50, "Rome", "羅馬", "Europe/Rome"], [52.37, 4.90, "Amsterdam", "阿姆斯特丹", "Europe/Amsterdam"],
  [41.01, 28.98, "Istanbul", "伊斯坦堡", "Europe/Istanbul"], [55.76, 37.62, "Moscow", "莫斯科", "Europe/Moscow"], [30.04, 31.24, "Cairo", "開羅", "Africa/Cairo"],
  [6.52, 3.38, "Lagos", "拉各斯", "Africa/Lagos"], [-1.29, 36.82, "Nairobi", "奈洛比", "Africa/Nairobi"], [19.08, 72.88, "Mumbai", "孟買", "Asia/Kolkata"],
  [-6.21, 106.85, "Jakarta", "雅加達", "Asia/Jakarta"], [14.60, 120.98, "Manila", "馬尼拉", "Asia/Manila"], [10.82, 106.63, "Ho Chi Minh City", "胡志明市", "Asia/Ho_Chi_Minh"],
  [22.20, 113.54, "Macau", "澳門", "Asia/Macau"], [4.71, -74.07, "Bogotá", "波哥大", "America/Bogota"], [-12.05, -77.04, "Lima", "利馬", "America/Lima"],
  [-34.60, -58.38, "Buenos Aires", "布宜諾斯艾利斯", "America/Argentina/Buenos_Aires"], [39.74, -104.99, "Denver", "丹佛", "America/Denver"],
  [33.45, -112.07, "Phoenix", "鳳凰城", "America/Phoenix"], [21.31, -157.86, "Honolulu", "檀香山", "Pacific/Honolulu"], [20.97, -89.62, "Mérida", "梅里達", "America/Merida"],
  [20.67, -103.35, "Guadalajara", "瓜達拉哈拉", "America/Guadalajara"], [25.69, -100.32, "Monterrey", "蒙特雷", "America/Monterrey"], [21.16, -86.85, "Cancún", "坎昆", "America/Cancun"]
].map(([lat, lon, en, zh, tz]) => ({ id: en.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^a-z]+/g, "-"), lat, lon, en, zh, tz }));
// the world line marks only a spread of these, so no two dots sit on each other; the chosen place is always drawn
const ANCHORS = ["los-angeles", "mexico-city", "new-york", "sao-paulo", "london", "dubai", "delhi", "guangzhou", "tokyo", "auckland"];

const $ = id => document.getElementById(id), root = document.documentElement, q = new URLSearchParams(location.search);
const nowDate = () => q.get("t") ? new Date(q.get("t")) : new Date();
const hm = h => { const m = Math.round(h * 60) % 1440; return String(Math.floor(m / 60)).padStart(2, "0") + ":" + String(m % 60).padStart(2, "0"); };
let lang = "en"; try { lang = localStorage.getItem("lang") === "zh" ? "zh" : "en"; } catch (_) {}

// ---------- where ----------
const fold = t => t.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/\s+/g, " ").trim();
function fromUrl() {
  const c = CITIES.find(x => x.id === q.get("city")); if (c) return c;
  const lat = parseFloat(q.get("lat")), lon = parseFloat(q.get("lon"));
  if (isFinite(lat) && isFinite(lon) && Math.abs(lat) <= 90 && Math.abs(lon) <= 180) { const n = (q.get("name") || "").slice(0, 60); return { lat, lon, en: n || `${lat.toFixed(2)}, ${lon.toFixed(2)}`, zh: n || `${lat.toFixed(2)}, ${lon.toFixed(2)}`, typed: true }; }
  return null;
}
function firstPlace() {
  const u = fromUrl(); if (u) return u;
  let tz = ""; try { tz = Intl.DateTimeFormat().resolvedOptions().timeZone; } catch (_) {}
  const ALIAS = { "Asia/Calcutta": "Asia/Kolkata", "Asia/Saigon": "Asia/Ho_Chi_Minh", "America/Buenos_Aires": "America/Argentina/Buenos_Aires", "Europe/Kiev": "Europe/Moscow" };
  tz = ALIAS[tz] || tz;
  const c = CITIES.find(x => x.tz === tz); if (c) return c;
  const lon = -new Date().getTimezoneOffset() / 4;                       // the Engine's fallback: within about half an hour of the true sun
  return { lat: 25, lon, en: "by your clock", zh: "依你的時鐘", byClock: true };
}
let place = firstPlace();

// ---------- the moment at a place ----------
function momentAt(p, now = nowDate()) {
  const lam = sunLongitude(now), jieqi = jieqiIndexOf(lam), solH = solarHours(now, p.lon), times = sunTimes(now, p.lat, p.lon, { placeDay: true });
  const riseH = times.rise ? solarHours(times.rise, p.lon) : null, setH = times.set ? solarHours(times.set, p.lon) : null;
  const h = Math.floor(solH), hour = h === 23 ? 0 : Math.floor((h + 1) / 2) * 2, sc = Math.floor(((solH + 1) % 24) / 2);
  const month = jieqi < 6 ? 4 : jieqi < 12 ? 7 : jieqi < 18 ? 10 : 1;
  return { hourF: solH, riseH, setH, hour, month, jieqi, sc, polar: times.polar };
}

// ---------- the light of the page: three lights through the day (sunrise at 6, sunset at 18 on this clock) ----------
const DAY = [[0, "#4B4590", "#1F6F78", "#5A4A8A", .8], [4.5, "#4A5AA8", "#2A7F8C", "#7A5E9A", .84], [6, "#8A78C0", "#5FB5B0", "#F0A090", 1], [9, "#7E9AD8", "#5CC8B8", "#E8B4A8", 1],
             [12, "#9AB0E0", "#7AD4C4", "#F0D0B0", 1.04], [15, "#8E8AD0", "#4FB8A8", "#E8A888", 1], [18, "#7C6BB3", "#3FA89C", "#CE7E8E", 1], [20, "#6A5AA8", "#2F8F8C", "#A8688E", .92],
             [22, "#54489A", "#257A80", "#6E548C", .84], [24, "#4B4590", "#1F6F78", "#5A4A8A", .8]];
const hex = h => [1, 3, 5].map(i => parseInt(h.slice(i, i + 2), 16));
function skyClock(h, rise, set) {
  if (rise == null || set == null || set - rise < 1) return h;
  if (h >= rise && h <= set) return 6 + 12 * (h - rise) / (set - rise);
  const night = 24 - (set - rise), since = h > set ? h - set : h + 24 - set;
  return (18 + 12 * since / night) % 24;
}
function tint(m) {
  const s = skyClock(m.hourF, m.riseH, m.setH); let i = 0; while (i < DAY.length - 2 && s >= DAY[i + 1][0]) i++;
  const a = DAY[i], b = DAY[i + 1], t = (s - a[0]) / (b[0] - a[0]);
  for (let k = 1; k <= 3; k++) { const ca = hex(a[k]), cb = hex(b[k]); root.style.setProperty("--sk" + k, `rgb(${ca.map((v, j) => Math.round(v + (cb[j] - v) * t)).join(" ")})`); }
  root.style.setProperty("--skg", (a[4] + (b[4] - a[4]) * t).toFixed(2));
}

// ---------- the world line ----------
const NS = "http://www.w3.org/2000/svg", el = (n, a = {}, txt) => { const e = document.createElementNS(NS, n); for (const k in a) e.setAttribute(k, a[k]); if (txt != null) e.textContent = txt; return e; };
SHICHEN.forEach(([zh], k) => {
  const x = k === 0 ? 8 : (2 * k) / 24 * 1000;
  $("hours").append(el("line", { x1: (2 * k) / 24 * 1000, x2: (2 * k) / 24 * 1000, y1: 46, y2: 52, stroke: "#6A6885", "stroke-width": 1 }), el("text", { x, y: 68, "text-anchor": k === 0 ? "start" : "middle", class: "zhx" }, zh));
});
const LINE = ANCHORS.map(id => CITIES.find(c => c.id === id));
function dot(c) {
  const g = el("g", { class: "c", tabindex: 0, role: "button" }); g.append(el("circle", { class: "hit", cy: 41.5 }), el("circle", { r: 3, cy: 41.5 }), el("text", { y: 26, "text-anchor": "middle" }));
  g.addEventListener("click", () => choose(g._c)); g.addEventListener("keydown", e => { if (e.key === "Enter" || e.key === " ") { e.preventDefault(); choose(g._c); } });
  $("dots").append(g); return g;
}
const dots = LINE.map(dot), selDot = dot(null);

// ---------- draw ----------
let placeChanged = false;
function draw() {
  const now = nowDate(), m = momentAt(place, now), sc = SHICHEN[m.sc], jq = JIEQI[m.jieqi], zh = lang === "zh";
  document.body.classList.toggle("lang-zh", zh); root.lang = zh ? "zh-Hant" : "en"; $("lang").textContent = zh ? "EN" : "中";
  $("placeEn").textContent = place.en; $("placeZh").textContent = place.zh;
  $("big").innerHTML = `${sc[0]}時<span class="d">·</span>${jq[0]}`;
  const span = `${String((2 * m.sc + 23) % 24).padStart(2, "0")}–${String((2 * m.sc + 1) % 24).padStart(2, "0")}`;
  $("glossEn").textContent = `The ${sc[1]} hour, ${span} by the sun · ${jq[1]}`; $("glossZh").textContent = `${sc[0]}時，太陽時 ${span} · ${jq[0]}`;
  const sun = m.riseH == null ? (zh ? (m.polar === "day" ? "永晝" : "永夜") : (m.polar === "day" ? "the sun does not set" : "the sun does not rise"))
    : (zh ? `日出 <b>${hm(m.riseH)}</b> · 日落 <b>${hm(m.setH)}</b>` : `sun up <b>${hm(m.riseH)}</b> · down <b>${hm(m.setH)}</b>`);
  $("facts").innerHTML = (zh ? `太陽時 <b>${hm(m.hourF)}</b><br>` : `<b>${hm(m.hourF)}</b> by the sun<br>`) + sun;
  tint(m);
  // rooms
  const r = (m.hourF - 12) * Math.PI / 12; $("shadow").setAttribute("x2", (60 + 33 * Math.sin(r)).toFixed(1)); $("shadow").setAttribute("y2", (94 + 12.5 * Math.cos(r)).toFixed(1));
  document.querySelectorAll(".tk").forEach(t => t.classList.toggle("now", +t.dataset.i === m.sc));
  const hz = Math.round((ICHING[m.hour] ?? ICHING[0])[0] * (SEASON_OCT[m.month] ?? 1));
  $("rEng").innerHTML = zh ? `<b>${sc[0]}時</b>。載波落在 ${hz} Hz，晷影指向此刻。` : `The <b>${sc[1]}</b> hour. The carrier sits at ${hz} Hz; the shadow points at now.`;
  const w = WET[m.jieqi], snow = m.jieqi >= 19, site = $("siteRm"); site.classList.toggle("snow", snow);
  site.style.setProperty("--rain-o", (0.22 + 0.6 * w).toFixed(2)); site.style.setProperty("--rain-t", (snow ? 16 : 8.8 - 5.2 * w).toFixed(1) + "s"); site.style.setProperty("--rain-dx", (snow ? 10 : -4 - 14 * w).toFixed(0) + "px");
  const wx = snow ? ["slow snow", "緩雪"] : w > .65 ? ["heavy, leaning rain", "斜而密的雨"] : w > .4 ? ["steady rain", "綿雨"] : ["thin rain", "疏雨"];
  $("rSite").innerHTML = zh ? `<b>${jq[0]}</b>。簷上是${wx[1]}。` : `<b>${jq[1]}</b>. ${wx[0][0].toUpperCase() + wx[0].slice(1)} over the eave.`;
  $("rBody").innerHTML = zh ? `太陽時 <b>${hm(m.hourF)}</b> 的房間。每四次呼吸，橫越一回。` : `The room at <b>${hm(m.hourF)}</b> by the sun. One crossing every four breaths.`;
  // world
  const put = (g, c, sel) => {
    g._c = c; const x = solarHours(now, c.lon) / 24 * 1000; g.classList.toggle("sel", sel); g.setAttribute("transform", `translate(${x.toFixed(1)} 0)`);
    g.setAttribute("aria-label", zh ? c.zh : c.en); const t = g.querySelector("text"); t.textContent = zh ? c.zh : c.en; t.setAttribute("text-anchor", x < 70 ? "start" : x > 930 ? "end" : "middle");
    if (zh) t.setAttribute("class", "zhx"); else t.removeAttribute("class");
  };
  LINE.forEach((c, i) => { put(dots[i], c, false); dots[i].style.display = c === place ? "none" : ""; });
  put(selDot, place, true); $("dots").append(selDot);
  $("placeIn").placeholder = zh ? "輸入城市，或 緯度, 經度" : "Enter a city, or lat, lon";
  $("placeList").innerHTML = CITIES.map(c => `<option value="${zh ? c.zh : c.en}"></option>`).join("");
  $("world").setAttribute("aria-label", zh ? "各地在太陽一日中的位置" : "Where each place sits on the sun's day right now");
  $("listenT").textContent = playing ? (zh ? "停止" : "Stop") : (zh ? `聆聽${place.zh}的此刻` : `Listen to ${place.en} now`);
  if (playing) status(zh ? `聲境正在演奏${place.zh}的${sc[0]}時` : `The Engine is playing the ${sc[1]} hour in ${place.en}`);
  if (engine) engine.setMoment({ hourF: m.hourF, riseH: m.riseH ?? 6, setH: m.setH ?? 18, month: m.month, hour: m.hour, jieqi: m.jieqi }, placeChanged);
  placeChanged = false;
}
function choose(c, note = "") {
  if (!c) return; $("whereNote").textContent = note;
  if (c === place) return; place = c; placeChanged = true;
  try { history.replaceState(null, "", c.id ? "?city=" + c.id : c.mine ? location.pathname : `?lat=${c.lat.toFixed(2)}&lon=${c.lon.toFixed(2)}&name=${encodeURIComponent(c.en)}`); } catch (_) {}
  draw();
}
// ---------- enter a place: the Engine's cities first, then "lat, lon", then a place-name lookup (the typed name is all that is sent) ----------
async function enter(text) {
  const zh = lang === "zh", t = fold(text); if (!t) return;
  const hit = CITIES.find(c => fold(c.en) === t || c.zh === text.trim()) || CITIES.find(c => fold(c.en).startsWith(t) || c.zh.startsWith(text.trim()));
  if (hit) { choose(hit); $("placeIn").value = ""; return; }
  const ll = text.match(/^\s*(-?\d+(?:\.\d+)?)\s*[, ]\s*(-?\d+(?:\.\d+)?)\s*$/);
  if (ll) { const lat = +ll[1], lon = +ll[2];
    if (Math.abs(lat) <= 90 && Math.abs(lon) <= 180) { choose({ lat, lon, en: `${lat.toFixed(2)}, ${lon.toFixed(2)}`, zh: `${lat.toFixed(2)}, ${lon.toFixed(2)}`, typed: true }); $("placeIn").value = ""; return; } }
  $("whereNote").textContent = zh ? "尋找中…" : "looking…";
  try {
    const r = await fetch(`https://geocoding-api.open-meteo.com/v1/search?count=1&language=${/[\u3400-\u9fff]/.test(text) ? "zh" : "en"}&name=${encodeURIComponent(text.trim().slice(0, 60))}`);
    const j = await r.json(), g = j.results && j.results[0];
    if (!g) { $("whereNote").textContent = zh ? "找不到這個地方。試試城市名，或 緯度, 經度。" : "No place by that name. Try a city, or lat, lon."; return; }
    const name = [g.name, g.country_code].filter(Boolean).join(", ");
    choose({ lat: g.latitude, lon: g.longitude, en: name, zh: /[\u3400-\u9fff]/.test(text) ? text.trim() : name, typed: true }); $("placeIn").value = "";
  } catch (_) { $("whereNote").textContent = zh ? "現在無法查找地名。可輸入 緯度, 經度。" : "Can't look up names right now. Lat, lon works."; }
}
$("where").addEventListener("submit", e => { e.preventDefault(); enter($("placeIn").value); });
$("placeIn").addEventListener("change", () => { const v = $("placeIn").value; if (CITIES.some(c => c.en === v || c.zh === v)) enter(v); });
$("here").addEventListener("click", () => {
  const zh = lang === "zh"; if (!navigator.geolocation) { $("whereNote").textContent = zh ? "這個瀏覽器無法提供位置。" : "This browser can't give a location."; return; }
  $("whereNote").textContent = zh ? "詢問位置中…（不會儲存）" : "asking for your location… (never stored)";
  navigator.geolocation.getCurrentPosition(
    p => choose({ lat: +p.coords.latitude.toFixed(2), lon: +p.coords.longitude.toFixed(2), en: "where you are", zh: "你所在之處", mine: true }, ""),
    () => { $("whereNote").textContent = zh ? "沒有取得位置。可以輸入城市。" : "No location given. You can enter a city."; },
    { maximumAge: 600000, timeout: 12000, enableHighAccuracy: false });
});
function status(t) { $("status").textContent = t; }
$("lang").addEventListener("click", () => { lang = lang === "zh" ? "en" : "zh"; try { localStorage.setItem("lang", lang); } catch (_) {} draw(); });

// ---------- the shared breath: six a minute, counted from the world's clock (in 4 s, out 6 s) ----------
const PERIOD = 10000, IN = 4000, ease = x => 0.5 - 0.5 * Math.cos(Math.PI * x);
const still = matchMedia("(prefers-reduced-motion: reduce)").matches, path = $("np"), len = path.getTotalLength();
let lastSec = -1, raf = 0;
function breathe() {
  const ms = Date.now(), t = ms % PERIOD, inhale = t < IN, b = inhale ? ease(t / IN) : 1 - ease((t - IN) / (PERIOD - IN));
  if (!still) {
    root.style.setProperty("--b", b.toFixed(3));
    $("bHead").setAttribute("cx", (20 + 80 * t / PERIOD).toFixed(1));
    const u = (ms % (4 * PERIOD)) / (4 * PERIOD), k = ease(u < .5 ? u * 2 : 2 - u * 2), pt = path.getPointAtLength(len * k);
    for (const id of ["walker", "walker2"]) { $(id).setAttribute("cx", pt.x.toFixed(1)); $(id).setAttribute("cy", pt.y.toFixed(1)); }
  }
  const left = Math.ceil(((inhale ? IN : PERIOD) - t) / 1000);
  if (left !== lastSec) { lastSec = left; const zh = lang === "zh";
    $("rBreath").innerHTML = zh ? `在這裡的每個人：<b>${inhale ? "吸" : "呼"}</b> · ${left}` : `Everyone here: <b>${inhale ? "in" : "out"}</b> · ${left}`; }
  raf = requestAnimationFrame(breathe);
}
{ const pt = path.getPointAtLength(0); for (const id of ["walker", "walker2"]) { $(id).setAttribute("cx", pt.x); $(id).setAttribute("cy", pt.y); } }

// ---------- sound: the Engine itself, given this place's moment ----------
let ctx = null, engine = null, master = null, playing = false;
async function start() {
  const zh = lang === "zh"; status(zh ? "喚醒中…" : "waking…");
  try {
    if (!ctx) {
      const AC = window.AudioContext || window.webkitAudioContext; ctx = new AC({ latencyHint: "playback" });
      try { const b = ctx.createBuffer(1, 1, 22050), s = ctx.createBufferSource(); s.buffer = b; s.connect(ctx.destination); s.start(0); } catch (_) {}
      if (ctx.state !== "running") await ctx.resume();
      const { OceanMountainV3 } = await import("../circadian/engine_v3.js?v=8");
      engine = new OceanMountainV3(ctx); master = ctx.createGain(); master.gain.value = 0; engine.output.connect(master); master.connect(ctx.destination);
    } else if (ctx.state !== "running") await ctx.resume();
    playing = true; placeChanged = true; draw(); engine.start();
    master.gain.cancelScheduledValues(ctx.currentTime); master.gain.setTargetAtTime(1, ctx.currentTime, 0.9);
    $("listen").classList.add("on");
  } catch (e) { playing = false; status(zh ? "這個瀏覽器無法發聲。" : "This browser could not start the sound."); }
}
function stop() {
  playing = false; $("listen").classList.remove("on"); status("");
  master.gain.cancelScheduledValues(ctx.currentTime); master.gain.setTargetAtTime(0, ctx.currentTime, 0.4);
  setTimeout(() => { if (!playing) { engine.stop(); ctx.suspend(); } }, 2200); draw();
}
$("listen").addEventListener("click", () => playing ? stop() : start());
document.addEventListener("visibilitychange", () => {
  if (document.hidden) cancelAnimationFrame(raf); else { cancelAnimationFrame(raf); draw(); breathe(); if (playing && ctx.state !== "running") ctx.resume(); }
});

draw(); breathe(); setInterval(() => { if (!document.hidden) draw(); }, 30000);
