# 風雨殿 · RNBO engine

`temple.codebox.txt` is the temple's sound engine for Max/RNBO, version 2. It follows the Acoustic System v1.0 and the decisions of 14 December 2026. It uses plain arithmetic only, so it runs inside a single `codebox~`.

- **Still, dry air is silent.** Voices enter in turn as the wind rises: the pedal at 12 km/h, then the colour voices at 15, 18 and 22 km/h, each with a breath of air just before its tone.
- **A regulator** holds pressure near 45 Pa, so the voices hear at most about 31 km/h. Colour voices are open pipes and overblow to the octave in a strong gust. **Shutters close above 40 km/h** and the room falls quiet.
- **Pedal:** 55 Hz, plus two 110 Hz chambers, one shaded and one sunlit. `sundt` warms the sunlit one, giving a slow 0.1–0.5 Hz beat.
- **Shimmer** (twin strings, 1.56 Hz beat) is on the winter face only.
- **Rain** fills three weir tiers: harmonics 6 8 12 16 of 55 Hz, then 9 10 14, then 11 13, at most 12.5 drops a second. A gust shakes drops loose, and they land in order of their real fall times (0.35–0.86 s). Higher bars fall further and strike a little harder (+3.2 dB top to bottom). There is no strike: each drop swells its glass in over about 200 ms, like a muted harp string, and what you hear is mostly tail, ringing in the chord (3.4 s low to 2.0 s high). Only soft harmonic partials (2 and 3), no splash.
- **Room:** the engine now has the temple's own room, an octagon 9 m across and 7 m high. It has no echo or delay line, only what the building has. Two room modes sit at 57.2 and 114.3 Hz, beside the pedal notes and never on them, so the pedal blooms without booming; on a warm day (`drift`) the pedal moves closer to them and the bloom grows. Twenty-four sympathetic strings on the quiet north side, fixed in pitch and tuned a hair apart left and right, answer the chord: the glass wakes them fully and they ring on for 4–8 s after each drop, while the wind wakes them only as its pitch sweeps past. Rain wets the room, so the high strings die sooner and heavy rain does not smear. Closed shutters seal it: the bass stays in longer and everything sounds darker and closer. Sun (`sundt`) dries it and the ring lasts a little longer, and the room answers from the side opposite the season's face. In still air the room is silent, because it only ever answers a sound.
- **Pan** follows each face's bearing, with the listener facing south. The glass sits in the centre.
- **drift** shifts the air voices by 2.95 cents per °C, away from the face's reference temperature.

`gen.py` writes the codebox. `sim.py` turns it into JavaScript and renders a 56-second test: still air, rising wind, rain, then a storm with the shutters closed.

## Build it in Max (about two minutes)

1. New patcher → create an `rnbo~` object → open it.
2. Inside, create `codebox~`, paste the whole of `temple.codebox.txt`.
3. Add `out~ 1` and `out~ 2`; connect codebox outlet 1 → `out~ 1`, outlet 2 → `out~ 2`.
4. Outside: `rnbo~` → `live.gain~` → `ezdac~`. Turn audio on. The parameters (wind, gust, rain, season, sundt, drift, gain) show in the rnbo~ inspector; drag them to hear the building.

## Put it on the page

1. In the rnbo~ window: Export Sidebar → **Web Export** → choose a folder → Export.
2. Rename the exported `patch.export.json` to `temple.export.json` and put it in this folder (`omt/ultra/rnbo/`).
3. That's all. When the file is here, the page loads it on Play and the RNBO engine plays the wind and rain, driven by the same gusts, seasons, rain and sun as the picture. Without the file, the page keeps its own sketch engine.

| Parameter | Range | Meaning |
| --- | --- | --- |
| wind | 0–60 km/h | mean wind at the wall |
| gust | 0–1 | gust strength; a sharp gust shakes drops loose |
| rain | 0–20 mm/h | rainfall on the 0.31 m² collector |
| season | 0–3 | spring, summer, autumn, winter (face E, SE, W, NW) |
| sundt | 0–3 °C | how much warmer the sunlit 110 Hz chamber is than the shaded one |
| drift | −12–12 °C | air temperature against the face's reference |
| gain | 0–1 | output level |

The page drives `wind` at 8–38 km/h, `rain` at 0–16 mm/h and `sundt` at 0 or 1.5 °C. An export of the v1 engine (wind and rain 0–1) would clip to full wind and rain here, so export from this codebox.
