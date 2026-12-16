# build_patch.py — writes temple_r1.maxpat: 風雨殿 in Max 9, from the generated gen~ modules.
#
#   [v8 om.temple.planner.js]  the brain (the page's own rules), one outlet per module
#        │ messages
#   temple.pedal ─┐
#   temple.faces ─┼─► temple.room ─► temple.master ─► volume ─► dac~
#   temple.glass ─┤                                    └► temple.meter, sfrecord~
#   temple.air ───┘
#   [r temple.wind.kmh] [r temple.rain.mmh] [r temple.light]  named, empty: the future site's sensors
#
# Every gen~ box embeds its module's code verbatim (gen/temple.<name>.genexpr), so the patch is self-contained.
import json, os
HERE = os.path.dirname(os.path.abspath(__file__)); T = os.path.join(HERE, "..")
PMAP = json.load(open(os.path.join(T, "gen", "params.json")))
APP = {"major": 9, "minor": 1, "revision": 4, "architecture": "x64", "modernui": 1}
boxes, lines, n = [], [], [0]
def box(maxclass, rect, text=None, ins=1, outs=0, otypes=None, **kw):
    n[0] += 1; bid = f"obj-{n[0]}"
    b = {"id": bid, "maxclass": maxclass, "numinlets": ins, "numoutlets": outs, "patching_rect": rect}
    if otypes is not None: b["outlettype"] = otypes
    if text is not None: b["text"] = text
    b.update(kw); boxes.append({"box": b}); return bid
def obj(text, x, y, w, ins, outs, otypes, **kw):
    if text.startswith("prepend"): ins = 2
    return box("newobj", [x, y, w, 22], text, ins, outs, otypes, **kw)
def msg(text, x, y, w=None): return box("message", [x, y, w or max(40, 7 * len(text) + 16), 22], text, 2, 1, [""])
def com(text, x, y, w, h=20, size=12, **kw): return box("comment", [x, y, w, h], text, 1, 0, None, fontsize=size, **kw)
def wire(a, ao, b, bi): lines.append({"patchline": {"source": [a, ao], "destination": [b, bi]}})
def gen_box(name, x, y, w=170):
    code = open(os.path.join(T, "gen", f"temple.{name}.genexpr")).read()
    ins, outs = len(PMAP[name]["ins"]), len(PMAP[name]["outs"]); gb, gl = [], []
    gb.append({"box": {"id": "obj-1", "maxclass": "codebox", "numinlets": max(1, ins), "numoutlets": outs, "outlettype": [""] * outs,
                       "patching_rect": [40, 80, 900, 560], "code": code, "fontface": 0, "fontsize": 11}})
    for i in range(ins):
        gb.append({"box": {"id": f"obj-in{i+1}", "maxclass": "newobj", "numinlets": 0, "numoutlets": 1, "outlettype": [""], "patching_rect": [40 + 70 * i, 30, 50, 22], "text": f"in {i+1}"}})
        gl.append({"patchline": {"source": [f"obj-in{i+1}", 0], "destination": ["obj-1", i]}})
    for i in range(outs):
        gb.append({"box": {"id": f"obj-out{i+1}", "maxclass": "newobj", "numinlets": 1, "numoutlets": 0, "patching_rect": [40 + 70 * i, 670, 50, 22], "text": f"out {i+1}"}})
        gl.append({"patchline": {"source": ["obj-1", i], "destination": [f"obj-out{i+1}", 0]}})
    patcher = {"fileversion": 1, "appversion": APP, "classnamespace": "dsp.gen", "rect": [60, 80, 1000, 760], "boxes": gb, "lines": gl}
    return box("newobj", [x, y, w, 22], f"gen~ @title temple.{name}", max(1, ins), outs, ["signal"] * outs, patcher=patcher)

com("風雨殿 Temple of Wind and Rain · OMT Site 殿境 — R1 (Max 9). Wind, rain and sun play the building; this patch is its sound, by the page's own rules.", 30, 14, 1000, 20, 14)
com("1  Turn audio on (the speaker).   2  Click Begin.   3  Choose a scene, or leave the season and hour to the calendar and the clock.   4  Day sweep plays 24 hours in 4 minutes.   5  Record a take: open, then toggle.", 30, 38, 1200, 20, 11)

