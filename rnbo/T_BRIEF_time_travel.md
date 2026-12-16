# OMT Engine · Time Travel — Build Brief T0–T4

*OceanMountain 山海 · 聲境 — an extension that is not on the main page. Written 13 Dec 2026 for a Fable build run.*
*Working name: **Time Travel**. A possible Chinese name is **溯時**, but the naming is an open author gate.*

---

## 0. What this is, in one breath

A listener picks a **moment**: a date, a time and a place. The engine travels there. The sky is recomputed for that moment: true solar time, the 時辰, the 節氣, sunrise and sunset, and the moon (shown, never sounded). The room then rings that moment and flows forward from it in real time. The same moment always sounds the same.

Around this sits a **recall session**. Before travelling, the listener chooses a moment from their own life, then listens and lets whatever comes to mind arrive. Afterwards they can leave a short trace of what came up and what the sound meant to them.

> **The engine does not remember. The listener does.**
> Time travel recomputes the sky; it does not recall or replay the engine's past. Because of this the **memory gate stays open and untouched**, and `om.memory` remains an empty slot. The memory in this piece lives only in the person listening. [D]

### Rules carried over (non-negotiable)
- The main page `/circadian/` does not change. Time travel is a separate entry.
- `engine_core.js` is untouched. Delete `render_test.html` before any commit.
- **Nothing goes live until the author says "push" / "p".** Check the live site after every push.
- No health, therapy or consciousness-effect claims anywhere, including in the session wording. "A listening session", never "a treatment".
- Registers on every claim: **[M]** measured · **[T]** traditional · **[D]** design choice · **[H]** hypothesis.
- Open gates stay unresolved: memory/forgetting, the fifth component, the moon gate (shown, never sounded), the I Ching hexagram derivation, the reflective-vs-spacious lapse target.
- Wording is minimal and poetic. English and 繁中 are written separately, as two poems rather than translations.
- **Base:** `main` @ `1d0c5d2` (13 Dec, 12:00). This includes mix v6, the conductor, the R2 brief and the About text on the new form. **Fetch and rebase before every commit**, because other sessions edit this repo.

---

## 1. Audit — what the current engine already gives, and what blocks time travel

The audit was run against `main` @ `94a5c8d`. The sky checks are numbers computed with `sky.js` and compared with published values.

### Already right ✅
| Area | Finding | Check |
|---|---|---|
| `sky.js` is date-pure | Every function takes a `Date` plus a place, and nothing reads the clock, so any moment can be computed. | — |
| Solar terms | Computed from the sun's real longitude (`jieqiIndexOf(sunLongitude)`), not from a date table, so they are correct in any year. | Dec solstice 2026 → **21 Dec 20:49 UTC** (published 20:50) [M] |
| Past years | Low-precision Meeus is still accurate decades back. | Mar equinox 1975 → **21 Mar 05:54 UTC** (published ≈05:57) [M] |
| True solar time | `solarHours` = UTC + longitude + equation of time. **It needs no time zone and no daylight-saving history**, so solar time is the right default for travelling anywhere. | CDMX 13 Dec 2026: sunrise 07:01, sunset 17:59 local [M] |
| Moon | The phase is correct. | 24 Dec 2026 → full moon 望 [M] |
| Engine input | `engine.setMoment({hourF, riseH, setH, month, hour, jieqi})` already accepts any moment. | — |
| Randomness | The engine, room and env all use a seeded `rng`, **with one exception** (B2 below). | — |

