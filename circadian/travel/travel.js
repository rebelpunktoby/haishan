// travel.js — OceanMountain · the travel entry (T1 the moment · T2 the passage there and back · T3 the session and its trace
//   · run B: the Here opening, final-day pacing, that day's weather (off unless asked), the hidden pilot switch)
// A listener chooses a moment: a date, an hour, a place. The sky of that moment is computed again
// (sky.js) and the engine rings it, then flows forward from there in real time.
// The engine does not remember; nothing of its past is recalled or replayed (om.memory stays empty).
// Always 時辰: the moment is carried as true solar time at the place, so no time zone is needed to share it.
import { OceanMountainV3, leanOf, rng, lightToCutoff, SEASON_OCT, defaultWeather } from "../engine_v3.js?v=10";
import { sunLongitude, moonLongitude, moonPhase, sunTimes, solarHours, sunAltitude, dateFromSolar, solarDayOf, jieqiIndexOf } from "../sky.js?v=2";

const $ = id => document.getElementById(id);
const pad = n => String(n).padStart(2, "0");

// ---------- places (never stored; a shared link carries the place by design) ----------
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
  [-36.85, 174.76, "Auckland", "奧克蘭", "Pacific/Auckland"]
].map(c => ({ lat: c[0], lon: c[1], en: c[2], zh: c[3], tz: c[4], kind: "city" }));
const deviceTz = () => { try { return Intl.DateTimeFormat().resolvedOptions().timeZone; } catch (_) { return null; } };
const cityNear = (lat, lon) => CITIES.find(c => Math.abs(c.lat - lat) < 0.06 && Math.abs(c.lon - lon) < 0.06) || null;

// ---------- clock time at a place ⇄ an instant (the browser's own time-zone history; nothing is fetched) ----------
function zonedParts(tz, ms) {
  const f = new Intl.DateTimeFormat("en-US", { timeZone: tz, hourCycle: "h23", year: "numeric", month: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric" });
  const o = {}; for (const p of f.formatToParts(new Date(ms))) if (p.type !== "literal") o[p.type] = +p.value;
  return o;
}
const zoneOffset = (tz, ms) => { const o = zonedParts(tz, ms); return Date.UTC(o.year, o.month - 1, o.day, o.hour, o.minute, o.second) - Math.floor(ms / 1000) * 1000; };
function fromZoned(y, mo, d, h, mi, tz) {
  const wall = Date.UTC(y, mo - 1, d, h, mi); let t = wall - zoneOffset(tz, wall);
  return wall - zoneOffset(tz, t);
}

// ---------- the calendar and the hours (as on the engine page) ----------
const JIEQI = [["立春","Beginning of Spring"],["雨水","Rain Water"],["驚蟄","Awakening of Insects"],["春分","Spring Equinox"],["清明","Clear and Bright"],["穀雨","Grain Rain"],
  ["立夏","Beginning of Summer"],["小滿","Grain Buds"],["芒種","Grain in Ear"],["夏至","Summer Solstice"],["小暑","Minor Heat"],["大暑","Major Heat"],
  ["立秋","Beginning of Autumn"],["處暑","End of Heat"],["白露","White Dew"],["秋分","Autumn Equinox"],["寒露","Cold Dew"],["霜降","Frost's Descent"],
  ["立冬","Beginning of Winter"],["小雪","Minor Snow"],["大雪","Major Snow"],["冬至","Winter Solstice"],["小寒","Minor Cold"],["大寒","Major Cold"]];
const MAJOR = new Set([0, 3, 6, 9, 12, 15, 18, 21]);
const BRANCH = ["子","丑","寅","卯","辰","巳","午","未","申","酉","戌","亥"];
const SHICHEN = [
  ["子","Zi","The hinge of the night. Everything rests; one thing begins.","夜之樞。萬物皆息，一陽始生。"], ["丑","Chou","The root dark. Slow work beneath the ground.","根之暗。地下緩緩運作。"],
  ["寅","Yin","The first breath before light.","天光未至，第一口氣。"], ["卯","Mao","The clearing. Light arrives and loosens.","天將明。光至而鬆。"],
  ["辰","Chen","The intake. The day gathers its material.","納入。一日聚其材。"], ["巳","Si","Steady work. The mind holds a line.","穩作。心持一線。"],
  ["午","Wu","The still point at full light.","正午之靜。光滿而止。"], ["未","Wei","The softened glare. Warmth without edge.","光漸柔。暖而無鋒。"],
  ["申","Shen","A second clarity, cooler than the first.","再明。較初更清。"], ["酉","You","The descent. Things return to where they live.","歸降。萬物還其所居。"],
  ["戌","Xu","The guarded dusk. The room closes gently.","守暮。室漸閉。"], ["亥","Hai","The deep. Sound grows rare; silence speaks.","深時。聲稀，靜語。"]];
const TIDE = [110,110,165,165,110,220,220,275,330,330,275,440,440,550,550,440,440,165,165,110,110,165,110,110];   // the engine's hour table, Hz
const shichenIdx = h => Math.floor(((h + 1) % 24) / 2);
const meridianHour = h => (h === 23 ? 0 : Math.floor((h + 1) / 2) * 2);
const monthOfTerm = j => (j <= 5 ? 4 : j <= 11 ? 7 : j <= 17 ? 10 : 1);

// ---------- the moment: everything the engine and the page read, for one instant at one place ----------
function momentFor(date, place) {
  const lamS = sunLongitude(date), jieqi = jieqiIndexOf(lamS);
  const times = sunTimes(date, place.lat, place.lon, { placeDay: true });
  const solH = solarHours(date, place.lon), h = Math.floor(solH);
  const fr = d => (d ? solarHours(d, place.lon) : null);
  return { now: date, hourF: solH, riseH: fr(times.rise), setH: fr(times.set), hour: meridianHour(h), month: monthOfTerm(jieqi), jieqi,
    alt: sunAltitude(date, place.lat, place.lon), lamS, times, sc: shichenIdx(h) };
}
const forEngine = m => ({ hourF: m.hourF, riseH: m.riseH, setH: m.setH, month: m.month, hour: m.hour, jieqi: m.jieqi, alt: m.alt });

// the same moment always sounds the same: the seed is the moment itself (as the link writes it)
export function seedFor(at, lat, lon) {
  const s = `${at}|${lat.toFixed(2)}|${lon.toFixed(2)}`; let h = 2166136261;
  for (let i = 0; i < s.length; i++) { h ^= s.charCodeAt(i); h = Math.imul(h, 16777619); }
  return h >>> 0;
}

// ---------- state ----------
const MIN_Y = 1900, MAX_Y = 2100;                       // where the low-precision sun stays true
let lang = "en", place = null, T0 = null, atStr = "", playing = false;
let audioCtx = null, engine = null, master = null, audioT0 = null, uiTimer = null, speakers = true;

let journey = null, passageUI = null, voice = null, hereOverride = null;
let stayOverride = null, returnQueued = false, pick = null, tracing = false;   // T3: the session
let homePlace = null, hereLen = 150;                    // Here: about two and a half minutes of now, at the listener's own place, before the journey   [D]
let wx = null, wxState = "", session = 0;               // that day's weather: asked for only when the listener turns it on   [M] input, [D] mapping
const PILOT = new URLSearchParams(location.search).get("pilot") === "1";   // hidden: the author's own blind A/B sessions; nothing leaves the device
let pilot = null, soundShift = 0;                       // arm B sounds another sky (same hour of day, another season and year) while the page shows the chosen one   [H]
const soundDate = d => new Date(d.getTime() + soundShift);
const homeOf = () => (place.kind === "mine" ? place : CITIES.find(c => c.tz === deviceTz()) || place);   // where the listener is, without asking for their position
const presentDate = () => (hereOverride != null ? new Date(hereOverride) : new Date());
const thereNow = () => (engine && audioCtx && audioT0 != null ? new Date(T0.getTime() + Math.max(0, audioCtx.currentTime - audioT0) * 1000) : T0);

// canonical form: Y-M-D h:m of true solar time at the place (what the link carries)
function canonical(date, lon) {
  const s = solarDayOf(new Date(date.getTime() + 30000), lon), mins = Math.min(1439, Math.floor(s.h * 60));   // to the nearest minute
  return { y: s.y, mo: s.mo, d: s.d, hh: Math.floor(mins / 60), mi: mins % 60 };
}
const atOf = c => `${c.y}-${pad(c.mo)}-${pad(c.d)}T${pad(c.hh)}:${pad(c.mi)}`;
function setInstant(date) {                             // snap to the solar minute, so link ⇄ moment is exact
  const c = canonical(date, place.lon);
  atStr = atOf(c); T0 = dateFromSolar(c.y, c.mo, c.d, c.hh + c.mi / 60, place.lon);
}

function parseUrl() {
  const q = new URLSearchParams(location.search), at = q.get("at"), lat = parseFloat(q.get("lat")), lon = parseFloat(q.get("lon"));
  const m = at && /^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2})$/.exec(at);
  if (!m || !isFinite(lat) || !isFinite(lon) || Math.abs(lat) > 90 || Math.abs(lon) > 180) return false;
  const [y, mo, d, hh, mi] = m.slice(1).map(Number);
  if (y < MIN_Y || y > MAX_Y || mo < 1 || mo > 12 || d < 1 || d > 31 || hh > 23 || mi > 59) return false;
  place = cityNear(lat, lon) || { lat: +lat.toFixed(2), lon: +lon.toFixed(2), en: "", zh: "", tz: null, kind: "manual" };
  setInstant(dateFromSolar(y, mo, d, hh + mi / 60, place.lon));
  return true;
}
function linkFor() { return `${location.origin}${location.pathname}?at=${atStr}&lat=${place.lat.toFixed(2)}&lon=${place.lon.toFixed(2)}`; }

