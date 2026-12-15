import { render, writeWav } from "./sim.mjs";
for (const h of [1, 7, 14, 18]) for (const solo of ["core", "room", "env", "tex"]) { const r = render({ hour: h, secs: 60, solo }); writeWav(`/home/claude/r2lab/sim/sim_${String(h).padStart(2, "0")}_${solo}.wav`, r.L, r.R, r.sr); }
