// room.js — the room as the instrument (v4).
//
// Pitch is not played here. It is where the room rings. A bank of resonant modes tuned to the
// natural harmonic series of the root (A, with the season's octave) is fed by air. The modes ring
// only when something moves air through them; each one decays at its own length, low long and
// high short. Nothing starts on a grid, nothing is a note.
//
// The grammar (cause · what it does · register):
//   breath     each inhale pushes air into the open modes; the exhale lets them ring out       R3 on the breath clock
//   the hour   the day chord's quadrant decides which partials the room can open (the pool)    R3 mapping of R1 (hour)
//   the arc    20–40 breaths of gather · bloom · release: how much air, how many modes open    R3
//   shape      every few breaths a wall moves: one open mode closes, a neighbour partial opens  R3 (the harmony's motion)
//   weather    turbulence makes the upper modes flicker                                        R3 on the weather hook
//   sympathy   the core's own sound feeds the modes a little, so the room answers what sounds  R3
//   glint      one mode catches and sings for a few seconds — only with a cause: a wall just
//              moved (the new mode announces itself), or the arc is rising at the top of an
//              inhale; never two breaths running; rare at the deep hours                        R3
//
// Partials keep their natural tuning (7th ≈ −31 c, 11th ≈ −49 c, 13th ≈ +41 c from 12-TET).

const rng = seed => { let a = seed >>> 0; return () => { a |= 0; a = a + 0x6D2B79F5 | 0; let t = Math.imul(a ^ a >>> 15, 1 | a); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296; }; };

// which partials each quarter of the day can open (index = floor(hour / 6), as the core's DAY_CHORD)
//   core = always open while the room sounds; pool = what the walls can move between
export const POOLS = [
  { name: "before dawn · suspended", core: [2, 3], pool: [4, 6, 9, 12] },                 // dark, open fifths and a 9th
  { name: "morning · lydian",        core: [2, 3], pool: [4, 5, 6, 8, 9, 11, 12] },       // the 11th is the #4
  { name: "afternoon · dominant",    core: [2, 3], pool: [4, 5, 6, 7, 8, 9, 10, 13] },    // the 7th leans, the 13th shimmers
  { name: "evening · minor colour",  core: [2, 3], pool: [4, 6, 7, 9, 12, 19] }           // the 19th is the soft minor third
];

function resonatorCoeffs(f, t60, sr) {
  const w = 2 * Math.PI * f / sr, r = Math.exp(-6.9078 / (t60 * sr));
  // two-pole resonator, normalised to roughly unity gain at its centre
  const b0 = (1 - r) * Math.sqrt(1 - 2 * r * Math.cos(2 * w) + r * r);
  return { ff: [b0, 0, 0], fb: [1, -2 * r * Math.cos(w), r * r] };
}

