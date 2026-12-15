# OMT R2 · the OceanMountain Engine 聲境 in Max 9

*The hour sets the breath; the breath fills the room; the room is the sound you hear, and it holds you as you listen.*

R2 is the Max version of the web engine (oceanmountainlai.art/circadian/, mix v6). It makes **the same musical decisions as the web**, breath for breath, and plays them through gen~ modules that rebuild the web's sound. It is the manual for all OMT work from here on. Everything here is bound by `omt/CONSTITUTION.md`.

---

## Open and hear it

1. Open `omt_r2.maxpat` in Max 9 (keep the folder together: the patch needs `om.planner.js` beside it).
2. Turn audio on (the speaker icon).
3. Click **Begin**. The engine reads the sun and the 節氣 for Mexico City now (true solar time, 時辰 mode, as the web page).
4. Turn **Breath**, **Light**, **Room**: the web page's three knobs, same ranges, same defaults. **Volume** is the patch's own.
5. **Day sweep** plays the whole day in four minutes. To record a take: click `open om_take.wav`, toggle record on, then off. Send it back with the hour.

If nothing sounds: check the Max console for `om.planner: seed …` (the brain started) and that audio is on.

## The spine

Sound · body · space (聲 · 身 · 空), with time (時) turning all three.

| | what it is here | register |
|---|---|---|
| 時 time | true solar time, sunrise and sunset, the 節氣 at the place | R1 measured |
| 身 body | one uneven breath clock (9 s at midday → 16 s deep night) phrases everything; rests at night | R3 |
| 空 space | the room: modes on A's natural harmonic series, a reverb that opens by day and closes at night | R3 |
| 聲 sound | what the room rings; a little of the core rings it too | R3 |

Names from tradition (時辰, 節氣) are R2. No mapping is a claim about the body: this is a way of listening, not medicine.

## How it is built

```
[v8 om.planner.js]  the brain: the web engine's own planning code, unchanged, plus R2's cue sender
     │ one outlet per module: "name_k coef" + "name_t target" (a glide), or "name value"
om.core ──┬──────────────────────────► om.stage ──► om.master ──► volume ──► dac~
          └─► om.room ────────────────►     ▲                       ├─► om.meter (LUFS)
om.texture · om.air · om.place ────────────►┘                       └─► sfrecord~ (takes)
[p om.memory]  empty on purpose
```

**Why the brain is JavaScript.** The planner *is* the web engine (`circadian/engine_v3.js`, `room.js`, `env.js`, `engine_core.js`), run against a stand-in audio context that records every change it schedules as a *cue*. Nothing was rewritten, so R2 cannot drift from the web's rules. Rebuild it after any change to the web engine (see *Tools*).

**Why the sound is generated.** Each gen~ module is written by `tools/build_gen.py` from the web's signal graph, using the Web Audio formulas themselves (biquads with Q in dB, setTargetAtTime as a one-pole glide, Chrome's compressor). The patch embeds each module's code verbatim.

## Modules