### Blockers and bugs 🔧
| # | Where | Problem | Fix | Severity |
|---|---|---|---|---|
| **B1** | `engine_v3.js:91` | Seed = `Date.now()`, so the same moment sounds different on every visit. | Add a `seedFor(moment, place)` hash of the UTC minute plus lat/lon rounded to 0.1°. Pass it as `opts.seed` in travel mode only. The main page keeps its current behaviour. | blocks |
| **B2** | `env.js:134` | Field-recording choice uses `Math.random()`, which breaks determinism. | Use the env's seeded `rng` (`this.seed + b.index`). This is safe on the main page too. | blocks |
| **B3** | `app_v5.js` `momentNow()` / `pushClock()` / `drawClock()` | These read `new Date()` directly, and the 30 s/60 s timers always mean *now*. | Add one **virtual clock**: `clockNow() = travel ? T0 + (Date.now() − pressedAt) : new Date()`. Every `new Date()` used for sky or engine goes through it. Timers still tick in real time. | blocks |
| **B4** | `app_v5.js` `momentNow()`; `engine_v3.js` `leanOf()` | **Polar day and night are ignored.** `sunTimes` returns `polar: "night"` (Tromsø, 21 Dec), but the app passes `null` and `leanOf` falls back to 06:30/18:30, so a polar night sounds like a normal day. | **Author decision (13 Dec): sound it honestly.** In travel mode, take `day` from the **sun's altitude** rather than the sunrise/sunset times: night below −6.5°, full day above +10°, with a smoothstep blend between (see B4 spec). Polar night then keeps a faint dawn-without-sunrise at noon (Tromsø 21 Dec: sun at −3°). The midnight sun keeps a low, golden "evening" at midnight (Tromsø 21 Jun: sun at +3°) and never goes fully dark. The daily breath survives at every latitude. [M] altitude, [D] the mapping. Main page unchanged. | wrong sound |
| **B5** | `sky.js` `sunTimes()` | It uses the **browser's** calendar day (`getFullYear/getDate`), not the place's. Someone in CDMX travelling to Guangzhou late in the evening gets the previous day's sunrise. The audible effect is about one minute, but the displayed date can be wrong. | Use the place's solar day: shift by `lon/15` h before taking the date. | small |
| **B6** | `app_v5.js` clock mode | Clock mode uses the browser's `getHours()` and has no meaning for a place in another time zone. | **Travel mode is always 時辰 (solar).** Hide the clock-mode switch there and show solar time only. This removes the need for historical time zones entirely. [D] | design |
| — | `app_v5.js:91` `currentJieqi()` | Unused fixed-date table (dead code). | Leave it, or remove it in a separate cleanup. Do not touch it in this build. | none |


### B4 spec — honest polar light (audited 13 Dec)

**How it works.** Add `sunAltitude(date, lat, lon)` to `sky.js`, computed from the sun's declination and the solar hour angle. The app adds `alt` (degrees) and `rising` (true before solar noon) to the moment. `leanOf(m)` uses them **only when `m.alt` is present**, which means travel mode only, so the main page keeps its current code path.

```
day  = smoothstep(alt, −6.5°, +10°)
glow = exp(−(alt + 0.83°)² / (2·10.5²))     // the horizon glow is tied to the sun's height,
dawn = before solar noon ? glow : 0         //   not to sunrise and sunset times (which are null at the poles)
dusk = after solar noon  ? glow : 0         // width 10.5° fitted to the main page's dawn (built 13 Dec; first draft said 5°)
```

**Why these numbers [M]/[D].** A fit over latitudes 0–60° and solstice/equinox days matches the current sunrise/sunset curve with an **average gap of 0.04**. At ordinary places this is effectively the same sound. The largest gap (0.33) is at 60° N in winter, where the new curve is **darker**, because the sun really is that low. That gap is the honesty, not an error.

**What it sounds like (simulated).** Numbers are the sun's altitude, then `day` (0 = night, 1 = full day).

| Place | 00h | 06h | 09h | 12h | 15h | 18h | 21h |
|---|---|---|---|---|---|---|---|
| Tromsø, Dec | −44° · 0 | −22° · 0 | −8° · 0 | **−3° · 0.11** | −8° · 0 | −22° · 0 | −37° · 0 |
| Tromsø, Jun | **+3° · 0.62** | +22° · 1 | +37° · 1 | +44° · 1 | +37° · 1 | +22° · 1 | +8° · 0.97 |
| Svalbard, Dec | −35° · 0 | −23° · 0 | −15° · 0 | −12° · 0 | −15° · 0 | −23° · 0 | −31° · 0 |
| CDMX, Dec | −86° · 0 | −8° · 0 | +29° · 1 | +47° · 1 | +29° · 1 | −8° · 0 | −48° · 0 |

- **Tromsø in December:** night all day, but around noon a dawn glow rises and turns straight into a dusk glow, because the sun comes close to the horizon and sinks again. This is the piece's most beautiful moment, and it happens without the sun ever rising.
- **Tromsø in June:** never dark. Midnight is a low, golden 0.6.
- **Svalbard in December:** completely dark. The sun stays 12° below the horizon even at noon, which is honest.

**Also check:** the conductor's glint budget uses `lean.night` and `lean.deep`, so a polar night correctly gets the night budget all day. `deep` stays tied to the solar hour (22h–4h), so the night still has its deeper middle.

**Verdict:** the engine is **ready after fixes B1–B4**, which are small and local. B4 has been decided: honest polar light. B5 and B6 are folded into T1.

### Audit 2 — against the conductor (13 Dec, `main` @ `1d0c5d2`)

