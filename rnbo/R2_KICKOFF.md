# R2 kickoff: paste this to Fable

You are building R2 of the OceanMountain Engine (山海 · 聲境) as a Max 9 / RNBO project.

Repo: `rebelpunktoby/haishan`. Work on a branch named `rnbo-r2`. Never push to `main`.

Read these first, in this order:
1. `omt/CONSTITUTION.md` — the ten articles. They bind every build and are never edited.
2. `rnbo/R2_BRIEF.md` — the build: rules, the sound to rebuild, the conductor, musical tests, deliverables, and open questions.
3. The web engine, as the reference behaviour. Read it and do not edit it: `circadian/engine_core.js`, `engine_v3.js`, `room.js`, `env.js`, `sky.js`, and `circadian/travel/travel.js`.

Then:
- Build the modules in the brief's order: seam, breath, core, conductor, room, air, place, master. Add a named, empty `om.memory` slot.
- Run the full-day planner simulation and the musical tests table. Report each number against its target.
- Run the self-check: parse every patch as JSON, check every cord, simulate each `.genexpr` at 01, 07, 14 and 18, then report LUFS, peaks, crest, layer shares and a click scan.
- Render four 60-second takes (01, 07, 14, 18) and one compressed 時辰 preview.
- Write `rnbo/r2/README.md` as the long-term manual described in the brief.

Do not decide the open questions at the end of the brief; list them for the author.

Send back:
- a short musical summary
- the takes
- anything that missed the web numbers, and why
- the 3–5 steps to hear it in Max 9
