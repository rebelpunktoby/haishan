// ---------------------------------------------------------------------------------------------------------------
// om.planner — the Max side of R2's brain. Runs in [v8 om.planner.js].
//   It keeps one breath clock in real time, plans each breath with the web engine's own rules (OMT, above),
//   and sends every scheduled change to its gen~ module at its time: "name_k coef" then "name_t target"
//   for a gliding value (a one-pole approach, as Web Audio's setTargetAtTime), or "name value" for a set value.
// Outlets: 0 core · 1 room · 2 texture · 3 air · 4 place · 5 stage · 6 master · 7 status (for the patch's display)
// Messages: start · stop · sr <hz> · seed <n> · place <lat> <lon> · breath <4–20> · light <0–100> · room <0–100>
//           speakers <0|1> · roomvoice <0|1> · environment <0|1> · sweep <0|1> · travel <YYYY-MM-DDTHH:MM> <lat> <lon> · now
// Register: the clock and the sky are R1 inputs; every mapping to sound is the web engine's (R3). Memory stays an open gate.
// ---------------------------------------------------------------------------------------------------------------
inlets = 1;
outlets = 8;
// browser timers the web engine touches (only to free a convolver; nothing here needs them): safe stand-ins for Max
if (typeof clearTimeout === "undefined") { var clearTimeout = function () {}; }
if (typeof setTimeout === "undefined") { var setTimeout = function () { return 0; }; }
if (typeof setInterval === "undefined") { var setInterval = function () { return 0; }; }
if (typeof clearInterval === "undefined") { var clearInterval = function () {}; }
var MODS = ["core", "room", "texture", "air", "place", "stage", "master"];
var S = { sr: 48000, seed: null, lat: 19.43, lon: -99.13, breath: 10, light: 50, room: 40, speakers: 1, roomvoice: 1, environment: 1, sweep: 0, travel: null };
var P = null, Q = null, task = null, clock0 = 0, lastPlan = -1e9, lastMoment = -1e9, birdGo = 0, sweepFrom = 0;
var TERMS = ["立春","雨水","驚蟄","春分","清明","穀雨","立夏","小滿","芒種","夏至","小暑","大暑","立秋","處暑","白露","秋分","寒露","霜降","立冬","小雪","大雪","冬至","小寒","大寒"];
var SHICHEN = ["子","丑","寅","卯","辰","巳","午","未","申","酉","戌","亥"];
var meridianHour = function (h) { return h === 23 ? 0 : Math.floor((h + 1) / 2) * 2; };
var monthOfTerm = function (j) { return j <= 5 ? 4 : j <= 11 ? 7 : j <= 17 ? 10 : 1; };

// ---- the moment: 時辰 mode, true solar time at the place (as the web page computes it) ----
function momentAtDate(date, lat, lon, placeDay) {
  var j = OMT.jieqiIndexOf(OMT.sunLongitude(date)), times = OMT.sunTimes(date, lat, lon, placeDay ? { placeDay: true } : {});
  var hf = OMT.solarHours(date, lon), fr = function (d) { return d ? OMT.solarHours(d, lon) : null; };
  var m = { hourF: hf, riseH: fr(times.rise), setH: fr(times.set), hour: meridianHour(Math.floor(hf)), month: monthOfTerm(j), jieqi: j };
  if (placeDay) m.alt = OMT.sunAltitude(date, lat, lon);
  return m;
}
function clockNow() { return (Date.now() - clock0) / 1000; }
function momentNow(t) {
  if (S.travel) return momentAtDate(new Date(S.travel.T0 + t * 1000), S.travel.lat, S.travel.lon, true);
  var m = momentAtDate(new Date(), S.lat, S.lon, false);
  if (S.sweep) { var hf = (sweepFrom + t * 0.1) % 24; m.hourF = hf; m.hour = meridianHour(Math.floor(hf)); }   // the whole day in 4 minutes
  return m;
}

