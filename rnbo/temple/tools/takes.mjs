// takes.mjs — renders the takes from the gen~ code through the Max-style harness.   node tools/takes.mjs
import { run } from "./harness.mjs"; import { execSync } from "child_process"; import fs from "fs"; import path from "path"; import { fileURLToPath } from "url";
const TK = path.join(path.dirname(fileURLToPath(import.meta.url)), "..", "takes");
const LIST = [["T1_spring_dawn", { season: 0, hour: 5.5, rain: 1, sun: 0, secs: 60, seed: 1001 }], ["T1_summer_noon", { season: 1, hour: 12, rain: 1, sun: 1, secs: 60, seed: 1002 }],
  ["T1_autumn_dusk", { season: 2, hour: 18, rain: 1, sun: 1, secs: 60, seed: 1003 }], ["T1_winter_night", { season: 3, hour: 1, rain: 0, sun: 0, secs: 60, seed: 1004 }],
  ["T1_winter_day_compressed", { season: 3, hour: 0, rain: 1, sun: 1, sweep: 1, secs: 240, seed: 1005 }]];
for (const [name, o] of LIST) {
  const wav = path.join(TK, name + ".wav"), r = run({ ...o, out: wav });
  execSync(`ffmpeg -y -loglevel error -i "${wav}" -codec:a libmp3lame -b:a 192k "${path.join(TK, name + ".mp3")}"`); fs.unlinkSync(wav);
  console.log(name.padEnd(26), `LUFS ${r.lufs}  peak ${r.peakDb}  glass notes ${r.glassNotes}  shares pedal/faces/glass/air/room ${Object.values(r.sharesDb).join(" / ")}  nan ${r.nan}  ${r.lastStatus}`);
}
