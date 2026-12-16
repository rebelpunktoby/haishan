# 風雨殿 RNBO engine v2 — follows Acoustic System v1.0 and the decisions of 2026-12-14.
# Scalar state only (no arrays, no operators), so the code pastes into one codebox~.
import math

SEAS = [[329.63, 440.0, 587.33], [330.0, 495.0, 660.0], [349.23, 440.0, 523.25], [440.0, 550.0, 770.0]]
SEAS_DB = [-1.9, 0.0, -1.9, 0.0]          # spring and autumn leave the A series, so they play softer
FACE_PAN = [-0.7, -0.35, 0.7, 0.5]        # listener faces south (離): 震 E left, 巽 SE left-centre, 兌 W right, 乾 NW right
ONSETS = [15.0, 18.0, 22.0]               # km/h at the wall, per colour voice (pedal 12)
GL = [6, 8, 9, 10, 11, 12, 13, 14, 16]
FALL = [0.6 + 0.375 * i for i in range(9)]  # m
TIER = {6: 0, 8: 0, 12: 0, 16: 0, 9: 1, 10: 1, 14: 1, 11: 2, 13: 2}
CAP = [0.065, 0.100, 0.130]               # mL/s per nozzle, by tier
NB = [4, 3, 2]
VDROP = 0.0654                            # mL, a 5 mm drop
G = 9.81
VT = 9.09                                 # m/s, terminal speed of a 5 mm drop

def vimp(h):
    return VT * math.sqrt(1 - math.exp(-2 * G * h / VT ** 2))

E = [0.5 * 65.4e-6 * vimp(h) ** 2 for h in FALL]
AMP = [(e / E[0]) ** 0.25 for e in E]     # higher falls strike harder; softened to +3.2 dB so no bar jumps out
TFALL = [math.sqrt(2 * h / G) for h in FALL]
T60W = [3.4 - 1.4 * i / 8 for i in range(9)]  # wet, mounted ring [H], let ring long so the notes sit in the chord

L = []
w = L.append
w("// 風雨殿 · OMT Site — temple voices for RNBO (codebox~), v2")
w("// Follows Acoustic System v1.0 (2026-12-14). Wind in km/h at the wall; rain in mm/h.")
w("// Still, dry air is silent. Voices enter in turn: pedal 12, colour 15 / 18 / 22 km/h.")
w("// A regulator holds pressure near 45 Pa (31 km/h); shutters close above 40 km/h.")
w("// Rain is gathered in three tiers (6 8 12 16 / 9 10 14 / 11 13 of 55 Hz); higher falls strike harder.")
w("// Paste into one codebox~ inside rnbo~; out1 -> out~ 1, out2 -> out~ 2.")
w("")
w("@param({min: 0, max: 60}) wind = 20;")
w("@param({min: 0, max: 1}) gust = 0.2;")
w("@param({min: 0, max: 20}) rain = 0;")
w("@param({min: 0, max: 3, steps: 4}) season = 0;")
w("@param({min: 0, max: 3}) sundt = 1;")
w("@param({min: -12, max: 12}) drift = 0;")
w("@param({min: 0, max: 1}) gain = 0.5;")
w("")
w("@state seed = 12345;")
w("@state ctr = 0;")
w("@state uS = 0; @state gS = 0; @state rS = 0; @state shut = 0; @state gPrev = 0;")

V = []  # name, f, pan, kind ('p55','p110s','p110t','c'), season, onset, base amplitude, twin cents
V.append(("pa", 55.0, 0.0, "p55", -1, 12.0, 0.20, 0))
V.append(("pb", 110.0, -0.15, "p110s", -1, 12.0, 0.085, 0))   # shaded chamber
V.append(("pc", 110.0, 0.15, "p110t", -1, 12.0, 0.085, 0))    # sunlit chamber
for k, ch in enumerate(SEAS):
    for j, f in enumerate(ch):
        twin = 3.5 if (k == 3 and j == 2) else 0                # shimmer: winter face only
        amp = 0.05 * 10 ** (SEAS_DB[k] / 20) * (1 - 0.12 * j)
        V.append((f"c{k}{j}", f, FACE_PAN[k] + (j - 1) * 0.12, "c", k, ONSETS[j], amp, twin))
