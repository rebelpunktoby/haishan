"""Generates the OMT RNBO voice (codebox~) and the Max harness patch from one template."""
import json, pathlib, uuid
OUT = pathlib.Path(__file__).resolve().parent.parent / 'src'

PARAMS = [  # name, default, min, max  (order = codebox inlet order = CONTRACT.md order)
 ('energy',0,0,1),('follow',0,0,1),('form',0,0,1),('still',0,0,1),('height',.5,0,1),('pan',0,-1,1),
 ('storm',0,0,1),('edge',.4,0,1),('room',.7,0,1),('pulse',80,4,200),('root',55,20,880),
 ('ground',1,0,1),('water',0,0,1),('fire',0,0,1),('wind',0,0,1),('level',1,0,1),('hit',0,0,100000000),('hitamt',.6,0,1)]
LAD = [[1,2,3,4,6,5,7,9,11,13],[2,3,4,6,5,10,9,7,14,11],[4,6,7,9,11,13,14,15,17,19],[16,24,32,40,28,36,44,52]]
STRK = [[4,6,8],[10,12,15,18],[14,18,22,26],[32,48]]
SGATE = [.12,.2,.45,.15]; DEC = [5,5,3,7]
NB = 6  # bed partials per world
VOICE = pathlib.Path(__file__).resolve().parent / 'voice.py'
exec(VOICE.read_text())


inlet_code = code('inlets'); param_code = code('params')
(OUT/'omt-voice.codebox.js').write_text(param_code)

# ---------- the Max patch: rnbo~ (params → codebox~ → out~) inside a harness that turns IAC CCs into parameters ----------
APP = {"major": 8, "minor": 6, "revision": 0, "architecture": "x64", "modernui": 1}
def box(id_, cls, text=None, rect=(0,0,100,22), ni=1, no=1, ot=None, **kw):
    b = {"id": id_, "maxclass": cls, "numinlets": ni, "numoutlets": no, "patching_rect": list(rect)}
    if ot is not None: b["outlettype"] = ot
    elif no: b["outlettype"] = [""] * no
    if text is not None: b["text"] = text
    b.update(kw); return {"box": b}
def line(s, so, d, di): return {"patchline": {"source": [s, so], "destination": [d, di]}}

