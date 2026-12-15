import { render, writeWav } from "./sim.mjs";
for (const solo of ["env", null]) { const r = render({ hour: 14, secs: 60, solo }); writeWav(`/home/claude/r2lab/sim/sim_14_${solo ?? "mix"}.wav`, r.L, r.R, r.sr); }
