// fit_room.mjs — compares the gen~ room's tail with the page's generated impulse (as the browser's convolver plays it),
// octave by octave, open and sealed. Prints the differences; --write stores the level trim in room_cal.json.
//   node tools/fit_room.mjs [--write]
import fs from "fs"; import path from "path"; import { fileURLToPath } from "url";
import { transpile, instantiate } from "./genexpr.mjs";
const HERE = path.dirname(fileURLToPath(import.meta.url)), T = path.join(HERE, ".."), sr = 44100;
let s = 7; const rnd = () => { s = (s * 16807) % 2147483647; return s / 2147483647; };
function pageIR(rt, loG, hiG) {   // the page's roomIR(), one channel, then the convolver's normalization (Chrome: 1/rms × −58 dB × 44100/sr)
  const CS = 343, RD = 9, n = Math.floor(sr * 2.7), d = new Float64Array(n), pre = Math.floor(sr * .021), kL = 6.91 / rt[0], kM = 6.91 / rt[1], kH = 6.91 / rt[2];
  const a1 = 1 - Math.exp(-2 * Math.PI * 260 / sr), a2 = 1 - Math.exp(-2 * Math.PI * 2200 / sr); let l1 = 0, l2 = 0; const ph = [rnd() * 6.28, rnd() * 6.28];
  for (let i = pre; i < n; i++) { const t = (i - pre) / sr, x = rnd() * 2 - 1; l1 += (x - l1) * a1; l2 += (x - l2) * a2;
    d[i] = ((l1 * 1.3 * loG * Math.exp(-kL * t) + (l2 - l1) * .9 * Math.exp(-kM * t) + (x - l2) * .3 * hiG * Math.exp(-kH * t)) + .007 * loG * (Math.sin(2 * Math.PI * 3 * CS / (2 * RD) * t + ph[0]) + .7 * Math.sin(2 * Math.PI * 6 * CS / (2 * RD) * t + ph[1])) * Math.exp(-kL * t)) * Math.min(1, t / .03) * (n - i < 2000 ? (n - i) / 2000 : 1); }
  let p = 0; for (const v of d) p += v * v; const scale = 1 / Math.sqrt(p / n) * Math.pow(10, -58 / 20) * 44100 / sr; return d.map(v => v * scale);
}
function genIR(seal, cal) {
  const m = instantiate(transpile(fs.readFileSync(path.join(T, "gen", "temple.room.genexpr"), "utf8"), "room"), sr);
  Object.assign(m.P, { seal_t: seal, verbg_t: 1, roomsh_t: 0, roomlp_t: 20000, face0_t: 0, face1_t: 0, face2_t: 0, face3_t: 0 });
  const n = Math.floor(sr * 2.7), d = new Float64Array(n);
  for (let i = 0; i < n; i++) { const x = i === 0 ? 1 : 0, o = m.run([0, 0, 0, 0, 0, 0, 0, 0, 0, x, 0]); d[i] = o[0] - x; }
  return d;
}
const BANDS = [63, 125, 250, 500, 1000, 2000, 4000];
function bands(d) { return BANDS.map(f => { const w = 2 * Math.PI * f / sr, al = Math.sin(w) / (2 * 1.414), a0 = 1 + al, b0 = al / a0, a1 = -2 * Math.cos(w) / a0, a2 = (1 - al) / a0; let x1 = 0, x2 = 0, y1 = 0, y2 = 0, e = 0;
  for (const x of d) { const y = b0 * x - b0 * x2 - a1 * y1 - a2 * y2; x2 = x1; x1 = x; y2 = y1; y1 = y; e += y * y; } return 10 * Math.log10(e + 1e-20); }); }
const rows = [["open", pageIR([1.6, 1.8, 1.3], .7, 1), genIR(0)], ["sealed", pageIR([2.4, 1.7, .8], 1.15, .6), genIR(1)]];
let diffs = [];
for (const [name, a, b] of rows) { const A = bands(a), B = bands(b), D = A.map((v, i) => +(B[i] - v).toFixed(1)); diffs.push(...D.slice(1, 6));
  console.log(name.padEnd(7), "page", A.map(v => v.toFixed(1)).join(" "), "| gen − page", D.join(" ")); }
const mean = diffs.reduce((x, y) => x + y, 0) / diffs.length; console.log("bands", BANDS.join(" "), "· mean difference 125–2k:", mean.toFixed(2), "dB");
if (process.argv.includes("--write")) { const f = path.join(HERE, "room_cal.json"), c = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f)) : { late: 1, hf_open: 0.33, hf_sealed: 0.2 };
  c.late = +(c.late * Math.pow(10, -mean / 20)).toFixed(4); fs.writeFileSync(f, JSON.stringify(c, null, 1)); console.log("room_cal.json late =", c.late); }
