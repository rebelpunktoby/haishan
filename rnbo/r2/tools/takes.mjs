import { render, writeWav } from "./sim.mjs";
import { execSync } from "child_process";
const T = "/home/claude/haishan/rnbo/r2/takes", W = "/home/claude/r2lab/takes";
execSync(`mkdir -p ${W}`);
const jobs = [["01_night", { hour: 1, secs: 60 }], ["07_morning", { hour: 7, secs: 60 }], ["14_afternoon", { hour: 14, secs: 60 }], ["18_dusk", { hour: 18, secs: 60 }],
              ["wu_shichen_compressed", { hour: 11, hourF: 11.0, secs: 480, speed: 15 }]];
for (const [name, o] of jobs) {
  const t0 = Date.now(), r = render(o); writeWav(`${W}/R2_${name}.wav`, r.L, r.R, r.sr);
  execSync(`ffmpeg -loglevel error -y -i ${W}/R2_${name}.wav -codec:a libmp3lame -b:a 192k ${T}/R2_${name}.mp3`);
  console.log(name, ((Date.now() - t0) / 1000).toFixed(0) + "s", "breaths", r.breaths);
}
