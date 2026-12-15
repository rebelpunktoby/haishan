import { render, writeWav } from "./sim.mjs";
const [dir, prefix, ...hs] = process.argv.slice(2); const hours = hs.length ? hs.map(Number) : [1, 7, 14, 18];
for (const h of hours) for (const solo of [null, "core", "room", "env", "tex"]) {
  const r = render({ hour: h, secs: 60, solo }); writeWav(`${dir}/${prefix}_${String(h).padStart(2, "0")}_${solo ?? "mix"}.wav`, r.L, r.R, r.sr);
}
console.log("done");
