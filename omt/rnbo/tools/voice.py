# The voice itself: code(variant) returns the codebox text. Run by gen.py (which defines PARAMS, LAD, STRK, SGATE, NB).
# Plain RNBO codebox only: @state numbers, let, if, arithmetic, sin/tanh/exp/sqrt/floor/clamp/max/min/abs. No arrays, no delays.
import math

GLYPH = '土水火風'
# line scales: each world's ladder folded into one octave, in pitch order
SCALE = [sorted({h / 2 ** math.floor(math.log2(h)) for h in LAD[w]}) for w in range(4)]
# strike: partial ratios, levels, decay seconds, attack seconds, pitch range, thump level and length
BELL = [
 dict(r=[1, 2.76, 5.40, 8.93], a=[1, .45, .22, .10], d=[1.1, .32, .14, .07], att=.002, lo=110, hi=330, th=.5, tl=.030),    # 土 low and woody
 dict(r=[1, 2.00, 3.01, 4.20], a=[1, .22, .08, .03], d=[3.6, 1.9, 1.0, .5], att=.014, lo=300, hi=900, th=0, tl=.010),      # 水 soft and round
 dict(r=[1, 2.41, 3.89, 5.63], a=[1, .60, .42, .26], d=[.75, .45, .30, .20], att=.001, lo=500, hi=1500, th=.35, tl=.008),  # 火 short and hard
 dict(r=[1, 2.32, 4.25, 6.63], a=[1, .34, .20, .10], d=[8.0, 5.0, 3.0, 1.8], att=.004, lo=1000, hi=3000, th=0, tl=.010),   # 風 long and glassy
]