export class Room {
  constructor(ctx, dest, opts = {}) {
    this.ctx = ctx; this.r = rng((opts.seed ?? 7) + 303); this.enabled = true; this.seed0 = (opts.seed ?? 7) + 707;
    this.oct = 0; this.idx = -1; this.modes = []; this.weights = {}; this.open = new Set();
    this.arcLen = 24 + Math.floor(this.r() * 12); this.arcPos = Math.floor(this.arcLen * (0.2 + 0.25 * this.r()));
    this.intensity = 0.4; this.age = 0; this.lastGlint = -9; this.justOpened = null;
    // the conductor (v5): each 時辰 is a section with a home, a direction (depart → far point → return) and a budget of glints
    this.section = -1; this.home = new Set(); this.secPool = []; this.path = []; this.phase = 0; this.wallEvery = 6; this.budget = 0; this.reachedFar = false; this.homeCount = 0;

    this.out = ctx.createGain(); this.out.gain.value = 1; this.out.connect(dest);
    this.bus = ctx.createGain(); this.bus.gain.value = 1; this.bus.connect(this.out);

    // air: one shared noise, darkened, the source every mode draws from
    const n = Math.floor(ctx.sampleRate * 6), nb = ctx.createBuffer(1, n, ctx.sampleRate), d = nb.getChannelData(0), r = rng((opts.seed ?? 7) + 9);
    let p0 = 0, p1 = 0; for (let i = 0; i < n; i++) { const w = r() * 2 - 1; p0 = 0.997 * p0 + 0.003 * w; p1 = 0.9 * p1 + 0.1 * w; d[i] = (w * 0.5 + p1 * 1.1 + p0 * 3) * 0.35; }
    this.air = ctx.createBufferSource(); this.air.buffer = nb; this.air.loop = true;
    const airHp = ctx.createBiquadFilter(); airHp.type = "highpass"; airHp.frequency.value = 90;
    this.airIn = ctx.createGain(); this.airIn.gain.value = 1;
    this.air.connect(airHp); airHp.connect(this.airIn); this.air.start(0);
    // sympathy: a little of the core's own sound reaches the modes
    this.symScale = opts.symScale ?? 1;   // when the room's output is lifted, sympathy is scaled back so it stays a colour, not a feedback of the core
    this.sympathy = ctx.createGain(); this.sympathy.gain.value = 0.15 * this.symScale;
    if (opts.sympathySource) opts.sympathySource.connect(this.sympathy);
    // flicker for the upper modes (weather.turbulence sets its depth)
    this.flick = ctx.createOscillator(); this.flick.frequency.value = 0.31; this.flickAmt = ctx.createGain(); this.flickAmt.gain.value = 0; this.flick.connect(this.flickAmt); this.flick.start(0);
    this.flick2 = ctx.createOscillator(); this.flick2.frequency.value = 0.53; this.flick2.connect(this.flickAmt); this.flick2.start(0);

    // trace: the room's long memory — a slow ping-pong that the glints fall into
    this.traceSend = ctx.createGain(); this.traceSend.gain.value = 0.35;
    this.dL = ctx.createDelay(5); this.dR = ctx.createDelay(5); this.dL.delayTime.value = 1.7; this.dR.delayTime.value = 2.55;
    const fb = ctx.createGain(); fb.gain.value = 0.4;
    const lp = ctx.createBiquadFilter(); lp.type = "lowpass"; lp.frequency.value = 2200; lp.Q.value = 0.4;
    const hp = ctx.createBiquadFilter(); hp.type = "highpass"; hp.frequency.value = 300;
    const pl = ctx.createStereoPanner(); pl.pan.value = -0.65; const pr = ctx.createStereoPanner(); pr.pan.value = 0.65;
    this.traceWet = ctx.createGain(); this.traceWet.gain.value = 0.5;
    this.glintBus = ctx.createGain(); this.glintBus.gain.value = 1;
    this.glintBus.connect(this.traceSend); this.traceSend.connect(hp); hp.connect(lp); lp.connect(this.dL); this.dL.connect(this.dR); this.dR.connect(fb); fb.connect(this.dL);
    this.dL.connect(pl); this.dR.connect(pr); pl.connect(this.traceWet); pr.connect(this.traceWet); this.traceWet.connect(this.out);
  }

  setEnabled(on) { this.enabled = on; this.out.gain.setTargetAtTime(on ? 1 : 0, this.ctx.currentTime, 0.8); }

  // ---------- the room's tuning: rebuilt only when the season's octave changes ----------
  tune(hour, month, oct) {
    if (oct !== this.oct) this.build(oct);
    if (this.idx < 0) this.setQuarter(Math.floor(((hour + 1) % 24) / 6) % 4);   // first tuning only; after that the conductor turns the quarters with the 時辰
  }
  // quarters follow the 時辰: 子丑寅 before dawn · 卯辰巳 morning · 午未申 afternoon · 酉戌亥 evening
  setQuarter(idx) {
    this.idx = idx; const P = POOLS[idx];
    this.open = new Set(P.core); P.pool.slice(0, 2).forEach(n => this.open.add(n));
    this.modes.forEach(m => { this.weights[m.n] = this.open.has(m.n) ? (P.core.includes(m.n) ? 0.8 : 0.6) : 0; });
  }

  build(oct) {
    const ctx = this.ctx, sr = ctx.sampleRate; this.oct = oct;
    this.modes.forEach(m => { try { m.inG.disconnect(); m.res.disconnect(); m.outG.disconnect(); } catch (_) {} });
    const root = 110 * Math.max(1, oct), all =   // the room sits above the drone: A2's series, an octave up in summer
       [...new Set(POOLS.flatMap(p => [...p.core, ...p.pool]))].sort((a, b) => a - b);
    this.modes = all.map((n, i) => {
      let f = root * n; while (f > 3600) f /= 2;
      const t60 = Math.max(1.4, Math.min(9, 8.5 * Math.pow(220 / f, 0.55)));
      const c = resonatorCoeffs(f, t60, sr);
      const inG = ctx.createGain(); inG.gain.value = 0;
      const res = ctx.createIIRFilter(c.ff, c.fb);
      const outG = ctx.createGain(); outG.gain.value = 0.9 * Math.pow(220 / Math.max(110, f), 0.25);
      const pan = ctx.createStereoPanner(); pan.pan.value = Math.max(-0.75, Math.min(0.75, ((i * 0.618) % 1 - 0.5) * 1.5));
      this.airIn.connect(inG); this.sympathy.connect(inG);
      inG.connect(res); res.connect(outG); outG.connect(pan); pan.connect(this.bus);
      if (n >= 7) this.flickAmt.connect(outG.gain);           // the upper modes flicker with the wind
      const glint = ctx.createGain(); glint.gain.value = 0; this.airIn.connect(glint); glint.connect(res);
      const gOut = ctx.createGain(); gOut.gain.value = 0; res.connect(gOut); gOut.connect(this.glintBus);
      return { n, f, t60, inG, res, outG, glint, gOut };
    });
    if (this.idx >= 0) { const k = this.idx; this.idx = -1; this.tune(k * 6, 0, oct); }
  }


