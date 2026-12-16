// ---------------------------------------------------------------------------------------------------------------
// om.temple.planner — the brain of 風雨殿 in Max. Runs in [v8 om.temple.planner.js].
//   The rules are the page's own (omt/ultra/): the weather arc, the gusts, the voice model, the gathered drops.
//   They are copied from the page by tools/build_planner.mjs, not rewritten, so Max cannot drift from the page.
//   This side keeps the clock, runs the rules, and sends every change to its gen~ module:
//   "name_k coef" then "name_t target" for a gliding value, or "name value" for a set value.
// Outlets: 0 pedal · 1 faces · 2 glass · 3 air · 4 room · 5 master · 6 status
// Messages: start · stop · sr <hz> · seed <n> · season <0–3 | -1 by the calendar> · hour <0–24 | -1 the real hour>
//           rainon <0|1> · sunon <0|1> · sweep <0|1> (a day in 4 minutes)
//           wind_kmh <v> · rain_mmh <v> · light <0–1> · sensors 0   (the future site: real wind, rain and light)
// Registers: the clock is [M]; trigram bearings and seasons are [T]; every mapping to sound is [D]; the sensor scaling is [H].
// No health claims: this is a way of listening.
// ---------------------------------------------------------------------------------------------------------------
inlets = 1;
outlets = 7;
var MODS = ["pedal", "faces", "glass", "air", "room", "master"];
var ST = { sr: 48000, seed: null, season: -1, hour: -1, rain: 1, sun: 1, sweep: 0, wind: null, rainS: null, light: null };
var R = null, task = null, clock0 = 0, lastVM = 0, lastMap = -1, lastStatus = -1, nextDrip = 0, hits = [], hitN = [0, 0, 0, 0, 0, 0, 0, 0, 0], sweepFrom = 0, rndState = 1;
var SC = ["子", "丑", "寅", "卯", "辰", "巳", "午", "未", "申", "酉", "戌", "亥"], FACE = ["震 E 春", "巽 SE 夏", "兌 W 秋", "乾 NW 冬"];