**B1–B6 are all still present, and all fixes still apply.** Current line references: seed `engine_v3.js:91`, `Math.random` `env.js:134`, the three `new Date()` defaults in `app_v5.js` (`momentNow` :112, `skyNow` :504, and through `drawClock` :512), engine created at `app_v5.js:311`, `leanOf` fallback `engine_v3.js:36`, `sunTimes` `sky.js:80`. `engine_core.js` is unchanged (last touched `f6db438`), and `render_test.html` is absent.

**The conductor is deterministic.** Its section seed comes from `opts.seed`, so the B1 seed also makes the form reproducible. It reads `m.hourF`, the solar hour, so it works for any travelled moment unchanged. ✅

**New findings for T2 (the glide). These matter: do not drive the glide by calling `setMoment()` quickly.**
| # | Where | What would happen | Fix |
|---|---|---|---|
| **C1** | `engine_v3.js` `setMoment()` :187 → `core.update(..., true)` + `refreshRoom()` | Every hour or month change in a glide **rebuilds the core and regenerates the room IR** (a 2–4 s stereo buffer with a 4 s crossfade). Ten changes in a 90 s glide means overlapping crossfades: CPU spikes on phones and possible smearing or clicks. | **The glide is a passage, not many moments.** Freeze the room during the glide by adding a `holdRoom` flag that `refreshRoom()` respects. Allow at most **one** core update at the glide's midpoint. Then call `setMoment(target, true)` **once** on arrival. |
| **C2** | `room.js` `conduct()` :~130 | Each section boundary crossed sets `pendingHome` and resets the glint budget, so a glide crossing 12+ sections jumps "home" almost every breath. That is the restless, form-less sound the conductor was built to remove. | **Conductor on hold during the glide** (it keeps its last section). On arrival it enters the target section fresh, so the **arrival is the new home**, with its "new hour" glint. |
| **C3** | `engine_v3.js` `tick()` :267 (12 s horizon) and `planOne()` | The engine plans **one breath at a time, up to 12 s ahead**, and breaths last 9–16 s. A change pushed from the app therefore reaches the sound up to a breath late, and a 90 s glide is only **6–10 breaths**. | **Write the glide in breaths, not seconds:** about 8 breaths out (Going) and about 5 back (Return). The engine should *ask* for the moment through an optional hook `engine.momentAt(t)` used in `planOne()`, instead of the app pushing it. The main page doesn't set the hook, so nothing changes there. |
| **C4** | `room.js` glints :200 (≥ 8 breaths apart) | Years-as-glints cannot use the room's glint path: 8 breaths apart allows about 1 glint per glide. | Make the **years** a small separate **passage voice** in `travel.js` (app layer), drawn from the room's open partials and spread along the glide curve, with at most 3 per breath. The room's glint is kept for the arrival. |
| **C5** | `SEASON_OCT` jump in `core.update` | A season change shifts the register by an octave in a single step. | The passage voice carries the octave **glissando** during the glide. The core only changes octave once, hidden at the midpoint, under the held breath. |

**Verdict 2:** **T0 and T1 can start now with no changes.** T2 needs C1–C5 designed in from the start. Without them the glide would be the noisiest moment of the piece.

---

## 2. The experience — a recall session in five movements

The engine already thinks in breaths and sections, so the session is written as form rather than as UI steps. Durations are defaults, and the listener can leave at any point.

| Movement | What the listener does | What the sound does | Length |
|---|---|---|---|
| **I · Here** 此時 | Sits and arrives. Then picks a moment (date, time, place) and, if they want, writes one word for it (kept on the device only). | The engine plays **now**, at their own place, exactly as on the main page. | ~2–3 min |
| **II · Going** 溯 | Closes their eyes. Nothing to do. | **The journey back.** The sky glides from now to the chosen moment and the wheel turns backwards. The breath slows toward stillness and the light (filter) closes. Hours pass as the harmony moving along the A-55 partials, seasons as the depth shifting octave. **Each year crossed is one soft glint**, so time feels like rain falling backwards (capped: above 24 years, one glint per *n* years). | 60–120 s |
| **III · There** 彼時 | Listens. Lets what comes come. | **Arrival:** the light opens, and the conductor plays the moment's **home** chord with a glint. Then the engine **flows forward in real time** from that moment (the virtual clock). The moon of that night appears on the wheel but is not sounded. | 10–20 min (sleep-timer options) |
| **IV · Return** 歸 | — | The glide runs forward to now, faster than the journey out, and lands on the present home chord. | 30–60 s |
| **V · Trace** 痕 | *Optional.* A few gentle questions (below). | Now, very quiet, fading out. | as long as they like |

**The trace (optional, on the device by default):**
1. What came to mind? (free text, or a voice note in a later version)
2. How clear was it? 1–7
3. How did it feel? (one tap: −3 … +3)
4. Was it from *that* moment, or from somewhere else?
5. What did the sound mean to you? (free text)