| module | what it does | the planner moves | register |
|---|---|---|---|
| **om.planner** | breath clock; the moment (sun, 節氣, place); the conductor; the answering voice; which place sounds | knobs, toggles, `travel`, `place`, `sweep` | R1 inputs, R3 rules |
| **om.core** | four FM voices and the drone of `engine_core.js` (I Ching hour table, season octave, day chords), tanh, cross delay, presence, compressor. A bed, ≈ −4 dB | voice pitches, FM depth, envelopes, swell | R2 table, R3 sound |
| **om.room** | the instrument: 13 resonant modes on 110 Hz × season octave (natural tuning: 7th −31 c, 11th −49 c, 13th +41 c), t60 1.4–9 s; air rings them on the inhale; walls move; glints with a cause fall into a slow trace; sympathy from the core | mode weights, glints, flicker, sympathy | R3 |
| **om.texture** | unison drift on the carrier; an air bed tuned to the day chord; the answering voice (every 4–9 breaths, by step along the room's open partials, rising then falling through the 時辰) | pitches, levels | R3 |
| **om.air** | breath-air: 2–8 kHz rising on each inhale, ≈ 12% on the exhale | level | R3 |
| **om.place** | wind, rain, water, insects, birds, far city, room tone; 1–2 at a time by 節氣 and hour; synthesized; a field recording replaces an element (inlet pair per element) | element levels, rain/insect tuning, bird calls | R3 (names R2) |
| **om.stage** | core + room + texture → the light (tilt) → the breath's level, with place and air after the tilt → the reverb that follows the sun | tilt, breath, send/wet, reverb size and brightness | R3 |
| **om.master** | lows under 120 Hz centred; the low A's 2nd/3rd harmonics for small speakers; headroom; 9 kHz ceiling; limiter for emergencies; soft guard | headroom | R3 |
| **om.meter** | K-weighted loudness (BS.1770): momentary and since start; peak | — | R1 |
| **om.memory** | empty. Memory is an open gate (author, Dec 2026): the engine does not recall or replay its past | — | — |

**The conductor** (in the planner, from `room.js`): each 時辰 is a section with a home (root, fifth and one partial of its own), a pool of 3–5 partials (the hour's colour), a journey out to a far point at mid-section and back along the same path, arriving home as the section ends. Quarters follow the 時辰 (子丑寅 · 卯辰巳 · 午未申 · 酉戌亥). Glints are budgeted (day 5, night 2, deep 1) and spent only on a cause: new hour, far point, bloom, return home.

## The seam (messages to `om.planner`)

| message | range | default | notes |
|---|---|---|---|
| `start` / `stop` | | | Begin |
| `breath` | 4–20 | 10 | the knob; 10 is the hour's own pace |
| `light` | 0–100 | 50 | the tone's brightness |
| `room` | 0–100 | 40 | how much the reverb holds |
| `speakers` | 0/1 | 1 | 1: presence 0.5, voice spread capped (as the page); 0: headphones |
| `roomvoice` / `environment` | 0/1 | 1 | the room's modes; the place sounds |
| `place` | lat lon | 19.43 −99.13 | Mexico City |
| `sweep` | 0/1 | 0 | 24 h in 4 min |
| `travel` | `YYYY-MM-DDTHH:MM lat lon` | | true solar time at the place; same link, same seed, same sound as the web's `/circadian/travel/` |
| `now` | | | back from travel |
| `seed` | int | time | a fixed seed repeats a performance |
| `sr` | Hz | from dspstate~ | the glide coefficients depend on it |

Outlet 8 sends `status <時辰> <節氣> <solar time> breath <n> <move> <glint>` for the display.

## Levels and targets

Measured on the simulated patch (the gen~ code itself, see *Tests*), 60 s takes, January, 大雪, seed 1234 + hour, against the web engine rendered in Chrome with the same seed:

| hour | LUFS web → R2 | crest web → R2 (dB) | R2 shares: core / room / texture / place (dB) | web shares |
|---|---|---|---|---|
| 01 | −20.3 → −22.4 | 13.8 → 14.3 | −3.1 / −4.5 / −7.7 / −27.8 | −3.0 / −5.3 / −5.8 / −31.8 |
| 07 | −20.0 → −17.2 | 13.8 → 15.2 | −5.1 / −6.4 / −3.0 / −30.6 | −2.3 / −8.4 / −6.0 / −29.2 |
| 14 | −18.1 → −18.8 | 14.9 → 15.4 | −3.8 / −3.8 / −6.9 / −22.3 | −1.8 / −5.9 / −9.0 / −24.3 |
| 18 | −16.4 → −17.8 | 15.1 → 16.3 | −5.5 / −1.9 / −7.9 / −27.7 | −5.2 / −2.4 / −7.3 / −30.5 |

Peaks −3.8 to −9.7 dBFS; no NaN; click scan close to the web's. Each layer was checked on its own, module by module. What remains is the web's, not R2's (see *Why R2 and the web differ*).

## Why R2 and the web differ (and why it doesn't matter)

1. **The web's colours depend on the browser.** The conductor shuffles each 時辰's partials with `sort(() => r() − 0.5)`; how often a sort calls its comparator differs between Chrome, Safari, Node and Max. R2 installs one fixed sort (`src/fixedsort.js`), so it decides the same way in any host. With that sort pinned on both sides, a full simulated day matches the web **breath for breath (7,209 of 7,209)**. *For the web: a Fisher–Yates shuffle in `room.js` would make every browser agree.*
2. **The web's room modes ring a little under their average.** Its air is a 6-second loop, so each narrow mode catches a comb of noise lines and typically lands ~2.5 dB low. R2's air is continuous; its mode bank is trimmed 2.5 dB to match what you tuned by ear.
3. **Pure tones in a reverb are lucky or unlucky.** A noise-made reverb (the web's) and an FDN (R2's) both give a single sine a gain that depends on its exact pitch, ±5 dB. Noisy and many-partial sounds match within ~1 dB in every octave; the unison and answering tones vary by hour in both.
4. **Chrome rounds the voices' glides.** After an hour change, the sub and the FM's lower sideband drift slightly out of their exact 2 : 1 phase in Chrome, so the core's 137.5 Hz partial (at 14:00) lands anywhere within ±5 dB there. R2 keeps the lock.

## Presets and extensions

Built: **day sweep**, **time travel** (an alternative entry, never the main one), **seed** (a repeatable performance), **speakers/headphones**.

Not yet built, from the brief (each would be a preset, off by default): threshold bloom at sunrise and sunset (R3), the 節氣 crossing (R3), the room answering a player through a mic (R3), the Temple sensor slot (wind, rain, light → `weather`, R4), and breath from the body (R4, needs the author's approval). The planner already has the hook for all of them: `setWeather({density, turbulence, brightness, grain})` and the breath clock.

## How to extend

- **A place sound:** add an element to `circadian/env.js` GRAMMAR (the web gains it too), a voice to the place section of `tools/build_gen.py`, then rebuild both.
- **A field recording:** `sfplay~ 2` into the element's inlet pair on om.place (wind = 1–2, rain = 3–4, water 5–6, insects 7–8, birds 9–10, city 11–12, room tone 13–14). Its `e<n>_fld` level is already scheduled by the planner. (For the web: list it in `circadian/field/manifest.json`.)
- **A pool or a colour:** change `POOLS` in `circadian/room.js`. The web and R2 both follow.
- **A sensor:** send its values to the planner's weather hook (`setWeather`); see *Presets*.

## Tools (rnbo/r2/tools)

| | |
|---|---|
| `build_gen.py` | writes `gen/om.*.genexpr` and `gen/params.json` |
| `fit_reverb.py` | rebuilds the web's room impulse response exactly and fits the FDN to it (within ±1.1 dB per octave, night to noon) → `reverb_cal.json` |
| `build_planner.mjs` | bundles the web engine + capture + sky into `om.planner.js` (needs `npm i esbuild`) |
| `build_patch.py` | writes `omt_r2.maxpat` from the modules |
| `genexpr.mjs`, `sim.mjs` | run the .genexpr code outside Max; render the patch to WAV |
| `max_harness.mjs` | runs `om.planner.js` as Max's [v8] would, through the gen~ modules |
| `plan_day.mjs` | logs a day of decisions (for the musical tests) |
| `selfcheck.mjs` | checks the patch itself (below) |

After changing the web engine: `node build_planner.mjs`. After changing the sound: `python3 build_gen.py && python3 build_patch.py && node selfcheck.mjs`.

## Tests

**Self-check** (`node selfcheck.mjs`, 45 checks, all pass): the patch parses; every cord joins real objects at real inlets/outlets; each gen~ box embeds its module byte for byte, translates, and has the declared ins/outs; each planner outlet reaches its module; the patch's signal graph is the simulator's; om.memory is empty.

**Max protocol** (`node max_harness.mjs 60`): 1,118 messages a minute, all to declared params, no errors, no NaN. Also run with `--sweep` and `--travel`.

**Musical tests** (a whole simulated day with R2's fixed sort, no audio; seed 4242, January):

| test | target | R2 |
|---|---|---|
| harmonic changes per 10 min | day 2–5, night ≈ 1 | day 2.3–4.6, night 0.8–1.3 (309 a day) |
| returns home | 1 per 時辰, at its end | 1 per 時辰 (卯 2) |
| glints | day ≤ 5 per 時辰, night 1–2, each with a cause | 36 a day, all with causes |
| answers per 10 min | day 8–14, night 2–5 | day 8.6–13.6, night 2.5–3.7 (卯 6.0, 戌 5.0) |
| answer motion | leaps over a 5th ≤ 10%, repeats ≤ 20% | **12%** (over by 2), 17% |
| recurrence | recurring 4-step phrases ≥ 50% | 54% |
| shape | depart, far point mid-section, retrace home | the compressed 午時: new · bloom · depart · depart · far ✦ · bloom · return · return · home ✦ |

The leaps come from the web's own answering rule meeting the colours this sort picks (Chrome's sort gives 9% on the same seed). R2 follows the web, so the fix, if wanted, is in `engine_v3.js` `chooseAnswer` (for example, fold a leap back by an octave when it passes a fifth).

## Takes (rnbo/r2/takes)

`R2_01_night`, `R2_07_morning`, `R2_14_afternoon`, `R2_18_dusk` (60 s each), and `R2_wu_shichen_compressed` (午時, two hours of sky in 8 minutes, the breath at real speed). Rendered from the gen~ code by the simulator; a take recorded in Max should sound the same.

## Porting

- **Max ↔ RNBO.** The sound path is GenExpr, which RNBO's codebox~ shares; RNBO declares parameters and state differently (`@param`, `@state`), so each module's declarations need a mechanical rewrite. **Not done yet:** nothing here can compile RNBO to verify it, and whether R2 should replace the web renderer is the author's open question.
- **The brain** runs anywhere JavaScript does: Max's [v8], the browser, Node. A web page using an RNBO export would keep the planner as is and send the same cues.

## What's open (the author's, not decided here)

- **Memory** stays an open gate; `om.memory` is the empty slot.
- **R2's role:** replace the web renderer via RNBO, or stay a studio and performance instrument?
- **Breath from the body** (a mic following the listener's breath): approve as an option, or keep it out?
- **Field recordings** (balcony in Coyoacán: wind, rain, birds, city): format and length.
- **Core chord vs room colour, an hour apart:** the core's chord turns at 00/06/12/18, the room's colours at 05/11/17/23. R2 keeps the web's behaviour; a switch is easy once you choose by ear.
- **The web's shuffle:** fix it in `room.js` so every browser plays the same colours?
