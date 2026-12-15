# fit_reverb.py — fits om.stage's FDN reverb to the web engine's room.
#
# The web makes its room as a generated impulse response (engine_v3.js makeRoomIR) played by a ConvolverNode,
# which Chrome normalises (RMS → −58 dB, scaled by 44100/sr). Here that IR is rebuilt exactly (same seeded
# generator), its energy measured per octave, and the FDN's damping and gains chosen so its impulse response
# carries the same energy in the same bands, across the sizes and brightnesses the day passes through.
# Writes tools/reverb_cal.json, which build_gen.py reads.

import json, math, os, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
SR = 44100
BANDS = [125, 250, 500, 1000, 2000, 4000, 8000]

def mulberry32(seed):
    a = seed & 0xFFFFFFFF
    def imul(x, y): return ((x & 0xFFFFFFFF) * (y & 0xFFFFFFFF)) & 0xFFFFFFFF
    def r():
        nonlocal a
        a = (a + 0x6D2B79F5) & 0xFFFFFFFF
        t = imul(a ^ (a >> 15), 1 | a)
        t = ((t + imul(t ^ (t >> 7), 61 | t)) & 0xFFFFFFFF) ^ t
        return ((t ^ (t >> 14)) & 0xFFFFFFFF) / 4294967296
    return r

def web_ir(seconds, bright, seed):
    n = int(SR * seconds); r = mulberry32(seed); out = []
    for c in range(2):
        noise = np.array([r() * 2 - 1 for _ in range(n)])
        tt = np.arange(n) / SR; env = np.exp(-6.9 * tt / seconds)
        cutoff = bright * np.exp(-2.2 * tt / seconds) + 120; a = np.exp(-2 * np.pi * cutoff / SR)
        d = np.zeros(n); y = 0.0
        for i in range(n):
            y = a[i] * y + (1 - a[i]) * noise[i]; d[i] = y
        d = np.where(tt < 0.012, 0, d * env)
        for k in range(6):
            at = int(SR * (0.014 + r() * 0.05)); v = (r() * 2 - 1) * 0.35 * math.exp(-k * 0.45)
            if at < n: d[at] += v
        e = (d * d).sum(); d *= 1.1 / math.sqrt(e / n * seconds * 0.5 + 1e-9)   # the engine's own scaling (undone by normalisation)
        out.append(d)
    ir = np.array(out); rms = math.sqrt((ir ** 2).sum() / ir.size)
    return ir / rms * 10 ** (-58 / 20) * (44100 / SR)      # Chrome's convolver normalisation

LENS = [0.0297, 0.0371, 0.0411, 0.0437, 0.0531, 0.0599, 0.0673, 0.0739]
H = [[1]]
for _ in range(3): H = [r + r for r in H] + [r + [-x for x in r] for r in H]
H = np.array(H) * 0.35355339

def fdn_ir(size, bright, revk, seconds=None, revk2=None):
    seconds = seconds or size * 1.3
    n = int(SR * seconds); L = [int(round(l * SR)) for l in LENS]
    bufs = [np.zeros(m) for m in L]; idx = [0] * 8; z = np.zeros(8)
    c = math.exp(-2 * math.pi * min(max(bright * revk, 200), 16000) / SR)
    g = np.array([10 ** (-3 * l / max(size, 0.2)) for l in LENS])
    out = np.zeros(n)
    for i in range(n):
        fo = np.array([bufs[k][idx[k]] for k in range(8)])
        z = (1 - c) * fo + c * z
        w = H @ (g * z)
        if i == 0: w[0::2] += 1.0                          # impulse into the left input (even lines)
        for k in range(8): bufs[k][idx[k]] = w[k]; idx[k] = (idx[k] + 1) % L[k]
        out[i] = fo[0] + fo[2] + fo[4] + fo[6]
    if revk2:
        c2 = math.exp(-2 * math.pi * min(max(bright * revk2, 200), 16000) / SR); y = 0.0
        for i in range(n): y = (1 - c2) * out[i] + c2 * y; out[i] = y
    return out

def bands(x):
    X = np.abs(np.fft.rfft(x, n=1 << int(np.ceil(np.log2(len(x)) + 1)))) ** 2; f = np.fft.rfftfreq((len(X) - 1) * 2, 1 / SR)
    return np.array([X[(f >= b / 1.414) & (f < b * 1.414)].mean() for b in BANDS])

if __name__ == "__main__":
    cases = [(1.75, 1000), (2.5, 2250), (3.25, 3750), (4.0, 5500)]   # night → noon, as leanOf rounds them
    seed = 1234 + 14 + 11
    targets = {cs: bands(web_ir(cs[0], cs[1], seed + round(cs[0] * 4))[0]) for cs in cases}
    best = None
    for revk, revk2 in [(a, b) for a in (1.0, 1.4, 2.0, 3.0) for b in (1.0, 1.5, 2.2, 3.2, 4.5)]:
        errs, gains = [], []
        for cs in cases:
            fb = bands(fdn_ir(cs[0], cs[1], revk, revk2=revk2)); t = targets[cs]
            dg = 10 * np.log10(t.sum() / fb.sum()); gains.append((cs[0], dg))
            errs.append(np.mean((10 * np.log10(t / t.sum()) - 10 * np.log10(fb / fb.sum())) ** 2))
        err = float(np.mean(errs)); print(f"revk {revk} out-lp {revk2}: shape error {err:5.2f} dB²  gain needed (size: dB) " + " ".join(f"{s}:{d:+.1f}" for s, d in gains))
        if best is None or err < best[0]: best = (err, revk, gains, revk2)
    err, revk, gains, revk2 = best
    # the gain needed grows with size as the web's energy does (∝ size) while the FDN's own ∝ T60; fit dB = a + b·log10(size)
    s = np.array([g[0] for g in gains]); d = np.array([g[1] for g in gains]); b, a = np.polyfit(np.log10(s), d, 1)
    print(f"chosen revk {revk} out-lp {revk2} · gain(dB) = {a:.2f} + {b:.2f}·log10(size)")
    cal = {"revk": revk, "revk2": revk2, "revin": 1.0, "revout": 10 ** (a / 20), "revexp": b / 20}
    json.dump(cal, open(os.path.join(HERE, "reverb_cal.json"), "w"), indent=1); print("wrote reverb_cal.json", cal)