**Leaving:** a "return now" mark is always on screen. Tapping it jumps straight to IV and never cuts the sound abruptly.

**Care line** (in the reading, not as a warning box): *Moments can carry weight. You can return at any time.* / *時光有重量。隨時可歸。* A chosen date may be a loss, so the piece never asks the listener to go deeper and never interprets what they write. [D]

---

## 3. Why this is interesting — research grounding (all [H] for OMT)

- **Music as a memory hub.** Janata (2009) used fMRI to show that the dorsal medial prefrontal cortex tracks how strongly a familiar song from someone's past is tied to their own memories. The cues were pop songs from when participants were 8–18 years old. *Cerebral Cortex* 19(11):2579. [M for that study]
- **Music vs other sounds as cues.** Jakubowski & Eerola (2022) found that music brings back **fewer but more positive** memories than emotionally matched environmental sounds or words. Negative-sounding music still brought back mostly positive memories. *JARMAC*. [M for that study]
- **Natural sound and nostalgia.** Smalley et al. (2023) reported that adding natural sounds to a soundscape raised feelings of calm, awe and nostalgia. *J. Environmental Psychology* 89. [M for that study]
- **OMT's open question:** OMT is **neither a familiar song nor a recording of the past**. It is the *sky* of that moment (hour, season, light) rendered abstractly, half music and half place (wind, rain, city). Nobody has tested whether **a cue that is correct to the sky** supports recall differently from one that is wrong. **[H]**

### A pilot this makes possible (later, and only with the author's approval)
Within-person design. Each listener does two sessions on different days:
- **A · Their moment:** the sky they chose.
- **B · Another moment:** the same time of day, but a different season and year, chosen by the system, with the listener not told which session is which. They still pick their date; B secretly renders a shifted sky.

Measures: the number of memories, clarity, feeling and specificity from the trace, plus an optional smart-ring HRV record. Hypothesis [H]: sessions with the correct sky give more specific and more vivid recall.
This fits the existing pilot direction (*musical predictability and listener state*) and could become a portfolio piece for lab outreach. **Anything beyond the author testing it on themselves needs informed consent, and formal data from other people needs an institution's ethics review.** Section 6 (T4) covers this; this build only prepares the switch.

---

## 4. Sound design notes for the glide (the one genuinely new piece of music)

- **Direction is audible.** Going back: the answering voice's line **falls**, the breath lengthens, the air band closes. Coming home: the line rises and the breath returns. [D]
- **Hours are harmony, not ticks.** As `hourF` glides, the conductor's section changes pass by like chords seen from a train. No percussive "dot" or click sounds, as the author has asked. [D]
- **Seasons are depth.** The `SEASON_OCT` change from winter (octave down) to summer (octave up) is a slow **glissando of the room's register**, not a jump. [D]
- **Years are glints.** One glint per year crossed, taken from the room's open partials, spaced by the glide's curve: dense in the middle, sparse at the ends. [D]
- **Stillness at the turning point.** The last 5–8 s before arrival hold one breath with no rest and no answer, then the moment's home chord opens. [D]
- **Glide curve:** ease-in-out over wall-clock time. Long gaps (over 10 years) compress the years and keep the final day at a readable pace, so the last 20 s cover only the final 24 hours before the moment. [D]
- **Shortest path in the cycle:** hours and seasons are cyclic, so each takes its shortest way round. Only the *year* count is linear. [D]
- **Levels:** stay inside the v5 mix (−16 to −20 LUFS, limiter resting, no clicks). The glide must not trigger the limiter.
- **Weather:** default `defaultWeather()` as now. **Optional T3b:** the real weather of that day from a historical archive (e.g. Open-Meteo archive) feeds `setWeather()`. That would be [M] input but needs the network and a privacy note, so it is **off by default and asked about first**.

---

## 5. Entry, URL and page

- **Entry:** `/circadian/travel/` (a new small page sharing the engine files) **or** `/circadian/?at=…`. **Recommendation: `/circadian/travel/`**, so the main page's code paths cannot change by accident. It is linked from nowhere on the main page except, if the author wants, one quiet line in the About fold.
- **URL = the moment:** `?at=2019-08-14T21:30&lat=40.74&lon=-74.03`. The time is **local solar time at that place**, so no time zone is needed. The same URL gives the same sound, so a listener can *send someone a moment*. [D]
- **Privacy:** the place and moment are never stored on a server, matching the main page ("never stored"). A shared URL contains them by design, so the share button should say this in one line. Trace answers stay in `localStorage` with a "clear" option, wrapped in try/catch.
- **Picker:** date, solar time, and place (a short city list plus "my location" plus manual lat/lon). Range **1900–2100** (the Meeus precision limit, stated in the reading). No polar limit: the whole globe is allowed (B4).
- **Page look:** the same world as `/circadian/` (wheel, sky colours, poster type), with the wheel showing **two hands**: now (faint) and *there*. During the glide the *there* hand sweeps. The look is minimal and the reading is folded away.

