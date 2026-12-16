# 風雨殿 Temple R1 · the Temple of Wind and Rain in Max 9

*Wind is the pad, rain is the melody, sun is the slow beat. The building is the instrument; this patch is its voice where there is no building yet.*

R1 is the Max version of the 風雨殿 page (oceanmountainlai.art/omt/ultra/). It is built the R2 way: **one brain** (the page's own rules, copied, not rewritten) and **gen~ modules** generated from the page's signal graph. The building stays acoustic by default; this is tier 3, a study and a performance instrument. Everything here is bound by `omt/CONSTITUTION.md`. No health claims: a way of listening.

Registers: **[M]** measured · **[T]** traditional · **[D]** design · **[H]** hypothesis.

## Open and hear it

1. Open `temple_r1.maxpat` in Max 9. Keep the folder together: the patch needs `om.temple.planner.js` beside it.
2. Turn audio on (the speaker icon).
3. Click **Begin**. With nothing else touched, the season follows the calendar and the hour follows the clock.
4. Click a **scene**: spring dawn, summer noon, autumn dusk, winter night. Or use the **Rain** and **Sun** toggles.
5. **Day sweep** plays 24 hours in 4 minutes.
6. To record a take: click `open temple_take.wav`, toggle record on, then off.

If nothing sounds: look in the Max console for `om.temple.planner: seed …` (the brain started) and check that audio is on.

## How it is built

```
[v8 om.temple.planner.js]  the brain: the page's rules, plus the cue sender
     │ one outlet per module: "name_k coef" + "name_t target" (a glide), or "name value"
temple.pedal ─┐
temple.faces ─┼─► temple.room ─► temple.master ─► volume ─► dac~
temple.glass ─┤                        ├─► temple.meter (LUFS)
temple.air ───┘                        └─► sfrecord~ (takes)
[r temple.wind.kmh] [r temple.rain.mmh] [r temple.light]   named, empty: the future site
```

| module | what it does | register |
|---|---|---|
| **om.temple.planner** | The weather arc (long swells of 60–110 s; wind leads, rain follows 16 s behind). Gusts that rise, hold and let go, more often and harder by the 時辰 (afternoon strongest, before dawn calmest). The voice model: breath leads tone. Gathered drops choosing their bars: harder rain reaches further (6 8 12 16, then 9 10 14, then 11 13), and the drops land in the order of their fall. | clock [M] · 時辰, seasons [T] · rules [D] |
| **temple.pedal** | The low A every wind face shares: 55 and 110 Hz. A third chamber sits 29 cents above 110, warmed by the sun (離, south): the slow beat. | [D] |
| **temple.faces** | The eight 八卦 faces. Four play their season's chord: 震 E spring (E4 A4 D5), 巽 SE summer (330 495 660 Hz), 兌 W autumn (F4 A4 C5), 乾 NW winter (440 550 770 Hz, with a shimmer at 771). Four stay quiet: 離 S light, 坤 SW entrance, 坎 N water out, 艮 NE silence. Each voice sits at its face's bearing, heard facing south. | bearings [T] · voicings [D], provisional |
| **temple.glass** | The skywell's nine tuned bars (partials 6 8 9 10 11 12 13 14 16 of A 55). A drop does not strike: it wakes the bar like a muted harp string, a swell of about 0.3 s and then mostly tail. Many small swells, never a cymbal: nothing above 2.7 kHz, and the bus is dark. Two notes can ring on a bar at once. Also the rain's soft bed. | [D] |
| **temple.air** | The wind itself, parting around the building: a brighter stream on the windward side, a darker one in the lee, leaning to the season's face. | [D] |
| **temple.room** | This building's room, not a hall. Sympathetic strings on the north side, fed by every voice and most by the glass. The skywell shaft (7 m, open to the sky: 41 ms there and back, half lost each turn). A first reflection from each playing face. A tail of about 1.8 s that rain and strong wind seal: darker, closer, more bass kept. Room modes sit beside the pedals (57.2 and 114.3 Hz), never on them. | [D]; dimensions from the Acoustic System |
| **temple.master** | Level, a 9 kHz ceiling, the page's compressor (the browser's curve), a guard. | curve [M] · timing [D] |
| **temple.meter** | K-weighted loudness and peak. R2's meter, unchanged. | [M] |

## The seam (messages to `om.temple.planner`)

| message | range | default | notes |
|---|---|---|---|
| `start` / `stop` | | | Begin |
| `season` | 0–3, or −1 | −1 | −1 follows the calendar (立春 · 立夏 · 立秋 · 立冬) [T] |
| `hour` | 0–24, or −1 | −1 | −1 follows the clock; the hour sets how the wind gusts |
| `rainon` / `sunon` | 0/1 | 1 | as the page's Rain and Sun |
| `sweep` | 0/1 | 0 | 24 h in 4 min |
| `seed` | int | time | a fixed seed repeats a performance |
| `sr` | Hz | from dspstate~ | the glide coefficients depend on it |
| `wind_kmh` | km/h | none | a real reading takes the place of the slow swell [H] |
| `rain_mmh` | mm/h | none | the same for rain [H] |
| `light` | 0–1 | none | sun on the south face: the warmed chamber's level [H] |
| `sensors 0` | | | back to the page's own weather |

