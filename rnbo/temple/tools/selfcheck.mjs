// selfcheck.mjs — Temple R1 checks itself, since nobody may open Max first.
//   1 the patch parses; every cord joins real objects at real inlets/outlets
//   2 every gen~ box's code is the module file, translates, and has the declared inputs/outputs and params
//   3 the planner's outlets reach the right modules; its rules are the page's, byte for byte
//   4 the patch's signal graph is the graph the harness runs; the sensor inputs exist, are named and reach the planner
//   5 a minute as Max would run it: every message lands on a declared param, no errors, no NaN
import fs from "fs"; import path from "path"; import { fileURLToPath } from "url";
import { transpile } from "./genexpr.mjs"; import { GRAPH, run } from "./harness.mjs"; import { RULES, SEASONS } from "./build_planner.mjs";
const HERE = path.dirname(fileURLToPath(import.meta.url)), T = path.join(HERE, "..");
const PMAP = JSON.parse(fs.readFileSync(path.join(T, "gen", "params.json"), "utf8"));
const out = [], ok = (c, m) => out.push((c ? "PASS " : "FAIL ") + m);
const pat = JSON.parse(fs.readFileSync(path.join(T, "temple_r1.maxpat"), "utf8")).patcher;
ok(true, `temple_r1.maxpat parses: ${pat.boxes.length} boxes, ${pat.lines.length} cords`);
const B = Object.fromEntries(pat.boxes.map(b => [b.box.id, b.box])), PL = pat.lines.map(x => x.patchline);
let bad = 0; for (const l of PL) { const s = B[l.source[0]], d = B[l.destination[0]]; if (!s || !d || l.source[1] >= s.numoutlets || l.destination[1] >= d.numinlets) { bad++; out.push("  bad cord " + JSON.stringify(l)); } }
ok(bad === 0, `every cord joins existing objects at existing inlets/outlets (${bad} bad)`);
const gens = pat.boxes.map(b => b.box).filter(b => /^gen~/.test(b.text || ""));
for (const g of gens) {
  const name = g.text.match(/temple\.(\w+)/)[1], file = fs.readFileSync(path.join(T, "gen", `temple.${name}.genexpr`), "utf8");
  const cb = g.patcher.boxes.map(b => b.box).find(b => b.maxclass === "codebox");
  ok(cb.code === file, `gen~ temple.${name}: embedded code is gen/temple.${name}.genexpr byte for byte`);
  let t; try { t = transpile(cb.code, name); ok(true, `gen~ temple.${name}: code translates (${Object.keys(t.params).length} params, ${Object.keys(t.hist).length} histories, ${Object.keys(t.delays).length} delays)`); } catch (e) { ok(false, `gen~ temple.${name}: ${e.message}`); continue; }
  ok(t.ins === PMAP[name].ins.length && t.outs === PMAP[name].outs.length && g.numoutlets === t.outs && g.numinlets === Math.max(1, t.ins), `gen~ temple.${name}: ${t.ins} in / ${t.outs} out as declared`);
  ok(g.patcher.lines.length === t.ins + t.outs, `gen~ temple.${name}: in/out objects wired to the codebox`);
  let miss = 0; for (const [p, spec] of Object.entries(PMAP[name].params)) for (const q of spec.kind === "set" ? [p] : [p + "_t", p + "_k"]) if (!(q in t.params)) miss++;
  ok(miss === 0, `gen~ temple.${name}: every param the planner can send is declared (${Object.keys(PMAP[name].params).length})`);
}
const planner = pat.boxes.map(b => b.box).find(b => /^v8 om\.temple\.planner\.js/.test(b.text || ""));
const MODS = ["pedal", "faces", "glass", "air", "room", "master"], idOf = n => gens.find(g => g.text === `gen~ @title temple.${n}`).id;
MODS.forEach((m, i) => { const l = PL.find(x => x.source[0] === planner.id && x.source[1] === i); ok(l && l.destination[0] === idOf(m) && l.destination[1] === 0, `planner outlet ${i} → temple.${m}`); });
const have = PL.filter(l => gens.some(g => g.id === l.source[0]) && gens.some(g => g.id === l.destination[0]) && !B[l.destination[0]].text.includes("meter"));
const missing = GRAPH.filter(([a, ao, b, bi]) => !have.some(l => l.source[0] === idOf(a) && l.source[1] === ao && l.destination[0] === idOf(b) && l.destination[1] === bi));
ok(missing.length === 0 && have.length === GRAPH.length, `the patch's signal graph is the harness's (${GRAPH.length} cords)`);
const pj = fs.readFileSync(path.join(T, "om.temple.planner.js"), "utf8");
ok(pj.includes(RULES) && pj.includes(SEASONS), `the planner carries the page's rules byte for byte (${RULES.length} bytes from omt/ultra/index.html, as it is now)`);
for (const [r, m] of [["temple.wind.kmh", "wind_kmh"], ["temple.rain.mmh", "rain_mmh"], ["temple.light", "light"]]) {
  const rb = pat.boxes.map(b => b.box).find(b => b.text === `r ${r}`), l1 = rb && PL.find(l => l.source[0] === rb.id), pp = l1 && B[l1.destination[0]], l2 = pp && PL.find(l => l.source[0] === pp.id);
  ok(!!(rb && pp && pp.text === `prepend ${m}` && l2 && l2.destination[0] === planner.id) && new RegExp(`function ${m}\\(`).test(pj), `sensor input [r ${r}] → ${m} → planner (named, empty)`);
}
ok(!pat.boxes.some(b => /^s(end)? temple\./.test(b.box.text || "")), "nothing sends to the sensor names: they are empty until the site exists");
const r1 = run({ secs: 60, season: 1, hour: 12 });
ok(r1.unknownParams.length === 0 && r1.errors.length === 0 && r1.nan === 0, `a minute as Max would run it: ${r1.messages} messages, all to declared params, no errors, no NaN (peak ${r1.peakDb} dBFS, ${r1.glassNotes} glass notes)`);
const r2 = run({ secs: 20, season: 3, hour: 1, rain: 0, sun: 0, sensors: { wind: 20, rain: 4, light: 0.5 } });
ok(r2.unknownParams.length === 0 && r2.errors.length === 0 && r2.nan === 0, `with sensor readings in place of the page's weather: no errors, no NaN`);
ok(r1.peakDb < -1, `headroom kept (peak ${r1.peakDb} dBFS)`);
console.log(out.join("\n")); const f = out.filter(x => x.startsWith("FAIL")).length; console.log(f ? `${f} FAILED` : `all ${out.length} checks pass`); process.exit(f ? 1 : 0);
