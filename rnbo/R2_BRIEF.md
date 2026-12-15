# OMT R2: Max / RNBO build brief

Paste this whole file to the build session (Fable). It is the full context; nothing else needs explaining.

## Who and what

- **Author:** Haishan Lai (OceanMountain 山海). A composer, not a programmer. Keep every explanation musical and short.
- **Project:** OMT Engine 聲境, a generative room-sound that follows the sun, the hour (十二時辰) and the season (二十四節氣). It is live as a web page at oceanmountainlai.art/circadian/ (repo `rebelpunktoby/haishan`).
- **The spine:** sound · body · space (聲 · 身 · 空), with time (時) turning all three. *The hour sets the breath; the breath fills the room; the room is the sound you hear, and it holds you as you listen.*
- **This build:** **R2**, the Max/RNBO version of the sound, matching the web engine's **mix v6** (Dec 2026) and opening room for what the web cannot do. R1 is in `/rnbo/` (om_core.maxpat, om_core.genexpr, README.md). It has never been opened in Max, so R2 must be self-checking.

## Rules (do not break)

1. **Don't touch the web engine.** Don't change `circadian/engine_core.js`. Read it and `engine_v3.js`, `room.js`, `env.js` as the reference behaviour; don't edit them.
2. **Push only after the author says "push it".** Work on a branch (`rnbo-r2`). If a test page is used, delete it before any commit.
3. **Register discipline.** Label every rule as measured (R1), traditional-symbolic (R2), design choice (R3) or hypothesis (R4).
4. **No claims.** No health or therapeutic claims anywhere, including the README. The body enters through the breath, as a way of listening, not medicine.
5. **Gated items stay out.** The moon is shown, not sounded, and nothing listed as gated in the corpus (RIC v0.1.1 ledger) sounds unless the author approves.
6. **Max 9 vanilla.** No third-party externals; everything must also port to RNBO (codebox / gen~ / RNBO objects only in the sound path).
7. **Nothing plays without a cause.** No grid, no percussive dots or clicks. Dynamics are a gentle touch of the room.
8. **The constitution binds.** Read `omt/CONSTITUTION.md` first: the ten articles in the corpus wording, with what each asks of a build. It is never edited.

## The sound to rebuild (from the audit of web mix v6)

Signal order, as built and measured:

