# Generates the RNBO codebox~ for 風雨殿: scalar state only (no arrays, no operators), so it compiles anywhere.
SEAS = [[329.63, 440.0, 587.33], [330.0, 495.0, 660.0], [349.23, 440.0, 523.25], [440.0, 550.0, 770.0]]
SEAS_G = [.8, 1.0, .8, 1.0]
GL = [6, 8, 9, 10, 11, 12, 13, 14, 16]
L = []
w = L.append
w("// 風雨殿 · OMT Site — temple voices for RNBO (codebox~)")
w("// Wind drives slot-and-chamber voices: air first, then tone above an onset speed; pitch bends with flow.")
w("// Rain strikes tuned glass bars; heavier rain reaches higher bars; each drop can ring on through a few more bars.")
w("// Paste into one codebox~ inside rnbo~, connect out1 -> out~ 1 and out2 -> out~ 2. Parameters appear by name.")
w("")
w("@param({min: 0, max: 1}) wind = 0.5;")
w("@param({min: 0, max: 1}) gust = 0.2;")
w("@param({min: 0, max: 1}) rain = 0.0;")
w("@param({min: 0, max: 3, steps: 4}) season = 0;")
w("@param({min: 0, max: 1, steps: 2}) sun = 1;")
w("@param({min: 0, max: 1}) gain = 0.5;")
w("")
w("@state seed = 12345;")
w("@state ctr = 0;")
w("@state aS = 0; @state gS = 0; @state rS = 0;")
V = []  # wind voices: name, freq, pan, isPed, season index or -1, base level
V.append(("p0", 55.0, 0.0, 1, -1, .14))
V.append(("p1", 110.0, 0.0, 1, -1, .10))
for k, ch in enumerate(SEAS):
    for j, f in enumerate(ch):
        V.append((f"c{k}{j}", f, (j - 1) * .45, 0, k, (.054 - .009 * j) * SEAS_G[k]))
for v in V:
    n = v[0]
    w(f"@state {n}ph = 0; @state {n}ph2 = 0; @state {n}L = 0; @state {n}y1 = 0; @state {n}y2 = 0; @state {n}a1 = 0; @state {n}a2 = 0; @state {n}b = 0; @state {n}jit = 0;")
for i, m in enumerate(GL):
    for q in (0, 1):
        w(f"@state g{i}{q}y1 = 0; @state g{i}{q}y2 = 0; @state g{i}{q}a1 = 0; @state g{i}{q}a2 = 0;")
for t in range(4):
    w(f"@state t{t}n = -1; @state t{t}bar = 0; @state t{t}amp = 0;")
w("")
w("function rnd() { seed = (seed * 16807) % 2147483647; return seed / 2147483647; }")
w("function bipolar() { return rnd() * 2 - 1; }")
w("")
w("let sr = samplerate();")
w("let twopi = 6.283185307179586;")
w("// smooth the controls (about 0.4 s for wind and rain, 0.15 s for gusts)")
w("let air = wind * (0.55 + 0.6 * gust);")
w("aS = aS + (air - aS) * (1 / (0.4 * sr));")
w("gS = gS + (gust - gS) * (1 / (0.15 * sr));")
w("rS = rS + (rain - rS) * (1 / (0.4 * sr));")
w("let tone = 0;")
w("if (aS > 0.12) { tone = (aS - 0.12) / 0.33; if (tone > 1) tone = 1; }")
w("tone = tone * tone * (3 - 2 * tone);")
w("let seasonI = floor(season + 0.5);")
w("let outL = 0; let outR = 0;")
w("let recompute = 0;")
w("ctr = ctr + 1; if (ctr >= 64) { ctr = 0; recompute = 1; }")
for n, f, pan, ped, si, base in V:
    bend = 3 if ped else 9
    extra = " + sun * 1.5" if n == "p1" else ""
    on = "1" if si < 0 else f"(seasonI == {si} ? 1 : 0)"
    tau = 3.0 if ped else 2.6
    w(f"// voice {n}: {f} Hz")
    w("{")
    w(f"  let act = {on};")
    w(f"  let tgt = act * {base} * (0.12 + 1.25 * aS){'' if ped else ' * (1 - 0.25 * rS)'};")
    w(f"  let k = tgt > {n}L ? 1 / ({tau} * sr) : 1 / (7.5 * sr);")
    w(f"  {n}L = {n}L + (tgt - {n}L) * k;")
    w(f"  {n}jit = {n}jit + (bipolar() * 0.02 - {n}jit * 0.0002);")
    w(f"  let cents = (aS - 0.5) * {bend} + {n}jit * 0.05{extra};")
    w(f"  let f = {f} * pow(2, cents / 1200);")
    w(f"  if (recompute == 1) {{ let r = exp(-3.14159265 * (f / 20) / sr); {n}a1 = 2 * r * cos(twopi * f / sr); {n}a2 = -r * r; {n}b = 1 - r; }}")
    w(f"  {n}ph = {n}ph + f / sr; if ({n}ph >= 1) {n}ph = {n}ph - 1;")
    w(f"  {n}ph2 = {n}ph2 + f * pow(2, {1.6 if ped else 3.5} / 1200) / sr; if ({n}ph2 >= 1) {n}ph2 = {n}ph2 - 1;")
    if ped:
        w(f"  let body = sin(twopi * {n}ph) + 0.16 * sin(twopi * 2 * {n}ph) + 0.07 * sin(twopi * 3 * {n}ph) + 0.35 * sin(twopi * {n}ph2);")
    else:
        w(f"  let body = sin(twopi * {n}ph) + 0.07 * sin(twopi * 2 * {n}ph) + 0.09 * sin(twopi * 3 * {n}ph) + 0.5 * sin(twopi * {n}ph2);")
    w(f"  let breath = (0.55 + 3.2 * gS) * (1 - 0.6 * tone);")
    w(f"  let y = {n}b * bipolar() * breath * {2.5 if ped else 6} + {n}a1 * {n}y1 + {n}a2 * {n}y2; {n}y2 = {n}y1; {n}y1 = y;")
    w(f"  let s = {n}L * (body * tone + y);")
    import math
    gl, gr = math.cos((pan + 1) * math.pi / 4), math.sin((pan + 1) * math.pi / 4)
    w(f"  outL = outL + s * {gl:.4f}; outR = outR + s * {gr:.4f};")
    w("}")
