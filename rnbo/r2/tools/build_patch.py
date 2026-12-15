# build_patch.py — writes rnbo/r2/omt_r2.maxpat: the R2 patch, from the generated gen~ modules.
#
#   [v8 om.planner.js]  the brain (the web engine's rules), one outlet per module
#        │ messages
#   om.core ─┬────────────────────────────► om.stage ─► om.master ─► volume ─► ezdac~
#            └► om.room ──────────────────►    ▲                        └► om.meter, sfrecord~
#   om.texture, om.air, om.place ─────────────►┘
#   [p om.memory]  an empty slot: memory stays an open gate (author, Dec 2026)
#
# Every gen~ box embeds its module's code verbatim (gen/om.<name>.genexpr), so the patch is self-contained.

import json, os
HERE = os.path.dirname(os.path.abspath(__file__)); R2 = os.path.join(HERE, "..")
PMAP = json.load(open(os.path.join(R2, "gen", "params.json")))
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

def gen_box(name, x, y, w=150):
    code = open(os.path.join(R2, "gen", f"om.{name}.genexpr")).read()
    ins, outs = len(PMAP[name]["ins"]), len(PMAP[name]["outs"])
    gb, gl = [], []
    gb.append({"box": {"id": "obj-1", "maxclass": "codebox", "numinlets": ins, "numoutlets": outs, "outlettype": [""] * outs,
                       "patching_rect": [40, 80, 900, 560], "code": code, "fontface": 0, "fontsize": 11}})
    for i in range(ins):
        gb.append({"box": {"id": f"obj-in{i+1}", "maxclass": "newobj", "numinlets": 0, "numoutlets": 1, "outlettype": [""], "patching_rect": [40 + 70 * i, 30, 50, 22], "text": f"in {i+1}"}})
        gl.append({"patchline": {"source": [f"obj-in{i+1}", 0], "destination": ["obj-1", i]}})
    for i in range(outs):
        gb.append({"box": {"id": f"obj-out{i+1}", "maxclass": "newobj", "numinlets": 1, "numoutlets": 0, "patching_rect": [40 + 70 * i, 670, 50, 22], "text": f"out {i+1}"}})
        gl.append({"patchline": {"source": ["obj-1", i], "destination": [f"obj-out{i+1}", 0]}})
    patcher = {"fileversion": 1, "appversion": APP, "classnamespace": "dsp.gen", "rect": [60, 80, 1000, 760], "boxes": gb, "lines": gl}
    return box("newobj", [x, y, w, 22], f"gen~ @title om.{name}", max(1, ins), outs, ["signal"] * outs, patcher=patcher)

# ---------------------------------------------------------------- header
com("山海 OceanMountain · OMT Engine 聲境 — R2 (Max 9). The hour sets the breath; the breath fills the room; the room is the sound you hear.", 30, 14, 900, 20, 14)
com("1  Turn audio on (the speaker).   2  Click Begin.   3  Turn the knobs; they are the web page's Breath, Light and Room.   4  Day sweep plays 24 hours in 4 minutes.   5  Record a take: open, then toggle.", 30, 38, 1100, 20, 11)

# ---------------------------------------------------------------- the brain
planner = obj("v8 om.planner.js", 330, 300, 500, 1, 8, [""] * 8)
com("om.planner — the web engine's own rules: breath, conductor (each 時辰 a section: home · journey · return), answers, place. Sends each change to its module at its time.  R3 mappings of R1 inputs (sun, clock, 節氣).", 330, 268, 760, 20, 10)
begin_t = box("toggle", [30, 90, 24, 24], None, 1, 1, ["int"], parameter_enable=0)
com("Begin", 58, 92, 60)
sel = obj("sel 1 0", 30, 130, 60, 3, 3, ["bang", "bang", ""])
m_start, m_stop = msg("start", 30, 162), msg("stop", 90, 162)
wire(begin_t, 0, sel, 0); wire(sel, 0, m_start, 0); wire(sel, 1, m_stop, 0); wire(m_start, 0, planner, 0); wire(m_stop, 0, planner, 0)
dac_btn = box("ezdac~", [140, 84, 44, 44], None, 2, 0, None)
dsp = obj("dspstate~", 200, 92, 80, 1, 4, ["int", "float", "int", "int"])
lb = obj("loadbang", 200, 62, 60, 1, 1, ["bang"]); wire(lb, 0, dsp, 0)
psr = obj("prepend sr", 200, 124, 80, 1, 1, [""]); wire(dsp, 1, psr, 0); wire(psr, 0, planner, 0)