for v in V:
    n = v[0]
    w(f"@state {n}ph = 0; @state {n}ph2 = 0; @state {n}L = 0; @state {n}y1 = 0; @state {n}y2 = 0; @state {n}a1 = 0; @state {n}a2 = 0; @state {n}b = 0; @state {n}ob = 0;")
for i in range(9):
    for q in range(3):
        w(f"@state g{i}{q}y1 = 0; @state g{i}{q}y2 = 0; @state g{i}{q}a1 = 0; @state g{i}{q}a2 = 0;")
    w(f"@state d{i} = -1; @state tk{i} = 0; @state xs{i} = 0;")
w("@state rmr = 0; @state rka = 1; @state rkb = 1; @state rlL = 0; @state rlR = 0; @state dkL = 0; @state dkR = 0;")
w("@state m0y1 = 0; @state m0y2 = 0; @state m0a = 0; @state m0b = 0; @state m1y1 = 0; @state m1y2 = 0; @state m1a = 0; @state m1b = 0;")
for i in range(13):
    w(f"@state s{i}r = 0; @state s{i}la = 0; @state s{i}ra = 0; @state s{i}b = 0; @state s{i}l1 = 0; @state s{i}l2 = 0; @state s{i}r1 = 0; @state s{i}r2 = 0;")
w("")
w("function rnd() { seed = (seed * 16807) % 2147483647; return seed / 2147483647; }")
w("function bipolar() { return rnd() * 2 - 1; }")
w("function ramp(x, a, b) { let t = (x - a) / (b - a); if (t < 0) t = 0; if (t > 1) t = 1; return t * t * (3 - 2 * t); }")
w("")
w("let sr = samplerate();")
w("let twopi = 6.283185307179586;")
w("// wind at the wall, gusts as a share of the mean; smoothed")
w("let u = wind * (1 + 0.4 * (gust - 0.5));")
w("uS = uS + (u - uS) * (1 / (0.5 * sr));")
w("gS = gS + (gust - gS) * (1 / (0.15 * sr));")
w("rS = rS + (rain - rS) * (1 / (1.0 * sr));")
w("// shutters close above a 40 km/h mean and reopen below 36")
w("if (wind > 40) shut = shut + (1 - shut) * (1 / (0.8 * sr)); else if (wind < 36) shut = shut + (0 - shut) * (1 / (2.0 * sr));")
w("// the regulator flap holds pressure near 45 Pa, so the voices hear at most 31 km/h")
w("let ue = uS; if (ue > 31) ue = 31 + (ue - 31) * 0.15;")
w("let seasonI = floor(season + 0.5);")
w("let airC = drift * 2.95;   // air voices move 2.95 cents per degree away from the face's reference")
w("let outL = 0; let outR = 0;")
w("let recompute = 0;")
w("ctr = ctr + 1; if (ctr >= 64) { ctr = 0; recompute = 1; }")