  // ---------- the conductor: the 時辰 as a section ----------
  //   home      core (root + fifth) + one partial chosen for this 時辰 from its quarter's pool          R3
  //   pool      3–5 partials of the quarter's pool, different for each 時辰: the hour's own colour      R3
  //   direction the walls move away from home to a far point at mid-section and retrace the same
  //             path back, arriving home at the section's end: the cadence is a return               R3
  //   economy   glints are budgeted per section (day 5, night 2, deep 1) and spent on causes:
  //             the far point, the arrival home, the new hour                                        R3
  conduct(m, lean) {
    if (this.idx < 0) return;
    const hf = ((m.hourF ?? m.hour ?? 0) + 1) % 24, sec = Math.floor(hf / 2) % 12;
    this.phase = (hf % 2) / 2;
    if (sec === this.section) return;
    this.section = sec;
    const q = Math.floor(sec / 3) % 4; if (q !== this.idx) { const keep = new Set(this.open); this.setQuarter(q); this.open = keep; }
    const r = rng(this.seed0 + 97 * (sec + 1) + 13 * this.idx), P = POOLS[this.idx];
    const size = lean.deep ? 3 : lean.night ? 3 : 4 + (r() < 0.5 ? 1 : 0);
    // Fisher–Yates with the section's own seeded generator: every browser (and R2) draws the same colours
    const shuffled = [...P.pool]; for (let i = shuffled.length - 1; i > 0; i--) { const j = Math.floor(r() * (i + 1)); [shuffled[i], shuffled[j]] = [shuffled[j], shuffled[i]]; }
    this.secPool = shuffled.slice(0, Math.min(size, P.pool.length)).sort((a, b) => a - b);
    const h = this.secPool[Math.floor(r() * Math.min(2, this.secPool.length))];
    this.home = new Set([...P.core, h]);
    this.wallEvery = (lean.deep ? 12 : lean.night ? 9 : 6) + Math.floor(r() * 3);
    this.budget = lean.deep ? 1 : lean.night ? 2 : 5;
    this.reachedFar = false; this.path = [];
    // arrive at the new home by the nearest route: one wall move, announced
    this.pendingHome = true;
  }
  distance() { let d = 0; const all = new Set([...this.open, ...this.home]); all.forEach(n => { if (this.open.has(n) !== this.home.has(n)) d++; }); return d; }
  target(lean) {
    const maxD = lean.deep ? 1 : lean.night ? 2 : 3;
    if (this.phase > 0.9) return 0;
    return Math.round(maxD * Math.pow(Math.sin(Math.PI * Math.min(1, this.phase / 0.9)), 1.1));
  }

  // ---------- the arc ----------
  advanceArc(lean) {
    this.arcPos += 1; const prev = this.intensity;
    if (this.arcPos >= this.arcLen) { this.arcPos = 0; this.arcLen = 20 + Math.floor(this.r() * 20); }
    const p = this.arcPos / this.arcLen, shape = Math.pow(Math.sin(Math.PI * p), 1.3);
    const ceiling = lean.deep ? 0.45 : (lean.night ? 0.75 : 1);
    this.intensity = (0.3 + 0.7 * shape) * ceiling; this.rising = this.intensity > prev;
  }