// ---------- words ----------
const I18N = {
  kick: { en: "Time travel", zh: "時間旅行" },
  veil: { en: "The machine rings the sky.<br> The mind brings the moment.", zh: "天，機器重算。<br>那一刻，心帶回來。" },
  l_date: { en: "Date", zh: "日期" }, l_time: { en: "Hour", zh: "時刻" }, l_place: { en: "Place", zh: "地點" },
  t_clock: { en: "by the clock there", zh: "依當地時鐘" }, t_sun: { en: "by the sun there", zh: "依當地真太陽時" },
  o_mine: { en: "Where I am", zh: "你的位置" }, o_other: { en: "Another place…", zh: "其他地點（經緯度）…" },
  l_lat: { en: "Latitude", zh: "緯度" }, l_lon: { en: "Longitude", zh: "經度" },
  begin: { en: "Travel", zh: "回去" }, hint: { en: "Headphones recommended · Starts softly", zh: "建議使用耳機 · 聲音輕輕淡入" },
  pause: { en: "Pause", zh: "暫停" }, resume: { en: "Resume", zh: "繼續" }, again: { en: "Another moment", zh: "換一刻" },
  phones: { en: "Headphones", zh: "耳機" }, spk: { en: "Speakers", zh: "外放" },
  l_stay: { en: "Stay", zh: "停留" }, s10: { en: "10 min", zh: "十分鐘" }, s20: { en: "20 min", zh: "二十分鐘" }, s0: { en: "Open", zh: "不設限" },
  l_word: { en: "A word for it", zh: "給那一刻一個字" }, w_note: { en: "optional", zh: "可不寫" },
  tr_kick: { en: "Trace", zh: "痕" }, q1: { en: "What came to mind?", zh: "想起了什麼？" }, q2: { en: "How clear was it?", zh: "有多清楚？" },
  q3: { en: "How did it feel?", zh: "感覺如何？" }, q4: { en: "From that moment, or somewhere else?", zh: "來自那一刻，還是別處？" },
  q5: { en: "What did the sound mean to you?", zh: "那聲音，對你是什麼？" },
  o_that: { en: "That moment", zh: "那一刻" }, o_else: { en: "Somewhere else", zh: "別處" }, o_unsure: { en: "Not sure", zh: "說不清" },
  keep: { en: "Keep the trace", zh: "留下" }, letgo: { en: "Let it go", zh: "不留" }, tr_note: { en: "Kept on this device only. Nothing is sent.", zh: "只留在這台裝置，不外傳。" },
  kept: { en: "Kept.", zh: "留下了。" }, tr_sum: { en: "Traces", zh: "痕跡" }, tr_clear: { en: "Clear all", zh: "全部清除" },
  a6: { en: "Moments can carry weight. You can return at any time.", zh: "時光有重量。隨時可歸。" },
  ret: { en: "Return", zh: "回來" }, going: { en: "Going there", zh: "往彼時" }, coming: { en: "Coming back", zh: "歸此刻" },
  share: { en: "Copy this moment", zh: "把那一刻寄出去" }, copied: { en: "Copied. The moment is in the link.", zh: "已複製。那一刻在連結裡。" },
  now: { en: "now", zh: "此刻" }, sun: { en: "Sun", zh: "日" }, there: { en: "there", zh: "彼時" },
  pnight: { en: "polar night", zh: "永夜" }, pday: { en: "midnight sun", zh: "永晝" },
  above: { en: "above", zh: "上" }, below: { en: "below", zh: "下" }, horizon: { en: "the horizon", zh: "地平線" },
  lit: { en: "lit", zh: "" }, range: { en: "Between 1900 and 2100.", zh: "請選 1900 至 2100 年之間。" },
  locno: { en: "Location unavailable.", zh: "無法取得位置" }, waking: { en: "waking…", zh: "喚醒中…" },
  sounding: { en: "Sounding", zh: "正在響" }, voices: { en: "the voices alone", zh: "聲部而已" },
  a_sum: { en: "About", zh: "關於" },
  a1: { en: "The machine does not remember.<br>The mind does.", zh: "機器不記得。<br>心記得。" },
  a2: { en: "For any moment, anywhere, it works out the sky — the sun’s height, the hour, the season — and lets the room ring it. Same moment, same sound.", zh: "任何一刻，任何一地，<br>它重算那片天，讓室響起。<br>同一刻，同一聲。" },
  a3: { en: "The same moment always sounds the same.", zh: "同一刻，回去幾次，<br>都是同一片聲音。" },
  a4: { en: "The hour is read by the sun at that place. The moon is shown, not sounded. Near the poles the light follows the sun's true height: a night can last all day, a day all night.", zh: "時辰，看當地的日。月，只見不鳴。<br>近極之地，光隨日高低：夜可終日，晝可通宵。" },
  a5: { en: "What comes back is yours. A way of listening, nothing more.", zh: "回來的，是你的。<br>只是一種聆聽。" },
  back: { en: "The engine, now →", zh: "回到此刻的聲境 →" },
  colophon: { en: "sound · body · space", zh: "聲 · 身 · 空" },
  here1: { en: "Here first. The journey begins by itself.", zh: "先在此刻。一會兒，自會啟程。" }, go: { en: "Go now", zh: "現在就去" },
  l_wx: { en: "That day's weather", zh: "那天的天氣" },
  wx_note: { en: "Off unless you ask. Asking sends the date and the place to Open-Meteo, and nothing else.", zh: "不問，就不查。問了，日期與地點會送到 Open-Meteo，僅此而已。" },
  wx_hour: { en: "that hour", zh: "當時" }, wx_rain: { en: "rain", zh: "雨" }, wx_dry: { en: "dry", zh: "無雨" }, wx_wind: { en: "wind", zh: "風" }, wx_cloud: { en: "cloud", zh: "雲" },
  wx_src: { en: "measured · Open-Meteo", zh: "實測 · Open-Meteo" }, wx_none: { en: "no weather record for that day · the sky only", zh: "那天沒有天氣紀錄 · 只有天" }, wx_wait: { en: "asking for that day's weather…", zh: "正在查那天的天氣…" },
  p_tag: { en: "pilot · blind A/B · stays on this device", zh: "試行 · 盲測 · 只留本機" }, csv: { en: "Export CSV", zh: "匯出 CSV" }
};
const t = k => I18N[k][lang];

