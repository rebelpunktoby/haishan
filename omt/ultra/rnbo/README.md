# 風雨殿 · RNBO engine

`temple.codebox.txt` is the temple's sound engine for Max/RNBO: wind through slot-and-chamber voices (air first, tone above an onset speed, pitch bending with the flow) over the low A at 55 and 110 Hz, and rain on nine tuned glass bars of the A series, each drop ringing on through a few more bars. It uses plain arithmetic only, so it runs inside a single `codebox~`.

## Build it in Max (about two minutes)

1. New patcher → create an `rnbo~` object → open it.
2. Inside, create `codebox~`, paste the whole of `temple.codebox.txt`.
3. Add `out~ 1` and `out~ 2`; connect codebox outlet 1 → `out~ 1`, outlet 2 → `out~ 2`.
4. Outside: `rnbo~` → `live.gain~` → `ezdac~`. Turn audio on. The parameters (wind, gust, rain, season, sun, gain) show in the rnbo~ inspector; drag them to hear the building.

## Put it on the page

1. In the rnbo~ window: Export Sidebar → **Web Export** → choose a folder → Export.
2. Rename the exported `patch.export.json` to `temple.export.json` and put it in this folder (`omt/ultra/rnbo/`).
3. That's all. When the file is here, the page loads it on Play and the RNBO engine plays the wind and rain, driven by the same gusts, seasons, rain and sun as the picture. Without the file, the page keeps its own sketch engine.

| Parameter | Range | Meaning |
| --- | --- | --- |
| wind | 0–1 | wind through the active face |
| gust | 0–1 | gust strength (raises breath noise) |
| rain | 0–1 | rain intensity; heavier rain reaches higher bars |
| season | 0–3 | spring, summer, autumn, winter |
| sun | 0/1 | sun warms the shaded pedal chamber (+1.5 cents) |
| gain | 0–1 | output level |