for n, f, pan, kind, si, onset, amp, twin in V:
    ob_at = onset * 2.8                       # regime change (θ ≈ 14)
    bend = 10.0 if kind != "c" else 20.0      # pitch rises with pressure inside the lock window [H]
    act = "1" if si < 0 else f"(seasonI == {si} ? 1 : 0)"
    w(f"// {n}: {f} Hz, onset {onset:g} km/h")
    w("{")
    w(f"  let act = {act} * (1 - shut);")
    w(f"  let tone = ramp(ue, {onset:g}, {onset + 6:g});")
    w(f"  let air = ramp(ue, {onset - 4:g}, {onset + 2:g});   // a whisper of air just before the tone")
    w(f"  let tgt = act * {amp:.5f} * (0.35 * air + 0.65 * tone) * (0.6 + 0.4 * ramp(ue, {onset:g}, 31));")
    w(f"  let k = tgt > {n}L ? 1 / (2.5 * sr) : 1 / ((shut > 0.3 ? 0.8 : 6.0) * sr);   // shutters damp fast")
    w(f"  {n}L = {n}L + (tgt - {n}L) * k;")
    if kind == "c":
        w(f"  {n}ob = {n}ob + (ramp(ue, {ob_at:.1f}, {ob_at + 4:.1f}) - {n}ob) * (1 / (0.3 * sr));   // overblow to the octave")
    sun = " + 1200 * log2(1 + sundt / 586.3)" if kind == "p110t" else ""
    w(f"  let cents = airC + {bend:g} * ramp(ue, {onset:g}, 31) + 4 * bipolar() * gS * 0.02{sun};")
    w(f"  let f = {f} * pow(2, cents / 1200);")
    if kind == "c":
        w(f"  let fo = f * (1 + {n}ob);")
    else:
        w(f"  let fo = f;")
    w(f"  if (recompute == 1) {{ let r = exp(-3.14159265 * (fo / 24) / sr); {n}a1 = 2 * r * cos(twopi * fo / sr); {n}a2 = -r * r; {n}b = 1 - r; }}")
    w(f"  {n}ph = {n}ph + fo / sr; if ({n}ph >= 1) {n}ph = {n}ph - 1;")
    if kind == "p55":
        body = f"sin(twopi * {n}ph) + 0.12 * sin(twopi * 2 * {n}ph)   // near-pure chamber; a little 2nd harmonic helps small speakers"
    elif kind.startswith("p110"):
        body = f"sin(twopi * {n}ph) + 0.05 * sin(twopi * 2 * {n}ph)"
    else:
        body = f"sin(twopi * {n}ph) + 0.18 * sin(twopi * 2 * {n}ph) + 0.06 * sin(twopi * 3 * {n}ph)   // open pipe"
    if twin:
        w(f"  {n}ph2 = {n}ph2 + fo * pow(2, {twin} / 1200) / sr; if ({n}ph2 >= 1) {n}ph2 = {n}ph2 - 1;")
        body = body.split("//")[0].strip() + f" + 0.8 * sin(twopi * {n}ph2)   // twin string, 1.56 Hz beat"
    w(f"  let body = {body};")
    w(f"  let breath = (0.3 + 2.0 * gS) * (1 - 0.7 * tone) + 0.6 * {n}ob * (kind_c_placeholder);".replace(" * (kind_c_placeholder)", "" if kind == "c" else " * 0"))
    w(f"  let y = {n}b * bipolar() * breath * {2.0 if kind != 'c' else 5.0} + {n}a1 * {n}y1 + {n}a2 * {n}y2; {n}y2 = {n}y1; {n}y1 = y;")
    w(f"  let s = {n}L * (body * tone + y);")
    gl, gr = math.cos((pan + 1) * math.pi / 4), math.sin((pan + 1) * math.pi / 4)
    w(f"  outL = outL + s * {gl:.4f}; outR = outR + s * {gr:.4f};")
    w("}")

# rain
inflow = 0.31 / 3.6
w("// rain: inflow from a 0.31 m2 collector, shared by three weir tiers; each tier's nozzles drip at their cap")
w(f"let q = rS * {inflow:.6f};   // mL/s")
w(f"let q1 = q; if (q1 > {CAP[0] * NB[0]:.3f}) q1 = {CAP[0] * NB[0]:.3f};")
w(f"let q2 = q - q1; if (q2 < 0) q2 = 0; if (q2 > {CAP[1] * NB[1]:.3f}) q2 = {CAP[1] * NB[1]:.3f};")
w(f"let q3 = q - q1 - q2; if (q3 < 0) q3 = 0; if (q3 > {CAP[2] * NB[2]:.3f}) q3 = {CAP[2] * NB[2]:.3f};")
w(f"let pb1 = q1 / {VDROP} / {NB[0]} / sr; let pb2 = q2 / {VDROP} / {NB[1]} / sr; let pb3 = q3 / {VDROP} / {NB[2]} / sr;")
w("// a gust shakes several nozzles loose at once; drops land in order of their fall, low note first")
w("let shake = 0; if (gS > 0.5 && gPrev == 0) { shake = 1; gPrev = 1; } if (gS < 0.3) gPrev = 0;   // once per gust")
tmin = TFALL[0]
for i, m in enumerate(GL):
    t = TIER[m]
    pb = ["pb1", "pb2", "pb3"][t]
    qv = ["q1", "q2", "q3"][t]
    w(f"if (d{i} < 0 && rnd() < {pb}) d{i} = 0;")
    w(f"if (shake == 1 && d{i} < 0 && {qv} > 0 && rnd() < 0.5) d{i} = floor(sr * {TFALL[i] - tmin:.3f});")
