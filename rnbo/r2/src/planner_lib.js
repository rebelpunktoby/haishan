// planner_lib.js — everything the Max planner needs, bundled into om.planner.js by tools/build_planner.mjs:
// the web engine's decisions (via capture.js), the cue queue, the sky, and the gen~ parameter map.
export { createPlanner, CueQueue } from "./capture.js";
export { sunLongitude, jieqiIndexOf, sunTimes, solarHours, sunAltitude, dateFromSolar, moonPhase } from "../../../circadian/sky.js";
import PMAP from "../gen/params.json";
export { PMAP };
// the same seed the web's time-travel page uses: the moment itself, as the link writes it
export function seedFor(at, lat, lon) {
  const s = `${at}|${lat.toFixed(2)}|${lon.toFixed(2)}`; let h = 2166136261;
  for (let i = 0; i < s.length; i++) { h ^= s.charCodeAt(i); h = Math.imul(h, 16777619); }
  return h >>> 0;
}
