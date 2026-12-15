// plan_day.mjs — run the R2 planner over a whole day (no audio) and log every breath's decisions,
// in the same format as the web audit, so the two can be compared line by line.
import { createPlanner } from "../src/capture.js";
export function planDay({ month = 1, jieqi = 21, startH = 0, hours = 24, seed = 4242 } = {}) {
  const P = createPlanner({ seed, sampleRate: 8000 }), e = P.engine;
  const mom = h => ({ hourF: h % 24, riseH: 6.6, setH: 18.2, month, hour: Math.floor(h % 24), jieqi });
  e.setMoment(mom(startH), true); e.setRoomVoice(true);
  e.nextT = 0.05; const log = []; let lastMin = -1;
  while (e.nextT < hours * 3600) {
    const hf = startH + e.nextT / 3600, min = Math.floor(e.nextT / 60);
    if (min !== lastMin) { lastMin = min; e.setMoment(mom(hf)); }
    e.planOne(); const b = e.planned[e.planned.length - 1];
    log.push([+(hf % 24).toFixed(3), +b.period?.toFixed?.(2) || +(b.t3 - b.t0).toFixed(2), b.rest ? 1 : 0, b.room?.wall ?? 0, b.room?.glint ? b.room.glint.n : 0, b.answer ? Math.round(b.answer.f) : 0, [...e.room.open].sort((a, c) => a - c).join("."), +e.room.intensity.toFixed(2), (b.env || []).filter(x => x.level > 0).map(x => x.id).join("+"), e.room.idx, b.room?.move ?? "", b.room?.glint?.cause ?? "", e.room.section]);
    if (e.planned.length > 50) e.planned.splice(0, e.planned.length - 50);
    P.ctx.cues.length = 0;
  }
  return log;
}
if (process.argv[1] && process.argv[1].endsWith("plan_day.mjs")) {
  const out = process.argv[2] || "day_r2.json"; const fs = await import("fs");
  fs.writeFileSync(out, JSON.stringify(planDay())); console.log("wrote", out);
}