def code(variant):
    L = []; a = L.append
    def rnd(name): a(f'seed = (seed * 16807) % 2147483647; let {name} = seed / 2147483647;')
    def chain(w): return 'if' if w == 0 else '} else if'
    a('// OMT instrument · voice v0.3 (RNBO codebox~)')
    a('// One instrument, two drivers: parameters follow omt/rnbo/CONTRACT.md.')
    a('// Layers: bed (four world ladders, drifting and beating) · line (phrases with gestures and rests) · strike (a bell per world)')
    a('// · storm (pitched grains on Euclidean 16ths) · edge (fold). `room` sets stereo width; the hall comes after the patch.')
    a('')
    if variant == 'params':
        for n, d, lo, hi in PARAMS: a(f'@param({{min: {lo}, max: {hi}}}) {n} = {d};')
        a('')
    st = ['seed = 12345', 'sEn = 0', 'sFol = 0', 'sForm = 0', 'sStill = 0', 'sH = 0.5', 'sPan = 0', 'sStorm = 0', 'sEdge = 0.4', 'sRoom = 0.7',
          'sPulse = 80', 'sRoot = 55', 'sW0 = 1', 'sW1 = 0', 'sW2 = 0', 'sW3 = 0', 'sLvl = 0',
          'breathPh = 0', 'lf0 = 0', 'lf1 = 0.25', 'lf2 = 0.5', 'lf3 = 0.75', 'pumpS = 1',
          'e8 = 0', 'eStep = 0', 'barLeft = 0', 'durLeft = 0', 'phLeft = 0', 'restLeft = 0', 'gest = 0', 'nIdx = 0', 'lpi = 2', 'loc = 0',
          'cd1 = 2', 'cd2 = -1', 'mFirst = 2', 'mD1 = 0', 'mD2 = 0', 'lnPend = 0', 'lnJit = 0',
          'vT1 = 1', 'vT2 = 0', 'vT3 = 0', 'vT4 = 0', 'vT5 = 0', 'vS0 = 1', 'vS1 = 0', 'vS2 = 0', 'vS3 = 0', 'vS4 = 0', 'vS5 = 0',
          'lineF = 220', 'lineT = 220', 'lineEnv = 0', 'lineAmp = 0', 'lineDec = 0.9999', 'lineVel = 0.7', 'linePh = 0', 'linePan = 0',
          'sixPh = 0', 'sixStep = 0', 'gEnv = 0', 'gDec = 0.999', 'gS = 0', 'shPh = 0', 'nzH = 0',
          'fcA = 800', 'fcB = 1200', 'sfA = 800', 'sfB = 1200', 'lowA = 0', 'bandA = 0', 'lowB = 0', 'bandB = 0',
          'lastHit = 0', 'bv = 0', 'tE = 0', 'tD = 0.99', 'tLP = 0', 'tPan = 0',
          'dcxL = 0', 'dcyL = 0', 'dcxR = 0', 'dcyR = 0']
    for v in 'ab':
        st += [f'{v}F = 440', f'{v}K = 0.1', f'{v}Pan = 0']
        for k in range(1, 5): st += [f'{v}R{k} = {k}', f'{v}E{k} = 0', f'{v}S{k} = 0', f'{v}D{k} = 0.999', f'{v}P{k} = 0']
    st += [f'pl{w}_{i} = {((w * 7 + i * 3) % 10) / 10}' for w in range(4) for i in range(NB)]
    st += [f'pr{w}_{i} = {((w * 3 + i * 7 + 4) % 10) / 10}' for w in range(4) for i in range(NB)]
    for s in st: a(f'@state {s};')
    a('')
    a('let sr = samplerate();')
    a('let TAU = 6.283185307179586;')
    a('// inputs (raw from the driver; all smoothing happens here, so the feel is designed in the patch)')
    names = ['pEnergy', 'pFollow', 'pForm', 'pStill', 'pHeight', 'pPan', 'pStorm', 'pEdge', 'pRoom', 'pPulse', 'pRoot', 'pW0', 'pW1', 'pW2', 'pW3', 'pLevel', 'pHit', 'pHitAmt']
    for k, (nm, (pn, *_)) in enumerate(zip(names, PARAMS)):
        a(f'let {nm} = {pn if variant == "params" else "in" + str(k + 1)};')
    a('let kF = 1 - exp(-1 / (0.03 * sr));   // 30 ms: follows the body')
    a('let kS = 1 - exp(-1 / (0.4 * sr));    // 400 ms: slow things (worlds, root, level)')
    a('let kG = 1 - exp(-1 / (0.006 * sr));  // 6 ms: gates and attacks without clicks')
    for s, p, k in [('sEn', 'pEnergy', 'kF'), ('sFol', 'pFollow', 'kF'), ('sForm', 'pForm', 'kS'), ('sStill', 'pStill', 'kS'), ('sH', 'pHeight', 'kS'),
                    ('sPan', 'pPan', 'kS'), ('sStorm', 'pStorm', 'kF'), ('sEdge', 'pEdge', 'kS'), ('sRoom', 'pRoom', 'kS'), ('sPulse', 'pPulse', 'kS'),
                    ('sRoot', 'pRoot', 'kS'), ('sW0', 'pW0', 'kS'), ('sW1', 'pW1', 'kS'), ('sW2', 'pW2', 'kS'), ('sW3', 'pW3', 'kS'), ('sLvl', 'pLevel', 'kS')]:
        a(f'{s} = {s} + ({p} - {s}) * {k};')
    a('')
    a('// the strongest world leads the line, the strikes and the storm')
    a('let dw = 0; let dv = sW0;')
    for w in (1, 2, 3): a(f'if (sW{w} > dv) {{ dw = {w}; dv = sW{w}; }}')
    a('let beatSec = 60 / max(4, sPulse);')
    a('let ny = sr * 0.45;')
    a('')

    # ---------------- 1 · bed ----------------
    a('// ---- 1 · bed: each world is a ladder of partials over the root. Every partial drifts a few cents on its own slow wave,')
    a('//      and beats against its twin in the other ear (wider with `room`). Form and energy set how many partials sound (the voicing is redrawn every few beats, in no fixed order), height moves the')
    a('//      brightness, stillness lets the partials breathe in turn. At high energy the bed leans on the eighth notes. ----')
    for k, hz in enumerate([0.071, 0.113, 0.167, 0.229]):
        a(f'lf{k} = lf{k} + {hz} / sr; if (lf{k} >= 1) lf{k} = lf{k} - 1; let lv{k} = sin(TAU * lf{k});')
    a('breathPh = breathPh + 0.1 / sr; if (breathPh >= 1) breathPh = breathPh - 1;')
    for i in range(NB):
        a(f'let br{i} = 1 + sStill * 0.5 * sin(TAU * (breathPh - {round(i * 0.11, 2)}));')
    a('let kV = 1 - exp(-1 / (1.6 * sr));   // voicing changes cross-fade over about two seconds')
    for i in range(1, NB): a(f'vS{i} = vS{i} + (vT{i} - vS{i}) * kV;')
    a('let bedLv = 0.14 + (0.75 * sFol + 0.25 * sForm) * 0.86;')
    a('let wide = 0.25 + sRoom;')
    a('let bpL = sqrt(1 - sPan * 0.45); let bpR = sqrt(1 + sPan * 0.45);')
    a('let bedL = 0; let bedR = 0;')
    for w in range(4):
        a(f'// world {GLYPH[w]}')
        a(f'if (sW{w} > 0.0005) {{')
        for i in range(NB):
            h = LAD[w][i]; wt = round(1 / (1 + .16 * i), 4)
            stretch = round(1 + 0.00045 * h, 5) if w == 2 else 1            # 火: slightly stretched, like a stiff string
            beat = round((0.07 + 0.09 * ((i * 5 + w * 3) % 7)) * (2 if w == 2 else 1) * (0.35 if (w == 0 and i == 0) else 1), 3)
            dl, al = (w + i) % 4, (w * 2 + i + 1) % 4
            ds, as_ = (1 if (w + i) % 2 else -1), (1 if i % 2 else -1)
            tilt = round(-0.6 + 2.2 * i / (NB - 1), 2)
            a(f'  let f{w}_{i} = sRoot * {h * stretch} * (1 + {0.0014 * ds:.4f} * lv{dl});')
            a(f'  pl{w}_{i} = pl{w}_{i} + (f{w}_{i} - {beat / 2} * wide) / sr; if (pl{w}_{i} >= 1) pl{w}_{i} = pl{w}_{i} - 1;')
            a(f'  pr{w}_{i} = pr{w}_{i} + (f{w}_{i} + {beat / 2} * wide) / sr; if (pr{w}_{i} >= 1) pr{w}_{i} = pr{w}_{i} - 1;')
            a(f'  if (f{w}_{i} < ny) {{')
            a(f'    let g{w}_{i} = sW{w} * {wt} * vS{i} * clamp(1 + (sH - 0.5) * {tilt}, 0, 2) * br{i} * (1 + {0.22 * as_:.2f} * lv{al});')
            a(f'    bedL = bedL + sin(TAU * pl{w}_{i}) * g{w}_{i}; bedR = bedR + sin(TAU * pr{w}_{i}) * g{w}_{i};')
            a('  }')
        a('}')
    a('let ph8 = e8;   // eighth-note phase (advanced in the line section, one sample behind: inaudible)')
    a('let pumpD = clamp((sEn - 0.45) * 1.1, 0, 0.5);')
    a('pumpS = pumpS + ((1 - pumpD * ph8) - pumpS) * kG;')
    a('let bedG = bedLv * pumpS * 0.07;')
    a('bedL = bedL * bedG * bpL; bedR = bedR * bedG * bpR;')
    a('')

    # ---------------- 2 · line ----------------
    a('// ---- 2 · line: phrases, not scales. A phrase has a gesture (an interval cell, a leap that falls back, a repeated note')
    a('//      that breaks away, or an answer: the cell of the last phrase turned upside down), an uneven length and uneven note values,')
    a('//      then a rest. Pitches are partials of the leading world, so a step is a jump through the harmonic series, not a scale step,')
    a('//      folded into the register that height points at. Notes land a little behind the grid, more so when the body is slow. ----')
    a('e8 = e8 + 2 / (beatSec * sr);')
    a('if (e8 >= 1) {')
    a('  e8 = e8 - 1; eStep = (eStep + 1) % 8;')
    for r in ('r1', 'r2', 'r3', 'r4', 'r9'): rnd(r); L[-1] = '  ' + L[-1]
    a('  // the voicing of the bed changes every few beats (longer in stillness), never in ladder order')
    a('  if (eStep % 2 == 0) { barLeft = barLeft - 1; }')
    a('  if (barLeft < 1) {')
    a('    barLeft = (2 + floor(r9 * 4)) * (1 + floor(sStill * 2));')
    a('    let dens = clamp(sForm * 1.2 + sEn * 0.5 + sStill * 0.4, 0, 1);')
    for i in range(1, NB):
        rnd(f'rv{i}'); L[-1] = '    ' + L[-1]
        a(f'    vT{i} = 0; if (rv{i} < (0.12 + 0.88 * dens) * {round(1 - 0.07 * i, 2)}) vT{i} = 1;')
    a('  }')
    a('  if (durLeft > 0) durLeft = durLeft - 1;')
    a('  if (durLeft < 1) {')
    a('    if (phLeft > 0) {')
    a('      lnPend = 1;')
    a('    } else if (restLeft > 0) {')
    a('      restLeft = restLeft - 1;')
    a('    } else if (sEn > 0.03 && r3 < 0.5 + 0.5 * sFol) {')
    a('      gest = floor(r1 * 4); if (gest == 2 && r2 > 0.4) gest = 1; if (gest == 3 && mD1 == 0) gest = 0;')
    a('      phLeft = 2 + floor(r2 * (2 + sFol * 5)); nIdx = 0;')
    a('      if (gest == 3) { lpi = mFirst; cd1 = 0 - mD1; cd2 = 0 - mD2; }')
    a('      else {')
    a('        lpi = floor(r4 * 7);')
    a('        cd1 = 2 + floor(r2 * 3); if (r3 < 0.5) cd1 = 0 - cd1;')
    a('        cd2 = 1 + floor(r4 * 4); if (cd2 == abs(cd1)) cd2 = cd2 + 1; if (cd1 > 0) cd2 = 0 - cd2;')
    a('      }')
    a('      mFirst = lpi; mD1 = cd1; mD2 = cd2;')
    a('      lnPend = 1;')
    a('    }')
    a('  }')
    a('  if (lnPend > 0) lnJit = floor(r4 * (0.004 + 0.035 * (1 - sFol)) * sr) + 1;')
    a('}')
    a('if (lnPend > 0) { lnJit = lnJit - 1; }')
    a('if (lnPend > 0 && lnJit < 1) {')
    a('  lnPend = 0;')
    for r in ('r10', 'r11', 'r12'): rnd(r); L[-1] = '  ' + L[-1]
    a('  let st = 0;')
    a('  if (nIdx > 0) {')
    a('    if (gest == 0 || gest == 3) { st = cd2; if (nIdx % 2 == 1) st = cd1; }')
    a('    if (gest == 1) { st = 0 - 1 - floor(r10 * 2); if (nIdx == 1) st = 3 + floor(r10 * 3); }')
    a('    if (gest == 2) { st = 0; if (phLeft == 1) st = cd1 * 2; }')
    a('    if (r11 < 0.1 + 0.25 * sEdge * sEn) { loc = loc + 1; if (r12 < 0.5) loc = loc - 2; }   // octave displacement')
    a('    loc = clamp(loc, -1, 1); if (r12 > 0.8) loc = loc * 0.5;')
    a('    loc = floor(loc + 0.5);')
    a('  }')
    a(f'  let np = {len(LAD[0]) - 1};')
    for w in (1, 2, 3): a(f'  if (dw == {w}) np = {len(LAD[w]) - 1};')
    a('  lpi = lpi + st;')
    a('  if (lpi > np) lpi = np + np - lpi; if (lpi < 0) lpi = 0 - lpi; lpi = clamp(lpi, 0, np);')
    a('  let lh = 1;')
    for w in range(4):
        a(f'  {chain(w)} (dw == {w}) {{')
        a('    ' + ' '.join(f'if (lpi == {i}) lh = {h};' for i, h in enumerate(LAD[w])))
    a('  }')
    a('  let cR = 260 * exp(sH * 0.9); if (dw == 3) cR = cR * 1.6;   // register centre, about C4 to G4 (higher for 風); two octaves around it')
    a('  let f = sRoot * lh; if (loc > 0) f = f * 2; if (loc < 0) f = f * 0.5;')
    a('  ' + ' '.join(['if (f < cR * 0.5) f = f * 2;'] * 6))
    a('  ' + ' '.join(['if (f > cR * 2.3) f = f * 0.5;'] * 6))
    a('  lineT = f;')
    a('  let rd = (r10 + r12) * 0.5; let d = 1; if (rd > 0.3 + 0.4 * sFol) d = 2; if (rd > 0.7 + 0.2 * sFol) d = 3; if (rd > 0.94) d = 5;')
    a('  phLeft = phLeft - 1;')
    a('  let vel = 0.62 + 0.25 * r11; if (nIdx == 0) vel = 1;')
    a('  if (phLeft < 1) { d = d + 2; vel = 0.55; restLeft = floor(r12 * (6 - 5.5 * sFol)); }   // phrase end: longer, softer, then breathe')
    a('  durLeft = d;')
    a('  lineVel = vel * (0.45 + 0.55 * sFol);')
    a('  lineEnv = 1; lineDec = exp(-1 / ((0.1 + d * beatSec * 0.45) * sr));')
    a('  linePan = clamp(sPan * 0.6 + (r12 - 0.5) * 0.35, -1, 1);')
    a('  nIdx = nIdx + 1;')
    a('}')
    a('lineF = lineF + (lineT - lineF) * (1 - exp(-1 / (0.022 * sr)));   // a short glide')
    a('lineEnv = lineEnv * lineDec;')
    a('lineAmp = lineAmp + (lineEnv * lineVel - lineAmp) * kG;')
    a('linePh = linePh + lineF / sr; if (linePh >= 1) linePh = linePh - 1;')
    a('let lfm = (0.25 + 1.3 * sEn) * lineAmp;   // brighter when the body pushes')
    a('let lx = sin(TAU * linePh + lfm * sin(2 * TAU * linePh)) * lineAmp * 0.1 * (0.35 + 0.65 * clamp(sFol * 2.5, 0, 1)) * (1 - 0.4 * sStill);')
    a('let lineL = lx * sqrt(0.5 * (1 - linePan)); let lineR = lx * sqrt(0.5 * (1 + linePan));')
    a('')

    # ---------------- 3 · strike ----------------
    a('// ---- 3 · strike: every change of `hit` rings one bell (two voices, so tails overlap). Each world has its own body:')
    a('//      土 low and woody · 水 soft and round · 火 short and hard · 風 long and glassy. `hitamt` sets level and brightness. ----')
    a('if (pHit != lastHit) {')
    a('  lastHit = pHit;')
    for r in ('r5', 'r6'): rnd(r); L[-1] = '  ' + L[-1]
    a('  let ha = clamp(pHitAmt, 0.2, 1); let hb = ha * ha;')
    a('  let sh = 4; let fl = 110; let fh = 330; let att = 0.002; let thA = 0; let thL = 0.01;')
    a('  let q1 = 1; let q2 = 2; let q3 = 3; let q4 = 4; let a2 = 0; let a3 = 0; let a4 = 0; let t1 = 1; let t2 = 1; let t3 = 1; let t4 = 1;')
    for w in range(4):
        B = BELL[w]; n = len(STRK[w])
        a(f'  {chain(w)} (dw == {w}) {{')
        a(f'    let si{w} = floor(r5 * {n}); ' + ' '.join(f'if (si{w} == {i}) sh = {s};' for i, s in enumerate(STRK[w])))
        a(f'    fl = {B["lo"]}; fh = {B["hi"]}; att = {B["att"]}; thA = {B["th"]}; thL = {B["tl"]};')
        a(f'    q2 = {B["r"][1]}; q3 = {B["r"][2]}; q4 = {B["r"][3]}; a2 = {B["a"][1]}; a3 = {B["a"][2]}; a4 = {B["a"][3]};')
        a(f'    t1 = {B["d"][0]}; t2 = {B["d"][1]}; t3 = {B["d"][2]}; t4 = {B["d"][3]};')
    a('  }')
    a('  let bf = sRoot * sh;')
    a('  ' + ' '.join(['if (bf < fl) bf = bf * 2;'] * 6))
    a('  ' + ' '.join(['if (bf > fh) bf = bf * 0.5;'] * 6))
    a('  let amp = 0.2 * ha;')
    a('  let pn = clamp(sPan * 0.7 + (r6 - 0.5) * 0.5, -1, 1);')
    for vi, v in enumerate('ab'):
        a(f'  {"if" if vi == 0 else "} else {"}{" (bv == 0) {" if vi == 0 else ""}')
        a(f'    {v}F = bf; {v}K = 1 - exp(-1 / (att * sr)); {v}Pan = pn;')
        a(f'    {v}R1 = q1; {v}R2 = q2; {v}R3 = q3; {v}R4 = q4;')
        a(f'    {v}E1 = amp; {v}E2 = amp * a2 * (0.4 + 0.6 * hb); {v}E3 = amp * a3 * hb; {v}E4 = amp * a4 * hb;')
        a(f'    {v}D1 = exp(-1 / (t1 * sr)); {v}D2 = exp(-1 / (t2 * sr)); {v}D3 = exp(-1 / (t3 * sr)); {v}D4 = exp(-1 / (t4 * sr));')
    a('  }')
    a('  bv = 1 - bv;')
    a('  tE = thA * amp * 2; tD = exp(-1 / (thL * sr)); tPan = pn;')
    a('}')
    a('let bellL = 0; let bellR = 0;')
    for v in 'ab':
        a(f'let {v}x = 0;')
        for k in range(1, 5):
            a(f'{v}E{k} = {v}E{k} * {v}D{k}; {v}S{k} = {v}S{k} + ({v}E{k} - {v}S{k}) * {v}K; {v}P{k} = {v}P{k} + {v}F * {v}R{k} / sr; if ({v}P{k} >= 1) {v}P{k} = {v}P{k} - 1;')
            a(f'if ({v}F * {v}R{k} < ny) {v}x = {v}x + sin(TAU * {v}P{k}) * {v}S{k};')
        a(f'bellL = bellL + {v}x * sqrt(0.5 * (1 - {v}Pan)); bellR = bellR + {v}x * sqrt(0.5 * (1 + {v}Pan));')
    rnd('rt')
    a('tE = tE * tD; tLP = tLP + ((rt * 2 - 1) * tE - tLP) * 0.25;   // the mallet: a short soft thump (土, 火)')
    a('bellL = bellL + tLP * sqrt(0.5 * (1 - tPan)); bellR = bellR + tLP * sqrt(0.5 * (1 + tPan));')
    a('')

    # ---------------- 4 · storm ----------------
    a('// ---- 4 · storm: grains of pitched noise. Each sixteenth that the even (Euclidean) pattern allows fires one grain,')
    a('//      tuned to a partial of the leading world; the pattern thins as the storm grows, so energy reads as rhythm.')
    a('//      The noise is sampled-and-held (coarser with storm and edge), then rung through two narrow filters, left and right. ----')
    a('sixPh = sixPh + 4 / (beatSec * sr);')
    a(f'let sg = {SGATE[0]};')
    for w in (1, 2, 3): a(f'if (dw == {w}) sg = {SGATE[w]};')
    a('if (sixPh >= 1) {')
    a('  sixPh = sixPh - 1; sixStep = (sixStep + 1) % 16;')
    a('  let ek = clamp(floor(16 - (sg * 2.2 + 0.2) * sStorm * 14 + 0.5), 3, 13);')
    a('  if (floor((sixStep + 1) * ek / 16) != floor(sixStep * ek / 16)) {')
    for r in ('r7', 'r8'): rnd(r); L[-1] = '    ' + L[-1]
    a('    gEnv = 0.7; if (sixStep % 4 == 0) gEnv = 1;')
    a('    gDec = exp(-1 / (beatSec * 0.2 * sr));')
    a('    let ja = floor(r7 * 6); let jb = floor(r8 * 6); let ha2 = 4; let hb2 = 6;')
    for w in range(4):
        a(f'    {chain(w)} (dw == {w}) {{')
        a('      ' + ' '.join(f'if (ja == {i}) ha2 = {LAD[w][i]};' for i in range(6)))
        a('      ' + ' '.join(f'if (jb == {i}) hb2 = {LAD[w][i]};' for i in range(6)))
    a('    }')
    a('    let ga = sRoot * ha2; let gb = sRoot * hb2 * 1.5;')
    a('    ' + ' '.join(['if (ga < 420) ga = ga * 2;'] * 5) + ' ' + ' '.join(['if (ga > 1700) ga = ga * 0.5;'] * 5))
    a('    ' + ' '.join(['if (gb < 630) gb = gb * 2;'] * 5) + ' ' + ' '.join(['if (gb > 2550) gb = gb * 0.5;'] * 5))
    a('    fcA = ga * (0.7 + 0.8 * sH); fcB = gb * (0.7 + 0.8 * sH);')
    a('  }')
    a('}')
    a('gEnv = gEnv * gDec;')
    a('let gFloor = 1 - clamp((sStorm - 0.25) * 5, 0, 1) * 0.9;   // a low storm is a steady murmur; above 0.35 it is all rhythm')
    a('gS = gS + (max(gEnv, gFloor) - gS) * kG;')
    a('shPh = shPh + (11000 - 9000 * clamp(sStorm * 0.7 + sEdge * 0.4, 0, 1)) / sr;')
    a('if (shPh >= 1) { shPh = shPh - 1; seed = (seed * 16807) % 2147483647; nzH = seed / 1073741823.5 - 1; }')
    a('sfA = sfA + (fcA - sfA) * kG; sfB = sfB + (fcB - sfB) * kG;')
    a('let fa = 2 * sin(3.141592653589793 * min(sfA, 5500) / sr); let fb = 2 * sin(3.141592653589793 * min(sfB, 5500) / sr);')
    a('lowA = lowA + fa * bandA; bandA = bandA + fa * (nzH - lowA - 0.07 * bandA);')
    a('lowB = lowB + fb * bandB; bandB = bandB + fb * (nzH - lowB - 0.07 * bandB);')
    a('let stG = sStorm * sqrt(sStorm) * 0.085 * gS;')
    a('let stormL = (bandA * 0.85 + bandB * 0.15) * stG; let stormR = (bandB * 0.85 + bandA * 0.15) * stG;')
    a('')

    # ---------------- 5 · edge, width, out ----------------
    a('// ---- 5 · edge: bed, line and storm fold over themselves as edge × energy rises (the bell stays clean).')
    a('//      Then `room` sets the stereo width, a 20 Hz filter removes any offset, and a soft ceiling holds peaks under −3 dBFS. ----')
    a('let bodyL = bedL + lineL + stormL; let bodyR = bedR + lineR + stormR;')
    a('let drv = sEdge * sEn;')
    a('let fk = 1 + drv * 9;')
    a('bodyL = bodyL + (sin(bodyL * fk) / fk * (1 + drv * 0.8) - bodyL) * clamp(drv * 2, 0, 1);')
    a('bodyR = bodyR + (sin(bodyR * fk) / fk * (1 + drv * 0.8) - bodyR) * clamp(drv * 2, 0, 1);')
    a('let mixL = bodyL + bellL; let mixR = bodyR + bellR;')
    a('let mid = (mixL + mixR) * 0.5; let side = (mixL - mixR) * 0.5 * (0.45 + 0.8 * sRoom);')
    a('mixL = mid + side; mixR = mid - side;')
    a('let dcR = 1 - 125.66 / sr;')
    a('dcyL = mixL - dcxL + dcR * dcyL; dcxL = mixL; dcyR = mixR - dcxR + dcR * dcyR; dcxR = mixR;')
    a('out1 = 0.7 * tanh(dcyL * sLvl * 1.4);')
    a('out2 = 0.7 * tanh(dcyR * sLvl * 1.4);')
    return '\n'.join(x for x in L) + '\n'