function build() {
  var seed = S.travel ? S.travel.seed : (S.seed != null ? S.seed : ((Date.now() / 1000) | 0));
  P = OMT.createPlanner({ seed: seed, sampleRate: S.sr }); Q = new OMT.CueQueue();
  var e = P.engine;
  e.setPresence(S.speakers ? 0.5 : 0.35); e.setOffsetCap(S.speakers ? 2 : 1000);
  e.setBreath(S.breath); e.setLight(S.light, true); e.setRoom(S.room, true);
  e.setRoomVoice(!!S.roomvoice); e.setEnvironment(!!S.environment);
  e.setMoment(momentNow(0), true);
  if (S.travel) e.momentAt = function (at) { return momentNow(at); };
  Q.add(P.drain()); post("om.planner: seed " + seed + (S.travel ? " · travel " + S.travel.at : "") + "\n");
}
function send(c) {
  var i = MODS.indexOf(c.mod); if (i < 0) return;
  if (c.op === "note") { outlet(i, "bird_f1", c.v); outlet(i, "bird_f2", c.tc); outlet(i, "bird_dur", c.dur); outlet(i, "bird_go", ++birdGo); return; }
  var spec = OMT.PMAP[c.mod] && OMT.PMAP[c.mod].params[c.name]; if (!spec) return;
  if (spec.kind === "set") { outlet(i, c.name, c.v); return; }
  outlet(i, c.name + "_k", (c.op === "tgt" && c.tc > 0) ? Math.exp(-1 / (c.tc * S.sr)) : 0);
  outlet(i, c.name + "_t", c.v);
}
function status() {
  var m = P.engine.moment, b = P.engine.planned[P.engine.planned.length - 1];
  var sc = SHICHEN[Math.floor(((m.hourF + 1) % 24) / 2) % 12], hh = Math.floor(m.hourF), mm = Math.floor((m.hourF - hh) * 60);
  outlet(7, "status", sc + "時", TERMS[m.jieqi] || "", (hh < 10 ? "0" : "") + hh + ":" + (mm < 10 ? "0" : "") + mm, "breath", b ? b.index : 0, b && b.room && b.room.move ? b.room.move : "-", b && b.room && b.room.glint ? "glint:" + b.room.glint.cause : "");
}
function tick() {
  if (!P) return;
  var t = clockNow(), e = P.engine; P.ctx.currentTime = t;
  if (t - lastMoment >= (S.sweep ? 0.1 : 30)) { e.setMoment(momentNow(t)); lastMoment = t; }
  if (t - lastPlan >= 1) { e.tick(); lastPlan = t; status(); }
  Q.add(P.drain());
  var due = Q.due(t); for (var k = 0; k < due.length; k++) send(due[k]);
}

// ---- messages ----
function start() {
  if (task) return; build(); clock0 = Date.now(); lastPlan = -1e9; lastMoment = 0;
  P.ctx.currentTime = 0; P.engine.nextT = 0.1;
  var due = Q.due(0); for (var k = 0; k < due.length; k++) send(due[k]);
  task = new Task(tick, this); task.interval = 10; task.repeat();
}
function stop() { if (task) { task.cancel(); task = null; } }
function restart() { if (task) { stop(); start(); } }
function sr(v) { S.sr = v; restart(); }
function seed(v) { S.seed = v; restart(); }
function place(lat, lon) { S.lat = lat; S.lon = lon; S.travel = null; if (P) { P.engine.setMoment(momentNow(clockNow())); Q.add(P.drain()); } }
function knob(name, v) { if (!P) return; var e = P.engine; P.ctx.currentTime = clockNow();
  if (name === "breath") e.setBreath(v); else if (name === "light") e.setLight(v); else if (name === "room") e.setRoom(v);
  else if (name === "speakers") { e.setPresence(v ? 0.5 : 0.35); e.setOffsetCap(v ? 2 : 1000); }
  else if (name === "roomvoice") e.setRoomVoice(!!v); else if (name === "environment") e.setEnvironment(!!v);
  Q.add(P.drain()); }
function breath(v) { S.breath = v; knob("breath", v); }
function light(v) { S.light = v; knob("light", v); }
function room(v) { S.room = v; knob("room", v); }
function speakers(v) { S.speakers = v; knob("speakers", v); }
function roomvoice(v) { S.roomvoice = v; knob("roomvoice", v); }
function environment(v) { S.environment = v; knob("environment", v); }
function sweep(v) { S.sweep = v ? 1 : 0; sweepFrom = P ? P.engine.moment.hourF - clockNow() * 0.1 : 0; lastMoment = -1e9; }
// travel: an alternative entry, never the main one. The same link the web uses sounds the same here.
function travel(at, lat, lon) {
  var m = /^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2})$/.exec(String(at)); if (!m) { post("om.planner: travel YYYY-MM-DDTHH:MM lat lon\n"); return; }
  var y = +m[1], mo = +m[2], d = +m[3], hh = +m[4], mi = +m[5];
  S.travel = { at: String(at), lat: lat, lon: lon, seed: OMT.seedFor(String(at), lat, lon), T0: OMT.dateFromSolar(y, mo, d, hh + mi / 60, lon).getTime() };
  stop(); start();
}
function now() { S.travel = null; stop(); start(); }