---

## 6. Build phases

| Phase | Scope | Done when |
|---|---|---|
| **T0 · Fixes** | B1 seed helper (travel only), B2 seeded field choice, B3 virtual clock, B4 altitude-driven day (travel only), B5 place-day. | Main page sounds and looks identical (rendered before/after comparison). Travel moment renders are deterministic. |
| **T1 · Travel page** | `/circadian/travel/`, picker, URL parse/share, solar-only (B6), two-hand wheel, moon shown. | The page loads with no console errors on phone and desktop, and the URL round-trips. |
| **T2 · Journey and Return** | Glide as a passage (section 4 + C1–C5): `holdRoom`, the conductor on hold, the `engine.momentAt(t)` hook, and a passage voice in `travel.js` for years and the octave glissando. Written in breaths (about 8 out, about 5 back). One `setMoment(target, true)` on arrival. No change to `engine_core.js`. | Compressed renders of a 1-year, a 10-year and a 30-year journey pass the level, click and limiter checks, and the author listens. |
| **T3 · Session and Trace** | The five movements, timer integration, the "return now" mark, the care line, and the trace form saved locally. | A full 20-min session runs end to end, and the trace survives a reload. |
| **T3b · Real weather** *(optional, ask)* | Archive lookup → `setWeather()`, labelled [M]. | Off by default. Works offline-safe (falls back to defaults). |
| **T4 · Pilot switch** *(later, ask)* | Hidden `?pilot=1` mode: the A/B sky shift, an export of the trace as CSV for the author's own sessions. **No data leaves the device.** | Used by the author only until consent and ethics are in place. |

---

## 7. Tests every phase must pass

**Sky [M]**
- Dec solstice 2026 = 21 Dec ≈20:50 UTC (±5 min). Mar equinox 1975 ≈ 21 Mar 05:57 UTC (±10 min).
- CDMX 13 Dec 2026: sunrise ≈07:01, sunset ≈17:59 local (±3 min).
- Tromsø 21 Dec: night all day, with a faint twilight lift at solar noon (altitude ≈ −3°). Tromsø 21 Jun: day all day, with a low dip at midnight (≈ +3°). Neither should sound like an ordinary 06:30/18:30 day.
- A moment's 節氣 matches its sun longitude in 15° steps.

**Determinism**
- Render the same `?at=` twice offline → **identical audio hash**.
- Different place or time → different seed.

**Main page untouched**
- `/circadian/` before/after: same LUFS and same day-audit numbers (conductor tests in `rnbo/R2_BRIEF.md`).
- `git diff` shows **no change to `engine_core.js`**, and `render_test.html` has been deleted.

**Music (reuse the conductor day-audit)**
- During *There*, the conductor targets still hold: a return home in each 時辰, budgeted glints, answers mostly by step.
- Glide: no limiter action, no clicks (>4 kHz spike check), level within ±2 LU of the arrival.

**Listening files for the author**
- `TT_journey_1yr.mp3`, `TT_journey_10yr.mp3`, `TT_journey_30yr.mp3` (II plus the first minute of III)
- `TT_session_20min_compressed.mp3` (the whole session, with There compressed)

---

## 8. Open questions for the author — don't decide

1. ~~B4 polar~~: **decided, honest** (altitude-driven).
2. **Name:** Time Travel / 溯時 / something else?
3. **Entry:** `/circadian/travel/` (recommended) or a URL flag on the main page? A quiet link from the About fold, or no link at all?
4. **Real weather (T3b):** in, or keep the sky only?
5. **Trace:** text only, or a voice note too?
6. **Years as glints:** keep this as the year marker, or find another sign?
7. **Pilot (T4):** prepare the hidden switch now, or wait?
8. **Southern hemisphere:** keep the 節氣 as the sun's longitude everywhere (as now), or mirror the season's depth south of the equator?
9. **Picker:** clock time for listed cities (as built), or sun time only?

---

## Status — run 1 (13 Dec): T0 and T1 built, **committed locally, not pushed**