# knobs (the web page's three), defaults as the page's
def knob(label, x, lo, hi, init, name):
    d = box("dial", [x, 200, 40, 40], None, 1, 1, ["float"], size=float(hi - lo), min=float(lo), floatoutput=1, mult=1.0, parameter_enable=0)
    com(label, x - 4, 242, 70, 18, 10)
    lm = obj(f"loadmess {init}", x, 176, 70, 1, 1, [""]); wire(lm, 0, d, 0)
    nb = box("flonum", [x + 44, 210, 50, 22], None, 1, 2, ["", "bang"], format=6)
    pp = obj(f"prepend {name}", x, 262, 90, 1, 1, [""]); wire(d, 0, nb, 0); wire(d, 0, pp, 0); wire(pp, 0, planner, 0)
knob("Breath 4–20 s", 330, 4, 20, 10, "breath"); knob("Light", 450, 0, 100, 50, "light"); knob("Room", 570, 0, 100, 40, "room")
def tog(label, x, y, init, name):
    t = box("toggle", [x, y, 20, 20], None, 1, 1, ["int"], parameter_enable=0); com(label, x + 24, y, 120, 18, 10)
    lm = obj(f"loadmess {init}", x, y - 26, 70, 1, 1, [""]); wire(lm, 0, t, 0)
    pp = obj(f"prepend {name}", x, y + 26, 110, 1, 1, [""]); wire(t, 0, pp, 0); wire(pp, 0, planner, 0)
tog("Speakers (off = headphones)", 700, 120, 1, "speakers"); tog("Room voice", 700, 190, 1, "roomvoice"); tog("Place", 860, 190, 1, "environment"); tog("Day sweep (24 h in 4 min)", 860, 120, 0, "sweep")
for i, t in enumerate(["now", "travel 2027-03-20T06:00 19.43 -99.13", "place 19.43 -99.13", "seed 4242"]):
    m = msg(t, 1040, 90 + 30 * i); wire(m, 0, planner, 0)
com("Time travel is an alternative entry, never the main one: a date, time and place; the same link as the web plays the same moment.", 1040, 210, 300, 46, 10)
status = box("message", [330, 340, 520, 22], "status", 2, 1, [""])
ps = obj("prepend set", 860, 340, 80, 1, 1, [""]); wire(planner, 7, ps, 0); wire(ps, 0, status, 0)

# ---------------------------------------------------------------- the sound
Y = 420
mods = {}
labels = {
    "core": "om.core — the FM voices and drone (engine_core.js): the hour table, the season octave, the day chords. A bed.",
    "room": "om.room — the instrument: modes on A's natural series; walls move, glints with a cause; a little of the core rings it.",
    "texture": "om.texture — unison drift, an air bed on the day chord, the answering voice (by step, along the room's open partials).",
    "air": "om.air — breath-air: 2–8 kHz rising on each inhale.",
    "place": "om.place — wind, rain, water, insects, birds, city, room tone (1–2 at a time). Field recordings: an sfplay~ 2 into an element's inlet pair.",
    "stage": "om.stage — the light (tilt), the breath's level, place and air, the reverb that follows the sun.",
    "master": "om.master — lows centred, the low A's harmonics for small speakers, headroom, limiter, guard.",
}
pos = {"core": (30, Y), "room": (30, Y + 90), "texture": (330, Y), "air": (330, Y + 90), "place": (630, Y), "stage": (330, Y + 200), "master": (330, Y + 290)}
for i, name in enumerate(["core", "room", "texture", "air", "place", "stage", "master"]):
    x, y = pos[name]
    mods[name] = gen_box(name, x, y, 260 if name in ("stage", "master") else 220)
    com(labels[name], x, y + 26, 280 if name not in ("stage", "master") else 560, 46, 9)
    wire(planner, i, mods[name], 0)