// ---------- the sky's colour: by the sun's height, so the poles are shown as they are ----------
const hex = c => [1, 3, 5].map(i => parseInt(c.slice(i, i + 2), 16));
const mix = (a, b, x) => { const A = hex(a), B = hex(b); return "#" + A.map((v, i) => Math.round(v + (B[i] - v) * x).toString(16).padStart(2, "0")).join(""); };
const sm = (x, a, b) => { const u = Math.max(0, Math.min(1, (x - a) / (b - a))); return u * u * (3 - 2 * u); };
function paintSky(m) {
  const NIGHT = ["#07080F", "#0A0D18"], TWI = m.hourF < 12 ? ["#1A1D33", "#3D2E36"] : ["#221E38", "#4A3028"], DAY = ["#273149", "#2F4752"];
  const a = m.alt, toTwi = sm(a, -14, -1), toDay = sm(a, -1, 14);
  const c = [0, 1].map(i => mix(mix(NIGHT[i], TWI[i], toTwi), DAY[i], toDay));
  const root = document.documentElement.style;
  root.setProperty("--sky-a", c[0]); root.setProperty("--sky-b", c[1]);
  const up = sm(a, -6, 8), f = ((m.hourF - 6) / 12);
  root.setProperty("--sun-x", (12 + 76 * Math.max(0, Math.min(1, f))).toFixed(1) + "%");
  root.setProperty("--sun-y", (100 - 0.9 * Math.max(-10, Math.min(60, a))).toFixed(1) + "%");
  root.setProperty("--sun-a", (0.12 + 0.36 * up).toFixed(3) * (a > -12 ? 1 : 0));
  root.setProperty("--sun-c", a < 12 ? "255,196,150" : "236,230,214");
}

// ---------- the wheel: the year outside, the day inside; two hands, now and there ----------
const NS = "http://www.w3.org/2000/svg";
const mk = (n, a, text) => { const e = document.createElementNS(NS, n); for (const k in a) e.setAttribute(k, a[k]); if (text != null) e.textContent = text; return e; };
const angDay = h => Math.PI / 2 + (h / 24) * 2 * Math.PI;                 // 子 at the bottom, 午 at the top
const angYear = lam => Math.PI / 2 + ((lam - 270) / 360) * 2 * Math.PI;   // 冬至 at the bottom, 夏至 at the top
const pt = (a, r) => [+(Math.cos(a) * r).toFixed(2), +(Math.sin(a) * r).toFixed(2)];
function sector(r1, r2, a0, a1) {
  while (a1 < a0) a1 += 2 * Math.PI;
  const big = a1 - a0 > Math.PI ? 1 : 0, [x0, y0] = pt(a0, r2), [x1, y1] = pt(a1, r2), [x2, y2] = pt(a1, r1), [x3, y3] = pt(a0, r1);
  return `M${x0} ${y0}A${r2} ${r2} 0 ${big} 1 ${x1} ${y1}L${x2} ${y2}A${r1} ${r1} 0 ${big} 0 ${x3} ${y3}Z`;
}
function moonDisc(frac, r) {
  const k = Math.cos(frac * Math.PI);
  return `M0 ${-r}A${r} ${r} 0 1 1 0 ${r}A${(Math.abs(k) * r).toFixed(3)} ${r} 0 1 ${k > 0 ? 0 : 1} 0 ${-r}Z`;
}
function drawWheel(m) {
  const svg = $("wheel"); svg.replaceChildren();
  const R1 = 150, R1i = 142, RO = 134, RB1 = 119, RB2 = 127, R2 = 118, RL = 102, r0 = 28, rMax = 84;
  const g = cls => { const e = mk("g", { class: cls }); svg.append(e); return e; };
  const band = g("band");
  if (m.riseH != null && m.setH != null) {
    band.append(mk("path", { d: sector(RB1, RB2, angDay(m.riseH), angDay(m.setH)), class: "day" }), mk("path", { d: sector(RB1, RB2, angDay(m.setH), angDay(m.riseH)), class: "night" }));
    for (const h of [m.riseH, m.setH]) { const [x1, y1] = pt(angDay(h), RB1 - 2), [x2, y2] = pt(angDay(h), RB2 + 2); band.append(mk("line", { x1, y1, x2, y2, class: "twi" })); }
  } else band.append(mk("path", { d: sector(RB1, RB2, 0, 2 * Math.PI - 1e-4), class: m.times.polar === "day" ? "day" : "night" }));
  const hours = g("hours"); hours.append(mk("circle", { r: R2, class: "seg" }));
  for (let i = 0; i < 12; i++) {
    const [x1, y1] = pt(angDay(i * 2 - 1), R2 - 7), [x2, y2] = pt(angDay(i * 2 - 1), R2); hours.append(mk("line", { x1, y1, x2, y2, class: "seg" }));
    const [x, y] = pt(angDay(i * 2), RL); hours.append(mk("text", { x, y, class: "lbl" + (i === m.sc ? " now" : "") }, BRANCH[i]));
  }
  const terms = g("terms"); terms.append(mk("circle", { r: R1, class: "seg faint" }));
  for (let k = 0; k < 24; k++) {
    const lam = 315 + k * 15, a = angYear(lam), major = MAJOR.has(k), cur = k === m.jieqi;
    const [x1, y1] = pt(a, major ? R1i - 4 : R1i), [x2, y2] = pt(a, R1);
    terms.append(mk("line", { x1, y1, x2, y2, class: "tick" + (major ? " major" : "") + (cur ? " cur" : "") }));
    if (major || cur) { const [x, y] = pt(a, R1 + 11); terms.append(mk("text", { x, y, class: "tl" + (cur ? " cur" : "") }, JIEQI[k][0])); }
  }
  // the orbit: the sun of that moment, and the moon with her phase (shown, never sounded); today's sun as an empty ring
  const orbit = g("orbit"); orbit.append(mk("circle", { r: RO, class: "core" }));
  const present = new Date(), [nx, ny] = pt(angYear(sunLongitude(present)), RO);
  orbit.append(mk("circle", { cx: nx, cy: ny, r: 3.4, class: "sun-now" }));
  const [sx, sy] = pt(angYear(m.lamS), RO);
  orbit.append(mk("circle", { cx: sx, cy: sy, r: 5.5, class: "sunglow" }), mk("circle", { cx: sx, cy: sy, r: 3.2, class: "sun" }));
  const ph = moonPhase(m.now), [mx, my] = pt(angYear(moonLongitude(m.now)), RO);
  const moon = mk("g", { transform: `translate(${mx} ${my}) rotate(${(Math.atan2(sy - my, sx - mx) * 180 / Math.PI).toFixed(1)})` });
  moon.append(mk("circle", { r: 4.2, class: "moon-dark" }), mk("path", { d: moonDisc(ph.fraction, 4.2), class: "moon-lit" })); orbit.append(moon);
  // the tide of pitch through the day
  const lo = Math.log(110), hi = Math.log(550); let d = "";
  for (let k = 0; k <= 96; k++) {
    const hf = (k / 96) * 24, i0 = Math.floor(hf) % 24, i1 = (i0 + 1) % 24, f = hf - Math.floor(hf);
    const [x, y] = pt(angDay(hf), r0 + 8 + (rMax - r0 - 8) * (Math.log(TIDE[i0]) * (1 - f) + Math.log(TIDE[i1]) * f - lo) / (hi - lo));
    d += (k ? "L" : "M") + x + " " + y;
  }
  g("centre").append(mk("circle", { r: r0, class: "core" }), mk("path", { d: d + "Z", class: "tide" }));
  // two hands: now (faint), there (lit)
  const hands = g("hands"), nowH = solarHours(present, place.lon);
  const [qx, qy] = pt(angDay(nowH), R2 - 3), [lx, ly] = pt(angDay(nowH), 62);
  if (Math.abs(m.now - present) > 20 * 60000) hands.append(mk("line", { x1: 0, y1: 0, x2: qx, y2: qy, class: "hand ghost" }), mk("circle", { cx: qx, cy: qy, r: 2.4, class: "dot ghost" }), mk("text", { x: lx, y: ly, class: "mark" + (lang === "zh" ? " zh" : "") }, lang === "zh" ? "此刻" : "NOW"));
  const [hx, hy] = pt(angDay(m.hourF), R2 - 3);
  hands.append(mk("line", { x1: 0, y1: 0, x2: hx, y2: hy, class: "hand" }), mk("circle", { cx: hx, cy: hy, r: 3, class: "dot" }));
  svg.setAttribute("aria-label", `${SHICHEN[m.sc][0]} ${SHICHEN[m.sc][1]} hour, ${JIEQI[m.jieqi][1]}, ${ph.name.en.toLowerCase()}.`);
  return ph;
}