function rnd() { rndState = (rndState + 0x6D2B79F5) | 0; var t = Math.imul(rndState ^ (rndState >>> 15), 1 | rndState); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; }
function clockNow() { return (Date.now() - clock0) / 1000; }
// the hour the rules hear: the real one, a held one, or a day in four minutes
function hourF() {
  if (ST.sweep) return (sweepFrom + clockNow() * 0.1) % 24;
  if (ST.hour >= 0) return ST.hour % 24;
  var d = new Date(); return d.getHours() + d.getMinutes() / 60;
}
// the season by the calendar: 立春 4 Feb · 立夏 5 May · 立秋 7 Aug · 立冬 7 Nov  [T]
function seasonNow() {
  if (ST.season >= 0) return ST.season;
  var d = new Date(), x = (d.getMonth() + 1) * 100 + d.getDate();
  return x >= 204 && x < 505 ? 0 : x >= 505 && x < 807 ? 1 : x >= 807 && x < 1107 ? 2 : 3;
}
function env() {
  return { M: Math, rnd: rnd, clock: clockNow, hour: hourF, season: seasonNow(),
    wind: function () { return ST.wind; }, rain: function () { return ST.rainS; } };
}
function send(mod, name, v, tc) {
  var i = MODS.indexOf(mod), spec = TEMPLE.PMAP[mod].params[name]; if (i < 0 || !spec) return;
  if (spec.kind === "set") { outlet(i, name, v); return; }
  outlet(i, name + "_k", tc > 0 ? Math.exp(-1 / (tc * ST.sr)) : 0); outlet(i, name + "_t", v);
}
function srcOf(key) {
  if (key === "ped0") return R.VM.ped[0]; if (key === "ped1") return R.VM.ped[1];
  if (key === "sun") return { L: ST.sun ? 0.75 * (ST.light == null ? 1 : Math.max(0, Math.min(1, ST.light))) : 0 };
  var m = /^col(\d)_(\d)$/.exec(key); return R.VM.col[+m[1]][+m[2]];
}
// the page's mapping from the voice model to sound (its 200 ms timer)
function map(t) {
  var GU = R.GU, cur = R.cur(), S = R.S, ra = R.rainArc();
  ["pedal", "faces"].forEach(function (mod) {
    TEMPLE.PMAP[mod].voices.forEach(function (v) {
      var s = srcOf(v.src); send(mod, v.id + "_L", v.level * s.L, 0.25);
      if (s.B !== undefined) { send(mod, v.id + "_B", v.br * s.B, 0.35); send(mod, v.id + "_d", s.d, 0.5); send(mod, v.id + "_E", v.br * 0.05 * Math.max(0, s.B - 0.6), 0.3); }
      else send(mod, v.id + "_B", v.br, 0);
    });
  });
  // the air leans to the windward face and sways slowly, as the page's does
  var bear = TEMPLE.PMAP.faces.seasons[cur].pan;
  send("air", "air", 0.005 + 0.045 * GU.G * GU.w, 0.6); send("air", "airf", 380 + 520 * GU.w, 0.8); send("air", "airpan", Math.max(-1, Math.min(1, 0.45 * bear + 0.5 * Math.sin(t / 7.3))), 1);
  send("glass", "bed", ST.rain ? (0.004 + 0.02 * ra) * (0.6 + 0.6 * S[cur].rain) : 0, ST.rain ? 2.5 : 1.5);
  // the room follows the weather: rain wets it, strong wind draws the ports in, sun and the hour warm it, the season picks the wall
  var wetv = ST.rain ? Math.min(1, ra * S[cur].rain * 1.4) : 0, drawn = Math.max(0, Math.min(1, (8 + 30 * GU.w - 30) / 8)), seal = Math.min(1, 0.85 * wetv + 0.5 * drawn), day = R.dayF(), sunv = ST.sun ? 1 : 0;
  send("room", "seal", seal, 2.5); send("room", "roomlp", 5200 - 2400 * wetv - 900 * drawn, 2.5); send("room", "roomsh", -1.5 + 2 * day + 1.5 * sunv * day, 5);
  send("room", "verbg", 0.32 * (1.12 - 0.24 * day), 4); send("room", "shaftlp", 1100 - 450 * wetv, 2.5);
  var D = TEMPLE.PMAP.room.faceDist; for (var i = 0; i < 4; i++) send("room", "face" + i, (i === cur ? 0.12 : 0.04) * (4.5 / D[i]) * (1 - 0.35 * seal), 1.8);
}
function status() {
  var h = hourF(), cur = R.cur(), GU = R.GU;
  outlet(6, "status", SC[Math.floor(((h + 1) % 24) / 2)] + "時", FACE[cur], "wind", Math.round(R.S[cur].kmh * (0.45 + 0.85 * GU.w)), "km/h", "gust", Math.round(GU.G * 100) / 100, "rain", ST.rain ? Math.round(R.rainArc() * 100) / 100 : 0, ["still", "gathering", "full", "easing"][R.phase()]);
}
function tick() {
  if (!R) return; var t = clockNow();
  R.setCur(seasonNow());
  while (t - lastVM >= 0.1) { R.vmStep(0.1); lastVM += 0.1; }
  if (t - lastMap >= 0.2) { map(t); lastMap = t; }
  // gathered drops: the page's own timing (its draw loop), then its strikes() rule chooses the bars
  if (ST.rain && t > nextDrip) {
    var cur = R.cur(), ra = R.rainArc();
    nextDrip = t + 0.06 + (-Math.log(rnd() + 0.001)) / (R.S[cur].rain * (0.12 + 3.6 * ra * ra));
    var vel = (0.35 + rnd() * 0.45) * (0.55 + 0.6 * ra), st = R.strikes(vel);
    for (var j = 0; j < st.length; j++) hits.push({ at: t + 0.02 + st[j].delay, s: st[j] });
  }
  for (var k = hits.length - 1; k >= 0; k--) if (hits[k].at <= t) {
    var s = hits[k].s, b = R.barOf(s.f); hits.splice(k, 1); if (b < 0) continue;
    outlet(2, "g" + b + "_a", s.gain); outlet(2, "g" + b + "_p", s.pan); outlet(2, "g" + b + "_l", s.long ? 1 : 0); outlet(2, "g" + b + "_n", ++hitN[b]);
  }
  if (t - lastStatus >= 1) { status(); lastStatus = t; }
}
// ---- messages ----
function start() {
  if (task) return;
  rndState = (ST.seed != null ? ST.seed : (Date.now() / 1000) | 0) | 0; clock0 = Date.now(); lastVM = 0; lastMap = -1; lastStatus = -1; hits = []; nextDrip = 0;
  R = TEMPLE.makeRules(env()); post("om.temple.planner: seed " + rndState + "\n");
  send("master", "gain", 0.85, 1.3); map(0);
  task = new Task(tick, this); task.interval = 10; task.repeat();
}
function stop() { if (task) { task.cancel(); task = null; } if (R) send("master", "gain", 0, 0.25); }
function restart() { if (task) { stop(); start(); } }
function sr(v) { ST.sr = v; restart(); }
function seed(v) { ST.seed = v; restart(); }
function season(v) { ST.season = v < 0 ? -1 : Math.max(0, Math.min(3, Math.floor(v))); }
function hour(v) { ST.hour = v; }
function rainon(v) { ST.rain = v ? 1 : 0; }
function sunon(v) { ST.sun = v ? 1 : 0; }
function sweep(v) { sweepFrom = hourF(); if (v) sweepFrom -= clockNow() * 0.1; ST.sweep = v ? 1 : 0; }
// the future site. A sensor replaces the slow swell it measures; the gusts stay the rule's until calibrated on site. [H]
function wind_kmh(v) { ST.wind = Math.max(0, Math.min(1, (v - 8) / 30)); }
function rain_mmh(v) { ST.rainS = Math.max(0, Math.min(1, v / 16)); }
function light(v) { ST.light = Math.max(0, Math.min(1, v)); }
function sensors(v) { if (!v) { ST.wind = null; ST.rainS = null; ST.light = null; } }
