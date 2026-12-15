import { render, writeWav } from "./sim.mjs";
for (const h of [1, 7, 14, 18]) { const r = render({ hour: h, secs: 60 }); writeWav(`/home/claude/r2lab/sim/sim_${String(h).padStart(2, "0")}_mix.wav`, r.L, r.R, r.sr); }