| Item | Built | Check |
|---|---|---|
| B1 seed | `seedFor(at, lat, lon)` in `travel/travel.js`: the seed is the link itself | Two visits to one link → identical breath plan. One minute later → a different plan. |
| B2 | `env.js` field choice uses the seeded `rng` | — (the manifest is empty today) |
| B3 virtual clock | The engine asks for the moment per breath through `engine.momentAt(t)`; the first breath is the moment itself; time then flows on the audio clock (pausing pauses the travelled time) | Same as B1 |
| B4 honest polar | `sunAltitude()` in `sky.js`; `leanOf()` uses `m.alt` only when present | Tromsø 21 Dec noon: day 0.11, dawn 0.98 (old code: day 1.00). Tromsø 21 Jun midnight: day 0.62. Svalbard Dec noon: day 0. |
| B5 place-day | `sunTimes(…, { placeDay: true })`; plus `dateFromSolar()` and `solarDayOf()` | Guangzhou seen from CDMX late evening → the right day |
| C1/C3 stubs | `engine.holdRoom`, `engine.momentAt` (unset on the main page) | — |
| Main page | Only version numbers changed (`engine_v3 ?v=7`, `env ?v=2`, `app_v5 ?v=32`) | Breath plans identical before/after for three test moments; levels identical; no console errors |
| T1 page | `/circadian/travel/` — picker, link, two-hand wheel, moon shown, EN/繁中, honest sky colour, pause / another moment / copy link | No console errors at 1280×800 and 390×844 |

