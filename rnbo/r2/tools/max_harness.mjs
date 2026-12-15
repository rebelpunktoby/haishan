// max_harness.mjs — runs om.planner.js as Max's [v8] would (inlets/outlets, Task, post, a clock), and plays its
// messages into the gen~ modules exactly as the patch cords deliver them. An end-to-end test of the Max-side protocol.
//   node max_harness.mjs [secs] [--travel 2027-03-20T06:00 19.43 -99.13] [--sweep] [--out file.wav]
import fs from "fs"; import path from "path"; import vm from "vm"; import { fileURLToPath } from "url";
import { loadModules, writeWav } from "./sim.mjs";
const HERE = path.dirname(fileURLToPath(import.meta.url)), R2 = path.join(HERE, "..");
const args = process.argv.slice(2), secs = +(args.find(a => /^\d+$/.test(a)) ?? 60);
const sr = 44100, M = loadModules(sr), MODS = ["core", "room", "texture", "air", "place", "stage", "master"];
let fakeNow = Date.UTC(2026, 11, 15, 2, 0, 0);       // a fixed instant, so the test repeats
const stats = { msgs: 0, perMod: {}, unknown: new Set(), status: [], errors: [] };
const declared = Object.fromEntries(MODS.map(m => [m, new Set(Object.keys(M[m].P))]));
const tasks = [];
const ctx = {
  post: s => process.stderr.write(String(s)),
  outlet: (n, name, ...v) => {
    if (n === 7) { stats.status.push([name, ...v].join(" ")); return; }
    const m = MODS[n]; stats.msgs++; stats.perMod[m] = (stats.perMod[m] || 0) + 1;
    if (!declared[m].has(name)) { stats.unknown.add(m + "." + name); return; }
    M[m].P[name] = Number(v[0]);
  },
  Task: function (fn) { this.fn = fn; this.interval = 10; this.repeat = () => tasks.push(this); this.cancel = () => { const i = tasks.indexOf(this); if (i >= 0) tasks.splice(i, 1); }; },
  Date: class extends Date { constructor(...a) { if (a.length) super(...a); else super(fakeNow); } static now() { return fakeNow; } static UTC(...a) { return Date.UTC(...a); } },
  Math, console, // no setTimeout/clearTimeout: Max's [v8] may not have them, so the test doesn't either
  Array, Object, Set, Map, Float32Array, Float64Array, Uint8Array, Number, String, JSON, RegExp, Error, Symbol, Promise, Infinity, NaN, isFinite, parseFloat,
};
ctx.globalThis = ctx;
vm.createContext(ctx);
vm.runInContext(fs.readFileSync(path.join(R2, "om.planner.js"), "utf8"), ctx, { filename: "om.planner.js" });
ctx.sr(sr); ctx.seed(4242);
const ti = args.indexOf("--travel"); if (ti >= 0) ctx.travel(args[ti + 1], +args[ti + 2], +args[ti + 3]); else ctx.start();
if (args.includes("--sweep")) ctx.sweep(1);
const n = secs * sr, L = new Float32Array(n), R = new Float32Array(n), z = new Array(14).fill(0), block = sr / 100;
for (let i = 0; i < n; i++) {
  if (i % block === 0) { fakeNow += 10; for (const t of [...tasks]) { try { t.fn(); } catch (e) { stats.errors.push(e.message); } } }
  const [cl, cr] = M.core.run([]), [rl, rr] = M.room.run([cl, cr]), [tl, tr] = M.texture.run([]), [al, ar] = M.air.run([]), [pl, pr] = M.place.run(z);
  const [sl, s2] = M.stage.run([cl, cr, rl, rr, tl, tr, al, ar, pl, pr]); const [ol, or] = M.master.run([sl, s2]); L[i] = ol; R[i] = or;
}
const oi = args.indexOf("--out"); if (oi >= 0) writeWav(args[oi + 1], L, R, sr);
let pk = 0, e2 = 0, nan = 0; for (let i = 0; i < n; i++) { if (!isFinite(L[i])) nan++; pk = Math.max(pk, Math.abs(L[i]), Math.abs(R[i])); e2 += L[i] * L[i] + R[i] * R[i]; }
console.log(JSON.stringify({ secs, messages: stats.msgs, perModule: stats.perMod, unknownParams: [...stats.unknown], errors: [...new Set(stats.errors)].slice(0, 3), nan, peakDb: +(20 * Math.log10(pk)).toFixed(1), rmsDb: +(10 * Math.log10(e2 / (2 * n))).toFixed(1), lastStatus: stats.status.slice(-3) }, null, 1));