// ---------- the reading, in words ----------
const MONTHS = ["Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"];
const hm = h => { if (h == null) return "—"; const n = Math.floor(h * 60 + 0.5) % 1440; return `${pad(Math.floor(n / 60))}:${pad(n % 60)}`; };
function placeName(pl = place) {
  if (pl.kind === "city") return lang === "zh" ? pl.zh : pl.en;
  const c = `${Math.abs(pl.lat).toFixed(1)}°${pl.lat >= 0 ? "N" : "S"} ${Math.abs(pl.lon).toFixed(1)}°${pl.lon >= 0 ? "E" : "W"}`;
  return pl.kind === "mine" ? `${t("o_mine")} · ${c}` : c;
}
function render() {
  if (!T0) return;
  const m = passageMoment() || momentFor(thereNow(), place), ph = drawWheel(m), sc = SHICHEN[m.sc], term = JIEQI[m.jieqi], s = solarDayOf(new Date(m.now.getTime() + 30000), place.lon);
  paintSky(m);
  $("rHour").textContent = `${sc[0]}時`;
  $("rLine").textContent = lang === "zh" ? sc[3] : sc[2];
  $("rTerm").innerHTML = lang === "zh" ? `<b>${term[0]}</b>` : `<b>${term[0]}</b>${term[1]}`;
  const dateTxt = lang === "zh" ? `${s.y}年${s.mo}月${s.d}日` : `${s.d} ${MONTHS[s.mo - 1]} ${s.y}`;
  $("rMeta").textContent = `${dateTxt} · ${t("sun")} ${hm(m.hourF)} · ${placeName(passageUI && document.body.classList.contains("opening") ? passageUI.J.pf : place)}`;   // Here is read where the listener is
  const altTxt = lang === "zh" ? `日在${t("horizon")}${m.alt >= 0 ? t("above") : t("below")} ${Math.abs(m.alt).toFixed(0)}°` : `sun ${Math.abs(m.alt).toFixed(0)}° ${m.alt >= 0 ? t("above") : t("below")} ${t("horizon")}`;
  const dayTxt = m.riseH != null ? `↑ ${hm(m.riseH)} · ↓ ${hm(m.setH)}` : (m.times.polar === "day" ? t("pday") : t("pnight"));
  const moonTxt = lang === "zh" ? `月${ph.name.zh} · ${Math.round(ph.fraction * 100)}%` : `${ph.name.en.toLowerCase()} ${Math.round(ph.fraction * 100)}%`;
  $("rSky").textContent = `${dayTxt} · ${altTxt} · ${moonTxt}`;
  const snd = engine ? engine.env.sounding : null;
  $("rSound").textContent = snd ? `${t("sounding")} · ${snd.length ? snd.map(d => (lang === "zh" ? d.zh : d.en)).join(" · ") : t("voices")}` : "";
  const there = playing && !passageUI && !document.body.classList.contains("here"), w = there && wx ? wxAt(thereNow()) : null;
  $("rWx").textContent = !there || !wxState ? "" : w ? `${t("wx_hour")} · ${Math.round(w.temp)}° · ${w.rain > 0.04 ? `${t("wx_rain")} ${w.rain.toFixed(1)} mm` : t("wx_dry")} · ${t("wx_wind")} ${Math.round(w.wind)} km/h · ${t("wx_cloud")} ${Math.round(w.cloud)}% · ${t("wx_src")}` : wxState === "wait" ? t("wx_wait") : t("wx_none");
  // T3: the stay. When There has lasted its length, the return begins by itself (0 = open)
  if (playing && !passageUI && !journey && !tracing && audioT0 != null && audioCtx && !document.body.classList.contains("here")) {
    const stay = stayOverride ?? (+$("fStay").value || 0) * 60;
    if (stay && audioCtx.currentTime - audioT0 >= stay) comeBack();
  }
}

// ---------- the picker ----------
const fDate = $("fDate"), fTime = $("fTime"), fPlace = $("fPlace"), fLat = $("fLat"), fLon = $("fLon");
function fillPlaces() {
  const cur = fPlace.value; fPlace.replaceChildren();
  const add = (v, label) => { const o = document.createElement("option"); o.value = v; o.textContent = label; fPlace.append(o); };
  CITIES.forEach((c, i) => add("c" + i, lang === "zh" ? c.zh : c.en));
  add("mine", t("o_mine")); add("other", t("o_other"));
  fPlace.value = cur || "c0";
}
function syncPicker() {                                 // show the moment in the picker's own terms
  const i = CITIES.indexOf(place);
  fPlace.value = i >= 0 ? "c" + i : place.kind === "mine" ? "mine" : "other";
  $("coords").hidden = place.kind !== "manual";
  if (place.kind === "manual") { fLat.value = place.lat; fLon.value = place.lon; }
  let y, mo, d, hh, mi;
  if (place.tz) { const o = zonedParts(place.tz, T0.getTime() + 30000); [y, mo, d, hh, mi] = [o.year, o.month, o.day, o.hour, o.minute]; }
  else { const c = canonical(T0, place.lon); [y, mo, d, hh, mi] = [c.y, c.mo, c.d, c.hh, c.mi]; }
  fDate.value = `${y}-${pad(mo)}-${pad(d)}`; fTime.value = `${pad(hh)}:${pad(mi)}`;
  $("timeNote").textContent = place.tz ? t("t_clock") : t("t_sun");
}
function readPicker() {
  const dm = /^(\d{4})-(\d{2})-(\d{2})$/.exec(fDate.value), tm = /^(\d{2}):(\d{2})/.exec(fTime.value);
  if (!dm || !tm) return false;
  const [y, mo, d] = dm.slice(1).map(Number), [hh, mi] = tm.slice(1).map(Number);
  if (y < MIN_Y || y > MAX_Y) { say(t("range")); return false; }
  setInstant(place.tz ? new Date(fromZoned(y, mo, d, hh, mi, place.tz)) : dateFromSolar(y, mo, d, hh + mi / 60, place.lon));
  say(""); return true;
}
function keepWallTime(next) {                           // changing the place keeps the date and hour the listener typed
  const dv = fDate.value, tv = fTime.value; place = next;
  $("coords").hidden = place.kind !== "manual"; $("timeNote").textContent = place.tz ? t("t_clock") : t("t_sun");
  fDate.value = dv; fTime.value = tv; if (readPicker()) render();
}
fPlace.addEventListener("change", () => {
  const v = fPlace.value;
  if (v === "mine") {
    if (!navigator.geolocation) { say(t("locno")); syncPicker(); return; }
    navigator.geolocation.getCurrentPosition(
      pos => keepWallTime({ lat: +pos.coords.latitude.toFixed(2), lon: +pos.coords.longitude.toFixed(2), en: "", zh: "", tz: deviceTz(), kind: "mine" }),
      () => { say(t("locno")); syncPicker(); }, { enableHighAccuracy: false, timeout: 10000, maximumAge: 600000 });
  } else if (v === "other") {
    keepWallTime({ lat: +(+fLat.value || place.lat).toFixed(2), lon: +(+fLon.value || place.lon).toFixed(2), en: "", zh: "", tz: null, kind: "manual" });
    fLat.value = place.lat; fLon.value = place.lon;
  } else keepWallTime(CITIES[+v.slice(1)]);
});
[fLat, fLon].forEach(el => el.addEventListener("change", () => {
  const lat = Math.max(-90, Math.min(90, +fLat.value || 0)), lon = Math.max(-180, Math.min(180, +fLon.value || 0));
  keepWallTime({ lat: +lat.toFixed(2), lon: +lon.toFixed(2), en: "", zh: "", tz: null, kind: "manual" });
}));
[fDate, fTime].forEach(el => el.addEventListener("change", () => { if (readPicker()) render(); }));
$("nowBtn").addEventListener("click", () => { setInstant(new Date()); syncPicker(); render(); });