for i, m in enumerate(GL):
    f = 55 * m
    pan = -0.25 + 0.5 * i / 8       # one central skywell: a narrow spread
    gl, gr = math.cos((pan + 1) * math.pi / 4), math.sin((pan + 1) * math.pi / 4)
    w(f"// glass bar {i}: {f} Hz (harmonic {m}), fall {FALL[i]:.3f} m, wet ring {T60W[i]:.2f} s")
    w("{")
    w(f"  let x = 0;")
    w(f"  if (d{i} == 0) {{ x = {AMP[i]:.3f} * (0.9 + 0.2 * rnd()); tk{i} = floor(sr * 0.004); d{i} = -1; }} else if (d{i} > 0) {{ d{i} = d{i} - 1; }}")
    w(f"  let ka = 1 - exp(-1 / (0.2 * sr)); xs{i} = xs{i} + (x - xs{i}) * ka; x = xs{i} * 0.2 * twopi * {f} * 0.2;   // no strike: the drop swells the glass in over ~200 ms; the sound is mostly tail")
    for q, (mul, tt, a) in enumerate([(1.0, T60W[i], 1.0), (2.0, T60W[i] * 0.35, 0.08), (3.0, T60W[i] * 0.18, 0.02)]):
        fq = f * mul
        if fq > 9000:
            continue
        w(f"  if (recompute == 1) {{ let r = pow(10, -3 / ({tt:.3f} * sr)); g{i}{q}a1 = 2 * r * cos(twopi * {fq:.3f} / sr); g{i}{q}a2 = -r * r; }}")
        w(f"  let y{q} = x * {a} * 0.1 * sin(twopi * {fq:.3f} / sr) + g{i}{q}a1 * g{i}{q}y1 + g{i}{q}a2 * g{i}{q}y2; g{i}{q}y2 = g{i}{q}y1; g{i}{q}y1 = y{q};")
    w(f"  let s = (y0 + y1 + y2) * 1.1;")
    w(f"  outL = outL + s * {gl:.4f}; outR = outR + s * {gr:.4f};")
    w("}")
# ---------- the room (Acoustic System §6): modes and strings only, so it stays scalar and cannot ring by itself ----------
CS = 343.0
ROOM_D, ROOM_H = 9.0, 7.0                 # upper target case: octagon 9 m across flats, 7 m high, about 470 m3
MODES = [3 * CS / (2 * ROOM_D), 6 * CS / (2 * ROOM_D)]   # 57.2 and 114.3 Hz: beside the pedals, never on them (decision J)
STR = [110.0, 165.0, 220.0, 330.0, 440.0, 495.0, 550.0, 660.0, 770.0, 880.0,   # A1 / A2 / E3 strings and the partials they answer
       587.33, 349.23, 523.25]                                                 # D2 and F2 strings: spring and autumn notes