c, r, t, a, p, s, mm = (mods[k] for k in ("core", "room", "texture", "air", "place", "stage", "master"))
wire(c, 0, r, 0); wire(c, 1, r, 1)
for src, base in ((c, 0), (r, 2), (t, 4), (a, 6), (p, 8)): wire(src, 0, s, base); wire(src, 1, s, base + 1)
wire(s, 0, mm, 0); wire(s, 1, mm, 1)
# volume, out, meter, recorder
volk = box("dial", [900, Y + 280, 40, 40], None, 1, 1, ["float"], size=60.0, min=-60.0, floatoutput=1, mult=1.0, parameter_enable=0)
com("Volume dB", 946, Y + 290, 80, 18, 10)
vlm = obj("loadmess -6", 900, Y + 254, 80, 1, 1, [""]); wire(vlm, 0, volk, 0)
dbt = obj("dbtoa", 900, Y + 326, 50, 1, 1, [""]); pk = obj("pack f 40", 900, Y + 352, 70, 2, 1, [""]); ln = obj("line~", 900, Y + 378, 50, 2, 2, ["signal", "bang"])
wire(volk, 0, dbt, 0); wire(dbt, 0, pk, 0); wire(pk, 0, ln, 0)
vl, vr = obj("*~", 330, Y + 360, 40, 2, 1, ["signal"]), obj("*~", 420, Y + 360, 40, 2, 1, ["signal"])
wire(mm, 0, vl, 0); wire(mm, 1, vr, 0); wire(ln, 0, vl, 1); wire(ln, 0, vr, 1)
dac = obj("dac~ 1 2", 330, Y + 420, 140, 2, 0, None); wire(vl, 0, dac, 0); wire(vr, 0, dac, 1)
ml, mr = box("meter~", [500, Y + 400, 80, 13], None, 1, 1, ["float"]), box("meter~", [500, Y + 416, 80, 13], None, 1, 1, ["float"])
wire(vl, 0, ml, 0); wire(vr, 0, mr, 0)
meter = gen_box("meter", 600, Y + 360, 160); wire(mm, 0, meter, 0); wire(mm, 1, meter, 1)
labels_m = ["LUFS momentary", "LUFS since start", "peak dBFS"]
for i in range(3):
    sn = obj("snapshot~ 250", 600 + 120 * i, Y + 392, 90, 2, 1, ["float"]); fb = box("flonum", [600 + 120 * i, Y + 420, 70, 22], None, 1, 2, ["", "bang"], format=6)
    wire(meter, i, sn, 0); wire(sn, 0, fb, 0); com(labels_m[i], 600 + 120 * i, Y + 446, 110, 18, 9)
rs = msg("reset $1", 600, Y + 472); cnt = obj("random 1000000", 600, Y + 500, 100, 2, 1, ["int"]); rb = box("button", [710, Y + 500, 20, 20], None, 1, 1, ["bang"])
com("reset the meter", 734, Y + 500, 100, 18, 9); wire(rb, 0, cnt, 0); wire(cnt, 0, rs, 0); wire(rs, 0, meter, 0)
# the recorder: two channels at the master, before the volume, so takes are comparable
op = msg("open om_take.wav", 30, Y + 400); rec_t = box("toggle", [30, Y + 430, 20, 20], None, 1, 1, ["int"], parameter_enable=0)
com("Record a take (before the volume): open, then toggle on; off to finish. Send it back with the hour.", 56, Y + 430, 250, 34, 10)
sfr = obj("sfrecord~ 2", 30, Y + 470, 90, 2, 1, ["signal"])
wire(op, 0, sfr, 0); wire(rec_t, 0, sfr, 0); wire(mm, 0, sfr, 0); wire(mm, 1, sfr, 1)

# ---------------------------------------------------------------- the open slot
mem_patch = {"fileversion": 1, "appversion": APP, "classnamespace": "box", "rect": [100, 100, 520, 200], "boxes": [
    {"box": {"id": "obj-1", "maxclass": "comment", "numinlets": 1, "numoutlets": 0, "patching_rect": [20, 20, 460, 80],
             "text": "om.memory — an open gate (author, Dec 2026). The engine does not recall or replay its own past. This slot stays empty until the author decides; nothing is connected here.", "fontsize": 12}}], "lines": []}
box("newobj", [1040, 300, 100, 22], "p om.memory", 0, 0, [], patcher=mem_patch)
com("Register: R1 measured (sun, clock, 節氣) · R2 tradition (時辰, 節氣 names) · R3 design (every mapping to sound) · R4 hypothesis (none sounds). No health claims: a way of listening, not medicine.", 30, Y + 540, 900, 20, 10)

pat = {"patcher": {"fileversion": 1, "appversion": APP, "classnamespace": "box", "rect": [40, 60, 1360, 1060], "openinpresentation": 0,
                   "default_fontsize": 12.0, "autosave": 0, "boxes": boxes, "lines": lines}}
json.dump(pat, open(os.path.join(R2, "omt_r2.maxpat"), "w"), indent=1, ensure_ascii=False)
print(f"wrote omt_r2.maxpat: {len(boxes)} boxes, {len(lines)} cords")