// ---------- T2 · the passage: between two moments the engine is asked for a glide, written in breaths ----------
// Going: one breath of here, about 8 breaths out, the last one still, then the moment opens as a new home.
// Return: about 5 breaths back to now. The room's tail and the conductor are held; the core turns once, at the midpoint;
// a small passage voice (here, in the app layer) carries the years and the slide of the season's register.   R3
const GOING = 8, RETURN = 5;
const ease = p => (p < 0.5 ? 2 * p * p : 1 - 2 * (1 - p) * (1 - p));
const cyc = (a, b, n, x) => { let d = (((b - a) % n) + n) % n; if (d > n / 2) d -= n; return (((a + d * x) % n) + n) % n; };   // the short way round
const lerpN = (a, b, x) => (a == null || b == null ? (x < 0.5 ? a : b) : a + (b - a) * x);
function between(P, x) {                                 // the sky part-way: hours and seasons by their short way, the year straight
  const f = P.mf, g = P.mt, hourF = cyc(f.hourF, g.hourF, 24, x), late = x >= 0.5, span = g.now - f.now;
  // long journeys (over ten years): the years and the season are crossed first; the last stretch holds only the final day,
  // the hand finishing its way to the hour   [D]
  const u = yearsAt(P, x), left = h => { let d = (((g.hourF - h) % 24) + 24) % 24; if (d > 12) d -= 24; return d * 3600000; };
  const now = !P.xd ? f.now.getTime() + span * x
    : x < P.xd ? f.now.getTime() + (g.now.getTime() - left(cyc(f.hourF, g.hourF, 24, P.xd)) - f.now.getTime()) * u
    : g.now.getTime() - left(hourF);
  const lamS = cyc(f.lamS, g.lamS, 360, u);
  return { now: new Date(now), hourF, riseH: lerpN(f.riseH, g.riseH, x), setH: lerpN(f.setH, g.setH, x),
    alt: f.alt + (g.alt - f.alt) * x, lamS, jieqi: jieqiIndexOf(lamS), hour: late ? g.hour : f.hour, month: late ? g.month : f.month,   // the core turns once, at the midpoint
    times: late ? g.times : f.times, sc: shichenIdx(Math.floor(hourF)) };
}
const yearsAt = (P, x) => (P.xd ? Math.min(1, x / P.xd) : x);   // how much of the years (and the season) has passed at x
function startJourney(dir, from, to) {
  // going: from now at the listener's own place to the moment; return: from there back to now at home.
  // (pilot arm B: the sound's "there" is the shifted sky; the page keeps showing the chosen one)
  const going = dir === "going", pf = going ? homePlace : place, pt = going ? place : homePlace;
  const mf = momentFor(going ? from : soundDate(from), pf), mt = momentFor(going ? soundDate(to) : to, pt), per = leanOf(forEngine(mf)).breathPeriod;
  // written in breaths, held near the same span of time: at night the breath is long, so the passage takes fewer of them
  const K = going ? Math.max(5, Math.min(GOING, Math.round(105 / (per * 1.15)))) : Math.max(3, Math.min(RETURN, Math.round(55 / (per * 1.1))));
  const years = Math.abs(to - from) / 31556952000, xd = years > 10 ? ease((K - (K >= 7 ? 2 : 1)) / K) : 0;
  journey = { dir, K, k: going ? -1 : 0, mf, mt, xd, from, to, pf, pt, years, carry: 0, hereEnd: null, t0: null, r: rng(seedFor(atStr, place.lat, place.lon) + 4041) };
  passageUI = { dir, J: journey, S: { mf: going ? mf : momentFor(from, pf), mt: going ? momentFor(to, pt) : mt, xd }, marks: [], end: null };
  const opening = going && hereLen > 0;
  document.body.classList.add("passage"); document.body.classList.toggle("opening", opening); document.body.classList.remove("here"); document.body.classList.toggle("coming", !going);
  say(t(opening ? "here1" : going ? "going" : "coming"));
  clearInterval(uiTimer); uiTimer = setInterval(render, 400);
}
function passageMoment() {                               // what the wheel shows while the passage sounds
  const U = passageUI; if (!U || !audioCtx) return null;
  const now = audioCtx.currentTime, M = U.marks;
  if (U.end != null && now >= U.end) {                   // arrived (the engine plans a breath ahead; the page follows the sound)
    passageUI = null; document.body.classList.remove("passage", "opening"); document.body.classList.toggle("here", U.dir === "return");
    say(""); clearInterval(uiTimer); uiTimer = setInterval(render, 30000); document.body.classList.remove("coming");
    if (U.dir === "return") { syncPicker(); openTrace(); } else if (returnQueued) { returnQueued = false; setTimeout(comeBack, 0); }
    return null;
  }
  if (!M.length || now < M[0].t) return document.body.classList.contains("opening") ? momentFor(presentDate(), U.J.pf) : U.S.mf;   // Here: the wheel shows now
  if (document.body.classList.contains("opening")) { document.body.classList.remove("opening"); say(t("going")); }                  // the page follows the sound into the passage
  let i = M.length - 1; while (i > 0 && M[i].t > now) i--;
  const a = M[i], b = M[i + 1] || { t: a.t + 12, x: Math.min(1, a.x + 0.1) };
  return between(U.S, a.x + (b.x - a.x) * Math.max(0, Math.min(1, (now - a.t) / Math.max(0.1, b.t - a.t))));
}
const fold = (f, lo, hi) => { while (f < lo) f *= 2; while (f > hi) f /= 2; return f; };
function passageVoice(J, at, dur, x0, x1, still) {       // years as soft glints from the room's open partials; the register slides, never steps
  const ctx = audioCtx, o0 = SEASON_OCT[J.mf.month] ?? 1, o1 = SEASON_OCT[J.mt.month] ?? 1;
  if (!voice) {
    const bus = ctx.createGain(); bus.gain.value = 1; const lp = ctx.createBiquadFilter(); lp.type = "lowpass"; lp.frequency.value = 2600; lp.Q.value = 0.5;
    bus.connect(lp); lp.connect(engine.sum); voice = { bus, gl: null };
    if (o0 !== o1) { const osc = ctx.createOscillator(); osc.type = "sine"; osc.frequency.value = 220 * o0; const g = ctx.createGain(); g.gain.value = 0;
      osc.connect(g); g.connect(bus); osc.start(at); g.gain.setTargetAtTime(0.05, at, 2.2); voice.gl = { osc, g }; }
  }
  if (voice.gl) { voice.gl.osc.frequency.setTargetAtTime(220 * o0 * Math.pow(o1 / o0, x1), at, dur / 2.5); if (still) voice.gl.g.gain.setTargetAtTime(0, at, dur / 4); }
  if (still) return;
  J.carry += Math.min(J.years, 3 * J.K - 3) * (yearsAt(J, x1) - yearsAt(J, x0));   // with final-day pacing the years are spent before the last stretch
  const n = Math.min(3, Math.floor(J.carry)); J.carry -= n;
  const open = engine.room.modes.filter(m => engine.room.open.has(m.n)); if (!n || !open.length) return;
  for (let i = 0; i < n; i++) {
    const f = fold(open[Math.floor(J.r() * open.length)].f, 440, 1760), t = at + dur * (i + 0.3 + 0.4 * J.r()) / n;
    const osc = ctx.createOscillator(); osc.type = "sine"; osc.frequency.value = f; const g = ctx.createGain(); g.gain.value = 0;
    const pan = ctx.createStereoPanner(); pan.pan.value = (J.r() - 0.5) * 1.1;
    g.gain.setValueAtTime(0, t); g.gain.linearRampToValueAtTime(0.035 + 0.02 * J.r(), t + 0.3); g.gain.setTargetAtTime(0, t + 0.3, 1.1);   // a glow, not a dot
    osc.connect(g); g.connect(pan); pan.connect(voice.bus); osc.start(t); osc.stop(t + 8);
  }
}
function askMoment(at) {                                 // the engine asks, once per breath
  const J = journey;
  if (!J) { if (audioT0 == null) audioT0 = at; return forEngine(momentFor(soundDate(new Date(T0.getTime() + (at - audioT0) * 1000)), place)); }
  if (J.k < 0) {                                         // Here: now, at the listener's own place, flowing as on the main page; then one last breath of it
    if (J.t0 == null) { J.t0 = at; J.hereEnd = at + hereLen; }
    const nowD = new Date(J.from.getTime() + (at - J.t0) * 1000);
    if (at < J.hereEnd - 0.01) return forEngine(momentFor(nowD, J.pf));
    J.k = 0; J.mf = momentFor(nowD, J.pf); passageUI.S.mf = J.mf;
    if (!J.skip) return forEngine(J.mf);                  // (asked to go now: the passage begins with this breath)
  }
  if (J.k < J.K) {                                       // the passage
    const k = ++J.k, x0 = ease((k - 1) / J.K), x1 = ease(k / J.K), p = k / J.K, still = k === J.K, back = J.dir === "going";
    engine.passage = { still }; engine.holdRoom = true;
    engine.state.breath = back ? 10 + 3 * p : 12 - 2 * p;                 // going, the breath lengthens; coming home, it returns
    engine.cutoff = lightToCutoff(50 - (back ? 14 : 8) * Math.sin(Math.PI * Math.min(1, p)));   // the air closes through the middle
    engine.room.phase = back ? 0.75 : 0.25;              // the answering line falls going out, rises coming home
    if (!still) engine.ansWait = Math.min(engine.ansWait ?? 0, 2);
    passageUI.marks.push({ t: at, x: x0 });
    const m = between(J, ease((k - 0.5) / J.K));
    passageVoice(J, at, engine.lean.breathPeriod * engine.state.breath / 10, x0, x1, still);
    return forEngine(m);
  }
  // arrival: the moment is set once, and opens as the new home. The engine starts this moment's own form afresh,
  // so the same link sounds the same whatever the journey was.
  const R = engine.room, v = voice; journey = null; voice = null;
  if (v) { if (v.gl) { v.gl.g.gain.setTargetAtTime(0, at, 0.8); v.gl.osc.stop(at + 8); } setTimeout(() => { try { v.bus.disconnect(); } catch (_) {} }, 30000); }
  engine.passage = null; engine.holdRoom = false; engine.state.breath = 10; engine.cutoff = lightToCutoff(50);
  engine.r = rng(engine.seed); engine.walk = 0; engine.breathIndex = 0; engine.ansWait = 0; engine.ansPrev = null; engine.ansCount = 0; engine.ansLeap = false;
  R.r = rng(engine.seed + 303); R.arcLen = 24 + Math.floor(R.r() * 12); R.arcPos = Math.floor(R.arcLen * (0.2 + 0.25 * R.r()));
  R.intensity = 0.4; R.age = 0; R.lastGlint = -9; R.section = -1; R.path = []; R.reachedFar = false; R.budget = 0; R.idx = -1;
  if (J.dir === "return") { soundShift = 0; place = J.pt; setInstant(J.to); }      // home: now, where the listener is
  passageUI.marks.push({ t: at, x: 1 }); passageUI.end = at; audioT0 = at;
  engine.setWeather(J.dir === "going" && wx ? wxOverride() : null);                // that day's weather arrives with the moment and stays there
  const m = forEngine(momentFor(soundDate(T0), place)); engine.setMoment(m, true);
  return m;
}
function comeBack() {                                    // Return: about five breaths home to now
  if (passageUI && passageUI.dir === "going") { returnQueued = true; say(t("coming")); return; }   // asked on the way out: arrive first, then turn home; the sound is never cut
  if (!playing || journey || passageUI || tracing || !audioCtx || audioCtx.state !== "running") return;
  startJourney("return", thereNow(), presentDate());
}