| Module | What it does | Key values |
|---|---|---|
| **om.seam** (params) | inputs from the web shell | hourF, month, jieqi, riseH, setH, light, breath, room, presence, weather{density, turbulence, brightness, grain}, seed |
| **om.breath** | one uneven breath clock; inhale · hold · exhale; rests | 9 s at midday → 16 s deep night; rest 1 in 5 at night, 1 in 3 in the deep hours (22–4) |
| **om.core** (bed) | the FM drone and voices of `engine_core.js`, as a bed | about −4 dB vs v5; sinks to 18% on rests |
| **om.conductor** (form) | each 時辰 is a section: a home (core + one partial of its own), a pool of 3–5 partials (the hour's colour), a journey out to a far point at mid-section and back along the same path, arriving home at the section's end (the cadence is a return); quarters follow the 時辰 (子丑寅 · 卯辰巳 · 午未申 · 酉戌亥); glints budgeted per section (day 5, night 2, deep 1) and spent only on causes: new hour, far point, bloom of the arc (day), return home | as in web `room.js` `conduct()` / `moveWall()`; walls every 6–8 breaths by day, 9–14 at night |
| **om.room** (the instrument) | modal bank on the natural harmonic series of A (110 Hz × season octave), pools by quarter of day, walls move every few breaths, glints only with a cause, sympathy from the core as colour, slow ping-pong trace for glints | pools as in `room.js` POOLS; natural tuning kept (7th −31 c, 11th −49 c, 13th +41 c); t60 1.4–9 s, low long, high short |
| **om.air** | breath-air: band 2–8 kHz rising on each inhale, about 12% on the exhale | about 33–36 dB below the total |
| **om.place** | wind, rain, water, insects, birds, far city, room tone, chosen by 節氣 and hour, 1–2 at a time; field-recording player with synthetic fallback | about +12 dB vs v5; soft top (6.5 kHz roll-off) |
| **om.master** | everything under 120 Hz centred (LR2 crossover, highs inverted, sums flat); the low A's 2nd/3rd harmonics carry its pitch on small speakers; headroom; ceiling 9 kHz; limiter for emergencies only; soft guard | target −16 (afternoon) to −20 (night) LUFS; crest 12–13 dB |

**Measured balance to hit** (the share of each layer in the total, 60 s renders):

| Hour | LUFS | core | room |
|---|---|---|---|
| 01 night | −19.9 | −3.4 dB | −5.4 dB |
| 07 morning | −19.2 | −3.0 | −5.0 |
| 14 afternoon | −16.8 | −3.1 | −3.5 |
| 18 dusk | −16.3 | −5.3 | −2.3 |

**The answering voice** sounds every 4–9 breaths, never on every breath. It moves by step along the partials the room holds open (folded into 200–700 Hz), rising through the first half of the 時辰 and falling through the second, with one leap allowed per phrase of five.

**What the audit found** (so you don't repeat it):
- **There was no form.** Before the conductor, a simulated day had 2,220 harmonic changes, no returns home, 1,556 glints and an answer on nearly every breath: maximal variety that sounded static. The conductor brought this down to about 300 changes, a return home in every 時辰, 39 glints with named causes, and answers moving mostly by step.
- **The room was inaudible.** In v5 the room's own voice was 57–62 dB under the core, because narrow resonators speak very softly and nothing made them up. v6 adds about +50 dB of make-up after the room and scales sympathy back by the same factor, or the core feeds the room into a runaway (at dusk 82.5 × 4 = 330 = 110 × 3).
- **The mix was squashed.** It ran at −8 to −11 LUFS. Keep headroom before the limiter.
- **There was no top end.** The whole mix went through one dark tone filter. Place sounds and breath-air sit after it.
- **The place layer ticked.** Its grains made faint ticks once lifted, so soften its top.

## Creative extensions for R2 (build as presets, off by default, labelled R3/R4)

1. **Threshold bloom (R3).** At sunrise and sunset the room opens its whole pool once, over 3–5 breaths, then settles. It's the day's bell without a strike.
2. **節氣 crossing (R3).** When the sun crosses 15°, the walls move twice in a row and one glint names the new term's colour.
3. **Breath from the body (R4, optional, mic off by default).** A breath detector (envelope of a close mic) can take over the breath clock, so the room follows the listener's real breath. Local only, nothing recorded or sent. This needs the author's approval before shipping.
4. **The room answers a player (R3).** For live improvisation with piano or flute, a mic or line in excites the room's modes directly (partial tracking, no note guessing), following the OMT Motion partials idea.
5. **Time travel (R3, alternative entry, never on the main page).** A listener picks a date, time and place, and the engine plays that moment: the sky recomputed, the seed taken from the date, so the same moment always sounds the same. This is a recomputation of the sky, not the engine remembering, so it does not touch the memory gate. Already built on the web at `/circadian/travel/` (`travel.js`: `?at=…&lat=…&lon=…`, seed from `seedFor(at, lat, lon)`). R2 should read the same link and use the same seed, so a moment sounds the same in both.
6. **Temple input slot (R4).** Named empty inputs for wind speed and direction, rain rate and light (sensors in the future 殿境), mapped to weather{…}, so the same patch can run inside the Temple.

## Musical tests (every build must pass these, not just level checks)

Run the planner over one simulated day (no audio needed: log every breath's decisions) and report:

| Test | Target (web v5 conductor) |
|---|---|
| Harmonic changes per 10 min | day 2–5, night about 1 |
| Returns home | 1 per 時辰, at its end |
| Glints | day ≤ 5 per 時辰, night 1–2, each with a named cause |
| Answers per 10 min | day 8–14, night 2–5 |
| Answer motion | leaps over a 5th ≤ 10%; repeated note ≤ 20% |
| Recurrence | recurring 4-step harmonic phrases ≥ 50% of the day |
| Shape | each 時辰 departs, reaches its far point near mid-section, retraces home |

Also render one compressed preview (a whole 時辰 in about 8 minutes, breath at real speed) so the author can hear the form.

## Deliverables

1. **`/rnbo/r2/`**, one Max project:
   - `omt_r2.maxpat` (top level: ezdac, the seam as UI, a day-sweep toggle that plays 24 h in about 4 min, a record-a-take button, and a level meter with an LUFS readout)
   - one abstraction per module (`om.breath`, `om.core`, `om.room`, `om.air`, `om.place`, `om.master`)
   - `.genexpr` text for every gen~/codebox
   - an `rnbo~` version of the sound path that exports to Web Audio, so it can replace the web renderer later
2. **`/rnbo/r2/README.md`**, the long-term manual for all OMT work. It should cover:
   - *Open and hear it* (5 steps)
   - *The spine* (sound · body · space, time turning them)
   - *Modules* (one paragraph each: what it does, its knobs, its register)
   - *The seam* (every param, range, unit, who sends it)
   - *Levels and targets* (the tables above)
   - *Presets* (characters, extensions)
   - *How to extend* (add a place sound, add a pool, add a sensor)
   - *Porting* (Max ↔ RNBO ↔ web)
   - *Tests* (below)
   - *What's open* (the author's gated questions, named, not answered)
3. **A self-check**, since nobody may open Max before you finish:
   - parse every `.maxpat` as JSON
   - check that every patch cord connects existing objects and outlets
   - simulate each `.genexpr` in Python or JS at four hours (01, 07, 14, 18)
   - report LUFS, peaks, crest, layer shares and a click scan against the tables above
   - deliver four 60 s WAV/MP3 takes rendered from the simulation

## What to send back

- A short musical summary (what you'll hear, what changed)
- The four takes
- Anything that couldn't match the web v6 numbers, and why
- The 3–5 steps the author should do in Max 9 to hear it

## Open questions to ask the author (don't decide)

- **Memory stays an open gate (author, Dec 2026).** The engine must not recall or replay its own past. Leave a named empty slot `om.memory` and nothing in it.

- R2 target: replace the web renderer via RNBO export, or stay a studio and performance instrument?
- **Core chord vs room colour, one hour apart.** The core chord changes at the clock quarters (00, 06, 12, 18, set in `engine_core.js`), but the room colour changes on 時辰 boundaries (05, 11, 17, 23), so the room leads by about an hour. Build both as a switch (`quarter_source`: `clock` | `shichen`), default to the web behaviour, and let the author choose by ear.
- Extension 3 (breath from the body): approve as an option, or keep it out?
- Field recordings: the author will record place sounds (balcony in Coyoacán: wind, rain, birds, city). What file format and length do they want?