planner = obj("v8 om.temple.planner.js", 330, 300, 500, 1, 7, [""] * 7)
com("om.temple.planner — the page's own rules: the weather arc (long swells; wind leads, rain follows), gusts by the 時辰, the voice model, gathered drops choosing their bars. [D] mappings of [M] clock and [T] seasons.", 330, 268, 860, 20, 10)
begin_t = box("toggle", [30, 90, 24, 24], None, 1, 1, ["int"], parameter_enable=0); com("Begin", 58, 92, 60)
sel = obj("sel 1 0", 30, 130, 60, 3, 3, ["bang", "bang", ""]); m_start, m_stop = msg("start", 30, 162), msg("stop", 90, 162)
wire(begin_t, 0, sel, 0); wire(sel, 0, m_start, 0); wire(sel, 1, m_stop, 0); wire(m_start, 0, planner, 0); wire(m_stop, 0, planner, 0)
box("ezdac~", [140, 84, 44, 44], None, 2, 0, None)
dsp = obj("dspstate~", 200, 92, 80, 1, 4, ["int", "float", "int", "int"]); lb = obj("loadbang", 200, 62, 60, 1, 1, ["bang"]); wire(lb, 0, dsp, 0)
psr = obj("prepend sr", 200, 124, 80, 1, 1, [""]); wire(dsp, 1, psr, 0); wire(psr, 0, planner, 0)

com("Scenes (season, hour, rain, sun)", 330, 84, 260, 18, 10)
SCENES = [("spring dawn · 震 E", "season 0, hour 5.5, rainon 1, sunon 0"), ("summer noon · 巽 SE", "season 1, hour 12, rainon 1, sunon 1"),
          ("autumn dusk · 兌 W", "season 2, hour 18, rainon 1, sunon 1"), ("winter night · 乾 NW", "season 3, hour 1, rainon 0, sunon 0"), ("by the calendar and the clock", "season -1, hour -1")]
for i, (lab, t) in enumerate(SCENES):
    m = msg(t, 330, 104 + 26 * i, 250); com(lab, 586, 104 + 26 * i, 200, 18, 10); wire(m, 0, planner, 0)
def tog(label, x, y, init, name):
    t = box("toggle", [x, y, 20, 20], None, 1, 1, ["int"], parameter_enable=0); com(label, x + 24, y, 160, 18, 10)
    lm = obj(f"loadmess {init}", x, y - 26, 70, 1, 1, [""]); wire(lm, 0, t, 0)
    pp = obj(f"prepend {name}", x, y + 26, 110, 1, 1, [""]); wire(t, 0, pp, 0); wire(pp, 0, planner, 0)
tog("Rain", 820, 120, 1, "rainon"); tog("Sun (the slow beat on 110)", 940, 120, 1, "sunon"); tog("Day sweep (24 h in 4 min)", 820, 200, 0, "sweep")
sd = msg("seed 4242", 1000, 200); wire(sd, 0, planner, 0); com("a fixed seed repeats a performance", 1080, 200, 200, 18, 10)

# the future site: named, empty inputs. Send a number to one of these names and the rule's own swell steps aside. [H]
com("The future site — real sensors. Nothing sends to these names yet.", 1130, 84, 330, 18, 10)
SENS = [("temple.wind.kmh", "wind_kmh", "wind at the wall, km/h"), ("temple.rain.mmh", "rain_mmh", "rainfall, mm/h"), ("temple.light", "light", "sun on the south face, 0–1")]
for i, (rname, mname, lab) in enumerate(SENS):
    r = obj(f"r {rname}", 1130, 108 + 30 * i, 120, 0, 1, [""]); pp = obj(f"prepend {mname}", 1260, 108 + 30 * i, 120, 1, 1, [""]); com(lab, 1386, 108 + 30 * i, 180, 18, 10)
    wire(r, 0, pp, 0); wire(pp, 0, planner, 0)
so = msg("sensors 0", 1130, 200); wire(so, 0, planner, 0); com("back to the page's own weather", 1206, 200, 200, 18, 10)

status = box("message", [330, 340, 620, 22], "status", 2, 1, [""]); ps = obj("prepend set", 960, 340, 80, 1, 1, [""]); wire(planner, 6, ps, 0); wire(ps, 0, status, 0)

Y = 420; mods = {}
labels = {
    "pedal": "temple.pedal — the low A every wind face shares: 55 and 110 Hz, and the sun-warmed chamber beside 110 (離).",
    "faces": "temple.faces — the eight 八卦 faces: 震 E spring · 巽 SE summer · 兌 W autumn · 乾 NW winter play; 離 坤 坎 艮 stay quiet.",
    "glass": "temple.glass — the skywell's nine tuned bars: each gathered drop wakes a bar like a muted harp string. Many small swells, never a cymbal.",
    "air": "temple.air — the wind itself, parting around the building: a windward stream and a darker lee.",
    "room": "temple.room — this building's room: sympathetic strings (坎 N), the skywell shaft, the faces' first reflections, a tail the weather seals or opens.",
    "master": "temple.master — level, a 9 kHz ceiling, the page's compressor, a guard.",
}
pos = {"pedal": (30, Y), "faces": (330, Y), "glass": (630, Y), "air": (930, Y), "room": (330, Y + 110), "master": (330, Y + 210)}
ORDER = ["pedal", "faces", "glass", "air", "room", "master"]
for i, name in enumerate(ORDER):
    x, y = pos[name]; mods[name] = gen_box(name, x, y, 560 if name in ("room", "master") else 220)
    com(labels[name], x, y + 26, 560 if name in ("room", "master") else 280, 46, 9); wire(planner, i, mods[name], 0)