// ---------- T3 · the trace: optional, written by the listener, kept on this device only, never read back or interpreted ----------
const KEY = "omt.travel.traces";
const loadTraces = () => { try { const L = JSON.parse(localStorage.getItem(KEY) || "[]"); return Array.isArray(L) ? L : []; } catch (_) { return []; } };
function listTraces() {
  const L = loadTraces(), ul = $("traceList"); $("traces").hidden = !L.length; ul.replaceChildren();
  L.slice(-12).reverse().forEach(x => { const li = document.createElement("li"); li.textContent = [String(x.at || "").replace("T", " "), x.word, x.q1].filter(Boolean).join(" · ").slice(0, 120); ul.append(li); });
}
function fillScale(id, lo, hi) {
  const el = $(id); el.replaceChildren();
  for (let v = lo; v <= hi; v++) { const b = document.createElement("button"); b.type = "button"; b.dataset.v = v; b.setAttribute("aria-pressed", "false"); b.textContent = v < 0 ? "−" + -v : lo < 0 && v > 0 ? "+" + v : String(v); if (lo < 0) b.setAttribute("aria-label", String(v)); el.append(b); }
}
const chosen = id => $(id).dataset.v || null;
function clearTraceForm() { ["tQ1", "tQ5"].forEach(i => { $(i).value = ""; }); ["tQ2", "tQ3", "tQ4"].forEach(i => { $(i).dataset.v = ""; [...$(i).children].forEach(c => c.setAttribute("aria-pressed", "false")); }); }
function openTrace() {
  tracing = true; document.body.classList.add("tracing"); $("trace").hidden = false;
  try { master.gain.setTargetAtTime(0.4, audioCtx.currentTime, 4); } catch (_) {}            // now, very quiet
  try { $("trace").scrollIntoView({ behavior: matchMedia("(prefers-reduced-motion: reduce)").matches ? "auto" : "smooth", block: "start" }); } catch (_) {}
}
function closeTrace(save) {
  if (save && pick) {
    const e = { v: 1, saved: new Date().toISOString(), at: pick.atStr, lat: pick.place.lat, lon: pick.place.lon, word: $("fWord").value.trim() || null,
      q1: $("tQ1").value.trim() || null, clarity: chosen("tQ2") && +chosen("tQ2"), feeling: chosen("tQ3") && +chosen("tQ3"), source: chosen("tQ4"), q5: $("tQ5").value.trim() || null,
      weather: pick.wx ? 1 : 0, pilot: pick.pilot ? { arm: pick.pilot.arm, sounded: pick.pilot.sounded } : null };
    try { const L = loadTraces(); L.push(e); localStorage.setItem(KEY, JSON.stringify(L.slice(-200))); } catch (_) {}
  }
  const p = pick; again();                                                                   // the sound leaves softly
  if (p) { place = p.place; T0 = p.T0; atStr = p.atStr; syncPicker(); render(); }             // the picker shows the moment that was visited
  clearTraceForm(); listTraces(); say(save ? t("kept") : ""); if (save) setTimeout(() => { if ($("msg").textContent === t("kept")) say(""); }, 5000);
}