SPREAD = 1.2                              # cents either side of the unison; left and right strings beat slowly
STR_G, MODE_G = 2.4, 1.5
w("// ---- the room: an octagon 9 m across and 7 m high. No delay lines, only what the building has:")
w("// two cross-room modes beside the pedals (57.2 and 114.3 Hz) and 24 sympathetic strings on the north side.")
w("// The strings are fixed in pitch. Glass wakes them fully; wind only as its pitch sweeps past.")
w("// Rain wets the surfaces (highs die sooner); shutters seal the ports (bass stays, the room darkens and comes closer);")
w("// sun dries and lengthens the ring; the room answers from the wall opposite the season's face.")
w("let wetS = ramp(rS, 0, 10);")
w("let sunW = ramp(sundt, 0, 3);")
w("let rin = (outL + outR) * 0.5;")
w("let rmL = 0; let rmR = 0;")
w("if (recompute == 1) {")
w("  rmr = exp(-6.9078 / ((2.2 + 1.0 * shut) * sr));   // sealed ports keep the bass in")
w("  let fd = 3200 - 1400 * wetS - 1500 * shut; rka = 1 - exp(-twopi * fd / sr);")
w("  let fo = 9000 - 7200 * shut; rkb = 1 - exp(-twopi * fo / sr);")
for i, f in enumerate(MODES):
    w(f"  m{i}a = 2 * rmr * cos(twopi * {f:.3f} / sr); m{i}b = (1 - rmr) * 2 * sin(twopi * {f:.3f} / sr);")
for i, f in enumerate(STR):
    T0 = 8.0 * (110.0 / f) ** (1 / 3)
    hw = min(1.0, f / 880.0)
    fl, fr = f * 2 ** (-SPREAD / 1200), f * 2 ** (SPREAD / 1200)
    w(f"  s{i}r = exp(-6.9078 / ({T0:.3f} * (1 + 0.15 * sunW) * (1 - {0.45 * hw:.3f} * wetS) * sr));   // {f:g} Hz, dry ring {T0:.1f} s")
    w(f"  s{i}la = 2 * s{i}r * cos(twopi * {fl:.4f} / sr); s{i}ra = 2 * s{i}r * cos(twopi * {fr:.4f} / sr); s{i}b = (1 - s{i}r) * 2 * sin(twopi * {f:.3f} / sr);")
w("}")
for i, f in enumerate(MODES):
    w(f"// room mode {f:.1f} Hz")
    w(f"{{ let y = m{i}b * rin + m{i}a * m{i}y1 - rmr * rmr * m{i}y2; m{i}y2 = m{i}y1; m{i}y1 = y; let o = y * {MODE_G} * (0.6 + 0.4 * shut); rmL = rmL + o; rmR = rmR + o; }}")
for i, f in enumerate(STR):
    g = STR_G * (f / 440.0) ** 0.3 * (0.5 if f < 300 else 1.0)   # the glass partials speak most; the pedal octave is kept low so it cannot boom
    w(f"// strings answering {f:g} Hz, {SPREAD} cents either side")
    for side in ("l", "r"):
        tgt = "rmL" if side == "l" else "rmR"
        w(f"{{ let y = s{i}b * rin + s{i}{side}a * s{i}{side}1 - s{i}r * s{i}r * s{i}{side}2; s{i}{side}2 = s{i}{side}1; s{i}{side}1 = y; {tgt} = {tgt} + y * {g:.4f}; }}")
w("// soffit and wet air take the top off the room's answer")
w("rlL = rlL + (rmL - rlL) * rka; rlR = rlR + (rmR - rlR) * rka;")
w(f"let fp = seasonI == 0 ? {FACE_PAN[0]} : (seasonI == 1 ? {FACE_PAN[1]} : (seasonI == 2 ? {FACE_PAN[2]} : {FACE_PAN[3]}));")
w("let rg = 0.75 + 0.25 * (shut > wetS ? shut : wetS);   // open and dry, the skywell lets the room out")
w("// behind closed shutters everything is nearer and darker")
w("dkL = dkL + (outL - dkL) * rkb; dkR = dkR + (outR - dkR) * rkb;")
w("outL = dkL + rlL * rg * (1 + 0.3 * fp); outR = dkR + rlR * rg * (1 - 0.3 * fp);")
w("out1 = tanh(outL * gain * 1.2);")
w("out2 = tanh(outR * gain * 1.2);")
open('temple.codebox.txt', 'w').write('\n'.join(L) + '\n')
print(len(L), 'lines;', 'amp by fall', [round(a, 2) for a in AMP], 'fall times', [round(t, 3) for t in TFALL])
