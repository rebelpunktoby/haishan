// sim.mjs — the R2 patch, run here: the planner's cues played into the gen~ modules (translated from the
// .genexpr files themselves), wired in the patch's signal order. Writes a stereo WAV.
//   node sim.mjs --hour 14 --secs 60 [--solo core|room|env|tex] [--month 1 --jieqi 21] [--sr 44100] --out x.wav
import fs from "fs"; import path from "path"; import { fileURLToPath } from "url";
import { createPlanner, CueQueue } from "../src/capture.js";
import { transpile, instantiate } from "./genexpr.mjs";
const HERE = path.dirname(fileURLToPath(import.meta.url)), GEN = path.join(HERE, "..", "gen");
const PMAP = JSON.parse(fs.readFileSync(path.join(GEN, "params.json"), "utf8"));
const ORDER = ["core", "room", "texture", "air", "place", "stage", "master"];

export function loadModules(sr) {
  const M = {};
  for (const n of ORDER) M[n] = instantiate(transpile(fs.readFileSync(path.join(GEN, `om.${n}.genexpr`), "utf8"), n), sr);
  return M;
}
// one cue → the module's params (the same translation the Max patch's planner makes)
export function applyCue(M, c, sr, stats) {
  const mod = M[c.mod], spec = PMAP[c.mod]?.params?.[c.name];
  if (c.name === "bird" && c.op === "note") { const P = M.place.P; P.bird_f1 = c.v; P.bird_f2 = c.tc; P.bird_dur = c.dur; P.bird_go += 1; return; }
  if (!mod || !spec) { if (stats) stats.unmapped.add(c.mod + "." + c.name); return; }
  if (spec.kind === "set") { mod.P[c.name] = c.v; return; }
  mod.P[c.name + "_t"] = c.v; mod.P[c.name + "_k"] = (c.op === "tgt" && c.tc > 0) ? Math.exp(-1 / (c.tc * sr)) : 0;
}

export function render({ hour = 14, secs = 60, solo = null, month = 1, jieqi = 21, sr = 44100, seed = null, hourF = null, speed = 0 } = {}) {
  const P = createPlanner({ seed: seed ?? 1234 + hour, sampleRate: sr }), e = P.engine;
  e.setMoment({ hourF: hourF ?? hour + 0.3, riseH: 6.6, setH: 18.2, month, hour, jieqi }, true);
  e.setRoomVoice(true); e.setPresence(0.4);
  // compressed time: the sky runs `speed` times faster than the breath (a 時辰 in 8 min = 15×); the engine asks once per breath
  if (speed) { const h0 = hourF ?? hour + 0.3, mh = h => (h === 23 ? 0 : Math.floor((h + 1) / 2) * 2);
    e.momentAt = t => { const hf = (h0 + t * speed / 3600) % 24; return { hourF: hf, riseH: 6.6, setH: 18.2, month, hour: mh(Math.floor(hf)), jieqi }; }; }
  const muteCore = !!solo && solo !== "core", muteTex = !!solo && solo !== "tex";
  if (solo) { if (solo !== "room") e.setRoomVoice(false); if (solo !== "env") e.setEnvironment(false); }
  e.nextT = 0.05; const Q = new CueQueue(); Q.add(P.drain()); Q.add(P.planUntil(secs + 20));
  const M = loadModules(sr), stats = { unmapped: new Set() }, n = Math.floor(secs * sr);
  const L = new Float32Array(n), R = new Float32Array(n), zero14 = new Array(14).fill(0);
  for (const c of Q.due(0)) applyCue(M, c, sr, stats);
  for (let i = 0; i < n; i++) {
    const t = i / sr; if (Q.next <= t) for (const c of Q.due(t)) applyCue(M, c, sr, stats);
    const [cl, cr] = M.core.run([]);
    const [rl, rr] = M.room.run([cl, cr]);
    let [tl, tr] = M.texture.run([]); let [al, ar] = M.air.run([]); if (muteTex) { tl = tr = al = ar = 0; }
    const [pl, pr] = M.place.run(zero14);
    const [sl, sr2] = M.stage.run([muteCore ? 0 : cl, muteCore ? 0 : cr, rl, rr, tl, tr, al, ar, pl, pr]);
    const [ol, or] = M.master.run([sl, sr2]);
    L[i] = ol; R[i] = or;
  }
  return { L, R, sr, breaths: e.planned.length, unmapped: [...stats.unmapped] };
}

export function writeWav(file, L, R, sr) {
  const n = L.length, b = Buffer.alloc(44 + n * 8); b.write("RIFF", 0); b.writeUInt32LE(36 + n * 8, 4); b.write("WAVE", 8); b.write("fmt ", 12);
  b.writeUInt32LE(16, 16); b.writeUInt16LE(3, 20); b.writeUInt16LE(2, 22); b.writeUInt32LE(sr, 24); b.writeUInt32LE(sr * 8, 28); b.writeUInt16LE(8, 32); b.writeUInt16LE(32, 34);
  b.write("data", 36); b.writeUInt32LE(n * 8, 40); for (let i = 0; i < n; i++) { b.writeFloatLE(L[i], 44 + i * 8); b.writeFloatLE(R[i], 48 + i * 8); }
  fs.writeFileSync(file, b);
}

if (process.argv[1] && process.argv[1].endsWith("sim.mjs")) {
  const a = Object.fromEntries(process.argv.slice(2).join(" ").split("--").filter(Boolean).map(s => s.trim().split(/\s+/)));
  const opt = { hour: +(a.hour ?? 14), secs: +(a.secs ?? 60), solo: a.solo ?? null, month: +(a.month ?? 1), jieqi: +(a.jieqi ?? 21), sr: +(a.sr ?? 44100) };
  const t0 = Date.now(), r = render(opt); writeWav(a.out ?? "sim.wav", r.L, r.R, r.sr);
  let pk = 0, nan = 0; for (let i = 0; i < r.L.length; i++) { const x = Math.max(Math.abs(r.L[i]), Math.abs(r.R[i])); if (!isFinite(x)) nan++; else pk = Math.max(pk, x); }
  console.log(`${a.out}: ${opt.secs}s in ${((Date.now() - t0) / 1000).toFixed(1)}s · peak ${pk.toFixed(3)} · NaN ${nan} · breaths ${r.breaths}` + (r.unmapped.length ? ` · unmapped ${r.unmapped.join(" ")}` : ""));
}