// ---------- that day's weather (T3b): off unless the listener asks; one request to a public archive; offline or no record → the sky alone ----------
// [M] the archive's hourly record (ERA5 reanalysis through Open-Meteo, 1940 → a few days ago). [D] how it reaches the sound, all through engine.setWeather():
//   wind speed → turbulence (the wind's swell, the upper modes' flicker) · rain → grain (a dry hour quiets the term's rain; a wet one brings rain in any term,
//   and the heavier it fell the further forward it comes)
//   cloud → brightness (the light closes a little under cloud). Temperature is shown, not sounded.
async function fetchWeather(date, pl) {
  const d0 = Date.UTC(date.getUTCFullYear(), date.getUTCMonth(), date.getUTCDate()), iso = ms => new Date(ms).toISOString().slice(0, 10);
  const url = `https://archive-api.open-meteo.com/v1/archive?latitude=${pl.lat.toFixed(1)}&longitude=${pl.lon.toFixed(1)}&start_date=${iso(d0)}&end_date=${iso(d0 + 86400000)}&hourly=temperature_2m,precipitation,wind_speed_10m,cloud_cover&timezone=GMT`;
  const ctl = new AbortController(), timer = setTimeout(() => ctl.abort(), 6000);
  try {
    const r = await fetch(url, { signal: ctl.signal, credentials: "omit", referrerPolicy: "no-referrer" }); if (!r.ok) return null;
    const h = (await r.json()).hourly; if (!h || !Array.isArray(h.time) || h.temperature_2m.every(v => v == null)) return null;
    return { t0: d0, temp: h.temperature_2m, rain: h.precipitation, wind: h.wind_speed_10m, cloud: h.cloud_cover };
  } catch (_) { return null; } finally { clearTimeout(timer); }
}
function wxAt(date) {
  if (!wx) return null; const i = Math.floor((date.getTime() - wx.t0) / 3600000);
  if (i < 0 || i >= wx.temp.length || wx.temp[i] == null) return null;
  return { temp: wx.temp[i], rain: wx.rain[i] ?? 0, wind: wx.wind[i] ?? 0, cloud: wx.cloud[i] ?? 0 };
}
function wxOverride() {                                   // read once per breath by the engine; follows the hours as time flows there
  const base = () => defaultWeather(engine.lean, engine.moment), now = () => wxAt(thereNow());
  return {
    get density() { return base().density; },
    get turbulence() { const w = now(); return w ? Math.max(0.1, Math.min(1, 0.12 + w.wind / 40)) : base().turbulence; },
    get brightness() { const w = now(), b = base().brightness; return w ? b * (1 - 0.6 * w.cloud / 100) : b; },
    get grain() { const w = now(); return w ? (w.rain < 0.05 ? -0.25 : Math.min(9.5, 1.5 + 2.5 * w.rain)) : base().grain; }   // heavier rain comes forward, past the wind
  };
}