**Three things that differ from the brief (author to confirm):**
1. **The picker takes clock time for listed cities** and converts it with the browser's own time-zone history (daylight saving included), because people remember clock time, not sun time. The link still carries solar time, so B6's goal holds. "Where I am" uses the device's zone; a typed latitude/longitude uses sun time. [D]
2. **Audio is not bit-identical** between two renders of the same seed on the *existing* engine (difference ≈ −100 dB, browser-level). The test is therefore "same breath plan", not "same audio hash". [M]
3. **The southern hemisphere** hears northern seasons (節氣 follow the sun's longitude: Sydney in June gets summer depth). The main page already does this. Left as is; see open question 8. [T]/[D]

---

## 9. Paste-prompt for Fable

```
You are building "Time Travel" for the OMT Engine (OceanMountain 山海 · 聲境) in the repo
rebelpunktoby/haishan (site oceanmountainlai.art, GitHub Pages behind Cloudflare).

Read first, in order: rnbo/T_BRIEF_time_travel.md (this brief), rnbo/R2_BRIEF.md,
circadian/sky.js, circadian/app_v5.js, circadian/engine_v3.js, circadian/room.js, circadian/env.js.

Base: main @ 1d0c5d2 or later (conductor and mix v6 are live). Fetch and rebase before every
commit — other sessions edit this repo.

Do phase T0 then T1 only in this run. Stop before T2 and report. B4 is decided: honest polar
light via sun altitude (see "B4 spec"), travel mode only. Read Audit 2 (C1–C5) so nothing in
T0/T1 blocks the T2 glide — e.g. add the engine.momentAt(t) hook and holdRoom flag as unused
stubs in T0 if that is cleaner, without changing the main page.
Hard rules:
- /circadian/ main page must not change in sound or look (prove with before/after renders).
- Do not modify engine_core.js. Delete render_test.html before committing.
- Never push live until the author says "push" or "p". After a push, check the live site.
- No health, therapy or consciousness-effect claims in any text.
- Tag claims [M]/[T]/[D]/[H]. Keep open author gates open; om.memory stays an empty slot.
- The author is a composer, not a programmer: report musically and briefly, with a table of
  what changed, the test results from section 7, and the open questions from section 8 you need answered.
```

---

*Sources: Janata 2009, Cerebral Cortex 19(11):2579–2594 (doi:10.1093/cercor/bhp008) · Jakubowski & Eerola 2022, JARMAC (doi:10.1016/j.jarmac.2021.09.002) · Smalley et al. 2023, J. Environmental Psychology 89:102060.*

---

## Status — run 2 (15 Dec): T2 built, checked against the main page, **merged and live on the author's "push"**

| Item | Built | Check |
|---|---|---|
| Going | One breath of here, 8 breaths out (the last one still: no rest, no answer), then `setMoment(target, true)` once. Breath lengthens 10 → 13, the light closes through the middle, the answering line falls. [D] | Arrives about 100 s after Travel. No console errors. |
| Return | "Return · 回來" button: 5 breaths back to now, the line rises, the breath returns. Lands on the present and keeps sounding. [D] | Lands on today's date, page state `here`, no errors. |
| C1 room | `holdRoom` on for the whole passage; core changes hour/season once, at the midpoint | — |
| C2 conductor | New unset engine field `passage`: conductor keeps its section, no rests; `{ still: true }` also quiets the answer. On arrival the section starts fresh (arrival = home). | Main page never sets it. |
| C3 breaths | The glide is asked breath by breath through `momentAt` (`askMoment` in `travel.js`) | — |
| C4 years | Passage voice in `travel.js`: soft sine glows (0.3 s rise) on the room's open partials, at most 3 a breath, dense in the middle; long gaps compress the years | No spike above 4 kHz (peak −28 dB or lower) |
| C5 register | One sine slides between the two seasons' octaves, only when they differ | — |
| Same link, same sound | On arrival the engine's and the room's generators restart from the link's seed | Two journeys from different "nows" (2022 and 2026) to the same link: identical breath plan after arrival |
| Levels | Takes recorded live from the page: 1 yr −15.4 LUFS, 10 yr −16.6, 30 yr −18.3; peaks −3.5 to −3.9 dBFS | Inside the mix range. **Limiter action not measured directly.** |
| Main page | `engine_core.js`, `room.js`, `index.html`, `app_v5.js` untouched; `engine_v3.js` gains 4 lines that do nothing unless `passage` is set | Before/after offline renders at 01, 07:30, 14, 18:12 (seed 4242, 45 s): breath plans identical, level identical to 0.001 dB, peaks identical. Page loads with no errors. |
| Arrival vs direct | — | Same link, 45 s: after a journey −22.8 LUFS, started directly −21.4 (within 1.4 LU). |
| Glide level | The passage voice adds no measurable level; the glide moves between the two moments' own levels (a winter night here peaks about 6 LU above a summer afternoon there). | The brief's "within ±2 LU of the arrival" cannot hold when the two moments differ by more than that. Left as is; author to judge by ear. |

**Not done / next:**
1. The author listens on the live page and answers the questions below.
2. The place layer (`env.js`) is not restarted on arrival, so wind/rain choices can differ slightly by journey; the breath plan does not.
3. Brief's "last 20 s cover only the final 24 hours" pacing is not built; the glide is one ease-in-out curve.
4. Within one hour of now there is no journey (here is already there).
5. T3 (session and trace) not started.

**New questions for the author:** Is 8 breaths (about 100 s) the right length before arriving, and should a shared link skip the journey? Button words 回來 / "Return", and the passage lines 往彼時 / 歸此刻: keep or rewrite? After Return, keep sounding now, or fade to silence?

---

## Status — run 3 (15 Dec): T3 built on branch `travel-t3`, **not merged, not live**

Defaults were used for the three questions left open after run 2; all are easy to change.

| Item | Built | Check |
|---|---|---|
| Stay | Picker gains "Stay · 停留": 10 min, 20 min (default) or Open. When There has lasted that long, the return begins by itself. Counted on the audio clock, so a pause does not eat it. [D] | Compressed session (25 s stay): Going → There → Return → Trace ran end to end, no errors. |
| Return now | "Return · 回來" stays on screen. Pressed on the way out, the journey arrives first and then turns home; the sound is never cut. [D] | Pressed at 20 s: arrived, then returned by itself. |
| Passage length | The passage is still written in breaths, but held near the same span: 8 out / 5 back by day, down to 5–6 out / 3 back at night, when a breath is long. (Run 2 at night took 155 s out and 100 s back; now about 115 s out.) [D] | Night test: arrival at about 115 s. |
| A word for it | Optional one-word field in the picker, saved only with the trace. | — |
| Trace 痕 | After the return: the present plays very quiet (40%), and five optional questions appear (what came to mind · how clear 1–7 · how it felt −3…+3 · that moment / somewhere else / not sure · what the sound meant). "Keep the trace" or "Let it go"; either one fades the sound out and brings the picker back on the visited moment. Nothing is interpreted. | Kept trace survives a reload; listed under About; "Clear all" removes it. |
| Storage | `localStorage` key `omt.travel.traces`, on the device only, try/catch, last 200 kept. Nothing is sent anywhere. | — |
| Care line | In About: "Moments can carry weight. You can return at any time." / 時光有重量。隨時可歸。 | — |
| Main page | No engine file changed in this run (only `travel/index.html` and `travel/travel.js`). | — |

**Not done:** Movement I as a 2–3 minute "here" before travelling (it is still one breath); voice-note trace; real weather (T3b); pilot switch (T4). The full 20-minute session was tested compressed, not at full length. On small phones the Travel button now sits just below the first screen.

**For the author:** all new 繁中 lines are first drafts in need of your voice: 停留 · 不設限 · 給那一刻一個字 · 痕 · 想起了什麼？ · 有多清楚？ · 感覺如何？ · 來自那一刻，還是別處？ · 那聲音，對你是什麼？ · 留下 / 不留 · 說不清 · 痕跡.

---

## Status — run B (15 Dec, evening): the answering voice and the four extras, on branch `engine-b`, **not merged, not live**

**Job 8 · the answering voice (main page and travel; `engine_v3.js` v10).** A leap past a fifth now folds back: the plain step if the leap was a double step, else the same partial an octave nearer; never onto the note just sung, so an octave leap with nowhere nearer to go stays a leap. [D]

| Day audit (January, 大雪) | leaps over a fifth | same note | steps 1–4 st | 5–7 st | everything else |
|---|---|---|---|---|---|
| seed 4242 | 11.7% → **4.1%** | 17.6% → 17.2% | 23% → 28% | 47% → 51% | identical, breath for breath (7,209) |
| seed 1001 | 11.2% → **3.7%** | 14.8% → 14.9% | 22% → 26% | 53% → 56% | identical (7,211) |
| seed 77 | 10.3% → **5.8%** | 17.9% → 18.1% | 23% → 25% | 49% → 51% | identical (7,153) |
| summer (seed 4242) | 0.7% → 0.4% | 19.1% → 19.0% | — | — | identical |

Only the answer's pitch changes (202–365 of about 1,100 answers a day); timing, level, walls, glints, returns home and the place layer are untouched. The 60 s takes at 07 and 14 are identical before and after (no fold falls inside them; difference −103 dB). **R2:** its planner bundles this file, so rebuild `om.planner.js` on `rnbo-r2` after the merge.

**Job 9 · Time Travel extras (`travel/` only).**

| Item | Built | Check |
|---|---|---|
| a · Here 此時 | Before the journey: about 2½ minutes of now, at the listener's own place (the device's time zone city, or "Where I am"), flowing as on the main page. "Go now · 現在就去" skips it: the passage begins with the next breath. The return lands at home too. [D] | Default opening holds `opening` for 150 s; skipped at 26 s, the passage was heard after the planned breaths; a 15 s opening ran on by itself. EN and 繁中, no errors. |
| b · Final-day pacing | Journeys over ten years: the years and the season are crossed before the last stretch (two breaths of eight; one when the passage is short), which holds only the final day. The year-glints follow. [D] | 30 years, 8 breaths: breath 6 already reads the moment's own day (within an hour); a 5-year journey is unchanged. |
| c · That day's weather (T3b) | **Off unless asked** (a box in the picker, with the privacy line). One request to Open-Meteo's archive (date, and place to 0.1°), 6 s limit; no record or no network → the sky alone, and the page says so. [M] the hourly record; [D] the mapping through `setWeather()`: wind → turbulence, rain → grain (a dry hour quiets the term's rain; rain brings it in any term, heavier comes further forward), cloud → brightness. Temperature is shown only. It arrives with the moment, follows the hours there, and leaves on the return. | Off: no request. On, 14 Aug 2019 15:30 CDMX: 23°, dry, wind 6 km/h, cloud 61%. Offline: falls back. A mock storm on a dry 節氣: rain comes forward. |
| d · Pilot switch (T4) | Hidden `?pilot=1`: each session is arm A (the chosen sky) or B (the same hour of day, the opposite season, 3–12 years away), balanced over the kept traces and shown nowhere; the page keeps showing the chosen moment. The arm and the sounded sky are written into the trace; "Export CSV" (pilot only) saves all traces as a file. Weather is off in pilot. No request is made. [H] | Full session: arm B sounded 23 Feb 2027 while the page read 14 Aug 2019; returned by itself; trace kept; CSV exported with quoting intact. Only the font hosts were contacted. |

**Not done / to know:**
1. The archive begins in 1940 and ends a few days before today; outside that the sky sounds alone.
2. Home is guessed from the device's time zone (27 cities). Elsewhere, Here plays at the destination's place unless "Where I am" is chosen.
3. With weather on, the same link no longer sounds the same as with it off (the seed is the same; the weather differs). The link does not carry the weather choice.
4. The pilot is for the author's own sessions only. Other listeners need informed consent, and formal data needs an ethics review (section 3).
5. New 繁中 lines are first drafts: 先在此刻。一會兒，自會啟程。 · 現在就去 · 那天的天氣 · 不問，就不查。問了，日期與地點會送到 Open-Meteo，僅此而已。 · 當時 · 無雨 · 實測 · 那天沒有天氣紀錄 · 只有天 · 試行 · 盲測 · 只留本機.

**For the author:** Is 2½ minutes the right Here? Should a shared link skip it? Keep weather out of the shared link, as built?