Outlet 6 sends `status <時辰> <face> wind <km/h> gust <0–1> rain <0–1> <still | gathering | full | easing>`.

**The sensor inputs are named and empty.** Send a number to `temple.wind.kmh`, `temple.rain.mmh` or `temple.light` from anywhere in Max (a serial object, OSC, a slider) and it arrives. A sensor replaces the slow swell it measures; the gusts stay the rule's until someone calibrates on site. The scaling (8–38 km/h, 0–16 mm/h) is a hypothesis.

## What matched the page

- **The rules: byte for byte.** `tools/build_planner.mjs` cuts the rule code and the season table out of `omt/ultra/index.html` and frames them with a clock, an hour and a seeded chance. The self-check compares them with the page each time. If the page's rules change, rebuild and Max follows.
- **Level.** The page in Chrome (summer, rain and sun on, 55 s): −12.6 dBFS RMS. This patch, simulated, three seeds, the same hour: −13.3 to −13.4. Peaks are lower here (−4.5 to −5.8 against −2.1): the browser's compressor overshoots more than this one.
- **The room's tail.** Octave by octave from 63 Hz to 4 kHz, the six-line tail is within 1.7 dB of the page's generated impulse as the browser plays it, open and sealed (`tools/fit_room.mjs`).
- **The glass.** The same swell, tail and partials as the page (the muted-harp glass of 15 December).

## Where it differs, on purpose

1. **Voices sit at their faces' bearings.** The page fans them out evenly. [D]
2. **The air parts in two streams.** The page pans one. [D]
3. **Two notes per bar at once.** The page has no limit; in a downpour a third note on one bar takes over the older one.
4. **The tail is six delay lines, not a convolution.** Same decay and colour, different grain.
5. **The compressor's timing is simpler** than the browser's. Same curve and make-up gain.
6. **The room is the one in pull request #20** (the room built from the building). If that room changes, change `build_room()` and rebuild.

## Takes (`takes/`)

Rendered from the gen~ code through the Max-style harness. A take recorded in Max should sound the same.

| take | scene | LUFS | peak dBFS | glass notes |
|---|---|---|---|---|
| `T1_spring_dawn` | 震 E, 05:30, rain | −13.8 | −5.3 | 129 |
| `T1_summer_noon` | 巽 SE, 12:00, rain and sun | −12.7 | −4.8 | 256 |
| `T1_autumn_dusk` | 兌 W, 18:00, rain and sun | −12.9 | −5.7 | 88 |
| `T1_winter_night` | 乾 NW, 01:00, dry, no sun | −15.1 | −6.4 | 0 |
| `T1_winter_day_compressed` | 乾 NW, 24 h in 4 min | −12.9 | −7.3 | 145 |

In every take the pedal carries the level (about −15 dB), the room follows (−17 to −20), and the season's chord sits 20 dB or more under the pedal. That is the page's balance. Whether the chord should come forward is a choice to make by ear.

## Tests

- **Self-check** (`node tools/selfcheck.mjs`, 52 checks, all pass): the patch parses; every cord joins real objects at real inlets and outlets; each gen~ box embeds its module byte for byte, translates, and has the declared inputs, outputs and params; each planner outlet reaches its module; the patch's signal graph is the harness's; the planner's rules are the page's; the sensor inputs exist, are named, reach the planner, and nothing sends to them.
- **A minute as Max would run it**: 44,790 messages, all to declared params, no errors, no NaN.
- **Not tested: Max itself.** Nothing here can open Max. The gen~ code runs in a translator that reads the same subset R2 uses.

## Tools (`tools/`)

| | |
|---|---|
| `build_gen.py` | writes `gen/temple.*.genexpr` and `gen/params.json` |
| `build_planner.mjs` | cuts the rules from the page and writes `om.temple.planner.js` |
| `build_patch.py` | writes `temple_r1.maxpat` |
| `fit_room.mjs` | compares the room's tail with the page's impulse; `--write` stores the level trim (`room_cal.json`) |
| `harness.mjs` | runs the planner as [v8] would, through the modules; renders a WAV |
| `takes.mjs` | renders the five takes (needs ffmpeg) |
| `selfcheck.mjs` | the checks above |
| `genexpr.mjs` | R2's translator: runs .genexpr outside Max |

After the page's rules change: `node tools/build_planner.mjs`. After the sound changes: `python3 tools/build_gen.py && node tools/build_planner.mjs && python3 tools/build_patch.py && node tools/selfcheck.mjs`.

## What's open (the author's)

- **The chord against the pedal.** It follows the page, and the page keeps the chord far under the pedal.
- **The physical engine.** `omt/ultra/rnbo/temple.codebox.txt` (engine v2) follows the Acoustic System: still air silent, voices entering at 12, 15, 18 and 22 km/h, shutters above 40. R1 follows the page instead, which always breathes a little. Which one the temple's Max voice should be is not decided here.
- **Sensors.** Which ones, where on the building, and how their numbers should scale.
- **Memory** stays an open gate, as in R2: nothing here recalls or replays its past.