  // ---------- a wall moves: close one open pool mode, open a neighbour partial ----------
  moveWall(lean) {
    const P = POOLS[this.idx], pool = this.secPool.length ? this.secPool : P.pool;
    const near = (c, set) => Math.min(...[...set].map(o => Math.abs(Math.log2(c / o))));
    let opened = null, kind = null;
    if (this.pendingHome) {                                   // a new 時辰: walk to its home in one move
      this.pendingHome = false;
      const extra = [...this.open].filter(n => !this.home.has(n) && !P.core.includes(n)), missing = [...this.home].filter(n => !this.open.has(n));
      extra.forEach(n => this.open.delete(n)); missing.forEach(n => this.open.add(n));
      opened = missing.find(n => !P.core.includes(n)) ?? null; kind = "new"; this.path = [];
    } else {
      const d = this.distance(), t = this.target(lean);
      if (d < t) {                                            // depart: open the nearest pool partial not yet sounding
        const cand = pool.filter(n => !this.open.has(n));
        if (cand.length) { cand.sort((a, b) => near(a, this.open) - near(b, this.open)); opened = cand[0]; this.open.add(opened); this.path.push(opened); kind = "depart"; }
      } else if (d > t) {                                     // return: retrace the path, last opened first
        const back = this.path.pop();
        if (back != null) { this.open.delete(back); kind = this.distance() === 0 ? "home" : "return"; }
        else { [...this.home].forEach(n => this.open.add(n)); kind = "home"; }
      } else if (d > 0 && this.r() < 0.5) {                   // at the far point: a lateral step, the same distance
        const last = this.path[this.path.length - 1], cand = pool.filter(n => !this.open.has(n));
        if (last != null && cand.length) { cand.sort((a, b) => Math.abs(Math.log2(a / last)) - Math.abs(Math.log2(b / last))); this.open.delete(last); opened = cand[0]; this.open.add(opened); this.path[this.path.length - 1] = opened; kind = "turn"; }
      }
      if (kind === "depart" && this.distance() >= (lean.deep ? 1 : lean.night ? 2 : 3)) kind = "far";   // the section's farthest point
    }
    if (kind === "home") this.homeCount++;
    this.modes.forEach(m => { this.weights[m.n] = this.open.has(m.n) ? (P.core.includes(m.n) ? 0.8 : this.home.has(m.n) ? 0.7 : 0.35 + 0.5 * this.r()) : 0; });
    return kind ? { opened, kind } : null;
  }

  // ---------- once per breath ----------
  plan(b, lean, weather) {
    const R = b.room = { glint: null, wall: null, air: 0, turb: weather?.turbulence ?? 0.3 };
    if (!this.enabled || this.idx < 0) return R;
    this.advanceArc(lean); this.age++;
    let move = null;
    if ((this.age >= this.wallEvery || this.pendingHome) && !b.rest) { move = this.moveWall(lean); this.age = 0; }
    R.wall = move ? (move.opened ?? -1) : null; R.move = move ? move.kind : null;
    R.weights = { ...this.weights };
    R.air = (b.rest ? 0.25 : 1) * (0.35 + 0.65 * this.intensity) * (lean.deep ? 0.6 : 1);
    // a glint is spent only on a cause, from the section's budget, never within 8 breaths of the last
    const room = b.index - this.lastGlint >= 8 && !b.rest && this.budget > 0;
    let n = null, cause = null;
    if (room && move) {
      if (move.kind === "far" && !this.reachedFar && move.opened >= 5) { n = move.opened; cause = "far"; this.reachedFar = true; }
      else if (move.kind === "home") { const h = [...this.home].find(x => x >= 4) ?? null; if (h) { n = h; cause = "home"; } }
      else if (move.kind === "new" && move.opened >= 4 && this.budget > 1) { n = move.opened; cause = "new hour"; }
    }
    // by day, what is left of the budget (beyond the far point and the return) is spent on the arc's bloom
    if (n == null && room && !move && !lean.night && this.rising && this.intensity > 0.82 && this.budget > 2 && this.r() < 0.5) {
      const cand = [...this.open].filter(x => x >= 5); if (cand.length) { n = cand[Math.floor(this.r() * cand.length)]; cause = "bloom"; }
    }
    if (n != null && this.modes.find(x => x.n === n)) { R.glint = { n, level: 0.5 + 0.5 * this.intensity, cause }; this.lastGlint = b.index; this.budget--; }
    return R;
  }

  apply(b) {
    const R = b.room; if (!R || R.applied || !R.weights) return; R.applied = true;
    const inh = b.inhale, exh = b.exhale;
    // the breath moves the air: modes swell through the inhale, the exhale lets them ring out
    this.modes.forEach(m => {
      const w = R.weights[m.n] ?? 0, a = w * R.air * 0.5;
      m.inG.gain.setTargetAtTime(a, b.t0, inh / 2.4);
      m.inG.gain.setTargetAtTime(a * 0.12, b.t2, exh / 3);
    });
    this.flickAmt.gain.setTargetAtTime(0.06 + 0.22 * R.turb * R.air, b.t0, inh / 2);
    this.sympathy.gain.setTargetAtTime((0.08 + 0.14 * R.air) * this.symScale, b.t0, inh / 2);
    if (R.glint) {
      const m = this.modes.find(x => x.n === R.glint.n);
      if (m) {
        const t = b.t1 - inh * 0.15;
        m.glint.gain.setTargetAtTime(1.6 * R.glint.level, t, 0.25); m.glint.gain.setTargetAtTime(0, t + 0.9, 0.3);
        m.gOut.gain.setTargetAtTime(0.8, t, 0.2); m.gOut.gain.setTargetAtTime(0, t + 0.9 + m.t60 * 0.5, m.t60 / 4);   // only the glint falls into the trace
      }
    }
  }
}