# rain
w("// rain: drops arrive at random, up to about six a second in a downpour")
w("let strike = -1; let samp = 0;")
w("if (rnd() < rS * rS * 6 / sr) { strike = floor(rnd() * (3 + 6 * rS)); samp = (0.3 + 0.7 * rnd()) * (0.35 + 0.65 * rS);")
w("  // the drop runs on through up to three more bars, each later and softer (fall heights 0.6 to 3.6 m)")
for t in range(4):
    w(f"  if (t{t}n < 0 && rnd() < 0.7) {{ t{t}n = floor(sr * (0.06 + 0.18 * {t + 1} * rnd())); t{t}bar = strike + {t + 1}; t{t}amp = samp * {0.6 ** (t + 1):.3f}; }}")
w("}")
for t in range(4):
    w(f"if (t{t}n == 0) {{ if (strike < 0) {{ strike = t{t}bar; samp = t{t}amp; }} t{t}n = -1; }} else if (t{t}n > 0) {{ t{t}n = t{t}n - 1; }}")
w("if (strike > 8) strike = 8;")
for i, m in enumerate(GL):
    f = 55 * m
    t60 = 1.5 - 0.9 * i / 8
    pan = -0.6 + 1.2 * i / 8
    import math
    gl, gr = math.cos((pan + 1) * math.pi / 4), math.sin((pan + 1) * math.pi / 4)
    w(f"// glass bar {i}: {f} Hz, rings about {t60:.2f} s, with a quieter bar mode at 2.76 times")
    w("{")
    w(f"  let x = strike == {i} ? samp : 0;")
    for q, (mul, tt, amp) in enumerate([(1.0, t60, 1.0), (2.756, t60 * .45, .35)]):
        w(f"  if (recompute == 1) {{ let r = pow(10, -3 / ({tt:.3f} * sr)); g{i}{q}a1 = 2 * r * cos(twopi * {f * mul:.3f} / sr); g{i}{q}a2 = -r * r; }}")
        w(f"  let y{q} = x * {amp} * 0.02 + g{i}{q}a1 * g{i}{q}y1 + g{i}{q}a2 * g{i}{q}y2; g{i}{q}y2 = g{i}{q}y1; g{i}{q}y1 = y{q};")
    w(f"  let s = (y0 + y1) * 0.9;")
    w(f"  outL = outL + s * {gl:.4f}; outR = outR + s * {gr:.4f};")
    w("}")
w("// soft ceiling, then the master level")
w("out1 = tanh(outL * gain * 1.4);")
w("out2 = tanh(outR * gain * 1.4);")
open('temple.codebox.txt', 'w').write('\n'.join(L) + '\n')
print(len(L), 'lines')