GRAPH = [("pedal", 0, "room", 0), ("pedal", 1, "room", 1), ("pedal", 2, "room", 2), ("faces", 0, "room", 3), ("faces", 1, "room", 4), ("faces", 2, "room", 5),
         ("glass", 0, "room", 6), ("glass", 1, "room", 7), ("glass", 2, "room", 8), ("air", 0, "room", 9), ("air", 1, "room", 10), ("room", 0, "master", 0), ("room", 1, "master", 1)]
for a, ao, b, bi in GRAPH: wire(mods[a], ao, mods[b], bi)
mm = mods["master"]
volk = box("dial", [960, Y + 200, 40, 40], None, 1, 1, ["float"], size=60.0, min=-60.0, floatoutput=1, mult=1.0, parameter_enable=0); com("Volume dB", 1006, Y + 210, 80, 18, 10)
vlm = obj("loadmess -6", 960, Y + 174, 80, 1, 1, [""]); wire(vlm, 0, volk, 0)
dbt = obj("dbtoa", 960, Y + 246, 50, 1, 1, [""]); pk = obj("pack f 40", 960, Y + 272, 70, 2, 1, [""]); ln = obj("line~", 960, Y + 298, 50, 2, 2, ["signal", "bang"])
wire(volk, 0, dbt, 0); wire(dbt, 0, pk, 0); wire(pk, 0, ln, 0)
vl, vr = obj("*~", 330, Y + 290, 40, 2, 1, ["signal"]), obj("*~", 420, Y + 290, 40, 2, 1, ["signal"])
wire(mm, 0, vl, 0); wire(mm, 1, vr, 0); wire(ln, 0, vl, 1); wire(ln, 0, vr, 1)
dac = obj("dac~ 1 2", 330, Y + 350, 140, 2, 0, None); wire(vl, 0, dac, 0); wire(vr, 0, dac, 1)
ml, mr = box("meter~", [500, Y + 330, 80, 13], None, 1, 1, ["float"]), box("meter~", [500, Y + 346, 80, 13], None, 1, 1, ["float"]); wire(vl, 0, ml, 0); wire(vr, 0, mr, 0)
meter = gen_box("meter", 600, Y + 290, 160); wire(mm, 0, meter, 0); wire(mm, 1, meter, 1)
for i, lab in enumerate(["LUFS momentary", "LUFS since start", "peak dBFS"]):
    sn = obj("snapshot~ 250", 600 + 120 * i, Y + 322, 90, 2, 1, ["float"]); fb = box("flonum", [600 + 120 * i, Y + 350, 70, 22], None, 1, 2, ["", "bang"], format=6)
    wire(meter, i, sn, 0); wire(sn, 0, fb, 0); com(lab, 600 + 120 * i, Y + 376, 110, 18, 9)
rs = msg("reset $1", 600, Y + 402); cnt = obj("random 1000000", 600, Y + 430, 100, 2, 1, ["int"]); rb = box("button", [710, Y + 430, 20, 20], None, 1, 1, ["bang"])
com("reset the meter", 734, Y + 430, 100, 18, 9); wire(rb, 0, cnt, 0); wire(cnt, 0, rs, 0); wire(rs, 0, meter, 0)
op = msg("open temple_take.wav", 30, Y + 330); rec_t = box("toggle", [30, Y + 360, 20, 20], None, 1, 1, ["int"], parameter_enable=0)
com("Record a take (before the volume): open, then toggle on; off to finish.", 56, Y + 360, 250, 34, 10)
sfr = obj("sfrecord~ 2", 30, Y + 400, 90, 2, 1, ["signal"]); wire(op, 0, sfr, 0); wire(rec_t, 0, sfr, 0); wire(mm, 0, sfr, 0); wire(mm, 1, sfr, 1)
com("Tier 3: the building is acoustic by default; this patch is its study and its voice where there is no building yet. Registers: [M] measured (clock) · [T] tradition (八卦 bearings, seasons, 時辰) · [D] design (every mapping to sound) · [H] hypothesis (sensor scaling). No health claims: a way of listening.", 30, Y + 470, 1200, 34, 10)
pat = {"patcher": {"fileversion": 1, "appversion": APP, "classnamespace": "box", "rect": [40, 60, 1600, 1000], "openinpresentation": 0, "default_fontsize": 12.0, "autosave": 0, "boxes": boxes, "lines": lines}}
json.dump(pat, open(os.path.join(T, "temple_r1.maxpat"), "w"), indent=1, ensure_ascii=False)
print(f"wrote temple_r1.maxpat: {len(boxes)} boxes, {len(lines)} cords")
