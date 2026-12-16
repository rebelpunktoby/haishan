// harness.mjs — runs om.temple.planner.js as Max's [v8] would (inlets/outlets, Task, post, a clock) and plays its
// messages into the gen~ modules (translated from the .genexpr files themselves), wired as the patch wires them.
// An end-to-end test of the Max side, and the renderer for the takes.
//   node tools/harness.mjs --secs 60 --season 0 --hour 5.5 --rain 1 --sun 0 [--sweep] [--seed 4242] [--out take.wav]
import fs from "fs"; import path from "path"; import vm from "vm"; import { fileURLToPath } from "url";
import { transpile, instantiate } from "./genexpr.mjs";
const HERE = path.dirname(fileURLToPath(import.meta.url)), T = path.join(HERE, "..");
export const ORDER = ["pedal", "faces", "glass", "air", "room", "master", "meter"];
// the patch's signal cords: [from, outlet, to, inlet]
export const GRAPH = [["pedal", 0, "room", 0], ["pedal", 1, "room", 1], ["pedal", 2, "room", 2], ["faces", 0, "room", 3], ["faces", 1, "room", 4], ["faces", 2, "room", 5],
  ["glass", 0, "room", 6], ["glass", 1, "room", 7], ["glass", 2, "room", 8], ["air", 0, "room", 9], ["air", 1, "room", 10], ["room", 0, "master", 0], ["room", 1, "master", 1]];
export function loadModules(sr) { const M = {}; for (const n of ORDER) M[n] = instantiate(transpile(fs.readFileSync(path.join(T, "gen", `temple.${n}.genexpr`), "utf8"), n), sr); return M; }
export function writeWav(file, L, R, sr) {
  const n = L.length, b = Buffer.alloc(44 + n * 4); b.write("RIFF", 0); b.writeUInt32LE(36 + n * 4, 4); b.write("WAVEfmt ", 8); b.writeUInt32LE(16, 16); b.writeUInt16LE(1, 20); b.writeUInt16LE(2, 22);
  b.writeUInt32LE(sr, 24); b.writeUInt32LE(sr * 4, 28); b.writeUInt16LE(4, 32); b.writeUInt16LE(16, 34); b.write("data", 36); b.writeUInt32LE(n * 4, 40);
  for (let i = 0; i < n; i++) { b.writeInt16LE(Math.round(Math.max(-1, Math.min(1, L[i])) * 32767), 44 + i * 4); b.writeInt16LE(Math.round(Math.max(-1, Math.min(1, R[i])) * 32767), 46 + i * 4); }
  fs.writeFileSync(file, b);
}
export function run(o = {}) {
  const { secs = 60, season = 0, hour = 12, rain = 1, sun = 1, sweep = 0, seed = 4242, sr = 44100, out = null, sensors = null, solo = null } = o;
  const M = loadModules(sr), MODS = ORDER.slice(0, 6);
  let fakeNow = Date.UTC(2026, 11, 15, 12, 0, 0);
  const stats = { msgs: 0, perMod: {}, unknown: new Set(), status: [], errors: [], hits: 0 };
  const declared = Object.fromEntries(MODS.map(m => [m, new Set(Object.keys(M[m].P))])), tasks = [];
  const ctx = {
    post: () => {},
    outlet: (n, name, ...v) => {
      if (n === 6) { stats.status.push([name, ...v].join(" ")); return; }
      const m = MODS[n]; stats.msgs++; stats.perMod[m] = (stats.perMod[m] || 0) + 1;
      if (!declared[m].has(name)) { stats.unknown.add(m + "." + name); return; }
      if (/^g\d_n$/.test(name)) stats.hits++;
      M[m].P[name] = Number(v[0]);
    },
    Task: function (fn) { this.fn = fn; this.interval = 10; this.repeat = () => tasks.push(this); this.cancel = () => { const i = tasks.indexOf(this); if (i >= 0) tasks.splice(i, 1); }; },
    Date: class extends Date { constructor(...a) { if (a.length) super(...a); else super(fakeNow); } static now() { return fakeNow; } },
    Math, Array, Object, Number, String, JSON, RegExp, Error, Infinity, NaN, isFinite, parseFloat,   // no timers: Max's [v8] may not have them
  };
  ctx.globalThis = ctx; vm.createContext(ctx);
  vm.runInContext(fs.readFileSync(path.join(T, "om.temple.planner.js"), "utf8"), ctx, { filename: "om.temple.planner.js" });
  ctx.sr(sr); ctx.seed(seed); ctx.season(season); ctx.hour(hour); ctx.rainon(rain); ctx.sunon(sun);
  ctx.start(); if (sweep) ctx.sweep(1);
  if (sensors) { ctx.wind_kmh(sensors.wind); ctx.rain_mmh(sensors.rain); ctx.light(sensors.light); }
  const n = Math.floor(secs * sr), L = new Float32Array(n), R = new Float32Array(n), block = Math.round(sr / 100);
  let lufs = 0, peakDb = 0; const share = { pedal: 0, faces: 0, glass: 0, air: 0, room: 0 };
  for (let i = 0; i < n; i++) {
    if (i % block === 0) { fakeNow += 10; for (const t of [...tasks]) { try { t.fn(); } catch (e) { stats.errors.push(e.message); } } }
    let p = M.pedal.run([]), f = M.faces.run([]), g = M.glass.run([]), a = M.air.run([]);
    if (solo) { if (solo !== "pedal") p = [0, 0, 0]; if (solo !== "faces") f = [0, 0, 0]; if (solo !== "glass") g = [0, 0, 0]; if (solo !== "air") a = [0, 0]; }
    const r = M.room.run([p[0], p[1], p[2], f[0], f[1], f[2], g[0], g[1], g[2], a[0], a[1]]), m = M.master.run(r), mt = M.meter.run(m);
    share.pedal += p[0] * p[0]; share.faces += f[0] * f[0]; share.glass += g[0] * g[0]; share.air += a[0] * a[0]; share.room += (r[0] - p[0] - f[0] - g[0] - a[0] - g[2]) ** 2;
    L[i] = m[0]; R[i] = m[1]; lufs = mt[1]; peakDb = mt[2];
  }
  if (out) writeWav(out, L, R, sr);
  let nan = 0, e2 = 0; for (let i = 0; i < n; i++) { if (!isFinite(L[i]) || !isFinite(R[i])) nan++; e2 += L[i] * L[i] + R[i] * R[i]; }
  const db = x => +(10 * Math.log10(Math.max(x / n, 1e-12))).toFixed(1);
  return { secs, season, hour, messages: stats.msgs, perModule: stats.perMod, glassNotes: stats.hits, unknownParams: [...stats.unknown], errors: [...new Set(stats.errors)].slice(0, 3), nan,
    lufs: +lufs.toFixed(1), peakDb: +peakDb.toFixed(1), rmsDb: +(10 * Math.log10(e2 / (2 * n) + 1e-12)).toFixed(1),
    sharesDb: Object.fromEntries(Object.entries(share).map(([k, v]) => [k, db(v)])), lastStatus: stats.status.slice(-1)[0] };
}
if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const a = process.argv.slice(2), g = (k, d) => { const i = a.indexOf("--" + k); return i >= 0 ? a[i + 1] : d; };
  console.log(JSON.stringify(run({ secs: +g("secs", 60), season: +g("season", 0), hour: +g("hour", 12), rain: +g("rain", 1), sun: +g("sun", 1), sweep: a.includes("--sweep") ? 1 : 0, seed: +g("seed", 4242), out: g("out", null), solo: g("solo", null) }), null, 1));
}