// ---------- the pilot switch (T4): hidden behind ?pilot=1, for the author's own sessions until consent and ethics review are in place ----------
// A: the chosen sky. B: another sky at the same hour of day (the opposite season, 3–12 years away), sounded while the page shows the chosen moment.
// The arm is balanced over the kept traces, shown nowhere, and written only into the trace and its CSV. Nothing leaves the device.   [H]
function pilotArm() {
  const L = loadTraces().filter(x => x.pilot), a = L.filter(x => x.pilot.arm === "A").length, b = L.length - a;
  const arm = a === b ? (Math.random() < 0.5 ? "A" : "B") : a < b ? "A" : "B";
  pilot = { arm }; if (arm === "A") return;
  const c = canonical(T0, place.lon), r = rng((seedFor(atStr, place.lat, place.lon) + L.length * 7919) >>> 0);
  let yrs = (3 + Math.floor(r() * 10)) * (r() < 0.5 ? -1 : 1); if (c.y + yrs < MIN_Y + 1 || c.y + yrs > MAX_Y - 1) yrs = -yrs;
  const d = new Date(Date.UTC(c.y + yrs, c.mo - 1, c.d) + Math.round(182 + (r() - 0.5) * 50) * 86400000);
  soundShift = dateFromSolar(d.getUTCFullYear(), d.getUTCMonth() + 1, d.getUTCDate(), c.hh + c.mi / 60, place.lon).getTime() - T0.getTime();
}
function exportCsv() {                                    // built in the browser, saved as a file by the listener; no request is made
  const cols = ["saved", "at", "lat", "lon", "word", "q1", "clarity", "feeling", "source", "q5", "weather", "pilot_arm", "sounded_at"];
  const cell = v => (v == null ? "" : /[",\n\r]/.test(String(v)) ? `"${String(v).replace(/"/g, '""')}"` : String(v));
  const rows = loadTraces().map(x => [x.saved, x.at, x.lat, x.lon, x.word, x.q1, x.clarity, x.feeling, x.source, x.q5, x.weather ?? 0, x.pilot ? x.pilot.arm : "", x.pilot ? x.pilot.sounded : ""].map(cell).join(","));
  const blob = new Blob(["\ufeff" + [cols.join(","), ...rows].join("\r\n")], { type: "text/csv;charset=utf-8" }), a = document.createElement("a");
  a.href = URL.createObjectURL(blob); a.download = `omt-traces-${new Date().toISOString().slice(0, 10)}.csv`; document.body.append(a); a.click(); a.remove(); setTimeout(() => URL.revokeObjectURL(a.href), 4000);
}

// ---------- sound ----------
const say = s => { $("msg").textContent = s; };
async function begin() {
  if (playing || !readPicker()) return;
  try {
    say(t("waking"));
    const AC = window.AudioContext || window.webkitAudioContext;
    audioCtx = new AC({ latencyHint: "playback" });
    try { const b = audioCtx.createBuffer(1, 1, 22050), s = audioCtx.createBufferSource(); s.buffer = b; s.connect(audioCtx.destination); s.start(0); } catch (_) {}
    if (audioCtx.state !== "running") await audioCtx.resume();
    homePlace = homeOf(); const my = ++session; wx = null; wxState = ""; soundShift = 0; pilot = null;
    if (PILOT) pilotArm();                                  // blind: which sky sounds is decided here and shown nowhere
    const sAt = atOf(canonical(soundDate(T0), place.lon));  // the sky that sounds (the chosen one, except in pilot arm B)
    engine = new OceanMountainV3(audioCtx, { seed: seedFor(sAt, place.lat, place.lon) });
    master = audioCtx.createGain(); master.gain.value = 0; engine.output.connect(master); master.connect(audioCtx.destination);
    applyMode();
    audioT0 = null; journey = null; passageUI = null; voice = null; returnQueued = false; tracing = false;
    pick = { T0, atStr, place, wx: false, pilot: pilot && { arm: pilot.arm, sounded: sAt } };
    const present = presentDate(), far = Math.abs(T0 - present) > 3600000 || !!soundShift;   // within the hour, here is already there
    if (far) startJourney("going", present, T0);
    engine.setMoment(forEngine(far ? journey.mf : momentFor(T0, place)), true);
    if ($("fWx").checked && !PILOT) {                       // asked for: one request, the date and the place (to 0.1°); silence or failure falls back to the sky alone
      wxState = "wait"; const T = T0, pl = place;
      fetchWeather(T, pl).then(r => { if (my !== session) return; wx = r; wxState = r ? "ok" : "none"; if (pick) pick.wx = !!r;
        if (r && engine && !journey && !(passageUI && passageUI.dir === "return") && !document.body.classList.contains("here")) engine.setWeather(wxOverride()); render(); });
    }
    engine.momentAt = askMoment;                            // the engine asks for the moment, breath by breath
    engine.setBreath(10); engine.setLight(50, true); engine.setRoom(40, true);
    engine.start();
    master.gain.setTargetAtTime(1, audioCtx.currentTime, 0.9);
    playing = true; document.body.classList.add("on"); document.body.classList.remove("paused");
    try { history.replaceState(null, "", linkFor()); } catch (_) {}
    if (!journey) { say(""); uiTimer = setInterval(render, 30000); } render();
  } catch (e) { say(String(e && e.message || e)); }
}
async function again() {                                // leave softly, then choose again
  if (!audioCtx) return;
  clearInterval(uiTimer); const ctx = audioCtx, eng = engine, here = thereNow();
  try { master.gain.setTargetAtTime(0, ctx.currentTime, 0.35); } catch (_) {}
  playing = false; engine = null; audioCtx = null; journey = null; passageUI = null; voice = null; returnQueued = false; tracing = false; session++; wx = null; wxState = ""; soundShift = 0; $("trace").hidden = true; document.body.classList.remove("on", "paused", "passage", "opening", "here", "coming", "tracing");
  setTimeout(() => { try { eng.stop(); ctx.close(); } catch (_) {} }, 1600);
  setInstant(here); syncPicker(); render(); $("pauseBtn").textContent = t("pause");
}
async function togglePause() {
  if (!audioCtx) return;
  if (audioCtx.state === "running") { master.gain.setTargetAtTime(0, audioCtx.currentTime, 0.25); setTimeout(() => audioCtx && audioCtx.suspend(), 900); document.body.classList.add("paused"); $("pauseBtn").textContent = t("resume"); }
  else { await audioCtx.resume(); master.gain.setTargetAtTime(tracing ? 0.4 : 1, audioCtx.currentTime, 0.6); document.body.classList.remove("paused"); $("pauseBtn").textContent = t("pause"); }
}
function applyMode() {
  $("modeBtn").setAttribute("aria-pressed", String(speakers));
  if (engine) { engine.setOffsetCap(speakers ? 2 : 1000); engine.setPresence(speakers ? 0.5 : 0.35); }
}
$("beginBtn").addEventListener("click", begin);
$("againBtn").addEventListener("click", again);
$("returnBtn").addEventListener("click", comeBack);
$("goBtn").addEventListener("click", () => { if (journey && journey.k < 0) { journey.hereEnd = 0; journey.skip = true; say(t("going")); } });   // skip Here: the journey begins with the next breath
$("csvBtn").addEventListener("click", exportCsv);
$("trace").addEventListener("click", e => { const b = e.target.closest(".choice button"); if (!b) return; const el = b.parentElement;
  el.dataset.v = el.dataset.v === b.dataset.v ? "" : b.dataset.v; [...el.children].forEach(c => c.setAttribute("aria-pressed", String(c.dataset.v === el.dataset.v))); });
$("keepBtn").addEventListener("click", () => closeTrace(true));
$("letgoBtn").addEventListener("click", () => closeTrace(false));
$("clearBtn").addEventListener("click", () => { try { localStorage.removeItem(KEY); } catch (_) {} listTraces(); });
$("pauseBtn").addEventListener("click", togglePause);
$("modeBtn").addEventListener("click", () => { speakers = !speakers; applyMode(); });
$("shareBtn").addEventListener("click", async () => {
  const c = canonical(thereNow(), place.lon), keep = atStr; atStr = atOf(c); const url = linkFor(); atStr = keep;
  try { await navigator.clipboard.writeText(url); say(t("copied")); } catch (_) { say(url); }
  setTimeout(() => { if ($("msg").textContent === t("copied")) say(""); }, 5000);
});
document.addEventListener("visibilitychange", () => { if (!document.hidden && playing && audioCtx && audioCtx.state !== "running" && !document.body.classList.contains("paused")) audioCtx.resume().catch(() => {}); if (!document.hidden) render(); });

// ---------- language ----------
function applyLang() {
  document.documentElement.lang = lang === "zh" ? "zh-Hant" : "en";
  document.body.classList.toggle("lang-zh", lang === "zh");
  document.querySelectorAll("[data-i18n]").forEach(el => { const k = el.dataset.i18n; if (I18N[k]) el.innerHTML = I18N[k][lang]; });
  $("langToggle").textContent = lang === "zh" ? "EN" : "中";
  $("langToggle").setAttribute("aria-label", lang === "zh" ? "Switch to English" : "Switch to Traditional Chinese");
  $("pauseBtn").textContent = document.body.classList.contains("paused") ? t("resume") : t("pause");
  $("fWord").placeholder = t("w_note");
  fillPlaces(); if (T0) { syncPicker(); render(); }
  if (passageUI) say(t(document.body.classList.contains("opening") ? "here1" : passageUI.dir === "going" ? "going" : "coming"));
}
$("langToggle").addEventListener("click", () => { lang = lang === "zh" ? "en" : "zh"; applyLang(); });

// ---------- start: a moment from the link, or now, where the device's clock says ----------
fDate.min = `${MIN_Y}-01-01`; fDate.max = `${MAX_Y}-12-31`;
if (!parseUrl()) { place = CITIES.find(c => c.tz === deviceTz()) || CITIES[0]; setInstant(new Date()); }
fillScale("tQ2", 1, 7); fillScale("tQ3", -3, 3); listTraces();
if (PILOT) { document.body.classList.add("pilot"); $("pWx").hidden = true; }
applyLang();
window.__travel = { setHereLen: sec => { hereLen = sec; }, sounding: () => (engine ? { jieqi: engine.moment.jieqi, hourF: +engine.moment.hourF.toFixed(2), month: engine.moment.month } : null), between, pilot: () => (pilot ? { arm: pilot.arm, shiftDays: soundShift / 86400000 } : null), weather: () => ({ state: wxState, now: wx ? wxAt(thereNow()) : null, override: engine && engine.weatherOverride ? { turbulence: engine.weatherOverride.turbulence, brightness: engine.weatherOverride.brightness, grain: engine.weatherOverride.grain } : null }), journey: () => (journey ? { k: journey.k, K: journey.K, xd: journey.xd, hereEnd: journey.hereEnd } : null), setStay: sec => { stayOverride = sec; }, setHere: ms => { hereOverride = ms; }, passage: () => (passageUI ? { dir: passageUI.dir, marks: passageUI.marks, end: passageUI.end } : null), comeBack, momentFor, seedFor, leanOf, forEngine, plan: () => engine ? engine.planned.map(b => [+(b.t0 - audioT0).toFixed(3), +b.period.toFixed(3), b.rest ? 1 : 0, b.answer ? +b.answer.f.toFixed(1) : 0, b.room?.move ?? "", b.room?.glint?.n ?? 0]) : null, state: () => ({ at: atStr, place, T0: T0 && T0.toISOString(), link: linkFor() }) };   // for tests
