// selfcheck.mjs — R2 checks itself, since nobody may open Max first.
//   1 the patch parses; every cord joins real objects at real inlets/outlets
//   2 every gen~ box's code is the module file, translates, and has the right inputs/outputs
//   3 the planner's outlets reach the right modules; every name it can send is a param that module declares
//   4 the patch's signal graph is the graph the simulator runs
import fs from "fs"; import path from "path"; import { fileURLToPath } from "url";
import { transpile } from "./genexpr.mjs";
const HERE = path.dirname(fileURLToPath(import.meta.url)), R2 = path.join(HERE, "..");
const PMAP = JSON.parse(fs.readFileSync(path.join(R2, "gen", "params.json"), "utf8"));
const out = [], ok = (c, m) => out.push((c ? "PASS " : "FAIL ") + m);
const pat = JSON.parse(fs.readFileSync(path.join(R2, "omt_r2.maxpat"), "utf8")).patcher;
ok(true, `omt_r2.maxpat parses: ${pat.boxes.length} boxes, ${pat.lines.length} cords`);
const B = Object.fromEntries(pat.boxes.map(b => [b.box.id, b.box]));
let bad = 0; for (const { patchline: l } of pat.lines) { const s = B[l.source[0]], d = B[l.destination[0]]; if (!s || !d || l.source[1] >= s.numoutlets || l.destination[1] >= d.numinlets) { bad++; out.push("  bad cord " + JSON.stringify(l)); } }
ok(bad === 0, `every cord joins existing objects at existing inlets/outlets (${bad} bad)`);
const gens = pat.boxes.map(b => b.box).filter(b => /^gen~/.test(b.text || ""));
for (const g of gens) {
  const name = g.text.match(/om\.(\w+)/)[1], file = fs.readFileSync(path.join(R2, "gen", `om.${name}.genexpr`), "utf8");
  const cb = g.patcher.boxes.map(b => b.box).find(b => b.maxclass === "codebox");
  ok(cb.code === file, `gen~ om.${name}: embedded code is gen/om.${name}.genexpr byte for byte`);
  let t; try { t = transpile(cb.code, name); ok(true, `gen~ om.${name}: code translates (${Object.keys(t.params).length} params, ${Object.keys(t.hist).length} histories, ${Object.keys(t.delays).length} delays)`); } catch (e) { ok(false, `gen~ om.${name}: ${e.message}`); continue; }
  ok(t.ins === PMAP[name].ins.length && t.outs === PMAP[name].outs.length && g.numoutlets === t.outs, `gen~ om.${name}: ${t.ins} in / ${t.outs} out as declared`);
  const inner = g.patcher.lines.map(l => l.patchline); ok(inner.length === t.ins + t.outs, `gen~ om.${name}: in/out objects wired to the codebox`);
  for (const [p, spec] of Object.entries(PMAP[name].params)) { const need = spec.kind === "set" ? [p] : [p + "_t", p + "_k"]; for (const q of need) if (!(q in t.params)) ok(false, `om.${name} lacks param ${q}`); }
}
const planner = pat.boxes.map(b => b.box).find(b => /^v8 om\.planner\.js/.test(b.text || ""));
const MODS = ["core", "room", "texture", "air", "place", "stage", "master"];
for (let i = 0; i < 7; i++) { const l = pat.lines.map(x => x.patchline).find(x => x.source[0] === planner.id && x.source[1] === i); ok(l && B[l.destination[0]].text === `gen~ @title om.${MODS[i]}` && l.destination[1] === 0, `planner outlet ${i} → om.${MODS[i]}`); }
// the signal graph, as the simulator wires it
const want = [["core", 0, "room", 0], ["core", 1, "room", 1], ["core", 0, "stage", 0], ["core", 1, "stage", 1], ["room", 0, "stage", 2], ["room", 1, "stage", 3], ["texture", 0, "stage", 4], ["texture", 1, "stage", 5], ["air", 0, "stage", 6], ["air", 1, "stage", 7], ["place", 0, "stage", 8], ["place", 1, "stage", 9], ["stage", 0, "master", 0], ["stage", 1, "master", 1]];
const idOf = n => gens.find(g => g.text === `gen~ @title om.${n}`).id;
const have = pat.lines.map(x => x.patchline).filter(l => gens.some(g => g.id === l.source[0]) && gens.some(g => g.id === l.destination[0]));
const missing = want.filter(([a, ao, b, bi]) => !have.some(l => l.source[0] === idOf(a) && l.source[1] === ao && l.destination[0] === idOf(b) && l.destination[1] === bi));
ok(missing.length === 0 && have.filter(l => !B[l.destination[0]].text.includes("meter")).length === want.length, `the patch's signal graph is the simulator's (${want.length} cords)`);
ok(pat.boxes.some(b => b.box.text === "p om.memory" && b.box.patcher.boxes.length === 1 && !b.box.patcher.lines.length), "om.memory is an empty, named slot");
ok(fs.existsSync(path.join(R2, "om.planner.js")), "om.planner.js is beside the patch");
console.log(out.join("\n")); const f = out.filter(x => x.startsWith("FAIL")).length; console.log(f ? `${f} FAILED` : "all checks pass"); process.exit(f ? 1 : 0);