# inside rnbo~
rb, rl = [], []
for k,(n,d,lo,hi) in enumerate(PARAMS):
    rb.append(box(f"p{k}", "newobj", f"param {n} @value {d} @min {lo} @max {hi}", (20 + (k % 6) * 150, 20 + (k // 6) * 36, 140, 22), ni=1, no=2))
    rl.append(line(f"p{k}", 0, "cb", k))
rb.append(box("cb", "codebox~", None, (20, 140, 900, 560), ni=len(PARAMS), no=2, ot=["signal", "signal"], code=inlet_code, fontface=0, fontsize=11.0))
rb.append(box("o1", "newobj", "out~ 1", (20, 720, 60, 22), ni=1, no=0))
rb.append(box("o2", "newobj", "out~ 2", (860, 720, 60, 22), ni=1, no=0))
rl += [line("cb", 0, "o1", 0), line("cb", 1, "o2", 0)]
rnbo_patcher = {"fileversion": 1, "appversion": APP, "classnamespace": "rnbo", "rect": [80, 80, 960, 780], "gridsize": [15, 15],
                "boxes": rb, "lines": rl}

ob, ol = [], []
y0 = 70
ob.append(box("title", "comment", "OMT instrument · harness — the Motion page (Chrome, ?midi=1, IAC Driver) plays rnbo~. Turn on audio with the speaker. Double-click rnbo~ to design. Export: see omt/rnbo/CONTRACT.md",
              (20, 15, 900, 34), ni=1, no=0, linecount=2))
CC = [  # cc, lo, hi, param
 (37,0,1,'energy'),(36,0,1,'follow'),(20,0,1,'form'),(24,0,1,'still'),(22,0,1,'height'),(23,-1,1,'pan'),
 (25,0,1,'storm'),(35,0,1,'edge'),(39,0,1,'room'),(40,40,140,'pulse'),(41,0,1,'level')]
for k,(cc,lo,hi,n) in enumerate(CC):
    x = 20 + k * 82
    ob.append(box(f"c{k}", "newobj", f"ctlin {cc} 1", (x, y0, 76, 22), ni=1, no=2))
    ob.append(box(f"s{k}", "newobj", f"scale 0 127 {float(lo)} {float(hi)}", (x, y0 + 30, 76, 22), ni=6, no=1))
    ob.append(box(f"q{k}", "newobj", f"prepend {n}", (x, y0 + 60, 76, 22), ni=1, no=1))
    ol += [line(f"c{k}", 0, f"s{k}", 0), line(f"s{k}", 0, f"q{k}", 0), line(f"q{k}", 0, "rnbo", 0)]
# root from the page's tuning: CC 42 = A4 420–460 → A1
x = 20 + len(CC) * 82
ob += [box("cr", "newobj", "ctlin 42 1", (x, y0, 76, 22), ni=1, no=2), box("sr", "newobj", "scale 0 127 420. 460.", (x, y0 + 30, 76, 22), ni=6, no=1),
       box("dr", "newobj", "/ 8.", (x, y0 + 60, 40, 22), ni=2, no=1), box("qr", "newobj", "prepend root", (x, y0 + 90, 80, 22), ni=1, no=1)]
ol += [line("cr", 0, "sr", 0), line("sr", 0, "dr", 0), line("dr", 0, "qr", 0), line("qr", 0, "rnbo", 0)]
# worlds: CC 27 is a bitmask (土 1, 水 2, 火 4, 風 8); equal power across the worlds that are on
y1 = 210
ob.append(box("cw", "newobj", "ctlin 27 1", (20, y1, 76, 22), ni=1, no=2))
ob.append(box("tw", "newobj", "t i i i i i", (20, y1 + 30, 140, 22), ni=1, no=5))
ol += [line("cw", 0, "tw", 0)]
ob.append(box("nw", "newobj", "expr 1./sqrt(max(1, (($i1>>0)&1)+(($i1>>1)&1)+(($i1>>2)&1)+(($i1>>3)&1)))", (180, y1 + 30, 420, 22), ni=1, no=1))
ol.append(line("tw", 4, "nw", 0))
for w,n in enumerate(['ground','water','fire','wind']):
    x = 20 + w * 150
    ob.append(box(f"bw{w}", "newobj", f"expr (($i1>>{w})&1)*$f2", (x, y1 + 90, 130, 22), ni=2, no=1))
    ob.append(box(f"qw{w}", "newobj", f"prepend {n}", (x, y1 + 120, 100, 22), ni=1, no=1))
    ol += [line("tw", 3 - w, f"bw{w}", 0), line("nw", 0, f"bw{w}", 1), line(f"bw{w}", 0, f"qw{w}", 0), line(f"qw{w}", 0, "rnbo", 0)]
# strikes: the page plays a note on channel 3 per strike; velocity is the strength
y2 = 210
ob += [box("ni", "newobj", "notein 3", (660, y2, 70, 22), ni=1, no=2),
       box("sv", "newobj", "sel 0", (700, y2 + 30, 50, 22), ni=2, no=2),
       box("tv", "newobj", "t b f", (700, y2 + 60, 50, 22), ni=1, no=2),
       box("dv", "newobj", "/ 127.", (760, y2 + 90, 50, 22), ni=2, no=1),
       box("qa", "newobj", "prepend hitamt", (760, y2 + 120, 100, 22), ni=1, no=1),
       box("bt", "button", None, (620, y2 + 60, 24, 24), ni=1, no=1, ot=["bang"]),
       box("ct", "newobj", "counter", (660, y2 + 90, 70, 22), ni=3, no=4),
       box("qh", "newobj", "prepend hit", (660, y2 + 120, 80, 22), ni=1, no=1),
       box("cm2", "comment", "strike (or click)", (560, y2 + 90, 100, 20), ni=1, no=0)]
ol += [line("ni", 1, "sv", 0), line("sv", 1, "tv", 0), line("tv", 1, "dv", 0), line("dv", 0, "qa", 0), line("qa", 0, "rnbo", 0),
       line("tv", 0, "ct", 0), line("bt", 0, "ct", 0), line("ct", 0, "qh", 0), line("qh", 0, "rnbo", 0)]
# defaults on load, and a few hand controls for designing without the page
y3 = 390
ob += [box("lb", "newobj", "loadbang", (20, y3, 70, 22), ni=1, no=1, ot=["bang"]),
       box("df", "message", "root 55, pulse 80, ground 1, level 1, height 0.5, room 0.7, edge 0.4, hitamt 0.6", (20, y3 + 30, 520, 22), ni=2, no=1),
       box("cm3", "comment", "by hand: drag a number, then send it", (580, y3, 260, 20), ni=1, no=0)]
ol += [line("lb", 0, "df", 0), line("df", 0, "rnbo", 0)]
for k,n in enumerate(['energy','follow','form','still','storm']):
    x = 580 + k * 70
    ob += [box(f"fn{k}", "flonum", None, (x, y3 + 30, 60, 22), ni=1, no=2, ot=["", "bang"], minimum=0.0, maximum=1.0, format=6),
           box(f"fp{k}", "newobj", f"prepend {n}", (x, y3 + 60, 66, 22), ni=1, no=1)]
    ol += [line(f"fn{k}", 0, f"fp{k}", 0), line(f"fp{k}", 0, "rnbo", 0)]
y4 = 490
ob.append(box("rnbo", "newobj", "rnbo~", (20, y4, 300, 22), ni=1, no=3, ot=["signal", "signal", "list"],
              patcher=rnbo_patcher, rnboattrcache={}, varname="omt", saved_object_attributes={"optimization": "O1", "parameter_enable": 1, "uuid": str(uuid.uuid4())}))
ob.append(box("dac", "ezdac~", None, (20, y4 + 50, 45, 45), ni=2, no=0))
ob.append(box("cm4", "comment", "space: add your reverb between rnbo~ and the speaker for the Mac set (the site adds its own hall)", (90, y4 + 60, 520, 20), ni=1, no=0))
ol += [line("rnbo", 0, "dac", 0), line("rnbo", 1, "dac", 1)]
top = {"patcher": {"fileversion": 1, "appversion": APP, "classnamespace": "box", "rect": [60, 60, 980, 640], "gridsize": [15, 15],
                   "boxes": ob, "lines": ol}}
(OUT/'omt-instrument.maxpat').write_text(json.dumps(top, indent=1, ensure_ascii=False))
(OUT.parent/'.inlet-code.txt').unlink(missing_ok=True)
print(len(inlet_code.splitlines()), 'lines of codebox;', len(ob), 'boxes')
